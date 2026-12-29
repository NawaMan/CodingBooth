# Docker-in-Docker (DinD) Example

This example runs a full Docker engine inside a CodingBooth without ever touching your host's Docker socket. With `dind = true`, a DinD sidecar container runs its own Docker daemon, and `start-server.sh` builds an image and runs a Python `http.server` container on port 8080, all nested inside the booth. Because the containers live in a nested daemon rather than on your host, you get full `docker build`/`docker run` without bind-mounting `/var/run/docker.sock`, and your host's Docker is never touched: fill the image cache, wedge the daemon, spawn a swarm of containers, then throw it all away by stopping the booth. The sidecar is privileged, though, so only let code you trust drive it. On rootless Podman a breakout lands as your own user rather than root.

## Table of Contents

- [Quick Start](#quick-start)
- [Why Run Docker-in-Docker in CodingBooth?](#why-run-docker-in-docker-in-codingbooth)
- [Architecture](#architecture)
- [Scripts](#scripts)
- [Configuration](#configuration)


## Why Run Docker-in-Docker in CodingBooth?

Running Docker inside CodingBooth keeps your container workloads **apart from your host's Docker**:

| Benefit                  | Description                                                                                                              |
|--------------------------|--------------------------------------------------------------------------------------------------------------------------|
| **No Socket Sharing**    | Your host Docker socket stays private: the booth has no direct line to your host's Docker or its state.               |
| **Reproducibility**      | Every developer gets the same Docker environment. No version mismatches, no conflicting images or networks.             |
| **Isolation**            | All images, containers, and networks live inside the booth. Host system stays clean.                                    |
| **Safe Experimentation** | Break things freely. Corrupt your Docker state? Just restart the booth. No impact on host or other projects.            |
| **Clean Teardown**       | When you're done, everything disappears. No orphaned containers, dangling images, or zombie networks on your host.      |
| **CI/CD Ready**          | The same containerized environment runs locally and in CI pipelines, eliminating environment drift.                     |

This is the foundation for running Kubernetes (KIND), building multi-container apps, or any Docker-based workflow without touching your host's Docker. It is not a security boundary: the sidecar is privileged, so run only code you trust (see [Security](https://github.com/NawaMan/CodingBooth/blob/main/docs/BOOTH_SECURITY.md)).

## Quick Start

```bash
# Start the workspace
cd examples/booths/dind-example
../../codingbooth

# Inside the workspace, Docker is ready:
docker run hello-world

# Build and run the example server:
just --list
just start           # ./start-server.sh
just check           # ./check-server.sh
curl localhost:8080
just stop            # ./stop-server.sh
```

Booth asks `Start this booth? [y/N]` before it starts: the DinD sidecar is privileged, so code
in the booth can use it to reach your host as root. Answer `y` for code you trust. From a script or CI
with no terminal, add `--dind-allowed` instead. See [Security](https://github.com/NawaMan/CodingBooth/blob/main/docs/BOOTH_SECURITY.md).

## Architecture

```
Host
└── DinD sidecar container
    ├── Docker daemon (:2375)
    │   └── Your containers (http-server, etc.)
    └── Workspace container (shares DinD network)
        ├── Docker CLI (connects to sidecar)
        └── Your code mounted at /home/coder/code
```

The DinD sidecar runs a full Docker daemon. The workspace container connects to it via the shared network, so `docker` commands work seamlessly.

## Scripts

| Script                 | Description                                                                     |
|------------------------|---------------------------------------------------------------------------------|
| `./start-server.sh`    | Builds the http-server image and starts it in daemon mode with port forwarding |
| `./stop-server.sh`     | Stops the http-server container and closes port forwarding                     |
| `./check-server.sh`    | Checks if the server is running (green checkmark if up, red X if down)         |
| `./test-on-container.sh` | Tests start/check/stop scripts inside the container                          |

## Configuration

`.booth/config.toml`:
```toml
variant  = "desktop-xfce"
dind     = true
run-args = [
    "-p", "8080:8080",
    "-p", "3000:3000",
]
```

Setting `dind = true` automatically:
- Creates a DinD sidecar container with a Docker daemon
- Creates a network connecting the sidecar and workspace
- Configures the workspace to use the sidecar's Docker daemon

## Cleanup

Just stop the booth — the DinD sidecar, network, and all containers inside are cleaned up automatically.

## With Claude Code

[Claude Code](https://docs.claude.com/en/docs/claude-code) is installed in this booth
(`claude-code+auto-accept+token-credential`). Start the booth as usual and run `claude` in a
terminal inside it. With `auto-accept` it works without asking at each step; destructive git
commands stay denied.

It needs a Claude login, which reaches the booth in one of three ways:

| Your host | What to do |
| --- | --- |
| Linux, `claude` already logged in | nothing: the booth uses the host's login, mounted read-only |
| any system, with a token | start the booth with `CLAUDE_CODE_OAUTH_TOKEN` set (`claude setup-token` creates one) |
| anything else (macOS, or no login yet) | run `/login` in the booth, once for this folder |

The details of each way, with [EnvFolio](https://github.com/NawaMan/EnvFolio) for the token, are in
[Claude Code in a Booth: Logging in](https://github.com/NawaMan/CodingBooth/blob/main/docs/demos/claude/README.md#logging-in).
Not using Claude? Ignore it: it runs only when you start it. To take it out of the booth, run
`booth config --no-tui --overwrite --remove-select claude-code`.
