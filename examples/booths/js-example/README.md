# JavaScript / TypeScript Example

This example is a full client-server "Time App" built and run entirely inside a CodingBooth. `start-server.sh` launches an Express API on port 3000 (serving `/api/time`) alongside a React + Vite dev client on port 5173, showing live client and server clocks side by side. The booth forwards both ports straight to your host browser, and it ships with Node, Bun, and Deno already installed — so you can restart the API under a different runtime with a single flag (`--runtime=bun`, `--runtime=deno`) and watch the very same TypeScript serve requests on each. Comparing runtimes or checking that your code is portable across them normally means three installs and version-manager juggling on your host; here it's one booth, one flag, and zero cleanup afterward.

**Stack:** Node.js, Bun, Deno, TypeScript, React, Vite, Express

## Quick start

```bash
# Inside the booth
just --list
just start                 # ./start-server.sh — API :3000 and Vite :5173
```

This launches two background servers:

| Server      | Port | What it serves                                                              |
|-------------|------|-----------------------------------------------------------------------------|
| Express API | 3000 | `/api/time` and `/api/currenttime` — returns the current server time as JSON |
| Vite dev    | 5173 | The React frontend — shows live client and server clocks side by side        |

## Try it

### From inside the booth

Open a terminal inside the booth and run:

```bash
curl http://localhost:3000/api/time        # API: JSON with server time
curl http://localhost:5173                  # Vite: the HTML page
```

### From your host machine

The same ports are forwarded to your host, so open a browser to:

- **http://localhost:5173** — the full app (React + live clock)
- **http://localhost:3000** — the API server info page (or `/api/time` for raw JSON)

Both pages should show a ticking clock. The **Client** time comes from your
browser's `Date`; the **Server** time comes from the Express API running inside
the booth. If both times are in sync, everything is working.

## Other commands

```bash
just check                     # verify both servers are up
just check down                # verify both servers are down
just stop                      # stop both servers
just start bun                 # use Bun instead of Node for the API
just typecheck                 # tsc --noEmit
```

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
