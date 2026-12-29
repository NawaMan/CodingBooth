# FastAPI Example

This example is a minimal FastAPI async web app running inside a CodingBooth workspace. It serves a JSON greeting at `/` and a JSON `pong` at `/api/ping`, with FastAPI's auto-generated Swagger UI at `/docs`. It showcases CodingBooth's port exposure: the uvicorn server started inside the container is automatically forwarded to your host, so you open `localhost` in your normal browser and it just works. FastAPI's interactive Swagger UI at `/docs` comes across the same way — a live API playground running in an isolated container yet reachable as if it were native, with no manual port plumbing to set up.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # pip install && uvicorn …
```

Then open:
- http://localhost:8000/ — JSON greeting
- http://localhost:8000/docs — interactive Swagger UI

## What's inside

- `.booth/Boothfile` — sets up Python and the Python VS Code extension.
- `.booth/config.toml` — exposes container port 8000 to the host.
- `requirements.txt` — pins `fastapi` and `uvicorn`.
- `app.py` — two routes: `/` and `/api/ping`.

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
