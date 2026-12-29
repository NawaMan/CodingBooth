# Python Example

This example is a Python 3.13 environment wired for interactive work in Jupyter notebooks. The bundled `Main.py` prints a quick environment check — the Python version, host platform, the current time, and a 2+2 sanity test — while the companion notebooks run the same kind of code cell by cell. Here is why it is worth a look: the fiddly ipykernel that normally trips people up during setup is already registered and wired to the notebook UI. Open any `.ipynb`, pick the Python kernel, and you are running live cells in seconds — no `pip install`, no kernelspec surgery, no version drift between your interpreter and your notebook. It is the whole interactive-Python experience, ready the instant the booth starts.

**Stack:** Python 3.13, Jupyter Notebook, ipykernel, XFCE desktop, Claude Code

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/python-example
booth

# 2. Inside the booth
just --list
just run
#    or open VS Code, create a .ipynb and select the Python kernel
```

## What's included

| Component          | Details                              |
|--------------------|--------------------------------------|
| Language           | Python 3.13                          |
| Notebook           | Jupyter with ipykernel               |
| VS Code extensions | Python language support              |
| Desktop            | XFCE                                 |
| AI                 | Claude Code                          |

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
