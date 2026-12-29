# Rust Example

This example is a Rust (stable) development environment with Jupyter notebook support. The bundled program is a FizzBuzz generator that takes a start and end number and prints Fizz, Buzz, FizzBuzz, or the number itself for each value in that range. Here is the part worth showing off: evcxr, the Rust Jupyter kernel, is notoriously painful to build — it compiles Rust on the fly and its install trips over toolchain and linker quirks that cost most people an afternoon. In this booth it simply works out of the box. Select the Rust kernel in a notebook and you get a real REPL-style loop — define a function in one cell, call it in the next, watch types and errors as you go — turning a compiled language into something you can explore interactively.

**Stack:** Rust (stable), Jupyter Notebook, evcxr kernel, XFCE desktop, Claude Code

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/rust-example
booth

# 2. Inside the booth
just --list
just run
just test
#    or open VS Code, create a .ipynb and select the Rust kernel
```

## What's included

| Component          | Details                              |
|--------------------|--------------------------------------|
| Language           | Rust (stable)                        |
| Notebook           | Jupyter with evcxr kernel            |
| VS Code extensions | Rust language support                |
| Desktop            | XFCE                                 |
| AI                 | Claude Code                          |

## Cargo registry

`rust+registry-cache` is selected by default. It keeps Cargo's `~/.cargo/registry` and `~/.cargo/git` in this project's gitignored `.booth/cache/`, so a fresh booth does not download every crate again. Delete `.booth/cache/home/coder/.cargo/` to reset it.

To share the host's own `~/.cargo/registry` instead, select `rust+cargo-cache`. Its run-args mount takes the path, and the cache entry is skipped with a notice. The mount is a writable host dot-directory, so a start with no prompt needs `--privileged-allowed`.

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
