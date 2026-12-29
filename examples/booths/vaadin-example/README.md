# Vaadin Example

This example is a minimal Vaadin Flow app where the entire UI is written in pure Java and Vaadin drives the browser side, running inside a CodingBooth workspace. The demo renders a heading and a button that, on each click, pushes a "Clicked N times" notification to the page over Vaadin's server bridge with zero handwritten JavaScript. It showcases how much fiddly setup the booth absorbs: Vaadin quietly needs a full JDK, Maven, and a Node.js frontend toolchain, and lining all three up by hand is exactly the kind of yak-shave that stops people from ever trying the framework. Here they arrive pre-provisioned and pre-agreed, so you go from zero to a live server-driven UI without touching npm, nvm, or a JDK installer.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # mvn spring-boot:run
```

The first run downloads dependencies (incl. the Vaadin frontend toolchain — Node.js is preinstalled in the booth so this is fast). When it's ready, open http://localhost:8080/ on the host. Click the button — Vaadin updates the page through its WebSocket bridge with zero handwritten JavaScript.

## What's inside

- `.booth/Boothfile` — JDK (Temurin 21), Maven, Node.js (Vaadin uses it during the frontend build), and the Java VS Code extension.
- `.booth/config.toml` — exposes container port 8080.
- `pom.xml` — `spring-boot-starter-parent` 3.4 + `vaadin-spring-boot-starter` 24.5.
- `src/main/java/com/example/Application.java` — Spring Boot entry + a `MainView` (`@Route("")`) with a counter button.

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
