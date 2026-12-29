# Xonsh Example

A two-line [Xonsh](https://xon.sh/) script. Xonsh is a Python shell: `print(20 + 22)` and `echo @(6 * 7)` both mean 42. The install is a venv at `/opt/xonsh` (`xonsh[full]`), with `/usr/local/bin/xonsh` on `PATH` and in `/etc/shells`. This booth also selects `xonsh+default`, so the `coder` login shell is Xonsh. Catalog Python 3.13.15 is installed first (Xonsh needs 3.11 or newer).

**Stack:** Xonsh 0.24.2, Python 3.13.15, `xonsh+default`

## Quick start

```bash
cd examples/booths/xonsh-example
../../../codingbooth

# inside the booth
xonsh hello.xsh
just hello
getent passwd coder    # shell field is /usr/local/bin/xonsh
```

A command you pass on the `./booth --` line still runs under bash. The login shell changes when you open the booth with no command.

## What's included

| Component | Details |
|-----------|---------|
| Shell | Xonsh 0.24.2 in `/opt/xonsh` |
| Login shell | `USER_SHELL=/usr/local/bin/xonsh` |
| Sample | `hello.xsh` |

Pin another release with `XONSH_VERSION` in `.booth/Boothfile`, or `@xonsh` for the recipe in `.booth/recipes/xonsh.recipe`.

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
