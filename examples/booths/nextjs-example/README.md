# Next.js Example

This example is a minimal Next.js 15 App Router demo running inside a CodingBooth workspace. It serves a server-rendered page at `/` and a JSON `pong` from a Route Handler at `/api/ping`. It showcases CodingBooth's port exposure: a single forwarded port carries both the server-rendered page and its API route out of the container to your host browser. The whole Next.js app — SSR and backend handler together — behaves exactly as if it were running natively on your machine, while actually living in a disposable, isolated container.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # npm install && npm run dev
```

Then open:
- http://localhost:3000/ — server-rendered page
- http://localhost:3000/api/ping — JSON route handler

## What's inside

- `.booth/Boothfile` — Node.js 22 and the React VS Code extension.
- `.booth/config.toml` — exposes container port 3000.
- `package.json` — Next.js 15 + React 19.
- `app/layout.js` — root layout.
- `app/page.js` — a server component for `/`.
- `app/api/ping/route.js` — a Route Handler for `GET /api/ping`.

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
