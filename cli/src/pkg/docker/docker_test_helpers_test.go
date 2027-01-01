// Copyright 2025-2026 : Nawa Manusitthipol
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.

package docker_test

import (
	"io"
	"os/exec"
	"strings"
	"testing"
)

// requireDocker skips unless a Docker daemon answers AND runs Linux containers.
// The tests build images FROM Linux bases; a Windows-containers daemon (the
// GitHub Windows runner) answers `docker version` but cannot build them.
func requireDocker(t *testing.T) {
	t.Helper()

	cmd := exec.Command("docker", "version", "--format", "{{.Server.Os}}")
	cmd.Stderr = io.Discard
	out, err := cmd.Output()
	if err != nil {
		t.Skipf("Skipping test - docker not available: %v", err)
	}
	if serverOS := strings.TrimSpace(string(out)); serverOS != "linux" {
		t.Skipf("Skipping test - docker daemon runs %q containers, not linux", serverOS)
	}
}

func requirePodman(t *testing.T) {
	t.Helper()

	cmd := exec.Command("podman", "version")
	cmd.Stdout = io.Discard
	cmd.Stderr = io.Discard
	if err := cmd.Run(); err != nil {
		t.Skipf("Skipping test - podman not available: %v", err)
	}
}
