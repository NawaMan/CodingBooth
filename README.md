# CodingBooth

**Current Version:** v0.87.0

![Works On My Machine](docs/Works-On-My-Machine-small.png)

**CodingBooth** delivers fully reproducible, isolated development environments — anywhere, on any machine.

> 🌐 **New here? Start at [codingbooth.io](https://codingbooth.io/)** for a guided tour — demo of the Snake-in-Zig and config TUI walkthroughs, the variant lineup, and a three-step Quick Try. This README is the long-form reference; the site is the friendlier first read.


## Why CodingBooth?

You've containerized your app. You've containerized your build.
But your development environment? Still a mess of system-wide installs, mismatched versions, and onboarding docs no one ever updates?

**CodingBooth fixes that.**

Run a browser-based VS Code workspace, a Jupyter notebook, or even an entire Linux desktop inside a container — with every file owned by you, not root. Your environment lives with the project. **Launch a single command** and it works with your code on every machine.

New teammate joining? Restart the work on a project after months? Run one command and get the exact same environment.
No setup guides. No dependency drift. No "works on my machine."

CodingBooth maps the container's user to **your host UID and GID** — every file you create or modify inside the container is **owned by you on the host**, just as if it were created on your local machine.

![Host-vs-Booth](docs/images/Host-vs-Booth.png)

Your project files are mounted inside the booth as `/home/coder/code`. Everything else inside the booth is isolated from the host and also ephemeral (will be lost when the booth is closed).


### What This Gives You

- **Seamless file access** – Create, edit, and delete files inside the container, then use them on the host with no permission issues.
- **Team-friendly** – Each developer uses their own UID and GID mapping — no more "root-owned" repositories.
- **Project isolation** – Keep toolchains and dependencies inside the container while working directly in your project folder.
- **Portable configuration** – `.booth/**` travels with your repository, ensuring consistent setups across machines.
- **Pre-configured convenience** - multiple pre-configured setups and variants that are ready to use.


## Who Should Use CodingBooth?

CodingBooth provides reproducible, zero-friction development environments for:

- **Development Teams**: Share identical setups to eliminate "works on my machine" issues and onboard instantly.
- **Multi-Project Developers**: Isolate project dependencies in containers to prevent cross-contamination.
- **Educators and Students**: Distribute uniform environments so everyone can focus on learning, not troubleshooting installations.
- **Researchers and Academics**: Pause and resume work months later with guaranteed environment consistency—no rebuilding necessary.
- **Solo Developers and Hobbyists**: Create portable, self-contained workspaces that run anywhere without bloating your host system with less-used toolchains.

Ready to try it? Browse the demos at [codingbooth.io](https://codingbooth.io/) or jump straight to the [Quick Try](#quick-try) section below.

## Support and Requirements

### Support

- Linux
- MacOS
- Windows

- x86 64bit
- ARM 64bit

A few setups and features do not work on every one of these — Android and Flutter on arm64, Kata
isolation off Linux, and others. See **[Compatibility](docs/COMPATIBLE.md)** for the full list.

### Requirements

To **install** (`curl … | bash`): Bash and curl.

To **run** a booth:

- **Docker**, and your user must be able to run `docker info` without sudo.
  - **Linux:** Docker Engine, **rootful**. Rootless Docker and userns-remap are **not supported** — they map your host user to root inside the container, so CodingBooth cannot create a separate `coder` user. `booth` refuses to start if it detects either; `--rootless` skips that check (unsupported; file ownership may be wrong).
  - **macOS / Windows:** Docker Desktop (standard install) works.
- **Podman is experimental.** Docker is the supported engine. `--engine podman` (or `CB_ENGINE=podman`, or `engine = "podman"` in `.booth/config.toml`) runs booths on Podman instead, but it is still being developed and may not have feature parity with Docker (for example Docker-in-Docker is not supported yet). See [Podman support](docs/PODMAN_SUPPORT.md).
- **Apple container is experimental too.** On macOS, `--engine apple` (or `CB_ENGINE=apple`) runs booths on Apple container instead. When it is installed and its service is running, it is also the **default** when you choose no engine (a one-line notice says so); `--engine docker` keeps a run on Docker, and `--dind`/`--egress` runs go to Docker on their own, since Apple container does not support them. Each booth runs in its own VM there: desktop variants get 4 GB by themselves, and `--vm-memory` (or `vm-memory` in `.booth/config.toml`, or `CB_VM_MEMORY`) sets your own amount. See [Apple container support](docs/CONTAINER_SUPPORT.md).

The wrapper itself is a Bash script (Git Bash or WSL on Windows).


## Quick Demo

[![Demo](docs/images/CodingBooth-Demo-Preview.gif)](https://youtu.be/Rvv3UcOqv3c)

Click the image to watch the demo.

In this demo, I show that the project is a Snake game using Zig, but the host does not have the Zig toolchain installed. Once inside the booth, you can modify and build the game using Zig, run it inside the container, and use the resulting cross-platform binary on the host without having the Zig toolchain installed on the host.

### Variants

CodingBooth supports multiple variants (different UIs that share the same underlying environment).

- **Base** — A minimal terminal session.
- **Notebook** — Jupyter Lab with multi-language kernels (Python, Bash, Java, and more).
- **Code Server** — VS Code running in your browser with full extension support.
- **XFCE Desktop** — A full Linux desktop accessible via your browser.
- **KDE Desktop** — A feature-rich Linux desktop with KDE Plasma.
- **Terminal** — A direct bash session in your host terminal (no browser UI). Shortcut for `booth -- bash`.
- **Command passthrough** — Skip the UI entirely. Run any command inside the container with booth `-- <command>` and get the result directly in your terminal.

For detailed variant information, aliases, and desktop configuration, see the **[Variants Guide](docs/BOOTH_VARIANTS.md)**.

#### Example Screenshots

| Base                                                                          | Terminal                                                                             |
|:-----------------------------------------------------------------------------:|:------------------------------------------------------------------------------------:|
| [![Base](docs/images/Booth-Base.png)](docs/images/Booth-Base.png)             | [![Terminal](docs/images/Booth-Bash.png)](docs/images/Booth-Bash.png)                |
| `booth --variant base`                                                        | `booth --variant terminal`                                                           |

| Notebook                                                                      | Code Server                                                                          |
|:-----------------------------------------------------------------------------:|:------------------------------------------------------------------------------------:|
| [![Notebook](docs/images/Booth-NoteBook.png)](docs/images/Booth-NoteBook.png) | [![Code Server](docs/images/Booth-CodeServer.png)](docs/images/Booth-CodeServer.png) |
| `booth --variant notebook`                                                    | `booth --variant codeserver`                                                        |

| XFCE Desktop                                                                  | KDE Desktop                                                                          |
|:-----------------------------------------------------------------------------:|:------------------------------------------------------------------------------------:|
| [![XFCE](docs/images/Booth-XFCE.png)](docs/images/Booth-XFCE.png)             | [![KDE](docs/images/Booth-KDE.png)](docs/images/Booth-KDE.png)                       |
| `booth --variant desktop-xfce`                                                | `booth --variant desktop-kde`                                                        |

A lightweight **LXQt** desktop is also available: `booth --variant desktop-lxqt`.


## Quick Try

### Install CodingBooth

```bash
curl -fsSL https://codingbooth.io/install.sh | bash
```

> **Note:** The `booth` script operates relative to its own location, not the current working directory. You can run `/path/to/project/booth` from anywhere.

For the full install/uninstall reference — shell function, wrapper, binary, `.booth/`, lock file, and shared cache — see **[booth install](docs/BOOTH_INSTALL.md)**.

### Try with an example

CodingBooth provides several ready-to-use examples to get you started.

1. **List available examples**:
   ```bash
   booth example list
   ```

2. **Try an example**:
   ```bash
   booth example try <example-name> <folder>
   ```

3. **Start the booth**:
   ```bash
   cd <folder>
   booth
   ```

At this point, you can inspect the code, modify it, then build and run it. Inside the booth,
`just --list` shows project recipes when the example ships a Justfile (`just run`, `just test`, …).
**NOTE:** Visit http://localhost:10000 in your browser to access the UI (except for command mode).

Not sure which example to start from? See **[Examples](EXAMPLES.md)** — the full catalog, grouped and with a walk-through of three that show the range. For the specific CodingBooth advantage each workspace showcases, see **[What Each Example Demonstrates](docs/EXAMPLES_ADVANTAGES.md)**.

### Try with `booth config ...`

CodingBooth provides `config` and `template` commands to quickly create a new project.

The v0.86.0 catalog contains **223 templates and 377 extensions across 9 categories**,
with **369 setup scripts** and **24 install scripts**. See the
[catalog inventory](docs/UNDERSTAND_SETUPS.md#catalog-inventory) for the breakdown and counting method.

1. **List templates**:
   ```bash
   booth template list
   ```

2. **Create a new project** (interactive TUI):
   ```bash
   booth config
   ```
   Or use CLI mode:
   ```bash
   booth config --no-tui --select java+maven+m2/scala --select claude-code+auto-accept
   ```
   This will set up a booth with:
   - Java
   - Maven
   - bind .m2 folder from host
   - Scala
   - Claude Code
   - Claude Code auto accept

3. **Start the booth**:
   ```bash
   booth
   ```

Explore more with `booth template help` and `booth config help`. See **[booth config documentation](docs/BOOTH_CONFIG.md)** for the full guide.

### Updating

```bash
booth install             # Update to latest version
booth install <version>   # Install a specific version (positional argument)
```


# Table of Contents

- [Why CodingBooth?](#why-codingbooth)
- [Who Should Use CodingBooth?](#who-should-use-codingbooth)
- [Quick Demo](#quick-demo)
- [Quick Try](#quick-try)
- [Common Flags](#common-flags)
- [Command Passthrough](#command-passthrough)
- [Built-in Tools](#built-in-tools)
- [Customization](#customization)
- [How It Works](#how-it-works)
- [Documentation](#documentation)
- [Troubleshooting](#troubleshooting)
- [Developer Setup](#developer-setup)
- [Guidance & Limitations](#guidance--limitations)
- [Community & Feedback](#community--feedback)


## Common Flags

```shell
booth [flags] [-- command...]
```

| Flag                 | Description                                                                      |
|----------------------|----------------------------------------------------------------------------------|
| `--variant <name>`   | Select container variant (base, notebook, codeserver, desktop-xfce, desktop-kde, desktop-lxqt) |
| `--port <port>`      | Host port mapping (number, `NEXT[:base]`, or `RANDOM[:base]`)                    |
| `--name <name>`      | Set container name (supports `{port}` / `{project}` / `{variant}` placeholders)  |
| `--build-arg <arg>`  | Pass build argument to Docker                                                    |
| `-v <host:container>`| Bind mount a file or folder into the container                                   |
| `--`                 | Separator: everything after runs as a command inside the container                |
| `--dind`             | Enable Docker-in-Docker mode (privileged: booth asks first — [why](docs/BOOTH_SECURITY.md)) |
| `--dind-allowed`     | Start a `--dind` booth without asking (command line only)                        |
| `--privileged-allowed` | Start without asking when run-args can reach the host (`--privileged`, `docker.sock`, …) |
| `--keep-alive`       | Preserve container after exit (resume with `booth start <name>`)                 |
| `--persist-home`     | Persist `/home/coder` across sessions using a Docker named volume                |
| `--egress`        | Restrict outbound network to allowlisted domains                                 |
| `--daemon`           | Run container in background                                                      |
| `--no-browser`       | Do not open the booth UI in a browser when it comes up (on by default)           |
| `--silence-build`    | Suppress build/startup output; a build keeps one transient status line           |
| `--quiet`, `-q`      | Hide lifecycle messages (implies `--silence-build` and `--no-browser`)           |
| `--writable-booth`   | Allow writing to `.booth/` inside the container (read-only by default)            |
| `--show-run-time [epoch]` | Display elapsed session time in the lifecycle panel ([details](docs/BOOTH_RUNTIME.md)) |
| `--show-count-down <epoch>` | Display countdown timer to a deadline ([details](docs/BOOTH_RUNTIME.md))         |
| `--count-down-exit-code <code>` | Exit code when countdown expires (default: 0) ([details](docs/BOOTH_RUNTIME.md)) |
| `--console-spec <shared\|cache>` | Save the Console UI's layout/tabs back to `.booth/console.json` (`shared`) or `.booth/.tmp/console.json` (`cache`) as they change ([details](docs/BOOTH_CONSOLE.md)) |
| `--log-time`         | Prefix progress messages with timestamps (HH:MM:SS)                              |
| `--leave-tmp-on-exit`| Preserve `.booth/.tmp/` contents on exit for debugging                            |
| `--keep-tmp-on-start`| Preserve `.booth/.tmp/` from previous session on start                            |
| `--dryrun`           | Print docker commands without executing                                          |
| `--rootless`         | Skip the Linux rootless/userns-remap refusal (unsupported; try anyway)           |
| `--engine <docker\|podman>` | Container engine to use (default: `docker`; `podman` is experimental — [details](docs/PODMAN_SUPPORT.md)) |

Additional Docker pass-through flags (`-e`, `-p`, etc.) can be set via `run-args` in `.booth/config.toml`. For the full flag reference, see **[booth run documentation](docs/BOOTH_RUN.md)**.

### Wrapper vs Binary

The `booth` script is a **wrapper** that manages the underlying `codingbooth` binary:

| Command            | What it shows                               |
|--------------------|---------------------------------------------|
| `booth help`     | Wrapper help (install, update, cache, etc.) |
| `booth --help`   | Binary help (run flags, variants, etc.)     |
| `booth version`  | Wrapper + binary version info               |
| `booth --version`| Binary version only                         |

### Additional Commands

- **Install & uninstall:** `booth install`, `booth update`, `booth uninstall`, `booth tools-cache` — see **[booth install](docs/BOOTH_INSTALL.md)**
- **Run without a project `.booth`:** `booth express` — see **[Express](docs/BOOTH_RUN.md#express)**
- **Templates & scaffolding:** `booth template list`, `booth config` — see **[booth config](docs/BOOTH_CONFIG.md)**
- **Build & publish:** `booth build`, `booth build --push` — see **[booth build](docs/BOOTH_BUILD.md)**
- **Container lifecycle:** `booth start`, `booth stop`, `booth list`, `booth prune` — see **[booth lifecycle](docs/BOOTH_LIFECYCLE.md)**
- **Copy & inspect:** `booth cp`, `inspect`, `stats`, `top`, `diff`, `wait` — see **[booth tools](docs/BOOTH_TOOLS.md)** or `booth --help --detail`.
- **Connect to running booth:** `booth shell`, `booth exec` — see **[booth connect](docs/BOOTH_CONNECT.md)**
- **Messaging:** `booth message send`, `booth message list` — see **[booth message](docs/BOOTH_MESSAGE.md)**
- **Examples:** `booth example list`, `booth example try` — see **[booth example](docs/BOOTH_EXAMPLE.md)**
- **Showcases:** `booth showcase list`, `booth showcase import` — see **[booth showcase](docs/BOOTH_SHOWCASE.md)**


## Command Passthrough

Use `--` to run commands inside the container and exit:

```shell
booth -- make test
booth -- echo "Hello from container"
booth -- 'python -c "print(1 + 1)"'
```

Everything after `--` is one shell command line run under the container's login shell, so shell
operators work but quoting does not survive — wrap a command that carries its own quotes in a
single quoted argument, as in the third example. Details in
[docs/BOOTH_RUN.md](docs/BOOTH_RUN.md#command-mode----cmd).

Exit codes are forwarded — booth exits with the same code as the command.

Combine with `--silence-build` for clean scripted output:

```shell
> booth --silence-build -- echo "Hello"
Hello
```

To run a command in the **project booth** (reuse it if it is already up, bring it up if not):

```shell
> booth exec --silence-build --run -- ./build.sh
Building viewmd v0.6.0
  -> ./viewmd (9.7M)
Done.
```


## Built-in Tools

Every CodingBooth image comes with a carefully selected set of command-line tools for productivity, scripting, and troubleshooting.
These essentials are preinstalled so you can start working immediately — no extra setup required.

### Included Tool Categories

- **Shells & Process Management**
  `bash`, `zsh`, `tini`

- **Networking & Transfers**
  `curl`, `wget`, `httpie`

- **Source Control & GitHub Integration**
  `git`, `gh` (GitHub CLI), `tig`, `lazygit` (terminal UI for git), `differ` (review what an agent changed)

- **Editors & File Browsers**
  `ttt` (the default editor, with LSP), `nano`, `tilde` (menu-driven, Windows-style keys), `mc` (Midnight Commander), `spf` (superfile, file manager), `less`, `viewmd` (Markdown viewer in a browser), `glow` (Markdown viewer in the terminal)

- **Secrets & Environment**
  `folio` (EnvFolio: texts and secrets as environment variables, on `pass`)

- **Task runners**
  `just` (run recipes from a Justfile)

- **Data Processing & Formatting**
  `jq`, `yq`, `tree`

- **Compression & Archiving**
  `unzip`, `zip`, `xz-utils`

- **System Utilities**
  `ca-certificates`, `locales`, `sudo`

---

> Each variant extends this base toolset — for example,
> `notebook` adds Jupyter, and `codeserver` adds a web-based IDE.
> You can also customize your setup by adding additional packages in your Dockerfile.


## Customization

CodingBooth is highly customizable. You can tailor how your environments run by adjusting configuration files or using runtime flags.

- **[Booth Customization Guide](docs/BOOTH_CUSTOMIZATION.md)** — Setup scripts, install scripts, templates, and reusable recipes.
- **[Boothfile Reference](docs/implementations/BOOTHFILE.md)** — The simplified, script-like format for defining container environments.
- **[Home Directory Guide](docs/BOOTH_HOME.md)** — Seeding dotfiles, credentials, and home directory precedence rules.
- **[Console Layout Guide](docs/BOOTH_CONSOLE.md)** — Checking in the Console UI's (the Booth console web UI, base variant's browser terminal) starting split layout and pre-opened Web view tabs.

### The `.booth/` Folder (Quick Overview)

All booth configuration lives in a single `.booth/` folder in your project root:

```
my-project/
└── .booth/
    ├── config.toml     # Launcher configuration
    ├── console.json    # Console UI's starting layout (optional)
    ├── favicon/        # Browser-tab icon (optional): favicon.svg, favicon.png, or favicon.ico
    ├── Boothfile       # Simplified build script (optional, preferred)
    ├── Dockerfile      # Custom Docker build (optional, fallback)
    ├── .env            # Personal env vars (optional, gitignored)
    ├── setups/         # Custom setup scripts (optional)
    ├── home/           # Team-shared home directory files (optional)
    ├── cache/          # Local persistent state (optional, gitignored)
    └── tools/          # Managed by booth wrapper (auto-created)
```

The booth tab shows the CodingBooth mark. A file in `.booth/favicon/` replaces it on every variant's Web UI (Console, code-server, notebook, desktop). `favicon.svg` wins, then `favicon.png`, then `favicon.ico`. See [Tab icon](docs/BOOTH_UI_OVERLAY.md#tab-icon).

>  **Read-only by default:** The `.booth/` folder is mounted **read-only** inside the container to prevent accidental or malicious modifications to your configuration. Use `--writable-booth` if you need to edit `.booth/` files from inside the container.
>
>  On Windows, `booth config` also stamps `.booth/` and the `booth` wrapper so they read back as `coder` rather than `root` inside the booth. They stay read-only — see [How It Works](docs/HOW_IT_WORKS.md).
>
>  **Local cache:** The `cache/` directory persists files (like shell history) across container sessions. Its structure mirrors the container filesystem and files are automatically bind-mounted. See **[Local Cache Guide](docs/BOOTH_LOCALCACHE.md)**.

---


## How It Works

CodingBooth mirrors your host identity inside the booth — you work as yourself, not as root. This results in a seamless development environment with no permission headaches.

Whoever the user is on your host, the booth will run as the `coder` user.

Only your project folder is mounted inside the booth as `/home/coder/code`.

The files in the `.booth` folder will be mounted inside the booth as `/home/coder/code/.booth` but will be made read-only by default. You can use `--writable-booth` to make them writable.

To learn more about how CodingBooth achieves this, data persistence rules, and in-container documentation, see the **[How It Works Guide](docs/HOW_IT_WORKS.md)**.

For setup script conventions and implementation details, see the **[Booth Setup Guide](docs/BOOTH_SETUP.md)**.

#### For AI Agents

If you're using an AI coding assistant inside a CodingBooth, the agent can find instructions at:

- `/opt/codingbooth/AGENT.md` — the canonical location

This file provides operational instructions specifically for AI agents working inside the container — covering persistence rules, setup patterns, and how to properly configure the environment.

**Optional:** Create a symlink in the home directory so your AI agent discovers it automatically. Add to `.booth/startup.sh`:

```bash
# Link for your AI agent (choose the one you use)
ln -sf /opt/codingbooth/AGENT.md /home/coder/CLAUDE.md      # Anthropic Claude
ln -sf /opt/codingbooth/AGENT.md /home/coder/COPILOT.md     # GitHub Copilot
ln -sf /opt/codingbooth/AGENT.md /home/coder/CURSOR.md      # Cursor IDE
ln -sf /opt/codingbooth/AGENT.md /home/coder/GPT.md         # OpenAI GPT/ChatGPT
ln -sf /opt/codingbooth/AGENT.md /home/coder/GEMINI.md      # Google Gemini
ln -sf /opt/codingbooth/AGENT.md /home/coder/CODEIUM.md     # Codeium/Windsurf
ln -sf /opt/codingbooth/AGENT.md /home/coder/WARP.md        # Warp terminal
```


## Documentation

User-facing guides:

- **[Developing in a Booth](docs/USER_GUIDE.md)** — Start here if the project already has a booth: a working day, task by task, with links into the docs below
- **[Setting Up a Booth](docs/SETUP_GUIDE.md)** — Start here if you are creating or maintaining a project's `.booth/`: tools, runtime, credentials, change, prove, hand off
- **[Examples](EXAMPLES.md)** — Install, run your first example, the full catalog, and which setups support version pinning
- **[booth install](docs/BOOTH_INSTALL.md)** — Install and uninstall every layer: shell function, wrapper, binary, `.booth/`, lock file, shared cache
- **[booth run](docs/BOOTH_RUN.md)** — Running containers: image selection, config files, run modes, ports, DinD, TLS. [Express](docs/BOOTH_RUN.md#express) runs from arguments and leaves the project's `.booth` unread.
- **[Security](docs/BOOTH_SECURITY.md)** — What the booth isolates, what it does not, and when booth asks before starting
- **[Container engines](docs/BOOTH_ENGINES.md)** — Docker, Podman, and Apple container: what each supports, and where a way out of the booth lands
- **[Compatibility](docs/COMPATIBLE.md)** — Setups, templates and features that do not work, or only partly work, on arm64, Windows, macOS, or some engines
- **[booth on a git worktree](docs/BOOTH_WORKTREE.md)** — `booth --worktree <name>`: run on a worktree, created when needed
- **[booth profiles](docs/BOOTH_PROFILES.md)** — Named `config.toml` / `.env` overlays (`--profile dev`): layout, selection, merge rules
- **[booth config](docs/BOOTH_CONFIG.md)** — Template-driven project scaffolding
- **[booth build](docs/BOOTH_BUILD.md)** — Build and publish booth images to a container registry
- **[booth example](docs/BOOTH_EXAMPLE.md)** — Pre-built example workspaces
- **[booth showcase](docs/BOOTH_SHOWCASE.md)** — Browse and import booths published on CodingBooths.online
- **[booth lifecycle](docs/BOOTH_LIFECYCLE.md)** — Container lifecycle: keep-alive, start, stop, restart, remove, prune, logs
- **[booth record](docs/BOOTH_RECORD.md)** — Session recording (`--record`): commands, terminal output, file snapshots, ports
- **[booth tools](docs/BOOTH_TOOLS.md)** — Copy files and inspect booth state
- **[booth connect](docs/BOOTH_CONNECT.md)** — Connect to running booths: open a shell or run commands
- **[booth variants](docs/BOOTH_VARIANTS.md)** — Variant details, aliases, desktop configuration, clipboard, and use cases
- **[booth home](docs/BOOTH_HOME.md)** — Home directory customization: seeding, overrides, credentials
- **[booth persist-home](docs/BOOTH_PERSIST_HOME.md)** — Persist entire home directory across sessions via Docker volume
- **[booth cache](docs/BOOTH_LOCALCACHE.md)** — Local persistent state: shell history, tool configs across sessions
- **[In and out of the booth](docs/IN-OUT.md)** — Every way to put or connect things outside `/home/coder/code`: build, mount, copy, env, network
- **[booth expose](docs/BOOTH_EXPOSE.md)** — Runtime port tunneling: expose container ports to the host without restarting
- **[booth message](docs/BOOTH_MESSAGE.md)** — Send interactive messages and toast notifications to booth users
- **[Sound from a booth](docs/BOOTH_AUDIO.md)** — `host-audio`: play through the host's speakers (Linux hosts); `browser-audio`: play in the browser tab (any host)
- **[booth runtime](docs/BOOTH_RUNTIME.md)** — Session timers: elapsed time and countdown to shutdown
- **[booth tmp](docs/BOOTH_TMP.md)** — Ephemeral runtime state: `.booth/.tmp/` lifecycle and debugging

For deeper technical details on how CodingBooth works internally, see [docs/implementations/](docs/implementations/):

- **[Booth Init](docs/implementations/BOOTHINIT.md)** — Template-driven project scaffolding (`booth config` and `booth template`)
- **[Booth Lifecycle](docs/implementations/BOOTH_LIFECYCLE.md)** — Container lifecycle management implementation
- **[Examples](docs/implementations/EXAMPLES.md)** — Examples system and release workflow
- **[What Each Example Demonstrates](docs/EXAMPLES_ADVANTAGES.md)** — Every example workspace and the advantage it showcases
- **[Deploying the Site](docs/DEPLOY_SITE.md)** — How codingbooth.io is published (auto-deploy to DreamHost, short example links)
- **[Wrapper](docs/implementations/WRAPPER.md)** — The booth wrapper script that manages binary downloads and verification
- **[User Permissions](docs/implementations/USER_PERMISSIONS.md)** — UID/GID mapping between host and container
- **[Desktop + noVNC](docs/implementations/DESKTOP_NOVNC.md)** — VNC server and browser-based desktop access
- **[Variant Selection](docs/implementations/VARIANTS.md)** — How variants and aliases are resolved
- **[Docker-in-Docker](docs/implementations/DIND.md)** — Running Docker inside CodingBooth
- **[Egress](docs/implementations/EGRESS.md)** — Egress filtering with Envoy proxy and iptables
- **[Booth-in-Booth](docs/implementations/BOOTH_IN_BOOTH.md)** — Nested booth detection and opt-in mechanism


## Troubleshooting

### "Docker not found" or "Cannot connect to Docker daemon"

```bash
# Docker must be installed, running, and usable without sudo
docker info
```

On Linux, permission denied usually means you are not in the `docker` group:

```bash
sudo usermod -aG docker $USER
# Then log out and back in
```

On macOS/Windows, start Docker Desktop and wait until it is ready.

### "CodingBooth cannot run on Linux rootless Docker" (or userns-remap)

Linux rootless Docker and userns-remap are not supported. They map your host user to root inside the container, so CodingBooth cannot create `coder`. Use rootful Docker on Linux, or Docker Desktop on macOS/Windows.

To try anyway (unsupported; files may be owned wrongly):

```bash
booth --rootless
```

### "Permission denied" on project files

This usually means the container's user doesn't match your host user. CodingBooth handles this automatically, but if you see issues:

```bash
# Check your UID/GID
id

# Verify booth is passing them correctly
booth --dryrun --verbose | grep HOST_UID
```

### "Port already in use"

```bash
# Find what's using the port
lsof -i :10000

# Use a different port
booth --port 10001

# Or let CodingBooth find the next available port
booth --port NEXT

# ...starting the search from a chosen base
booth --port NEXT:20000
```

> **Running several booths of the same project?** Just run `booth` again — the port
> auto-advances (`--port` defaults to `NEXT`) and the container name auto-suffixes
> with the port on collision (`myproj` → `myproj-12000`). For an explicit unique
> name use a placeholder: `booth --name '{project}-{port}'`.
> See [booth run](docs/BOOTH_RUN.md#ports).

### "Container exits immediately"

Common causes:
- **Command failed** — Check the exit code and logs
- **Missing dependencies** — Ensure your Dockerfile installs everything needed
- **Syntax error in startup script** — Check `.booth/startup.sh`

```bash
# Debug by getting a shell instead
booth --variant base

# Check container logs
docker logs <container-name>
```

### "Build takes forever" / "Downloading same packages every time"

Your Dockerfile might not be using layer caching effectively:
- Put rarely-changing commands first
- Use `COPY requirements.txt` before `RUN pip install`
- Don't run `apt-get update` and `apt-get install` in separate layers

### Desktop variant shows black screen

- Wait a few seconds — VNC server takes time to start
- Check `~/.vnc/*.log` inside the container for errors
- Verify dbus is running: `pgrep dbus-daemon`

### "Network timeout" when installing packages

If behind a corporate proxy:
```toml
# .booth/config.toml
run-args = [
    "-e", "HTTP_PROXY=http://proxy.company.com:8080",
    "-e", "HTTPS_PROXY=http://proxy.company.com:8080"
]
```

### Still stuck?

1. Try `--verbose` for detailed debug output
2. Use `--dryrun` to see the exact Docker command
3. Check [GitHub Issues](https://github.com/NawaMan/CodingBooth/issues) for similar problems
4. Open a new issue with your config and error message


## Developer Setup

If you're contributing to CodingBooth, run the onboarding script to set up git hooks:

```bash
./on-board-me.sh
```

This activates a **pre-commit hook** that keeps the version lines consistent. `README.md` and `CODINGBOOTH.md` show the
last stable release, while `version.txt` holds the version in development (e.g. `0.86.0--rc1`): on a stable
`version.txt` the README must match it exactly, and on an `--rc` it must show a release no newer than it.
The hook only triggers when one of those files is staged — it won't interfere with unrelated commits.

---


## Guidance & Limitations

- **Host file ownership:** All files in your project folder remain owned by your host user — no "root-owned" files. That remap needs rootful Docker on Linux (or Docker Desktop on macOS/Windows). Linux rootless Docker and userns-remap are not supported.
- **Consistent user mapping:** Each container automatically creates a matching user and group via `booth-entry`.
- **Cross-OS caveats:** CodingBooth doesn't abstract away all host OS differences — things like line endings, symlinks, or file attributes may still vary between platforms.

### Security Considerations

CodingBooth is designed for development environments, not production workloads. Key security aspects:

| Aspect               | Behavior                                                                  |
|----------------------|---------------------------------------------------------------------------|
| **User privileges**  | Processes run as unprivileged `coder` user, not root                      |
| **Sudo access**      | `coder` has passwordless sudo (for installing packages); `--sudo false` turns it off |
| **File ownership**   | Files match your host UID/GID. Only `sudo` in the booth can create root-owned files |
| **`.booth/` config** | Read-only inside the container by default (`--writable-booth` to opt out) |
| **Code folder**      | Read-write: files written in the booth (git hooks, build files) can run on the host when you next use the folder there |
| **Network**          | Full network access by default: the internet, your LAN, host services on `0.0.0.0`, and **other booths**, whose UIs have no password unless `--public` is used ([details](docs/BOOTH_SECURITY.md#network-reach)) |
| **Booth isolation**  | Optional `--booth-isolation kata` runs the booth in its own VM (experimental) — see [Choosing a level](docs/BOOTH_SECURITY.md#isolation-levels) |
| **Egress**   | Optional `--egress` mode restricts outbound connections to allowlisted domains via Envoy proxy + iptables ([details](docs/implementations/EGRESS.md)) |
| **DinD mode**        | Privileged sidecar — host-root-equivalent; booth asks before starting one |
| **Host-escape run-args** | `--privileged`, `--pid=host`, a `docker.sock` mount, … — booth asks first ([details](docs/BOOTH_SECURITY.md)) |

**Best practices:**
- Don't run untrusted code in CodingBooth containers
- Avoid mounting sensitive host directories beyond what's needed
- Use `--egress` to restrict egress when running third-party or untrusted dependencies
- DinD mode grants significant privileges — use only when needed
- Read **[Security](docs/BOOTH_SECURITY.md)** before running a booth from a repo you do not trust

> **Note:** CodingBooth prioritizes developer experience over strict isolation. For production containers or multi-tenant environments, use standard Docker security practices.

### JetBrains IDE Licensing in Containers

JetBrains activation is stored as a machine-specific token. When you run an IDE backend inside a container, a fresh container may be treated as a new machine, so you may be asked to sign in again unless IDE state is persisted.

**Recommended approaches:**
- **JetBrains Gateway (preferred):** license checked on your local machine; container backend doesn't store license data.
- **Persistent volumes:** mount configs/caches/plugins if you run a full GUI IDE inside the container.
- **License Vault:** for short-lived containers / multi-machine scenarios.

---


<!-- SYNC: keep this section in sync with the "Community & Feedback" section in /site/index.html (#community) -->
## Community & Feedback

CodingBooth is built to meet **real developer needs** — simple, reproducible, and flexible without unnecessary complexity.
Your feedback and contributions help it evolve and stay relevant for everyone.

### Issues & Contributions

- **Report Bugs & Request Features:** Use the **[Issues page](https://github.com/NawaMan/CodingBooth/issues)** to report bugs, request features, or suggest improvements.
- **Pull Requests:** PRs are always welcome — but I reserve the right to reject any PR that doesn't align with my vision for the project.
- **Discussions:** Have a creative idea, workflow, or enhancement to share? Open an issue or discussion — I'd love to hear it.
- **Direct Contact:** Prefer to reach out directly? Feel free to contact me through any of the links below.

### Support & Appreciation

If CodingBooth has saved you time, simplified your setup, or made development more enjoyable, please consider supporting the project:

- **[Sponsor me on GitHub](https://github.com/sponsors/NawaMan)**
- **[Buy me a coffee](https://buymeacoffee.com/NawaMan)**

Your encouragement keeps this project active — and might even help with my kids' college fund.

### Connect

Stay in touch or follow updates, insights, and development notes:

- **Twitter/X:** [@nawaman](https://x.com/nawaman)
- **LinkedIn:** [nawaman](https://www.linkedin.com/in/nawaman/)
- **Blog:** [nawaman.net/blog](https://nawaman.net/blog/)

---

> Every issue, idea, and pull request — big or small — helps make CodingBooth better for everyone.
> Thank you for being part of the community!
<!-- /SYNC -->

