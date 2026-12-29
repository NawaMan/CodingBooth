# Zed Example

A small Python file opened in [Zed](https://zed.dev/) on the booth's XFCE desktop. The booth installs Zed from its official release, adds it to the desktop and dock, and wraps the launcher so a bare `zed` opens this project.

**Stack:** XFCE desktop, Zed 1.25.3

## Quick start

```bash
cd examples/booths/zed-example
../../../codingbooth          # then open http://localhost:50811

# inside the booth (or click the Zed icon in the dock)
zed                           # opens /home/coder/code
zed src/hello.py
just --list
```

## What's included

| Component | Details |
|-----------|---------|
| Editor | Zed 1.25.3 at `/opt/zed-current`, launcher `/usr/local/bin/zed` |
| Rendering | Mesa's software Vulkan driver (lavapipe), because a booth has no GPU |
| Settings | `~/.config/zed/settings.json` is created with `"auto_update": false` the first time |
| Trust | `/home/coder/code` is pre-trusted (no Restricted Mode prompt) |
| Sample | `src/hello.py` |

## Notes

- **No GPU.** Zed renders through software Vulkan. It works, but scrolling and resizing are slower than on real hardware.
- **Trusted project.** `/home/coder/code` and everything under it are always trusted, so Zed does not open them in Restricted Mode, including on the first launch in a new booth. Zed has no setting for one trusted folder, so the `zed` launcher records it in Zed's own database before Zed starts. Folders outside `~/code` are asked about as usual.
- **Your own settings.** To bring your host settings, add this to `.booth/config.toml`:
  `run-args = ["-v", "~/.config/zed:/etc/cb-home-seed/.config/zed:ro"]`
- **Another release.** Change `ZED_VERSION` in `.booth/Boothfile` with `booth config --select zed:<version>`.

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
