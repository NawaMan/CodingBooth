// Copyright 2025-2026 : Nawa Manusitthipol
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.

package lifecycle

import (
	"bufio"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
	"text/tabwriter"
	"time"

	"github.com/nawaman/codingbooth/src/pkg/appctx"
	"github.com/nawaman/codingbooth/src/pkg/docker"
	"github.com/nawaman/codingbooth/src/pkg/githubstar"
	"github.com/nawaman/codingbooth/src/pkg/hostescape"
	"github.com/nawaman/codingbooth/src/pkg/ilist"
	"github.com/nawaman/codingbooth/src/pkg/lifecyclelog"
)

// resolveLifecycleEngine resolves the container engine for commands in this
// package, none of which build a full AppContext. codeDir may be "" for
// commands with no --code flag of their own (see docs/PODMAN_SUPPORT.md).
func resolveLifecycleEngine(codeDir string, explicit ...string) string {
	if len(explicit) > 0 && explicit[0] != "" {
		return explicit[0]
	}
	return appctx.ResolveEngineForPath(codeDir, false)
}

// resolveLifecycleEngines is resolveLifecycleEngine for commands that look a booth
// up before acting on it. With no engine chosen and both docker and podman
// installed it returns both, and each managedContainer records which one owns it.
func resolveLifecycleEngines(codeDir string, explicit ...string) []string {
	if len(explicit) > 0 && explicit[0] != "" {
		return []string{explicit[0]}
	}
	return appctx.ResolveEnginesForPath(codeDir, false)
}

// appleServiceRunning is docker.AppleServiceRunning; tests replace it.
var appleServiceRunning = docker.AppleServiceRunning

type managedContainer struct {
	Name     string
	Engine   string // engine that owns the container ("docker", "podman" or "apple")
	State    string
	Variant  string
	CodePath string
	// BoothDir is cb.booth-dir: the .booth directory an express booth mounts.
	// Empty means <CodePath>/.booth.
	BoothDir  string
	CreatedAt string
	// StartedAt and FinishedAt are the engine's State times (RFC 3339; Docker
	// reports 0001-01-01 for "never"). Apple container reports neither.
	StartedAt  string
	FinishedAt string
	KeepAlive  bool
	Daemon     bool
	Port       string
	// PortTLS: Port is the public TLS front door (container 10443), served over HTTPS.
	PortTLS bool

	// AppleLowPorts: created with --apple-low-ports (cb.apple-low-ports), so
	// shell/exec sessions start through booth--as-coder; see coderCommand.
	AppleLowPorts bool

	// ImageID is the image the container was created from; ImageRef the name
	// it was created by. See staleImageWarning.
	ImageID  string
	ImageRef string

	// Version is cb.version: the CodingBooth version that created the booth.
	Version string

	// Desktop is the image's com.codingbooth.desktop label ("x11" on the X11
	// desktop variants, inherited by images built FROM them): exec waits for
	// that desktop's display before running a command. Empty: no desktop.
	Desktop string

	// SecurityWarning: the settings that let code in the booth reach the host, as recorded when
	// it was created (hostescape.LabelKey). Printed again whenever the booth is started.
	SecurityWarning []hostescape.Reason
}

// securityWarning is the warning to print before a booth is started again, or "" when it was
// created without any setting that reaches the host. It does not ask: consent was given when the
// booth was created.
func securityWarning(target managedContainer) string {
	if len(target.SecurityWarning) == 0 {
		return ""
	}
	return hostescape.Format(target.SecurityWarning) + hostescape.StartNote
}

// staleImageWarning is a line for a booth about to be started again whose
// image name now points to a different image than the one the booth was
// created from — typically the Boothfile changed and `booth` rebuilt it. A
// restarted booth keeps its old image (that is what a kept booth is), so the
// changes are not in it. "" when the image is unchanged, or cannot be checked.
func staleImageWarning(target managedContainer) string {
	if target.ImageID == "" || target.ImageRef == "" {
		return ""
	}
	out, err := docker.DockerOutput(docker.DockerFlags{Silent: true, Engine: target.Engine}, "image", ilist.NewList(
		ilist.NewList("inspect"),
		ilist.NewList("--format", "{{.Id}}"),
		ilist.NewList(target.ImageRef),
	))
	if err != nil {
		return ""
	}
	return staleImageMessage(target.Name, target.ImageRef, target.ImageID, strings.TrimSpace(out))
}

// staleImageMessage is staleImageWarning's decision. Pure for unit tests.
func staleImageMessage(name, imageRef, createdFrom, current string) string {
	if current == "" || createdFrom == "" || current == createdFrom {
		return ""
	}
	return fmt.Sprintf("Warning: booth %q was created from an older build of %s; changes since (Boothfile, setups) are not in it.\n"+
		"         To use the current image: booth remove --force --name %s, then run booth again.", name, imageRef, name)
}

type inspectData struct {
	Name    string `json:"Name"`
	Created string `json:"Created"`
	// Image is the image ID the container was created from (Apple container:
	// its digest), Config.Image the name it was created by.
	Image string `json:"Image"`
	State struct {
		Status     string `json:"Status"`
		StartedAt  string `json:"StartedAt"`
		FinishedAt string `json:"FinishedAt"`
	} `json:"State"`
	Config struct {
		Image  string            `json:"Image"`
		Labels map[string]string `json:"Labels"`
	} `json:"Config"`
	NetworkSettings struct {
		Ports map[string][]struct {
			HostPort string `json:"HostPort"`
		} `json:"Ports"`
	} `json:"NetworkSettings"`
	// HostConfig.PortBindings retains the configured host ports even when the
	// container is stopped (NetworkSettings.Ports is often empty then).
	HostConfig struct {
		PortBindings map[string][]struct {
			HostPort string `json:"HostPort"`
		} `json:"PortBindings"`
	} `json:"HostConfig"`
}

type commandError struct {
	exitCode int
	message  string
}

func (err *commandError) Error() string {
	return err.message
}

func (err *commandError) ExitCode() int {
	return err.exitCode
}

func commandExit(exitCode int, message string) error {
	return &commandError{
		exitCode: exitCode,
		message:  message,
	}
}

func ExitCode(err error) int {
	if err == nil {
		return 0
	}
	var commandErr *commandError
	if errors.As(err, &commandErr) {
		return commandErr.exitCode
	}
	return 1
}

func List(args []string, stdout io.Writer, stderr io.Writer) error {
	flagSet := flag.NewFlagSet("list", flag.ContinueOnError)
	engineChoice := engineFlag(flagSet)
	runningOnly := flagSet.Bool("running", false, "Show only running booths")
	stoppedOnly := flagSet.Bool("stopped", false, "Show only stopped booths")
	nameOnly := flagSet.Bool("name-only", false, "Show only container names")
	jsonOutput := flagSet.Bool("json", false, "Print a JSON array of booths")
	flagSet.SetOutput(stderr)

	if err := parseLifecycleFlags(flagSet, args); err != nil {
		return commandExit(2, "")
	}
	if flagSet.NArg() != 0 {
		return commandExit(2, "Error: booth list takes no positional arguments.")
	}
	if *jsonOutput && *nameOnly {
		return commandExit(2, "Error: use either --json or --name-only, not both.")
	}
	if *runningOnly && *stoppedOnly {
		return commandExit(1, "Error: --running and --stopped cannot be used together.")
	}

	engines := resolveLifecycleEngines("", *engineChoice)
	containers, err := managedContainersAcross(engines, false, stderr)
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to list booths: %v", err))
	}

	containers = filterByState(containers, *runningOnly, *stoppedOnly)
	if *jsonOutput {
		return writeBoothListJSON(containers, stdout)
	}
	if len(containers) == 0 {
		if *runningOnly {
			_, _ = fmt.Fprintln(stdout, "No running booth containers found.")
			return nil
		}
		if *stoppedOnly {
			_, _ = fmt.Fprintln(stdout, "No stopped booth containers found.")
			return nil
		}
		_, _ = fmt.Fprintln(stdout, "No booth containers found.")
		return nil
	}

	if *nameOnly {
		for _, container := range containers {
			_, _ = fmt.Fprintln(stdout, container.Name)
		}
		return nil
	}

	writer := tabwriter.NewWriter(stdout, 0, 4, 2, ' ', 0)
	// The ENGINE column only appears when more than one engine was asked, so the
	// output for a single engine is unchanged.
	showEngine := len(engines) > 1
	header := "NAME\tSTATUS\tVARIANT\tPORT\tCODE PATH\tDAEMON\tKEEP_ALIVE\tCREATED"
	if showEngine {
		header = "NAME\tENGINE\tSTATUS\tVARIANT\tPORT\tCODE PATH\tDAEMON\tKEEP_ALIVE\tCREATED"
	}
	_, _ = fmt.Fprintln(writer, header)
	for _, container := range containers {
		status := "Stopped"
		if container.State == "running" {
			status = "Running"
		}
		port := container.Port
		if port == "" {
			port = "-"
		}
		row := []string{container.Name}
		if showEngine {
			row = append(row, nonEmpty(container.Engine, "-"))
		}
		row = append(row,
			status,
			nonEmpty(container.Variant, "-"),
			port,
			nonEmpty(container.CodePath, "-"),
			fmt.Sprintf("%t", container.Daemon),
			fmt.Sprintf("%t", container.KeepAlive),
			nonEmpty(container.CreatedAt, "-"),
		)
		_, _ = fmt.Fprintln(writer, strings.Join(row, "\t"))
	}
	_ = writer.Flush()
	return nil
}

func Start(args []string, stderr io.Writer) error {
	flagSet := flag.NewFlagSet("start", flag.ContinueOnError)
	engineChoice := engineFlag(flagSet)
	name := flagSet.String("name", "", "Container name")
	code := flagSet.String("code", "", "Code path used to find the container")
	daemon := flagSet.Bool("daemon", false, "Start detached")
	flagSet.BoolVar(daemon, "d", false, "Start detached")
	flagSet.SetOutput(stderr)

	if err := parseLifecycleFlags(flagSet, args); err != nil {
		return commandExit(2, "")
	}

	containers, err := managedContainersAcross(resolveLifecycleEngines(*code, *engineChoice), false, stderr)
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to query booths: %v", err))
	}

	target, err := resolveSingleContainer(containers, *name, *code, flagSet.Args(), stateStopped)
	if err != nil {
		return commandExit(1, err.Error())
	}
	engine := target.Engine
	if warning := staleImageWarning(target); warning != "" {
		_, _ = fmt.Fprintln(stderr, warning)
	}
	_, _ = fmt.Fprint(stderr, securityWarning(target))

	dockerArgs := ilist.NewList(ilist.NewList(target.Name))
	if !*daemon {
		dockerArgs = ilist.NewList(ilist.NewList("-ai"), ilist.NewList(target.Name))
	}
	if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "start", dockerArgs); err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to start %q: %v", target.Name, err))
	}
	return nil
}

func Stop(args []string, stderr io.Writer) error {
	flagSet := flag.NewFlagSet("stop", flag.ContinueOnError)
	engineChoice := engineFlag(flagSet)
	name := flagSet.String("name", "", "Container name")
	force := flagSet.Bool("force", false, "Force stop with SIGKILL")
	flagSet.BoolVar(force, "f", false, "Force stop with SIGKILL")
	timeout := flagSet.Int("timeout", 10, "Seconds to wait before force kill")
	flagSet.SetOutput(stderr)

	if err := parseLifecycleFlags(flagSet, args); err != nil {
		return commandExit(2, "")
	}
	if *timeout < 0 {
		return commandExit(1, "Error: --timeout must be a non-negative integer.")
	}

	containers, err := managedContainersAcross(resolveLifecycleEngines("", *engineChoice), false, stderr)
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to query booths: %v", err))
	}

	target, err := resolveSingleContainer(containers, *name, "", flagSet.Args(), stateRunning)
	if err != nil {
		return commandExit(1, err.Error())
	}
	engine := target.Engine
	lifecyclelog.AppendAt(target.hostBoothDir(), target.Name, "stop-requested", "by=host-cli", "force="+strconv.FormatBool(*force))
	// A GitHub star click in this booth reaches the user-wide marker now, so booths
	// started in other folders stop asking too. A start also does it, for a booth
	// that was never stopped through here.
	githubstar.Promote(target.hostBoothDir())

	if *force {
		if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "kill", ilist.NewList(ilist.NewList(target.Name))); err != nil {
			return commandExit(1, fmt.Sprintf("Error: failed to force-stop %q: %v", target.Name, err))
		}
	} else {
		if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "stop", ilist.NewList(
			ilist.NewList("--timeout", strconv.Itoa(*timeout)),
			ilist.NewList(target.Name),
		)); err != nil {
			return commandExit(1, fmt.Sprintf("Error: failed to stop %q: %v", target.Name, err))
		}
	}

	// Stop any sidecar containers (DinD, egress) belonging to this booth
	stopSidecars(target.Name, docker.DockerFlags{Silent: true, Engine: engine})

	if target.KeepAlive {
		return nil
	}

	exists, err := containerExists(target.Name, docker.DockerFlags{Engine: engine})
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to verify container state: %v", err))
	}
	if !exists {
		return nil
	}

	// A --rm booth is being removed by the engine itself once it stops, so this rm
	// races it: it fails with "No such container" or "removal ... already in
	// progress" when the engine gets there first. Run it silently, and count it a
	// success when the container goes; only a container that stays gets a loud
	// second try, so a real failure still shows the engine's message.
	rmArgs := ilist.NewList(ilist.NewList(target.Name))
	if err := docker.Docker(docker.DockerFlags{Silent: true, Engine: engine}, "rm", rmArgs); err != nil {
		if waitContainerGone(target.Name, engine, stopRemoveWait) {
			return nil
		}
		if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "rm", rmArgs); err != nil {
			return commandExit(1, fmt.Sprintf("Error: failed to remove non-keep-alive container %q: %v", target.Name, err))
		}
	}
	return nil
}

// stopRemoveWait is how long Stop waits for the engine's own --rm removal to
// finish before it treats a failed `rm` as a real failure.
const stopRemoveWait = 10 * time.Second

// waitContainerGone polls until the container no longer exists, for up to
// timeout, and reports whether it went.
func waitContainerGone(name, engine string, timeout time.Duration) bool {
	deadline := time.Now().Add(timeout)
	for {
		exists, err := containerExists(name, docker.DockerFlags{Engine: engine})
		if err == nil && !exists {
			return true
		}
		if time.Now().After(deadline) {
			return false
		}
		time.Sleep(200 * time.Millisecond)
	}
}

// restartTimeoutFlag is the stop-wait flag of `<engine> restart`: podman takes
// --time, docker takes --timeout.
func restartTimeoutFlag(engine string) string {
	if engine == "podman" || engine == "apple" {
		return "--time"
	}
	return "--timeout"
}

func Restart(args []string, stderr io.Writer) error {
	flagSet := flag.NewFlagSet("restart", flag.ContinueOnError)
	engineChoice := engineFlag(flagSet)
	name := flagSet.String("name", "", "Container name")
	timeout := flagSet.Int("timeout", 10, "Seconds to wait before force kill")
	flagSet.SetOutput(stderr)

	if err := parseLifecycleFlags(flagSet, args); err != nil {
		return commandExit(2, "")
	}
	if *timeout < 0 {
		return commandExit(1, "Error: --timeout must be a non-negative integer.")
	}

	containers, err := managedContainersAcross(resolveLifecycleEngines("", *engineChoice), false, stderr)
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to query booths: %v", err))
	}

	target, err := resolveSingleContainer(containers, *name, "", flagSet.Args(), stateRunning)
	if err != nil {
		return commandExit(1, err.Error())
	}
	engine := target.Engine
	lifecyclelog.AppendAt(target.hostBoothDir(), target.Name, "restart-requested", "by=host-cli")
	_, _ = fmt.Fprint(stderr, securityWarning(target))

	if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "restart", ilist.NewList(
		ilist.NewList(restartTimeoutFlag(engine), strconv.Itoa(*timeout)),
		ilist.NewList(target.Name),
	)); err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to restart %q: %v", target.Name, err))
	}
	return nil
}

func Remove(args []string, stderr io.Writer) error {
	flagSet := flag.NewFlagSet("remove", flag.ContinueOnError)
	engineChoice := engineFlag(flagSet)
	name := flagSet.String("name", "", "Container name")
	force := flagSet.Bool("force", false, "Force remove even if running")
	flagSet.BoolVar(force, "f", false, "Force remove even if running")
	flagSet.SetOutput(stderr)

	if err := parseLifecycleFlags(flagSet, args); err != nil {
		return commandExit(2, "")
	}

	containers, err := managedContainersAcross(resolveLifecycleEngines("", *engineChoice), false, stderr)
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to query booths: %v", err))
	}

	names, err := resolveRemoveTargets(containers, *name, flagSet.Args())
	if err != nil {
		return commandExit(1, err.Error())
	}

	for _, targetName := range names {
		if err := ambiguousEngineError(containers, targetName); err != nil {
			return commandExit(1, err.Error())
		}
		container, found := findByName(containers, targetName)
		if !found {
			return commandExit(1, fmt.Sprintf("Error: booth %q not found. Use 'booth list' to see available containers.", targetName))
		}
		engine := container.Engine
		if container.State == "running" && !*force {
			return commandExit(1, fmt.Sprintf("Error: booth %q is running. Stop it first or use --force.", targetName))
		}

		lifecyclelog.AppendAt(container.hostBoothDir(), targetName, "remove-requested", "by=host-cli", "state="+container.State)

		// Stop any sidecar containers (DinD, egress) belonging to this booth
		stopSidecars(targetName, docker.DockerFlags{Silent: true, Engine: engine})

		dockerArgs := ilist.NewList(ilist.NewList(targetName))
		if *force {
			dockerArgs = ilist.NewList(ilist.NewList("--force"), ilist.NewList(targetName))
		}
		if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "rm", dockerArgs); err != nil {
			return commandExit(1, fmt.Sprintf("Error: failed to remove %q: %v", targetName, err))
		}

		// Remove associated home volume (if any). Fails silently if volume does not exist.
		homeVolName := "cb-home-" + targetName
		_ = docker.Docker(docker.DockerFlags{Silent: true, Engine: engine}, "volume", ilist.NewList(ilist.NewList("rm", homeVolName)))
	}
	return nil
}

func Prune(args []string, stdin io.Reader, stdout io.Writer, stderr io.Writer) error {
	flagSet := flag.NewFlagSet("prune", flag.ContinueOnError)
	engineChoice := engineFlag(flagSet)
	yes := flagSet.Bool("yes", false, "Skip confirmation prompt")
	flagSet.BoolVar(yes, "y", false, "Skip confirmation prompt")
	code := flagSet.String("code", "", "The project folder (prune cache|shared; default: the current folder)")
	flagSet.SetOutput(stderr)

	if err := parseLifecycleFlags(flagSet, args); err != nil {
		return commandExit(2, "")
	}

	// `booth prune cache|shared`: this project's leftover Cache or Shared items, not containers.
	if flagSet.NArg() > 0 {
		kind, ok := pruneDataKind(flagSet.Arg(0))
		if !ok || flagSet.NArg() > 1 {
			return commandExit(2, fmt.Sprintf("Error: booth prune takes no argument, or one of: cache, shared (got %q)",
				strings.Join(flagSet.Args(), " ")))
		}
		codeDir := *code
		if codeDir == "" {
			codeDir, _ = os.Getwd()
		}
		containers, queryErr := managedContainersAcross(resolveLifecycleEngines(codeDir, *engineChoice), false, stderr)
		return pruneData(kind, codeDir, *yes, containers, queryErr, stdin, stdout, stderr)
	}
	if *code != "" {
		return commandExit(2, "Error: --code is for booth prune cache|shared")
	}

	engines := resolveLifecycleEngines("", *engineChoice)
	containers, err := managedContainersAcross(engines, false, stderr)
	if err != nil {
		return commandExit(1, fmt.Sprintf("Error: failed to query booths: %v", err))
	}

	candidates := filterByState(containers, false, true)
	if len(candidates) == 0 {
		_, _ = fmt.Fprintln(stdout, "No stopped booth containers to prune.")
		return nil
	}

	// candidates is sorted by name then engine. With several engines the prompt
	// says which engine each booth is on, since a name can exist on both.
	names := make([]string, 0, len(candidates))
	for _, container := range candidates {
		label := container.Name
		if len(engines) > 1 {
			label = fmt.Sprintf("%s (%s)", container.Name, nonEmpty(container.Engine, "docker"))
		}
		names = append(names, label)
	}

	if !*yes {
		_, _ = fmt.Fprintf(stdout, "About to remove %d stopped booth container(s): %s\n", len(names), strings.Join(names, ", "))
		_, _ = fmt.Fprint(stdout, "Proceed? [y/N]: ")
		confirmed, confirmErr := readConfirmation(stdin)
		if confirmErr != nil {
			return commandExit(1, fmt.Sprintf("Error: failed to read confirmation: %v", confirmErr))
		}
		if !confirmed {
			_, _ = fmt.Fprintln(stdout, "Prune cancelled.")
			return nil
		}
	}

	for _, container := range candidates {
		name, engine := container.Name, container.Engine

		// Stop any sidecar containers belonging to this booth before removing
		stopSidecars(name, docker.DockerFlags{Silent: true, Engine: engine})

		if err := docker.Docker(docker.DockerFlags{Silent: false, Engine: engine}, "rm", ilist.NewList(ilist.NewList(name))); err != nil {
			return commandExit(1, fmt.Sprintf("Error: failed to remove %q: %v", name, err))
		}

		// Remove associated home volume (if any). Fails silently if volume does not exist.
		homeVolName := "cb-home-" + name
		_ = docker.Docker(docker.DockerFlags{Silent: true, Engine: engine}, "volume", ilist.NewList(ilist.NewList("rm", homeVolName)))
	}

	_, _ = fmt.Fprintf(stdout, "Removed %d stopped booth container(s).\n", len(names))

	// Clean up any orphaned sidecars whose parent container no longer exists
	orphanCount := 0
	for _, engine := range engines {
		orphanCount += pruneOrphanSidecars(docker.DockerFlags{Silent: true, Engine: engine})
	}
	if orphanCount > 0 {
		_, _ = fmt.Fprintf(stdout, "Removed %d orphaned sidecar(s).\n", orphanCount)
	}

	return nil
}

func managedContainers(engine string, verbose bool) ([]managedContainer, error) {
	flags := docker.DockerFlags{Verbose: verbose, Silent: true, Engine: engine}

	out, err := docker.DockerOutput(flags, "ps", ilist.NewList(
		ilist.NewList("-a"),
		ilist.NewList("--filter", "label=cb.managed=true"),
		ilist.NewList("--format", "{{.Names}}"),
	))
	if err != nil {
		return nil, err
	}

	names := nonEmptyLines(out)
	containers := make([]managedContainer, 0, len(names))
	if batch, ok := inspectManagedContainersBatch(names, flags); ok {
		for _, container := range batch {
			container.Engine = engine
			containers = append(containers, container)
		}
		sort.Slice(containers, func(i, j int) bool {
			return containers[i].Name < containers[j].Name
		})
		return containers, nil
	}
	for _, name := range names {
		container, inspectErr := inspectManagedContainer(name, flags)
		if inspectErr != nil {
			// A container removed between the ps above and this inspect (a
			// --rm booth exiting, another session's `booth remove`) is not an
			// error: it is simply no longer one of the booths. Anything else is.
			// A failed re-check keeps the original error rather than hiding it.
			if exists, err := containerExists(name, flags); err == nil && !exists {
				continue
			}
			return nil, inspectErr
		}
		container.Engine = engine
		containers = append(containers, container)
	}

	sort.Slice(containers, func(i, j int) bool {
		return containers[i].Name < containers[j].Name
	})
	return containers, nil
}

// inspectManagedContainersBatch inspects every name in one engine call instead
// of one call per booth, which is what a dashboard polling every few seconds
// needs. ok is false when the batch cannot be trusted: the call failed (a booth
// removed since the listing makes the whole call fail), or the output does not
// hold exactly one document per name. The caller then inspects one by one,
// which tells a vanished booth from a real error.
func inspectManagedContainersBatch(names []string, flags docker.DockerFlags) ([]managedContainer, bool) {
	if len(names) < 2 {
		return nil, false
	}
	out, err := docker.DockerOutput(flags, "inspect", ilist.NewList(
		ilist.NewList("--format", "{{json .}}"),
		ilist.NewList(names...),
	))
	if err != nil {
		return nil, false
	}
	return parseInspectBatch(out, names)
}

// parseInspectBatch is inspectManagedContainersBatch's parsing. Pure for unit tests.
func parseInspectBatch(out string, names []string) ([]managedContainer, bool) {
	lines := nonEmptyLines(out)
	if len(lines) != len(names) {
		return nil, false
	}
	want := make(map[string]bool, len(names))
	for _, name := range names {
		want[name] = true
	}
	containers := make([]managedContainer, 0, len(lines))
	for _, line := range lines {
		var data inspectData
		if err := json.Unmarshal([]byte(line), &data); err != nil {
			return nil, false
		}
		name := strings.TrimPrefix(data.Name, "/")
		if !want[name] {
			return nil, false
		}
		delete(want, name)
		containers = append(containers, containerFromInspect(data, name))
	}
	return containers, true
}

// managedContainersAcross lists the booths of every engine in engines, each
// tagged with the engine that owns it. With more than one engine, one that fails
// (a stopped Docker daemon, say) is reported on stderr and skipped so the others
// still answer; it is an error only when every engine fails. Apple container
// whose service is not started is skipped without a warning: it is only in
// the list because `container` is installed, and it holds no running booths.
func managedContainersAcross(engines []string, verbose bool, stderr io.Writer) ([]managedContainer, error) {
	var all []managedContainer
	var warnings []string
	var firstErr error
	failed := 0
	for _, engine := range engines {
		found, err := managedContainers(engine, verbose)
		if err != nil {
			failed++
			if len(engines) > 1 && engine == docker.EngineApple && !appleServiceRunning() {
				continue
			}
			if firstErr == nil {
				firstErr = err
			}
			warnings = append(warnings, fmt.Sprintf("Warning: could not list %s booths: %v", engine, err))
			continue
		}
		all = append(all, found...)
	}
	if failed == len(engines) {
		return nil, firstErr
	}
	for _, warning := range warnings {
		_, _ = fmt.Fprintln(stderr, warning)
	}
	sort.SliceStable(all, func(i, j int) bool {
		if all[i].Name != all[j].Name {
			return all[i].Name < all[j].Name
		}
		return all[i].Engine < all[j].Engine
	})
	return all, nil
}

// ambiguousEngineError is non-nil when a booth called name exists on more than
// one engine, so the command cannot tell which one is meant.
func ambiguousEngineError(containers []managedContainer, name string) error {
	var owners []string
	for _, container := range containers {
		if container.Name == name {
			owners = append(owners, nonEmpty(container.Engine, "docker"))
		}
	}
	if len(owners) < 2 {
		return nil
	}
	sort.Strings(owners)
	which := "both " + strings.Join(owners, " and ")
	if len(owners) > 2 {
		which = strings.Join(owners[:len(owners)-1], ", ") + " and " + owners[len(owners)-1]
	}
	return fmt.Errorf("Error: booth %q exists on %s. Set CB_ENGINE=<engine> to choose one.", name, which)
}

func inspectManagedContainer(name string, flags docker.DockerFlags) (managedContainer, error) {
	out, err := docker.DockerOutput(flags, "inspect", ilist.NewList(
		ilist.NewList("--format", "{{json .}}"),
		ilist.NewList(name),
	))
	if err != nil {
		return managedContainer{}, fmt.Errorf("failed to inspect container %q: %w", name, err)
	}

	var data inspectData
	if err := json.Unmarshal([]byte(strings.TrimSpace(out)), &data); err != nil {
		return managedContainer{}, fmt.Errorf("failed to parse docker inspect output for %q: %w", name, err)
	}
	return containerFromInspect(data, name), nil
}

// containerFromInspect reads a booth from one inspect document. fallbackName
// is used when the document carries no name.
func containerFromInspect(data inspectData, fallbackName string) managedContainer {
	name := fallbackName
	labels := data.Config.Labels
	if labels == nil {
		labels = map[string]string{}
	}

	port, tls := boothPortFromInspect(data)

	containerName := strings.TrimPrefix(data.Name, "/")
	if containerName == "" {
		containerName = name
	}

	createdAt := labels["cb.created-at"]
	if createdAt == "" {
		createdAt = data.Created
	}

	return managedContainer{
		Name:       containerName,
		State:      data.State.Status,
		Variant:    labels["cb.variant"],
		CodePath:   labels["cb.code-path"],
		BoothDir:   labels["cb.booth-dir"],
		CreatedAt:  createdAt,
		StartedAt:  data.State.StartedAt,
		FinishedAt: data.State.FinishedAt,
		KeepAlive:  strings.EqualFold(labels["cb.keep-alive"], "true"),
		Daemon:     strings.EqualFold(labels["cb.daemon"], "true"),
		Port:       port,
		PortTLS:    tls,

		AppleLowPorts: strings.EqualFold(labels["cb.apple-low-ports"], "true"),
		ImageID:       data.Image,
		ImageRef:      data.Config.Image,
		Version:       labels["cb.version"],
		Desktop:       labels[DesktopLabel],

		SecurityWarning: hostescape.DecodeLabel(labels[hostescape.LabelKey]),
	}
}

// hostBoothDir is the .booth directory this container reads. Express records
// it as cb.booth-dir so later stop, restart, message, and expose calls do not
// write the project tree. Every other booth uses <code>/.booth.
func (container managedContainer) hostBoothDir() string {
	if container.BoothDir != "" {
		return container.BoothDir
	}
	if container.CodePath == "" {
		return ""
	}
	return filepath.Join(container.CodePath, ".booth")
}

// hostPortFromInspect returns the host port mapped to the booth UI container
// port. Prefers live NetworkSettings, then HostConfig bindings (works for
// stopped containers). Checks both 10000/tcp (default) and 10443/tcp (public TLS).
func hostPortFromInspect(data inspectData) string {
	port, _ := boothPortFromInspect(data)
	return port
}

// boothPortFromInspect is hostPortFromInspect, plus whether the port is the
// public TLS front door (10443), which is served over HTTPS.
func boothPortFromInspect(data inspectData) (port string, tls bool) {
	for _, containerPort := range []string{"10000/tcp", "10443/tcp"} {
		if bindings, found := data.NetworkSettings.Ports[containerPort]; found && len(bindings) > 0 {
			if p := strings.TrimSpace(bindings[0].HostPort); p != "" {
				return p, containerPort == "10443/tcp"
			}
		}
	}
	for _, containerPort := range []string{"10000/tcp", "10443/tcp"} {
		if bindings, found := data.HostConfig.PortBindings[containerPort]; found && len(bindings) > 0 {
			if p := strings.TrimSpace(bindings[0].HostPort); p != "" {
				return p, containerPort == "10443/tcp"
			}
		}
	}
	return "", false
}

func filterByState(containers []managedContainer, runningOnly bool, stoppedOnly bool) []managedContainer {
	if !runningOnly && !stoppedOnly {
		return containers
	}

	filtered := make([]managedContainer, 0, len(containers))
	for _, container := range containers {
		isRunning := container.State == "running"
		if runningOnly && isRunning {
			filtered = append(filtered, container)
			continue
		}
		if stoppedOnly && !isRunning {
			filtered = append(filtered, container)
		}
	}
	return filtered
}

const (
	stateAny     = ""
	stateRunning = "running"
	stateStopped = "stopped"
)

func resolveSingleContainer(containers []managedContainer, name string, codePath string, positional []string, requiredState string) (managedContainer, error) {
	if name != "" && len(positional) > 0 {
		return managedContainer{}, errors.New("Error: use either --name or positional name, not both")
	}
	if len(positional) > 1 {
		return managedContainer{}, errors.New("Error: too many positional arguments")
	}

	if codePath != "" {
		normalized := normalizeCodePath(codePath)
		matches := make([]managedContainer, 0, 4)
		for _, container := range containers {
			if container.CodePath == normalized && stateMatches(container, requiredState) {
				matches = append(matches, container)
			}
		}
		if len(matches) == 0 {
			if requiredState == stateStopped {
				return managedContainer{}, fmt.Errorf("Error: no stopped booth found for code path %q. Use 'booth list --stopped'.", normalized)
			}
			return managedContainer{}, fmt.Errorf("Error: no booth found for code path %q.", normalized)
		}
		if len(matches) > 1 {
			names := make([]string, 0, len(matches))
			for _, match := range matches {
				label := match.Name
				if match.Engine != matches[0].Engine {
					label = fmt.Sprintf("%s (%s)", match.Name, nonEmpty(match.Engine, "docker"))
				}
				names = append(names, label)
			}
			sort.Strings(names)
			return managedContainer{}, fmt.Errorf("Error: multiple booths match code path %q (%s). Use --name.", normalized, strings.Join(names, ", "))
		}
		return matches[0], nil
	}

	targetName := name
	if targetName == "" && len(positional) == 1 {
		targetName = positional[0]
	}
	if targetName == "" {
		targetName = defaultBoothName()
	}

	if err := ambiguousEngineError(containers, targetName); err != nil {
		return managedContainer{}, err
	}
	container, found := findByName(containers, targetName)
	if !found {
		suggestion := "booth list"
		if requiredState == stateStopped {
			suggestion = "booth list --stopped"
		}
		return managedContainer{}, fmt.Errorf("Error: booth %q not found. Use '%s' to see available containers.", targetName, suggestion)
	}

	if !stateMatches(container, requiredState) {
		switch requiredState {
		case stateRunning:
			return managedContainer{}, fmt.Errorf("Error: booth %q is not running.", targetName)
		case stateStopped:
			return managedContainer{}, fmt.Errorf("Error: booth %q is already running.", targetName)
		}
	}

	return container, nil
}

func resolveRemoveTargets(containers []managedContainer, name string, positional []string) ([]string, error) {
	if name != "" && len(positional) > 0 {
		return nil, errors.New("Error: use either --name or positional names, not both")
	}
	if name != "" {
		return []string{name}, nil
	}
	if len(positional) > 0 {
		return positional, nil
	}

	defaultName := defaultBoothName()
	if _, found := findByName(containers, defaultName); !found {
		return nil, fmt.Errorf("Error: no default booth found for project %q. Use --name or 'booth list'.", defaultName)
	}
	return []string{defaultName}, nil
}

func findByName(containers []managedContainer, name string) (managedContainer, bool) {
	for _, container := range containers {
		if container.Name == name {
			return container, true
		}
	}
	return managedContainer{}, false
}

func stateMatches(container managedContainer, requiredState string) bool {
	switch requiredState {
	case stateAny:
		return true
	case stateRunning:
		return container.State == "running"
	case stateStopped:
		return container.State != "running"
	default:
		return false
	}
}

func containerExists(name string, flags docker.DockerFlags) (bool, error) {
	flags.Silent = true
	out, err := docker.DockerOutput(flags, "ps", ilist.NewList(
		ilist.NewList("-a"),
		ilist.NewList("--filter", "name=^"+name+"$"),
		ilist.NewList("--format", "{{.Names}}"),
	))
	if err != nil {
		return false, err
	}
	return strings.TrimSpace(out) != "", nil
}

func defaultBoothName() string {
	cwd, err := os.Getwd()
	if err != nil {
		return "booth"
	}
	base := filepath.Base(cwd)
	if base == "" {
		return "booth"
	}
	return sanitizeProjectName(base)
}

func sanitizeProjectName(value string) string {
	var builder strings.Builder
	for _, ch := range value {
		if (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z') || (ch >= '0' && ch <= '9') {
			builder.WriteRune(ch)
		} else {
			builder.WriteRune('-')
		}
	}
	sanitized := builder.String()
	if sanitized == "" {
		return "booth"
	}
	return sanitized
}

func normalizeCodePath(path string) string {
	if path == "" {
		return path
	}
	absPath, err := filepath.Abs(path)
	if err != nil {
		return path
	}
	return absPath
}

func nonEmptyLines(value string) []string {
	rawLines := strings.Split(value, "\n")
	lines := make([]string, 0, len(rawLines))
	for _, line := range rawLines {
		trimmed := strings.TrimSpace(line)
		if trimmed != "" {
			lines = append(lines, trimmed)
		}
	}
	return lines
}

func nonEmpty(value string, fallback string) string {
	if strings.TrimSpace(value) == "" {
		return fallback
	}
	return value
}

func readConfirmation(reader io.Reader) (bool, error) {
	line, err := bufio.NewReader(reader).ReadString('\n')
	if err != nil && !errors.Is(err, io.EOF) {
		return false, err
	}

	answer := strings.ToLower(strings.TrimSpace(line))
	return answer == "y" || answer == "yes", nil
}

// stopSidecars stops all sidecar containers labeled with cb.parent matching the given container name.
// Sidecars are typically started with --rm, so stopping them also removes them.
func stopSidecars(parentName string, flags docker.DockerFlags) {
	out, err := docker.DockerOutput(flags, "ps", ilist.NewList(
		ilist.NewList("-aq"),
		ilist.NewList("--filter", "label=cb.role=sidecar"),
		ilist.NewList("--filter", "label=cb.parent="+parentName),
	))
	if err != nil || strings.TrimSpace(out) == "" {
		return
	}

	for _, id := range nonEmptyLines(out) {
		_ = docker.Docker(flags, "stop", ilist.NewList(ilist.NewList(id)))
		_ = docker.Docker(flags, "rm", ilist.NewList(ilist.NewList("-f", id)))
	}
}

// pruneOrphanSidecars finds sidecar containers whose parent no longer exists and removes them.
// Returns the number of orphaned sidecars cleaned up.
func pruneOrphanSidecars(flags docker.DockerFlags) int {
	out, err := docker.DockerOutput(flags, "ps", ilist.NewList(
		ilist.NewList("-aq"),
		ilist.NewList("--filter", "label=cb.role=sidecar"),
	))
	if err != nil || strings.TrimSpace(out) == "" {
		return 0
	}

	count := 0
	for _, id := range nonEmptyLines(out) {
		// Get the parent name from the sidecar's label
		labelOut, err := docker.DockerOutput(flags, "inspect", ilist.NewList(
			ilist.NewList("--format", "{{index .Config.Labels \"cb.parent\"}}"),
			ilist.NewList(id),
		))
		if err != nil {
			continue
		}
		parentName := strings.TrimSpace(labelOut)
		if parentName == "" {
			continue
		}

		// Check if parent container still exists
		exists, err := containerExists(parentName, flags)
		if err != nil || exists {
			continue
		}

		// Parent is gone — stop and remove the orphaned sidecar
		_ = docker.Docker(flags, "stop", ilist.NewList(ilist.NewList(id)))
		_ = docker.Docker(flags, "rm", ilist.NewList(ilist.NewList("-f", id)))
		count++
	}
	return count
}
