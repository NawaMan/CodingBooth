# Octave Example

This example is a GNU Octave environment with the Calysto Octave notebook kernel and gnuplot preconfigured. The bundled `example.m` fits a linear regression to generated data and then runs a tour of matrix operations — determinant, inverse, and eigenvalue decomposition — printing each result. The showcase is how complete the numerical stack is out of the box: GNU Octave, the Calysto Octave kernel, and the gnuplot plotting backend are all installed and wired together. That last piece matters — getting inline plots to actually render in a notebook usually means matching a kernel to a working graphics backend, which is exactly where these setups fall apart. Here matrix math and inline figures both work the moment you launch, so you get a MATLAB-compatible scratchpad for linear algebra and visualization with nothing left to configure.

**Stack:** GNU Octave, Python 3.13, Jupyter Notebook, Calysto Octave Kernel

## Quick start

```bash
# 1. Launch the booth (default: notebook variant)
cd examples/booths/octave-example
booth

# 2. Inside the booth
just --list
just run
#    or open the Jupyter Notebook UI and select the Octave kernel
```

## Choosing a variant

This example defaults to the **notebook** variant. Change the variant in
`.booth/config.toml` for a different experience:

| Variant        | What you get                                               | How to use Octave                |
|----------------|------------------------------------------------------------|----------------------------------|
| `notebook`     | Jupyter Notebook with Octave kernel, VS Code (code-server) | Open `.ipynb`, select "Octave"   |
| `desktop-xfce` | Full Linux desktop (XFCE) with Octave GUI IDE              | Launch `octave --gui` from menu  |
| `base`         | Minimal CLI-only environment                               | Run `octave-cli` in terminal     |
| `codeserver`   | VS Code in browser with Octave extension                   | Edit `.m` files, run via terminal|

To switch variants, edit `.booth/config.toml`:

```toml
variant = "desktop-xfce"   # for the full Octave GUI experience
```

## What's included

| Component          | Details                              |
|--------------------|--------------------------------------|
| Language           | GNU Octave (system package)          |
| Plotting           | gnuplot backend                      |
| Notebook           | Jupyter with Calysto Octave kernel   |
| VS Code extensions | Octave syntax highlighting           |

## Files

| File             | Description                                |
|------------------|--------------------------------------------|
| `example.m`      | Standalone Octave script                   |
| `example.ipynb`  | Jupyter notebook with Octave kernel        |
| `run-octave.sh`  | Shell wrapper to run example.m             |

## Tips

- **Octave Forge packages**: Install within Octave using `pkg install -forge io`
- **MATLAB compatibility**: Octave is largely compatible with MATLAB `.m` files
- **Plotting in notebooks**: Inline plots work automatically with the Calysto kernel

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
