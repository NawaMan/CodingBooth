# Go Full Example

This example is a batteries-included Go workspace with gopls, delve, and the GoNB notebook kernel. The bundled `treemoji` command is a tiny tree-like CLI that walks a directory and prints its structure with emoji icons, supporting flags for hidden files, directories-only, and a maximum depth. This is a genuinely batteries-included Go setup: gopls for editor intelligence, delve for debugging, and the GoNB kernel for notebook-style exploration all come up together, so nothing about the toolchain is left for you to assemble. The real showcase is cross-compilation — `build.sh` builds the very same `treemoji` binary for Linux, macOS (Intel and Apple Silicon), Windows, and beyond just by setting `GOOS`/`GOARCH`. You can ship a release for every platform from one Linux booth, without a CI matrix and without touching a single other machine.

**Stack:** Go, gopls, delve, Python, Jupyter Notebook, GoNB kernel, code-server

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/go-full-example
booth

# 2. Inside the booth
just --list
just run
just test
#    or open VS Code, create a .ipynb and select the Go kernel
```

## Shared download cache

`go+mod-cache` mounts two volumes that every booth on this machine shares.

| Volume | What it holds |
| --- | --- |
| `booth-cache-gomod` | Module downloads (`GOMODCACHE`) |
| `booth-cache-gobuild` | Build cache (`GOCACHE`) |

This example does not bake modules into the image, so the first `go test` fills the volumes:

```bash
./booth -- go test ./...
```

Copy this folder to a second path and run the same command with `GOPROXY=off`. That booth installs from the volumes. List them with `docker volume ls --filter label=cb.volume=cache`. While no booth is using one, `docker volume rm booth-cache-gomod` clears it.

## What's included

| Component          | Details                              |
|--------------------|--------------------------------------|
| Language           | Go (with gopls and delve)            |
| Notebook           | Jupyter with GoNB kernel             |
| VS Code extensions | Go language support                  |
| Editor             | code-server (VS Code in browser)     |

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
