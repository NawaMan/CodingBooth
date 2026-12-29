# rattle-example

A tour of [Rattle](https://github.com/anthropics/rattle), Anthropic's research-preview language
for programs that are proved correct, and of **AnTT**, the proof assistant it is built on. It
goes in three steps, each with its own `just` recipes (`just --list`):

1. **AnTT on its own** — proofs, and no program. Works at once.
2. **Rattle** — a small program whose contract is proved when it builds.
3. **Rattle's own example** — `exprc`, a compiler written in Rattle and proved correct down to
   the x86 executable it writes.

Selected with `rattle+skills` and `antt` (both experimental, x86-64 only), plus
`claude-code+auto-accept+token-credential`, so [Claude Code](#with-claude-code) is in the booth
and knows both.

## 1. AnTT: proofs

AnTT is a cubical type theory with Agda-like syntax. A proof is a term you write, and
`antt check` accepts a file only when every term has the type it claims. The booth has a prebuilt
AnTT, so this part needs no build.

```antt
pub reverse-reverse : (xs : List A) → reverse (reverse xs) ≡ xs
unfolding ◌++◌ reverse
reverse-reverse [] = refl
reverse-reverse (x ∷ xs) =
    reverse-append (reverse xs) (x ∷ [])
    ∙ ap (λ (t : List A). x ∷ t) (reverse-reverse xs)
```

| Path | What it is |
| --- | --- |
| `antt/src/Lists.antt` | lists from scratch: append, reverse, and proofs by induction that reversing twice gives the list back |
| `antt/src/Bag.antt` | bags, where order does not matter: a `swap` constructor that is an equation, and a `sum` that must respect it (AnTT's README example) |
| `antt/todo/` | an unfinished proof with a hole, `?step` |
| `antt/wrong/` | a false statement, `2 + 2 ≡ 5` |

```bash
just check                    # check every proof in antt/src (well under a second)
just recheck                  # recheck them all with antt-core, AnTT's small, slow kernel
just show example.Bag.total   # a proof as the kernel sees it, and the axioms it rests on (none)
just todo                     # the goal of the hole ?step
just wrong                    # 2 + 2 ≡ 5 refused (the recipe fails, on purpose)
```

To write a proof, leave a hole and let AnTT say what it must be. `just todo` prints

```
goal ?step in `add-zero`
    n : N
  ⊢ add (succ n) 0 ≡ succ n  (computed: succ (add n 0) ≡ succ n)
```

and `ap succ (add-zero n)` closes it.

## Build the Rattle compiler, once per machine

Steps 2 and 3 need the Rattle compiler, and upstream publishes no binary. `just bootstrap`
(`rattle-bootstrap` in the booth) clones anthropics/rattle at the commit the template pins and
runs its self-hosting bootstrap: **4 to 6 hours on 12 cores, 32 GiB of memory, about 10 GB of
disk**, and an x86-64 CPU with AVX2. The result lives in the docker volume `booth-cache-rattle`
(mounted at `/opt/rattle`), so every later booth and project reuses it.
`docker volume rm booth-cache-rattle` starts over.

## 2. Rattle: a program with a proved contract

Rattle code looks like Rust; a contract (`ensures`) is written in AnTT, and the build proves it.

```rattle
#[total]
fn max(x: u8, y: u8) -> u8
    ensures { result ≡ specs.larger x y }
{
    if x < y { y } else { x }
}
```

| Path | What it is |
| --- | --- |
| `src/main.rt` | the code and its contracts |
| `specs/Lib.antt` | what the contracts mean (`larger`), in AnTT |
| `proofs/Lib.antt` | the proof of `max`'s contract, in AnTT, the language of step 1 |
| `BUILD.bazel`, `MODULE.bazel` | a Bazel module that uses Rattle from `/opt/rattle/src/rattle` |

```bash
just build   # prove the contract and build; fails if a proof does not check
just run     # prove, build and run: max(3, 7) = 7, max(200, 9) = 200
just dev     # recheck only what changed, printing each open goal
```

The first build also checks Rattle's standard library (about 5 minutes on 12 cores). Try
breaking it: change the `ensures` to `result ≡ x`, and `just build` fails, because `max(3, 7)` is
not `3`.

## 3. Rattle's own example: a verified compiler

[`exprc`](https://github.com/anthropics/rattle/tree/main/rattle/examples/exprc) is one of the
examples Rattle ships. It compiles a small stack language of 64-bit arithmetic to an x86 Linux
executable, and its contract says the executable prints exactly what an interpreter of the
language computes. The proof goes down to Anthropic's formal model of x86: loading the ELF file,
decoding each instruction, and the system calls. This project builds it from the Rattle source in
the volume (`@rattle//examples/exprc/cli`), so nothing of it is copied here.

```bash
just compile                       # 1 2 add 7 mul neg = -21
just compile '6 7 mul'             # 6 7 mul = 42
```

`compile.sh` does the work: it builds exprc, pipes the expression into it, and writes the
executable to `out/program`, which you can run again on its own. The proofs
are in `/opt/rattle/src/rattle/examples/exprc` (its `README.md` walks through them). Rattle's
other examples (zlib, a ray tracer, correctly rounded `f32` functions, threads over chunks) build
the same way, as `@rattle//examples/<name>/...`; this project does not test them, and the larger
ones take much longer.

## With Claude Code

Claude Code is installed in the booth. `rattle+skills` adds the upstream `rattle` and `antt`
agent skills to `~/.claude/skills`, so `claude` knows both: ask it to fill `?step`, prove
something new in `antt/src`, or give `max` a stronger contract. With `auto-accept` it runs
`antt check` and `bazel` without asking each time; destructive git commands stay denied.

```bash
./booth          # a shell in the booth
claude           # a Claude Code session on this project
```

The booth takes a Claude login in three ways. Use the first one that fits your machine:

| Your host | What to do | How often |
| --- | --- | --- |
| Linux, `claude` already logged in | nothing | never |
| any system, with a token | start the booth with `CLAUDE_CODE_OAUTH_TOKEN` set | token once, then each start |
| anything else | run `/login` in the booth | once for this folder |

### 1. The host's login (Linux: nothing to do)

If you have used `claude` on this machine, start the booth and run `claude`. The booth mounts
your `~/.claude/.credentials.json`, read-only, on every start.

This does not work on macOS, where Claude Code keeps the login in the Keychain and there is no
file to mount. It also does not work if you never logged in on the host. In both cases the booth
starts as usual, and `claude` asks you to log in: use way 2 or 3.

### 2. A token (macOS, Windows, CI, or to keep your login out of the booth)

A token works on every system, and the booth then holds only something you can revoke. It needs a
Pro, Max, Team or Enterprise subscription (not API billing). Create it once on the host:

```bash
claude setup-token        # log in in the browser; copy the sk-ant-oat01-... token (shown once)
```

Then give it to the booth as `CLAUDE_CODE_OAUTH_TOKEN`, in one of these ways:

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
host's login is used. Never put the token in `config.toml`, the Justfile or any committed file.

### 3. Log in inside the booth

Run `claude` in the booth, then `/login`, and follow the link. The login is kept in
`.booth/cache/` (gitignored), so you do this once for this folder.

### Check it

```bash
claude -p "Reply with one word: pong"
```

`OAuth session expired` means the host's login is out of date: run `claude` and `/login` on the
host, then start the booth again. `OAuth access token is invalid` means the token is wrong or
revoked. A booth that is already running keeps the token it was started with: `./booth stop`,
then start it again.

## Tests

`.cb-tests/` checks the AnTT proofs (and that the false one is refused and the hole's goal is
printed), bootstraps the compiler (a no-op once built), proves and runs `max`, checks that a
false contract is rejected, and compiles two expressions with exprc. The example is skipped by a
default example run, since its first run takes hours:
`examples/booths/run-example-tests.sh --example rattle-example`.

Upstream's warning applies: Rattle "is not security audited, so it should not be used for
deployment or verification of untrusted or malicious code".
