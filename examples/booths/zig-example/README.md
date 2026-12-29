# Zig Example

This example is a minimal Zig project wired up with Zig's native `zig build` system. The bundled program takes a limit and prints every prime number up to it, followed by the total count found. This one is about reproducibility, and Zig makes the case better than most: the language is pre-1.0 and its syntax and `build.zig` API routinely break between releases, so a project that compiled last month can fail outright on today's Zig. By pinning the exact Zig version, this booth guarantees `zig build` behaves the same for everyone, indefinitely — no chasing breaking changes, no "which Zig were you on?" debugging. When you are ready to move to a newer release deliberately, the `ZIG_VERSION` build arg lets you do it on your own terms rather than being forced by whatever happens to be installed.

**Stack:** Zig 0.15

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/zig-example
booth

# 2. Inside the booth — build and run the primes demo
just --list
just run 20              # ./run-primes.sh 20
```

## What's included

| Component       | Details                              |
|-----------------|--------------------------------------|
| Compiler        | Zig (default 0.15.1)                 |
| Build           | `build.zig` (Zig's native build system) |
| VS Code support | Zig language extension               |
| Sample          | `src/main.zig`                       |

Pin a different Zig version with the `ZIG_VERSION` build arg in `.booth/Boothfile`.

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
