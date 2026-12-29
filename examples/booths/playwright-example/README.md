# Playwright Example

This example is a ready-to-run browser-automation environment built on Playwright and headless Chromium. `run-playwright.sh` runs the sample Playwright test suite and `run-screenshot.sh` drives Chromium to a real page (Hacker News by default) and saves a screenshot, using the browser already baked into the image. Node.js, Playwright, and a version-pinned Chromium are baked into the booth image up front, so the first test run is as fast as the hundredth — no multi-hundred-megabyte browser download, no flaky "installing Chromium" step that stalls behind a proxy or on a fresh CI runner. Every developer and every pipeline drives byte-for-byte the same browser build, which is the difference between "works on my machine" and screenshots that actually match. It's browser automation that's reproducible and offline-ready out of the box.

**Stack:** Node.js 22, Playwright, Chromium

## Quick start

```bash
# 1. Launch the booth (the playwright setup pre-installs browser binaries)
cd examples/booths/playwright-example
booth

# 2. Inside the booth — run the test suite
just --list
just test                # ./run-playwright.sh

# 3. Or capture a screenshot of a real web page
just screenshot                              # defaults to Hacker News
just screenshot https://playwright.dev shot.png
```

Both scripts run `npm ci` first (project deps are git-ignored). The Chromium
build is pre-baked into the booth image — pinned to the same Playwright version
the project uses — so **nothing is downloaded at runtime**.

## What's included

| Component       | Details                                            |
|-----------------|----------------------------------------------------|
| Runtime         | Node.js 22                                         |
| Browser         | Chromium (via Playwright), headless                |
| VS Code support | Playwright + Node.js extensions                    |
| Sample          | `tests/` with `playwright.config.ts`               |
| Screenshot demo | `screenshot.js` + `run-screenshot.sh`              |

Override the browser set via the `PLAYWRIGHT_BROWSERS` build arg in `.booth/Boothfile` (e.g. `firefox` or `webkit`), and the version via `PLAYWRIGHT_VERSION`.

> Note: some sites (e.g. reddit.com) block headless browsers and return a
> "blocked by network security" page instead of content. Hacker News and
> `playwright.dev` render fully.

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
