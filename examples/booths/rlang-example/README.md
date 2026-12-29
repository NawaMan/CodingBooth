# R Example

This example is an R environment wired for statistical notebooks through Jupyter. The bundled `example.R` generates a noisy linear dataset, fits a linear model with `lm()`, and prints the regression summary along with the intercept, slope, and R-squared. What makes this demo-worthy is that the IRkernel — R's own Jupyter kernel, and a famously fiddly one to register — is already in place and talking to the notebook UI. No juggling `IRkernel::installspec()`, no missing system libraries, no kernel that fails to appear in the dropdown. Open a notebook, pick R, and you are fitting models, printing summaries, and iterating on statistical analysis interactively from the very first launch — the natural way to do exploratory data work.

**Stack:** R, Jupyter Notebook, IRkernel

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/r-example
booth

# 2. Inside the booth
just --list
just run
#    or open VS Code, create a .ipynb and select the R kernel
```

## What's included

| Component          | Details                              |
|--------------------|--------------------------------------|
| Language           | R                                    |
| Notebook           | Jupyter with IRkernel                |
| VS Code extensions | R language support                   |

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
