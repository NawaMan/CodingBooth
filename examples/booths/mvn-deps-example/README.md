# Maven Deps Example

This example pre-downloads Maven dependencies at booth-build time so the first run inside the booth is offline-fast. It runs `mvn dependency:resolve` during the image build, and the bundled `App.java` uses Apache Commons Lang's `StringUtils.capitalize` to print a capitalized "Hello from maven". Pre-baked deps: Maven dependencies are pre-resolved into `~/.m2` at build time, so compiling and running needs no network round-trips. Anyone who has waited on Maven downloading half the internet on a fresh checkout knows the pain — here the first `mvn compile` is instant because the local repository is already populated inside the image. Offline builds, faster CI, and a reproducible dependency set come for free.

**Stack:** JDK 21, Maven

## Quick start

```bash
# 1. Launch the booth (dependencies are resolved during the image build)
cd examples/booths/mvn-deps-example
booth

# 2. Inside the booth — compile and run; no network round-trips for deps
just --list
just run                 # mvn compile -q exec:java -Dexec.mainClass=com.example.App
```

## What's included

| Component | Details                                                            |
|-----------|--------------------------------------------------------------------|
| JDK       | Temurin 21                                                         |
| Build     | Maven (warmed cache at `/opt/mvn-cache` populated from `pom.xml`)   |
| Sample    | `src/main/java/com/example/App.java`                               |

The `.booth/Boothfile` mounts the project's `pom.xml` during build and runs `mvn dependency:resolve`, so the local `~/.m2` cache is pre-populated inside the image.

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
