# Flask Example

This example is a minimal Flask web app running inside a CodingBooth workspace. It defines two routes: an HTML greeting at `/` and a JSON `pong` response at `/api/ping`, served on port 5555. It showcases reproducibility: Python and Flask are both pinned in the booth, so the same versions come up on your laptop, a colleague's machine, and CI alike. There is no virtualenv to bootstrap and no system Python to fight — the environment is fixed by the workspace, not by whatever happens to be installed on the host.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # ./run.sh
```

Then open http://localhost:5555/ on the host.

## What's inside

- `.booth/Boothfile` — sets up Python and the Python VS Code extension.
- `.booth/config.toml` — exposes container port 5555 to the host.
- `requirements.txt` — pins `flask==3.1.0`.
- `app.py` — two routes: `/` and `/api/ping`.
- `run.sh` — installs deps and starts the app (run from inside the booth).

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
