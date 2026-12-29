# AGENTS.md — Working on CodingBooth

Guidance for an AI agent (Claude Code, Grok, or similar) helping develop **this repository** —
the CodingBooth launcher, templates, variants, tests, and site.

Read `README.md` for the user-facing product overview. This file is the *operator's manual* for
agents working on the codebase.

**Not the same as:**

| Doc | Audience |
| --- | --- |
| **This file (`AGENTS.md`)** | Agents editing *this* git repo |
| `docs/AGENT.md` | Agents running *inside* a booth container |
| `docs/AGENT_SETUP.md` | Helping *users* stand up a booth in their own project |

**Authoring the catalog** — setups, templates, and extensions — has its own set of references. They
describe `variants/base/setups/` and `templates/` in *this* repo, so they are repo work, not user
docs. Start from the **`setup-work`** skill, which is the workflow; these are what it draws on:

| Doc | Covers |
| --- | --- |
| `docs/UNDERSTAND_SETUPS.md` | **start here** — the map: setup, install, variant, template/extension, recipe, local `.booth/`, example, and how they connect |
| `docs/BOOTH_SETUP.md` | setup script conventions — the startup/profile/starter trio, LEVEL ordering, shared helpers (`skip-setup`, `cb-has-*`, `cb-*-icon`) |
| `templates/README.md` | template *patterns* — Boothfile order bands, arg style, run-args and volumes, autostart + expose, per-order catalogue |
| `docs/AGENT_TEMPLATE.md` | template *schema* — every `template.toml` / `*--extension.toml` key, params, merge rules, catalog guards |
| `docs/AGENT_RECIPE.md` | recipe files (`--select @name`) |

---

## Quick start for agents (read this first)

Get the environment and git shape right before editing. Wrong branch / wrong checkout wastes a
whole session.

**Two hard stops before any feature edit (Rules 0 and 0b):**

1. **Proposal before code** — post Problem · Diagnostic · Approach, then wait (Rule 0).
2. **Linked worktree** — feature work is **not** edited on `main`. Before the first substantive
   write: either you are already under `worktree/<name>/`, or you create that checkout and work
   **only** there. **"Yes" / "go ahead" / "Let's go" authorises the *work*, not the *checkout*.**
   It is never permission to edit the main clone. Full text: Rule 0b and *Session = linked
   worktree + branch* below.

### Proposal before code — study, discuss, then edit

**Default for any change that is not pure Q&A.** Research is fine (read files, search, run
read-only commands). **Writing is not** — no source edits, no scaffolding, no "I'll start while
I explain" — until you have posted a short proposal and the user has replied.

Post **three headings, a few sentences each**, then **stop and wait**:

1. **Problem** — restate what the user wants in plain language, so a mismatch surfaces before
   code.
2. **Diagnostic** — what you found in the tree: what already exists, what is the outlier, which
   constraint bites. Put 1–2 clarifying questions *here* when something is still ambiguous.
3. **Approach** — how you intend to do it, including deliberate non-goals and open choices the
   user should pick. **When the change will touch source**, Approach **must** name the checkout
   in one explicit line — either:
   - **Worktree:** `worktree/<name>` + branch `<name>` (this is the default for feature work), or
   - **Main / here:** only if the user already opted out ("here", "on main", "no worktree") or
     the change is a pure docs/typo one-liner they want on main.

   A proposal that describes the code change but **omits the checkout** is incomplete — fix it
   before asking for a green light. After green light, if you are still on the main clone and
   Approach said worktree, **create the worktree first**; do not start writing on main.

Proceed only when the user agrees, picks an option, or explicitly green-lights
("do it", "implement", "yes", "go ahead"). One approval covers that plan — not every later
surprise; if the approach has to change, re-propose the delta.

**Skip the gate when:**

- Pure questions / orientation with **no** code change
- The user already approved this approach in the **same thread**
- They explicitly skip it ("just implement", "no plan", "don't discuss")
- Mechanical follow-through of an **already-agreed** plan (the next step of work already green-lit)
- A skill's **own** gate already covers the same wait — but **not every skill menu is enough**.
  - `todo-add`: recording an idea is not implementation; no proposal gate (but do not build).
  - `todo-pick`: the menu only chooses *which* feature. After the pick you **still** post
    Problem · Diagnostic · Approach and wait — a one-line pitch is not a plan.
  - `work-start`: its step 2 *is* the form, posted before the worktree exists (replaces a second
    copy of it).
  - `work-finish`: preflight report *as* Problem · Diagnostic · Approach, then wait (replaces a
    second copy of the form).

This is Rule 0 under *Rules you must follow*. **Rule 0b (worktree isolation) is not skipped by a
green light** — it is a separate pre-edit check. Skills that implement things restate both at the
top so they are hard to miss when a skill is loaded alone.

### How to run things (this product repo)

CodingBooth is a **Go CLI + Docker variants + shell setups + templates**. Agents develop it on the
**host** (Go toolchain + Docker). That is different from consumer projects that *use* a booth for
Node/pnpm — here the product *is* the booth tooling.

| Goal | Command |
| --- | --- |
| Build the CLI | `./build/cli-build.sh` |
| Go unit tests | `(cd cli && go test ./...)` |
| Focused package tests | `(cd cli && go test ./src/pkg/booth/ -count=1)` |
| Shell automate suite (subset / as needed) | `tests/run-automate-tests.sh` (long; prefer targeted tests under `tests/…`) |
| Writing or changing a shell test | read `tests/README.md` first — which suite, which helper library, how to pick a port, and the `set -e` traps that silently skip a case |
| Why did a booth call return nothing? | `tests/logs/complex-booth-calls.log` — the complex suite traces every booth call's command, exit code, and stderr (tests themselves discard stderr). Set `CB_DIAG_LOG=<path>` to trace any suite; `CB_DIAG_LOG=/dev/null` to opt out. |
| Rebuild base/variant images | `./build/docker-build.sh base` (or listed variants) — only when the change needs a new image |
| Wrapper smoke tests | scripts under `tests/wrapper/` |
| An example's `booth` / `just` recipe | `./examples/update-booth.sh` once per checkout (wrappers + locks at `version.txt`); after that `./booth` there runs this build, because `./build/cli-build.sh` seeds the shared cache for an `x.y.z--…` version. `BOOTH=../../../codingbooth just <recipe>` still works without it |
| Blog (`blog/` is GeekPresent) | follow `blog/AGENTS.md` if present; otherwise treat as a nested site |

**Prefer the smallest verification that matches the change.** A pure Go fix should not rebuild
every Docker variant. A setup/script change may need a targeted complex test or a local booth
rebuild — say so in Approach.

**Booths you start while verifying.** Integration tests and manual checks often create Docker
containers named after the project folder. Rules:

- Check `./booth list` (or `docker ps`) before starting something long-lived.
- **Never stop or remove a booth you did not start** — it may be the user's running session.
- Tear down **your** short-lived verification containers when the check is done
  (`./booth stop --name …` / `./booth remove --name …`, or the test harness cleanup).
- Do not invent host fallbacks when the failure is "Docker is down" — stop and tell the user.

**A second booth from the same folder** may get a port suffix on the name. Worktrees are separate
folders, so each worktree gets its own booth name (the folder name). When multiple booths share a
code path, `booth exec` may require `--name` — pick the one you started, or ask.

### Authoring a `.booth/` — generate it, never hand-write it

Any `.booth/Boothfile` + `config.toml` you create in this repo — an example workspace, a
`tests/complex/` fixture, a booth for a consumer project — must be **`booth config` output**. Typing
them by hand produces a booth that `booth config` classifies as hand-written and then refuses to
regenerate: `--no-tui` aborts unless given `--overwrite` or `--beside`, and the TUI opens behind a
blocking warning dialog and will not save until "overwrite" is typed in full. That is the right
treatment for a user's own edits and the wrong one for something we ship. The mechanism, and the
two ways through it:
**[booth config → Hand-Written Files](docs/BOOTH_CONFIG.md#hand-written-files)**.

```bash
export CB_TEMPLATES_PATH="$PWD/templates"        # local templates: edits show without a rebuild
(cd "$WS" && "$REPO/codingbooth" config --no-tui --overwrite \
    --select 'go+vscode-ext' --expose '+-1910:8090')
rm -f "$WS/.booth"/*.bak                          # only if it replaced something
```

Rules that follow from it:

- **Commit three files**, not two: `Boothfile`, `config.toml`, **and `.booth/.generated`** — the
  fingerprint sidecar is what makes the guard work after a clone. Without it a file is only
  *adopted* on its header, and any later hand-edit goes undetected.
- **Run it from inside `$WS`, not with the path as an argument.** The target path lands verbatim in
  the `# Configured by:` header, which is how `server-example` ended up shipping an absolute
  `/home/nawa/...` path in a committed file.
- **Don't restate a value that equals the template default** (`booth template show <name>` lists
  the defaults). The TUI drops such a pin from the header's DSL, so a first open-and-save produces
  a spurious diff.
- **Then prove the round trip**, because "it generated" and "the TUI reproduces it" are different
  claims: re-run `booth config --no-tui --overwrite` with no flags and `cmp` both files against
  their previous content. Identical means the header is a complete baseline. To drive the real TUI,
  the `tests/config-tui/` harness does it (needs `vhs`, `ttyd`, `ffmpeg`).
- **Reach for a flag, not an editor,** for everything the generated files hold: `--expose`,
  `--env`, `--mount`, `--cmd`, `--variant`, `--port`, and `--set` for any other `config.toml` key.
  One hand-edit afterwards and the fingerprint no longer matches — which is exactly the state you
  were avoiding. (`booth config --help` lists them all.)

Everything else under `.booth/` (`setups/`, `startups/`, `home/`) is yours to write by hand — those
are copied, not regenerated, and survive a reconfigure untouched.

### Session = linked worktree + branch (GitKraken-visible)

**This is the only setup for isolated agent sessions on this project.** One session folder, one
branch, registered with the main clone so GitKraken lists it.

```bash
# from the main clone root, e.g. ~/dev/git/CodingBooth
mkdir -p worktree
git worktree add worktree/<name> -b <name>    # branch + linked checkout in one step
cd worktree/<name>
# Stamp the session version (see *Worktree version stamp* below), then:
claude                                        # or grok / your agent CLI — start it HERE, from inside
```

Start the agent **inside** the folder git already made. Do not use an agent CLI's own worktree
feature to create it (see below).

| Piece | Value | Notes |
| --- | --- | --- |
| Working tree | `<repo>/worktree/<name>/` | Open this in the editor / agent CLI / GitKraken |
| Branch | `<name>` (same as the folder) | Created by `-b <name>`; already checked out |
| Version stamp | `x.x.x--<name>` in `version.txt` | See *Worktree version stamp* below |
| Git bookkeeping | `<repo>/.git/worktrees/<name>/` | Auto; **never** open or check out files here |
| Gitignore | `/worktree/` in `.gitignore` | Nested under main → must be ignored |

Check that GitKraken will see it (open the **main** repo, not only the worktree path):

```bash
git worktree list
# …/CodingBooth                      […] [main]
# …/CodingBooth/worktree/<name>      […] [<name>]
```

A healthy linked worktree has a **file** `.git` pointing at the main repo (not a `.git/` directory):

```text
gitdir: /…/CodingBooth/.git/worktrees/<name>
```

**Do not let an agent CLI create the isolation for this project.** Most of them ship a worktree
feature that puts the checkout somewhere *outside* `<repo>/worktree/` — under the tool's own home
directory, or a temp dir:

- **Grok** — `grok --worktree=…` / `grok -w` / Ctrl+W → often a **standalone clone** under
  `~/.grok/worktrees/…` (a full `.git/` directory, not a linked worktree)
- **Claude Code** — `EnterWorktree`, or an agent spawned with `isolation: "worktree"` → a linked
  worktree, but in a scratch location of its choosing

Either way the checkout is **invisible** to GitKraken's worktree list for the main repo, which is
the whole point of the recipe above. Use `git worktree add worktree/<name>` yourself and start the
agent inside it.

If one already exists and the user wants GitKraken: move work aside, `git worktree add
worktree/<name> <branch>` from main, re-apply any uncommitted edits, delete the stray checkout.

Optional: an agent CLI's home-dir bucket can be redirected so accidental paths resolve under the
repo (this does **not** convert a standalone clone into a linked worktree):

```bash
# from main clone — only if you want the path alias
ln -sfn "$(pwd)/worktree" ~/.grok/worktrees/git-codingbooth
```

When the user asks for “a session”, “a worktree”, or a feature checkout: run the recipe above
(or confirm `worktree/<name>` already exists and is linked), then work **inside** that folder.
Prefer the **`work-start`** skill — it judges whether the task really is *work*, folds in the
Rule 0 proposal, and ends with you inside the worktree. Keep `/worktree/` in `.gitignore`.

**Default for feature work: use a linked worktree** (`worktree/<name>` + branch `<name>`) — this
is **Rule 0b**, not a soft preference. Unless the user says otherwise ("here", "on main", "no
worktree") or you are **already** inside one, **stop before the first substantive edit** and create
the checkout from the main clone root:

```bash
mkdir -p worktree
git worktree add worktree/<name> -b <name>
cd worktree/<name>
```

Prefer a short name from the task (`mnemonic-underline`). Tell the user the path and branch. Do
**not** use the agent CLI's own worktree feature (see above). `todo-pick` asks, and defaults the
answer to worktree — hand the setup itself to `work-start`. Do **not** invent a worktree for pure
Q&A, docs-only nits the user wants on main, or a one-line fix they explicitly want in place.

**Worktree version stamp.** As soon as you are inside `worktree/<name>/`, retarget `version.txt`
from main's `x.x.x--rcN` (or bare `x.x.x`) to `x.x.x--<name>`. Keep the numeric triple; replace any
existing `--…` suffix with `--<name>`. Example: `0.77.0--rc2` → `0.77.0--anythingllm`. Leave the
README `**Current Version:**` line alone: it shows the last stable release, not the version in
development, and the pre-commit hook accepts that. Do **not** use `build/set-version.sh` for this —
it only accepts `--rc#`.

That label is how the CLI and Docker image tags (`nawaman/codingbooth:base-0.77.0--anythingllm`)
tell this session apart from main's `--rc` tag. After stamping, retag the local images rather than
rebuilding Ubuntu:

```bash
# from worktree/<name>/
old=$(tr -d ' \t\n\r' < ../../version.txt)   # main clone, e.g. 0.77.0--rc2
new=$(tr -d ' \t\n\r' < version.txt)         # this worktree, e.g. 0.77.0--anythingllm
# Every variant built locally, not only base: a desktop or notebook example
# would otherwise look for <variant>-${new} on Docker Hub, where it never exists.
for img in $(docker images --format '{{.Repository}}:{{.Tag}}' nawaman/codingbooth | grep -- "-${old}\$"); do
  docker tag "$img" "${img%-${old}}-${new}"
done
./build/cli-build.sh
```

The stamp is a **session label, not a release**. Commit it like any other change during the
session (on its own or riding inside a feature commit — either is fine). Do **not** add a "restore main version" commit before landing:
landing runs `build/strip-session-stamp.sh`, which rewrites the branch so that the stamp commit, any
restore commit, and the stamp inside feature commits are all gone. Main's history shows only the
real changes, and `x.x.x--<name>` never reaches it.

**Pre-edit self-check (feature work) — fail closed:**

- [ ] `pwd` is under `…/worktree/<name>/` **or** the user opted out of isolation
- [ ] `git branch --show-current` is **not** `main` / `master` (unless the user opted out)
- If either box fails: **do not write**. Create or enter the worktree first, then continue.

### Landing a worktree's branch into main

Merging is a deliberate act, same bar as a push (Rule 8) — only when the user asks to
land/merge a worktree's work, never on your own initiative. Prefer the **`work-finish`** skill.
Summary of the procedure:

0. **Preflight (read-only), including a gap audit** — git shape (clean main, behind/ahead,
   merge-tree) **and** land-time **gaps** only: (1) tests that should exist but do not,
   (2) docs not updated for user-visible behaviour, (3) experiments not concluded,
   (4) accidental changes. If none: say **`No gaps.`** only — no checklist walkthrough. If
   some: list them plainly and **wait** (close gaps vs land as-is). Do not auto-fix.
   "Not yet committed" is a process step, not a gap. Full text: `work-finish` skill step 0b.
1. **In the main clone**, stash anything uncommitted so main is clean before the merge
   (`git stash push -u -m "land-<branch>"` — skip if main is already clean).
2. **In the worktree**, strip the session stamp from the branch history, then rebase onto main:
   `build/strip-session-stamp.sh && git rebase main`. The script rebuilds every branch commit with
   `version.txt` and the README `**Current Version:**` line each at the value it had where the
   branch forked (older sessions stamped the README too):
   stamp-only and restore-only commits are dropped, and a stamp inside a feature commit is removed
   from it (the rest of the commit is kept). Nothing is replayed, so it cannot conflict, and the
   rebase then cannot conflict on the version either. No "restore main version" commit is made.
   Check that `git diff main -- version.txt` is empty afterwards. Resolve rebase conflicts. If the
   rebase touched covered code, re-run the relevant tests (Go unit tests and/or targeted shell
   tests) in that worktree **before** merging.
3. **From the main clone**, `git merge --no-ff <branch>` — a real merge commit, so the worktree's
   commit history is kept. **Never squash.** *Exception:* if the branch is exactly **one** commit
   (`git rev-list --count main..<branch>` = 1), a plain fast-forward `git merge <branch>` is fine —
   there is no history to preserve. Two or more commits ⇒ `--no-ff`. Count **after** step 2's
   strip — dropping the stamp commits often leaves a single commit.
4. If step 1 stashed anything, `git stash apply <sha>` (not `pop`), confirm, then `git stash drop
   <sha>`.
5. **Clean up the worktree and branch** as part of landing: stop any booth *you* started for that
   worktree, **check that no booth at all is still running from it** (a booth whose project folder
   is removed can no longer be stopped cleanly; if the user's booth is running there, ask them to
   close it and wait), then from the main clone `git worktree remove worktree/<name>` and
   `git branch -d <name>` — both **without** `--force`.

**Never push** as part of landing. The merge in step 3 only ever touches the local `main` —
pushing is its own explicit ask (Rule 8).

### Cleaning up after a session

**Clean up only what you created, and only when the user says the work is done.** A worktree holds
real work — an unmerged branch and possibly uncommitted edits — so removing one is destructive and
is the user's call, never a tidy-up you do on your own initiative. **Exception:** *Landing a
worktree's branch into main* runs worktree/branch removal automatically as the last step of a
successful merge — the merge itself is what makes that removal safe.

Most one-shot test containers need no manual teardown. Persistent `--keep-alive` / `--daemon`
booths pile up:

```bash
./booth list                        # what is actually running, and from which CODE PATH
./booth stop   --name <booth>       # stop a booth you started (add --force if it will not)
./booth remove --name <booth>       # then remove the container if it lingers
```

Before removing a worktree, make sure **no** booth is still running from it — including one the user
started, and one started from an example folder inside it. A booth keeps its stop request in the
project folder, so deleting that folder leaves a booth that only Ctrl+C can end. The command that
lists such booths is in the `work-finish` skill, step 7. If one is the user's, ask them to close it
and wait.

Then, **from the main clone** (never from inside the worktree you are deleting):

```bash
git worktree remove worktree/<name>   # refuses if there are uncommitted changes — do NOT --force
git branch -d <name>                  # -d only; refuses to drop unmerged work
git worktree list                     # confirm it is gone
```

`--force` on either command silently discards work. If git refuses, that refusal is the point:
stop and tell the user what is unmerged or uncommitted, and let them decide.

**A verification booth you started only for your own check is yours to tear down** when the check
is done. Leave up anything the user asked you to run *for them*. **Never stop a booth you did not
start.** When in doubt, ask.

### Already in a worktree → stay on the feature branch

If this checkout is an **isolated line of work** (not the long-lived main clone), the branch
should already match the folder (`git worktree add … -b <name>`). If you are still on `main` /
`master` inside `worktree/<name>/`, fix that **before the first substantive edit**:

How to tell you are in a worktree (any one is enough):

- Path is `…/worktree/<name>/…`, or `.git` is a file with `gitdir: …/.git/worktrees/…`
- `git rev-parse --git-dir` and `--git-common-dir` resolve to different paths
- The user said this is a worktree / feature session

Then:

1. Prefer branch name = folder name (`…/worktree/volume-bind-filter` → `volume-bind-filter`). Reuse
   that branch if it exists; otherwise `git checkout -b <name>`.
2. Tell the user the branch name so they can push / open the PR when ready.

**Commit** on the feature branch without asking: each coherent, verified step of the work is its
own commit (Rule 8). Still **do not** `git push`, open the PR, or merge into main unless the user
asks.

If you are on a normal day-to-day clone of `main` (no `worktree/<name>` path) and the change is
**feature work** (multi-file behaviour, anything `todo-pick` would offer), **Rule 0b applies** —
create the worktree recipe above before the first write; opt out only when the user says so. Skip
isolation for pure Q&A, tiny docs/typo fixes, or an explicit "do it here / on main". **"Go ahead"
on a plan is not an opt-out.**

---

## Skills — the executable half of this file

The recurring jobs are also shipped as **skills** in `.claude/skills/`, each a checklist that ends
in a working, tested artifact. Prefer the skill when one matches; come back here for the prose and
the background. Implementation skills still obey **Proposal before code** (Rule 0) and **feature
work in a linked worktree** (Rule 0b) — restate both at the top when a skill is loaded alone.
`todo-pick`'s menu is only the first gate (which feature); after the pick it still requires the full
form. `work-start` and `work-finish` are the bookends of a session and each *performs* the form
rather than skipping it — `work-start` as its proposal step, `work-finish` as its preflight report.

| skill | use it when |
| --- | --- |
| `blog-add` | start a blog post under `blog/` as an unpublished draft — reachable by URL, listed nowhere |
| `blog-publish` | make a draft the latest post — rename to the publish date, wire prev/next, index + front page |
| `setup-work` | add, modify, or fix a setup / template / extension — with a workspace to try it in |
| `setup-add` | thin pointer to `setup-work` (kept so the old name still resolves) |
| `test-add-unit` | a Go unit test in `cli/src/` — pure logic; the first choice whenever it fits |
| `test-add-dryrun` | `tests/dryrun/` — what the CLI *would* run, via `--dryrun`; no container |
| `test-add-boothfile` | `tests/boothfile/` — the Dockerfile a Boothfile emits; no image built |
| `test-add-setups` | `tests/setups/` — a real setup script with its tools stubbed |
| `test-add-basic` | `tests/basic/` — one real booth, started and asserted on |
| `test-add-complex` | `tests/complex/` — a multi-step lifecycle, in its own directory |
| `test-add-config` | `tests/config/` — `booth config` / `init` non-interactively (own helper lib) |
| `test-add-config-tui` | `tests/config-tui/` — the interactive TUI, driven by VHS keystrokes |
| `test-add-wrapper` | `tests/wrapper/` — the `booth` wrapper script, inside a container |
| `todo-add` | record an idea in `docs/TODO.md` only — never implement |
| `todo-pick` | "what's next?" — shortlist open `docs/TODO.md` items, user picks, then build |
| `work-start` | beginning a sizable task — judge it *is* work, propose, then create the worktree + branch |
| `work-finish` | merging a worktree's branch into main — preflight, rebase, tests, `--no-ff`, cleanup |

The nine `test-add-*` skills are one per suite, listed above roughly cheapest-first. Pick by what the
assertion needs, not by what the change touched: prefer a Go unit test, then an output-only suite
(`dryrun`, `boothfile`, `setups`), and only start a container when the behaviour is inside one. Each
skill opens by naming the cases that belong to a sibling instead. `tests/README.md` is the shared
half they all point at — port picking, the `set -euo pipefail` traps, cleanup.

---

## Rules you must follow

0. **Proposal before code.** For any change that is not pure Q&A: research read-only, post
   **Problem · Diagnostic · Approach** (a few sentences each), and **wait** for the user before the
   first substantive edit. Full text and skips are under *Quick start* → *Proposal before code*.
   Approach must name the **checkout** (worktree vs main) when source will change.
0b. **Feature work runs in a linked worktree — never on main by default.** Before the first
   substantive edit of feature work:
   1. If path is already `…/worktree/<name>/` (or `.git` is a `gitdir:` file), stay there; ensure
      the branch name matches the folder.
   2. Else if on the main clone: from the **main clone root**,
      `mkdir -p worktree && git worktree add worktree/<name> -b <name>`, then **cd into that
      folder** and only edit there. Prefer a short name from the task. Tell the user the path and
      branch.
   3. Do **not** use the agent CLI's own worktree (`grok -w` / `isolation: "worktree"` / Claude
      EnterWorktree) — those checkouts are invisible to GitKraken for this repo.

   **Skip isolation only when:** pure Q&A; docs/typo one-liners the user wants on main; the user
   said "here" / "on main" / "no worktree"; or you are already inside a linked worktree.

   **"Go ahead" on a plan is not permission to edit main.** It authorises the *work*, not the
   *checkout*. Full recipe: *Quick start* → *Session = linked worktree + branch*; executable form:
   the **`work-start`** skill, which also folds in the Rule 0 proposal.
1. **Prefer the smallest honest verification.** Match tests to the change (Go unit tests vs a
   targeted shell test vs a full image rebuild). Do not claim "done" without the check that would
   catch the bug class you touched.
2. **Do not kill the user's booths or long-lived containers.** Only stop/remove what you started
   for your own verification, unless the user asks otherwise.
3. **Keep product docs coherent with behaviour.** When behaviour changes, update the relevant
   `docs/BOOTH_*.md` / CHANGELOG Unreleased section when the change is user-visible. Do not invent
   docs churn for pure internal refactors.
4. **Default versions are prebuilt.** A setup's default — the script's pinned default, the
   template's `default`, or the "latest" it resolves — must not compile during an image build, on
   amd64 or arm64. Whatever it would build is published by
   [CodingBoothPrebuilt](https://github.com/NawaMan/CodingBoothPrebuilt) (`../CodingBoothPrebuild`)
   for x86_64 **and** arm64 (or as an `any` asset), and stays in that tool's tracked versions
   there (`TRACK_ALSO` in its `tool.conf`, when upstream tracking would drop it), so its Monday run
   keeps it built. So:
   - **Changing a default** (or adding a setup that builds something): check first that the asset
     exists for both CPUs (`gh release view <tool>-<version> -R NawaMan/CodingBoothPrebuilt`). If
     it does not, add or track it in CodingBoothPrebuilt and let it build *before* the default
     moves — never ship a default that falls back to compiling.
   - **The compile fallback** (`cb_prebuilt_install … || build_from_source`) stays, but only for
     versions a user names.
   - **Nor does a default install a compiler for a build fallback** (`build-essential`, `g++`,
     `make`): an optional native extension with no prebuilt is left out, as n8n leaves out
     cpu-features and ssh2's crypto.
   - **The one exception:** lean-interact builds its Lean REPL with `lake` during the image build.
     It uses Lean's own toolchain (no system compiler) and takes about 10 s; a prebuilt would be a
     ~230 MB binary per Lean version. Keep it as is.
8. **No push / PR / merge unless the user asks. Commit freely inside a linked worktree.**
   - **In a worktree** (`worktree/<name>`, on its own branch): commit without asking, once a
     coherent step is done and verified. The branch is the session's scratch history, and landing
     is the gate.
   - **On the main clone:** commit only when the user asks.
   - **Landing** (merging into main) happens only on an explicit "land" / "merge into main", so
     wait for that go even when the branch is fully committed. Never push as part of landing.

---

## Orient yourself (30 seconds)

- **CLI:** Go under `cli/src/` (`pkg/booth`, lifecycle, config TUI, …). Built via `./build/cli-build.sh`.
- **Wrapper:** root `booth` shell script (install, shell-config, create, pin binary).
- **Variants:** `variants/{base,codeserver,notebook,desktop-*}/` — Docker images; base holds most
  `setups/*--setup.sh`. Conventions: `docs/BOOTH_SETUP.md`.
- **Templates:** `templates/**/**.toml` — declarative pieces for `booth config` / Boothfile
  generation. Extensions are `<name>--extension.toml` beside a parent `template.toml`. Patterns:
  `templates/README.md`; schema: `docs/AGENT_TEMPLATE.md`.
- **Tests:** `tests/` (unit, config, complex, wrapper, …).
- **Examples:** `examples/booths/` — Boothfile + README, plus a `Justfile` when the sample
  has in-booth commands (`just --list` / `just run`).
- **Product TODOs:** `docs/TODO.md` plus specialized lists (`docs/TODO-BINARY_COMPANIONS.md`,
  `docs/TODO-data.md`, …).
- **Site / blog:** `site/`, `blog/` (GeekPresent static blog).

When unsure where a feature lives, search setups + templates + `cli/src/pkg` before inventing a new
layer.
