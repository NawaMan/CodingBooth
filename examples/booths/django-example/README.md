# Django Example

This example is a minimal Django web app running inside a CodingBooth workspace. Its two view functions serve an HTML greeting at `/` and a JSON `{"status": "ok", "message": "pong"}` response at `/api/ping`, backed by a local SQLite database. It showcases reproducibility: the Python interpreter and the exact Django version are pinned inside the booth, so the app you run today is the same app a teammate runs six months from now. There is no "works on my machine" and no dependency drift — clone the workspace and the runtime materializes exactly as specified, on any host, every single time.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # pip install && runserver
```

Then open:
- http://localhost:8000/ — text greeting
- http://localhost:8000/api/ping — JSON

## What's inside

- `.booth/Boothfile` — Python and the Python VS Code extension.
- `.booth/config.toml` — exposes container port 8000.
- `requirements.txt` — pins `django==5.1.4`.
- `manage.py` — Django entry point.
- `demo/settings.py` — minimal settings (sqlite, debug=True, hosts=*).
- `demo/urls.py` — two view functions: `/` and `/api/ping`.

This deliberately skips `INSTALLED_APPS` admin/sessions/etc. for a one-page demo. Add them as you'd add them to any Django project.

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
