# Claude Code in a Booth

Claude Code works best when it can act: run your tests, install a package, edit files, try a
command and read the error. On your host, every one of those actions reaches your real home folder,
SSH keys and cloud credentials, so you end up approving each step by hand.

A booth gives Claude a place to act freely. It is a container with Claude Code already installed,
your project mounted at `/home/coder/code`, and nothing else from your host unless you put it
there. You keep your login, your settings and your session history, and Claude gets a sandbox in
which "yes, go ahead" is a reasonable default.

This article shows the two ways to use it:

- **As a chat partner inside the booth** (the main use). You open a session and work with Claude
  on the project, the way you would at your desk.
- **As a one-shot command** for scripts, Justfile recipes and quick questions.

Two ready-made examples go with it:
[claude-example](../../../examples/booths/claude-example/) (reuses the host's `claude`
login) and [claude-token-example](../../../examples/booths/claude-token-example/) (logs in with
a token).

## 1. Add Claude Code to your project

From your project folder:

```bash
booth config --select claude-code+auto-accept
```

Or run `booth config` and pick **Claude Code** under AI Tools in the TUI. This writes `.booth/`
with these pieces:

| Piece | What it does |
| --- | --- |
| `claude-code` | Installs the `claude` CLI in the image. No Node setup on your side. |
| `credential` *(on by default)* | Mounts your host's Claude login into the booth, read-only. |
| `settings-cache` *(on by default)* | Keeps `~/.claude` (settings, history, sessions) across booth restarts. |
| `auto-accept` | Lets Claude use its tools without asking, but denies destructive git commands and `rm -rf /`. |
| `token-credential` *(optional)* | Passes a `CLAUDE_CODE_OAUTH_TOKEN` from the host into the booth. See [Logging in](#logging-in). |

### Logging in

Claude Code in the booth needs a Claude login. There are three ways to give it one, and a booth
can accept all three at once:

```bash
booth config --select claude-code+auto-accept+token-credential
```

| Your host | What to do | How often |
| --- | --- | --- |
| Linux, `claude` already logged in | nothing | never |
| any system, with a token | start the booth with `CLAUDE_CODE_OAUTH_TOKEN` set | token once, then each start |
| anything else | run `/login` in the booth | once per project folder |

**1. The host's login (Linux: nothing to do).** `credential` mounts your host's
`~/.claude/.credentials.json`, read-only, on every start. If you have used `claude` on the host
(`claude`, then `/login`), every booth from this folder is logged in too. This does not work on
macOS, where Claude Code keeps the login in the Keychain and there is no file to mount, nor on a
host where you never logged in. The booth still starts; `claude` then asks you to log in.

**2. A token (macOS, Windows, CI, or to keep your login out of the booth).** `token-credential`
passes `CLAUDE_CODE_OAUTH_TOKEN` into the booth. Create the token once on the host. It needs a
Pro, Max, Team or Enterprise subscription, not API billing:

```bash
claude setup-token        # log in in the browser; copy the sk-ant-oat01-... token (shown once)
```

Then give it to the booth in one of these ways:

- **[EnvFolio](https://github.com/NawaMan/EnvFolio)** keeps the token encrypted and hands it only
  to the command you run. Store it once, and it works for every booth on the machine:
  ```bash
  folio insert secret claude/code-oauth-token     # paste the token; asked twice, no echo
  folio exec -s claude -- ./booth                 # each start
  ```
  `folio` names the variable after the entry's path, so `claude/code-oauth-token` becomes
  `CLAUDE_CODE_OAUTH_TOKEN`.
- **`.booth/.env`**: add the line `CLAUDE_CODE_OAUTH_TOKEN=sk-ant-oat01-...`. The file is
  gitignored, and booth refuses to start if it is not.
- **The shell**: `export CLAUDE_CODE_OAUTH_TOKEN=sk-ant-oat01-...` before `./booth`.

When the token is set, Claude Code uses it and ignores the host's login. When it is not set, the
host's login is used. Never put the token in `config.toml`, a Justfile or any committed file. To
have a booth that takes only the token and never mounts the host's login, switch `credential` off:
`--select claude-code+auto-accept+token-credential~credential`, as
[claude-token-example](../../../examples/booths/claude-token-example/) does.

**3. Log in inside the booth.** Run `claude` in the booth, then `/login`, and follow the link.
`settings-cache` keeps the login in `.booth/cache/` (gitignored), so you do this once per project
folder.

**Check it.** In the booth: `claude -p "Reply with one word: pong"`. `OAuth session expired` means
the host's login is out of date: run `claude` and `/login` on the host, then start the booth
again. `OAuth access token is invalid` means the token is wrong or revoked. A booth that is
already running keeps the token it was started with: stop it and start it again.

## 2. Chat with Claude inside the booth

This is the everyday use. Start the booth and open a session:

```bash
booth            # a shell in the booth, in /home/coder/code
claude           # a Claude Code session on your project
```

From then on, work with it as you would on your host:

```text
> The login test fails since yesterday. Find out why and fix it.
> Add a --dry-run flag to the deploy script, with a test.
> Explain how the cache layer decides when to evict.
```

What changes inside the booth:

- **Fewer prompts.** With `auto-accept`, Claude installs packages, runs the test suite and edits
  files without stopping at every step. The deny list still blocks force-pushes, `git reset
  --hard`, `git clean -f` and similar commands, and a startup hook protects mounted volumes from
  `rm -rf`. To see the rules, read `.booth/home-seed/.claude/settings.json`.
- **A smaller blast radius.** Anything Claude installs or breaks stays in the container. Your
  project folder is shared, so edits show up in your editor on the host as Claude makes them.
  Review them with `git diff` as usual.
- **Sessions survive.** `settings-cache` keeps `~/.claude`, so after a restart `claude --continue`
  picks up the last conversation, and `claude --resume` lists older ones.
- **Online lookups work.** `WebSearch` and `WebFetch` are allowed, so Claude can check
  documentation or a changelog while it works.

You do not have to open a shell first. From the host:

```bash
booth exec --run --it -- claude
```

This starts the booth if it is not already running, and opens Claude in it. `--it` gives the
session a terminal. Both examples wrap this as `just claude`.

Keep a second terminal on the host for your editor, `git` and anything that needs your own
credentials. Claude works in the booth, and you review and push from the host.

## 3. One-shot tasks

Sometimes you want an answer or a small job done, not a conversation. `claude -p` prints the
result and exits. Inside the booth:

```bash
claude -p "Summarise what changed in the last five commits"
claude -p "List the TODO comments in src/ as a markdown table" > todos.md
```

From the host, put it in a script and call the script through the booth. That way quoting stays
simple, and you can restrict the tools for unattended runs:

```bash
# scripts/ask-claude.sh
claude -p "$1" --allowedTools "Read" "Glob" "Grep" "Bash(ls:*)" </dev/null
```

```bash
./booth exec --run -- scripts/ask-claude.sh "Which config keys does the server read?"
```

The examples ship this as `just ask "your prompt"` (add `--quiet` first to hide the booth's
start/stop messages), and
[claude-example](../../../examples/booths/claude-example/README.md#vet-a-repo-before-you-run-it)
builds a bigger job on the same idea. `just vet <git-url>` clones a stranger's repository into the
booth and has Claude write a safety report on it, before anything from it runs on your machine.

> **Quoting.** `./booth -- claude -p "'your prompt'"` also works for a quick test, but the words
> after `--` are run through `bash -lc`, so the prompt needs two layers of quotes. A script or a
> Justfile recipe avoids that.

## Try it

```bash
cd examples/booths/claude-example      # or claude-token-example
./booth                                    # then: claude
```

Ask it about the example itself ("What does `just vet` do, step by step?"), let it change
something, and watch the change appear in your editor on the host.
