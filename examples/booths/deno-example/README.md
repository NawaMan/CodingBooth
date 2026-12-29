# Dice Roller

This example is a simple dice-roller CLI built with Deno. `src/dice.ts` parses standard dice notation like 2d6 or 1d20, rolls that many dice, and prints each individual roll plus the total using only Deno's built-ins. Reproducibility: a committed `deno.lock` plus pinned packages give identical resolved dependencies in every environment. The lockfile travels with the repo and the booth pins the runtime, so every clone resolves the exact same dependency graph — no surprise upgrades, no "it broke after I pulled." Whoever runs it, whenever they run it, gets the same Deno and the same packages down to the hash.

## Features
- Roll any number of dice with any sides (e.g., 2d6, 1d20)
- Shows individual rolls and total
- Uses Deno's built-in features (no external dependencies)

## Usage

```bash
just --list
just run 2d6
just run 1d20
just test
```

## Development

Run directly:
```bash
deno run src/dice.ts [dice notation]
```

Run tests:
```bash
deno test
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
