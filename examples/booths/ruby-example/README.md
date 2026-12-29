# Ruby Example

This example is a Ruby 3.3 development environment with Jupyter notebook support. The bundled `wordcount` program counts the lines, words, and characters in a file or piped stdin and prints the totals in colorized output using the `colorize` gem. The draw here is IRuby, the Ruby Jupyter kernel, already installed and registered for you. Wiring up IRuby normally means chasing native gem dependencies like the ZeroMQ bindings before a notebook will even see a Ruby kernel — this booth has done that legwork ahead of time. Open a notebook, select Ruby, and you are running gems and inspecting values cell by cell straight away, turning Ruby into an interactive playground instead of a script-and-rerun loop.

**Stack:** Ruby 3.3, Jupyter Notebook, IRuby kernel

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/ruby-example
booth

# 2. Inside the booth
just --list
just run README.md
just test
#    or open VS Code, create a .ipynb and select the Ruby kernel
```

## What's included

| Component          | Details                              |
|--------------------|--------------------------------------|
| Language           | Ruby 3.3                             |
| Notebook           | Jupyter with IRuby kernel            |
| VS Code extensions | Ruby language support                |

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
