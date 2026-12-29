# Helix Example

A one-file note opened with [Helix](https://helix-editor.com/). The booth installs the `hx` binary and its runtime tree (grammars, queries, themes). `HELIX_RUNTIME` points at that tree, so `hx --health` lists the shipped grammars. The Nord theme is the shared config at `.booth/shared/home/coder/.config/helix/config.toml`, bind-mounted to `~/.config/helix/`.

**Stack:** Helix 25.07.1, `helix+config-shared`

## Quick start

```bash
cd examples/booths/helix-example
../../../codingbooth

# inside the booth
hx notes/welcome.md
hx --health
just health
```

## What's included

| Component | Details |
|-----------|---------|
| Editor | Helix 25.07.1 (`hx` plus `/opt/helix/runtime`) |
| Config | Nord theme, shared through git |
| Sample | `notes/welcome.md` |

Pin another release with `HELIX_VERSION` in `.booth/Boothfile`, or `@helix` for the recipe in `.booth/recipes/helix.recipe`.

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
