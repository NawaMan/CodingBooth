# Snake — A Terminal Game in Zig

This example is a classic terminal Snake game written in Zig, built and played entirely inside [CodingBooth](https://github.com/NawaMan/CodingBooth) with no Zig installation on the host. `zig build run` compiles and launches the single-file `src/main.zig` game (arrow / WASD controls), and `build-all.sh` cross-compiles native binaries for six targets — x86_64 and aarch64 Linux (gnu and musl) plus Intel and Apple-Silicon macOS. Batteries-included and standardized to Linux: it builds and plays with no Zig on the host, yet still cross-compiles to many targets from one booth. Clone, run `./booth`, and you are playing a game compiled from source without ever installing a toolchain — then `build-all.sh` hands you native binaries for six OS/architecture combinations from that same environment. One standardized Linux booth becomes a portable build farm you can run the outputs of directly on your own machine.

## Prerequisites

- Bash
- Docker

## Quick Start

```bash
git clone <this-repo>
cd zig-snake
./booth          # Start the CodingBooth container
just run         # zig build run — build and play
```

## Controls

| Key           | Action                 |
|---------------|------------------------|
| Arrow keys    | Move                   |
| W / A / S / D | Move                   |
| Q             | Quit                   |
| R             | Restart (on game over) |

## Try Modifying

Open `src/main.zig` and tweak the constants at the top:

```zig
const BOARD_WIDTH: u16 = 30;       // try 40 for a wider board
const BOARD_HEIGHT: u16 = 20;      // try 15 for a shorter one
const INITIAL_SPEED_MS: u64 = 150; // lower = faster (try 80!)
const SNAKE_COLOR: []const u8 = "\x1b[32m"; // change to "\x1b[33m" for yellow
```

Then rebuild and run:

```bash
zig build run
```

## Cross-Compile

Build binaries for 6 platforms from inside the booth:

```bash
./build-all.sh
ls dist/
```

Exit the booth and run the native binary directly on your host machine.

## Project Structure

```
src/main.zig    — The game (single file, ~360 lines)
build.zig       — Zig build configuration
build-all.sh    — Cross-compilation script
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
