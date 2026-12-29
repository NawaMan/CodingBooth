# React Example

This example is a minimal React and Vite app running inside a CodingBooth workspace. The bundled component renders a button that increments and displays a click counter via React's useState hook. It showcases CodingBooth's port exposure: the Vite dev server runs inside the container yet is bound and mapped so it answers at `localhost` in your everyday browser, hot-reload and all. You get the full container-isolated toolchain with none of the friction — no guessing at container IPs and no config edits to escape the sandbox, the dev server is simply there on the host.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # npm install && npm run dev
```

Then open http://localhost:5173/ on the host.

## What's inside

- `.booth/Boothfile` — sets up Node.js 22 and the React VS Code extension.
- `.booth/config.toml` — exposes container port 5173 (Vite dev server) to the host.
- `package.json` — React 18 + Vite 5.
- `vite.config.js` — binds Vite to `0.0.0.0` so the host can reach it.
- `src/App.jsx` — a tiny counter component to confirm state works.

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
