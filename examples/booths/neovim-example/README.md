# Neovim Example

This example demonstrates using `.booth/home/` to share a team-wide neovim configuration. It ships an `init.lua` and Lua modules under `.booth/home/.config/nvim/` that are copied into `/home/coder/` at container startup, so `nvim` launches with the same setup for everyone. Team config sharing: the `.booth/home` neovim config travels with the repo, so every teammate gets an identical editor setup automatically. No dotfile repos to clone, no "install these plugins first" onboarding steps, no drift between one developer's Neovim and the next — the config is version-controlled right alongside the code it edits. Update `init.lua`, commit, and the whole team's editor updates on their next booth start, while personal overrides remain possible via `cb-home-seed`.

## What's Included

- `.booth/home/.config/nvim/init.lua` - Basic neovim configuration
- `.booth/home/.config/nvim/lua/` - Lua modules for neovim

## How It Works

The `.booth/home/` folder is copied to `/home/coder/` at container startup.
This means everyone on the team gets the same neovim setup automatically.

## Try It

```bash
./booth
# Then in the container:
nvim
```

### Run it

```bash
just --list
just version             # nvim --version, first line
just config              # load the team config headless, print what it set
just edit                # nvim with the team config (:q quits)
```

## Customizing

- Add your team's neovim plugins to `.booth/home/.config/nvim/`
- Personal overrides can be added via `cb-home-seed` in `.booth/config.toml`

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
