# Firebase Example

This example is a booth preconfigured for Firebase development with the Firebase CLI. Your host Firebase CLI credentials (`~/.config/configstore/firebase-tools.json`) are mounted read-only and seeded into the container, so `firebase login:list` and `firebase projects:list` work right away. The credentials are seeded read-only from the host rather than committed, so `firebase deploy`, `projects:list`, and the rest are authenticated the instant the booth starts — no re-login, no token pasted into the project. Your Firebase login lives on the host and the booth simply borrows a copy, keeping it out of git and out of any image you build or share. Onboarding a teammate to the project becomes "open the booth" instead of walking them through `firebase login` and hoping they don't commit the token.

## Prerequisites

You need Firebase CLI credentials configured on your host:
```bash
~/.config/configstore/firebase-tools.json
```

If you don't have these, set them up with:
```bash
firebase login
```

## How It Works

The `.booth/config.toml` mounts the host Firebase credential **file** read-only to
`/etc/cb-home-seed/.../firebase-tools.json` (`firebase+credential`). At container
startup, booth seeds that file into `~/.config/configstore/`. The Firebase setup's
startup also **replaces an empty or `{}` placeholder** (firebase-tools often writes
one before a real login), so host credentials still win without clobbering a real
in-container login.

This means:
- Your host credentials stay protected (read-only mount)
- The container gets a writable copy
- Firebase CLI works out of the box even when a stub `{}` file already exists

## Try It

### From Host

```bash
./booth -- ./check-connection.sh
```

### From Container

```bash
./booth
# Then in the container:
firebase login:list
firebase projects:list
```

### Run it

```bash
just --list
just check               # ./check-connection.sh — OK when the Firebase CLI is logged in
just whoami              # firebase login:list
just projects            # firebase projects:list
just version             # firebase --version — the only recipe that needs no credentials
```

Every recipe but `version` needs your host logged in to Firebase first (`firebase login`, see
[Prerequisites](#prerequisites)): they run against the credentials seeded from your host, and
without them `just check` reports `FAILED`.

## What's Mounted

| Host Path | Container Path | Notes |
|-----------|----------------|-------|
| `~/.config/configstore/firebase-tools.json` | `/etc/cb-home-seed/.config/configstore/firebase-tools.json` (then seeded to `~`) | Firebase CLI credentials; `:ro` host mount |

## Security Notes

- Credentials are NOT stored in version control
- The mount uses `:ro` (read-only) to protect your host files
- Changes inside the container don't affect your host credentials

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
