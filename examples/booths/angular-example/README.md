# Angular Example

This example is a minimal Angular 19 standalone-component app running inside a CodingBooth workspace. The bundled component renders a button that increments and displays a click counter using Angular's Signals API. It showcases how the booth keeps your host pristine: the Angular CLI and its roughly 500-package `node_modules` — hundreds of megabytes of transitive dependencies — live entirely inside the container. Stop the booth and every trace is gone; your machine never accumulates the sprawling global npm state that Angular projects are notorious for leaving behind.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # npm install && npm start
```

Then open http://localhost:4200/ on the host.

## What's inside

- `.booth/Boothfile` — Node.js 22.
- `.booth/config.toml` — exposes container port 4200 (Angular dev server default).
- `package.json` — Angular 19 CLI + dev server.
- `angular.json` — minimal build config using the modern `application` builder.
- `src/main.ts` — bootstraps the standalone `AppComponent`.
- `src/app/app.component.ts` — a tiny counter using the Signals API.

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
