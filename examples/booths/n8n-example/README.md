# n8n Example

[n8n](https://n8n.io/) 2.41.5, installed with npm onto catalog Node.js 24. Workflows live in SQLite under `~/.n8n`. This booth selects `+autostart`, `+expose`, `+persist`, `+sandbox`, and `+search`: the editor starts on boot, host port 21200 publishes container port 21200, `~/.n8n` is kept in `.booth/cache` (gitignored, this machine only), and the n8n Assistant gets its code sandbox and web search. A fresh clone does not contain that cache directory. Run `../../../codingbooth config --no-tui --overwrite` once and the header's `+persist` recreates the mount marker.

**Stack:** n8n 2.41.5, Node.js 24, SQLite, port 21200, n8n sandbox service 1.3.4 and SearXNG on Docker-in-Docker

`+sandbox` and `+search` run on Docker-in-Docker, a privileged sidecar, so booth asks `[y/N]` before it starts. `--dind-allowed` skips the question.

## Quick start

```bash
cd examples/booths/n8n-example
../../../codingbooth

# the editor is already starting
curl http://localhost:21200/healthz
just health
```

Open http://localhost:21200 . `N8N_SECURE_COOKIE` is false so plain HTTP from the host is accepted.

`workflows/forty-two.json` is a one-node workflow that returns 42. Stop the server before importing, so SQLite is not locked:

```bash
stop-n8n
n8n import:workflow --input=workflows/forty-two.json
n8n list:workflow
```

## What's included

| Component | Details |
|-----------|---------|
| Editor | n8n 2.41.5 (`start-n8n` / `stop-n8n`) |
| Data | `~/.n8n` via `+persist` |
| Code nodes | JavaScript and Python, both in internal task runners (no Docker) |
| Assistant sandbox | n8n's sandbox service on `127.0.0.1:21280` inside the booth (`+sandbox`, `start-n8n-sandbox` / `stop-n8n-sandbox`); first boot pulls three images, log in `/tmp/n8n-sandbox.log` |
| Assistant web search | SearXNG on `127.0.0.1:21281` inside the booth (`+search`, `start-n8n-search` / `stop-n8n-search`), log in `/tmp/n8n-search.log`. For steadier results put a Brave Search key in `.booth/.env` as `INSTANCE_AI_BRAVE_SEARCH_API_KEY`; it takes priority |
| Port | 21200 on the host and in the container |
| Sample | `workflows/forty-two.json` |

`n8n:2.41.5,5678` is the upstream port. The recipe is `.booth/recipes/n8n.recipe` (`@n8n`).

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
