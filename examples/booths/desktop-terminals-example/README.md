# Desktop Terminals Example

Adds Alacritty and Kitty — both GPU-accelerated (OpenGL) terminal emulators — as *alternate*
terminals inside the XFCE desktop variant, alongside its own default (xfce4-terminal).

The interesting part isn't the terminals themselves; it's that they work at all. Alacritty and
Kitty need a working OpenGL context, and a booth's desktop runs headless — no host GPU, driven over
VNC. Both run here through Mesa's `llvmpipe` software rasterizer, which the desktop's `Xvnc` session
already exposes (`glxinfo -B` reports a working GL 4.5 core profile). Nothing extra to configure —
`setup alacritty` / `setup kitty` is the whole ask.

**Stack:** XFCE desktop variant, Alacritty, Kitty

## Quick start

```bash
cd examples/booths/desktop-terminals-example
booth      # opens the XFCE desktop in your browser
```

Once the desktop loads, both **Alacritty** and **Kitty** appear as icons directly on the desktop
(alongside Firefox and Chrome) — no need to dig through the application menu. They also appear
there, and the built-in **Terminal Emulator** (xfce4-terminal) is unchanged and still on the panel.
Both start with `FiraCode Nerd Font Mono` at 11pt, seeded once on first container start into
`~/.config/alacritty/alacritty.toml` / `~/.config/kitty/kitty.conf` — edit those files directly
afterwards; the seed never overwrites an existing one.

### Run it

```bash
just --list
just desktop             # ./booth — the XFCE desktop in your browser
just versions            # alacritty --version, kitty --version
just fonts               # the font lines seeded into each terminal's config
```

The terminals themselves need the desktop's display, so open them from the desktop; the recipes
check what can be checked without it.

## What's included

| Component | Details |
|---|---|
| Desktop | XFCE (`--variant xfce`) |
| Alt terminal | Alacritty — GPU-accelerated, Rust |
| Alt terminal | Kitty — GPU-accelerated, C/Python |
| Font | FiraCode Nerd Font Mono, 11pt (seeded once, per terminal) |

See [`docs/MODERN_UX.md`](https://github.com/NawaMan/CodingBooth/blob/main/docs/MODERN_UX.md) for the background — this was suggestion #1
from a review of Omarchy-inspired desktop UX ideas, tried as a standalone experiment.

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
