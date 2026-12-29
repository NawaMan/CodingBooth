# Spring Boot Example

This example is a minimal Spring Boot web app running inside a CodingBooth workspace. A single `@RestController` serves a plain-text greeting at `/` and a JSON `pong` map at `/api/ping`. It showcases precise version compatibility: a matched Temurin 21 JDK and Maven are pinned together, and Java builds are unforgiving when a toolchain drifts. The booth guarantees the two agree, so you never hit the classic "unsupported class file version" wall or a wrong-JDK build failure — the exact toolchain the project expects is simply present.

## Run

```bash
./booth run
# inside the booth:
just --list
just run                 # mvn spring-boot:run
```

Then open:
- http://localhost:8080/ — text greeting
- http://localhost:8080/api/ping — JSON

The first run downloads dependencies; subsequent runs are fast.

## Shared Gradle cache

The booth also installs Gradle and mounts `booth-cache-gradle` on `~/.gradle/caches/modules-2`. The Spring app still builds with Maven. `cache-try/` is a one-dependency Gradle build used only to fill that volume. The first start rebuilds the image so Gradle is on `PATH`.

```bash
./booth -- 'cd cache-try && gradle dependencies --no-daemon'
```

Copy this folder to a second path and run the same command. The second run resolves Guava from `booth-cache-gradle`. Gradle does not print a download line for this task. Run one Gradle booth at a time; two writers on `modules-2` can block each other. List the volume with `docker volume ls --filter label=cb.volume=cache`.

## What's inside

- `.booth/Boothfile` — sets up the JDK (Temurin 21), Maven, Gradle, and the Java VS Code extension.
- `.booth/config.toml` — exposes container port 8080 to the host, and mounts `booth-cache-gradle`.
- `pom.xml` — Spring Boot 3.4 parent + `spring-boot-starter-web`.
- `src/main/java/com/example/DemoApplication.java` — entry point + `@RestController` with two routes.
- `cache-try/` — small Gradle build (`com.google.guava:guava:33.4.8-jre`) for the shared cache.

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
