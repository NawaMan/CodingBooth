# KinD (Kubernetes in Docker) Example

This example runs a full Kubernetes cluster entirely inside a CodingBooth using KinD on top of Docker-in-Docker. `start-cluster.sh` creates a KinD cluster in the DinD sidecar and `deploy-app.sh` deploys a sample nginx app on NodePort 30080 (plus a buildable hello-service on 30081) — viewable right in the console UI's own tabs (no desktop or browser needed), and `k9s` gives you a live TUI view of the cluster from the terminal. The whole cluster — control plane, nodes, and pods — is nested inside the booth, so you get a throwaway Kubernetes environment without installing kind, kubectl, or a single container runtime on your own machine. Kick the tires on manifests, ingress, and NodePorts, then delete the entire cluster by stopping the booth — no lingering `~/.kube` config, no orphaned Docker networks, no "why is my laptop running eight etcd pods" surprise later. It's a real cluster you can be genuinely careless with.

This is a plain (non-desktop) booth, using the multi-pane console UI rather than a full remote desktop — `.booth/console.json` defaults it to a "Left Main" layout, with the left pane pre-opened to three tabs (the Markdown viewer, nginx, and hello-service) and the other two panes forced to plain terminals. The nginx/hello-service tabs show a connection error until `start-cluster.sh`/`deploy-app.sh`/`deploy-hello.sh` below have actually run — reload the browser page once they have.

## Quick start

```bash
# 1. Launch the booth
cd examples/kind-example
../../codingbooth

# 2. Inside the booth — create the cluster
just --list
just cluster             # ./start-cluster.sh

# 3. Deploy the sample nginx app (NodePort 30080)
just backend             # ./deploy-app.sh

# 4. Verify it works (inside the booth)
curl http://localhost:30080

# 5. Deploy the hello-service too (NodePort 30081)
just hello               # ./deploy-hello.sh
curl http://localhost:30081
curl http://localhost:30081/health

# 6. Check, then clean up
just check               # ./check-cluster.sh (`just check down` after stopping)
./remove-hello.sh
./remove-app.sh
just stop                # ./stop-cluster.sh
```

From the host, the same recipes run in the booth for you (`just cluster` starts it if needed and
keeps it, with its DinD sidecar, running afterwards — the cluster lives in that sidecar).

See [Viewing services](#viewing-services) for how to open these as tabs right in the console UI.

## How it works

The workspace uses the **sidecar DinD** approach:

1. A DinD sidecar container runs the Docker daemon
2. The workspace container connects to it via `DOCKER_HOST=tcp://dind:2375`
3. KinD creates Kubernetes nodes as containers inside the DinD sidecar
4. The workspace can access K8s API and services via the DinD sidecar's hostname

```
Host
└── Workspace container (this)
    │   - has kubectl, kind installed
    │   - DOCKER_HOST=tcp://{dind}:2375
    │
    └── DinD sidecar (same network)
        └── Docker daemon
            ├── kind-control-plane container
            │   - K8s API on :6443
            │   - NodePorts on :30080-30084
            └── (K8s pods run inside)
```

## Network

The workspace shares DinD's network namespace (`--network container:dind`), which means:
- **`localhost` inside the workspace = `localhost` inside DinD**
- No hostname configuration needed — just use `localhost`

NodePorts need `extraPortMappings` in kind config to be accessible.
The `start-cluster.sh` script configures this automatically.

### With the DinD sidecar in a Kata VM (`--dind-isolation`, experimental)

On Linux with KVM and Kata Containers installed, the cluster can run in a DinD sidecar that is its own
VM, so a way out of the cluster's privileged node containers lands in that VM rather than on your
machine:

```bash
../../codingbooth --dind-isolation --dind-vm-memory 4g    # kind wants more than the VM's default 2 GB
```

Everything above works unchanged — `just cluster`, `kubectl`, `curl localhost:30081`. The VM has a
network of its own, so the workspace no longer shares DinD's namespace: it joins the DinD network
instead, and `booth--dind-forward` puts each port the sidecar publishes (6443, 80, 443, 30080-30084)
back on the workspace's `localhost`. Setup and limits:
[Security → Contain it](../../../docs/BOOTH_SECURITY.md#dind-isolation).

## Exposed ports

The following ports are pre-mapped and accessible via `http://localhost:{port}`:

| Port        | Purpose                |
|-------------|------------------------|
| 6443        | Kubernetes API server  |
| 80          | HTTP (for ingress)     |
| 443         | HTTPS (for ingress)    |
| 30080-30084 | NodePort services      |

## Viewing services

No desktop or browser here — the console UI's own tabs can load a web page directly.
The left pane already opens both by default (see `.booth/console.json`):

- `booth:30080` — nginx welcome page
- `booth:30081` — hello-service

To open another port yourself, click a pane's "+" (new tab), then type into its
address bar — `booth:<port>` is the console's shorthand for "this booth, this port",
the same thing typing `http://booth:<port>` does.

These are only reachable from *inside* the booth — the ports aren't published to your
host machine by default. If you want that too, add `-p 30080:30080` (and any other
NodePort you use) to `run-args` in `.booth/config.toml`, matching the port(s)
`start-cluster.sh` maps.

## Watching the cluster (k9s)

[k9s](https://k9scli.io/) is installed — a terminal UI for browsing and managing a
live cluster. From any terminal in the booth, once a cluster exists:

```bash
k9s
```

It picks up the current kubectl context (`kind-kind` after `start-cluster.sh`)
automatically. `?` for help, `:pod`/`:svc`/`:deploy` to switch resource views, `Ctrl+C`
to quit.

## Scripts

| Script                   | Description                                       |
|--------------------------|---------------------------------------------------|
| `start-cluster.sh`      | Creates a KinD cluster with proper networking     |
| `stop-cluster.sh`       | Deletes the KinD cluster                          |
| `check-cluster.sh`      | Checks if the cluster is running                  |
| `deploy-app.sh`         | Deploys a sample nginx app with NodePort 30080    |
| `remove-app.sh`         | Removes the sample nginx app                      |
| `deploy-hello.sh`       | Builds and deploys hello-service (NodePort 30081) |
| `remove-hello.sh`       | Removes hello-service                             |
| `test-on-container.sh`  | Tests scripts inside the container                |
| `test-on-host.sh`       | Full integration test from the host               |

## Run tests

From inside the container:
```bash
./test-on-container.sh
```

From the host:
```bash
./test-on-host.sh
```

## Adding more NodePorts

Edit `start-cluster.sh` and add more entries to `extraPortMappings`:

```yaml
- containerPort: 30085
  hostPort: 30085
  listenAddress: "0.0.0.0"
  protocol: TCP
```

Then recreate the cluster.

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
