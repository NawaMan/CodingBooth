# Herdr Example

This example is a booth that bundles Herdr — an agent multiplexer, "tmux for AI agents" — together with a pinned clang/LLVM toolchain. Its `.booth/Boothfile` installs Herdr and Claude Code on top of a pinned clang/LLVM 18 toolchain in a terminal variant, ready to run and coordinate coding agents. A niche tool like Herdr and a version-pinned clang/LLVM toolchain arrive batteries-included from a single selector, so nobody has to hunt down a release binary, match a compiler version, or write install docs that rot. Everyone who opens the booth gets the identical Herdr build on the identical LLVM 18, ready to orchestrate coding agents against a C/C++ project from the first second. That's the whole point of a booth: name the tools once, and a reproducible environment materializes with no manual setup.

## Quick start

```bash
cd examples/booths/herdr-example
./booth      # a bash shell in the booth (terminal variant)
herdr        # inside it: start Herdr
```

### Run it

```bash
just --list
just versions            # herdr, claude and clang versions
just hello               # compile and run a one-line C++ program with clang++ 18
just herdr               # Herdr in the booth (from the host)
```

Herdr is a full-screen terminal app, so `just herdr` runs it through `booth exec --it`, which gives
it a terminal. Inside the booth, just type `herdr`.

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
