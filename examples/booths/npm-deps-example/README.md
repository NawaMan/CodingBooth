# NPM Deps Example

This example pre-installs npm dependencies at booth-build time so the first run inside the booth doesn't hit the network. The Boothfile mounts `package.json` during the build and runs `npm install` to fetch chalk and warm the cache before launch. Pre-baked deps: npm install runs at build time so node_modules is warmed before your first run. The moment the booth opens, `npm test` just works — no cold install, no registry round-trips, no "works on my machine" drift between contributors. Onboarding and CI start from a fully warmed cache every single time.

**Stack:** Node.js 22, npm

## Quick start

```bash
# 1. Launch the booth (dependencies are installed during the image build)
cd examples/booths/npm-deps-example
booth

# 2. Inside the booth — node_modules already exists; just use it
node -e 'require("chalk"); console.log("chalk is ready")'
```

### Run it

```bash
just --list
just check               # require chalk from the pre-baked node_modules, print its version
just run                 # a chalk-coloured hello — no npm install first
just deps                # npm ls --depth=0
```

## What's included

| Component | Details                                                                       |
|-----------|-------------------------------------------------------------------------------|
| Runtime   | Node.js 22                                                                    |
| Build     | npm install (warmed cache at `/opt/npm-cache` populated from `package.json`)  |
| Sample    | `package.json`                                                                |

The `.booth/Boothfile` mounts `package.json` (and `package-lock.json` if present) during build and runs `npm install`, so dependencies are baked into the image.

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
