# C# Example

This example is a minimal C# console app targeting .NET 9. The bundled `Program.cs` prints a greeting and then computes and prints the sum of the numbers 1 through N — N is the first command-line argument, or 10 when none is given. The point of this example is reproducibility: the .NET SDK channel is pinned, so every person and every CI run builds against the exact same SDK. That kills the classic "works on my machine" gap where one teammate's newer SDK silently changes build behavior or restores different package versions. Everyone gets byte-for-byte the same toolchain — and when you do want to move, you change the `DOTNET_CHANNEL` build arg once and the whole team moves together, deliberately rather than by accident.

**Stack:** .NET SDK 9.0, C#

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/csharp-example
booth

# 2. Inside the booth — build and run
just --list
just run                 # ./run-csharp.sh — sums 1..10
just run 100             # sums 1..100
```

## What's included

| Component        | Details                                |
|------------------|----------------------------------------|
| Runtime / SDK    | .NET 9.0                               |
| VS Code support  | C# Dev Kit extension                   |
| Sample           | `Program.cs`, `csharp-example.csproj`  |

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
