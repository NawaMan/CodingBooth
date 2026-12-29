# Homebrew Example

This example installs extra command-line tools via [Homebrew on Linux](https://docs.brew.sh/Homebrew-on-Linux) on top of the base booth. A single `install brew` line brings in a curated set — bat, neovim, imagemagick, node, ffmpeg, gcc, postgresql, redis, and nginx. Host stays clean: this big Linuxbrew tool set installs inside the booth, leaving nothing on your host's brew prefix. Pull in nine substantial packages — databases, media tools, a compiler — without a single formula landing in your host's `/home/linuxbrew` or tangling with what you've already brewed. It's a disposable, self-contained brew environment: use it, share it, and delete it with zero residue on your machine.

**Stack:** Homebrew (Linuxbrew), curated set of brew packages

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/homebrew-example
booth

# 2. Inside the booth — try one of the brew-installed tools
bat README.md
nvim
```

### Run it

```bash
just --list
just test                # check all nine brew tools, one script each
just packages            # brew list --versions of the formulae installed on request
just services            # a throwaway PostgreSQL, Redis and nginx — start, query, stop
just bat                 # this README through bat
```

The checks are the scripts in `.cb-tests/`, so `just test` is the same run the example's own test
does.

## What's included

| Component | Details                                                                  |
|-----------|--------------------------------------------------------------------------|
| Manager   | Homebrew                                                                 |
| Packages  | `bat`, `neovim`, `imagemagick`, `node`, `ffmpeg`, `gcc`, `postgresql`, `redis`, `nginx` |

Edit the `install brew ...` line in `.booth/Boothfile` to add or remove packages.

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
