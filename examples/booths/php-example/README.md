# PHP Example

This example is a minimal PHP environment with Composer for dependency management. The bundled anagram checker takes two words or phrases, normalizes and sorts their letters, and reports whether they are anagrams of each other. The selling point here is that your host stays untouched: PHP and Composer come up in a single line and run entirely inside the container. Anyone who has installed PHP locally knows the mess — a system PHP some other tool depends on, clashing versions, php.ini and extension juggling you are afraid to disturb. This booth sidesteps all of it, giving you a clean, disposable PHP and Composer environment for the demo (or your own project) while your machine's system PHP is never added, changed, or endangered.

**Stack:** PHP, Composer

## Quick start

```bash
# 1. Launch the booth
cd examples/booths/php-example
booth

# 2. Inside the booth — run the anagram demo
just --list
just run listen silent   # ./run-anagram.sh listen silent
```

## What's included

| Component | Details                              |
|-----------|--------------------------------------|
| Runtime   | PHP CLI                              |
| Package   | Composer                             |
| Sample    | `src/anagram.php`                    |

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
