# Pip Deps Example

This example pre-installs Python packages at booth-build time using `pip` and a project-local `requirements.txt`. It runs `pip install -r .booth/requirements.txt` during the image build to bake in requests and flask before the booth is ever launched. Pre-baked deps: requirements are installed at image build time for an offline-fast first run with nothing left to download. Teammates and CI can clone, launch, and be productive in seconds — no waiting on `pip install`, no flaky network stalling a demo, and the exact same package versions for everyone. The dependency work happens once, at build time, instead of on every fresh checkout.

**Stack:** Python, pip

## Quick start

```bash
# 1. Launch the booth (dependencies are installed during the image build)
cd examples/booths/pip-deps-example
booth

# 2. Inside the booth — the packages from .booth/requirements.txt are already importable
python -c "import requests; print(requests.__version__)"
```

### Run it

```bash
just --list
just check               # import requests and flask, print their versions
just packages            # pip list, filtered to the packages in .booth/requirements.txt
```

## What's included

| Component | Details                                                            |
|-----------|--------------------------------------------------------------------|
| Runtime   | Python (default)                                                   |
| Build     | `pip install -r .booth/requirements.txt` during image build        |

Edit `.booth/requirements.txt` to change which packages are baked into the image.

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
