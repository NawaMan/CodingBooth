# F# Example

This example is a niche F# on .NET 9 workspace that runs entirely inside the container. The bundled `Program.fs` reads `customers.csv`, prints summary statistics for age, income, and spending, then segments the customers with a small hand-rolled, seeded K-means clustering. The appeal here is that a niche toolchain never leaks onto your machine: the entire F#/.NET stack — SDK, runtime, and F# language server — lives inside the container. To try F#, you would normally install a multi-hundred-megabyte .NET SDK, register global tools, and leave that footprint behind on your host long after the experiment is over. Here you just launch the booth, run the analytics demo, and when you close it your host is exactly as clean as before — nothing installed, nothing to uninstall. It makes exploring an unfamiliar language a zero-commitment decision.

**Stack:** .NET SDK 9.0, F#

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/fsharp-example
booth

# 2. Inside the booth — build and run
just --list
just run                 # ./run-fsharp.sh
```

## What's included

| Component        | Details                                  |
|------------------|------------------------------------------|
| Runtime / SDK    | .NET 9.0                                 |
| VS Code support  | C# Dev Kit (provides F# language server) |
| Sample           | `Program.fs` — a short tour of F# idioms |

Override the .NET channel via the `DOTNET_CHANNEL` build arg in `.booth/Boothfile`.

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
