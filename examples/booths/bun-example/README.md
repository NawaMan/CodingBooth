# Greeter

This example is a simple greeting CLI built with Bun and TypeScript. `src/greeter.ts` greets a name passed on the command line, prints the current time, and offers optional colorized output, with a matching `bun test` suite. Host stays clean: Bun and any global CLI tools install in the booth, not on your host. Give Bun a spin — a fast, still-evolving runtime — without committing it to your machine or having it sit alongside your Node setup. Everything lives in the booth, so evaluating a new toolchain costs you nothing on cleanup and never touches your day-to-day environment.

## Features
- Greet someone by name
- Optional colorful output
- Shows current time

## Usage

```bash
just --list
just run World
just run -- --color Alice
just test
```

## Development

Run directly:
```bash
bun run src/greeter.ts [name]
```

Run tests:
```bash
bun test
```

For maintainers, automated example tests live in `.cb-tests/` and can be run from:
```bash
./run-automatic-on-host-test.sh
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
