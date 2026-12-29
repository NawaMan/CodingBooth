# Mojo Example

This example is a small Mojo factorial — a CLI program and a Jupyter notebook that run the same calculation. Mojo 1.0 installs as a Python package and needs CPython 3.10–3.14 plus a C++ compiler, so the interesting part is not the arithmetic: `--select mojo+kernel` pulls Python and Jupyter, pip-installs the compiler, and registers a kernelspec named **Mojo**. Modular notebooks are a Python kernel plus the `%%mojo` cell magic (each cell is a complete program with `main()`); the booth auto-imports that magic so the first cell does not have to.

**Stack:** Mojo 1.0 (via Python 3.13), Jupyter (`%%mojo`)

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/mojo-example
booth

# 2. Inside the booth — CLI factorial, or the notebook
just --list
just run 5              # ./run-factorial.sh 5
start-notebook          # then open Factorial.ipynb, kernel "Mojo"
```

## What's included

| Component       | Details                              |
|-----------------|--------------------------------------|
| Compiler        | Mojo (default 1.0.0)                 |
| Runtime         | Booth Python (`pip install mojo`)    |
| Notebook        | `Factorial.ipynb` (kernel **Mojo**, `%%mojo` cells) |
| VS Code support | Official Mojo extension              |
| Sample          | `src/factorial.mojo`                 |

Pin a different Mojo version with the `MOJO_VERSION` build arg in `.booth/Boothfile`.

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
