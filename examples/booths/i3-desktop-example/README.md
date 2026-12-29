# i3 Desktop Example

The XFCE desktop with the **i3 tiling window manager** in place of XFCE's own (xfwm4): windows split
the screen instead of overlapping, and you drive them from the keyboard. The rest of XFCE stays —
the top panel, menu, tray, Thunar, notifications, and the Plank dock.

**Stack:** XFCE desktop variant + the `i3` template (`--select i3`) with its default extensions

## Quick start

```bash
cd examples/booths/i3-desktop-example
booth      # opens the desktop in your browser, already tiling
```

Open a couple of apps from the dock and watch them tile side by side. The booth panel's
**CodingBooth Help → i3 Shortcuts (Tiling)** tab lists every key; the ones you need first:

| Keys | Does |
|---|---|
| `Ctrl+Alt+Enter` | Open a terminal |
| `Ctrl+Alt+h / j / k / l` | Move focus left / down / up / right |
| `Ctrl+Alt+Shift+h / j / k / l` | Move the window |
| `Ctrl+Alt+1 … 0` | Switch workspace |
| `Ctrl+Alt+f` | Full screen the window |
| `Ctrl+Alt+Shift+q` | Close the window |
| `Ctrl+Alt+Shift+e` | Leave tiling (back to xfwm4) |

Every shortcut also works with plain **Alt** when the browser lets go of it — in Chrome, turn on the
panel's **Full screen** button, which captures the whole keyboard. Firefox keeps Alt for itself, so
use Ctrl+Alt there.

**On a Mac, read Ctrl+Alt as Control+Command and Alt as Command.** The desktop is reached through
noVNC, which sends ⌘ to it as Alt and ⌥ as AltGr — so Option never triggers these, whatever the key
says. The Help tab works this out from the browser and prints the keys you can actually press.

### Run it

```bash
just --list
just desktop             # ./booth — the desktop in your browser, tiling
just version             # i3 --version
just status              # i3-msg -t get_version — the running i3 and the config it loaded
```

`just status` asks the i3 running in the booth's desktop session, so it waits (up to 60 seconds) for
the session to come up; its `included_config_file_names` shows the `ctrl-alt` and `gaps` extensions
in effect.

## Switching back and forth

Tiling is a window-manager switch inside the same desktop session, not a different desktop:

```bash
stop-i3     # back to xfwm4, with desktop icons (also: Ctrl+Alt+Shift+e, or "Leave Tiling (i3)" in the menu)
start-i3    # tile again (also: the "Tiling Window Manager (i3)" desktop icon)
```

Desktop icons are hidden while i3 runs — i3 has no desktop layer — and come back with `stop-i3`.

## What's included

| Piece | From |
|---|---|
| i3, `start-i3` / `stop-i3`, desktop icon, Help tab | `i3` template (`setup i3`) |
| i3 at login | `i3+default` (auto) — drop with `i3~default` to log in on xfwm4 |
| Ctrl+Alt twin of every shortcut | `i3+ctrl-alt` (auto) |
| 4px window gaps | `i3+gaps` (auto) — `i3+gaps:8` for more |

The same `i3` selection works on the LXQt desktop (`--variant lxqt`), and does nothing on a booth
with no XFCE or LXQt. To change bindings, copy `/etc/xdg/i3/config` to `~/.config/i3/config`.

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
