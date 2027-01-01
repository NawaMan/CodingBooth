# Changelog

This file contains a list of changes for each released version.

## Unreleased

## 0.88.0

- **Catalog version pins refreshed for 0.88.0.** New defaults: sccache 0.23.0, Julia 1.13.6, and in
  the notebook image JupyterLab 4.7.0 (jupyter-server 2.21.3, jupyterlab-server 2.29.0,
  jupyter-server-proxy 4.6.1, pip 26.3.1), evcxr_jupyter 0.23.0, goimports 0.54.0 and the IHaskell
  kernel's GHC 9.12.5 (all prebuilt). New fallbacks (used when `latest` cannot be resolved): Orca
  1.4.329, ThinkRail 0.6.2, Floci 1.1.5, lazygit 0.69.0, Gleam 1.20.0, dblab 0.57.0, Appwrite CLI
  29.0.2, glow 3.1.1, Croft 0.2.351, TTT 2.1.0, Marksman 2026-12-18, Clojure 1.12.8.1698,
  goose-lang 2026.8 and wails3 3.2.0. For these two `latest` had moved past the newest prebuilt, so
  an image build compiled them; both are prebuilt again.

- **Wrapper `1.0.1`: `booth install` works in Git Bash folders under `/tmp`.** The wrapper checked
  whether it already was the project's `./booth` by comparing two path strings. In Git Bash one
  folder can have two names (`/tmp` is also `/c/Users/<you>/AppData/Local/Temp`), so the check
  failed and `cp` refused to copy the file onto itself. Every "is that ./booth this wrapper?" check
  (install, and the hand-off from `booth` on PATH to a project's `./booth`) now asks whether both
  paths are the same file (`-ef`). Found by the new Windows job of the `install.sh` test.

- **Claude Code in almost every example.** 88 examples (rattle-example and 87 more) now select
  `claude-code+auto-accept+token-credential`, so each booth takes a Claude login three ways: the
  host's login (Linux, nothing to do), a `CLAUDE_CODE_OAUTH_TOKEN` (any system), or `/login` inside
  the booth. Each README has a short "With Claude Code" section; the full guide is the new "Logging
  in" section of [docs/demos/claude/README.md](demos/claude/README.md). Examples where Claude Code
  would conflict with what they show (the other agents, the login-off and allowlist examples, the
  host-login/token pair) are unchanged.

## 0.87.0

- **Catalog version pins refreshed for 0.87.0.** New defaults: Obsidian 1.16.2, Freelens 2.2.0,
  sccache 0.22.0, Mojo 1.3.0, protoc-gen-grpc-java 1.86.0, CloudBeaver 26.3.1. New fallbacks (used
  when `latest` cannot be resolved): just 1.60.0, Orca 1.4.320, ThinkRail 0.6.0, Floci 1.1.4,
  Appwrite CLI 29.0.1, cloudflared 2026.12.2, Fresh 0.5.13, Clojure 1.12.8.1691. Newer `suggests`
  for Flutter, Lean, DBeaver, Playwright and npm.
- **Rattle and AnTT, experimental and x86-64 only.** Anthropic's research-preview verified
  language and its proof assistant are now in the catalog. `antt` installs a prebuilt AnTT
  (checker, slow-kernel rechecker, standard library and docs) from CodingBoothPrebuilt. `rattle`
  sets a booth up for Rattle: Bazelisk, gcc and `rattle-bootstrap`. That command builds the
  compiler once per machine, on request (4 to 6 hours, 32 GiB, since upstream ships no binary),
  into the shared volume `booth-cache-rattle`. `antt+skills` and `rattle+skills` add the upstream
  agent skills for Claude Code. See `examples/booths/rattle-example` (AnTT proofs, a
  proved Rattle program, and Rattle's own verified compiler) and [BOOTH_CONFIG.md](BOOTH_CONFIG.md#rattle-and-antt-experimental-x86-64-only).
- **No more `Error response from daemon: No such container` when a booth stops.** `booth stop`
  (and `booth exec --run`, which stops the booth it started) raced Docker's own removal of the
  stopped `--rm` container, and printed Docker's error when Docker won, often after a slow stop such
  as one with a Bazel server running. Nothing had failed. It now waits for that removal instead,
  and shows an error only if the container is still there.

## 0.86.0

- **Redis installs again.** Redis moved its apt signing key on 2026-12-16; the old
  `https://packages.redis.io/gpg` answers 403, so `setup redis` failed. It now fetches
  `https://packages.redis.io/keys/deb`.
- **KDE image build fails instead of shipping without its desktop.** When the first package
  install failed (an apt outage, say), `kde--setup.sh` fell back to `kde-plasma-desktop` without
  the X11 session packages, and the image built "successfully" with no `startplasma-x11`. The
  fallback now keeps `plasma-session-x11`/`kwin-x11`, and the build stops if `startplasma-x11` is
  missing.
- **Catalog version pins for 0.86.0.** Defaults, fallbacks and `suggests` move to the current
  releases; each new default was checked to download for amd64 and arm64.
  - **Major and default shifts:** **Node.js 26 LTS** is the `nodejs` default (was 24; also
    `firebase`'s Node, and `mermaid`'s Node when none is installed); **Ruby 4.0** (was 3.4);
    **Erlang/OTP 29** (was 28; `erlang` now accepts 29); **mermaid-cli 12** (12.2.0, was 11.17.1);
    **freelens 2** (2.1.0, was 1.10.3); **floci 1.x** (fallback 1.1.2, was 0.4.0); **appwrite-cli
    29** (fallback 29.0.0, was 28.14.0); **ttt 2.0** (fallback 2.0.0, was 1.8.0); **roc 0.1.0**
    (was `alpha4-rolling`).
  - **Minor and patch:** go 1.27.5, python 3.14.11, julia 1.13.5, swift 6.4.4, scala 3.10.1,
    kotlin 2.5.0, clojure 1.12.8.1686, ocaml 5.5.2, kafka 4.4.0, gradle 9.9.4, n8n 2.49.9,
    appwrite-server 1.9.11, hoppscotch 2026.11.1, cloudbeaver 26.3.0, postgrest 16.8, orca
    1.4.312, lazygit 0.68.0, cloudflared 2026.12.1, thinkrail 0.5.0, goose-lang 2026.6, buf
    1.76.0, heidisql 12.23, dblab 0.55.3, zed 1.33.0, sccache 0.21.0, superfile 1.6.1, croft
    0.2.258, glow 3.1.0, fresh 0.5.11, differ 1.9.0, elan 4.5.0, jdtls 1.64.0, kitty 0.51.1, caddy
    (`tls`) 2.11.9. The base image's glow, superfile and differ move with them.
  - **New `suggests` only:** harlequin 2.18.0, flutter 3.50.3, gh 2.108.0, rust 1.100.1, cuda
    13-5, lean 4.37.0, dbeaver 26.3.0.

- **EnvFolio 2.5.0 is the default** (the `envfolio` template and the base image), up from 2.4.0.
  A hardening release: `folio exec --detach` claims its `--pid-file` at once; `--log` and
  `--pid-file` refuse symlinks and files owned by someone else; `--from` refuses an export file
  that is not yours or that others can write; `exec` and `shell` turn off core dumps. No new
  dependencies and no changed commands.

- **The README shows the latest release, not the version in development.** Its
  `**Current Version:**` line (and `CODINGBOOTH.md`'s, which was stuck at `v0.50.0--rc1`) now reads
  the last stable release, e.g. `v0.85.0`, while `version.txt` carries `0.86.0--rc1`.
  `build/set-version.sh` writes the docs only for a stable version, the pre-commit hook accepts an
  `--rc` `version.txt` with an older release in the README, worktree sessions stamp `version.txt`
  alone, and `build/strip-session-stamp.sh` restores the README line from where the branch forked.

- **`install go` compiles again after a prebuilt Go tool.** Since 0.83.0, a prebuilt Go tool
  (gopls, dlv, hey, …) left `~/go` owned by root, so the next `install go` of a package with no
  prebuilt stopped the image build with `mkdir /home/coder/go/pkg: permission denied`. A Go
  booth that installs gopls and then, say, `golangci-lint/cmd/golangci-lint` (the v1 path) hit
  it. `go--install.sh` and the `go-nb-kernel` setup now create `~/go` itself as the booth user.

## 0.85.0

- **EnvFolio 2.4.0 is the default** (the `envfolio` template and the base image), up from
  2.2.0. 2.3.0 brought `@{=…}` in vars files (one variable for each item under a folder);
  2.4.0 brings `folio exec --restart`, `--restart-on-failure`, `--every <interval>`,
  `--cron <expression>` and `--detach --log <file>`: the passphrase is asked once and Folio keeps
  the values in its memory, never the passphrase, to run the command again unattended.

## 0.84.0

- **Wrapper `1.0.0` — the wrapper has its own version line.** The Homebrew formula `codingbooth`
  installs only the wrapper and is now versioned by it, not by the CodingBooth release, so the
  wrapper jumps from `0.17.0` to `1.0.0` to sit above every number the formula carried before
  (up to `0.83.0`). Nothing else changed in it. From here, `VERSION` in `booth` is bumped whenever
  the wrapper file changes.
- **The catalog images install everything from their own apt snapshot.** Two gaps let setups
  install from Ubuntu's live archive on the day an image was built. The variant Dockerfiles declared
  `ARG APT_SNAPSHOT` after most of their setups (desktop-xfce 19 of them, desktop-kde and
  desktop-lxqt 16, notebook and codeserver none at all). And many setups (xfce, kde, lxqt, firefox,
  google-chrome, vscode, …) call `apt-get` themselves, which never reads `APT_SNAPSHOT`. The image
  then held packages newer than the snapshot it is labelled with, and a booth on it that installs a
  `-dev` package with a pinned `APT_SNAPSHOT` could not resolve it: on 0.83.0's desktop-xfce,
  `libxi-dev` needed `libxi6 2:1.8.2-2` and the image had `2:1.8.2-2ubuntu0.26.04.1`. Now each image
  build declares the ARG first and runs `image-apt-snapshot--setup.sh pin` before its setups, which
  sets `APT::Snapshot` in apt's config so every `apt-get` is pinned, and `unpin` as its last step,
  so a booth built from the image is not frozen to a snapshot it never asked for. `build/docker-build.sh`
  refuses a Dockerfile that breaks either rule. A booth on a 0.83.0 (or older) image that hits this
  can pin `APT_SNAPSHOT` to a time after that image was built.

## 0.83.0

- **The release job's upload survives GitHub's secondary rate limit.** It uploaded all ~120 files
  to each release at once, tripped the limit (0.82.0, and both attempts of 0.83.0), and left the
  run failed and the site undeployed. `build/release-publish.sh` now uploads one file at a time,
  retries a failed upload with a growing wait (from a minute, up to 10), skips a file the release
  already has with the same sha256 so a re-run finishes only what is missing, and names every
  file it could not upload.

- **A setup's "latest" no longer fails when api.github.com rate-limits.** 57 setups asked the
  GitHub API for their newest release unauthenticated, 60 requests an hour per IP; on a shared CI
  runner a dozen came back empty and failed the first 0.83.0 release run. They now ask through
  `cb-github-api.sh`, which sends `GH_TOKEN`/`GITHUB_TOKEN` when set and, when the API fails, reads
  the tag from github.com's `releases/latest` redirect (or the `releases.atom` feed for a release
  list) instead. See `docs/BOOTH_SETUP.md`.

- **`envfolio+host-agent` warns when the host's gpg-agent is older than 2.5.** The booth's gpg is
  2.5, and through a 2.4 agent (Ubuntu 24.04, Debian) it cannot decrypt with a key the host has
  unlocked: gpg says "Wrong secret key used". The start now reads the host agent's version and,
  below 2.5, says so and what to do: upgrade GnuPG on the host, or drop `+host-agent`.

- **Go, Rust and Haskell booths no longer compile the catalog's tools, and PECL extensions come
  from apt.**
  `install go`, `install cargo` and `install cabal` compiled every package in every image build,
  including the ones the catalog itself installs: gopls and dlv in every Go booth, the protobuf
  plugins, golangci-lint, ripgrep/fd/bat, and hlint. `go--install.sh`, `cargo--install.sh` and
  `cabal--install.sh` now take these from
  [CodingBoothPrebuilt](https://github.com/NawaMan/CodingBoothPrebuilt) (sha256-checked, x86_64
  and arm64). They resolve the version the package manager would have picked (`@latest` through
  the Go module proxy, crates.io's newest stable, Hackage's preferred one, or the version you
  pinned) and put the binary where it would have gone (`~/go/bin`, `~/.cargo/bin`,
  `/usr/local/bin`). Anything else, or a version with no asset yet, still compiles as before.
  cargo uses the prebuilt only with no flags or `--locked` alone; cabal only with no flags.
  `install pecl <ext>` now installs `php<ver>-<ext>` from apt when Ubuntu or ppa:ondrej/php
  packages it (redis, xdebug, imagick, ...), built for exactly that PHP. A pinned `redis-6.0.2`, or an
  extension apt does not have, still goes through pecl.

- **`go+linter` installs golangci-lint 2.x.**
  It installed `github.com/golangci/golangci-lint/cmd/golangci-lint@latest`, which is 1.64.8, the
  last 1.x release. That version cannot load packages built by current Go ("export data version 5
  is greater than maximum supported version 2"), so it failed on every module. The extension now
  installs the `/v2` module. golangci-lint 2.x reads a `version: "2"` config; run
  `golangci-lint migrate` on an existing 1.x `.golangci.yml`.

- **The R notebook kernel no longer compiles, and R sees apt-installed packages.**
  `r+kernel` ran `install.packages('IRkernel')`, and CRAN serves Linux packages as source, so every
  image compiled pbdZMQ, uuid, digest, base64enc and jsonlite. It now installs `r-cran-irkernel`
  from [r2u](https://eddelbuettel.github.io/r2u/), which publishes CRAN as apt packages built
  against CRAN's current R (4.6) for amd64 and arm64. The source is pinned above Ubuntu's archive,
  and its signing key is checked by fingerprint. Ubuntu's own `r-cran-*` packages are built
  against Ubuntu's R 4.5 and do not load in R 4.6. A Ubuntu release r2u does not cover falls
  back to the CRAN source build. Separately, `r` set `R_LIBS_SITE` to its shared library only,
  which hid `/usr/lib/R/site-library`, where every `r-cran-*` apt package installs. That folder
  now comes after the shared one.

- **`lean-blueprint` no longer installs a compiler.**
  pygraphviz 2.0 ships wheels for x86_64 and arm64 Linux, so nothing is built and
  `build-essential` / `libgraphviz-dev` are gone. pygraphviz is installed from a wheel only, so a
  Python older than 3.10 (which it has no wheel for) fails the setup instead of quietly compiling.

- **`wails` and `go+kernel` no longer compile their Go tools in every image build.**
  Both used to `go install` a CLI each time an image was built: `wails3` for `wails`, and goimports
  (which GoNB runs on every cell) for `go+kernel`. Both now come prebuilt and sha256-checked from
  [CodingBoothPrebuilt](https://github.com/NawaMan/CodingBoothPrebuilt) on x86_64 and arm64, and
  fall back to `go install` for a version that has no asset yet. For `wails`, `latest` is now
  resolved through the Go module proxy before installing, so it finds the asset; if the proxy can't
  be reached, it installs 3.1.0. goimports is **pinned** to `golang.org/x/tools` v0.53.0 instead of
  `@latest`, so every booth gets the same build. It still lands in the booth user's `~/go/bin`.

- **An explicit `--name` equal to the project name no longer auto-suffixes.**
  The default name falls back to `<project>-<port>` when it is taken, and an explicit `--name` was
  meant to error instead. But the check compared the name to the project name rather than asking
  whether one was given, so `--name myproj` run from `./myproj` was quietly renamed to
  `myproj-<port>`. Anything that then addressed the booth by the name it asked for — a script's
  `docker stop myproj` — missed it and left it running. Now a name from `--name`, `CB_NAME` or
  `config.toml` errors on collision whatever its value; only an unset name auto-suffixes.

- **Security guide: what a normal booth still exposes.**
  [BOOTH_SECURITY.md](BOOTH_SECURITY.md) now covers three risks it did not before, each checked on a
  real host:
  - the read-write code folder, including files that run on the host later and root-owned setuid
    files left by `sudo`;
  - what a booth reaches on the network, compared across Docker, rootless Podman, Kata and
    Kata + `--egress`. Any booth can open another booth's Console UI, which has no password by
    default;
  - root in the booth being root to the host's kernel.

  It also has a table for choosing an isolation level, and corrects the old claim that "no host
  sockets" are reachable: only services on `127.0.0.1` are out of reach.

- **Catalog versions refreshed for 0.83.0.** New defaults: Go 1.27.4, Julia 1.13.4, Swift 6.4.3,
  Gradle 9.9.2, Obsidian 1.15.1, Freeplane 1.13.5, PlantUML 1.2026.10, Hoppscotch 2026.10.1, n8n
  2.48.7, lean-lsp-mcp 0.33.0 and EnvFolio 2.2.0 — the base image runs `setup envfolio` at its
  default, so every booth now carries EnvFolio 2.2.0. Fallbacks and suggestions for `latest`
  defaults move to the current releases (Clojure, viewmd, dblab, lazygit, cloudflared, PostgREST,
  appwrite-cli, Orca, Zed, sql-studio, Goose, Wails `v3.1.0`, ThinkRail, Croft, Fresh, gh, Flutter,
  Lean). Node.js 26 is an LTS now and is offered beside the default 24.
- **`setup freeplane` downloads again.** GitHub serves the release's `.deb` as
  `freeplane_<version>.upstream-1_all.deb`; the setup asked for the `~upstream` spelling, which is
  a 404 for every version.

- **New example: git-example.** A booth that commits as you and pushes to GitHub with no key or
  token copied into the project or the image: `git-credential` brings the host's `~/.gitconfig`,
  and `gh+token` passes the host's GitHub token to the GitHub CLI, which git uses as its
  credential helper. Generated with `--select gh+token/git-credential`.
- **claude-example and claude-token-example: `just ask --quiet "…"` prints only the answer.** The
  booth runs with `--quiet`, so nothing but Claude's reply reaches the terminal or a pipe. The
  READMEs also show a one-off prompt without `just`, and how to pass `CLAUDE_CODE_OAUTH_TOKEN`
  directly or through EnvFolio.
- **server-example-2 takes the next free port again.** 0.82.0 shipped it with a fixed
  `port = "10000"`, so a second copy stopped on the port-in-use check, which is the one thing the
  example is there to show. It is `port = "NEXT:10000"` again.
- **The host-reach warning ends with an empty line when the booth starts without asking.** What
  the start prints next (a template's own warning, the command's output) no longer runs on from
  the warning block.
- **`booth dashboard`: new booths show up together at the bottom.** A booth whose code is a folder
  inside a checkout (a test's or an example's) was put in that repository's group, among its own
  rows; it is now a row of its own, like a booth in no repository. And a place in the saved order
  is kept only while its row exists: a booth or repository that was deleted and comes back is added
  at the bottom again, so the booths of the next test run show up together, where
  `shift+↑`/`shift+↓` selects them all. See
  [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).
- **`booth dashboard`: `d` reads a project's README.** On a booth or a worktree row, `d` (docs)
  shows the README in that folder in a pager and comes back on `q`: Markdown rendered by `glow -p`
  when glow is installed on the host, otherwise as it is in `less`. A folder with no README says
  so. See [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).
- **`booth dashboard`: a compact command hint, and `?` for every key.** The two hint lines at the
  bottom had grown past any terminal's width and were cut (`q quit` was never shown). They now name
  only the keys used most, each line at most 80 characters (more keys on a wider terminal, up to
  100), and end in `? help · q quit`. `?` shows
  every key, grouped, in place of the table; `?` or `esc` goes back. See
  [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).
- **`booth dashboard`: a separator can name the rows below it.** `enter` on a separator line asks
  for a name, and the line shows it (`── Work ─────`): a heading for the rows down to the next
  separator. An empty name makes it a plain line again. A table with at least one separator now
  also has a top line, always the first row, so the rows above the first separator can be named the
  same way; it is not moved or deleted, and goes with the last separator. Names are kept in
  `order.json` with the separators, and are shared by dashboards open at the same time. See
  [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).
- **`booth dashboard`: `shift+↑`/`shift+↓` select several adjacent rows.** `h`, `s`, `x`, `r`,
  `delete` and `ctrl+↑`/`ctrl+↓` then act on all of them: hide them, start them one after another, stop or
  restart them after one question, delete them after one question, or move them together. A row a
  key does not apply to is left out and named. A multiple delete never discards work: a worktree
  with uncommitted files or unmerged commits is left out, to be deleted on its own, and an
  interactive booth is left out of a multiple start. `esc` or a plain `↑`/`↓` ends the selection.
- **`booth dashboard`: the delete key deletes, not `d`.** Deleting a booth, forgetting a gone one,
  deleting a worktree or a separator is now on `delete` (and `backspace`, the key marked delete on a
  Mac laptop). `d` does nothing.
- **`gnupg+seed-host`: the host's whole keyring, as a copy the booth cannot write back.**
  `gnupg+store-host` mounts the host's `~/.gnupg` read-write, so code in the booth can change the
  host's keyring and its gpg configuration; mounting it read-only is not an alternative, because
  gpg cannot start its agent on a read-only home and nothing that needs a private key works.
  `gnupg+seed-host` mounts the host's gpg home (`GNUPG_SEED_HOME`, default `~/.gnupg`) read-only
  beside the booth's, and the booth copies the keyring out of it at start — public keys, private
  key files (still protected by their passphrase) and the trust in each — while it has none. From
  then on the keyring is the booth's own. Alone, the copy is made in every new container; with
  `+store-cache`, once. The host's `gpg.conf` and `gpg-agent.conf` are not copied. Every private
  key of the host is still readable in the booth, and each start says so. It refuses `gnupg+keys`
  and both store-hosts. Needs a rebuilt base image.

- **`--quiet` hides the "Not mounting what config.toml does not declare" notice.** A Cache or
  Shared leftover of a deselected template is named at every start until it is pruned; that is
  information, not a warning, and it now stays out of a `--quiet` run. The leftovers are still not
  mounted. Warnings are unchanged: the security warning and the live-host-store warnings always
  print.

- **`gnupg+store-host`: the host's gpg keyring in the booth, live, without EnvFolio.** Until now
  the only way to mount the host's `~/.gnupg` was `envfolio+store-host`, which needs a host
  EnvFolio store beside it. `gnupg+store-host` mounts the gpg home alone (`GNUPG_HOST_HOME`,
  default `~/.gnupg`), read-write: the booth has every key the host has, with the host's trust in
  each, and a key added or removed in the booth is added or removed on the host. It gets the same
  `/run/user/<uid>` tmpfs for the booth's gpg-agent sockets and the same warning on every start,
  refuses `gnupg+keys` and `envfolio+seed` (each would write a key into the host's gpg home) and
  `envfolio+store-host` (the same folder), and stops the start when the host folder is missing.
  `envfolio+host-agent` now accepts either of the two.

- **A key brought from the host can encrypt, not only decrypt and sign.** `gnupg+keys` and
  `envfolio+seed` copy a key's files into the booth but not the host's trust database, so the key
  was "unknown" there, and gpg refuses to encrypt to an untrusted key unless it can ask:
  `gpg --batch -e` to your own key failed with "Unusable public key", and so did `pass insert`
  and adding a secret with `folio` in a seeded booth. The keys whose private key files came are now
  marked as your own (ultimate trust) at start, as a key made in the booth is. Only those: the rest
  of the public keyring `gnupg+keys` brings still has no trust in the booth, so encrypting to
  someone else's key there needs `--trust-model always` — which the description of `tools/gnupg`
  now says, where it used to promise it outright. A key that already has an owner trust (in a
  cached keyring) keeps it. Images built earlier keep the old behaviour until they are rebuilt.

- **`gnupg+store-cache`, `gnupg+seed`, `gnupg+store-share`: a gpg keyring without EnvFolio.**
  Until now only `envfolio+store-cache` kept `~/.gnupg` across containers. `tools/gnupg` now has
  the three itself, beside `+keys` (which copies from the host). `+store-cache` keeps the booth's
  keyring in `.booth/cache/`, on this machine. `+seed` starts that cached keyring from a gpg home
  committed at `.booth/cache-seed/home/coder/.gnupg/`, copied only while the booth has no keyring
  yet. `+store-share` keeps the keyring itself in `.booth/shared/`, committed and live. `+seed` and
  `+store-share` put private key files in git: they are for keys made for the project, not
  personal ones. `+store-share` cannot be combined with the other two (the same folder as Cache
  and Shared).

- **`envfolio+host-agent`: unlock once on the host, not in every booth.** With
  `envfolio+store-host`, each booth started its own gpg-agent, so the store key's passphrase was
  asked inside the booth on every run and the cache went with the container. Selected together
  with `+store-host`, the new extension has the booth's gpg use the host's gpg-agent: booth asks
  the host's `gpgconf` for the agent socket (starting the agent if needed) and mounts it where
  the booth's gpg looks for its own. The booth cannot ask for a passphrase — its shells have
  `GPG_TTY=/dev/null`, since the terminal name gpg would pass belongs to another terminal on the
  host — so unlock on the host first (any gpg command that uses the key); an uncached key fails
  in the booth rather than prompting. While a key is unlocked on the host, anything in the booth
  can decrypt and sign with it, and each start says so. Linux hosts only: on macOS and Windows
  the extension does nothing and the booth asks as before. Refused without `+store-host` and
  with `--booth-isolation kata`. Needs a base image built from this version.
- **`--dryrun` with `envfolio+host-agent` shows the run that would happen.** On macOS and Windows
  it printed the agent socket mount and `GPG_TTY=/dev/null`, which the real run never adds there;
  it now says the socket cannot be shared, as the real run does. On Linux, with the host's agent
  not running yet, it dropped the socket mount the real run makes after starting the agent.
- **`envfolio+store-host` writes commit on a Mac.** Docker Desktop (and other VM-backed engines)
  present the mounted store's root folder as owned by root, so git in the booth refused it as
  "dubious ownership": `folio text insert` and the like wrote the item but failed its commit and
  exited non-zero. The booth now marks the mounted store as a git `safe.directory`, as it already
  does for the code folder.
- **`booth --record` snapshots can be read on the host.** The snapshot repository recorded the
  booth's code path (`/home/coder/...`) as its `core.worktree`, and recent git (2.56) refuses a
  repository whose worktree does not exist, so `git --git-dir=.booth/.tmp/record/snapshots.git log`
  failed outside the booth. That setting is no longer kept; an existing repository loses it on the
  next recorded start.
- **The GitHub star marker honours `XDG_CONFIG_HOME` on macOS too.** It was always
  `~/Library/Application Support/codingbooth/github-star` there; now `$XDG_CONFIG_HOME` is used
  on every OS when it is set.
- **gpg decrypts with an imported secret key again.** GnuPG 2.5.24 as released cannot decrypt
  with a secret key that was imported without a passphrase
  ([T8469](https://dev.gnupg.org/T8469)), which is every EnvFolio `.folio` export's key. The
  base image's gpg now carries the two upstream fixes, the same ones Homebrew's `2.5.24_1`
  applies, in the prebuilt asset and in the source build. The setup checks it after
  installing: a prebuilt asset from before the fix is set aside and the release is built from
  source instead. Images built earlier keep the unpatched gpg until they are rebuilt.
- **A pinned GNU Make or Bash 5.x no longer compiles while the image builds.** `make:4.3`, `make:4.4.1`,
  `bash:5.2.37` and `bash:5.3` now come prebuilt (sha256-checked) from
  [CodingBoothPrebuilt](https://github.com/NawaMan/CodingBoothPrebuilt), built there with the
  same configure line the setups use, so the image gets the release in seconds and no
  `build-essential`. A version, Ubuntu or CPU it has no asset for is built from source as
  before; a checksum mismatch stops the setup. `MAKE_VERSION=apt` (the default) and Bash 3.2
  (from Bash32Ubuntu) are unchanged.
- **`booth dashboard`: `ctrl+↑`/`ctrl+↓` reorder the booths that share a checkout.** With two or
  more booths on the same folder (a repository's main checkout, or one linked worktree), the keys
  moved the whole group whichever of them was selected, so their own order could not be changed.
  They now swap the selected booth with the one above or below it on that checkout; the first one
  going up, or the last going down, still moves the group (or the worktree within its repository).
  The order is kept in the same `order.json`, and is shared by dashboards open at the same time.
- **The examples moved from `examples/workspaces/` to `examples/booths/`.** Only the folder in
  the repository changed: the example names, the release zips and `booth example` are the same.
  A link or a script that points at `examples/workspaces/<name>` needs the new path, and
  `EXAMPLES_WORKSPACES_DIR` (read by `examples/ensure-config.sh` and
  `examples/sync-apt-snapshot.sh`) is now `EXAMPLES_BOOTHS_DIR`. Older entries below keep the
  path they were written with.
- **Excalidraw (and apps like it) work in the Console UI web pane and in Web Preview.** Opening
  `http://booth:20400/` in a pane, or in the code-server / notebook Web Preview, showed "I'm not
  a pretzel!": a `booth:` address is served from the same origin as the page framing it, and
  Excalidraw refuses to render when it sees that origin as its referrer. Both now open a booth
  page with no referrer, and their Reload opens the address again rather than reloading it,
  since a true reload brought the message back. The Console UI also refuses service-worker
  scripts: a proxied app's worker would install on the console's origin and answer later visits
  itself (Excalidraw's showed the console inside the pane), so apps in a pane run without
  offline support. A browser that picked up such a worker before this change keeps it until it
  is removed once by hand (DevTools → Application → Service Workers → Unregister).
- **Session recording: `booth --record`.** A booth started with `--record` (or `record = true`,
  `CB_RECORD=true`) keeps what is done in it, on the host in `.booth/.tmp/record/`: an activity
  log (every command typed in bash or zsh with its exit status and duration, ports that start
  and stop listening and the process behind them, `booth--expose` tunnels, and the lifecycle
  events), a git repository of file snapshots taken every 30 seconds, and an asciicast
  recording of every Console UI pane. `booth logs activity` reads the log, with `-f` to follow
  it. Every shell in a recorded booth says so. It shows how someone worked, for an interview
  or a class; it is not tamper-proof, since the person in the booth has sudo. New
  **[booth record](BOOTH_RECORD.md)** has what is kept, how to read it, and the decisions
  behind it.
- **The template catalog is inside the binary.** `booth config` and `booth template` no longer
  download `templates.zip` for the binary's own version, so they work offline and on a first
  run. Another version (`--version`, or the one a booth was generated with) still comes from the
  cache or the GitHub release, and `--templates-path` / `CB_TEMPLATES_PATH` still win.
  `build/cli-build.sh` packs the catalog and checks that the built binary can list templates
  with no network.
- **Temporary share: give a booth server a public URL with one command.** New `cloudflared`
  (Cloudflare Tunnel) and `ngrok` templates, each with an auto-selected `share` extension that
  adds `cloudflared-share <port>` / `ngrok-share <port>`. The command opens a tunnel to a server
  in the booth and prints only the public https URL, which works until Ctrl+C. No host port, no
  firewall change. Cloudflare quick tunnels need no account. ngrok uses `NGROK_AUTHTOKEN`, which
  the ngrok template passes from the host. Both commands refuse the booth's own port (10000, its
  terminal / IDE) unless given `--ok-booth`. Select them with `--select cloudflared`,
  `--select ngrok` or both. `examples/workspaces/share-example` is a small Notes Board app, with a
  Node API on :3001 and a front end on :8080 that proxies `/api`. `just dev` starts both, and
  `just share-web` / `just share-api` put each one on a Cloudflare URL. Its test fetches both
  public URLs back over the internet.

- **`booth--expose list` no longer shows every port as DOWN on the base image.** It found
  listening ports with `ss`, which the base image does not have (no iproute2), so every published
  port, the front door included, read DOWN. Without `ss` it now reads `/proc/net/tcp`. The SERVER
  column then stays `-`.

- **A one-time ask for a GitHub star.** After about five minutes in a booth's web UI (codeserver,
  notebook or a desktop — not the Console UI or a command), a toast offers a link to star
  CodingBooth on GitHub. Clicking it ends the ask in every booth on the host; **Later** puts it
  off for two weeks. `CB_STAR_PROMPT=off` turns it off. See
  [GitHub Star Prompt](BOOTH_UI_OVERLAY.md#github-star-prompt).

- **`booth config repair` makes hand-edited booth files generated again, when the edits read
  back.** The CLI form of the TUI's "edited outside booth config" OK: it re-stamps
  `.booth/.generated` when the files already match, or rewrites only `Boothfile` / `config.toml`
  with the edits recorded in the header — never re-copying setups, startups or seeds. It never
  forces: edits it cannot read back, or comments a rewrite would drop, are refused with the
  reasons and nothing is written. `--dryrun` shows what it would do. `booth config validate`
  is the check-only form: exit 0 when `.booth/` is what booth config writes, 1 when not, saying
  whether `repair` would fix it. `repair --into <name>` moves lines no flag writes (an added
  `install`, `run`, `setup` + `arg`, or a run-args entry like `--gpus all`) into a project template
  `.booth/templates/<name>.toml` and selects it — proven to read back line for line first. See
  [Repairing without reconfiguring](BOOTH_CONFIG.md#repairing-without-reconfiguring).

- **`booth config print` lists what a booth is configured with.** It prints the summary a save
  ends with — each template with its params, its extensions under it — and writes nothing.
  Reconfigure flags apply, so `booth config print --add-select go+linter` previews a change. That
  summary now lists params in the template's order (it was random), shows extension params, and
  names any tool the selection removes from the image. See
  [Printing what a booth is configured with](BOOTH_CONFIG.md#printing-what-a-booth-is-configured-with).

- **Moving the apt snapshot no longer regenerates the whole `.booth/`.** `booth config --no-tui
  --apt-snapshot <id|today|none>` with no other change rewrites only the Boothfile's
  `env APT_SNAPSHOT=` line, needs no `--overwrite`, and leaves `config.toml`, startups, setups and
  seeds untouched — hand edits included. A generated Boothfile stays generated (`.booth/.generated`
  is updated); a hand-written one gets the line changed and stays hand-written. Any other flag
  alongside makes it a full reconfigure, as before. `booth config --help` also no longer claims
  `--no-tui` requires `--select`: without one it reuses the booth's recorded selection. See
  [REPRODUCIBILITY.md](REPRODUCIBILITY.md#apt--pin-the-snapshot-not-the-package).

- **go-example is now a small Go project; the old one is go-full-example.** The new go-example is
  a plain base booth (Go, gopls, delve) with `go4096`, a terminal sliding-tile puzzle using only
  the standard library, with unit tests and a `--demo` mode. The batteries-included example
  (xfce desktop, Python, Jupyter with GoNB, code-server, shared module caches, cross-compiling
  treemoji) moved, unchanged, to `examples/workspaces/go-full-example`.

- **`just` recipes run in place on a machine `booth prepare` set up.** With `CB_TARGET` gha or host
  (which `booth prepare` writes to `/etc/profile.d` and, on a runner, to `GITHUB_ENV`),
  `{{run-in-booth}}` runs the line as is, instead of handing it to `./booth exec --run` (which
  would start a Docker booth on the runner) or refusing it as another project's booth. The
  `booth just-init` starter and every example's Justfile carry the new branch. An existing
  Justfile keeps its old line; add the branch by hand (see
  [Run recipes from the host](USER_GUIDE.md#run-recipes-from-the-host)).

- **`--add-select` and `--remove-select` address nodes by path.** A selection is a tree of templates
  and their extensions, and `--remove-select` now names one node: `go`, `go+linter`, `go~lsp` or
  `~glow`. **Breaking:** a bare extension name (`--remove-select linter`) is refused, since the same
  name sits under many templates and the old lookup took the first one it found; the error lists
  the paths to use. Adds and removes apply in the order given, so the later write to a node wins.
  Adding through a path changes only its last node (`--add-select go+lsp` leaves `go`'s version
  alone), and an empty param list resets a node to its defaults (`--add-select go:`), past a pin
  the Boothfile still holds. See [Selection paths](BOOTH_CONFIG.md#selection-paths).

- **A recipe is expanded when it is used.** The header of a booth configured with `--select @web`
  now records the templates the recipe selected, not `@web`, so the booth does not depend on the
  recipe file, and a later edit to the recipe reaches it only when the recipe is used again
  (`--add-select @web`). `--remove-select @web` is refused. **Fixed:** `--select @web --select glow`
  was recorded as `--select @web/glow`, which read back as a recipe named `web/glow`, so every later
  `booth config` of that booth failed with "recipe not found"; such a header is now read as the
  recipe plus `glow`.

- **AWS credentials from environment variables: the `aws-cli+env` extension and `aws-env-example`.**
  The extension passes `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_SESSION_TOKEN`,
  `AWS_REGION` and `AWS_DEFAULT_REGION` from the host into the booth, by name only, so a variable
  the host has not set is left out and no value is written to a project file. This is the setup a CI
  runner usually has. It combines with the file-based `aws-cli+credential` (still auto-selected);
  select `aws-cli+env~credential` for environment variables only. The new
  `examples/workspaces/aws-env-example` does that, and its test checks inside the booth that the
  keys and region come from `env` and that an STS call succeeds. The keys can come from an EnvFolio
  store for one command: `folio exec -s aws -- booth -- aws s3 ls`. The new walkthrough [AWS in a
  Booth](demos/aws/README.md) compares the three routes: files, environment, EnvFolio. An example
  can now list the host environment variables it needs in `.cb-tests/requires-env.txt` (`A|B` for
  either); `run-example-tests.sh` reports it `SKIPPED` on a host without them, instead of failing
  it.

- **`booth config` shows what the variant image already has, and can take it out.** In the TUI and in
  `booth config --web`, the checkbox of a template whose tool ships with the image of the Config
  tab's Variant (default base) reads `[=]`. On every variant that covers glow, ttt, lazygit,
  superfile, differ, just, envfolio, gnupg and mc. The desktop variants add Firefox, Chrome, Python
  and their desktop. Space moves a removable one `[=]` → `[ ]` → `[x]`: kept, removed, or pinned to
  the template's own release. Removed is saved as a new top-level `~name` item (`--select
  go/~glow`), and the Boothfile then ends with the template's remove step. glow, ttt (which also
  sets `$EDITOR` to nano), lazygit, superfile, differ and just can be removed, and on the desktops
  firefox and google-chrome. Templates declare this with the new `in-variants` and `remove` keys,
  and a unit test checks `in-variants` against the variant Dockerfiles. See
  [Removing a tool the image ships](BOOTH_CONFIG.md#removing-a-tool-the-image-ships).

- **`booth exec` runs GUI apps on a Wayland desktop booth too.** On `desktop-wayland`, `exec` waits
  for the compositor and gives the command the session's `XDG_RUNTIME_DIR`, `WAYLAND_DISPLAY` and
  Xwayland's `DISPLAY` — none of them can be set in the image, since the compositor (labwc or sway)
  is chosen at start and the uid is the host's. Native Wayland apps and X apps both open on the
  desktop; a `-e` of your own for any of these wins. `booth--desktop-ready` takes the desktop kind
  (`x11` or `wayland`) and prints that env. See
  [booth connect → GUI apps on a desktop booth](BOOTH_CONNECT.md#gui-apps-on-a-desktop-booth).

- **`booth exec` runs GUI apps on a desktop booth.** The X11 desktop variants (`desktop-xfce`,
  `desktop-lxqt`, `desktop-kde`) set `DISPLAY=:1` in the image environment, so a command from
  `booth exec` finds the desktop, and `exec` waits for the booth's X server before running it: a
  booth just brought up by `--run` no longer needs a wait loop in the recipe. On a desktop that is
  already up the wait is a single check; one that does not come up within 90 seconds fails the
  `exec` without running the command. The images carry a new label, `com.codingbooth.desktop`,
  and base has a new helper, `booth--desktop-ready`. (`desktop-wayland`: see the entry above.) See
  [booth connect → GUI apps on a desktop booth](BOOTH_CONNECT.md#gui-apps-on-a-desktop-booth).

- **`booth dashboard` marks an express booth.** Its NAME ends in `(express)` (`(here, express)` on the
  repository the dashboard runs in), and the `i` pane has a `Booth dir` row: the `.booth` the booth
  reads — its folder's, or the express booth's own. See [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).

- **`booth dashboard`: `ctrl+↑`/`ctrl+↓` reorder the rows, with separator lines, and the order is kept.** The groups (a
  repository with its worktrees, or a booth in no repository) start sorted by name, ignoring case;
  `ctrl+↑`/`ctrl+↓` moves the selected group up or down, or, on a linked worktree, that worktree within
  its repository. The order is kept in `~/.cache/codingbooth/dashboard/order.json`, and a repository,
  booth or worktree seen for the first time goes to the bottom. The repository the dashboard runs in
  is no longer always first; the cursor starts on it instead. `-` adds a separator line below the
  selected group; it is kept in the same order, `ctrl+↑`/`ctrl+↓` moves it and `d` deletes it. Two
  dashboards open at once share the order: one's moves and separators show in the other at its next
  refresh, and neither undoes the other's. See
  [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).

- **`--booth-isolation kata` (experimental): the booth itself can run in its own Kata VM.** One flag
  (`--booth-isolation`, bare means `kata`), `CB_BOOTH_ISOLATION=kata`, or `booth-isolation = "kata"` in
  `.booth/config.toml` starts the booth with Kata's runtime: same image, same `coder` uid, the code
  folder mounted read-write, the same front door, but a way out of the container lands in a VM with its
  own kernel instead of on your machine. The VM defaults to 4 GB and 2 CPUs; `--vm-memory` /
  `--vm-cpus` size it. With `--dind` the sidecar goes into Kata too, so no consent is asked. booth
  gives the VM your machine's real resolvers (Docker's embedded DNS does not answer inside it).
  With `--egress` the booth stands alone on an internal network behind the egress gateway, so
  nothing leaves it except through the proxy. `--privileged`, `--gpus`, `--device /dev/kvm` (Kata's
  guest kernel has no KVM), `--network`/`--pid`/`--ipc=host`, host-socket mounts (such as
  `host-audio`'s) and `--egress` with `--dind` are refused with it. Where Kata cannot run (Windows, Docker Desktop,
  Podman, no KVM or Kata), the booth runs as an ordinary container behind a large banner; on engine
  apple, where every booth is already its own VM, a one-line note says there is nothing more to do.
  95 of the 99 examples pass with `CB_BOOTH_ISOLATION=kata`; the other four are refused up front,
  with the reason: two `host-audio` (sockets) and two Android (`/dev/kvm`). See [Security → Put the booth in a VM](BOOTH_SECURITY.md#booth-isolation).

- **`booth shell --run` creates a terminal (base) booth; `--variant` picks another.** A booth
  `shell --run` has to create used to take the project's own variant, so a desktop project built and
  started a desktop just to open a shell. It is now `--variant base`; `shell --run --variant <v>`
  creates another (`terminal` also means base). A stopped or running booth is used as it is, and
  `exec --run` still creates the project's own variant. See
  [booth connect → --run](BOOTH_CONNECT.md#run-the-booth-if-it-is-not-running).

- **`booth --worktree` keeps the worktree it creates; `--worktree-remove` removes it.** A worktree
  `booth --worktree <name>` created used to be removed again when the booth exited, unless
  `--worktree-keep` was given. It now stays, with its branch, and booth prints how to resume or
  remove it. `--worktree-remove` asks for the old clean-up, with the same rules: only a worktree
  this run created, only when nothing would be lost. **Breaking:** `--worktree-keep` (and its
  0.81.0 name `--keep-worktree`) is gone, and booth refuses it with a note to drop it. `--daemon`
  and `--keep-alive` no longer need it; they refuse `--worktree-remove` on a new worktree instead.
  A script that relied on the removal adds `--worktree-remove`. See
  [Booth on a Git Worktree](BOOTH_WORKTREE.md).

- **`booth dashboard`: a live table of every booth, with actions.** `booth list` that refreshes itself
  and that you can act on: pick a row, then `enter` opens a shell (exiting it comes back to the
  table; on a booth that is not running, or a worktree with none, it asks, then brings one up for
  the shell with `booth shell --run` and takes it down again afterwards), `i` shows its details below the table (uptime, CPU and memory, viewers, idle shutdown,
  ports, unanswered messages, last log lines), `c` shows in its place the select DSL the row's `.booth` was generated from (or that `booth config` did not write it), `o` opens its page in the browser, `p` picks one of its exposed ports to open, `m` sends its
  user a message (a toast, a banner, or a question whose answer comes back to the table), `s`
  starts, `x` stops, `r` restarts and `d` deletes. Stop, restart and delete ask first, since the
  table holds other sessions' booths too. Booths are grouped by git repository, each worktree
  listed even without a booth: `s` starts one there, `d` deletes the worktree (one with
  uncommitted files or unmerged commits only after a warning that names them, then with `--force`),
  `n` creates a new worktree with its booth, `l` shows a booth's whole log and follows it (in
  `less +F` when installed), `t` opens a host shell in the folder, a VERSION column shows the version that built each
  booth, in the warning colour when it is older than its project now uses or its image was
  rebuilt since, a GIT column shows each worktree's changed files, commits ahead/behind main
  (the main checkout: its upstream) and whether its branch has been merged, and `e` / `K`
  open it in your editor or GitKraken. A booth the dashboard has seen stays listed (STATUS `-`,
  as for a worktree with no booth) once its container is removed, while its folder and `.booth` are still there: `enter` brings up a
  booth there for a shell, `d` forgets it. Groups have no heading line: a repository's main checkout leads
  its group (its NAME in the group colour), its linked worktrees are indented under it, and a booth
  in no repository leads a group of its own; a repository with only its main checkout is one row.
  `h` hides a booth or a worktree from the table, and it stays hidden across runs; `H` shows the
  hidden rows instead, where `h` brings one back. See [booth lifecycle → dashboard](BOOTH_LIFECYCLE.md#dashboard).
- **`booth worktree remove` names the files in the way.** Refusing a worktree with uncommitted or
  untracked work said only how many files; it now names the first three (`… and 2 more`), and
  `booth dashboard` shows that reason on its status line instead of just the advice to commit.
- **Listing booths takes one engine call, not one per booth.** `booth list` and every command that
  finds a booth by name inspected each booth separately; they now inspect all of them at once, and
  fall back to one at a time only when a booth disappears mid-listing.

- **`booth build` works in a folder whose name has capitals.** With no `--name`, build used the
  folder name as the image's repository name, and Docker refused it before building anything
  ("repository name must be lowercase"). The default name is now lowercased, and characters Docker
  does not allow become `-`: `NPQAA238` builds `npqaa238:<hash>`. A `--name` you pass is used as
  typed.

- **git's pointer files for a worktree booth live in the workspace's `.booth/`.** A booth on a
  repository with worktrees generates small read-only files that point git at paths inside the
  booth. They were kept in `~/.cache/codingbooth/git-pointers/`, one folder per workspace, and never
  removed. A workspace with a `.booth/` now keeps them in `.booth/.tmp/git-pointers/` (kept when
  `.booth/.tmp/` is emptied, read-only in the booth), so they go when the folder does. One without
  a `.booth/` still uses the cache, and a cache folder is now removed once its workspace folder is
  gone. Cache folders written by older versions are only cleaned up after a booth starts on their
  folder again; with no booth running, `~/.cache/codingbooth/git-pointers/` is safe to delete.

## 0.82.0

- **`setup bash` survives a GitHub outage.** Bash 3.2.48–3.2.57 come prebuilt from a GitHub
  release, and a 504 that outlasted curl's retries failed the image build. The download now retries
  for about half a minute, and when it still cannot get the file it builds the release from a GNU
  mirror instead (under a minute). A prebuilt whose sha256 does not match still stops the build.

- **A `booth --worktree` right after the last worktree went no longer fails to start on macOS.**
  Git deletes `.git/worktrees/` with its last worktree, and Docker Desktop cannot mount under a
  folder recreated within about a minute, which a booth on a worktree does for git's pointer files.
  booth now leaves a `.codingbooth-keep` file in `.git/worktrees/` when it creates or removes a
  worktree, so the folder stays. `git worktree prune` drops it, and the next worktree booth makes
  puts it back.

- **`envfolio+store-host` dry runs show the mounts.** On a host without `~/.folio` or `~/.gnupg`,
  `--dryrun` printed the run with both mounts skipped, a run that never happens: the real one
  refuses. It now prints both mounts, as the real run makes them.

- **`fortran-code-extension` installs fortls through `apt--install.sh`.** It used to call
  `apt-get` directly, so fortls came from the live archive even in a booth pinned to an
  `APT_SNAPSHOT`, and a snapshot outage failed the build at once. It now follows the snapshot pin
  and the apt retry window like every other apt install.

- **EnvFolio 2.0.0.** The base image and `tools/envfolio` install EnvFolio 2.0.0 (was 1.1.0).
  `FOLIO_FILE_DIR` names a `.folio` export instead of its path (`folio exec --from app2-prod`);
  `folio show` and `folio ls` read an export with `--from`; `-q`/`--quiet` (or `FOLIO_QUIET=1`)
  leaves out the notes; `-` and `.` in an entry's name turn into `_` (`gh/api-key` is
  `GH_API_KEY`); and an export's own key can have a passphrase, and be post-quantum
  (`--key-type pqc`). Breaking: `folio export -o` takes a path ending in `.folio` or a name in
  `FOLIO_FILE_DIR` (`-o <folder>` is gone), and a folder holding both `api-key` and `api_key` is
  refused as a clash. `+seed` works as before: it reads `folio exec --names`, which is unchanged.

- **`profiles-example`: booth profiles, shown and tested.** `examples/workspaces/profiles-example`
  has a `default` and a `prod` profile over one base `config.toml`. `just none`, `just prod`,
  `just both` and `just reversed` print what each selection brings, and its test checks that
  `default` applies only when nothing is selected, and how a scalar, a list and an env file combine
  when both profiles are.

- **A shorter welcome message.** It no longer lists `viewmd`, `glow` or `folio` (all still in every
  booth), and the `editor` / `explorer` lines no longer name the tool behind them.

- **`--push` is now `--worktree-push`, and `--keep-worktree` is now `--worktree-keep`.** Every
  `booth --worktree` option now starts with `--worktree`, and the branch push no longer shares its
  name with `booth build --push <registry>`, which pushes an image. The 0.81.0 names still work,
  with a warning naming the new one, and are no longer offered by tab completion.

- **glow in every booth: Markdown in the terminal.** The base image now ships
  [glow](https://github.com/charmbracelet/glow) 3.0.0 (`glow README.md`, `glow -p` to page, plain
  `glow` to browse a folder's `.md` files), with its man page and bash/zsh/fish completions. It is
  the terminal counterpart of `viewmd`. The `glow` template picks another release.

- **`envfolio+store-host`: the host's EnvFolio store and gpg keyring, live in the booth.** It
  mounts the host's store (`~/.folio`) and gpg home (`~/.gnupg`) read-write — the parameters
  `FOLIO_HOST_STORE` / `FOLIO_HOST_GNUPG` name others — so the booth uses the same store and keys
  as the host, and what it adds or removes changes the host's store. Full trust: every private key
  in the keyring is in the booth, and each start says so. The booth's gpg-agent keeps its sockets in
  a `/run/user/<uid>` tmpfs, not in the shared gpg home (on macOS the host agent's socket lives
  there). The booth does not start when a host folder is missing (`folio init` on the host first),
  or with `+store-cache`, `+seed` or `gnupg+keys`, which would each bring a second store or key.
  The four EnvFolio modes are now: alone (in the container), `+store-cache`, `+seed`, `+store-host`.

- **`gnupg+keys`: bring chosen GPG keys from the host.** `gnupg+keys:"me@example.com"` (key ids,
  fingerprints or emails) copies those keys' private key files, still encrypted with their
  passphrase, and the host's public keyring into the booth's `~/.gnupg` at each start — to decrypt,
  sign, or encrypt to the people the host knows. Only the named keys' private parts come, never the
  rest of the keyring's, its trust database or its settings; each start says which. The booth's
  gpg-agent asks for a passphrase in the booth. A key gpg does not know, or one on a smartcard,
  stops the start with gpg's message. `tools/gnupg` itself adds nothing: GnuPG is in every booth.

- **Breaking: only declared Cache and Shared paths are mounted.** A folder or file in
  `.booth/cache/` or `.booth/shared/` now mounts only when `config.toml` declares it
  (`cache-files` / `cache-dirs` / `shared-files` / `shared-dirs`, from a template or `--set`), or
  it is inside a declared folder. Deselecting a template used to leave its cached folders mounted
  without the rest of it — `envfolio+store-cache` kept `~/.gnupg` while `FOLIO_STORE_DIR` was
  gone, so a store made then was lost with the container. Those leftovers are now skipped, and
  each start names them. A folder you made in `.booth/cache/` yourself needs declaring:
  `booth config --set cache-dirs=<path>`.

- **`booth prune cache|shared`: delete a project's leftovers.** It lists what `.booth/cache/`
  (or `.booth/shared/`) holds that `config.toml` does not declare, with sizes, asks (`--yes`
  skips), and deletes it with the folders that leaves empty. Declared paths are never touched,
  and it refuses while a booth runs on the project. `--code <path>` names another project;
  `share` is accepted for `shared`. `booth prune` with no argument still removes stopped booth
  containers.

- **`envfolio+store-cache` now keeps the store under `~/.local/share/folio/`** (was
  `~/.local/share/envfolio/`), named after the `folio` command; the store is `store/` inside it, as
  before, and `FOLIO_STORE_DIR` follows. A store cached at the old path is not found any more: move
  it before the next start, from the project folder:
  `mv .booth/cache/home/coder/.local/share/envfolio .booth/cache/home/coder/.local/share/folio`.

- **gh is now always git's credential helper for github.com,** not only when a token is set at
  start, so a token set later (`folio exec -s gh -- git push`) is used too. With no token gh answers
  nothing and git asks as before. The SSH-to-HTTPS rewrite for a booth without `ssh` follows the
  same rule.

- **`envfolio+seed`: bring chosen EnvFolio items into a booth, still encrypted.** Give it the
  arguments you would give `folio exec` — `envfolio+seed:"gh @app1 --secrets"`, or
  `envfolio+seed:"--use @app2/@prod --vars deploy.vars --secrets"` with a vars file in the project.
  At each start booth asks the host's `folio exec --names` which items those take (nothing is read
  or decrypted, the key is not unlocked) and copies just those files, with the store's key id and
  public key, into `.booth/.tmp/folio-seed/`; the booth's store is made from it. Items keep their
  paths and namespaces, so the same `folio exec` command gives the same result in the booth and on
  the host — seed with the arguments you will run. Texts read with the public key alone. The store
  key comes too: its private key files as gpg keeps them — still encrypted with the key's
  passphrase, nothing unlocked on the host — so the booth's own gpg-agent asks for the passphrase in
  the booth (the Console UI too) and needs no host: `booth --select 'envfolio+seed:"--secrets gh"'
  -- folio exec -s gh -- git push` works in a remote or cloud booth as well. The key comes along on
  purpose, protected only by its passphrase; passing a value in from the host
  (`folio exec -s gh -- booth --select gh+token …`) is the way to keep it out. A key on a smartcard
  cannot be copied: the items still come, with a warning. `seed` (default) makes the store only when the
  booth has none, so a store kept by `+store-cache` is used as it is; `envfolio+seed:"…",fill` adds
  what it lacks when it has the same key. folio must be on the host; when `--names` fails, the
  booth does not start and shows folio's message. The value can come from someone else's project
  config, so only entries, `VAR=<name>`, `--secrets`, `--all`, `--use <@namespace>` and
  `--vars <file>` inside the project are accepted, and each start lists the items it copied.

- **The `ssh` template is folded into `openssh+credential`.** `ssh` mounted the host `~/.ssh` but
  installed no ssh client, so git over SSH still failed (`cannot run ssh`). `openssh+credential`
  mounts the same folder and its `openssh` parent installs the client; `openssh` is now listed by
  default in its place. A selection that names `ssh` now errors as an unknown template: use
  `openssh+credential`.

- **SSH in a booth without handing it all of `~/.ssh`.** `openssh+credential` copies every key in
  `~/.ssh` into the booth, where any code there can read them; it stays, described now as the
  you-are-on-your-own mode. Two new extensions are for general use. `openssh+agent` mounts the
  host ssh-agent socket, so git over SSH signs with your agent's keys and no key file enters the
  booth (a native engine on Linux; with no agent the mount is skipped with a notice).
  `openssh+keys` brings in only one folder you choose — default `~/.ssh/booth`, another with
  `--select 'openssh+keys:"~/keys/booth"'` (a value with `/` is quoted) — copied in with ssh's
  modes and never over a file already there. The `openssh` setup also pins GitHub's host keys, so
  git over SSH to github.com asks no yes/no question in either mode.

- **`gh+token` also sets up git, and passes GitHub Enterprise tokens.** With only `GH_TOKEN` in
  the booth, `gh` was logged in but `git push` over HTTPS still prompted for a username, or failed
  on a helper copied in by `git-credential` that names the host's `gh` path. The `gh` setup now runs
  `gh auth setup-git` at start when `GH_TOKEN` or `GITHUB_TOKEN` is set, so git's credential helper
  is the booth's `gh`. `gh+token` also passes `GH_ENTERPRISE_TOKEN` and `GH_HOST`, each only when
  set, and with both the enterprise host's helper is set up the same way. A clone made over SSH
  (`git@github.com:owner/repo`) works too: the booth has no `ssh` client, so the setup tells git
  (in the booth's `~/.gitconfig`, not the repo) to reach that host over HTTPS, where the token
  applies. A booth with `ssh` installed (the `openssh` template) keeps SSH.

- **A booth on a git worktree no longer shows your host's folders.** To make git work, booth
  mounted the main clone's `.git` at its host path, so the booth held `/home/<you>/dev/…/.git` and
  the empty folders above it. Those looked like your home directory and, made by the engine, were
  writable with `sudo`. The `.git` is now mounted at `/opt/codingbooth/git/<repo>/.git` (a read-only
  tmpfs, so not even root can write the folders there), and the pointers git reads (the worktree's
  `.git` file and each record's `gitdir`) are covered in the container by generated read-only files.
  The host's own files do not change. This applies to booths on the main clone of a repository with
  worktrees too, and a worktree nested inside the main clone now has a working git in that booth.
  An in-booth `git worktree repair` can no longer rewrite a record. A `git worktree add` in a booth
  still writes the booth's paths, but the next booth on the same folder writes the host's back, so
  the new worktree also works on the host. Apple container and Windows hosts keep the old layout. See
  [Git inside the booth](BOOTH_WORKTREE.md#git-inside-the-booth).

- **`php+composer-install` builds on its own.** It ran `composer install` at build time, but
  Composer comes from the separate `php+composer` extension, so selecting `composer-install` alone
  failed the image build with `composer: command not found`. It now installs Composer itself,
  unless `+composer` already has.

- **`nodejs+pnpm-install` no longer fails the start on a checkout without `node_modules`.** pnpm
  writes `node_modules/.pnpm-workspace-state-v1.json` as `0600`, and the image cache is built as
  root, so the start-up restore (run as `coder`) could not copy that file and the booth exited 1 —
  on a fresh clone or a new `booth --worktree`, never on a checkout that already had
  `node_modules`. The build step now makes `/opt/pnpm-cache` readable. Re-run `booth config` to
  pick up the new Boothfile line.

- **`gh` no longer mounts the host `~/.config/gh`; `gh+token` passes `GH_TOKEN` instead.** The
  auto-selected `gh+credential` copied the host's gh config into the booth, but gh keeps its token
  in the system keyring by default, so the booth got the account name and no token. `gh auth
  status` then reported an invalid login (and exited 1), and the copied `git_protocol: ssh` sent
  `gh repo clone` over SSH. `gh+credential` is removed — a selection that names it (including
  `gh~credential`) now errors as an unknown extension; drop it. The new opt-in `gh+token` passes
  `GH_TOKEN` and `GITHUB_TOKEN` from the host when they are set:
  `GH_TOKEN=$(gh auth token) booth --select gh+token`. `.booth/.env` works too, with or without it.

- **Every booth starts TTT on the zenith theme with rounded borders.** TTT is the base image's
  default editor, but the zenith/rounded defaults came only with `ttt+theme`, so a plain booth — one
  that selects no `ttt` template — opened on TTT's own look. The base image now seeds `theme` and
  `editor.borderStyle` in `~/.config/ttt/settings.json` at each new container, only where the file
  has none, so a theme picked inside TTT stays. `ttt+theme:dracula,double` still picks others; it now
  hands them to that start-up as `TTT_THEME` / `TTT_BORDER_STYLE` instead of writing a start-up of
  its own. To keep TTT's own defaults, set them empty:
  `booth config --env TTT_THEME= --env TTT_BORDER_STYLE=`. Needs a rebuilt base image.

- **A Cache or Shared folder mount above a protected path refuses to start.**
  `.booth/cache/opt/.mount-this` (or the same under `.booth/shared/`) mounted all of `/opt`, hiding
  `/opt/codingbooth`, and the booth started broken with no error. A mount on `/`, `/opt`, `/home` or
  `/home/coder` now stops the start like one on `/opt/codingbooth` itself. See
  [Protected Paths](BOOTH_LOCALCACHE.md#protected-paths).

- **A run-args `--mount` takes a Cache or Shared path over too.** A run-args mount of the same path
  makes the Cache or Shared entry step aside, so Docker does not get two mounts on one path. Only
  `-v` / `--volume` with an exactly matching target counted: `--mount type=bind,…,dst=…`, the `-v=…`
  form, or a target with a trailing `/` left both in place, and the booth refused to start. They
  all count now. The `-v=…` / `--volume=…` forms also get the same missing-host-folder and `:create`
  handling as `-v …` now. See [Live Links](IN-OUT.md#2-start-time--live-links).

- **`booth config` keeps a Cache or Shared path you added, even if some template declares it.**
  On every reconfigure, a `cache-*` / `shared-*` path in `config.toml` was dropped when *any*
  template in the catalog declared it, selected or not — so a hand-added
  `cache-files = ["home/coder/.zsh_history"]` vanished unless `shell-history` was selected. Only
  paths of the templates in the recorded or the new selection are dropped now (they come back from
  the selection, or leave with a deselected template). When the recorded selection came from stdin
  (`--select -`) or a recipe (`@name`), it cannot be rebuilt as it was, so every template's paths
  are dropped, as before.
  See [booth config](BOOTH_CONFIG.md).

- **A folder seed added later reaches its Cache or Shared folder.** A declared folder with no seed
  is created holding only its `.mount-this` marker, and a seed added afterwards — by a template
  upgrade, or by hand — never filled it, since a folder seed was copied only when the folder was
  missing. A folder holding nothing but the marker now counts as empty, the way an empty file
  already did. See [Initial Content](BOOTH_LOCALCACHE.md#initial-content).

- **A seed no longer mounts a path that nothing declares.** Every file in `.booth/cache-seed/` and
  `.booth/shared-seed/` was copied in and then mounted, declared or not, and seeds outlive their
  template. After deselecting `google-chrome+bookmarks-seed` and deleting the shared files, the next
  start put the bookmarks back into the committed Shared tree. Only a path that `config.toml`
  declares (or one inside a declared folder) is seeded now; a start names any seed it leaves alone.
  See [Initial Content](BOOTH_LOCALCACHE.md#initial-content).

- **A seeded Cache or Shared folder keeps its `:0700` mode.** A `cache-dirs` / `shared-dirs` entry
  such as `home/coder/.gnupg:0700` got its mode only when booth created the folder empty; when a
  seed created it (a marked folder seed, or a file seed such as `.gnupg/gpg.conf`), it got `0755`,
  which gpg and ssh refuse. A declared folder the seed step creates now gets its declared mode, at
  start and in `booth config`; a folder that already existed keeps its own.

- **A `--booth-dir` cache is checked for being gitignored too.** The check that refuses to start
  while `.booth/cache/` could be committed was skipped for any `--booth-dir`, even one inside a git
  repo. It now runs against the repo the cache folder is in, whichever that is; a booth dir in no
  repo (`booth express`'s spec) still has nothing to check. A host without `git` now gets a warning
  instead of a silent skip. See [Gitignore Requirement](BOOTH_LOCALCACHE.md#gitignore-requirement).

- **Shared mounts any path, like Cache.** `.booth/shared/` mounted only paths under `home`, `opt`,
  `etc`, `usr`, `var`, `tmp` and `root`; anything else (`srv/…`, `data/…`) was created and then
  silently not mounted. Both now follow one rule: any path mounts except a file directly in the
  tree's top folder, which would land at `/` — a `README.md` there is skipped with a notice, in
  Cache too, where it used to mount as `/README.md`. `/proc`, `/sys` and `/dev` join the
  protected paths that refuse to start. See [Mount Rules](BOOTH_SHARED.md#mount-rules).

- **`rust+cargo-cache` starts on a host without `~/.cargo/registry`.** With it and the
  auto-selected `rust+registry-cache`, the first start failed with Docker's "Duplicate mount point":
  the cache entry steps aside for a run-args mount of the same path, but a mount whose host folder
  was still missing did not count, although its `:create` option makes that folder a moment later.
  A `:create` mount now always counts. See [Live Links](IN-OUT.md#2-start-time--live-links).

- **The Console UI's shortcut hint says `Ctrl+Alt` again, except on a Mac.** The toolbar's
  Keyboard Shortcut Hint had written its modifiers as `^⎇` / `^⎇⇧` on Linux and Windows — symbols
  few people read as Ctrl+Alt. They are the words `Ctrl+Alt` / `Ctrl+Alt+Shift` there once more;
  a Mac keeps Apple's own `⌃⌥` / `⌃⌥⇧`, the way its keyboard prints them.
  See [Keyboard Shortcuts (Tiling)](BOOTH_CONSOLE.md#keyboard-shortcuts-tiling).

- **A recipe run from the wrong booth says so.** In a booth started on a parent folder (say
  `examples/workspaces`), `cd music-example && just drums` ran `chuck` right there, in a booth
  without ChucK: `{{run-in-booth}}` only asked whether it was in *a* booth. It now also asks
  whether the Justfile's folder is that booth's project: one with its own `.booth/` that is not the
  booth's `/home/coder/code` stops with "music-example has its own booth, and this is the
  workspaces booth - exit it and run the recipe on the host". Subfolders without a `.booth/` run in
  place as before. The starter Justfile (`booth just-init`) and every example's Justfile have it;
  an existing project's Justfile changes only if you copy the two lines over from
  `docs/just/Justfile`.

- **Sound from a booth on any host: the `browser-audio` template.** Select it
  (`--select 'python/browser-audio'`), click **Turn sound on** in the Booth panel, and sound made in the
  booth plays in that browser tab — on macOS, Windows, a remote Docker host, or for anyone viewing
  the booth. The booth runs its own PulseAudio server with one silent output; the Booth panel's
  new Sound button plays a recording of it, streamed uncompressed (about 1.5 Mbit/s while on) from
  the new `/booth-messages/api/audio/stream`, behind the booth's login. `paplay`, ALSA programs,
  FluidSynth, Csound and ChucK work as with `host-audio`; JACK (SuperCollider live) does not yet.
  When the booth plays and the tab is not listening, the button pulses with a hint.
  No host mount, so no consent prompt and no microphone access. Pick it or `host-audio`, not
  both. See `docs/BOOTH_AUDIO.md`.

- **Legacy languages: Fortran, COBOL, ALGOL 68, Prolog and Smalltalk.** Three new extensions of
  the `gcc` template add GCC's own front ends at the selected `GCC_VERSION`: `gcc+fortran`
  (gfortran, plus the Modern Fortran VS Code extension and fortls on IDE variants), `gcc+cobol`
  (gcobol, plus the COBOL VS Code extension) and `gcc+algol68` (ga68). gcobol and ga68 exist from
  GCC 15 onward, but GCC 15's ga68 cannot yet compile `whole`, so pick `gcc:16` for ALGOL 68; the
  gcc template now suggests 16. A new `prolog` template installs SWI-Prolog, or GNU Prolog with
  `PROLOG_IMPL=gnu` (`both` for both). A new `smalltalk` template installs Pharo (`PHARO_VERSION`,
  default 14): `pharo` runs headless, `pharo-ui` opens the IDE on a desktop variant, and every
  user works in a private copy of the image. Pharo is amd64 only, because files.pharo.org has no
  Linux arm64 VM that runs Pharo 12 or later. The `fpc` (Pascal) template gains a `legacy` tag,
  and so do the new templates. `examples/workspaces/legacy-languages-example` prints the primes up
  to 30 in all six languages (`just run`).

- **Code::Blocks IDE: the `codeblocks` template.** Installs Code::Blocks 25.03 with its contrib
  plugins, gdb and xterm on a desktop variant, and selects `gcc` with it; add `gcc+fortran` and it
  builds Fortran projects too. Code::Blocks only looks for GCC at `/usr/bin/gcc`, so the setup
  points that at the booth's chosen GCC when nothing else is there. Its wxSmith GUI-designer
  plugins are parked in `/usr/lib/codeblocks/plugins-disabled`: with Ubuntu 26.04's gdk-pixbuf
  they hang Code::Blocks on its splash screen.

- **Booths can play sound through your speakers: the `host-audio` template.** Select it
  (`--select 'python/host-audio'`) and code in the booth plays on the host's speakers — `paplay`,
  any PulseAudio client, and ALSA-only programs, since ALSA's default device is routed through
  PulseAudio. The template mounts the host's PulseAudio socket (PipeWire serves one too) read-only,
  so it starts without a consent prompt, and points `PULSE_SERVER` at it. Linux hosts with local
  Docker only: on macOS and Windows the mount is skipped and the booth starts with no sound. The
  socket also lets the booth record from the microphone. The new `drum-beat-example` synthesizes a
  drum beat in plain Python and plays it with `just beat`. See `docs/BOOTH_AUDIO.md`.

- **Music as code: LilyPond, Csound, ChucK and SuperCollider templates.** `lilypond` engraves `.ly`
  text into a PDF score and MIDI, and `lilypond+play` adds FluidSynth with a General MIDI SoundFont
  to hear it; `csound` is the instrument-and-score synthesis language; `chuck` is the strongly-timed
  language for drum patterns; `supercollider` is sclang + scsynth with sc3-plugins, and runs headless
  when there is no display. With `host-audio` they play on your speakers, and all of them render to
  WAV with no audio device. scsynth needs JACK, so the new `host-audio+jack` extension mounts the
  host's PipeWire socket read-only and makes PipeWire's libjack the system one — no jackd in the
  booth; it needs a PipeWire host. The new `music-example` plays one progression across all four —
  melody, drums, bass and pad — with `just jam`.

## 0.81.0

- **A `wails+android` booth builds again.** The extension put `--platform` in both `run-args` and
  `build-args`, and the CLI also copies a `run-args` `--platform` into the build. With the flag
  twice, buildx saw a multi-platform build, and Docker's default driver refused it ("Multi-platform
  build is not supported for the docker driver"). The extension no longer writes `build-args`, and
  the CLI adds no `--platform` to the build when `build-args` already has one, so a config
  generated before this fix also builds.

- **A Flutter project's second booth no longer fails to build.** `~/.pub-cache` died with each
  booth, while the project's `.dart_tool/` lives in the mounted folder and kept pointing into it.
  Flutter only re-resolves when `pubspec.lock` is newer, so in every booth after the first,
  `flutter build` and `flutter test` failed reading packages that were gone, until someone ran
  `flutter pub get`. The new `flutter+pub-cache` extension, auto-selected with `flutter`, keeps
  `~/.pub-cache` in `.booth/cache/` (gitignored, this machine only), so packages also are not
  downloaded again. Existing booths pick it up on the next `booth config`; `flutter~pub-cache`
  drops it.

- **The worktree root stays after the last worktree goes.** When `booth --worktree` (or `booth
  worktree remove`) removed the last worktree, it also deleted `../<project>.worktrees/`. On macOS,
  Docker Desktop then refused to mount the next worktree created under it within about a minute
  (`error while creating mount source path … no such file or directory`). The empty root now stays;
  folders a nested branch made (`feature/`) are still removed. git also deletes `.git/worktrees/`
  with the last worktree, which gave the next one `fatal: not a git repository` in the booth; the
  booth now refreshes the path to the worktree's git folder as it starts.

- **GnuPG 2.5 no longer compiles in every base image build.** The base image's GnuPG 2.5.24 now
  comes from CodingBoothPrebuilt as an installed `/usr/local` tree, built there from the release
  tarball after the same check against the GnuPG release keys (recorded in
  `/usr/local/share/doc/gnupg/BUILD-INFO.txt`), and sha256-checked on download. That takes seconds
  instead of about three minutes. A version not prebuilt yet is still built from source as before.

- **`protobuf+rust` installs its plugins prebuilt, at pinned versions.** `protoc-gen-prost` and
  `protoc-gen-tonic` were `cargo install`ed at whatever crates.io had that day, compiled in every
  image. They now have their own setups and come from CodingBoothPrebuilt on x86_64 and arm64,
  pinned by `PROTOC_GEN_PROST_VERSION` / `PROTOC_GEN_TONIC_VERSION` (default 0.5.0); a version
  not prebuilt yet is built with `cargo install --locked`.

- **`go+kernel` installs GoNB prebuilt, at a pinned version.** The GoNB kernel was `go install`ed
  at `@latest`. It now comes from CodingBoothPrebuilt on both CPUs, pinned by `GONB_VERSION`
  (default 0.11.5) or `go-nb-kernel--setup.sh --version`; a version not prebuilt yet is built with
  `go install` at that tag. The setup is now tested end to end: a cell runs through the kernel.

- **HLS works on arm64.** ghcup's HLS for aarch64 Linux is an unofficial build made against other
  builds of each GHC than the official ones, so it exited with "GHC ABIs don't match" and editors
  got no Haskell server. The `haskell` setup (which installs HLS by default) and `lsp+haskell` now
  install HLS from CodingBoothPrebuilt, built against the very GHC the booth gets, on x86_64 and
  arm64 alike, for ghcup's recommended and latest HLS on GHC 9.6 and later; other pairs still come
  from ghcup. `lsp+haskell` also type-checks a one-line file at build time and warns if the server
  still cannot load the GHC, instead of leaving the editor silent.

- **Nim installs on arm64.** nim-lang.org publishes Linux tarballs for x64 only (its arm64
  nightlies are branch snapshots, not releases), so `--select nim` on Apple Silicon or Ubuntu on
  ARM failed with a 404 and no image. Nim now comes as a sha256-checked build from
  CodingBoothPrebuilt on x86_64 and arm64 alike, laid out like upstream's x64 tarball; a version
  not prebuilt yet is built from nim-lang.org's source tarball (a few minutes).

- **Flutter installs on arm64.** Google's Linux SDK archive bundles an x64 Dart SDK, so
  `--select flutter` skipped Flutter on Apple Silicon and Ubuntu on ARM. Google does publish the
  linux-arm64 Dart SDK and engine artifacts, though, so on arm64 the setup now checks the release
  out from its git tag and the flutter tool fetches those. Web and Linux desktop builds work there;
  `flutter+android` still needs the Android SDK, which is x86_64 only.

- **sqls installs on arm64.** sqls publishes a linux amd64 build only, so `lsp+sql` skipped it on
  arm64. It now comes as a sha256-checked build from CodingBoothPrebuilt on x86_64 and arm64
  alike; a version not prebuilt yet is built from its release tag with a temporary Go toolchain.

- **HeidiSQL installs on arm64.** Upstream packages its Linux build as an amd64 `.deb` only, and
  that needs a `libqt6pas6` Ubuntu does not ship, so `heidisql` was skipped on arm64. It now comes
  from CodingBoothPrebuilt on both CPUs: upstream's Qt6 build, made with the same Lazarus release
  and patches, with its `libQt6Pas` inside, in `/opt/heidisql/heidisql-<version>`. A version not
  prebuilt yet uses upstream's `.deb` on amd64 and is skipped with a warning on arm64.

- **Elm 0.19.1 comes from CodingBoothPrebuilt on both CPUs.** Upstream's 0.19.1 binary is x64
  only, so arm64 used an unchecked community build that also needed Ubuntu 20.04's `libffi7`.
  0.19.1 is now built from its tag, sha256-checked, on x86_64 and arm64 alike; npm is the fallback
  on x86_64. 0.19.2 and later still use upstream's binaries.

- **Older DBeaver releases install on arm64.** Releases before 25.3.1 have no arm64 `.deb`, so a
  pinned one failed there. Those releases do ship an aarch64 tarball without a JRE; the setup now
  installs it where the `.deb` would, with OpenJDK 21 from apt.

- **TTT is the default editor; Fresh left the base image.** `$EDITOR` and `editor` are now TTT
  1.9.0, and a plain booth points it at whichever language servers it installs (what `ttt+lsp` did;
  delete an entry from `lsp.servers` in `~/.config/ttt/settings.json` to turn one off). Fresh is
  only installed by the `fresh` template now, which also takes over the booth-lsp plugin link and
  the config defaults (dark theme, upgrade checks and telemetry off) that the base used to write.
  **If you relied on `fresh` being there,** select `fresh`, and add `env EDITOR=fresh` to keep it as
  `$EDITOR`. `lsp-example` selects `fresh` so its install-from-the-LSP-popup demo still works.
  `setup ttt` now checks the download against the release's `checksums.txt`.

- **CUDA installs from NVIDIA's Ubuntu 26.04 repo.** `--select cuda` still read NVIDIA's
  `ubuntu2404` apt repo after the base image moved to Ubuntu 26.04, so the toolkit came from a repo
  built for another release. It now reads `ubuntu2604`, which carries CUDA 13.3 and later; the
  template suggests `13-4` and `13-3` instead of `12-6`, which that repo does not have.

- **`nvcc` is on `PATH` after `--select cuda`.** NVIDIA's packages install under `/usr/local/cuda`
  and add nothing to `PATH`, so `nvcc` was "command not found" in every CUDA booth. The setup now
  writes a profile script for terminals, and the template sets `PATH` on the image so
  `booth exec` and `booth -- <cmd>` find it too. The setup and template text also say what to do
  when the host driver is older than the toolkit: a plain `nvcc` build then fails at run time with
  "the provided PTX was compiled with an unsupported toolchain", and `nvcc -arch=native` fixes it.

- **Setups can run outside a booth (experiment, toward GitHub Actions and a plain Ubuntu machine).**
  The install scripts that ran as `coder` (brew, bun, cargo, conan, deno, deno-pkg, dotnet, gem,
  go, go-nb-kernel, homebrew, wails) take the user from `CB_USER_NAME` and its home from
  `CB_USER_HOME`, and the claude-code, mongodb and redis startup hooks use `$HOME`. Unset, every
  value is what it was, so a booth is unchanged. Every example now has in-booth tests
  (`.cb-tests/inBooth-*.sh`), and a hand-started workflow runs them on a GitHub-hosted runner:
  88 of 89 examples pass there. See `docs/REUSE_BOOTH.md`.

- **`booth prepare gha` / `booth prepare ubuntu` (experimental) run a project's booth code on the
  machine itself, without a container.** From the project folder, it replays the base image, the
  variant (`ubuntu --variant`, else `config.toml`'s; `gha` is always base), the Boothfile, and
  booth-entry's user steps, then lists every failing line and exits 1 if there was one. It checks
  the machine first (Ubuntu 26.04; a GitHub Actions runner for `gha`), runs as a user that can
  sudo (as root it asks for `--add-user <name>`), and asks before changing an Ubuntu machine unless
  `--yes`. On GHA, later steps get the environment through `GITHUB_ENV` / `GITHUB_PATH`. The
  scripts are embedded in the binary (about 2.4 MB); `--source <checkout>` uses a checkout instead.
  The Boothfile's `APT_SNAPSHOT` is not applied off-booth: apt uses the machine's live archive,
  which is already newer than the pin. Later shells (and later GHA steps) see `CB_TARGET=gha` or
  `host`, so a script can tell it is not in a booth. Off a booth, `setup dind` keeps a machine's
  own Docker instead of replacing it with Ubuntu's `docker.io` (which took a GitHub runner's
  daemon down); in a booth it installs as before.

- **Zed is selectable as an IDE.** `--select zed` (on a desktop variant) installs the Zed editor
  from its official GitHub release, puts a launcher at `/usr/local/bin/zed`, and adds Zed to the
  desktop and dock. Pin a release with `zed:1.25.3` (`ZED_VERSION`, default `latest`). A booth has
  no GPU, so Zed renders through Mesa's software Vulkan driver. That works, but expect it to be
  slower than on real hardware. Zed's self-updater is turned off in a fresh `~/.config/zed/settings.json`,
  because it cannot write the root-owned install. The project folder `/home/coder/code`, and
  everything under it, is always trusted, so Zed does not open it in Restricted Mode, including
  on its very first launch in a fresh booth. The launcher records that trust in Zed's own database
  before Zed starts, because Zed has no setting for one trusted folder. Seed your host settings by mounting
  `~/.config/zed` at `/etc/cb-home-seed/.config/zed`. On non-desktop variants the setup is
  skipped. `examples/workspaces/zed-example` opens a small project in it.

- **`booth --worktree <name>` runs a booth on a git worktree, creating it when needed, and cleans
  up after itself.** booth finds the worktree in `git worktree list` by branch, else by folder name,
  so any layout works. When there is none, it creates one on branch `<name>` (new, or an existing
  one), beside your other worktrees or in `../<project>.worktrees/`, and removes it when the booth
  exits: booth leaves the repository the way it found it. Removal never forces: uncommitted
  changes, a failed run, or `--keep-worktree` keep the worktree, and new commits keep the branch.
  A worktree that already existed is never removed. The booth is named after the branch
  (`feature/x` → `feature-x`). `--push` pushes the branch from the host when the run succeeds (to
  its upstream, else `origin`), so after a clean, pushed run only the remote branch remains. Also
  `--worktree-root` and `--worktree-from`. `booth worktree list` shows each worktree with the
  booths running on it, and `booth worktree remove <name>` ends one you dropped: its booths, the
  worktree and its branch, only what loses nothing unless `--force` (which asks first, and also
  removes the booths' per-booth volumes). Shell completion offers worktree and branch names.
  See `docs/BOOTH_WORKTREE.md`.

- **A fixed port that is already taken now stops the booth with a clear error.** Before, a fixed
  booth port (`--port 10000`, `port = "10000"`) or a fixed published port (`-p 4566:4566`) that
  another booth held reached `docker run`, which failed with "port is already allocated" and
  named neither the mapping nor a fix. Booth now checks those ports first, names each busy one,
  and suggests `--port NEXT` or a `+OFFSET` port. Ports picked by NEXT/RANDOM and `+OFFSET` ports
  are unchanged. `docs/AGENT_SETUP.md` gains a recipe for an agent running its own booth beside
  the user's, and `BOOTH_RUN.md` no longer says the default port steps by 1.

- **Every terminal editor now uses the booth's language servers without extra setup, and the `lsp`
  template adds Haskell and Zig.**
  - **TTT** used none of them before: it starts only the servers listed under `lsp.servers` in
    `~/.config/ttt/settings.json`, and a booth wrote none. The new `ttt+lsp`, selected with `ttt`,
    adds an entry at container start for each server on PATH, from `lsp+…` and from the language
    templates (gopls, rust-analyzer, HLS). An entry is added once, and one you edit or delete stays
    that way. Python gets `pylsp`, which is what the booth installs.
  - **TTT starts on the zenith theme with rounded borders.** The new `ttt+theme`, also selected with
    `ttt`, sets `theme` and `editor.borderStyle` only where `settings.json` has none, so a theme picked
    inside TTT stays. `ttt+theme:dracula,double` picks others; `ttt~theme` keeps TTT's own defaults.
  - **`neovim+lsp` is now selected with `neovim`.** It enables only servers that are on PATH, so a
    booth with none is unchanged. Deselect it with `neovim~lsp`.
  - **`lsp+markdown` (marksman) is now selected with `lsp`.** It has no runtime to pull in. `lsp+bash`
    stays opt-in, because bash-language-server needs Node.js.
  - **`lsp+haskell`** puts `haskell-language-server-wrapper` on PATH for non-login shells, which is
    the command Fresh, Helix, TTT and Neovim start. It reuses the HLS the `haskell` template already
    installs, and warns when HLS has no build for the booth's GHC. **`lsp+zig`** installs zls,
    choosing the newest release for the booth's `zig version`, because a zls release works with one
    Zig X.Y only. They pull in `haskell` and `zig`; `lsp:haskell,zig` and `lsp:hls@2.11.0` work too.
  - Fresh's **Install <server>** row and Neovim's `booth-lsp.lua` know both new servers. Fresh's
    half needs a rebuilt base image.

- **Console UI: move panes with the mouse, and name them.** Drag a pane by its header: dropped
  on the middle of another pane the two trade places, dropped near one of its edges it takes that
  side, with an outline showing where it will land and `Esc` to cancel. Terminals do not reload,
  as with the `Ctrl+Alt` keys. Double-click a pane's title, or press `Ctrl+Alt+n`, to give it a
  name in place of `Session N`; the browser remembers it. `.booth/console.json` takes a per-pane
  `"name"` as the starting label (`"3": { "name": "server" }` is still a terminal), and
  `console-spec` saves names back, terminal panes included. Older images ignore `"name"`.
  See [Moving and Naming Panes](BOOTH_CONSOLE.md#moving-and-naming-panes).

- **Console UI: force-reset a stuck pane.** A plain reset (⏻, `Ctrl+Alt+Shift+x`) ends the pane's
  tmux session with a hangup, which a program ignoring it survives. **Shift+click** the ⏻ to
  force it: after asking, everything started from the session — its process tree plus anything
  still carrying its `TMUX_PANE`, `setsid` and `nohup` escapees included — gets `SIGTERM`, then
  `SIGKILL`, before the fresh shell starts. Mouse-only on purpose. When the tab itself is frozen,
  the new `booth--console-reset <1-6> [--force]` does the same from another terminal, or from the
  host with `booth exec`. CodingBooth Help now lists rename (double-click), drag and force-reset.
  See [Layouts](BOOTH_CONSOLE.md#layouts).

- **tmux's status bar is a soft pastel purple** in place of its bright default green — the bar
  along the bottom of every Console UI pane. Set in `/etc/tmux.conf`, so a `~/.tmux.conf` still
  overrides it.

- **`--dind-isolation kata` (experimental): the Docker-in-Docker sidecar can run in its own Kata
  Containers VM.** A plain `--dind` sidecar is `--privileged` on your machine, so code in the booth
  can reach host root through it. With `--dind-isolation` (bare means `kata`, and it implies
  `--dind`), the sidecar runs in a Kata VM instead and a way out of its daemon lands in that VM. A
  nested `--privileged` container sees only the VM's devices, not the host's disks. The booth itself
  is unchanged. It needs Linux, Docker Engine, `/dev/kvm` and Kata (unpack the release and link one
  shim, with no Docker restart); booth checks all of these first. Because the VM has its own network,
  the booth joins the DinD network rather than sharing the sidecar's: `DOCKER_HOST` names the
  sidecar, and the new `booth--dind-forward` puts the sidecar's published ports back on the booth's
  `localhost`. Size the VM with `--dind-vm-memory` / `--dind-vm-cpus` (Kata's default is 2 GB and 1
  CPU). Every setting also has a `config.toml` key, an environment variable and a `booth config`
  field, and the `dind+kata` template extension selects it with a 4 GB, 2-CPU VM
  (`--select 'dind+kata:8g,4'` to size it). A Kata booth gets no consent prompt. The `--dind` warning on Docker Engine now points at
  this option. `dind-example` and `kind-example` work under it unchanged. Where Kata cannot run (macOS,
  Windows, Docker Desktop, no KVM or Kata), a booth that asks for it falls back to the plain privileged
  sidecar behind a large banner and the usual `--dind` consent: it asks on a terminal, refuses without
  one, and `--dind-allowed` goes on. Not yet supported: `--egress` together with it. See
  [Security → Contain it](BOOTH_SECURITY.md#dind-isolation).

- **ThinkRail and Orca join the AI Tools catalog: two agent workbenches that run each task in its
  own git worktree.**
  - **ThinkRail** (`thinkrail`) is JetBrains' open-source agentic IDE: the pi coding agent with an
    editor, terminals, and living specs. Its CLI serves the whole app as a web UI, so it runs on any
    variant. `start-thinkrail` binds it to `0.0.0.0` on `THINKRAIL_PORT` (default 24242) and opens
    the code folder as the project. Select `thinkrail+autostart+expose` to open it from the host
    browser. The binary is checked against the release's `SHA256SUMS`. The UI has no login of its
    own, so publish the port only on a trusted network.
  - **Orca** (`orca`) installs from its release `.deb` (sha256-checked) and works two ways. On a
    desktop variant the Orca app is on the desktop, running without Chromium's sandbox, which a
    container cannot provide. On any variant, `orca-serve` runs Orca's headless runtime, which
    serves a web client. `orca+serve+expose` starts it on boot and publishes `ORCA_PORT` (default
    6768). `orca-pairing` prints the pairing link to open in the host browser, or to add under
    *Remote Orca Servers* in the host's Orca. The link advertises the published host port, so
    `orca+serve+expose:26768` works as published. Treat the link like a password. Upstream marks
    `orca serve` as beta.

- **Lean 4 theorem prover, as an experimental `lean` language template.** `--select lean`
  installs elan, Lean's toolchain manager, into a writable `/opt/elan` with a default toolchain
  (`stable`, or a pin like `lean:4.35.0`), plus lake. Three extensions come with it.
  `lean+toolchain-file` is selected automatically: it bakes the toolchain named in the project's
  `lean-toolchain` file into the image, so the first `lake build` does not download it.
  `lean+vscode-ext` installs `leanprover.lean4` with its infoview. `lean+mathlib-cache` is
  opt-in: it mounts the host's `~/.cache/mathlib`, so Mathlib's prebuilt files (about 0.5 GB for each
  Mathlib version) are downloaded once and shared by all projects. Mathlib is never baked into the image. For Jupyter,
  `lean+interact` installs LeanInteract, which drives Lean from Python cells: check a theorem,
  read the goal at a `sorry`, step through a proof one tactic at a time, or search over candidate
  proofs. It builds the Lean REPL when the image is built, so the first cell starts in seconds.
  There is no Lean kernel (cells written in Lean), because the only one is unmaintained.
  `lean+blueprint` installs leanblueprint, which large formalization projects use to plan their
  work: the maths in LaTeX, each statement tagged with its Lean name, built to a PDF and to a
  web page with a dependency graph coloured by what is proved.
  `lean-mathlib-example` is a Mathlib project (infinitely many primes, √2 irrational, real
  inequalities) pinned to Mathlib v4.35.0, with tips for finding lemmas (`exact?`, F12). Its
  tests check that Mathlib comes from the cache, not a build. A default example run skips it,
  because it unpacks about 7 GB.
  For AI agents, `lean+mcp` installs lean-lsp-mcp, an MCP server that gives Claude Code the
  goal at any line and the errors in a file, so it proves step by step instead of guessing.
  For terminal users, `lean+nvim` installs lean.nvim (the Lean language server and an infoview
  in Neovim), set up system-wide with no plugin manager. Complex tests cover these four
  extensions on small real projects: a notebook run top to bottom, a blueprint built to PDF and
  web, the MCP server driven by a real MCP client, and lean.nvim attaching the language server in
  a headless Neovim. The new `lean-example` workspace
  proves a sum's closed form and that a fast Fibonacci equals the textbook one. Its tests also
  check that Lean rejects a false theorem. Marked `[experimental]`.

- **GnuPG 2.5 in every booth.** Ubuntu 26.04 ships GnuPG 2.4.8, and the 2.4 series has reached
  its upstream end of life; 2.5 is the stable line and adds post-quantum (Kyber / ML-KEM) keys
  (`gpg --quick-gen-key you@example.com pqc`). The base image now builds GnuPG 2.5.24 from the
  upstream release with the new `gnupg` setup, which checks the tarball's signature against the
  GnuPG release keys (fingerprints fixed in the script) and the default version's pinned SHA256.
  It installs into `/usr/local`, ahead of `/usr/bin` on PATH, and links against 26.04's own
  libgcrypt, libassuan, libksba and npth, so only GnuPG itself is built; the compiler and headers
  are removed again (+33 MB). Ubuntu's 2.4 packages stay installed, since apt and other packages
  depend on them, so `/usr/bin/gpg` is still 2.4. gpg-agent keeps using `/usr/bin/pinentry`,
  which the `pinentry` setup repoints at a desktop flavour. The setup fails if configure leaves
  out a component (dirmngr without GnuTLS, keyboxd without SQLite) rather than let it fall
  through to the 2.4 copy.

- **Catalog versions refreshed for 0.81.0.** New defaults: Python 3.14.10, Julia 1.13.3, Swift
  6.4.2, Elm 0.19.3 (now from the official GitHub binaries, like 0.19.2), Mojo 1.2.0, sccache
  0.19.0, Gradle 9.8.2, Kafka 4.3.2, lean-lsp-mcp 0.32.0, posting 2.11.1, BlueJ 6.0.1, PlantUML
  1.2026.9 (Jetty 11.0.26), protoc-gen-grpc-java 1.85.1, Appwrite server 1.9.10, CloudBeaver
  26.2.3, kitty 0.49.2 (GPG-verified checksums), Caddy 2.11.7 (`setup tls`), n8n 2.45.6, JJava
  1.0-a8, Mermaid 11.17.1 (the newest release both mermaid and mermaid-cli publish), Obsidian 1.14.5 and setuptools 84.2.1 in the notebook images. conda's
  Python default is now 3.14 in the setup too, matching its template. Wails v3 is stable, so its
  fallback is `v3.0.0`. Fallbacks and suggestions for `latest` defaults move to the current
  releases (Zed, HeidiSQL, Orca, Exercism, just, lazygit, lazysql, dblab, buf, floci, PostgREST,
  Croft, Fresh, Gleam, Kotlin, Elixir, xonsh, appwrite-cli, jdtls, terraform-ls, Rust, Flutter, gh,
  Playwright, harlequin, DBeaver, npm, Maven 4 rc).

- **`setup duckdb` installs DuckDB 2.x.** DuckDB 2.0.0 renamed its CLI download
  (`duckdb-cli-linux-<arch>.tar.gz`, was `duckdb_cli-linux-<arch>.zip`) and dropped the old name,
  so `latest` (the default) failed with a 404 and stopped the image build. The setup now picks
  the asset by major version; a pinned 1.x still installs.

- **An apt snapshot pin no longer breaks on a Launchpad PPA.** `APT_SNAPSHOT` now freezes
  Ubuntu's archive only; a PPA a setup adds stays live, like every other third-party repo. apt
  also maps PPAs to `snapshot.ppa.launchpadcontent.net`, and a PPA's snapshot may not carry the
  release yet on the pinned day — with the image's pin (20261004T000000Z) the Mozilla PPA had no
  `resolute`, so every `install apt` after `setup firefox` stopped on "does not have a Release
  file". `install apt` clears the two PPA mappings per command, so images built before this fix
  get it too, and the base image adds the same as an apt.conf drop-in for a plain
  `apt-get --snapshot` in a booth. No date has to move.

- **EnvFolio 1.1.0.** The base image and `tools/envfolio` install EnvFolio 1.1.0 (was 0.6.0).
  1.1.0 makes `folio import` and `exec`/`shell --from` work with Ubuntu's gpg 2.4.8 (and gpg
  2.5.23/2.5.24), which could not use the cv25519 key of an export: new exports use an ed25519 key
  with an RSA encryption subkey, and an older export says to export it again. It also adds an
  install script for installing without Homebrew. 1.0.0 makes commands, options and file formats stable. It puts the action first
  (`folio show secret …`, `folio insert text …`; the kind-first order still works), makes a
  post-quantum key with `folio init` on the base image's gpg 2.5, and adds `--use <@namespace>`
  (experimental), `exec`/`shell --debug`/`--confirm`, `FOLIO_STORE_PASSPHRASE_FILE` and
  `--fresh-passphrase`. **Changed (1.0.0):** in `exec`/`shell`, entries and `--all` apply in the
  order typed (the last one wins), and with `--vars` the command gets only what the vars file
  sets. Also new since 0.6.0: `folio exec`/`folio shell --vars <file>` (a committable file naming which
  variables to set and where each comes from), `folio vars check`, `folio export --vars`,
  `folio completion bash|zsh`, and `--store-passphrase-fd` / `--file-passphrase-fd`. **Breaking
  (0.7.0):** `--passphrase-stdin` / `--passphrase-fd` are renamed `--store-passphrase-…` for
  `init` and `--file-passphrase-…` for `backup`, `restore`, `export`, `import` and `--from`; the
  old names stop and say the new one.

- **Hardened against the eMudhra CA key compromise (October 2026).** Eight eMudhra intermediate CA
  keys were recoverable, so anyone can mint certificates that clients trusting those chains accept.
  A booth has several trust stores, and each needed its own fix:
  - **pip** verifies with its own vendored certifi, not the system store, and pip 26.2.1 still
    trusts the chains. The notebook and codeserver images were stuck on it by an exact pin in
    `notebook` and `bash-nb-kernel` setups, so a rebuild alone could not fix them; both now pin
    26.2.2. The `python` setup also holds `pip>=26.2.2` and `certifi>=2026.10.19`, and applies them
    to an existing venv too.
  - **code-server** runs on its own bundled Node, whose root list (code-server 4.141.0, Node
    24.21.0) still trusted them. `start-codeserver` now sets `NODE_OPTIONS=--use-openssl-ca`, so
    code-server, its extension host, and its terminals verify against the image's system store.
  - **Go 1.27.3** (`go` setup and template default, from 1.27.1) and **Python 3.14.9** (`python`
    default, from 3.14.8) are the fixed releases. The booth CLI itself is now built with Go
    1.27.3 (`toolchain go1.27.3` in `cli/go.mod`; `build/cli-build.sh` refuses an older Go).
  - Already fine when freshly built (checked against the incident's test hosts): the system
    `ca-certificates`, Node 24.22.1 from the `nodejs` setup, Temurin JDK 25.0.5, Firefox 158.0.1,
    system NSS, and VS Code's Electron.

  **Existing booths keep their old image.** Move to this release and rebuild — see
  [Security → Keep the booth's trust store current](BOOTH_SECURITY.md#keep-the-booths-trust-store-current).
  Booths still on 0.77.x (Ubuntu 24.04) trust the chains even through curl. New guards:
  `tests/basic/test038--trust-store-distrust.sh` (offline, by fingerprint) and
  `tests/manual/run-emudhra-live-manual-test.sh` (live, against the incident's test hosts).

- **Goose, the systems language, is now in the catalog: `setup goose-lang`, a `goose-lang`
  language template, and `goose-lang-example`.** [Goose](https://aardappel.github.io/goose/)
  (aardappel/goose) is memory-safe with no heap, GC or lifetime annotations, and compiles to C.
  The command is **`goose-lang`**, not upstream's `goose`: that name belongs to the Goose AI agent,
  and the two install side by side. The setup unpacks the release (compiler, stdlib, bundled
  TinyCC, samples, docs, VS Code `.vsix`) under `/usr/local/goose-lang-<version>`, checks its
  sha256 against GitHub's asset digest, and adds `libc6-dev` (in-process runs fail with
  `stdint.h not found` without it) and gcc (for `goose-lang build`; `--no-cc` skips it). Pin with
  `--select goose-lang:2026.2`. Goose ships no linux/arm64 build, so the compiler comes as a
  sha256-checked build from CodingBoothPrebuilt on x86_64 and arm64 alike (Apple Silicon and
  Ubuntu on ARM included), laid out like upstream's x64 archive; a version not prebuilt yet is
  built from source. The example runs a primes sieve both in-process (`just run 20`) and as a
  native build (`just build`).

- **`ocaml-example`: an OCaml workspace on the experimental prebuilt toolchain.** A Dune
  project with a `calc` CLI that parses an integer expression, prints it fully parenthesized
  and evaluates it, with `just build`, `test`, `run`, `fmt` and `repl` (UTop with the library
  loaded). Its tests cover the compiler, Dune, UTop, OCamlFormat and the opam switch, and need no
  opam packages beyond the bundle. Runs on the current base image; the `ocaml` setup stays
  `[experimental]`.

- **Wrapper `0.17.0` — tab completion for `booth`.** `booth shell-config install` now turns on tab
  completion in bash, zsh and fish, for both `booth` and `./booth`. It completes commands, each
  command's flags, and their values: booth names for `stop`/`--name`, `--engine`/`--variant`
  values, templates and their extensions in `--select go+…`, template names for `template show`,
  the project's profiles for `--profile`, `config.toml` keys for `--set`, and paths where a flag
  takes a file. The project's own binary answers (`booth __complete`, internal), and nothing is
  downloaded on Tab. Run `shell-config install` again to get it. `booth completion bash|zsh|fish`
  prints the script for a manual setup; its zsh script also works as an autoloaded `_booth` on
  `fpath`, which is how the Homebrew formula installs it. See
  [BOOTH_INSTALL.md](BOOTH_INSTALL.md#tab-completion).

- **The viewer count shows only when someone else is viewing: `--expected-viewer-count`.** The
  Booth panel no longer shows `👁 1 viewer` while you are alone. It shows the count once there
  are more viewers than expected, which is 1 by default. Set
  `--expected-viewer-count <n>`, `expected-viewer-count = n` in `config.toml`, or
  `CB_EXPECTED_VIEWER_COUNT` to change it: 2 for a pair-programming booth, or 0 to always show
  the count as before. The value is passed into the booth as `BOOTH_EXPECTED_VIEWER_COUNT`, and
  the `/booth-messages/api/presence` answer includes it as `expected`. It is also a field in
  `booth config`, under Session.

- **Haskell booths get GHC in seconds, not 7 minutes.** `ghcup install ghc` downloads in
  seconds, then spends 6-7 minutes in its install step during an image build. The `haskell` and
  `haskell-nb-kernel` setups now unpack GHC prebuilt from CodingBoothPrebuilt (about 10 seconds),
  already in ghcup's layout: `ghcup list` shows it as installed and `ghcup set` switches to it as
  before. A GHC with no prebuilt build still installs through ghcup. Needs a rebuilt base image.

- **The Haskell notebook kernel works, and installs in seconds.** `haskell+kernel` was broken for
  `coder`: IHaskell's data files sat in root's private cabal store, and the kernel's `--stack` flag
  made it download a GHC of its own and time out. The `haskell-nb-kernel` setup now installs a
  prebuilt, checksum-checked IHaskell from CodingBoothPrebuilt into
  `/opt/ihaskell/ihaskell-<ver>-ghc<ghc>`, readable by every user. It builds from source with
  cabal only when no prebuilt build exists for that GHC. The kernel runs on GHC 9.12.4, which
  ghcup installs beside the booth's own GHC; `ghc` in the terminal is unchanged. IHaskell 0.13 on
  GHC 9.10.3, ghcup's "recommended", kills the kernel ("ARR_WORDS object entered") when a cell
  that imports `Data.Map` also calls `insertWith`. `--ghc-version current` uses the booth's GHC
  instead, and `--ihaskell-version` pins IHaskell. `haskell-example` now selects the kernel and
  ships `Haskell-Tour.ipynb`. Needs a rebuilt base image.

- **GPG passphrase prompts can open as a desktop dialog: select `pinentry`.** Every booth already
  had `pinentry-curses`, so `folio secret show`, `pass show` or a signed commit asked for the
  key's passphrase inside the terminal, even on a desktop. The new `pinentry` template (Desktop
  tab) installs a graphical pinentry and makes it gpg's: `pinentry-qt` on KDE, LXQt and Wayland
  (labwc, sway), `pinentry-gtk2` on XFCE, i3 and other X11 desktops, or a flavor you pin
  (`pinentry:qt`, `gtk2`, `gnome3`). A Console UI tab has no display and keeps the in-terminal
  prompt. It installs nothing on base, codeserver or notebook, so it is safe to select anywhere.

- **The XFCE cursor is back to 40 px, with smaller sizes on hand.** 0.80.0 made 24 the default,
  which drew Gruppled's arrow only 18 px tall. The default is Gruppled's own 40 again, and
  `gruppled-cursors` now adds 30 px and 24 px sizes to every cursor (shrunk from the 40 px one,
  animated frames included), because X never scales a cursor. `booth--theme set cursor-size 30`
  gives an arrow the size of a standard 24 px cursor (Adwaita's), `24` a smaller one.

## 0.80.0

- **XFCE window edges are easier to grab.** The default window border theme is now
  Greybird-dark-wide: Greybird-dark-accessibility (the same look as Greybird-dark) with its edges
  and corners widened to 6 px, where Greybird-dark's 1 px were nearly impossible to hit with the
  mouse for a resize. xfwm4 resizes only from the border it draws, so the edge width is the grab
  width. Applies to the desktop-xfce variant and the xfce `modern-theme` extension, whose
  `XFCE_BORDER` param sets the width (3 to 16; 3 is the accessibility theme as shipped). A theme
  already chosen in Settings or with `booth--theme set wm <name>` still wins. Alt + right-drag
  resizes from anywhere in a window regardless.

- **Lazarus is selectable: `fpc+lazarus`.** The new `lazarus` setup installs the Lazarus 4.4
  toolchain from apt: `lazbuild`, the LCL (GTK2) and the gtk2 headers an LCL program links
  against. Projects therefore build headless, in CI or on the base variant. On a desktop variant
  it adds the Lazarus IDE, a desktop icon, and the FPC sources and `make` that the IDE's first-run
  check asks for. The LCL is prebuilt into the image, so a user's first `lazbuild` compiles only
  the project. Select `fpc+lazarus`, or pin a series with `fpc+lazarus:4.4`. The old
  `setup fpc --with-lazarus` flag is unchanged. The new `lazarus-example` is a small Lazarus app
  (Prime Finder) in an XFCE booth, with `just check`, `just run` and `just ide`. Needs a rebuilt
  base image.

- **Grok, Codex and Oh My Pi examples, next to the Claude ones.** `grok-example`, `codex-example`
  and `omp-example` reuse the host's own login (`grok login`, `codex login`, omp's `/login`), and
  `codex-token-example` and `omp-token-example` log in from an environment variable instead. Each
  has `just ask`; Grok and omp also have `just vet`, which clones a repository into the booth and
  has the agent review it with only read tools. Two new extensions make the token examples
  possible: `codex+token-credential` forwards `CODEX_ACCESS_TOKEN` (ChatGPT Business/Enterprise)
  and `CODEX_API_KEY`, and `oh-my-pi+token-credential` forwards a `claude setup-token` token as
  `ANTHROPIC_OAUTH_TOKEN`, so omp runs Anthropic models on a Claude subscription. Codex also gets
  `codex+settings-cache` (auto-selected), so its login and sessions survive a booth restart. Codex
  gets no `just vet`: its sandbox needs Linux namespaces, which a booth container does not have,
  and it reads files only through its shell.

- **`claude-example`'s `just vet` no longer runs code from the repository it vets.** Restricting
  Claude to `Read`, `Glob` and `Grep` left two ways in: the clone's `.claude/settings.json` hooks,
  which Claude Code runs as shell commands when the session starts, and its `.mcp.json` servers,
  which it starts as programs. A test repository carrying both showed they ran inside the booth,
  where the Claude login is, before Claude read a file. `scripts/vet-repo.sh` now adds
  `--setting-sources user` and `--strict-mcp-config`, and the same test repository runs nothing.

- **OCaml returns as an experimental prebuilt toolchain.** Select `ocaml` (or `ocaml:5.4.1,1`) for
  the compiler, Dune, UTop, OCamlFormat and opam. CodingBoothPrebuilt compiles the
  versioned bundle on x86_64 and arm64 and verifies the extracted environment in a
  fresh container as a non-root user. The setup checks the archive checksum and
  requires a published bundle for the selected compiler, tool revision, Ubuntu
  release and CPU; it never starts the memory-heavy source build on the host when
  an archive is missing. Additional opam packages may still compile locally.
  Replaces the parked installer. Experimental: no tests or example ship yet.
  Needs a rebuilt base image. The catalog now has 332 setups, 205 templates and 341
  extensions across 9 categories, plus 24 install scripts.

- **TTT and Croft are catalog terminal editors.** `setup ttt` installs the TTT
  Editor release binary for amd64 and arm64, and installs `ripgrep` when `rg` is
  missing so workspace search works. `setup croft` installs the static musl
  Croft build and checks it against the release `SHA256SUMS`. Select `ttt` or
  `ttt:1.8.0`, and `croft` or `croft:0.2.32`. `ttt+config-shared` and
  `croft+config-shared` bind-mount `~/.config/ttt/` and `~/.config/croft/`.
  `$EDITOR` stays `fresh`. The Croft template warns that the base Console has
  no way to quit Croft: the browser takes Ctrl+Q and closes the tab. Needs a
  rebuilt base image.

- **Two Claude Code examples, one per way of logging in.** `claude-example` reuses the host's
  `claude` login again: the default `credential` extension mounts `~/.claude.json` and
  `~/.claude/.credentials.json` read-only, so logging in once on the host is enough. The token
  setup it had switched to (`claude setup-token`, passed in as `CLAUDE_CODE_OAUTH_TOKEN`) moves to
  the new `claude-token-example`, for hosts with no login files to share (CI, a server, macOS,
  where the login is in the Keychain). Both keep `auto-accept`, `settings-cache`, `just ask` and an
  example of its output.

- **`booth config` keeps Boothfile lines in their order bands again when one template requires
  another.** Since requires-ordering arrived (the aws-cdk/nodejs fix), requiring a template
  pulled every line of *its extensions* ahead too, whatever their band: notebook requires python,
  so python's VS Code extension (65), notebook kernel (70) and requirements install (90) all
  landed before `setup notebook` (60). For a kernel it was worse: the kernel requires notebook,
  and the resulting cycle put `setup python-nb-kernel` before the notebook it needs. A requires
  is now satisfied by the required template's own lines only, so `setup notebook` follows
  `setup python` and the extensions stay in their bands. It only changes newly generated
  Boothfiles; one you already have keeps its order until you re-run `booth config`, which then
  reorders it (and rebuilds the image once). 27 example Boothfiles were regenerated; every change
  is a reordering of the same lines.

- **`nodejs+npm-upgrade` runs before the tools that install with npm (band 65 → 55).** It ran
  after them, so `npm-pkg` packages and setups such as Playwright were installed with Node.js's
  bundled npm, not the pinned `NPM_VERSION`. It now runs right after `setup nodejs`.

- **Conda environments can run Jupyter notebooks: the new `python+conda-kernel` extension.**
  JupyterLab and its stock *Python (venv)* kernel live in the notebook's own venv, so a package
  installed with conda (`conda-pkg:rdkit`, or `conda install` in a terminal) imported fine from
  the terminal and failed with `ModuleNotFoundError` in a notebook. The extension installs
  `ipykernel` into the conda env and registers it as a second kernel, **Python X.Y (conda)**,
  pointing at the env's real path under `/opt/conda-envs/`. `jupyter` in a terminal stays the
  notebook's own (ipykernel's bare `jupyter` stub in the conda env would otherwise shadow it, and
  `jupyter nbconvert` / `jupyter lab` would be "not found"). Select it with
  `python+conda+conda-kernel/notebook`; it needs the notebook template, like `python+kernel`.
  New setup `conda-nb-kernel`, so it needs a rebuilt base image.

- **The conda example is now three examples on the notebook variant, simple to complex.** It
  installs pandas, matplotlib and RDKit from conda-forge, and its notebooks run on the conda
  kernel. (1) `just run` reads a web API's request log (`data/requests.csv`) and reports p50 / p95
  / p99 latency and error rate per endpoint. (2) `Latency.ipynb` charts the same log and finds the
  slow endpoint and a four-minute incident. (3) `Molecules.ipynb`, the Molecule Lab, draws a
  dozen well-known drugs from their SMILES, checks Lipinski's rule of five, and highlights a
  substructure search; `just molecule caffeine` gives the same descriptors on the command line.
  It replaces the NumPy statistics script. Its tests check the kernel registration and run every
  cell of both notebooks headlessly.

- **The base image ships `tilde` again, beside Fresh: a menu-driven terminal editor with
  Windows-style keys.** Ctrl+S saves, Ctrl+Q quits, Ctrl+C/X/V copy, cut and paste, and the menu
  bar (F10 or a click) lists the rest, so someone who has never used a terminal editor can edit a
  file without a key chart. It is Ubuntu's own package; `$EDITOR` stays `fresh`. About 6 MB. The
  mouse works in Console UI panes: tilde turns mouse reporting on only for a terminal it knows as
  xterm, and a tmux pane says `TERM=tmux-256color`, so a `tilde` wrapper in `/usr/local/bin` passes
  `-T xterm-256color` under tmux or screen. A `-T` you pass yourself wins. Needs a rebuilt base
  image.

- **Fresh starts on the `dark` theme instead of `terminal`.** The base profile writes
  `"theme": "dark"` into `~/.config/fresh/config.json` when that file has no theme, and
  `fresh+theme` defaults to `dark`. A theme already in that file is kept, and a project whose
  Boothfile already says `arg FRESH_THEME=terminal` stays on it; `fresh+theme:terminal` gets the
  terminal's own colors back. Needs a rebuilt base image.

- **MySQL starts on boot again (`setup mysql`).** Startup hooks run as the container user, and the
  MySQL hook called `mysqld_safe --user=mysql` without `sudo`, so the server exited the moment it
  started and the lamp, lemp and wordpress examples showed a page with no database behind it. The
  hook also spent 30 seconds waiting for that server, holding up every hook after it (Apache
  among them). It now starts the server, and creates the MySQL user for the container user, through
  `sudo`, as the PostgreSQL hook does. The examples' own seed hooks had the same bug
  (`mysql -u root` without `sudo`, so `lamp_demo`, `lemp_demo` and `wordpress` were never
  created), and the lamp and lemp pages signed in to MySQL as `$USER` — `root` under Apache. The
  pages now sign in as a read-only user the seed hook creates (`lamp_web`, `lemp_web`). The three
  examples gained a test that boots the booth and checks the page or database answers.

- **A booth container started with no command opens coder's login shell again.** booth-entry
  falls back to a login shell when it is given no command, through `runuser -u coder --login`.
  util-linux 2.41 in the Ubuntu 26.04 base refuses `--login` with `--user` ("mutually
  exclusive"), so that container printed the error and exited. It now runs `runuser -l coder`.
  The CLI always passes a command, so `booth` itself was not affected; a plain `docker run` of the
  image with the entrypoint and nothing after it was.

- **`use-bash 3.2 <cmd>` runs a command with Bash 3.2 as every bash it starts, `#!/bin/bash`
  scripts included.** Before, `bash-3.2 ./script.sh` ran only that script on 3.2: a child it
  started with `#!/bin/bash`, `#!/usr/bin/env bash` or `bash -c` was back on the distro bash, and
  the only way around that was editing the shebang. Now `setup bash` diverts the distro bash to
  `/usr/bin/bash.distro` and puts a dispatcher at `/usr/bin/bash` that runs `$CB_BASH` when set.
  `use-bash` sets it, so the whole tree under the command follows, at any depth. With no command
  it opens a 3.2 shell; `use-bash --list` shows the installed releases, and `use-bash distro
  <cmd>` (or its version, as in `use-bash 5.3`) gets the image's bash back. Outside `use-bash` nothing changes, booth's own scripts
  included. `bash+default` now does the same for the whole session: the release it logs in with
  sets `CB_BASH`, so `#!/bin/bash` scripts and booth helpers run from that session are 3.2 too.
  Coder now logs in with `/usr/bin/bash.distro` in any booth with `setup bash`, because a login
  shell needs `argv[0]` `-bash` and a script dispatcher loses it. Try
  `examples/workspaces/bash-example` (`just count`).

- **`BOOTH=<command> just <recipe>` runs a starter Justfile's recipes through another booth
  command than `./booth`.** The starter (`booth just-init`) and every example Justfile hard-coded
  `./booth` in `{{run-in-booth}}`, its `--keep-alive` form and the `shell` recipe. A CodingBooth
  checkout has no `./booth` in its examples (it is gitignored), and the one `update-booth.sh` writes
  runs a downloaded release, so a worktree could not run an example's recipes against its own build.
  Now they read `booth := env("BOOTH", "./booth")`: `BOOTH=../../../codingbooth just test` uses the
  local build, and with `BOOTH` unset nothing changes. Existing project Justfiles keep working as
  they are; copy the `booth :=` line from `docs/just/Justfile` to get the override.

- **The `Start this booth? [y/N]` prompt no longer answers itself.** It could return at once and
  abort as if you had said no — when keys typed earlier (a stray Enter) were still waiting on the
  terminal, or when a previous program left the terminal in a mode where reads do not wait. Booth
  now throws away input typed before the question (macOS, Linux, BSD), and when the terminal
  returns no answer at all it refuses with `no answer could be read from the terminal` and points
  at `stty sane` or `--dind-allowed` / `--privileged-allowed`, instead of the plain `aborted`.

- **appwrite-example shows each ping arriving at Appwrite.** The starter's **Logs** list is only
  the browser's side, and the console's Requests chart is a delayed usage statistic (it showed 2
  for 4 pings). `just watch` follows Appwrite's request log and prints one line per `/v1/ping`,
  and `just pings` prints the project's `pingCount` and `pingedAt`.

- **android-example pins `engine = "docker"`.** On a Mac with Apple container running, a plain
  `booth` picked Apple container, which refuses the example's `--device /dev/kvm`. The pin outranks
  `CB_ENGINE`; `--engine <name>` still overrides it.

- **An amd64 booth built under Rosetta on Apple Silicon now says why tarball installs fail.**
  Ubuntu's security-patched tar extracts through `openat2`, which Docker Desktop's Rosetta amd64
  emulation does not implement, so every `tar -x` failed with a "Function not implemented" line
  per file — `jdk`, for one, so android-example could not build its booth. The new
  `cb-check-tar-extract.sh` helper test-extracts first, and `jdk--setup.sh` and the prebuilt-asset
  installer (`libs/prebuilt-source.sh`) now stop with one message naming the Docker Desktop setting
  to turn off ("Use Rosetta for x86_64/amd64 emulation"). It does not make Rosetta work; QEMU
  emulation, native builds and CI are unaffected. Takes effect once the base image is rebuilt.
  Test: `setups/test--cb-check-tar-extract.sh`.

- **`/proxy/<port>/` works for Vite apps in a plain tab, and next to other proxied apps.** An
  app's root-absolute requests (`/v1/…`, `/@vite/client`, …) reach the booth root, which sends
  them to an app port. It used to try the globe pane's `cb_proxy_port` cookie before the request's
  Referer, so with a pane open on one app another app's tab sent its API calls to the wrong port
  (the Appwrite console could not sign in while a Vite pane was open). The Referer now wins. And a
  `/proxy/<port>/` page opened in a plain tab now sets that cookie too, as the globe pane does, so
  a Vite dev server opened directly no longer fails on its second-level module imports. Takes
  effect once the base image is rebuilt. appwrite-example's `just run` and `just web` print the
  host and `/proxy/` URLs for the booth's actual port. Test: `setups/test--console-proxy-routing.sh`.

- **Starting a DinD or egress booth no longer removes another booth's sidecar.** On start, a booth
  clears sidecars and networks left over from its own earlier runs. It matched them by project
  name, so a second booth from a folder with the same name — a worktree copy of an example, or any
  run with `--name` — removed the running booth's sidecar, cutting that booth off its network and
  ports. It now matches only its own final container name, and only networks named exactly
  `<name>-<port>-net` or `<name>-<port>-egress-net`. Test: `complex/features/test-dind-twin-folders`.

- **`expose list` works for DinD and egress booths.** In a booth with a DinD or egress sidecar,
  `.booth/.tmp/ports.json` said `"published": null`, so `booth--expose list` inside showed no host
  ports and `booth expose list` on the host said the booth publishes nothing. The manifest was
  written after the `-p` flags had moved onto the sidecar, and it left out the front door on
  purpose. It is now written first and lists the front door and every `-p` as the sidecar publishes
  them. The host command reads the live bindings from the sidecar, since the booth itself has none.
  Test: `complex/features/test-dind-twin-folders`.

- **appwrite-example runs Appwrite's Svelte starter against its own server.** The
  `starter-for-svelte/` copy was never wired up: the booth had no Node.js and its `.env` pointed at
  Appwrite Cloud. The example now selects `nodejs` and exposes Vite on `+-4827:5173`. `just app`
  signs in as the console admin, creates a `starter` project with a `localhost` web platform
  (skipping whatever already exists), and writes `.env` with the host-side endpoint. `just web`
  then serves the starter, so **Send a ping** answers from the booth's Appwrite. `just run` also
  prints the console login now. Test: the example's `test001` runs `just app` and checks the ping.

- **Removed: AFFiNE, AnythingLLM and Penpot.** The `affine-server`, `affine-desktop`,
  `anythingllm` and `penpot` templates (with their extensions), their setups (`penpot-exporter`
  too), and `affine-example` / `anythingllm-example` are gone. Each is a finished product used on
  its own rather than a service a project builds on, and each keeps its content in its own
  database, where it cannot be committed with the project. A booth whose `# Configured by:` header
  still selects one fails to reconfigure until that selector is dropped. For diagrams that live in
  git, use `excalidraw` or `mermaid`. For a local LLM, use `ollama` directly. The generic pieces
  that first served AnythingLLM stay: the `@code` run-args mount source and the console proxy's
  fallbacks for globe-pane apps.

- **The XFCE dock is smaller.** Plank now defaults to 36px icons instead of its stock 48px, so the
  strip it keeps free at the bottom of the screen — which maximized windows stop above — is
  shorter. A size picked in Plank's Preferences still wins. Takes effect once the base image is
  rebuilt.

- **java-example: no more stray Lombok warning, and a real package name.** `just run` printed a
  lone `WARNING: Please consider reporting this to the maintainers of class lombok.permit.Permit`:
  JDK 25 warns when Lombok calls `sun.misc.Unsafe` during compilation, and the script's filter
  removed the other three lines of that warning but not this one. `.mvn/jvm.config` now allows that
  access in Maven's JVM, so nothing is printed — for `just build` too, which had no filter. The
  example's code also moved from `com.example` to `io.codingbooth.example`.

- **Fixed: on arm64, clicking a web-service desktop icon did nothing at all.** JupyterLab,
  viewmd and a project's own icon (data-example's "Sales Explorer") all run `cb-web-open`, which
  `exec`s the first browser it finds. Google publishes no Linux build of Chrome for arm64, so
  `google-chrome--setup.sh` installs a placeholder at `/usr/local/bin/google-chrome` that explains
  itself and exits 127 — and a placeholder is a real, executable file, so the `command -v
  google-chrome` test that chose the browser said yes and the `exec` handed the click to it. The
  working Firefox two branches down was never reached, and since a `.desktop` launcher is
  `Terminal=false` the stub's explanation went nowhere: on every arm64 desktop booth — the default
  on Apple Silicon — all three icons were silently dead. Each candidate is now required to *run*
  (`--version` succeeds), not merely exist, so a stub is skipped and Firefox gets the click;
  amd64, where Chrome is real, is unchanged and still gets a chromeless `--app` window. The
  placeholder itself is unchanged — it is still what you want when you type `google-chrome`
  yourself. Adding the `chromium` template remains the way to get an app-mode window on arm64.
  Firefox is also handed `--new-tab` rather than `--new-window`: with Chrome gone, every icon on
  the desktop lands on the Firefox branch, and a window apiece meant JupyterLab, the markdown
  viewer and a project's own dashboard each claimed one. They now share a window as tabs, with the
  clicked one active.
  See [Desktop icons](BOOTH_SETUP.md#desktop-icons--cb-desktop-iconsh-and-cb-web-iconsh).

- **The Jupyter Notebook desktop icon now opens on the project, not the Desktop.** On a desktop
  variant, clicking the icon when JupyterLab was not yet running started it from `~/Desktop` —
  XFCE runs a launcher in the folder its `.desktop` file lives in — so the file browser showed the
  desktop shortcuts instead of `/home/coder/code`. `cb-web-open` now starts every not-yet-running
  web service from the project folder (falling back to `$HOME`), which covers the other desktop
  web-app icons too. A booth whose notebook is already running keeps its old folder until that
  server is restarted.

- **The desktop clipboard guide is now a real page, with videos.** The Help dialog's "Read this on
  codingbooth.io" link (Clipboard tab) used to open `guides/clipboard.md` as raw text, with garbled
  dashes and arrows. It now opens `guides/clipboard.html`: why the panel exists, where to click, and
  a short video for each direction (into the booth, out of the booth), each with jump-to bookmarks
  like the home-page demo. The old `.md` address redirects to the new page, so booths built before
  this change still land on it.

- **The i3 Help tab now names the keys a Mac can actually press.** It listed `Ctrl+Alt+…`
  everywhere, which is right for the desktop but not for the keyboard in front of a Mac: the booth
  is reached through noVNC, which rewrites a Mac's modifiers before the desktop sees them — left ⌘
  arrives as Alt, right ⌘ as Super, and ⌥ as AltGr. So Control+Command is what triggers i3's
  `Control+Mod1+…` bindings, and Option can never trigger anything. On a Mac the tab now prints
  **Control+Command** (and **Command** for the bare mod), and adds a short note that Option will not
  work however the key is labelled; every other viewer sees exactly what it saw before. The choice
  follows the *browser*, like noVNC's own remap does, so opening a Linux host's booth from a Mac
  laptop gets the Mac keys and the other way round. sway and Krohnkite still print their old labels.
  See [Desktop tiling](GUIDE.md).

- **The host's OS now reaches the booth under a name you can find: `BOOTH_HOST_OS`.** The value
  was already passed, as the unprefixed `HOST_OS` (`MAC` / `LIN` / `WIN`), but every other fact the
  launcher hands in is `BOOTH_`-prefixed, and `booth--envs` lists exactly what that prefix matches —
  so a booth's own user or agent had no documented way to learn which OS was on the other side of
  the mount. It is now also passed as `BOOTH_HOST_OS`, next to `BOOTH_HOST_UID`, `BOOTH_HOST_GID`
  and `BOOTH_HOST_IP`. Same three tags, same source; useful mainly before handing someone a command
  to run on their own machine, since the booth itself is Linux either way. `HOST_OS` keeps being
  passed unchanged — `booth-entry` and `booth--file-sync` read it, and so may a startup script of
  your own.
  See [Environment variables](AGENT.md#6-environment-variables).

- **Fixed: a shared package cache is writable again on a host whose uid is not 1000.**
  `go+mod-cache` and `python+pip-cache` mount machine-wide volumes, and docker seeds a fresh volume
  from the image — so a cache an image build left behind arrives owned by the build-time uid, 1000.
  The `[[owner-permission]]` entries `booth-entry` applies on startup chowned such a mount's
  directories and nothing else, so on every Mac (uid 501), and on any Linux account off 1000, the
  files inside kept a uid coder does not have: `go build` died on `failed to trim cache: open
  /home/coder/.cache/go-build/trim.txt: permission denied`, since a 1777 directory does not help an
  open on a file that already exists. Ownership now covers everything in the tree, files included,
  while the mode stays directory-only — Go makes the files in a module cache read-only so a build
  cannot quietly mutate a verified dependency, and 1777 on them would undo that. Entries that already have the right owner are skipped, so a 26k-entry cache costs one
  traversal per start, and the next start repairs a volume that is already in the broken state:
  no need to drop the cache.
  See [Owner and mode of a mount](IN-OUT.md#owner-and-mode-of-a-mount).

- **The Console UI's toolbar keeps four layout buttons, and the keyboard gains the pane's Web
  view, its Markdown viewer and i3's resize mode.** The toolbar is down to one terminal, two
  columns, two rows and the 2×2 grid; the five three- and six-pane presets lose their buttons,
  since `Ctrl+Alt+Enter` and the tiling keys reach any arrangement of up to six panes. Their names
  still work everywhere a layout name goes — `#mode=left-main`, a `.booth/console.json` checked in
  before this, a saved spec — and open exactly as before, now shown as **Other** (which is already
  drawn in the layout's own shape). Three new shortcuts act on the focused pane: `Ctrl+Alt+w` for
  its Web view, `Ctrl+Alt+m` for its Markdown viewer (starting `viewmd` if needed), and
  `Ctrl+Alt+r` for resize mode, where `h` `j` `k` `l` or the arrows resize the pane and `Enter`,
  `Esc` or `Ctrl+Alt+r` leaves — the same keys i3 uses, which the console had the machinery for but
  never bound. `Ctrl+Alt+b` is unchanged: as in i3, it is where the next pane opens.
  See [Layouts](BOOTH_CONSOLE.md#layouts) and [Keyboard Shortcuts (Tiling)](BOOTH_CONSOLE.md#keyboard-shortcuts-tiling).

- **Fixed: the Console UI's `Ctrl+Alt` tiling shortcuts now work on a Mac.** Every one of them
  did nothing there — focus, move, open, close, equalize — while working on Linux and Windows.
  macOS calls the combination Control+Option, and Option is that layout's AltGr: the browser
  reports `AltGraph` for it, which the console read as AltGr typing a character and skipped, the
  guard that keeps a Windows AltGr out of the shortcuts. (Firefox on macOS goes further and drops
  `altKey` altogether once Option composes a character, which the gate also required.) Option can
  never be a real AltGr on a Mac, so that guard is now applied on the other platforms only, and
  both of macOS's shapes count as the modifier. Windows AltGr is unchanged: it still types. On a
  Mac the console also names the keys the way the keyboard does: the toolbar and pane tooltips and
  CodingBooth Help say **Control+Option** there, and Help adds that VoiceOver claims those keys
  while it is on. The one-line Keyboard Shortcut Hint writes them as symbols instead — `⌃⌥` and
  `⌃⌥⇧` on a Mac, `^⎇` and `^⎇⇧` elsewhere, the caret a terminal already writes Control with —
  drawn from the Nerd Font the console serves, so they never depend on the viewer's own fonts.
  Hovering the hint spells them out and Help lists both forms.
  See [Keyboard Shortcuts (Tiling)](BOOTH_CONSOLE.md#keyboard-shortcuts-tiling).

- **Setups that compiled from source now install prebuilt, sha256-checked builds.** They come
  from [CodingBoothPrebuilt](https://github.com/NawaMan/CodingBoothPrebuilt) (built on x86_64 and
  arm64), and a version with no prebuilt build still compiles as before:
  - `rust-nb-kernel`: evcxr_jupyter 0.22.0 installs in about 2s instead of a multi-minute
    `cargo install`. Pin it with `EVCXR_VERSION`. It now lives in `/opt/evcxr`, readable by the
    booth user, instead of root's cargo home.
  - `scratch`: the Scratch 3 editor (scratch-gui 5.3.0, upstream's final release) installs in
    about 9s instead of an npm/webpack build. Pin it with `SCRATCH_VERSION`; a source build now
    uses that tag instead of upstream's latest commit. The license note now says AGPL-3.0.
  - `excalidraw`: 0.18.1 installs in about 5s instead of a yarn build. yarn is installed only
    when it has to build another `EXCALIDRAW_VERSION`.

- **`setup ruby` installs a prebuilt Ruby from [ruby-builder](https://github.com/ruby/ruby-builder)**
  when one exists for the version, Ubuntu release and CPU. It's checked against the release's
  sha256 digest, extracted to `/opt/hostedtoolcache/Ruby` (the path its binaries expect) and
  linked into rbenv. The default 3.4 installs in about 17s instead of a 3-4 minute compile; other
  versions still build with `rbenv install`.

- **New Haskell extension: Haskell Tools** (`haskell+tools`) installs `hlint`, `ormolu`,
  `fourmolu` or `pandoc` as ready-made binaries, in seconds instead of 5-15 minutes of cabal
  each. The default is `fourmolu,hlint`; pin with `@`, as in `hlint@3.10`. hlint and ormolu, which
  upstream ships for x86_64 only, come from CodingBoothPrebuilt on both CPUs.

- **Fixed: arm64 and download breakages found in a platform audit.**
  - `dbeaver` installs on arm64 (the aarch64 .deb), and pinned versions download again: they now
    come from the GitHub release, since the dbeaver.io path 404s.
  - JetBrains IDEs download again: every IDE now uses download.jetbrains.com, because the CDN host
    404s every tarball. Rider and DataGrip also get their aarch64 builds on arm64.
  - `kotlin --with-native` works again for Kotlin 2.x (the tarball was renamed). On arm64 it now
    fails with a clear message, since JetBrains ships no Linux arm64 Kotlin/Native.
  - `install brew` on an image without Homebrew installs Homebrew first, instead of failing
    because `brew` is missing.

- **`AGENT.md` — the guide baked into every booth for an AI agent — is rewritten around what an
  agent does in there.** Orient, run, install, change the config, expose a port, set env vars,
  write local templates and setups, find the templates for this version — each section points at
  the local `/opt/codingbooth/docs/` file that goes deeper. It now says that `./booth config` and
  `./booth template` work from inside a booth (only *starting* one is blocked), so with
  `--writable-booth` an agent applies a change itself and otherwise proves it with `--dryrun`
  first. It also covers idle shutdown during a long task, why `booth--restart` ends the agent's own
  session, `/proxy/<port>/` for showing the user a server, and what a booth may lack (docker, open
  network, a git identity). Corrected along the way: the persistence table, optional sudo, the
  variant list, setup names, and links that did not resolve inside the image. See
  [AGENT.md](AGENT.md).

- **Fixed: two copy-paste examples that did not work.** The setup-header example in
  [BOOTH_CUSTOMIZATION.md](BOOTH_CUSTOMIZATION.md#a-setup-that-is-its-own-template) had `← notes`
  on its `cb-` lines, which are read as part of the value — copied as-is, `cb-band` failed with
  `must be a non-negative number`. The `cmds` example in [BOOTH_RUN.md](BOOTH_RUN.md) used
  `["bash", "-lc", "make test"]`, but booth already wraps the command in `bash -lc`, so it ran
  `make` with no target; it is now `["make", "test"]`.

- **`booth--info` no longer says `AGENT.md` is also at `~/AGENT.md`** — no such copy exists.
  Needs a rebuilt base image.

- **The welcome banner no longer lists `lazygit`.** Its "Handy commands" list is shorter;
  `lazygit` is still installed in every booth. Needs a rebuilt base image.

- **Language servers for terminal editors, and Fresh installs a missing one from its own LSP
  popup.** A new `lsp` template installs the common servers, one `lsp--<server>--setup.sh` each:
  `lsp+markdown` (marksman), `+toml` (taplo), `+yaml`, `+json` (JSON, HTML, CSS), `+bash`,
  `+typescript`, `+python` (pylsp), `+sql` (sqls, amd64 only), `+tailwind`, `+terraform`,
  `+dockerfile`, `+docker-compose`, `+c` (clangd, for gcc booths too), `+java` (jdtls), `+react`, and
  `+svelte`. Each one also adds the matching VS Code extension (Even Better TOML, Red Hat YAML,
  clangd, Svelte for VS Code, ...), which skips itself on a variant without VS Code or code-server.
  Or type the names yourself: `lsp:marksman,taplo@0.10.0,yaml` takes any server or language name.
  The Node-based ones pull in `nodejs`, pylsp pulls in `python`, and jdtls pulls in `java`. Any
  other VS Code extension is still `code-ext-pkg:<id>,...`. Fresh and Helix start the servers
  without any config. For Neovim, the new `neovim+lsp` adds a
  system-wide `booth-lsp.lua` that enables every installed server, gopls, rust-analyzer, clangd and
  jdtls included. It loads after your own `init.lua`, and `vim.g.booth_lsp = false` turns it off. In
  Fresh, a missing server now gets an **Install <server> (booth)** row in the status-bar LSP popup.
  The palette command **Booth: Install Language Server** lists them all. Either one runs the setup
  with `sudo` and starts the server. An installed server auto-starts unless your `config.json`
  says otherwise. A server installed this way lasts until the booth is rebuilt, so the message
  names the `lsp+…` selection that keeps it.

- **A new booth's apt snapshot is the one its images were built against, and `today` is a
  week back.** `booth config` used to freeze a new booth's `install apt` to the day it was
  configured, so a booth configured before an image rebuild could pin an older snapshot than
  the image and fail to install `-dev` packages (apt cannot downgrade what the image already
  has). It now stamps the release's own snapshot (`apt-snapshot.txt`), so images, the CLI and
  the example workspaces all share one date. `today` — in `--apt-snapshot`, the TUI's `TODAY`,
  `CB_APT_SNAPSHOT`, and the image build's fallback — now means seven days ago (UTC), a day the
  snapshot service has published whatever your timezone. Existing booths keep their snapshot.
  The release pin is now chosen when the release is cut and committed with it, instead of by
  the image workflow. See [REPRODUCIBILITY.md](REPRODUCIBILITY.md#apt--pin-the-snapshot-not-the-package).

- **Fixed: an auto-picked booth port no longer pushes a `+OFFSET` published port past 65535.**
  `--port NEXT` / `--port RANDOM` settle the booth port before the `+OFFSET` mappings in the
  config are resolved, and every one of them counts off that port — so a high pick overflowed.
  A booth that drew 65000 with `-p +8888:18888` asked docker for host port 73888 and died on
  `invalid hostPort: 73888`: a number in no config file, with nothing to say which mapping made
  it or that the pick was the variable. It hit roughly one run in six of a config like
  `data-example`'s. The scan now reserves the headroom the largest offset needs, so no pick can
  produce a mapping docker would refuse; a port you pin yourself is checked and refused by name
  instead. See [The offset base](BOOTH_RUN.md#the-offset-base).

- **Fixed: `go` builds in a booth with the Go Download Cache no longer fail with "permission
  denied" on their own cache.** `install go …@latest` in a Boothfile runs `go install` at image
  build time, which fills `GOCACHE` at the very path the `mod-cache` extension mounts a volume
  on. Docker pre-seeds a new volume from the image, uid and all, and `booth-entry`'s home
  ownership sweep is `-xdev` — so it chowned the mount point and nothing inside it. On any host
  whose uid is not the image's 1000, `go build` then died on
  `open /home/coder/.cache/go-build/…: permission denied`. The extension now declares both cache
  paths in `owner-permission.yaml`, which reaches inside the mounts; it also lets two host users
  share the volumes. Existing volumes are repaired on the next start. Regenerate an affected
  project's `.booth/` (`booth config --overwrite`) to pick it up.

- **`setup bash` installs Bash 3.2 prebuilt instead of compiling it.** 3.2.48 to 3.2.57,
  including the default 3.2.57, now come from the static builds published at
  [NawaMan/Bash32Ubuntu](https://github.com/NawaMan/Bash32Ubuntu/releases) for x86_64 and
  arm64, checked against each release's `.sha256`. A mismatch stops the setup. The image no
  longer needs build-essential, bison or ncurses for it, and the setup takes seconds instead of
  minutes. Any other release (`bash:5.2.37`, `bash:5.3`) is still built from source as before.

- **`--help` is easier to scan: profiles and the everyday run flags are on it, and `config`,
  `example` and `showcase` have their own rows.** The short page now lists `--profile` (see
  [BOOTH_PROFILES.md](BOOTH_PROFILES.md)), `--keep-alive`, `--persist-home` and `--writable-booth`.
  The safety overrides and rarely needed flags (`--ok-public`, `--dind-allowed`,
  `--privileged-allowed`, `--hide-welcome`, `--no-sudo`, `--rootless`) moved off it; they are
  unchanged and still in `--help --detail`, as is every flag on the short page. Under OTHER
  COMMANDS, `config`, `example` and `showcase` each get a row with their own doc. Fixed:
  `--help showcase` said "Unknown command" instead of showing the showcase help.

- **The Booth panel shows how many pages are viewing the booth.** It reads `👁 1 viewer`, or
  `👁 3 viewers · 1 in background`, in yellow once there is more than one, so a second tab or
  someone else on another machine shows up. Every page with the overlay (the Console UI and every
  wrapped variant) beats `POST /booth-messages/api/presence` every 5s. A tab that closes drops out
  at once, one that crashed or lost its network drops out after 15s, and a background tab, whose
  timers the browser slows down, stays counted for 90s. `GET /booth-messages/api/presence` reads
  the count. Pages are counted, not people, and SSH, `booth exec` and inner URLs opened directly
  are not counted. See [Viewer Count](BOOTH_UI_OVERLAY.md#viewer-count).

- **superfile and differ are in every booth.** The base image now installs
  [superfile](https://github.com/yorukot/superfile) 1.6.0 (`spf`), a modern file manager with Nerd
  Font icons (the Console UI and the desktop terminals already have the font; a host terminal
  needs its own), and [differ](https://github.com/JanSmrcka/differ) 1.8.1, so `differ review` works
  in any booth. Midnight Commander stays the default: `$EXPLORER` and `explorer` still open `mc`.
  Select the `superfile` or `differ` template to pick another release; a new `mc` template installs Midnight Commander from apt on an image built
  without it. The base image grows by about 36 MB. Needs a rebuilt base image.

- **differ is now in the catalog: `setup differ` and a `differ` AI-tools template.**
  [differ](https://github.com/JanSmrcka/differ) reviews what a coding agent changed: `differ review`
  in a git repository, comment on lines, and `S` sends the comments to an agent (claude, codex,
  aider, ...) in another tmux pane, which the Console UI already uses; it pairs with `herdr` too.
  Installed from the official release to `/usr/local/bin/differ` for amd64 and arm64, checked
  against the release's `checksums.txt`; `--version X.Y.Z|latest` falls back to 1.8.1. The `e` key
  opens `$EDITOR` (Fresh) at the top of the file; set `"editor_line_args": "{file}:{line}"` in
  `~/.config/differ/config.json` to open Fresh at the line. Select `differ`, or `differ:1.8.1` to
  pin a release.

- **superfile is now in the catalog: `setup superfile` and a `superfile` tool template.** It is
  the [superfile](https://github.com/yorukot/superfile) terminal file manager, installed from the
  official release as `spf` (also `superfile`) for amd64 and arm64 and checked against the
  release's checksums file. `--version X.Y.Z|latest` falls back to 1.6.0; releases before 1.6.0 publish no checksums and are
  refused. The first start seeds
  `~/.config/superfile/config.toml` with superfile's own default config, with update checks
  turned off (`auto_check_update = false`); a config already there is left alone. Select
  `superfile`, or `superfile:1.6.0` to pin a release.

- **i3, sway and Krohnkite: the window gap is 4px by default, down from 8px.** The `i3+gaps`,
  `sway+gaps` and `krohnkite+gaps` extensions (selected automatically) and their `*-gaps--setup.sh`
  scripts all default to 4 now. An existing booth keeps the value its Boothfile already pins (for
  example `arg I3_GAPS=8`) until it is reconfigured with `i3+gaps:4`, `sway+gaps:4` or
  `krohnkite+gaps:4`.

- **Fixed: another booth exiting could make `booth list`, `logs`, `stop` and the rest fail.** These
  commands list every booth and then inspect each one. A booth removed between those two steps,
  such as a `--rm` booth exiting or a `booth remove` in another terminal, failed the whole command
  with `failed to inspect container "<name>"`, even when the booth named in the command was fine.
  A booth that is gone by the time it is inspected is now skipped.

- **Fresh is the default editor; tilde is gone from the base image.** `$EDITOR` and `editor` now
  open [Fresh](https://getfresh.dev) 0.5.2, which the base image installs (the welcome banner says
  `editor  Text editor (fresh)`). Fresh checks for upgrades and sends anonymous telemetry by
  default, so the shell profile sets `"check_for_updates": false` in `~/.config/fresh/config.json`
  when that file does not decide; set it to `true` to opt in. Fresh starts on the `terminal` theme
  (the terminal's own colors) the same way: the profile writes `"theme": "terminal"` when the file
  has no theme, and a theme already there is kept. Select the `fresh` template to pick another
  release or a theme. `nano` stays as the simple fallback. Needs a rebuilt base image.

- **Console UI: the mouse works in terminal programs, and a tmux copy reaches the host clipboard.**
  A Console UI pane used to throw away every left-button event so that a drag stayed a browser
  selection. As a result, Fresh, vim, htop and other programs that use the mouse got no clicks or
  drags. tmux now gets every mouse event: it passes it to the program when the program asked for
  the mouse, and starts a copy-mode selection when it did not. A finished selection, and a program's
  own copy when it copies by OSC 52 (Fresh's Ctrl+C), leaves tmux as OSC 52 and the pane page
  writes it to the host clipboard. **Shift+drag** still makes the browser's own selection. Use it
  when a program has the mouse, or when the browser blocks the clipboard write, which is likely
  over plain http to a remote host.
  - **The scripts in the non-split terminal page work again.** That page's font-width fix and mouse
    hook were syntax errors on Ubuntu 26.04 images. Its build step spliced them in with a bash
    substitution, and bash 5.2 reads `&` in the replacement as the matched text, so every `&&`
    became `<head><head>`.

- **EnvFolio 0.6.0: the command is now `folio`.** The base image and `tools/envfolio` install
  EnvFolio 0.6.0, whose command is `folio` (`folio init`, `folio exec --secrets <entry> --
  <cmd>`); `envfolio` is gone, with no alias. The store commands are top level since 0.5.0:
  `folio init`, `path`, `backup`, `restore`, `export` and `import` (`folio store …` now stops
  and names the new command). The app, the setup (`setup envfolio`), the template
  (`tools/envfolio`, `+store-cache`) and its `ENVFOLIO_VERSION` param keep their names. EnvFolio
  renamed its own names with no fallback: the default store is `~/.folio` (was `~/.envfolio`), the
  store variable is `FOLIO_STORE_DIR` (was `ENVFOLIO_STORE_DIR`), and backups and exports end in
  `--folio.tar.gz` / `.folio`. `+store-cache` now sets `FOLIO_STORE_DIR` and keeps the same cached
  folder, so a store already in `.booth/cache/` is found after a reconfigure (`booth config`) —
  until then the old `ENVFOLIO_STORE_DIR` in `config.toml` is ignored. Elsewhere, move
  `~/.envfolio` to `~/.folio` and rename any `ENVFOLIO_STORE_DIR` you set yourself. New in 0.6.0:
  `folio exec --from <file>` and `folio shell --from <file>` load entries from a `folio export`
  file on a machine with no store.

- **Fix: `booth --daemon -- <command>` ran only the command's first word.** `--` takes command
  words and runs them with `bash -lc`, which takes a single command string and treats anything
  after it as `$0`, `$1`, … The daemon path handed over the words as separate arguments, so
  `booth --daemon -- sleep 600` ran `bash -lc sleep 600` — the script was `sleep`, with `600` as
  its `$0` — and the command died immediately on `sleep: missing operand`. In daemon mode the
  container stays up on the booth's own services, so the only trace was a line in
  `docker logs`. A single-word command (`--daemon -- bash`) was unaffected, as were foreground
  and command mode, which already joined the words. `booth exec --daemon` hands its command to the
  engine as an argument vector, with no shell wrapper, so it was never affected.

- **`booth config`: `--set` replaces only the key it names, and `--unset` drops one.** On a
  reconfigure, one `--set` used to replace every `--set` recorded in the header, so
  `--set egress-allowlist=b.com` silently dropped `timezone` and any other recorded key. Each key
  is now merged on its own. A key given again replaces its whole recorded value, list keys
  included. For `cache-*` and `shared-*` the new value used to be appended to the old one, and the
  old value never reached the header. Now the header always records the key's full value, so
  regenerating from the header alone reproduces the files.
  - **Commas separate list values.** `--set egress-allowlist=a.com,b.com` writes two entries,
    recorded as one `--set` each. The argv lists `run-args`, `build-args`, `common-args` and `cmds`
    keep one token per `--set` and never split, because a comma is ordinary text in a docker flag.
  - **`--unset <key>`** removes a recorded key from the header and `config.toml`. This includes
    `variant`, `port` and `cmds`, and `cache-*`/`shared-*` paths read back from the file.
  - **A `--remove-*` or `--unset` that matches nothing is now an error, and nothing is written.**
    It used to print a note and carry on. `--remove-env KEY=VALUE` used to match nothing at all.
    It now drops the entry when the value matches, and when it does not, the error shows the
    recorded entry.

- **git works in a booth opened on a git worktree.** A worktree's `.git` is a file pointing into
  the main clone's `.git/worktrees/<name>`, outside the workspace mount, so in the booth `git
  status`, `gh`, `lazygit`, commits from an agent, and any build step that calls `git ls-files`
  found no repository. booth now also mounts the main clone's `.git/` at the path git looks for
  it: the same absolute path, or where a relative gitdir (`git worktree add --relative-paths`)
  resolves from `/home/coder/code`. It is the repository the booth already writes to, so it does
  not ask for consent; see
  [BOOTH_SECURITY.md](BOOTH_SECURITY.md#what-else-booth-asks-about). If the main clone cannot be
  mounted, booth prints a warning and starts as before. Submodules are not covered yet.
  - **A booth no longer endangers your other worktrees.** git's records in `.git/worktrees/` hold
    host paths, which do not exist in the container, so in any booth on the repository — the
    main clone too — every worktree looked deleted (`prunable`), and a `git worktree prune` there
    would have dropped them all. booth now also mounts each worktree's `.git` file, read-only and
    just that one-line file, at the path its record names, so the records resolve. It still pins
    `gc.worktreePruneExpire=never` (through `GIT_CONFIG_COUNT`), now in main-clone booths as well,
    for any worktree it could not mirror.
  - **booth undoes an in-booth `git worktree repair`.** From `/home/coder/code`, repair rewrites
    the worktree's record to `/home/coder/code/.git`, after which the host treats it as deleted.
    A booth on a worktree leaves its host path beside the record (`.git/worktrees/<id>/cb-host-path`,
    which git deletes with the record), and every booth start on the repository writes that path
    back — only when it still leads to the same worktree. Until then, a `git worktree prune` *on
    the host* would still drop it, so run worktree commands on the host.

- **Fix: git works in a booth's code folder on a VM-based engine.** On an engine that shares the
  host folder through a VM — Docker Desktop (macOS, Windows, and on Linux), Podman machine,
  Colima; observed on Docker Desktop for Mac — the mount root
  `/home/coder/code` arrives owned by `0:0` however the host owns it — the files under it map to
  your uid correctly, but git checks the owner of the repository directory before every command.
  So in a booth whose project is a git repo, every git call failed with *"detected dubious
  ownership"*: `git status`, `gh`, `lazygit`, an agent's commit, a build step calling
  `git ls-files`. The ownership cannot be changed from inside the booth (a `chown` of a mount root
  is silently ignored), so booth now names the code folder in git's system config as a
  `safe.directory` on every start. Only that folder, and only in the system config, which nothing
  in the project can write — a cloned repo cannot grant itself the same trust. A repo in a
  subfolder never needed it. See
  [BOOTH_ENGINES.md](BOOTH_ENGINES.md#who-owns-the-mounted-files).

- **Fix: two tabs on one desktop booth no longer make it flicker.** Each viewer fitted the desktop
  to its own window, so with two open they took turns resizing it. Now one viewer fits it: the
  tab you last clicked into, held through a lease on the booth (`/booth-messages/api/display-lease`).
  The others scale the desktop to their window. Closing that tab hands control to the next one.
  Applies to every desktop variant (XFCE, KDE, LXQt, Wayland) and needs the rebuilt base image.
  See [One viewer fits the desktop](BOOTH_UI_OVERLAY.md#one-viewer-fits-the-desktop).

- **`shell --run` and `exec --run` no longer open a browser tab.** They are terminal commands,
  but a booth they had to create opened its page like `booth run` does. A `Justfile` runs every
  recipe line through `exec --run`, so each call could add another tab, and on a desktop booth
  every tab resized the desktop to its own window. Pass `--browser` to get the tab back.
  `booth run` is unchanged. A `CB_BROWSER := "false"` line added to a Justfile to work around
  this can go.

- **A booth whose image is already built starts without the registry.** Every start used to run
  `docker build`, and even a fully cached build contacts Docker Hub first, for the
  `docker/dockerfile` frontend and the `FROM` tag. During a Docker Hub outage (500/504 errors) a
  booth that had nothing to rebuild still would not start. A local build is now fingerprinted: the
  Dockerfile, build args, the local base image ID, and every file `COPY`/`ADD` reads from the
  project (`.booth/setups/`, Boothfile `copy` sources). The fingerprint is stored as the
  `cb.fingerprint` image label. When it matches, the start skips the build and says `is up to date,
  skipping the build`. Remote `ADD`s, context bind mounts, a base image missing locally, more than
  50 MB / 5,000 copied files, and `--pull` all build as before. See
  [Skipping Unchanged Builds](BOOTH_RUN.md#skipping-unchanged-builds).
  - **The generated Dockerfile pins its frontend by digest:**
    `# syntax=docker/dockerfile:1.7@sha256:a57df69d…`. A bare tag is resolved against Docker Hub
    on every build.

- **Language and tool setups work from `booth exec`.** `booth exec -- <cmd>` runs with no shell,
  so it never reads `/etc/profile.d`. Many setups put their `PATH` entries and variables only
  there, as homebrew and rust once did. `julia`, `ruby`, `gem`, `conda` and `go install`ed tools
  such as `gopls` were "command not found", and `JAVA_HOME`, `GOPATH`, `DOTNET_ROOT` and `CC` were
  unset. These templates now repeat their profile's exports as image `env` lines: `clang`, `gcc`,
  `cmake`, `conda` (and `python+conda`), `deno`, `dotnet`, `csharp`, `flutter`, `go`, `gradle`
  (and `java+gradle`), `java`, `java+maven`, `java+ant`, `julia`, `make`, `ruby`, `sbt`,
  `selenium`, `playwright`, `puppeteer`, `cypress`, `floci`, `helix`, `neovim`, `wails` and
  `python`. In practice:
  - Playwright, Puppeteer and Cypress find their preinstalled browsers.
  - `aws` in a floci booth talks to floci instead of real AWS.
  - The default `EDITOR` is `nvim` when `neovim` is selected.
  - A Boothfile written by hand with a bare `setup <name>` does not get these lines; add them
    yourself, or regenerate it with `booth config`.
  - A new catalog guard (`test137`) fails when a setup's profile exports something its template
    does not put on the image env. The exceptions are listed in
    `tests/config/catalog/profile-only-exports.txt`, each with its reason: services, desktops, and
    values computed per shell.

- **`rust+sccache`: share compiled crates across every Rust project.** Each project used to
  rebuild its whole dependency tree into its own `target/`. The new opt-in extension installs
  sccache (0.17.0 by default) and makes it cargo's `RUSTC_WRAPPER`, with the host's
  `~/.cache/sccache` as the cache, so a crate compiled in one booth is a cache hit in the next.
  Your own crates still compile incrementally; dependencies are what gets cached. The cache folder
  is a writable host mount, so it asks for consent the way `cargo-cache` does, and booth creates
  it when it is missing (see `:create` below). If the cache still is not mounted, the first
  compile warns that nothing is shared. Select it as `--select rust+sccache`;
  `sccache --show-stats` shows the hits.

- **`:create` on a bind mount makes a missing host folder instead of skipping the mount.** booth
  skips a `-v` whose host path does not exist, which is right for per-platform credential paths
  and wrong for a host cache that simply has not been made yet: `rust+cargo-cache` quietly did
  nothing on a machine without `~/.cargo/registry`. Add the booth-only option `create`
  (`-v ~/.cache/x:/dst:create`, or `:ro,create`) and booth creates the folder (mode 700) before
  starting; the option never reaches Docker, and `--dryrun` creates nothing. `rust+sccache` and
  `rust+cargo-cache` now use it.

- **Catalog version-pin sweep to n-1.** Defaults now sit on the release just before the newest
  stable one; pins already at or below n-1 are unchanged. Each new version was checked against its
  real download source. `gcc`, `go`, `mermaid`, `bluej`, and `mvn` were also installed for real.
  Bumped: `go` 1.26.8→1.27.1, `gcc` 14→15, `java+maven` 3.9.12→3.9.16, `conda` Python 3.13→3.14,
  `n8n` 2.41.5→2.42.5, `n8n+search` SearXNG 2026.9.30-a9d990033→2026.10.9-9f042d2f6, `penpot`
  2.18.1→2.18.2, `protobuf+java` protoc-gen-grpc-java 1.84.0→1.84.1, `appwrite-server`
  1.9.6→1.9.7 (latest of 1.x; 2.x is a separate decision), and `bluej` 5.3.0→6.0.0.
  `n8n+sandbox` stays at 1.3.4, the version n8n 2.42.5's own installer pairs with it. JDK stays
  on 25, the newest LTS.
  - **Fix: `mermaid` installs again.** The default `11.17.2` exists for the `mermaid` library but
    not for `@mermaid-js/mermaid-cli`, which the setup installs from the same version. The npm
    step failed. The default is now `11.17.0`, which exists for both packages.
  - **Fix: `mmdc` renders as the booth user.** Puppeteer downloaded its browser into root's
    `~/.cache` during the image build, where the booth user's `mmdc` never looks. Chrome's system
    libraries (`libnspr4` and others) were also missing. The browser now goes to
    `/opt/mermaid/puppeteer`, and only the headless shell is fetched, not a full Chrome as well.
    Its libraries are installed from the shell's own `deb.deps` through `apt--install.sh`, so the
    apt snapshot pin applies. An `mmdc` wrapper points puppeteer there and runs Chrome with
    `--no-sandbox`, which a container needs. A `-p` config of your own replaces it, so add
    `"args": ["--no-sandbox"]` to that config.
  - **Fix: Maven's two pins agree.** The template defaulted to 3.9.12 while `mvn--setup.sh` fell
    back to 3.9.11. Both are now 3.9.16.
  - **`bluej` installs 6.x.** BlueJ 6 ships per-arch `.deb`s on GitHub releases instead of
    bluej.org. The setup picks the right source by version: 6.x on GitHub, 5.4.x per-arch on
    bluej.org, and older versions as one `.deb`.

- **Fresh is now in the catalog: `setup fresh` and a `fresh` tool template.** The script installs the official static musl release (the `fresh` binary, its install receipt, and icons) under `/opt/fresh-editor` for amd64 and arm64, and links `fresh` onto `PATH`. `--version X.Y.Z|latest` (fallback 0.5.2), checked against the release `.sha256`. Select `fresh` or `fresh:0.5.2`. `fresh+config-shared` bind-mounts `~/.config/fresh/` from `.booth/shared`. `fresh --cmd grammar list` and `fresh --cmd config show` are the checks that the editor runs.

- **Fresh starts on the `terminal` theme, so it uses the terminal's own colors.** `fresh+theme` is selected with `fresh` and writes `theme` in `~/.config/fresh/config.json` at container start, leaving every other key alone. The default is `terminal`. Pick another built-in with `fresh+theme:dracula` (`dark`, `gruvbox`, `high-contrast`, `light`, `nord`, `nostalgia`, `solarized-dark`, `tokyo-night`). The selected theme is written again on the next start. `fresh~theme` leaves the theme to the user: the base image still starts Fresh on `terminal`, and a theme picked inside Fresh is kept.

- **Wrapper `0.16.0` — `booth` on `PATH` finds the project itself, and every command works from
  a subfolder.** A wrapper with no lock beside it — the shell-config central copy, or one
  installed by a package manager such as Homebrew — walks up from the current folder to the
  project's `./booth` and hands off to it. Commands that take `--code` (a run, `start`, `shell`,
  `exec`, `logs`, `build`, `emit-dockerfile`) get the project root that way; the rest run from
  the project root, as if typed there.
  - **Fixed:** from a project subfolder, the shell function appended `--code` to every command,
    so `config`, `list`, `stop`, `restart`, `remove`, `template`, `expose`, `message` and
    `home-volume-list` failed with `unknown flag: --code` / `flag provided but not defined`. It
    also put `--code` after a trailing `-- cmd`. The `booth()` function is now a single call to
    the central wrapper; re-run `booth shell-config install` to replace the old one.
  - Run from a project, a foreign wrapper's `install` / `update` now goes to the project's
    `./booth` instead of copying itself over it.
  - A Homebrew-installed wrapper declines `shell-config install` and, outside a project, refuses
    `uninstall` in favour of `brew uninstall codingbooth`. Plan: [HOMEBREW.md](HOMEBREW.md).

- **Fix: public LXQt and Wayland desktops require sign-in.** Previously,
  `--public` supplied a password that neither desktop enforced. Both variants
  now use the Console's `coder` login before serving the desktop, its WebSocket,
  or its control API. Their wrapped noVNC services and VNC backends listen only
  on container loopback. Restarting revokes the previous session; a password
  of `none` is treated as a password. Private booths remain password-free.
  Rebuild the base and affected desktop images and recreate existing booths
  to pick up this fix; updating the CLI alone does not change a running image.

- **Native booth tools:** `booth cp`, `inspect`, `stats`, `top`, `diff`, and `wait`
  resolve a managed booth and invoke its owning engine. `cp` transfers files outside
  the shared project using `:PATH` or `NAME:PATH`; Docker/Podman also support stopped
  booths and tar streams. Apple supports ordinary copies while running, inspection,
  and statistics; unsupported commands fail clearly. See [Booth tools](BOOTH_TOOLS.md).

- **Lifecycle commands accept `--engine`.** It overrides config and `CB_ENGINE`,
  including `shell`/`exec --run` creation and home-volume commands. Start, stop,
  restart, and remove now also parse flags after positional names.

- **JSON for automation:** `booth list --json` and `booth expose list --json` return
  structured output, with empty arrays for empty results.

- **Mount owner and mode.** Templates can list `[[owner-permission]]` entries.
  `booth config` writes them to `.booth/owner-permission.yaml`. On startup,
  `booth-entry` applies each entry to that mount point: a directory entry sets
  the owner and mode on the directory and every directory under it. A path that
  is not a mount point is left alone. `python+pip-cache` sets `/opt/pip-cache`
  to `coder:coder` mode `1777`, so a root-owned `http-v2` left by the image
  build does not block `coder` from storing downloads. This reader ships in the
  base image, so an existing base image ignores the file until that image is rebuilt.

- **Shared package-download caches.** `go+mod-cache`, `nodejs+npm-cache`, `nodejs+pnpm-cache`,
  `python+pip-cache`, `python+uv-cache`, and `java+gradle-cache` mount one machine-wide named
  volume per tool (`booth-cache-gomod`, and so on). Every booth on the machine reuses the same
  downloads. The volumes hold download caches and content-addressed stores, not `node_modules`,
  virtualenvs, or build output. Booth creates a missing volume labelled `cb.volume=cache`.
  List them with `docker volume ls --filter label=cb.volume=cache` and reset one with
  `docker volume rm booth-cache-gomod`. `java+m2` and `rust+cargo-cache` still bind-mount the
  host's own folders. The `*-install` extensions still bake dependencies into the image; these
  volumes are used when a tool downloads at run time.

- **Fix: single Cache and Shared files survive rename-based saves.** A file under `.booth/cache/`
  or `.booth/shared/` (outside a `.mount-this` folder) was bind-mounted at its path, and a mounted
  file cannot be replaced, so a tool that saves by writing a new file and renaming it lost every
  save with `EBUSY`. zsh's history (`tools/shell-history`) failed that way, as do GLib apps such
  as xfconf (`xfce+keyboard-shortcuts-shared`) and readline's full rewrite. The file is now mounted
  under `/var/lib/codingbooth/file-sync/`, copied into place at start, and copied back by
  `booth--file-sync` every 2 seconds and at a clean stop or the end of a one-shot command; a host
  edit made while the booth runs is brought in. A hard kill loses at most the last 2 seconds.
  Needs the rebuilt base image; an older image gets the direct mount as before.

- **Overlapping Cache and Shared paths are now caught.** A container path in both `.booth/cache/`
  and `.booth/shared/` refuses to start with a message naming both, instead of Docker's
  "Duplicate mount point". One inside the other — e.g. `google-chrome+profile-cache` with
  `+bookmarks-shared`, which sends `Default/` (cookies, saved logins) to git — starts with a
  one-line notice saying which part goes to git. `booth config` prints the same notice for the
  selection.

- **Service data volumes are per booth — breaking for existing data.** The postgresql, mysql,
  mongodb, redis, kafka, rabbitmq, floci and penpot templates used one machine-wide volume each
  (`booth-pgdata`, …), so every project on the machine shared one database, and two booths running
  at once opened the same data directory. They now mount `booth-pgdata-{name}` (and so on):
  `{name}` in a run-args volume source is replaced with the booth's name when the booth starts.
  The default booth name is the folder name, so each project — each clone, each worktree — gets
  its own, and a second booth of the same folder (`--name`, or the automatic `<project>-<port>`)
  gets its own too instead of opening the first one's database. `{project}` (the folder name) also
  works, for a volume all booths of a folder share. Booth creates the volume labelled
  `cb.project=<project>` and `cb.booth=<name>`, and `build/clean-examples.sh` now removes example
  data volumes.
  - **A second booth starts empty.** When the default booth already has data, its first start
    prints the command to copy it. Data follows the name: a renamed booth gets a new volume.
  - **Existing data is not moved.** It stays in `booth-pgdata`. The first start that creates the
    new volume while the old one exists prints a notice with both ways to keep it: mount the old
    volume (`booth config --add-mount booth-pgdata:/var/lib/postgresql`) or copy it across.
  - Re-run `booth config` in a project to pick up the new name; a `config.toml` written before
    keeps the old shared volume until then.

- **`booth config --mount` can replace a template's mount.** A `--volume` on the same container
  path as a template's `-v` now replaces it, instead of adding a duplicate mount point Docker
  refuses; `--remove-mount` brings the template's back. This is how a project swaps a template's
  data volume for its own.

- **Fix: `booth config --set` no longer writes a key twice.** `--set` on a key `config.toml` writes
  from its own field (`run-args`, `cmds`, `build-args`, `sudo`, `vm-*`) used to add a second line
  for that key — invalid TOML, so the booth refused to start. It now merges: `--set run-args=<token>`
  appends to the one `run-args` list, `--set cmds=…` replaces the command, the scalars overwrite.

- **Fix: `--writable-booth` no longer drops `.booth/cache/` and `.booth/shared/`.** Both were
  mounted only on the read-only `.booth/` path, so `--writable-booth` (or `writable-booth = true`)
  silently started a booth without them — and skipped the check that the cache is gitignored.
  They are now mounted either way.

- **Browsers can start with the team's bookmarks: `google-chrome+bookmarks-seed` and
  `firefox+bookmarks-seed`.** Each writes a sample bookmark bar to `.booth/shared-seed/` — Chrome's
  `Bookmarks` JSON, and for Firefox a fixed `booth.default` profile that imports a `bookmarks.html`
  once — for the team to edit and commit. A browser gets it only while it has no bookmarks yet.
  The Firefox one sets `MOZ_LEGACY_PROFILES=1` so Firefox uses that profile, and does not work
  together with `firefox+managed-policies` (see `docs/BOOTH_SHARED.md`).
  `browser-shared-example` now starts both browsers with them.

- **Cache and Shared paths can start with content.** `.booth/cache-seed/` and `.booth/shared-seed/`
  hold seeds in the Cache layout (container-root paths; a `.mount-this` folder is copied whole).
  At start, and when `booth config` writes, booth copies a seed into `.booth/cache/` or
  `.booth/shared/` while that path is missing or empty — never over content — instead of
  creating it empty. Both seed folders are committed, so a fresh clone's Cache starts with the
  content too. Templates ship seeds with `[files.cache-seed]` / `[files.shared-seed]` or
  `cache-seed/` / `shared-seed/` folders; a project can also write them by hand.

- **Fix: a template's Cache paths now work on a fresh clone.** `booth config` recorded a template's
  `shared-files` / `shared-dirs` in `config.toml` but not its `cache-files` / `cache-dirs`, and
  only created those paths in `.booth/cache/` — which is gitignored. A teammate's clone therefore
  had no such path, nothing was mounted there, and what the booth wrote (shell history, a tool's
  state) was lost when the booth was removed, until someone re-ran `booth config`. They are now
  recorded too, and a start re-creates them. Re-run `booth config` in a project to record them.

- **Fix: a deselected template's Cache and Shared paths leave `config.toml`.** A reconfigure read
  every recorded path back as if the user had set it, so deselecting, say, `+settings-shared`
  kept its mount for good. Paths a template declares now come only from the selection; paths no
  template declares (your own) are still carried over.

- **Fix: code-server no longer overwrites a shared or cached `settings.json`.** `start-codeserver`
  rewrote `settings.json` with its defaults on every launch. Under `+settings-shared` that file is
  `.booth/shared/…/settings.json`, so each start replaced the team's committed settings on the
  host; under `+settings-cache` it reset the user's own. The defaults now go only into a missing or
  empty file.

- **New doc: [In and Out of the Booth](IN-OUT.md)** — every way to put files into a booth, or
  connect it to something, outside `/home/coder/code`.

- **Rust works from `booth exec`, and the toolchain is no longer read-only.** Two things made
  Rust booths hard to use for anything beyond an interactive shell:
  - *`booth exec` could not run cargo.* The rust setup set `RUSTUP_HOME` and the cargo `PATH`
    only in `/etc/profile.d`, which `booth exec` never reads (it runs the command without a
    shell). `booth exec -- cargo build` failed with "rustup could not choose a version of cargo
    to run", and rustfmt, clippy and every `cargo install`ed tool were "not found" — so a
    Justfile recipe had to wrap each line in `bash -lc`. The `rust` template now sets both on the
    image environment, the same fix Homebrew got.
  - *Nothing could be added to the toolchain at run time.* `/opt/rust/rustup` was read-only for
    the booth user, so `rustup target add`, `rustup component add` and — worse — any project with
    a `rust-toolchain.toml` pin failed with "could not create temp file ... Permission denied";
    with a pin, even `cargo --version` failed. It is writable now.
  - rust-analyzer and rust-src are installed. The template already said "includes rust-analyzer";
    the binary was only a rustup proxy that failed with "Unknown binary".

- **New Rust extensions.**
  - `rust+toolchain-file` (auto-selected) installs the toolchain a project pins in
    `rust-toolchain.toml` — with the targets and components it lists — into the image at build
    time. Without it the first `cargo` in every fresh booth stops for ~10 s to download the pin.
    It copies only that file into the build, never the whole project, so editing source does not
    rebuild the step. A project without the file is unaffected.
  - `rust+targets:"wasm32-unknown-unknown"` and `rust+components:"llvm-tools"` add rustup targets
    and components to the default toolchain (`install rustup target|component …`).
  - `rust+registry-cache` (auto-selected) keeps `~/.cargo/registry` and `~/.cargo/git` in the
    project's `.booth/cache/`, so a fresh booth does not download every crate again.
  - `rust+gui-deps` installs the system libraries Rust GUI crates link to (winit, egui/eframe,
    wgpu, iced, bevy, slint): X11, Wayland, xkbcommon, GL/EGL, Vulkan, fontconfig, GTK 3, ALSA,
    udev.

- **`rust+cargo-cache` is no longer auto-selected.** It bind-mounts the host's
  `~/.cargo/registry` writable, which booth treats as a way out of the container: every Rust
  booth asked for consent before starting, and a non-interactive start (`booth exec --run`, CI)
  refused outright. `registry-cache` replaces it as the default. Select `rust+cargo-cache` to
  keep sharing the host's cache. A booth regenerated with `booth config` drops the host mount
  unless the selection names it.

- **A `.booth/cache/` entry no longer clashes with a `run-args` mount of the same path.** Docker
  refuses a duplicate mount point, so a booth with both did not start. The explicit `run-args`
  mount now wins and the cache entry is skipped with a notice. (Selecting `rust+cargo-cache`
  with the auto-selected `registry-cache` is how you would hit it.) The same applies to
  `.booth/shared/`.

- **`rust+cargo-build` fetches for real.** It copied only the root `Cargo.toml` into a scratch
  folder, so `cargo fetch` failed for a workspace (no member manifests) and for a single crate
  (no `src/`), and it ran as root, filling `/root/.cargo`, which the booth user cannot read. It
  now fetches in the mounted project into the booth user's `~/.cargo/registry`. Pair it as
  `rust+cargo-build~registry-cache`: the cache would otherwise mount over what it baked in.

- **`booth just-init` — a starter Justfile whose recipes run in the booth.** It defines
  `{{run-in-booth}}` and `{{run-on-host}}`. On the host, a `{{run-in-booth}}` line runs through
  `./booth exec --run --`, starting the booth if it is not running; inside the booth it runs as
  is. A `{{run-on-host}}` line is refused inside the booth. So `just test` works from either
  side. An existing Justfile is backed up to `Justfile.bak` first, after asking (`--yes` skips
  the question).
  - New projects get the starter without asking. `booth config` writes it on a project's first
    configure (no `.booth/Boothfile` or `.booth/config.toml` yet), and `booth create` ends with
    `just-init`. Neither ever replaces a Justfile the project already has.
  - Every example's Justfile now uses the two variables.
  - The file: [`docs/just/Justfile`](https://github.com/NawaMan/CodingBooth/blob/main/docs/just/Justfile).

- **Wrapper `0.15.3` — `booth create <dir>` adds the starter Justfile.** After installing, it runs
  `booth just-init` in `<dir>`. A pinned binary older than that command is skipped, and the
  create still succeeds.

- **EnvFolio is in every booth.** [EnvFolio](https://github.com/NawaMan/EnvFolio) keeps texts and
  GPG-encrypted secrets in a `pass` store and loads them into a command or a shell as environment
  variables (`envfolio exec --secrets <entry> -- <cmd>`; secrets only with `--secrets`). The base
  image installs it with `pass`, checksum-verified, and the login welcome lists it. Select
  `tools/envfolio` to pin a version, and `+store-cache` to keep the store and its GPG key in
  `.booth/cache/` across container restarts. The image and the template pin EnvFolio 0.3.0 (not
  `latest`), which makes its store private (`700`) and walks `store init` / `export` / `import`
  through what they need. With `+store-cache` the store is `~/.local/share/envfolio/store`
  (`ENVFOLIO_STORE_DIR`): the cached folder is its parent, so `envfolio store init` and
  `store restore` create it there.

- **A cache or shared dir can be created with a mode.** A `cache-dirs` / `shared-dirs` entry may end
  in an octal mode — `"home/coder/.gnupg:0700"` — in a template or in `config.toml`. The folder is
  created with that mode, so a tool that refuses a folder others can read (gpg warned
  `unsafe permissions on homedir` on every call) works from the cache. A folder that already exists
  keeps its mode; an invalid suffix fails the template load.

- **Wrapper `0.15.2` — every install writes `.booth/.gitignore`.** Installing a pinned version
  that was already in the shared cache (`install <version>`, `update <version>`,
  `create <dir> <version>`) took an early "already up-to-date" return that came before the
  `.gitignore` was written, so a fresh project got its lock but no `.gitignore` — and
  `.booth/cache/` stayed unignored until the first `booth config`. The download's temp files now
  go under `$TMPDIR` (falling back to `/tmp`) instead of a hard-coded `/tmp`.

- **Wrapper `0.15.1` — a `--cache=local` project runs the binary its lock names.** The binary in
  `.booth/tools/` has the same file name for every version and still matched its own checksum, so
  after a `git pull` bumped the lock the wrapper kept running the old one. It now writes
  `.booth/tools/codingbooth-version` beside the binary and re-downloads when that does not match
  the lock (an existing local install re-downloads once). The wrapper also looks for the binary
  only where the lock's `cache=` says, and `install` / `update` without `--cache` keep the
  project's mode — a plain `update` used to switch a local project to the shared cache. With
  `--cache`, `install` on an installed project now switches to that mode at the locked version,
  instead of stopping at "already installed"; the binary in the old location is kept.

- **Wrapper: smaller fixes.** `uninstall` no longer suggests `tools-cache clean`, which cannot run
  once the lock is gone; it names `uninstall --all-shared-binary -y` instead. Installing `latest`
  downloads the binary from the release it resolved, so a release published mid-install can no
  longer land under the previous version's cache folder. `install --cache` with no value is a usage
  error instead of `Error on line N`.

- **The nested-booth guard now catches `./booth --<flag> …` too.** Inside a booth container the
  wrapper refuses to start another booth unless `BOOTH_IN_BOOTH=true` and a distinct `--port` are
  given — but it only checked bare `./booth` and `./booth run`. The binary treats a leading flag
  (`./booth --variant x`) as a run as well, and that form went straight through and started
  building. Every leading flag except `-h`/`--help` is now checked.

- **A lock file without a `version=` line reports itself instead of exiting silently.** The wrapper
  exited 1 with no output, before its own "Invalid lock file: missing version" message could print.

- **A project template is one file, and the config TUI can apply a recipe.**
  `.booth/templates/<name>.toml` is the whole template. A directory there is an error, and
  `meta.toml` is not read: every project template lists under **This project**. `display-name`
  falls back to the filename, and `primary` defaults to `true`. An extension is
  `.booth/templates/<template>--<ext>--extension.toml`, selected as `<template>+<ext>`. A `#`
  outside quotes in a recipe, or in any `--select` text, is a comment through the end of the
  line. The config TUI adds a **Recipes** tab when `.booth/recipes/` has a top-level `*.recipe`.
  Enter applies that recipe onto the template checkboxes, and a save keeps `@name` while those
  checkboxes still match. A recipe does not contain another recipe. `booth config --web` has no
  Recipes tab.

- **The generated `.booth/.gitignore` now ignores profile env files (`.*--env`).** Booth already
  refused to start a profile whose `.<name>--env` git would commit, but the `.gitignore` that
  `booth install` and `booth config` write only covered `.env`, so the first `--profile` run
  failed until you added the rule by hand. Both writers now carry it; the next `booth config`
  adds it to an existing project.

- **`setup bash` and source-built `setup make` no longer stall when GNU's servers are down.** Both
  now try `ftp.gnu.org`, then `ftpmirror.gnu.org`, then `mirrors.kernel.org/gnu`, with a 15-second
  connect timeout. Before, an unreachable GNU host cost about 28 minutes of retries before the
  build failed.

- **The Android emulator starts from its desktop icon, and with KVM by default.** The first click
  failed with `cb-android-emulator: line 163: …/.android/avd/booth.avd/.cb-recipe: No such file or
  directory`. A desktop session sets `XDG_CONFIG_HOME`, and `avdmanager` then put the AVD under
  `~/.config/.android`, where the launcher's own edits never landed and the emulator never looks.
  The launcher, the SDK's command wrappers and its login profile now pin `ANDROID_USER_HOME` to
  `~/.android` (one you set yourself still wins). That is also the directory the `avd-cache`
  extension keeps, so a device built from the icon is cached again. If `avdmanager` still puts
  the AVD somewhere else, the launcher now says where it expected it. The `kvm` extension is
  selected along with `android-sdk`: without `/dev/kvm` the emulator only runs in slow software
  emulation. It costs nothing elsewhere. `/dev/kvm` needs no security consent, and a host without
  it drops the device at start, so the booth still runs. Leave it out with `android-sdk~kvm`. The
  image build also no longer leaves a root-owned `/tmp/android-unknown` behind, and the AVD no
  longer names the `swiftshader_indirect` GPU mode, which emulator 37 rejects (it falls back to
  `auto`, a software renderer, as it now does by default). Needs an image built from this version.

- **A booth web app opens in one clean window.** Three things got in the way when you clicked a
  web app's desktop icon (Markdown Viewer, Excalidraw, n8n, …). On the first click, the Markdown
  Viewer opened **two** windows: `start-viewmd` let viewmd open a browser of its own, beside the
  window the icon opens. It now passes `--server-only`. None of the other web-app starters did
  this. Under **i3** and **sway**, every web app's window floated over the tiles and covered the
  dock. Chrome gives an `--app` window the pop-up role, which these desktops float; such a window
  now tiles like any other app. And every Chrome window showed "You are using an unsupported
  command-line flag: --no-sandbox". A booth needs that flag, so a managed Chrome policy
  (`CommandLineFlagSecurityWarningsEnabled: false`) now hides the bar, for Google Chrome and for
  Chromium. Its only other effect is that Chrome's menu says the browser is managed. All three
  need a desktop image built from this version.

- **`--select excalidraw` builds again, and is now Excalidraw v0.18.1.** It had failed since the
  `nodejs` template's default moved to Node 24: Excalidraw declares `"node": "18.0.0 - 22.x.x"`
  and yarn refused to install. The setup now skips yarn's engine check (the app builds fine on
  Node 24) and builds v0.18.1, the patch release for the Mermaid XSS CVE-2025-54881.

- **`booth express --templates-path` no longer needs `--select`.** `express --variant xfce
  --templates-path templates` failed with "--templates-path and --apt-snapshot require --select".
  The path only says where to look for templates, so with nothing selected it is now simply unused,
  as `CB_TEMPLATES_PATH` already was. `--apt-snapshot` still requires `--select`: it asks for a
  build, and the prebuilt variant would quietly ignore it.

- **Apps with an XFCE desktop icon are on the Plank dock too.** Until now the dock held only the
  terminal, the file manager, the browsers and VS Code, so TeXstudio, GIMP, DBeaver, JupyterLab and
  every other app with a desktop icon were missing from it. The dock now takes every launcher in
  `/etc/skel/Desktop` — the list `cb-desktop-icon.sh` fills — after its defaults. Each app is
  offered once and the offered set is kept in `~/.config/plank/dock1/.cb-offered`, so an app added
  by a later rebuild joins an existing dock (persisted homes included) and one you removed stays
  off. The starter is now its own script, `variants/base/setups/cb-plank-start`.

- **A project's own setup can make itself selectable in `booth config`.** A `# cb-template:` line
  in the leading comment block of `.booth/setups/<name>--setup.sh` turns it into a template named
  `<name>`, listed under **This project** — no `template.toml` or `meta.toml` needed. Optional
  `cb-disc`, `cb-detail`, `cb-band`, `cb-requires`, `cb-tags` and `cb-param` lines fill in the rest;
  params reach the script positionally (`--select db-seed:full`). Until now the only way to use a
  project setup without making the Boothfile hand-written was a three-file local template. A
  `template.toml` of the same name still wins, with a warning. See
  [A setup that is its own template](BOOTH_CUSTOMIZATION.md#a-setup-that-is-its-own-template).

- **Bash is now in the catalog: `setup bash` and a `bash` tool template.** The script builds a GNU release from source and installs it beside the image login shell, as `bash-<major>.<minor>` (`bash-3.2` for the default 3.2.57). `/bin/bash` stays the booth's shell. This is for testing scripts the way macOS does: macOS still ships Bash 3.2 as `/bin/bash`, and that shell treats `"${array[@]}"` on an empty array as an error when `set -u` is on. `--version X.Y` or `X.Y.Z` (suggests also include 4.4.18, 5.2.37, and 5.3). Select `bash` or `bash:5.2.37`. The Boothfile arg is `GNU_BASH_VERSION`, because the image build shell is bash and that shell already owns the name `BASH_VERSION`. `bash+default` sets `USER_SHELL` to `/opt/bash/bash-<version>/bin/bash`, so the console and a bare `booth` session log in with that release. `booth -- <cmd>` still runs with `/bin/bash`. Try `examples/workspaces/bash-example`.

- **Notebook kernels for Deno, Lua and Scala, and six dead setups gone.** The kernels are
  `deno+kernel`, `lua+kernel` and `scala+kernel` (they bring in
  `notebook`, which the notebook variant already has, so nothing is installed twice there). The Lua
  and Scala kernels had never worked and now run cells offline: Lua started ILua's console instead
  of its kernel and died on a home with no Jupyter runtime dir; Scala took the project's
  `SCALA_VERSION` (Almond has no 3.9 kernel; it now uses `ALMOND_SCALA_VERSION`, default 3.3.7
  with Almond 0.14.5), registered where Jupyter does not look, and could not compile a cell.
  **Removed:** `setup bismuth`, `bismuth-default` and `bismuth-gaps`
  (shims since Krohnkite replaced Bismuth; use `setup krohnkite*`), `setup jetbrains-plugin` (use
  the `jetbrains-plugin-pkg` template, which bakes plugins into the image), `java-ijava-nb-kernel`
  (an exact copy of `java-nb-kernel`; use `java+kernel`), and `booth-message-code-extension`
  (replaced by the booth-message overlay in April). A Boothfile that still names one fails to
  build with "unknown setup".

- **`booth express` runs from arguments and leaves the project's `.booth` unread.**
  `--select` is compiled the same way `booth config` compiles it, into a directory express
  owns (a temp dir, or the user cache with `--daemon` or `--keep-alive`), and that directory
  is mounted at `/home/coder/code/.booth`. Profiles, `BOOTH_PROFILES`, and `.booth/.env` in
  the project are ignored. See [Express](BOOTH_RUN.md#express).

- **A Frameworks category, and VS Code extensions for tools.** `react`, `vue`, `angular`,
  `svelte`, `tailwind`, `spring-boot` and `django` are new top-level templates under
  **Frameworks** — editor support only for now, and none of them `require` a runtime, so React
  works beside `nodejs`, `bun` or `deno` alike, and Spring Boot beside `java` or `kotlin`. Tools
  gain a `vscode-ext` extension that auto-selects with them like the languages' do: `terraform`,
  `ansible`, `kubectl` and `helm` (Kubernetes), `dind` (Docker — `docker-compose` gets it through
  `dind`), `cmake`, `protobuf`, `buf`, `just`, `mermaid`, `plantuml`, `graphviz`, `mongodb` and
  `codex`. `dotnet` gets one too, the last language without it (desktop VS Code only, as
  `csharp`'s already was — the C# extension is not on Open VSX). Each installs from a new
  `<name>-code-extension` setup, which skips cleanly when the image has no editor, so it needs a
  base image built from this version. In `booth config`, Frameworks sits right after Languages.

- **The Popular list is bigger, and everything on it is settled.** 50 more templates are marked
  popular (`primary`), so `booth config` and `booth template list` show them without `--full`:
  the desktops and browsers the variants ship (`xfce`, `kde`, `lxqt`, `wayland`, `firefox`,
  `google-chrome`), the terminals and tiling (`alacritty`, `ghostty`, `kitty`, `i3`,
  `krohnkite`), the everyday languages (`gcc`, `clang`, `zig`, `php`, `ruby`, `swift`), the
  common tools (`make`, `build-essential`, `gh`, `fzf`, `direnv`, `zsh`, `ssh`, `nginx`,
  `apache`, `playwright`, `mkcert`, …), `postgresql`, `codex` and `cursor`. A popular template
  lists all of its extensions. The 13 popular items that were still experimental (0.x) —
  `alacritty`, `ghostty`, `i3`, `kitty`, `krohnkite`, `material-cursors`, `wayland`, `helix`,
  `posting`, `sql-studio` and the three `vm-*` settings — are now `cb-version`
  1.0.0, along with their extensions and the setups they emit.

- **Every catalog item now has its own version.** All 833 setups, installs, helpers, libs, asset
  directories, templates and extensions carry a hand-written semver `cb-version` (`# cb-version:`
  in scripts, `cb-version = "…"` in templates). It says what kind of change happened; a generated
  sha256 in the new `build/catalog-manifest.tsv` proves that something did. The release now refuses
  to ship an item that changed since the previous release without a bump, or a template whose
  params were removed or reordered without a breaking one (`build/check-catalog-versions.sh`, in
  `release-push` and CI). `booth template show` prints the version, and each GitHub release
  publishes `catalog-manifest.tsv`. Items older than two months start at 1.0.0; newer or
  experimental ones at 0.1.0. See [CATALOG_VERSIONING.md](CATALOG_VERSIONING.md).

- **The Console UI has six panes, every 2×2 layout, and + / − buttons.** Two more sessions
  (`/s5/`, `/s6/` on `10005`–`10006`; `11116`–`11117` for a `start-webconsole` console) and a
  `grid6` layout of three columns by two rows. The toolbar now covers every way to divide a 2×2
  grid — `right-main` and `bottom-main` join the six it had — and shows an **Other** button, drawn
  in the layout's shape, only while the layout has no button of its own. **+** and **−** beside
  Reload open and close a pane like `Ctrl+Alt+Enter` / `Ctrl+Alt+Shift+q`, and `Ctrl+Alt+1` … `6`
  reach every session. Layouts are columns first: in `quad` and `grid6` each column has its own
  top/bottom divider, and each preset remembers its divider positions. `.booth/console.json`
  accepts the new names and panes `"5"` and `"6"`. The toolbar's **Reload** no longer stops at a
  web tab showing an outside site, which used to leave the panes after it unreloaded. See
  [Console Layout](BOOTH_CONSOLE.md#layouts).

- **The Console UI's Keyboard Shortcut Hint is always on.** The toolbar pill that used to appear
  only in resize mode now always shows the main keys — the `Ctrl+Alt` ones, then the
  `Ctrl+Alt+Shift` ones, with the modifiers drawn as key caps — switches to what the keys do while
  a mode is on (a full pane, where the next pane opens), and opens the full shortcut table when
  clicked. That table, in CodingBooth Help, is grouped the same way and now ends with a picture of
  the home-row keys. New `Ctrl+Alt+=` equalizes: every pane in the layout the same size, so a
  dragged preset is even again. `Ctrl+Alt+r` (resize mode) is off for now; drag a divider to
  resize.

- **Reset a Console UI session.** Closing a pane only hides it; the new ⏻ in a terminal pane's
  header, or `Ctrl+Alt+Shift+x`, really ends it. After a confirmation it ends that pane's tmux
  session — its shell and whatever runs there — and the pane reconnects to a fresh shell. The
  booth's message API gains `POST /booth-messages/api/session-reset`, which ends only the six
  pane sessions, by exact name, and logs `console-session-reset` to the lifecycle log.

- **A broken `.booth/console.json` no longer breaks or empties the console.** A tab containing
  `</script>` or `<!--` used to end the page's embedded config early — losing it, and with `<!--`
  the page script after it. An unknown layout now falls back to the smallest preset that shows
  every pane given tabs instead of a lone pane; a layout name is matched without regard to case
  or spaces; a tab that is not an address is skipped instead of opening as a Google search; and
  every problem is named in a browser-console warning. A file with problems is never saved over,
  even with `console-spec`. With `console-spec`, a preset whose dividers were dragged is now saved
  as its whole tree, so the file reproduces the screen. See
  [When the File Is Wrong](BOOTH_CONSOLE.md#when-the-file-is-wrong).

- **Change or remove a booth's apt freeze from `booth config`.** A new booth is still frozen to
  today's Ubuntu archive snapshot, and later runs still keep that date. Now
  `--apt-snapshot <id>` sets a specific snapshot, `--apt-snapshot today` moves it to today, and
  `--apt-snapshot none` turns the freeze off. The TUI has the same choices in a new *Apt Snapshot*
  field on the Config tab. Turning the freeze off writes an empty `env APT_SNAPSHOT=` line, so a
  later `booth config` does not stamp it back. A typed id is checked first — format, a real date,
  and within the range Ubuntu has snapshots for — and a bad one is refused with the reason; the
  TUI keeps the field open to fix it rather than saving. `CB_APT_SNAPSHOT` is now checked the
  same way, by both `booth config` and `build/docker-build.sh`.

- **An apt snapshot older than the booth's image now fails with the fix.** apt cannot install a
  package that needs an exact version of one the image already has newer, and its error
  (`Depends: libc6 (= …3) but …4 is to be installed`) never said the date was the cause.
  `install apt` (and every setup that installs through it) now warns when the Boothfile's snapshot
  is older than the image's, and if the install fails, names the cause and prints
  `booth config --apt-snapshot <the image's snapshot>` (or `today`). Images record their snapshot
  as `CB_IMAGE_APT_SNAPSHOT`; ones built before this skip the check. `booth config` warns earlier,
  when the booth's image is already on this machine: the CLI prints the same fix, and the TUI's
  Apt Snapshot field shows the image and the snapshot it was built at, with a warning when the
  field's is older. It is a warning only — saving still goes ahead.

- **A local image build reuses the release's apt snapshot.** `build/docker-build.sh` now defaults
  to the snapshot the release workflow pinned in `apt-snapshot.txt`, rather than today, so
  rebuilding a release commit reproduces the archive that release was built against.
  `CB_APT_SNAPSHOT=<id|today>` still overrides it. See
  [REPRODUCIBILITY.md](REPRODUCIBILITY.md#apt--pin-the-snapshot-not-the-package).

- **`booth logs lifecycle`: what happened to a booth, kept after it is gone.** Starts, stop /
  restart / remove requests (from the host CLI or the overlay's buttons), `booth--shutdown` and
  `booth--restart` with their reason and caller, the idle monitor's prompts and timeout, the session
  timer, a console pane's `ttyd` dying, and the exit status (and signal) of a foreground booth —
  one line each, in `.booth/.tmp/lifecycle.log` on the host. That file now survives the
  `.booth/.tmp/` wipe on start and exit, so it reads the same with the booth stopped or removed.
  See [booth lifecycle](BOOTH_LIFECYCLE.md#the-lifecycle-log).

- **`booth logs` shows a booth's output and its service logs.** With no arguments it is
  `docker logs` (or `podman logs` / `container logs`) for the current folder's booth, with `-f`,
  `--tail`, `--since`, `--until` and `-t` passed through. Most services log to files in the booth's
  `/tmp`, which `docker logs` never sees, so `booth logs <service>` shows `/tmp/<service>.log` (or
  every `/tmp/<service>-*.log`), `booth logs --startup` shows the startup-hook log, and
  `booth logs --list` lists them all. Works on a stopped keep-alive booth too; stopping `-f` also
  stops the `tail` inside the booth. See [booth lifecycle](BOOTH_LIFECYCLE.md#logs).

- **`booth config`'s hand-written dialog is calmer and clearer.** The red, all-caps
  "THESE FILES ARE HAND-WRITTEN" box is now an orange dialog that leads with the actual risk,
  lists why booth config could not read your edits back, and offers three numbered choices:
  **1** apply (keeps a `.bak`), **2** save the generated files as `.new` to compare (the
  default), **3** overwrite with no backup (type `overwrite`). Typing the word used to replace
  the files *with* a `.bak`; that is now choice 1, which takes no typing. The web UI matches.

- **Edits made outside `booth config` are now shown before you configure.** When the
  Boothfile or config.toml were edited elsewhere and booth config can read the edits back, the
  TUI and web UI open on a question that names each file with its last-modified time and lists
  each edit as the flag it became
  (`+ --set timezone=Asia/Bangkok`). OK accepts them; Cancel quits with nothing changed so you
  can review the files first. When only `.booth/.generated` disagrees, OK also rewrites it.
  `--no-tui` prints the same list.

- **`booth run` gives the booth user its foreground pty.** `docker run -t` allocates
  that pty while the container is still root, and the drop to the booth user used to
  keep it owned `root:tty` mode `0620`, so the user could write to it and could not
  open it by name. `gpg` pinentry then failed on `$GPG_TTY`, which broke
  `gpg --quick-generate-key` and `pass show`. `booth-entry` now `chown`s that
  `/dev/pts` device to the booth user after the uid remap and before any user
  process. The mode stays `0620`. A start with no terminal skips the `chown`, and
  a failed `chown` does not stop the container. (`booth shell` was never affected.)

- **The host-escape warning now says what each setting could do, and that it only matters for
  untrusted code.** It used to print the same "run commands on the host as root" paragraph for every
  reason, which overstated a writable data mount (`/run/media/...`), a `~/.m2` cache, or
  `--network=host`. Each reason now has its own line — root on the host for `--dind`, engine
  sockets, and `--privileged`-like run-args; host files for writable system paths; code as you for
  the home directory and its dotfiles; local services for `--network=host` — plus a link to its row
  in `docs/BOOTH_SECURITY.md`, and the warning ends "This only matters if the booth runs code you do
  not trust. If you trust what it runs, go ahead." What is detected has not changed.

- **`--dind-allowed` / `--privileged-allowed` still print the warning.** They skip the question
  (still command line only — no config key or env var), but the warning is printed with
  `Allowed by … — starting without asking.`, so an unattended launcher's log shows it.

- **Starting a booth again warns again.** A booth records these settings on its container
  (`cb.security-warning` label); `booth start`, `booth restart`, and `booth shell --run` /
  `booth exec --run` on a stopped booth print the warning without asking. Attaching to a running
  booth prints nothing, and `exec` keeps it on stderr.

- **The warning knows the engine.** Rootless Podman now also asks about writable mounts (home and
  dotfiles are code as you) and `--network=host`, but still not about `--dind` or
  `--privileged`-like run-args, which only reach your own account. VM-based engines (Docker Desktop
  on macOS, Windows, and Linux; Podman machine) say "root in the engine's VM", which shares your
  folders — and on Windows is the WSL 2 VM that also runs your other WSL distros. Apple container no
  longer asks about flags it rejects. New overview: `docs/BOOTH_ENGINES.md`.

- **New `booth print-security-warning [options]`.** Takes the same options and config as a run and
  prints the warning that run would show, without building, starting, or asking: exit `1` with the
  warning, or exit `0` with `No security warning.`

- **Homebrew formulae are on `PATH` for `booth exec`.** The homebrew setup only
  added Linuxbrew's bin directories through shell startup files, so a login shell
  found `bat` or `gum` and `booth exec -- bat` did not: exec runs the command with
  no shell and never reads those files. Selecting `homebrew` now puts
  `/home/linuxbrew/.linuxbrew/bin` and `sbin` on the image `PATH`. The profile
  script is `50-cb-homebrew--profile.sh`, so an interactive shell that only
  re-sources `*-cb-*` profiles still gets `brew shellenv`.

- **`--dind` and `--egress` stay unsupported on Apple container, and their tests say so.** Both are
  deferred (docs/CONTAINER_SUPPORT.md, "Not supported: --dind and --egress", with what a later
  design can build on). The suites pin `CB_ENGINE=docker`, so nothing changes in a normal run; a run
  made on purpose with `CB_ENGINE=apple` now *skips* the tests that need either — 11 under `tests/`
  through a new `sidecars_supported` guard in `tests/common--source.sh`, and the 8 examples whose
  `.booth/config.toml` sets `dind = true` / `egress = true`, which `run-example-tests.sh` detects by
  itself and reports as skipped.

- **Starting a kept booth warns when its image has been rebuilt since.** `booth start` (and
  `shell` / `exec --run` on a stopped booth) reuse the existing container, so a booth created
  before a Boothfile or setup change keeps running the old image — the change silently "doesn't
  work". It now compares the image the booth was created from with what its image name points to
  today, and warns with the fix (`booth remove --force --name <booth>`, then run `booth` again). On
  every engine; the Apple adapter's `inspect` now reports the image a container was created from.

- **Desktop booths on Apple container get 4 GB by themselves.** The desktop images now carry the
  label `com.codingbooth.vm-memory-min="4g"` (inherited by images built `FROM` them). On engine
  `apple` with no `vm-memory`, the booth's VM gets that minimum instead of Apple container's 1 GB;
  an explicit `vm-memory` still wins, and one below the minimum is kept with a warning. Any image
  can declare the label; Docker and Podman ignore it. The adapter's `image inspect` now exposes
  image labels (`.Config.Labels`). Needs the desktop images rebuilt.

- **`--vm-memory`, `--vm-cpus`, `--vm-shm-size`: size the booth's VM on Apple container.** Apple
  container runs each booth in its own VM with 1 GB and 4 CPUs by default; a desktop variant
  outgrows that (KDE ~700 MB idle), the VM thrashes and the booth stops responding. The new settings
  (also `vm-memory` / `vm-cpus` / `vm-shm-size` in `config.toml`, `CB_VM_*`, Config TUI fields) pass
  `--memory` / `--cpus` / `--shm-size` on engine `apple` only — Docker and Podman ignore them with a
  note. A desktop on `apple` without `vm-memory` warns. New template category **Booth VM (macOS)**
  (`--select vm-memory:8g/vm-cpus:6/vm-shm-size:2g`); templates can now set those keys, and a param
  can be `runtime = true` so it never becomes a Boothfile `arg` (and never rebuilds the image).

- **A `booth--expose` tunnel that cannot open says so once, and says why.** The host side retries
  every second and printed the same `Tunnel error` each time. It now prints it once (until it
  changes), and for `permission denied` on a host port below 1024 — a normal user may not listen
  on `localhost` there; macOS allows it only on every interface — adds a hint to expose to a port
  of 1024 or above, e.g. `booth--expose 8080 8080`.

- **Local image builds land in Apple container too.** `build/docker-build.sh` (and so
  `build/build-all.sh`) builds into Docker's image store, which Apple container cannot see — a booth
  on `--engine apple` then looked for the dev tag on Docker Hub and failed with `404`. After a
  local build it now copies the new tags into Apple container when that is installed and running
  (`CB_NO_APPLE_COPY=1` skips it); a failed copy only warns.

- **`build/build-all.sh base` no longer dies on macOS with `VARIANTS_TO_BUILD[@]: unbound
  variable`.** With only `base` asked for, the list of other variants is empty, and macOS's bash 3.2
  treats a loop over an empty array as unbound under `set -u`.

- **Apple container: the project folder is no longer empty in the booth.** Apple container drops a
  folder's mount when a file directly in it is mounted too, and CodingBooth mounts the project's
  `booth` wrapper read-only over the project folder — so on `--engine apple` every project with a
  wrapper got an empty `/home/coder/code`. The wrapper is now mounted there from a copy kept outside
  the project (`~/.cache/codingbooth/apple-wrappers/`), still read-only. Any other mount of that
  shape (e.g. a `-v` in `run-args`) gets a warning naming the file and the folder it would lose.
  Verified with `examples/workspaces/server-example`: its files are in the booth, `booth` and
  `.booth/` stay read-only, and its server answers from the Mac.

- **`booth build --push` works on Apple container.** The push ran `container push`, which does not
  exist; it is now `container image push`. Pulls and pushes against a registry on this machine
  (`localhost`, `127.0.0.1`) use plain HTTP, as Docker does — Apple container defaults to HTTPS
  and failed with `bad protocol version`. The failure hint now names the engine's own login
  (`container registry login`, `podman login`) instead of always `docker login`. Verified: a push
  to a local registry, then Docker ran the Apple-container-built image.

- **`--apple-low-ports`: ports below 1024 on Apple container.** Docker lets `coder` open `:80` and
  `:443`; Apple container does not, so `--public` (whose TLS proxy binds `:80`) and any app on a
  low port failed there. The new opt-in flag (also `apple-low-ports = true`,
  `CB_APPLE_LOW_PORTS=true`) hands `coder` only `NET_BIND_SERVICE` — no `--cap-add`, no kernel
  setting changed. `booth-entry` now starts `coder`'s processes through the new
  `booth--as-coder`, which is plain `runuser` unless the booth has the flag; `booth shell`/`exec`
  start their sessions the same way in a flagged booth. `--public` on Apple container without it
  warns. Ignored with a note on Docker and Podman. Needs a rebuilt base image. See
  `docs/CONTAINER_SUPPORT.md`.

- **Apple container engine (experimental).** `--engine apple` (or `CB_ENGINE=apple`, or
  `engine = "apple"` in `.booth/config.toml`) runs booths on Apple container, the macOS-native
  runtime, through its `container` CLI. That CLI is not Docker-compatible, so engine calls are
  translated in one place (`cli/src/pkg/docker/apple_engine.go`): `ps`/`inspect`/`port`/`volume ls`
  are answered in Go from its JSON, `restart` becomes stop + start, and `run` flags with no Apple
  equivalent (`--privileged`, `--device`, `--pid`, …) are refused with a clear message rather than
  dropped; `build` gets Docker's `--pull=<bool>` as Apple's bare `--pull` switch. `--dind` and
  `--egress` are refused up front. Verified by hand: an interactive foreground booth, a daemon booth
  with exec/list/stop/start/restart/remove, a one-shot command, and a Boothfile build
  (`examples/workspaces/empty-example`), plus `--persist-home`, `booth--expose`, `booth build`, an
  image pull and the `notebook` variant. With no engine chosen, `list`, `stop`, `start`, `restart`,
  `remove`, `prune`, `message` and `expose list` query every installed engine — Docker, Podman and
  Apple container — and act on whichever owns the booth; an Apple container whose service is not
  started is skipped without a warning. `host.docker.internal` resolves inside the booth: the CLI
  passes the network gateway (`BOOTH_HOST_GATEWAY`, also the value of `BOOTH_HOST_NAME` there) and
  `booth-entry` maps it in `/etc/hosts`; on images built before that, use `$BOOTH_HOST_NAME`.
  `--engine container` is not accepted — the engine is `apple`. See `docs/CONTAINER_SUPPORT.md`.

- **Apple container is the default engine when it is installed and running.** With no engine
  chosen, `booth` now picks `apple` first (its service must be up — `container system status`),
  then `docker`, then `podman`, and says so in one line (hidden by `--quiet`); `--engine docker`
  keeps a run on Docker. `--dind` and `--egress` runs skip Apple container, since it cannot start
  their sidecars. An installed but stopped Apple container is passed over. The test suites pin
  `CB_ENGINE=docker` so their results do not depend on what is installed.

- **`booth shell` and `booth exec` find a booth on any engine.** Like `stop` and `list`, with no
  engine chosen they look the booth up on every installed engine and run on the one that owns it,
  so `CB_ENGINE` is no longer needed to reach a Docker booth on a Mac where Apple container is the
  default (or a Podman one). A name on more than one engine is refused until `CB_ENGINE` picks.
  With `--run`, a missing booth is created on the default engine.

- **Engine validation runs before the egress defaults.** A run refused for its engine no longer
  leaves a `.booth/egress/` directory behind.

- **Helix is now in the catalog: `setup helix` and a `helix` tool template.** The script installs the official release tarball (the `hx` binary plus the runtime tree of grammars, queries, and themes) for amd64 and arm64, and a wrapper on `PATH` sets `HELIX_RUNTIME`. `--version YY.MM.P|latest` (fallback 25.07.1). Select `helix` or `helix:25.07.1`. `helix+config-shared` bind-mounts `~/.config/helix/` from `.booth/shared`. `hx --health` is the check that the runtime tree loaded. Try `examples/workspaces/helix-example` (`helix:25.07.1+config-shared`, Nord theme in the shared config).

- **n8n is now in the catalog: `setup n8n` and an `n8n` tool template.** npm installs the pinned 2.x release (default 2.41.5) onto the catalog Node.js, which n8n 2.x requires at version 24 or newer and which the template selects. Workflows stay in SQLite under `~/.n8n`. Code nodes run both JavaScript and Python. npm does not ship n8n's Python task runner (upstream puts it only in the `n8nio/runners` image, and it is not on PyPI), so the setup builds it from the same `n8n@<version>` tag with its locked dependencies on the system `python3`, and n8n starts it in internal mode — no Docker sidecar and no `--dind`. The default Python sandbox still applies: stdlib imports such as `import sys` are refused unless `N8N_RUNNERS_STDLIB_ALLOW` lists them. `+sandbox` gives the n8n Assistant and Agents their code sandbox: n8n's own sandbox service (API, privileged Docker-in-Docker runner, sandbox containers, version 1.3.4, the release n8n's installer pairs with 2.41.5) starts at boot on `127.0.0.1:21280`, and `start-n8n` picks up its URL and generated API key, so the Assistant's onboarding no longer asks for them. The service only runs on Docker, so `+sandbox` requires `dind` and `docker-compose`; booth asks before starting it unless given `--dind-allowed`. Keys live in `~/.n8n/sandbox` and survive with `+persist`. `start-n8n-sandbox` / `stop-n8n-sandbox` run it by hand. `+search` gives the Assistant web search: SearXNG (pinned to the dated build `2026.9.30-a9d990033`, where n8n's installer uses `:latest`) runs on the same DinD with its JSON API turned on, on `127.0.0.1:21281`, and `start-n8n` sets `N8N_INSTANCE_AI_SEARXNG_URL`. It also requires `dind` and `docker-compose`. Free engines can rate-limit; a Brave Search key in `.booth/.env` as `INSTANCE_AI_BRAVE_SEARCH_API_KEY` needs no service and takes priority. `start-n8n-search` / `stop-n8n-search` run it by hand. The server does not start or publish a port until you add `+autostart`, `+expose`, and `+persist` (the last keeps `~/.n8n` in `.booth/cache`, encryption key included). Default listen port is 21200; `n8n:2.41.5,5678` is the upstream port. The editor answers `http://localhost:21200/healthz`. Try `examples/workspaces/n8n-example` (`n8n+expose+autostart+persist+sandbox+search`).

- **Xonsh is now in the catalog: `setup xonsh` and a `xonsh` tool template.** `xonsh[full]` is installed into its own venv at `/opt/xonsh` so the shell's Python stays put. The template requires the catalog Python (3.11 or newer; a bare `setup xonsh` installs Python 3.13.15 when the interpreter is missing or older). `--version X.Y.Z|latest` (fallback 0.24.2). Select `xonsh` or `xonsh:0.24.2`. `xonsh+default` sets `USER_SHELL=/usr/local/bin/xonsh`, the same login-shell switch zsh uses. `xonsh -c 'print(2 + 2)'` runs without a TTY. Try `examples/workspaces/xonsh-example` (`xonsh:0.24.2+default`).

- **The booth Web UI has a browser-tab icon.** Every variant's tab (the Console and its sign-in page, and the wrapper in front of code-server, Jupyter, and the desktops) shows the CodingBooth mark from `docs/favicon.png`. A project replaces it with one file in `.booth/favicon/`: `favicon.svg`, or else `favicon.png`, or else `favicon.ico`. The icon is chosen when the container starts. See [Tab icon](BOOTH_UI_OVERLAY.md#tab-icon).

- **Every image CodingBooth builds now carries `cb.managed=true`, the same label convention every
  container it creates already has.** Prompted by wanting to scope `docker builder prune` to just
  this project's own cache — turns out that's not possible at all: confirmed directly, a build-cache
  prune's `--filter label=...` matches nothing, even for a label a real image was just built with
  (cache entries carry no per-project handle, unlike images or containers). What *is* achievable:
  `docker images`/`docker image prune --filter label=cb.managed=true` now works as a real, reliable
  answer to "every image CodingBooth built" — catalog variants (`build/docker-build.sh`'s shared
  `label_arg`, already used by all 3 of its build invocations) and every ad-hoc image a Boothfile
  compiles to (`ensure_docker_image.go`'s `buildLocalImage`, which also carries `cb.project` and
  `cb.variant` matching the container convention) alike. Before this, a scoped cleanup
  (`build/clean-examples.sh`) could only ever find images by guessing at a tag naming pattern, never
  by asking Docker directly. Verified against real builds through both paths: a catalog
  `./build/docker-build.sh notebook` and a real Boothfile compile both show `cb.managed=true` (plus
  `cb.variant`/`cb.version`, and `cb.project` for the latter) in `docker image inspect`'s labels;
  full Go suite and the `test86`/`test88`/`test93` catalog guards still pass.

- **Gleam is now in the catalog: `setup gleam`, a `gleam` language template, and a Wisp web
  example.** `gleam--setup.sh` installs the single static `gleam` binary (compiler, build tool,
  formatter and language server) from the GitHub release, SHA256-checked against the checksum
  published next to it, for amd64 and arm64. `--version X|latest` (fallback 1.18.1); `latest` never
  picks a release candidate, but `--version 1.19.0-rc2` works when asked for by name. Gleam compiles
  to Erlang, so the template `requires = ["erlang"]` (the OTP version stays a visible choice), and
  the script also runs `erlang--setup.sh` itself when `erl` is missing, so a bare `setup gleam` in a
  hand-written Boothfile still works. An auto-selected `vscode-ext` extension adds `gleam.gleam`
  (same id on Open VSX and the Marketplace). Select it with `booth config --select gleam` or
  `gleam:1.17.0`. New `examples/workspaces/gleam-example`: a Wisp + Mist service with HTML, JSON and
  POST routes plus a Roman numeral converter (`/roman/2026` → `MMXXVI`, `/roman/XIV` → `14`),
  and a second Gleam program, a CLI client (`just client XIV 1999`, default input `2026`) that sends
  its input to the server with `gleam_httpc` and prints the decoded answers. Exit codes: 1 for a
  rejected input, 2 for an unreachable server. Port 8000 is published as `+8000:8000`, so from the
  host it is booth port + 8000 (`booth--expose list` shows it). Router, Roman and client-formatting
  tests use `wisp/simulate`; the host test drives the server and the CLI in a real booth. Tested
  functionally, not by `--version`:
  `tests/complex/boothfile/test-boothfile-gleam` runs `gleam new`, `gleam run` and `gleam test`;
  `tests/config/init/test126-init-gleam.sh` covers the erlang dependency, its order and the pin.

- **`build-all.sh --no-cache`'s own prune step was pruning an empty, unrelated cache the whole time.**
  It ran `docker buildx prune --force --all`, which targets whichever builder is currently *active*
  via `docker buildx use` — but this project's local (non-push) builds go through plain `docker build`
  (`DOCKER_BUILDKIT=1`), which always uses the Docker Engine's own embedded "default" builder,
  tracked by `docker system df`'s Build Cache row. `BuildVariant`'s own `--push` path switches the
  active builder to `ci_builder` (a separate `docker-container` instance with its own, unrelated
  cache) and never switches back — so on any machine that has ever run a `--push` build,
  `docker buildx prune` silently prunes `ci_builder`'s empty cache forever after, every single
  `--no-cache` run reporting `"Build cache: X -> X"` with zero actual change (reproduced directly:
  confirmed `0B` reclaimed). Switched to `docker builder prune`, the long-standing classic-build
  alias that always targets the embedded default builder regardless of the active `buildx` context —
  the one this step actually needs. Verified directly against the real, affected cache: `288.8GB ->
  1.923GB` in one run, with `docker images`' own count and total size unchanged before/after,
  confirming the existing guarantee ("only ever removes cache, never images") still holds.

- **`notebook`/`codeserver`/`desktop-wayland` no longer silently drift to a newer package version on
  rebuild — but `ensure_fresh_image` will still report them "stale" every time, and that part is not
  fixed.** Traced `ensure_fresh_image--source.sh`'s "was stale — rebuilt" messages for `notebook`
  and `codeserver` back further than the apt-pinning gap that explained `desktop-wayland`: neither
  variant's build touches `apt-get` at all (checked every script either Dockerfile runs). The actual
  cause was `notebook--setup.sh` and `bash-nb-kernel--setup.sh` (shared by every variant, including
  the three that already had correct apt pinning) installing `pip`, `setuptools`, `wheel`,
  `jupyter_client`, `bash_kernel`, `ipykernel`, `jupyter_core`, `jupyter_server`,
  `jupyterlab_server`, and `jupyterlab` with `-U`/bare minimums and no exact pin — any one of these
  releasing a new version between two builds changes the image, the same risk `APT_SNAPSHOT`
  exists to close for apt. All nine now pin an exact version verified against PyPI. `desktop-wayland`
  separately gets the `ARG APT_SNAPSHOT` + `apt--install.sh` wiring `desktop-{kde,lxqt,xfce}` already
  had (its own `wayland--setup.sh` did a raw, unpinned `apt-get`) — the missing piece the original
  2026-09-14 apt-pinning pass (`4ec02354`) left out, seemingly by oversight rather than on purpose,
  since its own stated rationale for the three it did cover applies equally here.
  Verified the part that matters: rebuilt each variant three times back to back with zero source
  changes and diffed the *installed* package versions and `dpkg` state directly inside each
  resulting image (not just the image ID) — byte-for-byte identical every time, for both the pip-pinned
  variants and the apt-pinned one. That is the actual reproducibility guarantee (no silent drift to a
  version nobody chose), and it holds.
  What did **not** get fixed, and should not be read as fixed: the raw Docker image ID still differs
  on every rebuild for all three, even with zero drift in what's installed — confirmed `base` itself
  reliably produces the identical image ID across repeated plain rebuilds (true cache hit, nothing
  re-executes), while `notebook` and `desktop-wayland` do not, across three independent attempts
  each. Whatever makes a `RUN` step that installs something non-cache-stable here while `base`'s own
  apt-get is stable was not isolated with confidence in the time spent on this — candidates include
  pip/dpkg writing fresh file timestamps on every real execution of a cache-missed layer, but *why*
  that layer misses cache in the first place, when its command text and parent layer are unchanged,
  is still an open question. `ensure_fresh_image` is working as designed either way: it reports a
  real content difference, not a false positive, every time it fires — this change narrows what that
  difference actually is (timestamps/layer noise) rather than eliminating the report.

- **`test-boothfile-apt-snapshot` re-pinned: `20250601` predates this base's Ubuntu 26.04 entirely.**
  The fixture froze `APT_SNAPSHOT` to `20250601T000000Z` for determinism, exactly as intended — but
  `resolute` (26.04) didn't exist in Ubuntu's archive yet at that date (26.04's own release is well
  after June 2025). Verified live against `snapshot.ubuntu.com`: `resolute` 404s at `20250601`,
  200s at `20260901`; `resolute-updates` and `resolute-security` checked too, since a partial
  pocket failure can surface as the same "Service Unavailable" symptom. Same staleness pattern as
  the Swift/Julia/aider fixes just before this one — a fixture pinned before the Ubuntu 26.04
  migration, never revisited after it. Re-pinned to `20260901T000000Z`, comfortably past resolute's
  archive existing and still safely in the past for a deterministic pin. Verified: all 4 assertions
  pass twice in a row (19s cold, 8s warm); `test86`/`test88`/`test93` catalog guards still pass.
  With this, the full 155-test complex suite is green.

- **`test-desktop-overlay-browser`'s 2 real failures fixed — both the harness's, not the product's.**
  `noVNC_clipboard_clear_button` doesn't exist in noVNC 1.6.0's markup at all (checked
  `/usr/share/novnc/vnc.html` directly inside the built image; apt's `novnc` has clearly moved on
  since whoever wrote the check last verified it) — querying it threw `TypeError: Cannot read
  properties of null`, which aborted the heading test before its own `heading.click()` ever ran,
  which is why the *next* check ("clicking the heading opens Help") was failing too: not a second
  bug, a cascade from the first. The check tested nothing the product code depends on (grepped
  `booth-message-overlay.html` — it never references that id), so it's removed outright rather than
  patched to point at some other noVNC element. Separately, "label stays on one line" asserted
  `height < 20`, failing at `22.39` even though the label is `white-space: nowrap` — which *forbids*
  wrapping by spec regardless of height; the real single-line height for a 14px span under this
  environment's default sans-serif metrics is just over 20px on its own. Replaced the pixel guess
  with a direct check of the actual guarantee: the computed `white-space` is `nowrap`. Verified: the
  real test passes twice in a row post-fix (84s each, 49/49 — one fewer than before, since the dead
  check was deleted rather than patched); the two heading checks that depended on `heading.click()`
  actually running now both pass for the first time.

- **Julia re-pinned away from `1.11.3`: its `libopenlibm.so` needs an executable stack, which this
  base's glibc/kernel refuses to grant.** `readelf -lW` against the official tarball shows
  `1.11.3`'s `libopenlibm.so.4` with `GNU_STACK=RWE` (an executable-stack requirement); `1.12.7` and
  `1.13.0` (the current default) both ship `GNU_STACK=RW` and load fine — confirmed by downloading
  and inspecting all three directly rather than assuming the newer default was the fix. The only
  thing still asking for `1.11.3` was `tests/complex/boothfile/test-boothfile-julia`'s fixture
  Boothfile (`setup julia 1.11.3`, hardcoded independent of the template's own default) and its
  `.booth/setups/julia--setup.sh` copy, which had also drifted out of byte-identical sync with the
  real script (a pre-existing staleness this pass also caught and fixed). `1.11.3` dropped from
  `templates/languages/julia/template.toml`'s `suggests`; the fixture now pins `1.13.0`. Verified:
  the real test now passes (37s — a genuine Julia install and `julia --version` check); `test86`/
  `test88`/`test93` catalog guards still pass.

- **Swift's version pin fixed: `6.0.1`/`6.3.3` both 404 on this base's Ubuntu 26.04.** swift.org's
  `resolute` builds start at `6.4.0` (verified live against `download.swift.org`: anything older
  redirects to a 404) — already noted in this file's own Ubuntu 26.04 migration entry, but
  `templates/languages/swift/template.toml`'s `suggests` list still offered both dead versions, and
  `tests/complex/boothfile/test-boothfile-swift`'s fixture Boothfile still hardcoded `--version
  6.0.1`, so the one test that would have caught this was failing for the same reason it existed.
  `suggests` is now just `["6.4.0"]` — the only version confirmed to actually install on this base;
  the fixture now pins `6.4.0` too. Verified: the real test now passes (113s, a genuine Swift
  install and `swift --version` check, not a path/mock); all 8 catalog guards still pass.

- **Test logs moved into `tests/logs/`, matching the convention every other suite already follows.**
  `tests/config/run-all-tests.sh`'s `capture_file()` wrote each parallel test's `out--<name>.log`
  loose into `tests/config/` itself — ~100 of them, sitting next to the test code and the category
  folders, never cleaned up until someone remembered to run `clean-all.sh` by hand. They now go to
  `tests/logs/config/`, the same top-level `tests/logs/` every other suite already writes to
  (`run-automate-tests.sh`'s own `${suite}.log`, `tests/complex`'s `complex-booth-calls.log`).
  `clean-all.sh` was cleaning a target that had already moved once before (its `prj--*` glob matched
  nothing — `test-helpers--source.sh`'s own scratch moved out-of-tree to `$TMPDIR` well before this
  change) and is now pointed at both real current locations. `tests/unit/`'s 4 Go/Docker test
  runners had the identical anti-pattern (`run-go-unit-tests.log` etc., loose in `tests/unit/`) and
  got the identical fix. Verified: a real parallel-test run lands its logs in `tests/logs/config/`
  with `tests/config/` itself staying clean; a forced failure still traces end to end through the
  new location; `clean-all.sh` empties it; one of the `tests/unit/` runners confirmed writing to
  `tests/logs/` instead of its own directory.

- **CONFIG failures now name the category folder, not just the file.** Caught by the user running
  the real suite right after the category split: `${testname}` (used to prefix a failure, e.g.
  `catalog/test91-…`) was `basename "$0" .sh` — the bare file name only, which answered "which
  file?" but not "which of `tests/config`'s 5 category folders is it in?", the same gap the
  category split itself had just created one level up from the problem this prefix originally
  fixed. `test-helpers--source.sh` now also computes `test_label`, the test's path relative to
  `tests/` (`config/catalog/test91-…`), resolved against `$_repo_root` rather than a hardcoded
  depth — same approach as `tests/complex`'s `script_relative_path()` (`tests/common--source.sh`),
  which already got this right by never hardcoding a depth at all. `testname` itself is untouched
  (still bare — it names scratch/log files, where a `/` would be a bug, not an improvement) and so
  are the 9 files with their own local `assert-true` copy except for the one line that builds
  `FAIL_TESTS`. `run-all-tests.sh`'s own `Begin …`/`Retried …`/timing-line labels got the same fix
  for the same category-folder gap, now anchored to a new `TESTS_ROOT` one level above `SCRIPT_DIR`
  so every layer of output agrees on one `tests/`-relative label instead of two different ones
  (`run-all-tests.sh`'s lines were one level shorter, relative to `tests/config/` rather than
  `tests/`, until this pass caught the mismatch too). Verified: full 125-test suite still green
  afterward; a forced failure traced end to end through `Begin`, the live `Test N:` line (still
  bare — it's for someone already watching one test, not a suite-wide roundup), the
  `Failed tests:` block, the `Retried …` list, and the timing line, all now reading
  `config/catalog/test121-…` consistently.

- **`tests/complex/`'s 155 test directories split into 4 category subfolders.** Same
  organizational-only move as `tests/config/` below, adapted to a suite that was already one
  directory per test rather than flat files: `boothfile/` (117 — `test-boothfile-*`/`test-install-*`,
  a setup/install directive's own behavior in a real build, plus `test-claude-code-trust-stamp`, the
  end-to-end version of `tests/config`'s `test89`), `features/` (27 — a CLI/runtime feature via a
  real container: `.booth/home`, lifecycle, `--persist-home`, port behavior and the like),
  `security/` (6 — `--egress` and credential-mount isolation) and `desktop/` (5 — needs a real
  GUI/VNC/browser: i3, Krohnkite, sway, the Android emulator, the desktop overlay).
  `run-complex-tests.sh`'s discovery now scans those 4 named categories explicitly (not a bare
  wildcard — `tests/config/`'s reorg hit a pre-existing unrelated sibling directory that way, so
  this one didn't repeat it), and a bare test name (`./run-complex-tests.sh test-boothfile-kafka`)
  still resolves from any category without the caller naming one, so existing muscle memory and the
  "re-run just these" line both keep working. `--shard` is unaffected (still round-robin over the
  sorted, now category-qualified, list) — CI only ever asks for "shard N of 4", never a specific
  test by shard number, so a one-time shard-membership shift from the new sort key costs nothing.
  Every test script's `source .../common--source.sh` gained one `../` for the added nesting level
  (151 of 155 share one exact line, fixed in bulk; the other 4 use an equivalent `$SCRIPT_DIR` form);
  8 files with their own additional fixed-depth path (`REPO_ROOT`, `TEMPLATES_PATH`, a stderr log
  path) needed the same bump individually, caught by grepping for every `../../` pattern rather than
  assuming only the common case existed. `print_test_result` (`tests/common--source.sh`) needed no
  change at all — it already resolves a test's path via `git rev-parse --show-toplevel`, not a fixed
  offset, confirmed live in the verification run below. Stale path mentions in several setup-script
  comments and 3 skill docs (`test-add-complex`, `setup-work`, `work-finish`) were updated to match —
  `setup-work` also had 2 leftover flat `tests/config/test<NN>` mentions the earlier reorg's doc pass
  had missed, caught by re-sweeping the whole repo rather than trusting the first pass. Verified:
  every moved/edited file passes `bash -n`; `--list` reports exactly 155 across the 4 categories
  (117/27/6/5); the 4-way `--shard` partition is an exact, non-overlapping cover of the full list;
  bare-name and category-qualified lookup both resolve; every file touched by the path-depth fix
  was individually re-run and passed. The full 155-test suite was then run in the background:
  150/155 passed, and each of the 5 failures was chased down individually rather than assumed —
  none is a path/sourcing problem, every one reached a real build or a real running container first:
  `test-boothfile-aider` (a `pip BackendUnavailable: Cannot import 'setuptools.build_meta'` inside
  the build) and `test-boothfile-apt-snapshot` were already failing identically before this move, in
  this same session's earlier full run; `test-boothfile-julia` hits a host-kernel incompatibility
  (`cannot enable executable stack as shared object requires`) when the container actually runs
  `julia --version`; `test-boothfile-swift` hits a genuine 404 from swift.org for the pinned 6.0.1
  download; `test-desktop-overlay-browser` passed 46 of its 50 real, Chrome-DevTools-driven UI
  assertions, failing 4 on specific element layout/rendering (a `getBoundingClientRect` on a null
  element, an exact pixel height) — environment-specific rendering, not a path issue, and 46 passing
  assertions through a real browser automation flow is itself strong evidence the move didn't break
  anything structural.

- **`tests/config/`'s 125 test files split into 5 category subfolders.** Purely organizational,
  not a parallelism change (that's still the existing `booth-collect` auto-detection, unaffected):
  `init/` (98 files — does one template/extension's own selection compile right, the
  `testNN-init-<x>.sh` convention), `engine/` (14 — `booth config`'s own machinery: add/remove-select,
  adopt, reconfigure, `template-list`/`search`/`show`), `catalog/` (8 — whole-catalog consistency
  guards: every setup exists, every param is wired, the README stays complete), `behaviors/`
  (4 — a convention spanning several templates, e.g. credential mounts staying narrow) and
  `framework/` (1 — `test98`, which tests the suite runner's own progress line, not booth at all).
  `test-helpers--source.sh` stays at the root as the shared library.
  `init/` is named that and not `templates/` on purpose: several `catalog/` guards (and `test98`)
  find the repo root by walking up to the nearest ancestor with its own `templates/` subdirectory,
  and a folder named that collides with the check — it was tried, broke 9 files by sending them back
  into `tests/config/` itself two levels too early, caught by running every affected test before
  settling on `init/`. Also untangled from a second, unrelated, pre-existing `tests/config/template/`
  (singular — its own self-contained suite, not part of this one) that a first-pass wildcard glob
  (`*/test*.sh`) would have silently swept into this runner; the categories are now named explicitly.
  Two files needed a path-depth fix for the new nesting (`tests/config/init/test84-...sh`,
  `test89-...sh`, both resolve the repo root relative to their own script location), and `test89`
  also updates its own git-pathspec self-exclusion to its new path. Full 125-test suite re-run
  green afterward (`Total: 125 Passed: 125 Failed: 0`), plus spot checks of every file the collision
  touched. A handful of doc/comment mentions of the old flat paths were updated to match (not
  `docs/CHANGELOG.md`'s own historical entries, which describe paths as they were at the time).

- **`tests/config/run-all-tests.sh`'s `--jobs` renamed to `--max-parallel`, capped at 16.** Same
  option (parallel slots for the config-only tests, default still 4), clearer name, and a sanity
  upper bound — not a measured optimum, just a guard against `--max-parallel 500` quietly meaning
  "no limit." Nothing else in the repo called it by the old name.

- **An example can declare the host architectures it runs on, and is skipped elsewhere.**
  `.cb-tests/requires-arch.txt` lists `uname -m` values, one per line; anywhere else
  `run-example-tests.sh` reports the example as `skipped` instead of running and failing it.
  `android-example` declares `x86_64`: Google publishes the Android SDK tools for linux x86_64
  only (which is why `android-sdk--setup.sh` skips the install elsewhere), so the booth asks for
  `--platform linux/amd64` — fine against a released multi-arch tag, impossible against an
  unreleased `--rc`, where the local build is arm64-only and the run dies at "no match for
  platform in manifest" before one assertion runs. The status is its own: a skip is excluded from
  the retry pass, and the closing line reads "N skipped — not run, not verified" rather than
  folding into "all passed". The declaration lives beside the example rather than in its
  `run-automatic-on-host-test.sh` because 70 of those 72 files are byte-identical, and that shared
  wrapper flattens any exit code into a plain failure.

- **`playwright-example` re-pinned from Playwright 1.58.2 to 1.63.0.** 1.58.2 predates Ubuntu
  26.04, and refuses outright: "Playwright does not support chromium on ubuntu26.04-arm64" —
  before `--with-deps` is even reached, so it is the release that is unsupported, not the
  dependencies. 1.63.0 installs chromium on 26.04 (both `--with-deps` and without). The version
  lives in two places that have to agree: `PLAYWRIGHT_VERSION` in the Boothfile, which pre-bakes
  the browsers at build time, and `@playwright/test` in `package.json`, which runs the tests.
  Bumping only the first swaps the install error for a launch error against a browser build the
  image does not carry (`chromium_headless_shell-1208`), so both moved, lockfile included.
  `templates/tools/playwright` needed nothing: `PLAYWRIGHT_VERSION` already defaults to `latest`
  and already suggests `1.63.0`, so a fresh `--select playwright` was never affected.

- **4 examples re-pinned from PHP 8.3 to 8.5.** `php-example`, `lamp-example`, `lemp-example` and
  `wordpress-example` still carried `arg PHP_VERSION=8.3`, which exists nowhere for 26.04 — not in
  the archive (which has 8.5), and not in `ppa:ondrej/php`, which publishes no `resolute` suite —
  so all four failed to build with "PHP 8.3 is not in Ubuntu 26.04's archive". Re-pinned through
  `booth config --overwrite` (never by hand: that breaks the `.generated` fingerprint). The version
  has to be named in the selection (`--select php:8.5...`): `--overwrite` carries existing param
  values forward, so regenerating with each example's original command reproduced `8.3`
  byte-for-byte even though `templates/languages/php` already defaults to 8.5. All four re-verified
  end to end.

- **`build-all.sh`'s live status graph no longer fights `docker build` for the terminal.**
  `build/docker-build.sh` passed `--progress=auto` even though every build is captured to a log file
  (`> log 2>&1`); BuildKit's animated renderer writes its spinner frames straight to the controlling
  terminal regardless of that redirect, confirmed by the captured logs having zero spinner glyphs
  despite them appearing live on screen. With several variants building in parallel, each one's
  renderer and `build-all.sh`'s own cursor-positioned redraw (`draw_graph`) were independently issuing
  cursor-control escapes on the same tty, garbling the display. Now `--progress=plain`, which was
  already the format `last_step_counter` expected (`"#12 [base 5/17] RUN ..."`) — so this also fixes
  a pre-existing mismatch between what was requested and what the status graph's own parser assumed.

- **`run-automate-tests.sh` now sets the two opt-outs its own live status graph requires.** A silenced
  `booth build`/`booth run` falls back to opening `/dev/tty` directly for its transient progress line
  once its stderr is redirected (`cli/src/pkg/docker/build_progress.go`) — true for every booth
  invocation under SETUPS, CONFIG, CONFIG-TUI and COMPLEX — and `tests/progress--source.sh` does the
  same for a suite runner's own heartbeat line. Both exist so a quiet suite doesn't look hung, and both
  are deliberately opt-out-able for exactly this case: `tests/progress--source.sh` documents the
  contract directly — "a runner that owns the terminal line sets [`CB_NO_BUILD_PROGRESS`] for its
  children, so the two never draw at once" — but `run-automate-tests.sh`, which draws its own
  cursor-positioned suite graph across up to eight parallel suites, was never setting it or its own
  `CB_NO_TEST_PROGRESS` counterpart. Each nested line-drawer that assumed nothing else owned the
  terminal was therefore fighting the top-level graph (and each other) for the same tty. Both are now
  exported once, inherited by every suite and every booth invocation underneath.

- **A CONFIG suite failure now names its own file.** `templates/README.md: stop test121
  false-flagging the retired Bismuth mention` fixed one failing assertion; this fixes what made it
  hard to even find: the CONFIG suite's 126 test files each number their own assertions from 1, so
  a failure surfacing as bare `Test 216: ...` in the suite-wide summary was one of over a hundred
  files' "Test 216" — nothing said which. `tests/common--source.sh`'s `print_test_result()` already
  prefixes every COMPLEX assertion with its file's relative path for exactly this reason; CONFIG's
  `test-helpers--source.sh` (and 9 files with their own copy of the same `assert-true`) did not.
  Failures now record `"${testname}: Test N: ..."` the same way. `tests/config/run-all-tests.sh`
  (new `failed_subtests()`) propagates those richer lines into its own top-level "Failed tests:"
  roundup instead of collapsing each failing file down to its bare name, for both the sequential and
  parallel test paths. And `tests/run-automate-tests.sh`'s live display, one level up, now sources
  its shown failure lines from the same deduplicated "last `Failed tests:` block" logic it already
  used only for the failure *count* — a raw whole-log grep for `❌|FAILED` had been catching a
  retried test's stale first-attempt line, its own finally() line, *and* the suite runner's summary
  line as three separate "failures" for one real one, which is why the same `Test 216: ...` kept
  reappearing, unlabeled, with no two copies even reading alike.

## 0.79.0

- **Swift suggests only 6.4.0, the one release built for Ubuntu 26.04.** swift.org publishes no
  26.04 tarball for older releases, so `setup swift --version 6.0.1` 404s on the new base. The
  default was already 6.4.0; the Swift test now pins it too.

- **`setup i3-default` works on the Ubuntu 26.04 XFCE desktop.** 26.04's `xfce4-session.xml` has a
  `FailsafeWayland` session block beside the X11 `Failsafe` one, with its own `xfdesktop`. The setup
  only ever edits the X11 block, but its check read the whole file and failed the build with
  "Failed to switch ... to i3". The check now reads the X11 block alone (and fails on an empty one).

- **Catalog version pins refreshed (n−1 where a new major just landed).** Python 3.13.15 → **3.14.8**
  (3.15.0 is a fresh `.0`), Zig 0.15.1 → **0.16.0** (0.17.0 is two days old), Julia → 1.13.1,
  AnythingLLM → 1.17.0, appwrite-cli fallback → 28.1.0, Hoppscotch → 2026.9.0, Penpot → 2.18.1,
  Wails fallback → v3.0.0-beta.27, Mermaid → 11.17.2 (staying on 11), conda's Python 3.12 → 3.13.
  Suggest lists gain Go 1.27.1, Rust 1.99.0, Flutter 3.47.6, gh 2.102.0, Python 3.13.16. Held at the
  previous major on purpose: appwrite-server 1.9.6, Ruby 3.4, Erlang 28, Lua 5.4, Clang 22, Go 1.26.8.

- **Julia `1.11.3` dropped from the template's suggestions: it no longer starts on the Ubuntu 26.04
  base.** Its `libopenlibm.so` asks for an executable stack (`GNU_STACK=RWE`), which 26.04's glibc
  refuses ("cannot enable executable stack"). `1.12.7` and `1.13.0` (the default) are unaffected.
  The Julia test now pins `1.13.0`.

- **`setup aider` works on the Ubuntu 26.04 base again.** Aider supports Python 3.10-3.12 only;
  26.04's `python3` is 3.14, so pip found no current release, backtracked through old ones and
  crashed in its resolver. When the system Python is outside Aider's range, `aider--setup.sh` now
  does what Aider's own installer does: a uv-managed Python 3.12 in `/opt/aider-python`, used only
  by Aider's venv at `/opt/aider` (same path as before; `--version` pins still apply). A system
  Python Aider supports is used as before; the system Python is never changed.

- **`setup aider` works on the Ubuntu 26.04 base again.** Aider supports Python 3.10-3.12 only;
  26.04's `python3` is 3.14, so pip found no current release, backtracked through old ones and
  crashed in its resolver. When the system Python is outside Aider's range, `aider--setup.sh` now
  does what Aider's own installer does: a uv-managed Python 3.12 in `/opt/aider-python`, used only
  by Aider's venv at `/opt/aider` (same path as before; `--version` pins still apply). A system
  Python Aider supports is used as before; the system Python is never changed.

- **Base image moved to Ubuntu 26.04 LTS (Resolute Raccoon), from 24.04.** `variants/base/Dockerfile`'s
  `UBUNTU_VERSION` is now `26.04`, so every variant (notebook, codeserver, the four desktops) rebuilds on
  it. The `APT_SNAPSHOT` pin works as before (snapshot.ubuntu.com serves `resolute`). What had to change
  for everything to install and run on the new release:
  - **Desktops (all four):** apt on 26.04 rejects rsa1024 signatures outright, which broke
    `firefox--setup.sh` against the mozillateam PPA's original key — it now trusts the PPA's rsa4096 key.
  - **KDE is Plasma 6.6.** It moved the X11 session out of `plasma-desktop`, so `kde--setup.sh` also
    installs `plasma-session-x11` and `kwin-x11` when the archive has them (otherwise there is no
    `startplasma-x11`). `kde-set-wallpaper` borrows plasmashell's session bus when started from
    `start-kde`, where Plasma 6's tools otherwise fail with "Not connected to D-Bus server".
  - **Bismuth → Krohnkite.** `kwin-bismuth` is Plasma 5 only and gone from 26.04. The new
    `krohnkite`/`krohnkite-default`/`krohnkite-gaps` setups and `templates/desktops/krohnkite`
    (Krohnkite 0.9.9.2, pinned + SHA256-verified) replace it with the same Ctrl+Alt key scheme,
    start/stop commands and Help tab. `setup bismuth*` lines still work: they are shims that print a
    deprecation notice and run the Krohnkite equivalent.
  - **i3 on XFCE: `xfce4-session.xml` carries two session blocks now.** 26.04 adds
    `FailsafeWayland` alongside the X11 `Failsafe`, with its own `xfdesktop` client.
    `i3-default--setup.sh` rewrites only the X11 block — i3 is an X11 window manager, so the
    Wayland session is not ours to touch — but the check afterwards read the whole file, found the
    Wayland block's `xfdesktop`, and failed the build with "Failed to switch ... to i3". The check
    now reads the X11 block alone, and treats an empty block as a failure so a future restructure
    is loud rather than silently green. `tests/complex/test-i3-desktops` had the same whole-file
    grep and was scoped the same way; it also asserts the Wayland block is left intact.
  - **PHP defaults to 8.5 from Ubuntu's own archive.** `ppa:ondrej/php` has not published for 26.04
    yet, so the PPA is now added only when the requested version isn't in the archive, and a clear
    error names what the archive has when the PPA can't be used. `php8.5-opcache` no longer exists
    (OPcache is built in from 8.5), so it is installed only for versions that still ship it — this
    also clears the blocker the last pin sweep hit.
  - **Erlang/OTP now comes from builds.hex.pm** (the builds Hex, Elixir and setup-beam use), SHA256-checked
    against Hex's own `builds.txt`, instead of the `rabbitmq-erlang` PPAs, which have no 26.04 builds.
    Supported: 26, 27, 28 (default 28); a major installs its newest release, and an exact release
    (`27.3.4.18`) works too. Hex publishes the same builds for arm64, which retires the old arm64
    fallback to Ubuntu's OTP 25. OTP 25 is not available for 26.04 anywhere. `elixir-example` moved from
    `erlang:25` to `erlang:27` (Elixir 1.18.4 ships no OTP 28 build). Also fixed: a positional version
    followed by a flag (`erlang--setup.sh 27 --no-rebar3`) was rejected as an unknown argument.
  - **Swift** maps `resolute` to swift.org's `ubuntu26.04` builds (Swift 6.4+, the default).
  - **Ghostty** picks the community `.deb` built for the running Ubuntu release (26.04 or 24.04), each pinned
    by SHA256.
  - **Package renames:** 26.04 dropped the pre-t64 transitional names and a few old libraries —
    `libatk1.0-0`, `libatk-bridge2.0-0`, `libatspi2.0-0`, `libcups2`, `libfuse2`, `libglib2.0-0`,
    `libgtk-3-0` and `libpng16-16` → their `t64` names (valid on 24.04 too) across 8 setups;
    `libncurses5-dev`/`libtinfo-dev` → `libncurses-dev` (ruby, haskell-nb-kernel); `libpcre3-dev` →
    `libpcre2-dev` (crystal); `libxml2` → `libxml2-16` when that is the only real package (swift,
    penpot).
  - Clang's default LLVM 22 now comes from Ubuntu's archive (26.04 carries 17–22) rather than
    apt.llvm.org.
  - Test fixtures under `tests/complex/*/.booth/setups/` that were verbatim copies of a changed setup
    were refreshed so they don't shadow the fix; docs and comments naming 24.04 as the current base
    were updated.

- **4 examples' `APT_SNAPSHOT` bumped back even with the base image.** `apt-example`,
  `clang-example`, `systemlib-example`, and `turtle-example` were pinned to `20260918`; the base
  image is now built at `20260928` (nothing sets `CB_APT_SNAPSHOT`, so a local rebuild defaults to
  today). An example's pin must never sit before the base's — a package with an exact-version
  dependency the base has already upgraded can't be satisfied from an older archive snapshot, and
  that's exactly what broke `systemlib-example` (`libcurl4-openssl-dev` wanting a `libcurl4t64` the
  base no longer had). Bumped through `booth config --overwrite` (never by hand — that would break
  the `.generated` fingerprint), so only the snapshot line changed in each; also bumped
  `apt-example`'s own `inBooth-test004-apt-snapshot` assertion, which hardcodes the value. All four
  re-verified end to end after the bump.

- **7 examples pass `--dind-allowed`/`--privileged-allowed` in their on-host tests.** The host-escape
  consent gate (`dind = true` or a writable sensitive mount asks `[y/N]` on `/dev/tty` before
  starting) writes straight to the controlling terminal, not to stdout/stderr — deliberately, so it
  can't be silently piped past. That also means a captured/logged test run never sees the prompt and
  looks hung rather than waiting. `appwrite-example`, `dind-example`, `floci-example`,
  `kind-app-example`, `kind-example`, and `wails-example` (all `dind = true`) now pass
  `--dind-allowed`; `rust-example` (a writable `$HOME/.cargo/registry` mount, no `:ro`) passes
  `--privileged-allowed`. Checked all 81 example configs against the actual detection rules
  (`cli/src/pkg/booth/host_escape_consent.go`, including that `$HOME`/`~` are already expanded by
  TOML unmarshal time) — these 7 are the complete set; nothing else in the catalog triggers any of
  the other rules (raw `--privileged`, `--pid`/`--ipc`/`--userns`/`--network=host`, a dangerous
  `--cap-add`, a non-safe `--device`, an engine-socket mount, or a writable mount of `/etc`, `/root`,
  etc.).

- **Catalog version-pin sweep (release-push step 0b).** Bumped 23 stale defaults/fallbacks/suggests
  across the catalog, each verified against its real source before landing — not just re-typed from
  a version-lookup script. Two were caught wrong by that verification and skipped rather than
  applied: PHP 8.5 isn't actually installable yet (`php8.5-opcache` doesn't exist in `ondrej/php`'s
  noble PPA), and a naive `apt-cache` probe for `gcc-14` looked absent but the real setup script
  installs it fine (kept). Bumped: `anythingllm` 1.16.1→1.16.2, `appwrite-cli` 27.3.0→28.0.0,
  `clang`/LLVM 18→22 (verified via a real install — N-1 against LLVM 23, which just cut),
  `cloudbeaver`/`dbeaver` 25.3.5→26.2.1, `dblab` 0.50.0→0.51.0, `floci` 0.2.1→0.2.3, `flutter`
  suggests ladder refreshed, `gcc` default 13→14, `gh` suggests 2.100.0→2.101.0, `gradle` 9.7.1→9.8.0
  (both the standalone template and the `java/gradle` extension, which carries its own separate
  pin), `harlequin` suggests 2.13.0→2.15.0, `hoppscotch` 2026.8.0→2026.8.2, `k3d` suggests
  5.7.5→5.9.0, `lazysql` 0.5.7→0.5.9, `mojo` 1.0.0→1.1.0, `penpot` suggests 2.17.2→2.18.0, `playwright`
  suggests 1.58.2→1.63.0, `postgrest` 16.3→16.4, `rust` suggests ladder refreshed to the 1.9x series,
  `swift` 6.3.3→6.4.0, `viewmd` 0.7.3→0.9.0, `wails` v3.0.0-beta.17→v3.0.0-beta.26 (still tracking the
  newest beta — v3 has no stable release yet). Left alone on purpose: `bluej` (6.x needs a
  download-URL/arch-scheme fix first, not a version-only bump), `mermaid` (12.0.0 landed only days
  before this sweep), and `conda`'s Python default (disagrees with the standalone `python` template's
  deliberate N-1 policy — worth its own decision later). Also noted, not fixed here: `claude-code`'s
  `--version` argument is a no-op — the script always installs Anthropic's `latest` regardless of
  what's passed.

- **New `latex` template: author LaTeX in a booth.** `--select latex` installs TeX Live from
  Ubuntu's packages plus `latexmk`, so `latexmk -pdf main.tex` builds a PDF; on an editor variant it
  also adds LaTeX Workshop (build on save, PDF preview, SyncTeX) through an auto-selected
  `vscode-ext` extension. For a native editor, `latex+texstudio` adds TeXstudio (a desktop LaTeX
  editor with a built-in PDF viewer; F5 builds, runs BibTeX when needed, and shows the PDF) on a
  desktop variant, and skips itself cleanly on any other. TeX Live is large, so `LATEX_SCHEME` picks
  how much of it goes into the image (installed sizes): `basic` (~150 MB), `recommended` (~190 MB,
  the default), `extra` (~380 MB, most of what a paper or thesis pulls in, TikZ included) or `full`
  (~7.4 GB) — `latex:extra`. Installs go through `apt--install.sh`, so the `APT_SNAPSHOT` freeze
  applies. Verified by compiling a document to PDF in a booth, by listing LaTeX Workshop in a
  codeserver booth, and by building the same document with F5 in TeXstudio on `desktop-xfce`. New
  `latex-example` shows it on a small paper (sections, maths, a table, a listing, BibTeX): save
  `main.tex` in the editor, or `just build`.

- **`gcloud-example` moves off its hand-written credential bind mount and onto `booth config`.**
  It previously bind-mounted `~/.config/gcloud` read-write into the container, worked around
  gcloud's SQLite/WAL files needing write access even to read. It now selects
  `gcloud+credential` (verified against real host credentials: `gcloud auth list` succeeds
  in-booth), which seeds gcloud's credential and config files individually and read-only instead
  — narrower host exposure, and the example is config-generated like the others. It also gains
  `claude-code+auto-accept+settings-cache+token-credential` for in-booth AI use, and drops the
  `antigravity` setup. The `gcloud+credential` extension itself is confirmed working, no longer
  marked untested.

- **`booth config --no-tui --dryrun` now refuses hand-written files like a real run does.** It
  used to print the regenerated files and exit 0 even when the same command without `--dryrun`
  would refuse to overwrite a hand-written Boothfile or config.toml, so a dryrun could not tell
  you whether a booth config would actually open. Now it prints the same refusal and exits 1;
  with `--overwrite` or `--beside` it proceeds and says which files would be backed up or kept.

- **`java+jenv` now agrees with jenv about `JAVA_HOME`, in every shell.** Two bugs, one on each
  side. With a version chosen (`jenv global 21`), `java` followed jenv but `JAVA_HOME` did not in
  a non-interactive shell (`booth -- mvn install`, scripts, CI): jenv's profile ran before the
  JDK's, which overwrote it, so Maven and Gradle built with a different JDK than the one `java`
  reported. With no version chosen, every interactive terminal had `JAVA_HOME` set to an empty
  string, because jenv's export hook exports whatever `jenv javahome` prints and that prints
  nothing for the system JDK. jenv's profile now runs after the JDK's (level 65, was 57), and
  when jenv has no version to give, `JAVA_HOME` stays the booth's JDK.

- **Selecting `eclipse` on its own now builds.** Eclipse needs a JDK, but the template never
  said so and no variant ships one, so `--variant xfce --select eclipse` generated a Boothfile
  that failed at `RUN eclipse--setup.sh` with "'java' command not found". Anyone who picked
  Eclipse without also ticking Java hit it; selecting both, as the Java examples do, was fine.
  The template now requires `java`, so the JDK is pulled in and installed first.

- **`booth config` reads valid hand edits back instead of refusing them.** A generated
  `.booth/config.toml` or Boothfile that was edited afterwards no longer counts as
  hand-written when the edit is one config could have written itself — an added `timezone`,
  an extra `--env`/`--publish`/`--volume` entry (short forms too), a changed `port`, a bumped
  `arg` pin. Config lifts the edit into flags, regenerates, and adopts it only when the result
  matches the files exactly (comments and whitespace aside); the TUI then opens without the
  hand-written warning, and the next save records the edit in the header. Comments cannot be
  carried, so a save names the ones it removes and asks first — the TUI, web editor and
  `--no-tui` alike; viewing never writes. An edit that cannot be read back is refused as
  before, now with the lines that blocked it. `.booth/.generated` also records the template
  catalog version (`templates=…`) so edits are compared against the catalog that wrote the
  files. See [booth config — Edits that can be read back](BOOTH_CONFIG.md#edits-that-can-be-read-back).

- **Example workspaces all open cleanly in `booth config`.** Examples whose files had drifted
  from what `booth config` generates were regenerated from their recorded selection — most had
  only been touched by a release's `APT_SNAPSHOT` bump. `appwrite-example` now selects its
  offset port as `+expose:+-1920`, `elixir-example` its OTP 25 pin as `erlang:25`, and
  `flutter-example` records its forced `--platform`. `haskell-example` drops its hand-written
  ghcup/hswrap workarounds (the `haskell` setup fixed both long ago) and `cache-example` its
  empty hand-written Boothfile. `all-java-example` is removed: its six JDKs have no catalog
  form. `playwright-polyglot-example` remains hand-written, by design.

- **Reconfiguring a booth with a hand-written Boothfile keeps its configuration.** The
  recorded `# Configured by:` header is now read from `config.toml` when the Boothfile has
  none, instead of reconfiguring from an empty selection — which opened the TUI blank and let
  a save wipe the settings `config.toml` still recorded.

- **Reconfiguring keeps the booth's APT snapshot.** `booth config` on an existing booth now
  reuses the `env APT_SNAPSHOT=` date its Boothfile already holds rather than re-stamping
  today's, so adding an env var no longer moves every `install apt` package forward. Set
  `CB_APT_SNAPSHOT` to move it on purpose.

- **The Console UI tiles like i3, with Ctrl+Alt shortcuts.** The base variant's browser
  console now takes the same Ctrl+Alt keys as the i3 template: focus (`h`/`j`/`k`/`l` or
  arrows), move (`Shift`+those), split beside/below (`b`/`v`), open (`Enter`), close
  (`Shift+q`, which only hides the pane — its session keeps running), go to session 1–4,
  toggle the split (`e`), fill the console (`f`) and resize mode (`r`). Any arrangement of up
  to four panes is now reachable, not just the six toolbar layouts, and is written as a tree
  such as `h(1,v(2,3))` in the URL hash, the browser's saved layout and `.booth/console.json`.
  The toolbar layouts are unchanged, and a shortcut that lands on one of them shows it as that
  layout again; any other layout gets a seventh toolbar button drawn in its shape, which brings
  it back after a preset. `console-spec` saves a tree layout to `console.json` like a preset
  name (older images ignore it and start single). The focused pane gets a highlighted border
  when more than one is showing. The console's Booth panel now has the **CodingBooth Help**
  button the desktops have, opening on a Console Shortcuts tab (its Clipboard tab, which is
  about the desktop's noVNC panel, is left out there). See
  [BOOTH_CONSOLE.md](BOOTH_CONSOLE.md#keyboard-shortcuts-tiling).

- **Fixed: CodingBooth Help tabs added by a setup showed up empty.** Since the notification
  settings were added to the General tab, a tab added with `BoothHelp.addTab` — the i3
  template's **i3 Shortcuts (Tiling)** — had its content placed inside the hidden General panel,
  so selecting it showed a blank dialog. It now gets its own panel again.

- **`booth config` can add or remove one entry on reconfigure, instead of restating the whole
  list.** `--select`, `--expose`, `--env`, and `--mount` each replace their whole list the moment
  you give them a value, so changing one entry meant retyping everything else you wanted to keep.
  New `--add-select`/`--remove-select`, `--add-expose`/`--remove-expose`, `--add-env`/`--remove-env`,
  and `--add-mount`/`--remove-mount` edit the existing `.booth/` baseline in place: `--add-select
  go+linter` merges an extension onto an already-selected template instead of selecting it a
  second time (which the resolver would refuse), and `--add-expose`/`--add-env`/`--add-mount`
  update an existing entry in place — keyed on the container port, the env `KEY`, and the
  container path — rather than duplicating it. `--remove-select`/`--remove-expose`/`--remove-env`/
  `--remove-mount` drop one entry by name/key; a name that matches nothing only warns, so
  repeating a removal is harmless. `--remove-select` and `--add-select` can combine in one run to
  replace a template's params by dropping it and re-adding it. Combining a field's plain flag with
  its own `--remove-*` in the same run is refused, since the plain flag already discards the whole
  baseline. There is no `--add-cmd`/`--remove-cmd`: `--cmd` holds one command's argv, not a set of
  independent commands. See
  [Adding or removing one entry](BOOTH_CONFIG.md#adding-or-removing-one-entry).

- **`--hide-welcome` turns off the shell welcome banner.** The "Welcome to CodingBooth!"
  banner with its handy-command list prints in every interactive booth shell; it can now be
  switched off with `--hide-welcome`, `hide-welcome = true` in `.booth/config.toml` (also a
  toggle in the `booth config` TUI), or `CB_HIDE_WELCOME=true`. The booth passes it into the
  container as `BOOTH_HIDE_WELCOME`. The banner's internal once-per-shell guard was renamed from
  `TIP_SHOWN` to `_cb_welcome_shown`, so setting `TIP_SHOWN` no longer hides it — use the new
  switch instead. See [BOOTH_RUN.md](BOOTH_RUN.md#hide-the-welcome-banner---hide-welcome).

- **Kitty gets the same `+fancy` look, selected by default.** `--select kitty` now also seeds
  `~/.config/kitty/kitty.conf` with Omarchy's kitty.conf: JetBrainsMono Nerd Font 12pt, 14px
  padding, a steady block cursor, a slanted powerline tab bar at the bottom, the Tokyo Night
  palette, no bell, and Shift/Ctrl+Insert paste/copy. `kitty~fancy` keeps the plain FiraCode Nerd
  Font default. As with Ghostty and Alacritty, it is written on the first container start only,
  never over a config you have edited.

- **Alacritty gets the same `+fancy` look as Ghostty, selected by default.** `--select alacritty`
  now also seeds `~/.config/alacritty/alacritty.toml` with Omarchy's Alacritty skeleton:
  JetBrainsMono Nerd Font 12pt, 14px padding, the Tokyo Night palette, and
  `TERM=xterm-256color`. `alacritty~fancy` keeps the plain FiraCode Nerd Font default. Either is
  written on the first container start only, never over a config you have edited. Existing
  Boothfiles that say `setup alacritty` are unchanged; only a fresh `booth config` picks up
  `+fancy`.

- **Ghostty: a third alternate terminal for the desktop variants, styled out of the box.**
  `--select ghostty` (`templates/desktops/ghostty/`) installs Ghostty alongside the desktop's own
  terminal, the way Alacritty and Kitty already are. Ghostty publishes no Linux binaries and noble
  does not package it, so it comes from the community Ubuntu 24.04 build
  (`mkasberg/ghostty-ubuntu`), pinned with a SHA256 per arch (amd64 + arm64); a different build
  needs `--version <deb-version> --sha256 <hex>`. It renders through Mesa `llvmpipe` (OpenGL 4.5)
  like the other two, registers a desktop icon, and ships its own `xterm-ghostty` terminfo. The
  new `+fancy` extension is **selected by default**: it seeds `~/.config/ghostty/config` with
  JetBrainsMono Nerd Font 12pt, 14px padding, a flat toolbar, a steady block cursor, Omarchy's
  Tokyo Night palette, and Shift/Ctrl+Insert paste/copy. `ghostty~fancy` gets the plain
  FiraCode Nerd Font default instead. Either is written on the first container start only, never
  over a config you have edited. The font comes from a new `jetbrains-mono-nerd-font` setup.

- **Password fields get a show/hide button.** The Console UI sign-in page of a password-protected
  booth, and the overlay's `--type password` prompt from `booth message send`, now have an eye
  button at the right edge of the field. It shows what you typed, so a typo can be fixed in place
  instead of retyped blind; click it again to hide. The sign-in page masks the field again when you
  submit.

- **`booth--expose` tunnels follow the booth's own public/private setting, and both
  `booth--expose` and booth startup now refuse a published port with no protection of its own
  unless `--ok-public` says you mean it.** A tunnel opened with `booth--expose` used to always
  bind to `localhost`, even on a `--public` booth — useless on a remote or hosted booth, where
  `--public`'s whole point is being reachable from elsewhere. It now binds to every interface
  exactly when the booth is public, the same as the booth's own published port. That reachability
  is not the same as protection, though: only the booth's own port gets a password and TLS from
  `--public` — every other published port (a template's `+expose`, `--expose` at configuration
  time, or a runtime tunnel) is a bare forward with neither. `booth--expose` now refuses to open a
  tunnel on a public booth unless given `--ok-public`, and booth startup refuses to start the same
  way when a public booth already has an extra port published (new `--ok-public` flag); both still
  warn even with the flag, since acknowledging the tradeoff is not the same as making it invisible.
  See [Security](BOOTH_EXPOSE.md#security).

- **Web Preview opens JupyterLab and code-server as ordinary services.** It refused their ports as
  "reserved for Booth services", so a notebook started with `start-notebook` on a codeserver booth
  could not be previewed. Only the booth's own ports (10000–10007) are refused now.

- **`start-codeserver` and `start-notebook` default to 13333 and 12222 on their own variants
  too.** The codeserver and notebook images passed 10000 to their setup, which stamped the booth
  port in as the by-hand default, so a bare `start-codeserver` on a codeserver booth aimed at the
  port the booth itself is served on. The variants' own services were unaffected (their wrappers
  pass the port explicitly).

- **`start-codeserver` works from inside code-server.** Run in a code-server (or VS Code)
  terminal it started nothing: the terminal's `VSCODE_IPC_HOOK_CLI` turned `code-server` into a
  client of the running window, which printed `Ignoring option 'bind-addr'…` and exited. The
  launcher now always starts a server, with the real `code-server` rather than the terminal's
  remote-CLI shim of the same name (which answers "Command is only available in WSL or inside a
  Visual Studio Code terminal"); refuses a port already in use (`start-codeserver <port>`);
  and, when another code-server is running, keeps its state in `~/.local/share/code-server-<port>`
  instead of taking over the first one's session socket and settings.

- **The terminal no longer leaves the cursor mid-line after a foreground booth's status
  messages.** "🌐 Opened … in your browser.", "⏳ Waiting for the booth …" and the tunnel watcher's
  "Tunnel opened/closed …" are printed while the foreground `docker run -it` holds the terminal in
  raw mode, where a bare newline moves down a line without returning to the left margin — so the
  cursor sat under the end of the message and the booth's next output (a code-server log line,
  say) started there. They now end their lines with `\r\n` on a terminal (plain newlines when
  output goes to a file).

- **`booth--expose close <port>` closes a tunnel.** There was no way to take one down short of
  deleting its control file by hand; `close` removes it and the host-side booth process stops
  listening within a second, so the port can be exposed again (or elsewhere) straight away.
  Exposing a port that already has a tunnel now points at `close` instead of at the file.

- **Start a desktop, a notebook or the web console by hand, next to any variant — each on its
  own port.** A booth that usually needs only a terminal can bring up a heavier tool for a while:
  `start-xfce` on a `base` booth to use PyCharm, or a web console beside JupyterLab on a
  `notebook` booth. Every such service now has a fixed default port, so none of them lands on the
  booth port (10000) where the variant's own service already listens — `start-xfce` used to, and
  on a `base` booth collided with the console there.
  - **`start-webconsole [port]`** (new, `11111`): the web console, started next to another variant's
    service. Its panes and message API sit just above its own port (`11112`–`11115`, `11118`), as
    the booth-port console's sit on `10001`–`10004` and `10007`.
  - **The web console also works inside another page's proxy**, such as code-server's Web Preview
    (`http://booth:11111/`). Its panes, API calls, fonts and reloads used root paths (`/s1/`,
    `/booth-messages/…`), which left the preview's `/proxy/11111/` and landed on the page's own
    server: the panes came up blank, or the whole preview turned into a second code-server. They
    are now relative to the console page, and an expired pane's login takes over the console
    rather than the whole browser tab.
  - **`start-notebook [port]`** now defaults to **`12222`** (was 18888), **`start-codeserver
    [port]`** to **`13333`** (was 19999) — also the `NOTEBOOK_PORT` / `CODESERVER_PORT` template
    defaults.
  - **`start-xfce`**, **`start-kde`**, **`start-lxqt`**, **`start-wayland`** now take **`[port]`**
    — it was silently ignored before, leaving only `NOVNC_PORT=` to set it — and default to
    **`14444`**, **`15555`**, **`16666`**, **`17777`** (all were 10000). The desktop profiles no
    longer export `NOVNC_PORT`, which made every installed desktop share one port. Started on its
    own port, a desktop now prints that port and the `booth--expose` to reach it, instead of the
    booth port.
  - On their own variants these services still run behind the booth's nginx on 10000; only the
    inner port moved (the four desktops shared 10099 before).
  - **Web apps from the catalog move to the `2xxxx` range**, one hundred apart: AFFiNE `20100`
    (was 13010), AnythingLLM `20200` (3001), CloudBeaver `20300` (8978), Excalidraw `20400`
    (15555), Hoppscotch `20500` (13000), Logo `20600` (18610), Mermaid `20700` (18090), Penpot
    `20800` (19001), PlantUML `20900` (18080), Scratch `21000` (18601), SQL Studio `21100` (3030).
    Appwrite (8080, which it requires), viewmd (8765) and servers whose clients expect a standard
    port (Ollama, RabbitMQ, PostgREST, Floci) are unchanged.
  - **Existing booths keep their ports**: `booth config` writes each port into the Boothfile as an
    `arg` line, and a reconfigure keeps it. Only a fresh selection gets the new default.
    Full table: [Service Ports](BOOTH_VARIANTS.md#service-ports).

- **`booth--expose --permanent` is removed.** It wrote a `[tcp-tunnels]` table into
  `.booth/config.toml`, but nothing ever read that table, so the tunnel never came back after a
  restart; it also saved the wrong host port and marked a generated `config.toml` as hand-written.
  Tunnels now last until the booth stops, and passing `--permanent` exits with an error. To keep a
  port across restarts, publish it from the host with `booth config --expose <port>`.

- **`booth--expose` now names the container port first.** Its help, its confirmation line and the
  host's `Tunnel opened/closed` messages read `container:8080 -> host:18080`, in the same order as
  the arguments (`booth--expose 8080 18080`) and as `docker port`. Only the wording changed; the
  tunnel still carries connections from the host into the container.

- **New `posting` template: an HTTP client in the terminal.** [Posting](https://posting.sh/) is a
  keyboard-driven TUI alternative to Postman/Insomnia that saves requests as YAML in the project,
  so a collection persists and goes into version control with the code. Ubuntu packages it only
  from 26.04, so `setup posting` installs it from PyPI into its own venv at `/opt/posting`, pinned
  to 2.11.0 by default. Select it with `--select posting`, or `posting:latest` to track PyPI.

- **booth asks before starting a booth that can reach the host as root.** A `--dind` booth's
  sidecar is privileged, so code in the booth can use it to read and write the host filesystem and
  run commands on the host as root — and `dind = true` can arrive in a cloned repo's
  `config.toml`. The same goes for run-args such as `--privileged`, `--cap-add SYS_ADMIN`,
  `--pid=host`, `--network=host`, a `--device` other than KVM/GPU/TUN/FUSE, a `docker.sock` mount,
  or a writable mount of `/etc` or `~`. Before building or starting anything, booth now lists what
  it found and asks `[y/N]` on the terminal. With no terminal it refuses (exit 1) unless the command
  line carries `--dind-allowed` or `--privileged-allowed`; neither has a `config.toml` key or an
  environment variable, so a repo cannot approve itself. `booth shell --run` / `booth exec --run`
  accept and forward both. Rootless Podman does not ask, since a breakout there lands as your own
  account. **Scripts and CI that run a `--dind` booth need `--dind-allowed` added.** New guide:
  [Security](BOOTH_SECURITY.md).

- **A booth message you would miss now gets your attention.** When a dialog, banner, session
  countdown warning or the idle "Still using this booth?" prompt appears while the booth's tab is
  in the background, the overlay plays a short two-note chime, marks the tab title, and shows a
  desktop notification whose click lands on the control that needs you (the idle prompt's
  **I'm here**). The idle prompt puts its countdown in the title (`⚠ Idle — shutting down in 45s`),
  since its grace period is only 60 s by default. Toasts only mark the title. Audio is unlocked by
  any key or click, including inside the booth's iframes; notification permission is asked only on
  a click in the booth's own UI, and the desktop variants' Help dialog has an **Enable desktop
  notifications** button. See [Attention Signals](BOOTH_UI_OVERLAY.md#attention-signals).

- **`booth config` no longer forgets a booth that has no Boothfile.** A booth that sets only
  config fields (variant, port, mounts, env) and selects no templates gets a `config.toml` but no
  Boothfile, and reconfiguring it — in the TUI or with `--no-tui` — started from defaults, so
  `booth config --no-tui --overwrite --port 10005` after `--variant terminal --mount …` kept only
  the port. The recorded settings are now read from `config.toml`'s own `# Configured by:` header
  when there is no Boothfile.

- **The Wayland desktop now fits the browser window.** It stayed at `GEOMETRY` (1280×800 by
  default) however large the browser was: noVNC asks the VNC server to resize the desktop, and the
  X11 desktops' TigerVNC does, but Ubuntu 24.04's wayvnc 0.7 ignores the request. The booth page
  now reports its size to the booth (`POST /booth-messages/api/display-size`), which resizes the
  desktop from inside through a new `cb-display-resize` hook — live, as the window or Full screen
  changes. Only `desktop-wayland` (labwc or sway) installs the hook; elsewhere the endpoint answers
  `supported:false` and the page stops asking. With several browsers on one booth, the last one
  resized wins.

- **Tiling for Wayland (sway): `--select sway`.** A new template that makes
  [sway](https://swaywm.org) — i3 for Wayland — the **Wayland desktop's** compositor in place of
  labwc: windows tile instead of overlapping, driven from the keyboard, with the same waybar panel
  (now listing the workspaces), wallpaper, terminal, wayvnc and noVNC. It does nothing on a booth
  without the Wayland desktop, so it is safe to select anywhere — the desktop can come from the
  `desktop-wayland` variant or the `wayland` template. The Wayland counterpart of the `i3` template.
  - On Wayland the compositor is the whole session, so sway is chosen when the desktop starts
    rather than switched live: `start-wayland` now reads the compositor from
    `/opt/codingbooth/wayland-compositor` (written by `sway--setup.sh`; labwc when absent), and
    **`WAYLAND_COMPOSITOR=labwc`** in the booth's environment (`--env`) brings labwc back for a run.
  - The keys follow the i3 template: Alt is the mod (`sway:super` for Super), and extensions, both
    on by default: **`sway+ctrl-alt`** adds a Ctrl+Alt twin of every shortcut, which reaches the
    booth in any browser; **`sway+gaps`** puts an 8px gap between windows (`sway+gaps:12` for
    more). Customize by copying `/etc/sway/config` to `~/.config/sway/config`.
  - The booth's **Help** dialog gets a **sway Shortcuts (Tiling)** tab.
  - sway runs with `--unsupported-gpu`: it refuses to start when it sees the Nvidia driver in
    `/proc/modules`, which a container shares with its host, though it renders in software here and
    never touches the GPU. Its apt dependencies add about 24 MB (mostly systemd libraries, inert in
    a container).

- **Tiling for KDE (Bismuth): `--select bismuth`.** A new template that tiles the **KDE Plasma**
  desktop with [Bismuth](https://github.com/Bismuth-Forge/bismuth), a KWin script: windows split
  the screen instead of overlapping, driven from the keyboard, while KWin stays the window manager —
  so the panel, menu, desktop icons and pop-ups work exactly as before. It does nothing on a booth
  without KDE, so it is safe to select anywhere — the desktop can come from the `desktop-kde`
  variant or the `kde` template. The KDE counterpart of the `i3` template.
  - **`start-bismuth` / `stop-bismuth`** turn tiling on and off in a running desktop (also: the
    "Tiling for KDE (Bismuth)" desktop icon and "Leave Tiling (Bismuth)" in the menu). Unlike
    `stop-i3`, the choice is remembered like any other Plasma setting.
  - Bismuth's shortcuts are all Meta, which a browser tab rarely passes through to noVNC, so they
    are moved to **Ctrl+Alt** (Ctrl+Alt+h/j/k/l to focus, +Shift to move, Ctrl+Alt+m monocle,
    Ctrl+Alt+\ / | to cycle layouts, …); Ctrl+Alt+T stays Konsole's. `bismuth:meta` keeps
    Bismuth's own. They are seeded only where not already set, so a rebinding made in System
    Settings → Shortcuts → Bismuth survives.
  - Extensions, both on by default: **`bismuth+default`** tiles from login (`bismuth~default` to
    tile on demand); **`bismuth+gaps`** puts an 8px gap between windows (`bismuth+gaps:12` for
    more). Layouts, gaps and window rules can be changed later in System Settings → Window
    Management → Window Tiling.
  - The booth's **Help** dialog gets a **Bismuth Shortcuts (Tiling)** tab.
  - Ubuntu 24.04's `kwin-bismuth` package does not work as shipped — its script uses JavaScript
    syntax that KDE's Qt 5 engine cannot parse, so KWin loads it with no code and nothing tiles.
    `bismuth--setup.sh` rewrites that syntax at install time.

- **Tiling Window Manager (i3): `--select i3`.** A new template that installs
  [i3](https://i3wm.org) beside the desktop's own window manager on the **XFCE or LXQt** desktop
  (xfwm4 / openbox): windows tile instead of overlapping, driven from the keyboard, while the
  panel, menu, tray, file manager, notifications and Plank dock stay. It does nothing on a booth
  without XFCE or LXQt, so it is safe to select anywhere — the desktop can come from the variant
  or the `xfce` / `lxqt` template. Try it with `booth example try i3-desktop <folder>`.
  - **`start-i3` / `stop-i3`** switch a running desktop to i3 and back (also: the "Tiling Window
    Manager (i3)" desktop icon, "Leave Tiling (i3)" in the menu, and Ctrl+Alt+Shift+e).
    Desktop icons are hidden while i3 runs — i3 has no desktop layer — and the wallpaper is
    painted on the root window instead, repainted whenever noVNC resizes the screen.
  - Alt is the mod key by default, since a browser tab rarely passes Super through to noVNC;
    `i3:super` picks Super.
  - Extensions, all on by default: **`i3+default`** logs in on i3 (`i3~default` to log in on the
    desktop's own window manager and tile on demand); **`i3+ctrl-alt`** adds a Ctrl+Alt twin of
    every shortcut (Ctrl+Alt+h, Ctrl+Alt+2, …) — it reaches the booth in any browser, where Alt
    needs Chrome's keyboard-capturing Full screen, so the Help lists the Ctrl+Alt forms — and drops
    the desktop's own clashing Ctrl+Alt+L / F / E; **`i3+gaps`** puts an 8px gap between windows
    (`i3+gaps:12` for more).
  - Customize by copying `/etc/xdg/i3/config` to `~/.config/i3/config`; extensions add their
    pieces under `/etc/xdg/i3/config.d/`.
  - The booth's **Help** dialog gets an **i3 Shortcuts (Tiling)** tab listing the key bindings
    and how to switch — present only when `i3--setup.sh` ran. Setups can add their own Help tabs
    the same way: a lifecycle-panel plugin calling the new
    `window.BoothHelp.addTab(name, label, html)`.
  - The `booth config` TUI lists it as **i3 (Tiling)**, via a new optional template key
    `display-label` that replaces the name in the list row only (`--select i3` is unchanged).
  - **CodingBooth Help** is now a floating window rather than a modal dialog: no dark backdrop,
    the booth stays usable behind it, and it is larger, draggable by its title, and resizable from
    its corner. It reopens where it was left.
  - The **Full screen** button's tooltip (desktop panel and Console UI) now reads "Full screen mode
    with full keyboard capture", and "Exit full screen mode" while active.

- **The notebook variant gets Web Preview.** Open **Web Preview** from the JupyterLab Launcher
  to view a server running in the booth (`3000`, `http://booth:3000/path`), an external page, or a
  Google search, in JupyterLab tabs: **＋** opens another tab, each tab is named after its page, and
  tabs reopen at their last address after a JupyterLab reload. An empty preview starts at
  `http://booth:`, so only the port is left to type. Both Launcher tiles carry their own icons,
  painted in by the wrapper since JupyterLab only draws tile icons for kernels. **Markdown
  Viewer** (a second Launcher tile) and a 📄 button open the booth's viewmd, starting it on demand
  like the Console UI. These are the controls and address rules code-server's Web Preview uses; in
  both variants **＋** now sits just before the address box. `/proxy/<port>/` checks the JupyterLab
  login first, then removes JupyterLab's cookies before the request reaches your app.
  - New `booth-web-preview-notebook--setup.sh`, which installs `jupyter-server-proxy` 4.6.0 for the
    Launcher tile. The wrapper can now take a per-variant preview config
    (`WRAPPER_PREVIEW_TEMPLATE`, `WRAPPER_PREVIEW_HTTP_TEMPLATE`).
  - Port 18888 (JupyterLab) is now reserved in Web Preview addresses.
  - JupyterLab is capped at 4.x (`jupyterlab>=4,<5`), since `jupyter-server-proxy`'s Launcher
    plugin supports 4 only; moving to 5 is a deliberate bump. If JupyterLab's own API changes,
    Web Preview loses ＋, tab titles, saved addresses or theme matching, never navigation.

- **The notebook log no longer fills with `302 GET /`.** The readiness check every open page runs
  asked Jupyter for `/`, which it answers with a redirect logged at INFO. The notebook now probes
  `/api` instead, which Jupyter answers without logging. Other variants still probe `/`; a
  wrapped variant can choose its own path with `WRAPPER_HEALTH_PATH`.

- **JupyterLab defaults to its dark theme** in the notebook variant, matching code-server and the
  Console UI. Only the first-start seed changed: a booth home that already has a theme setting, or
  one chosen in Settings, keeps it. Web Preview's controls follow JupyterLab's theme, including a
  switch made while they are open; elsewhere they still follow the OS.

- **XFCE gets a more modern look, and a command to change it.** The `desktop-xfce` variant — and
  any Boothfile with `setup xfce`, via auto-selected `xfce` extensions — now defaults to
  Greybird-dark apps and window borders, Reversal-dark icons and the Gruppled White cursor
  (size 40), with a [Plank Reloaded](https://github.com/zquestz/plank-reloaded) dock (Matte
  theme, always visible) in place of XFCE's bottom launcher panel; the top panel stays.
  - New install-only theme packs, pinned to an upstream tag or commit. Only the default look is
    in the image (`reversal-icons`, `gruppled-cursors`); the rest are opt-in templates —
    `tela-icons`, `orchis-gtk`, `material-cursors` — that add to what `booth--theme` can switch
    to. `xfce-theme--setup.sh` is the one script that picks the defaults, and only in `/etc/xdg`,
    so a choice made later in Settings always wins.
  - **`booth--theme`** shows or switches the look from any shell in the booth, by type —
    `gtk`, `wm`, `icons`, `cursor`, `cursor-size`, `dock`, `dock-hide`:
    `booth--theme set icons Adwaita`, `booth--theme list cursor`, `booth--theme reset`. It
    writes what XFCE's own Settings would, and refuses a name that is not installed. XFCE only
    for now; on other desktops it says so.
  - `plank--setup.sh [VERSION]` installs from the plank-reloaded author's apt repo (amd64 and
    arm64; not covered by `APT_SNAPSHOT`, so pin with `xfce+plank:0.11.172-1`) and, on the first
    session per home, seeds the dock with the default terminal, Thunar, and whichever browsers and
    VS Code the booth has.
  - Opt out with `xfce~modern-theme` / `xfce~plank`.

- **Claude Code's status symbols render in XFCE's terminal.** FiraCode Nerd Font has no ⏵ ⏺ ⏸ ⎿
  (U+23xx), and nothing else installed did, so they showed as boxes. `xfce--setup.sh` now installs
  `fonts-symbola`, which fontconfig falls back to.

- **Desktop VS Code ships without GitHub Copilot — ~290 MB lighter.** The `code` package bundles
  Copilot as a built-in extension plus a native runtime (178 MB + 113 MB of a 971 MB install);
  `vscode--setup.sh` now removes both and the `code` wrapper seeds `"chat.disableAIFeatures":
  true` for new homes (without it, VS Code keeps trying to start the missing client and logs an
  error each launch). Applies to every desktop variant (xfce, kde, lxqt, wayland). To keep
  Copilot, select the new **`vscode-copilot`** template, which restores the two folders from the
  same VS Code version's `.deb`, or run `vscode--setup.sh --keep-copilot`. A `code` upgrade inside
  a booth brings the folders back; the setting keeps Copilot switched off either way.

- **Fixed: VS Code launched from the desktop, menu or dock aborted.** Current `code` packages ship
  `com.microsoft.VSCode.desktop` rather than `code.desktop`, so `vscode--setup.sh` never pointed
  the launcher at its `--no-sandbox` wrapper and Electron died ("Failed to move to new namespace",
  exit 133). It now rewrites whichever launchers exist, keeping each one's own arguments.

- **XFCE's terminal no longer asks before a multi-line or command-like paste.** xfce4-terminal's
  "Potentially Unsafe Paste" dialog is off by default in every XFCE booth (a system xfconf default
  set by `xfce--setup.sh`), since pasting install one-liners into a booth is routine. Turn it back
  on per user in xfce4-terminal's Preferences, or with
  `xfconf-query -c xfce4-terminal -p /misc-show-unsafe-paste-dialog -n -t bool -s true`.

- **Fixed: params on an auto-selected extension were silently dropped.** Naming an extension
  that its parent already auto-selects, with params — `xfce+plank:0.11.172-1` — kept the
  auto-select's defaults and discarded the values. Explicit params now win; naming it bare still
  changes nothing.

- **The desktop clipboard hint walks you to the clipboard, then gets out of the way.** The arrow
  pointing at noVNC's left-edge tab moves onto the Clipboard button once you open the bar from
  that tab ("Clipboard: paste here to send text into the booth"), and back to the tab if you
  close the bar. Opening the clipboard panel dismisses it for good, the same as its ×, both
  remembered per browser; noVNC's own open-at-startup and dragging the tab don't count. Left
  alone, it disappears one minute after first appearing, for that page view only — it returns on
  the next visit — but not once you've opened the bar from the tab. noVNC's clipboard panel
  heading also gains a right-aligned "Local ⇄ remote" label, and clicking the heading opens
  CodingBooth Help on its Clipboard tab — added from the overlay, not by patching the novnc
  package. Also fixed: moving or resizing noVNC's tab could bring back a hint you had already
  dismissed.

- **Alacritty and Kitty: `+default` extension to make either the desktop's default terminal.**
  `--select xfce/alacritty+default` (or `kde`/`lxqt`/`wayland`, either terminal) points the
  desktop's own "open a terminal" action at Alacritty/Kitty instead of its stock terminal, via
  a new `default-terminal--setup.sh` — the DE's own registry, not a replacement of the stock
  terminal (which stays installed and reachable). Each desktop keeps that preference somewhere
  different: XFCE's `~/.config/xfce4/helpers.rc` (`TerminalEmulator=`, which XFCE's own
  Ctrl+Alt+T also follows), KDE's `kdeglobals` (`TerminalApplication=`). KDE's Ctrl+Alt+T is
  Konsole's own global shortcut and ignores that key, so it is moved in `kglobalshortcutsrc`
  (Konsole's launch key → none, the terminal's `.desktop` → Ctrl+Alt+T). LXQt has no session-wide key that anything reads — the setting that
  matters is PCManFM-Qt's own `[System] Terminal=` (desktop right-click and "Open in Terminal"),
  seeded from the `/etc/xdg` copy so its wallpaper settings survive. LXQt's Ctrl+Alt+T is also
  bound to the chosen terminal: Ubuntu installs LXQt's default shortcuts one directory too deep
  (`/etc/xdg/lxqt/globalkeyshortcuts.conf/globalkeyshortcuts.conf`), so in these images it was
  bound to nothing at all. All written once at container start and never overwritten once set by
  hand, matching the font-seeding convention — except PCManFM-Qt's auto-saved `Terminal=xterm`
  fallback (xterm isn't installed), which counts as unset. labwc (Wayland) has no such
  registry: the terminal was hardcoded into `wayland--setup.sh`'s runtime-generated
  autostart/menu.xml, now read from `/opt/codingbooth/default-terminal` (falling back to
  `foot`) — a file rather than a profile.d export, because the desktop is launched through
  `runuser` without a login shell and never sources `/etc/profile.d`. labwc's built-in
  Super+Enter was hardcoded to `alacritty` (dead unless alacritty happened to be installed);
  `start-wayland` now writes an `rc.xml` that keeps labwc's default keybinds and points
  Super+Enter at the booth's terminal (foot when none was chosen) — regenerated only while it
  carries its `cb-generated` marker. On every desktop, Debian's generic `x-terminal-emulator` is
  pinned to the chosen terminal too (auto mode had kept foot / xfce4-terminal by priority).
  New complex tests, one per desktop variant:
  `tests/complex/test-boothfile-default-terminal-{xfce,kde,lxqt,wayland}`.

- **FreeLens: a Kubernetes IDE for desktop variants.** `--select freelens` (`setup freelens`)
  installs FreeLens, the maintained MIT-licensed fork of OpenLens, from its official GitHub
  release DEB (amd64 and arm64). It reads `$KUBECONFIG` / `~/.kube/config` like `kubectl`
  and `k9s`, runs with `--no-sandbox` as Electron needs in a container, and starts in a dark
  theme — `--theme light` or `--theme system` (template param `FREELENS_THEME`) to change it.
  The theme is only seeded when FreeLens has no config yet, so a change made inside the app
  sticks.

- **Console UI: `console.json` can force a pane, and several fixes.**
  - A pane in `.booth/console.json` with `"force": true` (alongside `"web": true`) now always
    opens the file's tabs, replacing whatever this browser saved for it; `"web": false` always
    keeps a pane a terminal. Without either, the file is still only a first-visit default. See
    `docs/BOOTH_CONSOLE.md` → *Forcing a Pane*.
  - A tab pointed at the Markdown viewer's port — typed in the address bar or opened from
    `console.json` — no longer shows nginx's 502; the viewer is started first, and several
    starting tabs no longer race each other onto the wrong tab while it starts.
  - `index.html` is served `Cache-Control: no-store`, so a booth reusing a port no longer loads
    a stale console from the browser's cache.
  - In foreground mode, the "Waiting for the booth…" / "Opened … in your browser" lines no
    longer land mid-line in the container's own output.

- **Alacritty and Kitty: alternate GPU-accelerated terminals for the desktop variants.**
  `--select alacritty` / `--select kitty` (`templates/desktops/`) install either terminal
  alongside a desktop variant's own default (xfce4-terminal, Konsole, qterminal, foot) — not
  a replacement. Both are OpenGL terminal emulators; a booth's desktop runs headless with no
  host GPU, so this only works because Mesa's `llvmpipe` software rasterizer gives `Xvnc` a
  working GL context (confirmed via `glxinfo -B`: GL 4.5 core, `direct rendering: Yes`). Each
  seeds `FiraCode Nerd Font Mono` on first container start (matching the desktop's built-in
  terminal), only if the config file doesn't already exist, and registers a desktop icon via
  `cb-desktop-icon.sh` (the same mechanism Firefox/GIMP/Inkscape use), so it's discoverable
  without already knowing the command name. Alacritty now also pulls in `ncurses-term`: Ubuntu's
  `alacritty` package ships no terminfo entry of its own, so `TERM=alacritty` had no matching
  terminfo and could confuse programs that do a strict terminfo lookup. **Kitty is not taken from
  apt:** Ubuntu 24.04's `kitty` is 0.32.2, and its security fixes reach Ubuntu Pro (ESM Apps)
  only — the public package is open to CVE-2026-72913 (fixed upstream in 0.48.2; displaying
  untrusted output can run commands through Kitty's `@kitty-echo`/`@kitty-ssh` escape handlers),
  CVE-2026-42850 and CVE-2026-33642. `kitty--setup.sh` instead installs the upstream **0.49.1**
  release into `/opt/kitty`, verified against SHA256s pinned in the script (taken from the
  GPG-signed release assets), and places Kitty's own `xterm-kitty` terminfo in `/etc/terminfo`.
  `--version X --sha256 H` installs a different release; a version without a checksum is
  refused. Untested on arm64. New example:
  `examples/workspaces/desktop-terminals-example`. See `docs/MODERN_UX.md` for the background —
  suggestion #1 from a review of Omarchy-inspired desktop UX ideas.

- **Console UI and wrapped variants: a "Full screen" toggle, and a clipboard fix for
  desktop/code-server/notebook variants.** A browser tab reserves shortcuts like Ctrl+W and
  Ctrl+T for itself, so they never reached the terminal or remote desktop underneath — no
  page-level `preventDefault()` can win them back. A new **Full screen** button (console
  UI toolbar, and the lifecycle panel on wrapped variants) requests fullscreen plus the
  Keyboard Lock API so those combos pass through instead. It locks only the keys shortcuts are
  built from (letters, digits, punctuation, navigation, F1–F12, modifiers), so PrintScreen and
  the media/volume keys still reach the host while it is on; it only appears in Chromium-based
  browsers, since Keyboard Lock has no Firefox/Safari equivalent. Separately, the overlay
  iframe that wraps desktop/code-server/notebook variants now grants
  `clipboard-read`/`clipboard-write`, which was silently blocking native Clipboard API access
  regardless of what the inner service (noVNC included) tried to do with it.

- **Profiles: env files are checked against git, list collisions are refused, and the env filename changed.**
  `--profile` / `BOOTH_PROFILES` selects named overlays of `.booth/config.toml`
  and `.booth/.env` (`.booth/<name>--config.toml` and a per-profile env file).
  Three changes to how that works:
  - The per-profile env file is now **`.booth/.<name>--env`** (was
    `.env--<name>`). The old name is no longer recognised — rename any you have.
  - Booth now **refuses to run** if a selected profile's env file is not
    gitignored, exactly as it already did for the base `.booth/.env`. Before, a
    profile env file was passed to Docker unchecked, even when the base `.env` was
    ignored. Add `.*--env` to `.booth/.gitignore`. A file git already tracks is
    refused too.
  - An overlay's `run-args`, `build-args` or `common-args` that **collide** with an
    earlier layer are now an error. Overlay lists are added to the base, so a
    repeated claim used to be settled by whichever layer handled the flag — Docker
    kept the last `-e`, booth silently kept the first bind mount, a repeated `-p`
    published both. Booth now stops and names both entries when an overlay repeats
    an `-e` / `-l` / `--build-arg` name, a mount target, or a published host or
    container port with a different value. Identical repeats are fine; scalars,
    `cmds` and env files still override as before; nothing changes with no profile
    selected, or for a repeat inside a single file.

  New guide `docs/BOOTH_PROFILES.md` documents the feature, including how base,
  `default`, several profiles, `CB_*` variables and the command line combine, and
  which repeated entries are refused. `booth help` now lists `--profile`. Worth
  knowing: `egress-allowlist` in an overlay replaces the base list rather than
  adding to it, and only `--profile dev` is read, not `--profile=dev`. New tests
  pin the merge rules and fail if a list-typed config key is added without a
  declared rule.

- **Experimental: Podman as an alternative container engine.** `--engine podman`
  (also `CB_ENGINE` and `engine = "podman"` in `.booth/config.toml`) runs booths
  on Podman instead of Docker; the `booth config` TUI has an engine field too.
  With nothing chosen, Docker is used, and Podman only when `docker` is not
  installed but `podman` is. This is Phases 1–4 of `docs/PODMAN_SUPPORT.md` and is
  still being developed: it may not have feature parity with Docker.
  `--dind --engine podman` now runs a nested-Podman sidecar
  (`quay.io/podman/stable` running `podman system service`) in place of
  `docker:dind`, which has no Podman equivalent — `docker build`, `docker run`
  and `docker-compose` (including multi-container bridge networking and
  inter-container DNS) are verified working through it end to end, and so is kind
  (`examples/workspaces/kind-example` creates a cluster, deploys and serves a real
  pod); Appwrite through it is untested. This replaces the earlier outright refusal of
  `--dind --engine podman`, which is gone; a `--dind`-specific experimental
  warning is printed instead. Every booth now gets a `BOOTH_ENGINE` env var
  (`docker` or `podman`) so scripts inside it can tell which engine started it.
  `build/build-all.sh` now also copies each built image into Podman's store
  (`docker save | podman load`); `--docker-only` skips that, `--podman-only` only
  copies what is already built. `booth--expose`
  tunnels and `booth expose list` work on a Podman booth (they use the engine the
  booth was started with). Podman builds pass `--format docker` (Buildah's default image
  format ignores the Dockerfile `SHELL`, which every variant relies on), and
  rootless Podman runs with `--userns=keep-id` so your host UID matches `coder`
  and `.booth/.tmp` stays writable — without it a booth could not shut down —
  and lets `coder` bind ports below 1024 as it can under Docker.
  `--silence-build` now genuinely hides a Podman build too: Buildah's `STEP n/m`
  headers and every `RUN` step's own output land on stdout, not stderr, and used
  to print live regardless of the flag; both streams are captured now, and the
  same one-line ticking status a silent Docker build shows renders on Podman as
  well.
  `booth list`/`stop`/`start`/`restart`/`remove`/`prune`/`message`/`expose list`
  take no `--engine`: with no engine chosen and both installed they look at
  Docker and Podman together (`booth list` gains an `ENGINE` column) and act on
  the engine that owns the booth; `CB_ENGINE` narrows them to one. `booth shell`
  and `booth exec` still look at one engine. The Linux rootless-Docker refusal
  does not apply when the engine is Podman.

- **Code-server now includes CodingBooth: Web Preview.** Open a booth server by
  port or `http://booth:<port>/` in independent editor tabs, arrange previews
  beside code, navigate, reload, or open the page in a browser. External URLs,
  bare domains, and Google searches follow the console panel's address rules.
  Preview addresses and search text restore with editor tabs. The authenticated
  proxy shares the console panel's best-effort URL rewriting, including assets
  and API paths, while preserving code-server's authentication and WebSocket
  support.

- **Host requirements are spelled out, and Linux rootless Docker is refused.**
  The installer still installs without Docker, but now reports bash/curl/docker
  and warns on Linux rootless Docker or userns-remap. `booth` / `booth build`
  refuse to start in those modes (they map the host user to root, so a separate
  `coder` user cannot be created). macOS/Windows Docker Desktop and Linux
  rootful Docker are unchanged. `--rootless` (also `CB_ROOTLESS` /
  `rootless = true` in config.toml) skips the refusal; that path is
  unsupported. README, the site, `docs/BOOTH_INSTALL.md`, and
  `docs/AGENT_SETUP.md` now say the same thing.

- **Fixed mouse-wheel scroll in the Console UI paging through command history
  instead of scrolling overflowed terminal output.** Every pane runs its
  shell inside tmux, which keeps its whole display on the terminal's
  alternate screen; with tmux's own mouse mode left at its default (off), it
  never asked the browser's terminal for real mouse reporting, so scrolling
  fell back to xterm.js's alt-screen behavior of sending Up/Down key presses
  straight to bash — scroll up recalled an older command, scroll down a
  newer one. tmux's mouse mode is now on system-wide, so tmux claims wheel
  events itself and scrolls the pane's own history instead.

- **viewmd no longer starts with the Console UI.** It is still installed;
  start it from a shell (`viewmd --md README.md`, or `--daemon` /
  `--expose`), or click the document icon, which starts `viewmd --daemon`
  if nothing is already serving on :8765. The icon's tooltip is now
  "Markdown viewer" / "Close Markdown viewer" (it used to share
  "Back to terminal" with the globe).

- **Click-drag in the Console UI keeps a selection you can copy.** Turning
  tmux mouse mode on for the wheel also handed left-drag to tmux, whose
  default is copy-pipe-and-cancel: the highlight vanished on mouse-up, and
  ttyd never honours OSC 52 so that copy never reached the host clipboard.
  Left-drag / double-click / triple-click are unbound in tmux; the pane
  page sets xterm.js's Shift-drag predicate so a regular drag keeps a
  browser selection and Ctrl+C / Cmd+C / right-click copy work. The wheel
  still scrolls tmux history.

## 0.78.0

- **Bare runtime env passthrough now skips variables that are truly unset.**
  `run-args = ["-e", "NAME"]` and `["--env", "NAME"]` are passed to Docker
  only when `NAME` exists in the host environment. Empty-but-set variables
  still pass through, and explicit assignments such as `NAME=` or `NAME=value`
  are unchanged.

- **New "Grok Token Credential" extension authenticates via `XAI_API_KEY`,
  alongside the existing host-file-mount extension.** The existing "Grok
  Build Credentials" extension bind-mounts `~/.grok/auth.json` and
  `~/.grok/config.toml` from the host (the default, still auto-selected).
  The new extension instead passes `XAI_API_KEY` through from `.booth/.env`
  (a console.x.ai API key). It is opt-in (`auto-select = false`). Grok
  prefers a session in `auth.json` over the API key, so select it *instead*
  of the file mount: `grok+token-credential~credential`. Unset, the
  variable expands to empty, so selecting it without a key configured stays
  harmless.

- **New "Claude Code Token Credential" extension authenticates via
  `CLAUDE_CODE_OAUTH_TOKEN`, alongside the existing host-file-mount
  extension.** The existing "Claude Code Credentials" extension bind-mounts
  `~/.claude.json` and `~/.claude/.credentials.json` from the host, which
  depends on those exact paths existing and being readable on the host --
  no good on a host with no `~/.claude` files at all (CI, a remote/headless
  box). The new extension instead passes `CLAUDE_CODE_OAUTH_TOKEN` through
  from `.booth/.env` (generate it once on the host with `claude
  setup-token`, which requires a Pro/Max/Team/Enterprise subscription, not
  API/console billing). It is opt-in (`auto-select = false`) since the
  file-mount extension remains the default; unset, the variable expands to
  empty, so selecting it without a token configured stays harmless.

- **New `--browser-port <n|+OFFSET>` flag picks which port `--browser` opens,
  instead of always the booth's own port.** A booth running a dev server on a
  published port other than its own front door — e.g. `-p +80:8080` on a booth
  at port 24000, reachable at 24080 — can now open that with `--browser-port
  +80` instead of the booth's own UI. `+OFFSET` uses the same arithmetic as a
  `+OFFSET` run-arg, counted from `--offset-base`. Also settable via
  `CB_BROWSER_PORT` or `browser-port` in `config.toml`. See
  [Opening a different port](BOOTH_RUN.md#opening-the-browser).

- **Tests resolve the booth they run through one shared helper,
  `tests/booth-bin--source.sh`, instead of 118 copies of the same broken line.**
  Every test used to pick its binary with `[ -x "$REPO_ROOT/codingbooth" ]`,
  which is always false on Windows: `build/cli-build.sh` writes the host build
  to `codingbooth.exe` there, and the extensionless `codingbooth` beside it is
  the Linux cross-build, not executable on the host. So every test silently fell
  through to the `booth` wrapper — which runs a *release* binary, and a release
  binary's version picks the base image tag. That is what made a 0.78.0 tree
  build `FROM nawaman/codingbooth:base-0.77.0` and fail on setups added after
  0.77.0 (`pg-ext--install.sh: command not found`), with nothing in the output
  pointing at the real cause. `resolve_booth_bin` returns the local build, or
  the nearest wrapper when there is none; `find_local_booth_build` returns only
  the real CLI, for callers that read `version` or need a subcommand a given
  release may not have. The walk stops at the checkout root, so a linked
  worktree never picks up the main clone's binary. The 17 example tests that
  checked the wrapper *first* — and so never ran a local build on any platform —
  now use the same order as everything else.

- **Catalog version pins refreshed for 0.78.0.** Script defaults/fallbacks,
  template defaults, and suggests lists now agree on current stables: buf
  `1.73.0`, PostgREST `16.3`, Kotlin `2.4.20`, lazysql `0.5.7`, lazygit
  `0.65.1`, Fira Code Nerd Font `3.5.1`, Scala `3.9.0`, Julia `1.13.0`.

- **Fixed the base image's arm64 build failing on `just--setup.sh`.** Cross-building
  `linux/arm64` under QEMU emulation made GNU tar fail extracting the `just` release
  tarball's `completions/` directory (`tar: completions/just.zsh: Cannot open: Invalid
  argument`) — a QEMU-user-emulation/tar interaction, not a corrupt archive. Those
  completion files were never used anyway (bash completion is generated separately via
  `just --completions bash`), so the fix extracts only the `just` binary member instead
  of the whole tarball.

- **Every example workspace's `Justfile` now auto-wraps its recipes in
  `./booth exec --run --` when run from the host, so `just <recipe>` works
  the same whether you're inside the booth or not.** A `run` variable
  (`run := if env("BOOTH_CONTAINER_NAME", "") == "" { "./booth exec --run --" } else { "" }`)
  resolves to nothing once already inside a booth (`BOOTH_CONTAINER_NAME` is
  set there — the same marker the `booth` wrapper itself uses for nested-booth
  detection), so recipe bodies are unchanged for the existing inside-the-booth
  workflow. Compound/multi-step recipe bodies (`npm install && npm start`,
  `pip install -r requirements.txt` followed by a server) are collapsed into a
  single `bash -c '...'` invocation so the whole step runs as one `exec`
  call — a bare prefix would otherwise only wrap the first sub-command and
  leak the rest onto the host shell. A second `run-in-booth` variable
  (`--run --keep-alive --`) is used instead wherever a recipe starts something
  meant to outlive the command itself (a DinD sidecar, a self-daemonizing
  dev server) — a plain `--run` would tear the booth, and whatever it just
  started, down again the moment the script returns. A few recipes are left
  unwrapped on purpose: ones that drive a booth's desktop directly (Wails'
  `run`, the Android emulator flow) have nothing for a fresh ephemeral booth
  to show, and `wails-example`'s `build-ios` only ever runs on a macOS host.

- **New `postgresql+pg-ext-pkg` extension enables common PostgreSQL extensions
  (experimental).** `postgresql+pg-ext-pkg:pgvector,pg_trgm` apt-installs the
  packages behind each named extension (`pg_trgm`, `hstore`, `uuid-ossp`,
  `pgcrypto`, `btree_gist`, `citext`, `ltree`, `postgis`, `pgvector`,
  `pgrouting`) and enables them with `CREATE EXTENSION` once the server is up
  on container boot — there is no server running yet at build time to run
  that against.

- **New `postgrest` template runs PostgREST as a REST API over the booth's
  PostgreSQL (experimental).** Installs the static binary from GitHub
  releases; `+autostart` runs it after PostgreSQL is up, `+expose` publishes
  the port. Requests use the booth user as the anonymous role against schema
  public — fine for a disposable booth, not for production.

- **Penpot is a Tools catalog template (experimental).** `--select penpot` copies the
  official `penpotapp/backend` and `penpotapp/frontend` images into the
  booth (CloudBeaver-style `copy --from`, no Docker-in-Docker) and pulls
  in PostgreSQL and Redis. The design UI does not start or publish a port
  on its own — add `+autostart` to run it on boot and `+expose` to reach
  it from the host. First browser visit creates the account (email
  verification is off). Pin the image tag with `penpot:2.17.2`. Optional
  `+exporter` copies `penpotapp/exporter` (Playwright/Chromium, ~650MB)
  so File → Export works. Default port 19001. Tests:
  `test107-init-penpot.sh`.

- **The base variant console can now save its layout and Web view tabs back to `.booth/console.json`
  itself, via a new `--console-spec <shared|cache>` flag / `console-spec` config key, instead of
  only ever reading it.** `shared` saves to the same committable `.booth/console.json` described
  above, but needs `--writable-booth` since `.booth/` is otherwise bind-mounted read-only — without
  it a save fails cleanly (logged, not fatal) and the change still lives on in that browser's
  `localStorage`. `cache` saves to `.booth/.tmp/console.json` instead, which is always writable
  regardless of `--writable-booth` (the same always-read-write mount already used for session/idle/
  lifecycle state) but is never git-committed, for a "remember for my next session" without
  affecting teammates. Leaving it unset keeps today's read-only behavior exactly as before. Wired
  end-to-end: a new `AppConfig.ConsoleSpec` field (auto-picked-up by `ConfigKeys()`'s reflection, no
  extra work needed there), a CLI flag parsed the same way as the adjacent `--count-down-exit-code`,
  a `BOOTH_CONSOLE_SPEC` env var exported before `booth-message-api-server` starts (it forks a fresh
  handler per connection off its own environment snapshot, so anything exported after it starts
  would've been invisible to it — caught before it caused a live bug), a new
  `/booth-messages/api/console-config` POST route in that same Bash server that validates the body
  is a JSON object and writes it atomically (temp file + `mv`), and a debounced save from the
  front-end whenever layout or tabs change, suppressed until the page's own initial-load hydration
  finishes so a fresh load never immediately re-saves exactly what it just read. Locked in with a
  new dryrun test (CLI flag, config.toml key, and absence all produce/omit the right env var) plus
  the existing full suite. One accepted limitation, by design: `index.html` is rendered once at
  container boot and served static for the container's whole life, so a save updates the file on
  disk immediately but a currently-running container won't reflect it until restarted — matches the
  read-only file's own load-once behavior, and isn't worth an async-boot rework to avoid. See
  `docs/BOOTH_CONSOLE.md`.

- **Fixed a pane staying on its Web view tab, visually, after switching back to Terminal** — the
  header correctly reverted to "Session N", but the tab's content stayed stacked on top of the now-
  visible terminal underneath. `switchToTerminal` cleared the pane's `has-active-tab` class (which
  un-hides the terminal) but never cleared the web-tab iframe's own `is-active` class, a separate
  CSS rule keyed off the iframe itself that independently kept it `display: block`. Fixed by
  explicitly deactivating the active web-tab-frame there too; `activateTab` already recomputes
  `is-active` correctly the moment Web view is reopened, so nothing about the tab is lost — verified
  the full round trip (open a tab, back to terminal, back to the tab) live.

- **A project can now check in the base variant console's starting split layout and pre-opened Web
  view tabs, via `.booth/console.json`.** Layout name plus an arbitrary, per-pane list of tab
  addresses is genuinely structured data — not a string, bool, or flat list — so it doesn't fit
  `config.toml`'s scalar/list schema without real CLI changes. Rides the same mechanism
  `.booth/cache/` and `.booth/shared/` already use instead: `.booth/` is bind-mounted read-only into
  every booth already, so `start-ttyd-split` just reads the file directly at container start — no
  `docker -e`, no environment variable, no CLI changes at all. Validated as JSON via `jq` (already
  in the base image); a malformed file is logged and ignored rather than breaking the console, and
  is embedded into the page as inert `type="application/json"` text rather than a raw object
  literal, so even a validation gap can't take the page's own script down with a syntax error.
  Every tab address is parsed by the exact same parser the address bar itself uses, so anything that
  works typed in works here too (`:3000`, `myserver:9000`, `https://example.com`, ...). Strictly a
  *first-visit default*: the moment a pane is customized in a given browser (opened, a tab closed,
  whatever), that sticks in `localStorage` and wins over the file on every later load — editing the
  file doesn't retroactively change an already-customized console. See `docs/BOOTH_CONSOLE.md`.

- **Web view toolbar polish: Back/Forward now only appear where they can actually work, the "+" new-
  tab button moved to the left of the tab strip, the Markdown-view icon moved next to the
  Terminal/Web toggle, and Ctrl/Cmd-click on a link inside a booth-proxied tab now navigates that
  tab instead of opening a new browser tab.** Back/Forward were silently broken for every external
  tab — reading `.history` at all on a genuinely cross-origin iframe throws a `SecurityError`
  outright, not just "no history to go back to" — so they're now hidden entirely for those tabs
  instead of sitting there looking clickable and doing nothing; a booth (proxied, same-origin) tab's
  history is real and unaffected, buttons stay exactly as before. (A parent-tracked, address-bar-
  only history was tried and removed for external tabs: it can't see a link clicked *inside* a
  cross-origin page, which is how people actually browse one, so it stayed disabled for the common
  case anyway — not worth the complexity for what it bought.) The rewriting-caveat warning icon is
  booth-only for the same reason and moves with them. Ctrl/Cmd-click interception works the same
  way `applyIframeFallbackStyle` already does — injecting into the frame's own document — so it's
  also booth-only; a cross-origin tab's document is as unreachable as its history object.

- **A Web view tab's address bar now also accepts a bare `host:port` with no dot, and falls back to
  a Google search for anything that isn't a URL or recognizable host at all**, matching a real
  browser's omnibox. `myserver:3000` (no scheme, no dot — an internal/LAN-style name) resolves the
  same as any other external host; a bare single-label word with no port is still too ambiguous
  with a plain typo to treat as a host, so it — and anything else with no URL or host shape —
  becomes a query against `https://www.google.com/search?q=…&igu=1` instead of erroring. `igu=1` is
  Google's own undocumented flag that lets its results page be framed at all (it refuses by
  default, same as most sites); verified live, real results render inside the tab. The tab chip
  shows `Search: <query>`; the address bar shows the typed text itself, not the constructed URL.
  Needed storing a tab's resolved `src` explicitly rather than always re-deriving it (from
  port/path for a booth tab, or reusing `display` for a plain external one): a search tab's
  `display` is the raw typed text, not a URL, so it can't be recomputed from that on a reload —
  falls back to the old reconstruction for a tab saved before `src` was persisted.

- **A console pane's Web view tab now accepts any URL, not just a booth port.** Only host `booth`
  still routes through the `/proxy/{port}/` rewrite (and only over `http` — the proxy has no TLS);
  every other host, including `localhost`/`127.0.0.1`, now opens directly in the tab's iframe with
  no rewrite at all. `localhost`/`127.0.0.1` changed meaning as part of this: they used to be
  treated as this booth (a paste-friendly alias, since a dev server prints `http://localhost:3000`
  but means "this container"), and now mean the machine actually running the browser, same as
  typing them into any other address bar — so `https://localhost:...` also works now, since the
  restriction to `http` was specifically about the booth proxy's lack of TLS, not about localhost.
  A bare host with no scheme (`example.com`, `example.com/path`) assumes `https`; any scheme other
  than `http`/`https` (`javascript:`, `data:`, `ftp:`, ...) is refused outright, since the address
  becomes an iframe `src`. Fixed three places that used a tab's booth `port` as its "has this tab
  loaded anything" signal — an external tab legitimately has no port at all, so each was reading a
  fully-loaded external tab as still-empty: the has-content/warning-icon check, the Escape-cancels-
  a-blank-tab check, and reload persistence's stale-tab filter. All three now key off the tab's
  `display` instead, which is set for both booth and external tabs alike.

- **Each console pane's Web view can now hold more than one tab.** Previously a pane's Web view was
  a single target — typing a new address replaced whatever was open. The globe button's Web view
  now carries its own tab strip: any number of tabs, each with its own independently-mounted
  iframe, so switching between them is a visibility toggle, not a reload — a background tab keeps
  its scroll position, form state, and websockets. Tabs (and which one is active) persist in
  `localStorage` per pane and survive both a Terminal↔Web view toggle and a full page reload,
  restoring every previously-open tab's iframe. Opening Web view with no tabs yet, or closing the
  last one, leaves the terminal visible underneath rather than a blank pane. Fixed three real bugs
  surfaced while building this: a freshly-opened tab briefly showed the terminal through it instead
  of a blank page (the terminal was only hidden once the active tab had real content, not just an
  active tab); the address bar's blur handler unconditionally reset the field to the active tab's
  saved address, so clicking a fresh tab's own empty body — which blurs the input — wiped whatever
  was typed or prefilled, since a brand-new tab has no saved address to fall back to; and
  `flashAddrError`'s reserved-port rejection cleared the typed value and never restored it (only
  the placeholder came back), unlike the https-URL rejection, which already left the text alone.

- **Narrowed the ttyd Nerd Font race further: a pane's font now has to finish loading before its
  iframe even starts navigating**, not just before the fallback-then-swap flash gets corrected
  after the fact. The console shell itself — which renders before any pane's ttyd backend is even
  ready — now preloads and registers the same `@font-face` the pane's own `sub_filter` injects, and
  gates a pane's first navigation (and a Terminal↔Web view round trip) on `document.fonts.load()`
  resolving, capped at 2s so a stalled font can never block the terminal from appearing. By the
  time a pane's iframe is allowed to navigate, the font is normally already decoded and
  cache-resident, so the existing detect-and-`resize` correction rarely has anything left to
  correct. Caught a real bug in the first pass: the gate initially had no matching `@font-face`
  declared in the shell's own document, so `document.fonts.load()` had nothing to wait on and
  resolved immediately regardless of whether the font was actually ready.

- **A console pane's shell now survives a page reload instead of dying with the websocket.** ttyd
  spawns a fresh process for every connection, so a bare `bash -l` (in `start-ttyd-split`, and the
  `start-ttyd` fallback used when `BOOTH_WEB_SPLIT=false`) was killed outright the moment a reload
  or a dropped connection SIGHUPed it — taking down any foreground job, a dev server or a build,
  along with it — and reconnecting handed back an empty shell with no memory of what was running.
  Each pane's shell now lives inside `tmux new-session -A -s <pane>` instead: the tmux server holds
  the session independently of any one client, and `-A` reattaches an incoming connection to the
  existing session rather than replacing it, so a reload resumes exactly where it left off,
  scrollback included. tmux was already in the base image. Verified live: started a counting loop
  in a pane, hard-refreshed, and watched it resume mid-count rather than restart.

- **Fixed extra letter-spacing in the ttyd Nerd Font terminal that only went away after a hard
  refresh.** ttyd's bundled xterm.js measures its terminal cell width once, synchronously, against
  whatever font is actually rendering at that instant — usually the browser's fallback monospace,
  since the Nerd Font `@font-face` is still loading — and never re-measures once the real font
  swaps in. Every cell stayed sized for the fallback's wider advance width while the narrower Nerd
  Font glyphs rendered inside it, producing a visible gap between every character; a hard refresh
  only "fixed" it by the accident of the font already being cached by the time xterm measured.
  Both places that splice the Nerd Font in — `web-ttyd-split/nginx.conf.template`'s per-pane
  `sub_filter` and `ttyd-nerd-font-index--setup.sh`'s baked `index.html` (used when
  `BOOTH_WEB_SPLIT=false`) — now also inject a small script that detects the mismatch and corrects
  it. Getting there took three tries: calling xterm's own `_charSizeService.measure()` directly
  (once as a single attempt after `document.fonts.ready`, once debounced on xterm's `onRender`
  going quiet) corrupted the terminal — blank rows, or a stuck resize — whenever it landed while a
  reattached tmux pane was replaying its buffer, reproduced live. A JS-triggered `location.reload()`
  was tried next, on the theory that a manual hard refresh always fixes this; it doesn't reliably —
  the reloaded page can lose the same race again, with no way to retry in place. The fix that
  actually holds up: independently measure the loaded font with a throwaway canvas context (zero
  side effects), compare it to xterm's cached cell width, and when they disagree, dispatch a plain
  `resize` event — which drives ttyd's own window-resize handler, the same code path every browser
  window resize already exercises, rather than reaching into xterm's internals directly. Verified
  clean across repeated reattaches to the same live session (the scenario that broke both earlier
  attempts) with no reload and no rendering corruption.

- **Nerd Fonts served to the browser are now WOFF2, not the raw `.ttf`, cutting the transfer by
  roughly half.** `FiraCode Nerd Font Mono` is ~2.7MB per weight as a `.ttf` — mostly the thousands
  of icon glyphs Nerd Fonts patches into every font it ships, not the base typeface — and every
  extra millisecond spent fetching or decoding it widens the race the fix above corrects for.
  `fira-code-nerd-font--setup.sh` now also runs `woff2_compress` on the two weights the web terminal
  actually serves (Regular/Bold Mono), producing a `.woff2` sibling at roughly half the bytes
  (~1.2MB) alongside the `.ttf` it still installs for fontconfig/native apps. Every place that
  serves the font to a browser — `web-ttyd-split/nginx.conf.template`'s per-pane `sub_filter`,
  `ttyd-nerd-font-index--setup.sh`'s embedded data URI, and the codeserver/notebook wrapper's
  `WRAPPER_HEAD_INJECT` (`booth-message-codeserver-wrapped--setup.sh`,
  `booth-message-notebook-wrapped--setup.sh`) — now references the `.woff2` instead, and the three
  nginx-served paths also get a `<link rel="preload">` so the fetch starts the instant the
  document's `<head>` is parsed rather than waiting for CSS to discover it's needed. This narrows
  the race window; it doesn't close it — decoding a font is always asynchronous, however fast it's
  fetched — so the detect-and-`resize` fix above still does the actual correcting.

- **`shell` / `exec` accept `--code <path>` to target (or, with `--run`, create) a booth by the
  code path it was created from, instead of by name.** Alone, `--code` cascades the same way
  `--run` does for names: a running booth on that path is used as-is, a stopped one is started
  with `--run`, and a missing one is created there with `--run` (rooted at `--code` instead of the
  current directory). Combined with `--name` / a positional name, `--code` is not a narrowing
  search — one code directory can back any number of differently named booths — it's an identity
  check: if the named booth's own code path disagrees, the command refuses with a hard,
  unconditional error naming both paths. Unlike a `--port` create-flag mismatch, this is **not**
  affected by `--accept-existing` — a wrong code path means `--name` resolved to the wrong
  project, and there is no "connect anyway" for that. Unit tests cover the resolution cascade and
  the mismatch rules; complex test `tests/complex/test-connect-code-path/` exercises target-by-code,
  start-stopped, create-new-rooted-there, matching name+code, and the unconditional mismatch
  refusal (with and without `--accept-existing`). See `docs/BOOTH_CONNECT.md`.

- **Added five more database GUI/TUI clients as selectable templates:
  `lazysql`, `dblab`, `harlequin`, `sql-studio`, and `heidisql`.** All are
  opt-in only (`booth config --select <name>`), none baked into the base
  image. `lazysql` (jorgerojas26/lazysql) and `dblab` (danvergara/dblab) are
  Go TUI clients for MySQL/PostgreSQL/SQLite3/SQL Server; `dblab` is unusual
  among these tools in taking real `--host`/`--port`/`--user`/`--driver`
  connection flags directly, rather than only prompting interactively.
  `harlequin` (tconbeer/harlequin) is a Python SQL IDE installed into an
  isolated venv at `/opt/harlequin` (same pattern as `aider`); its own
  install covers SQLite and DuckDB, with Postgres/MySQL needing a separate
  adapter package noted in its summary, and it ships `hsql`, a
  non-interactive "run this SQL and exit" companion useful in scripts. Each
  of the four's setup script documents CodingBooth's own convention —
  `postgresql`/`mysql` grant the container user a passwordless local
  superuser role but create no database matching that user's name, so a
  connection needs to name one that actually exists (PostgreSQL's is always
  `postgres`).
  `sql-studio` (frectonz/sql-studio) is different in kind: a single Rust
  binary that serves a browser-based SQL explorer (SQLite, libSQL, Postgres,
  MySQL, DuckDB, ClickHouse, SQL Server, Parquet/CSV) rather than a
  terminal UI, so it gets the full `cloudbeaver`-style treatment — a `PORT`
  param, a `start-sql-studio` launcher, and a desktop icon (via
  `cb-web-icon.sh`). With no target on the command line (the icon's first
  click, or running `start-sql-studio` bare in a desktop session), it now
  asks via a `zenity` dialog what to open — a SQLite/DuckDB/CSV file
  (`zenity --file-selection`) or a Postgres/MySQL URL (pre-filled with
  CodingBooth's own-user/no-password/localhost convention) — falling back
  to sql-studio's own `sqlite preview` sample if zenity isn't installed
  (headless/`base` variant) or the dialog is cancelled. A caller-supplied
  path is passed straight through untouched — a fix along the way: the
  launcher used to unconditionally `cd` into its own state directory
  before running, which silently broke any relative path given to it.
  `heidisql` is HeidiSQL's native Linux build (still beta upstream),
  amd64-only like `dbeaver` (arm64 only has an unpackaged beta tarball,
  declared as `unsupported-arch` with a note pointing at `dbeaver`/
  `cloudbeaver` instead); its `.deb` also needs `libqt6pas6`, a dependency
  Ubuntu itself does not package, installed first from a separate release
  per HeidiSQL's own documented workaround
  (github.com/HeidiSQL/HeidiSQL/issues/2427). Tests:
  `tests/complex/test-boothfile-{lazysql,dblab,harlequin,sql-studio,heidisql}/`
  — each proves the tool does something real (a live query against a
  PostgreSQL server also installed in the test booth, an `hsql` query, an
  HTTP response, or a genuine `dpkg`-verified install), not just that a
  binary landed on `PATH`.

- **Added `sqluv`, a terminal UI SQL client, as a selectable tool template.**
  `sqluv` (github.com/nao1215/sqluv) queries MySQL, PostgreSQL, SQLite3, and
  SQL Server, plus local/HTTPS/S3 CSV/TSV/LTSV files, all through one TUI;
  connections are entered interactively and it remembers them for later
  launches. Unlike `lazygit`, it isn't baked into every booth by default —
  select it with `booth config --select sqluv` (or pin a version with
  `sqluv:0.4.8`). It has no CLI flags or documented config format for
  supplying a connection up front (its saved-connection store is internal
  and encrypts passwords), so this doesn't try to auto-wire it to any
  database also running in the booth; the setup script's closing summary
  just documents the convention CodingBooth's own `postgresql`/`mysql`
  setups already share — host `localhost`, user matching the container
  user, no password, default port — as a hint for the interactive prompt.
  Tests: `tests/complex/test-boothfile-sqluv/`.

- **The notebook variant's JupyterLab now renders the Fira Code Nerd Font
  too, in both its terminal and its file/notebook editors.** JupyterLab is
  wrapped by the same shared nginx layer as code-server, but its real UI
  lives at `/lab` (and nested paths under it), not the bare root — so this
  needed the shared wrapper's catch-all `location /` extended with the same
  `Accept-Encoding` fix and `@font-face` injection the exact-match `location
  = /` already had for code-server, plus nginx's own `gzip on;`/`gzip_types`
  so disabling `Accept-Encoding` to the upstream that broadly doesn't cost
  bandwidth on JupyterLab's much heavier JS bundle. `start-notebook-wrapped`
  injects the `@font-face` plus a `:root{--jp-code-font-family:...
  !important}` override (needed `!important` — JupyterLab's own theme CSS
  sets the same variable and loads after the injected style, same
  specificity, last one wins without it). That variable is what
  CodeMirror-based editors (file editor, notebook cells) read live, but
  JupyterLab's terminal is xterm.js rendered via canvas and resolves its
  font once at construction from an explicit settings key instead — found by
  testing in a real browser and seeing the CSS-only version of this fix
  leave the terminal's rendering unchanged. `notebook--setup.sh`'s startup
  script now also seeds that terminal-extension setting (and the matching
  fileeditor-extension one), the first time the booth starts, the same
  "write only if missing" pattern already used to seed the JupyterLab theme.
  Tests: `tests/basic/test025--notebook-nerd-font.sh`.

- **VS Code's editor pane — both code-server's and the desktop app's — now
  uses the Fira Code Nerd Font too, not just the integrated terminal.**
  `codeserver--setup.sh` and `vscode--setup.sh` only ever set
  `terminal.integrated.fontFamily`; the editor kept VS Code's default font,
  which has no Nerd Font glyphs, so text containing them (rare, but real —
  found by literally typing one into a file to check) still showed tofu
  boxes even after the terminal fix above. `editor.fontFamily` is now set
  alongside it in both. Verified in a browser with the font installed
  nowhere else: Monaco's actual text-rendering elements (`.view-line span`,
  not the `.monaco-editor` container, which only carries the UI chrome font)
  correctly resolve to `"FiraCode Nerd Font Mono"` once a real file is open.

- **The codeserver variant's integrated terminal now renders the Fira Code
  Nerd Font, and its welcome banner reliably shows up.** Two independent bugs,
  found while extending the `ttyd` fix above to code-server:
  - **Font**: code-server's terminal renders client-side in the browser via
    xterm.js, same as `ttyd` — `terminal.integrated.fontFamily` in
    settings.json only named the font. The shared `start-booth-wrapped` nginx
    layer (used by code-server and every other "wrapped" variant) now serves
    the font at `/booth-assets/fonts/` unconditionally, and a new opt-in
    `WRAPPER_HEAD_INJECT` env var lets a variant's start script
    `sub_filter`-inject arbitrary HTML into the wrapped root document's
    `<head>` — empty by default, a no-op for every wrapped service that
    doesn't set it. `start-codeserver-wrapped` sets it to the matching
    `@font-face` style. Needed the same `proxy_set_header Accept-Encoding
    "";` gzip fix as `ttyd`, scoped to the exact-match root location only so
    code-server's much heavier JS bundles still transfer compressed.
  - **Welcome banner**: `99z-cb--profile.sh` used to `export TIP_SHOWN=1`
    after printing its one-time banner. VS Code (and code-server) resolve
    what env vars your shell profile sets by spawning a *hidden* probe — an
    interactive login shell whose stdout is captured and parsed as JSON,
    never shown to any user — then seed every real terminal they open
    afterward with that captured environment. The exported flag got swept
    into that snapshot and pre-suppressed the banner in every terminal a
    user actually opened. `TIP_SHOWN` is no longer exported: a plain shell
    variable still dedupes `~/.bashrc`'s own re-source of
    `/etc/profile.d/*-cb-*.sh` within one process (a pre-existing double
    invocation), but is invisible to a spawned child's `process.env`, so it
    can't leak into the probe's snapshot.

  Tests: `tests/basic/test024--codeserver-terminal.sh`.

- **The base variant's built-in web terminal (`ttyd`) actually renders the
  Fira Code Nerd Font now, not just names it.** `ttyd`'s terminal paints in
  the visitor's own browser via canvas/WebGL, not in this container, so
  installing the font system-wide and passing `-t fontFamily=...` (an
  earlier pass at this) only *names* a font — it doesn't supply one, and a
  visitor's browser without that family installed silently fell back to its
  default monospace. Two real fixes, one per web UI mode:
  - split mode (the default): `start-ttyd-split`'s nginx layer now serves
    the font as a real, cacheable asset at `/booth-assets/fonts/` and
    `sub_filter`-injects an `@font-face` referencing it into each pane's
    HTML — one fetch shared by all 4 panes rather than each embedding its
    own copy. Getting this right needed `proxy_set_header Accept-Encoding
    "";` on each pane location: `sub_filter` silently no-ops on a
    gzip-compressed body, and a real browser (unlike plain `curl`) sends
    `Accept-Encoding: gzip` by default — the same fix the `/proxy/` location
    already carried.
  - non-split fallback (`BOOTH_WEB_SPLIT=false`): no nginx sits in front of
    bare `ttyd` there, so a new `ttyd-nerd-font-index--setup.sh` bakes a
    custom `ttyd` index.html with the font embedded as a data URI, handed to
    `ttyd -I`.

  `fira-code-nerd-font--setup.sh` still installs the font system-wide too, so
  the welcome banner's Nerd Font glyph shows up for base booths as well —
  but that install was never what made the browser rendering work.
  Verified against a real @font-face load in a browser with the font
  installed nowhere else (`document.fonts` + a canvas pixel comparison of a
  Nerd Font icon codepoint against a guaranteed-fallback font), not just a
  `-t` flag or a file-exists check. Tests:
  `tests/basic/test023--ttyd-nerd-font.sh`.

- **LXQt's qterminal now opens bash instead of falling back to `/bin/sh`.**
  `dbus-launch` doesn't carry `$SHELL` into the session it starts, so
  qterminal printed "Neither default shell nor $SHELL is set to a correct
  path" and fell back to a plain POSIX shell — no `.bashrc`, no aliases,
  none of the profile setup every other terminal gets. `lxqt--setup.sh`'s
  `xstartup` now exports `SHELL=/bin/bash` inside the dbus session itself.

- **VS Code's own integrated terminal now uses the Fira Code Nerd Font too.**
  The desktop-* variants' terminal apps got the font, but VS Code's built-in
  terminal panel — both the desktop app and code-server's browser terminal —
  never had `terminal.integrated.fontFamily` set, so it kept the default.
  `vscode--setup.sh`'s `code` launcher now seeds
  `~/.vscode-data/User/settings.json` with it on first run only (never
  overwriting a later change from Settings); `codeserver--setup.sh` now
  installs the font and adds the same key to the settings.json it already
  writes on every launch (unlike the other terminals, that file is fully
  regenerated each start, to keep `python.defaultInterpreterPath` tracking
  the live venv — so a manual font change there won't survive a restart,
  matching how every other setting in that file already behaves). Also
  fixes `fira-code-nerd-font--setup.sh` to install `fontconfig` itself
  when missing — code-server carries no desktop toolkit, so `fc-cache`
  wasn't guaranteed to exist and the install failed outright. Tests:
  `tests/complex/test-boothfile-{vscode,codeserver}-terminal-font`.

- **`setup fira-code-nerd-font`, `eclipse-import-project`, and
  `idea-import-project` are recognized as valid `setup` names again.**
  `cli/src/pkg/boothfile/builtin-scripts.txt` — the Boothfile compiler's
  generated allow-list — had drifted out of sync with
  `variants/base/setups/`, so a Boothfile referencing any of the three
  failed compilation with "unknown setup". Regenerated via
  `build/gen-builtin-scripts.sh`.

- **Every desktop variant's terminal ships with the Fira Code Nerd Font.**
  A new shared `fira-code-nerd-font--setup.sh` installs the Nerd
  Fonts-patched Fira Code family (glyph icons for prompts like starship,
  and tools like lsd/exa). Each desktop's own setup script seeds its
  terminal's font on first run only, so a later font change made by hand
  is never overwritten: XFCE's `xfce4-terminal` (`terminalrc`), KDE's
  Konsole (`Shell.profile`), LXQt's `qterminal` (`qterminal.ini`), and
  Wayland's `foot` (`foot.ini`). Covers both the `setup <desktop>` catalog
  templates and the matching prebuilt desktop-* variants. Tests:
  `tests/complex/test-boothfile-{xfce,kde,lxqt,wayland}-terminal-font`.

- **Every JetBrains IDE skips its first-run prompts by default.**
  `skip-first-run` (pre-answering the Trust-and-Open, Third-Party-Plugins,
  and Data-Sharing modals — never the licence agreement, which stays a
  human's click) already existed for IntelliJ as an opt-in extension; it's
  now `auto-select` there and added, also auto-selected, to CLion, GoLand,
  PhpStorm, PyCharm, Rider, RubyMine and WebStorm. The underlying
  `jetbrains-first-run` setup script was already IDE-agnostic (it loops over
  every JetBrains IDE the image has installed), so this is catalog wiring,
  not new script logic. Live-verified against a running PyCharm booth: with
  it applied, PyCharm opened straight to the editor with neither dialog
  shown, and the seeded "declined" data-sharing answer survived untouched.

- **Every JetBrains/Eclipse IDE opens its project on launch by default.**
  `idea+import-project` and `eclipse+import-project` are now `auto-select`
  — selecting `idea` or `eclipse` alone gets the hands-off launch behaviour
  without typing `+import-project`. The same "open `$CODE_DIR` when launched
  with no arguments" trick (already proven for IntelliJ) is now a catalog
  extension, auto-selected, for CLion, GoLand, PhpStorm, PyCharm, Rider,
  RubyMine and WebStorm too — every JetBrains IDE install shares the same
  `/opt/<ide>/<ide>-starter` layout the CLI shim and `.desktop` launcher both
  funnel through, so one shared script (`jetbrains-import-project`) patches
  it for any of them: `setup jetbrains-import-project <ide>`. Unlike IDEA,
  none of these pre-generate project files first — the Gradle-vs-Eclipse
  build-system prompt IDEA's extra `gradle idea` step dodges is a JVM-only
  problem; Python/Go/PHP/Ruby/C++/.NET projects have no equivalent ambiguity
  to resolve, and JetBrains IDEs need no separate workspace import the way
  Eclipse does. DataGrip is excluded (a DB tool, not project-based).

- **RubyMine installs again.** `jetbrains--setup.sh rubymine` downloaded from
  `download-cdn.jetbrains.com/ruby/...`, which 404s for the RubyMine tarball
  specifically (its `.sha256` is present there, the tarball is not). Switched
  to `download.jetbrains.com/ruby/...`, which redirects to a working signed
  CDN URL. Found while live-verifying the new RubyMine `import-project`
  extension above.

- **A template's `requires` is now honored when ordering Boothfile `setup`
  lines, not just for auto-selecting a missing dependency.** Selecting
  `aws-cdk` alongside `nodejs` (both leave Boothfile at the default order
  band) generated `setup aws-cdk` before `setup nodejs` — "aws-cdk" sorts
  before "nodejs" alphabetically, the tiebreak used when order is equal — so
  the build failed with "npm and node are required but not found" even
  though `aws-cdk`'s `template.toml` correctly declares
  `requires = ["nodejs"]`. Anyone hitting this was affected regardless of
  selection order, since the ordering step never consulted `requires` at
  all. Boothfile segments are now topologically sorted by `requires` (an
  extension's own `requires` counts too), with order/tiebreak only deciding
  between segments that have no dependency relationship.

- **Wails v3 is a catalog language (experimental).** `--select wails` installs the `wails3` CLI
  (`go install github.com/wailsapp/wails/v3/cmd/wails3@…`) and the Linux compile
  stack Wails v3 actually needs — GTK 4 and WebKitGTK 6.0 — and pulls in Go and
  Node.js. `wails3 build` produces a Linux GUI binary. Windows is a free
  cross-compile (`wails3 build GOOS=windows`); macOS and foreign-arch Linux
  take `+cross`, which adds Docker-in-Docker so `wails3 task setup:docker` can
  build the `wails-cross` image. `examples/workspaces/wails-example` is a
  counter on the xfce variant (`backend/` Go, `frontend/` UI), so `just run`
  opens the window. `+android` adds the SDK and NDK so
  `wails3 task android:build` can emit an APK;
  `examples/workspaces/wails-android-example` is that selection as an xfce booth
  with the emulator and KVM, so `just run` installs the APK on an AVD.
  iOS still needs a Mac with Xcode. WebKitGTK's
  bubblewrap sandbox cannot create user namespaces in a booth, so the template
  sets `WEBKIT_DISABLE_SANDBOX_THIS_IS_DANGEROUS=1` (same class of workaround as
  Chromium `--no-sandbox`). Pin with `wails:v3.0.0-beta.17`.

- **`booth config --web` is a browser equivalent of the Config TUI.** It
  serves the same template catalog and Config-tab fields at
  `http://127.0.0.1:<booth-port>/` (loopback, one-shot token). Save writes
  the same `.booth/` files as the TUI / `--no-tui`. The catalog is the
  loaded `TemplateRegistry` — category tabs are not hard-coded. A taken
  booth port is refused rather than stolen. See
  [config Web UI](BOOTH_CONFIG_WEB.md).

## 0.77.0

- **Appwrite admin create retries a slow first boot.** The health probe
  no longer lets curl retry on its own (that stacked with the wait loop).
  Creating the first account now retries a few times after the server
  answers.

- **Config TUI search ranks a name hit above a description hit.** Typing
  `python` used to focus Mojo first (alphabetical, and Mojo's blurb says
  "requires python"). Space then selected Mojo; the dependency prompt
  swallowed Ctrl+S. Name and display-name matches now sort above a match
  that only lives in the description.

- **Erlang/OTP 28 actually installs.** The 0.76.0 pin bump set the erlang
  template default and `OTP_DEFAULT_VERSION` to 28, but `erlang--setup.sh`
  still only accepted 25–27, so `setup elixir` (which auto-installs Erlang)
  and `setup erlang` failed with `Unsupported OTP version: 28`. 28 now uses
  the same RabbitMQ PPA pattern as 26/27 (`ppa:rabbitmq/rabbitmq-erlang-28`).

- **`install apt` retries a snapshot 5xx that apt-get treated as success.**
  `apt-get update --snapshot` exits 0 on `snapshot.ubuntu.com` 502/503
  (`W: Failed to fetch … ignored`). The following install then died with
  `Unable to locate package`, which is not retried — so a blip looked like
  a missing package (apt-example, turtle-example, systemlib-example).
  Update now fails closed on that warning so `cb_retry` actually runs.
  Tests: `test--apt-install-snapshot-fetch.sh`.

- **`install brew` no longer fails the image build on Linuxbrew
  caveats.** `brew install` of nginx / postgresql / redis on Linux often
  exits 1 after a successful install (systemd-only services, PATH
  shadows). `brew--install.sh` now treats that as a warning when
  `brew list` still shows every requested formula. Tests:
  `test--brew-install.sh`.

- **`python+conda+conda-pkg` packages are importable.** `setup conda`
  retargets `/opt/python` at the conda env, but `python--setup.sh`'s
  profile still put `/opt/venvs/pyX.Y/bin` first — the uv venv, which
  never saw `install conda numpy`. The series venv link is now retargeted
  at the conda env too.

- **AnythingLLM `+passwordless` skips the login password.** `--select
  anythingllm+passwordless` sets `AUTH_TOKEN` empty (AnythingLLM's
  `RequiresAuth` flag), strips a leftover `AUTH_TOKEN=` from `.env` on
  boot, and disables password protection on the running server. Not
  auto-select: with `+expose`, anyone who can reach the host port has
  full admin. Template params are `ANYTHINGLLM_VERSION`,
  `ANYTHINGLLM_PORT`, and `ANYTHINGLLM_HOST_PORT` (`+expose`). AnythingLLM
  env: `AUTH_TOKEN` (password), `JWT_SECRET` (set with a password),
  `STORAGE_DIR` (`~/.anythingllm`, `+persist`), `SERVER_PORT` and
  `ANYTHING_LLM_RUNTIME=docker` (set by `start-anythingllm`; filesystem
  agent needs `docker`). Host LM Studio:
  `http://host.docker.internal:1234/v1`. Tests:
  `test111-init-anythingllm.sh`.

- **AnythingLLM `+project-fs` bind-mounts the booth project into the
  file-system agent jail.** `--select anythingllm+project-fs` mounts the
  host project at `~/.anythingllm/anythingllm-fs/code` (run-args `-v @code:…`;
  `@code` is rewritten to the same host path as `/home/coder/code`). A
  symlink is not enough: AnythingLLM `realpath()`s and rejects targets
  outside the jail. `start-anythingllm` sets `ANYTHING_LLM_RUNTIME=docker`
  so the filesystem skill is offered, and `+project-fs` turns that skill
  on (it is off by default; `@agent list files` otherwise only searches
  empty workspace RAG). In chat: `@agent list files in code`. This is not
  workspace RAG and not `+persist`. Tests:
  `test111-init-anythingllm.sh`, `TestPrepareCommonArgs_RewritesAtCodeVolume`.

- **AnythingLLM is a catalog template.** `--select anythingllm` copies the
  official `mintplexlabs/anythingllm` image (default `1.16.1`) into the booth
  and installs `start-anythingllm`. Chat with documents using Ollama (already
  in this catalog) or a cloud provider — native in the booth, so
  `http://127.0.0.1:11434` just works. The server does not start or publish a
  port on its own: add `+autostart` to run it on boot and `+expose` to reach
  it from the host. `+persist` keeps `~/.anythingllm` in `.booth/cache` on
  this machine. Default UI port is `3001`. Pin with `anythingllm:1.16.1,13001`.
  `examples/workspaces/anythingllm-example` selects
  `anythingllm+autostart+expose+project-fs+passwordless` and checks `/api/ping` with `just run`.
  The UI works at `http://localhost:3001/` and in the globe pane
  (`http://booth:3001/`) — React Router basename follows `/proxy/<port>`,
  and pane-originated `/login` is redirected under that prefix so it does
  not nest the booth console in the iframe.
  Tests: `test111-init-anythingllm.sh`,
  `tests/complex/test-boothfile-anythingllm`.

- **AFFiNE Server starts Redis and runs Prisma without yarn.**
  The redis template only prepares `~/.redis` — it does not fork `redis-server`
  — so `affine-server+autostart` waited 60s, got connection refused, and
  exited; nginx then served 502 on `:13010`. `start-affine-server` now
  daemonizes Redis when nothing is listening. Official predeploy runs
  `yarn prisma migrate deploy`, but we COPY only `/app` from the Affine
  image (no yarn). The starter calls `prisma migrate deploy` from
  `node_modules/.bin` instead.

- **PostgreSQL startup reclaims a `booth-pgdata` volume owned by an old
  postgres UID.** The named volume is shared across booths; a later base
  image can ship `postgres` as a different uid (100 vs 112). The 0700
  data dir then made `cp pg_hba.conf` fail with `Permission denied`, and
  booth-entry's `set -e` took the whole container down. Startup now chowns
  `/var/lib/postgresql` when this image's postgres user cannot read it,
  and drops a stale `postmaster.pid` left by another container.

- **`copy --from=image:${ARG}` inlines the ARG at compile time.** Docker
  parses `--from` as a stage/image name before ARG expansion, so
  `copy --from=ghcr.io/toeverything/affine:${AFFINE_SERVER_VERSION}` reached
  the daemon as the literal tag `${AFFINE_SERVER_VERSION}` and failed with
  `invalid reference format`. The compiler now substitutes the Boothfile
  `arg NAME=value` default and errors if the ARG is missing. Hoppscotch's
  `hoppscotch/hoppscotch-frontend:${HOPPSCOTCH_VERSION}` and CloudBeaver's
  `dbeaver/cloudbeaver:${CLOUDBEAVER_VERSION}` had the same latent bug.

- **AFFiNE Desktop and AFFiNE Server are Tools catalog templates.**
  `--select affine-desktop` installs the AFFiNE Electron app (docs +
  whiteboard) on a desktop variant, AppImage from GitHub, same shape as
  Obsidian. Linux is x64 only — arm64 warns and skips; use affine-server
  or the host client instead. `--select affine-server` copies the official
  self-hosted image (`ghcr.io/toeverything/affine`) into the booth;
  PostgreSQL, Redis, and Node.js 22 are pulled in. The server does not
  start or publish a port on its own — add `+autostart` and `+expose`.
  First browser visit creates the admin account. Pin the desktop with
  `affine-desktop:0.27.4`; pin the server image with `affine-server:canary`
  (default `stable`). `AFFINE_SERVER_DATA` is `clean` (default, empty every
  booth), `seed` (`+seed`, home-seed snapshot, writes discarded), or
  `persist` (`+persist`, `.booth/cache`, writes survive on this machine).
  `examples/workspaces/affine-example` selects
  `affine-server+autostart+expose` so `just run` waits for the UI on
  :13010. Open the admin setup at `http://localhost:13010/admin/setup`
  (the globe pane cannot load Affine's `/admin/js/` SPA). Tests:
  `test109-init-affine-desktop.sh`, `test110-init-affine-server.sh`.

- **Hoppscotch is a catalog template.** `--select hoppscotch` copies the
  official `hoppscotch/hoppscotch-frontend` image (default `2026.8.0`) and
  serves the API client in the booth. No Postgres, OAuth, or admin dashboard —
  collections stay in the browser. A same-origin CORS proxy is bundled so
  requests to booth-local APIs work without the Hoppscotch Agent. Add
  `+autostart` to run it on boot and `+expose` to reach it from the host.
  Default UI port is `13000` (Hoppscotch's own 3000 collides with Node apps).
  Pin with `hoppscotch:2026.8.0,18000`. Tests: `test108-init-hoppscotch.sh`.

- **Config cycle fields take a mouse click on the option list.** Opening
  Variant (or Sudo, Egress Mode, and the other cycle fields) listed the
  values in the right panel, but `clickRightPanel` treated that pane as
  help-text-only, so a click on `notebook` did nothing — you had to cycle
  with the keys. The options are now hit-tested from the same pass that
  draws them (the `paramRowAt` pattern), and a click picks that value and
  commits, which is what Enter does after cycling there. While the field is
  being edited, `◄` `►` on the left row step the same way the arrow keys do
  (including wrap), instead of committing and re-opening the editor; and
  the help text yields so the option list stays on screen rather than
  clipping `desktop-wayland` and `terminal` off the bottom of a short
  terminal.

- **Appwrite CLI and self-hosted server are catalog templates.** `--select
  appwrite-cli` installs the official CLI from GitHub releases (`appwrite -v`).
  `--select appwrite-server` requires the CLI and installs `start-appwrite` /
  `stop-appwrite` for a self-hosted instance. Appwrite has no native install —
  the server is the official Docker Compose stack, so `+autostart` pulls in
  `dind` and `docker-compose` and starts it on boot; `+expose` publishes the
  console (default HTTP 8080 — the official installer CLI rejects ports
  longer than 4 digits, so 20080 cannot be passed through). First start
  wants about 4GB RAM. Pin with `appwrite-cli:27.3.0` and
  `appwrite-server:1.9.6`. `APPWRITE_DATA` is `clean` (default, empty every
  booth), `seed` (`+seed`, home-seed snapshot, writes discarded), or
  `persist` (`+persist`, `.booth/cache`, writes survive on this machine).
  `start-appwrite` dumps/restores Compose volumes through that tree because
  DinD cannot bind booth paths. First console user is
  `admin@example.com` / `password123`. `examples/workspaces/appwrite-example`
  selects `appwrite-server+autostart+expose` (clean) and checks CLI plus
  `/v1/health/version` with `just run`. Tests: `test107-init-appwrite.sh`.

- **The console globe bar prefills `http://booth` and keeps proxied apps
  inside the pane.** Clicking the globe opens the address box already set to
  `http://booth` with the cursor at the end, so the next keys are
  `:8080/` rather than the whole URL. A leading `:port` is accepted the same
  way. Proxied backends that `Location: /` (Appwrite's console does) used to
  resolve against the booth origin and recursively load the console UI in the
  iframe; nginx now rewrites those redirects under `/proxy/{port}/`. SPAs that
  then `fetch('/v1/…')` against the booth origin (same-origin Appwrite console)
  are forwarded to that proxy port when the Referer is a `/proxy/{port}/` pane,
  so the console gets JSON instead of the booth HTML and can finish loading.

- **The console has a Markdown-view shortcut.** Each pane's document icon
  opens the existing web view at `http://booth:8765` — viewmd, which the
  split UI now starts on that port against the project folder (`README.md`
  when present). Click again (or the terminal icon) to return to the
  session. Same path as typing `8765` in the globe bar; the nginx proxy
  also rewrites `"/api/` so viewmd's images resolve behind `/proxy/8765/`.

- **Mojo notebooks are a catalog extension.** `--select mojo+kernel` pulls
  Jupyter and registers a kernelspec named `mojo`. Modular's official
  notebooks are a Python kernel plus `import mojo.notebook` (`%%mojo` cells,
  each a complete program with `main()`); the extension auto-imports that
  magic so the first cell does not have to. The third-party `mojokernel`
  package is not used — it last shipped against Mojo 0.26 and has no
  linux/arm64 wheel. `examples/workspaces/mojo-example` includes
  `Factorial.ipynb`. Tests: `test106-init-mojo-kernel.sh`,
  `tests/complex/test-boothfile-mojo-nb-kernel`.

- **Mojo is a catalog language.** `--select mojo` installs the Mojo 1.0
  compiler (`pip install mojo` into booth Python) and a C++ compiler, and
  pulls in Python (`requires`). Pin with `mojo:1.0.0`. The official VS Code
  extension (`modular-mojotools.vscode-mojo`) auto-selects on codeserver/VS
  Code variants. `examples/workspaces/mojo-example` JIT-compiles a factorial
  with `just run 5`. Tests: `test105-init-mojo.sh`,
  `tests/setups/test--mojo-setup.sh`,
  `tests/complex/test-boothfile-mojo`.

## 0.76.0

- **Catalog version pins refreshed for 0.76.0.** Script defaults, template
  defaults, and GitHub-API fallbacks now agree on current stables, including
  the three script↔template drifts: Go `1.26.8` (N−1 of 1.27), Node.js `24`
  (current LTS), JDK `25`. Also Python `3.13.15`, kind `0.33.0`, PlantUML
  `1.2026.8`, Mermaid CLI `11.17.0`, Gradle `9.7.1`, Obsidian `1.13.8`, Julia
  `1.12.7`, Swift `6.3.3`, Scala `3.8.4` (N−1 of 3.9.0), Kafka `4.3.1`, PHP
  `8.4`, Ruby `3.4`, .NET `10.0`, Erlang/OTP `28`, Elm `0.19.2` (official
  linux x64/arm binaries), ReScript `12.3.1`, plus fallback/suggests bumps
  for buf, viewmd, Kotlin, Elixir, Exercism, Clojure, Wails v3
  `v3.0.0-beta.17`, Freeplane, and `gh`.

- **Apache mod_php, nginx php-fpm, and MongoDB auto-start are catalog
  extensions.** `--select apache+php` enables mod_php without reinstalling
  Apache (`setup apache --php-only`). `--select nginx+php-fpm` installs php-fpm
  and wires the default site (`setup nginx --fpm-only`) without reinstalling
  nginx. `--select mongodb+start` forks mongod on boot — mongodb--setup.sh only
  prepares `~/.mongodb`. LAMP / LEMP / WordPress examples wrap their demo
  `*-init` scripts as project-local templates; MEAN / MERN drop the duplicate
  mongod-start inits and select `mongodb+start`. Tests:
  `test102-init-apache-php.sh`, `test103-init-nginx-php-fpm.sh`,
  `test104-init-mongodb-start.sh`.

- **PHP Composer is a catalog extension.** `--select php+composer` installs
  Composer globally after PHP (`setup php --composer-only`), without reinstalling
  PHP — which is what a second `setup php --with-composer` would do, and which
  would also reset a pinned version to 8.4. Distinct from `+composer-install`,
  which runs `composer install` for a project's `composer.json`.
  `examples/workspaces/php-example` selects `php+composer`.
  `tests/config/test101-init-php-composer.sh` and
  `tests/setups/test--php-composer-only.sh` cover the Boothfile line and the
  `--composer-only` path.

- **Floci is a Tools catalog template.** `--select floci` installs the official
  [Floci](https://floci.io) CLI, a LocalStack-compatible local AWS emulator on
  port 4566 (no cloud account, no auth token). `floci start` needs Docker —
  `+autostart` pulls in `dind` and starts the emulator on boot; `+expose`
  publishes 4566 to the host. Dummy AWS keys are exported in every login shell,
  so `aws s3 mb s3://my-bucket` works once the emulator is up. Pin the CLI with
  `floci:0.2.1`. `examples/workspaces/floci-example` selects
  `aws-cli/floci+autostart+expose` and round-trips an S3 object with `just run`.

- **Config TUI tab clicks land on the tab you clicked.** The tab bar styles pad
  one column on each side, but the click map measured the unpadded names, so
  later tabs drifted left under the pointer — clicking the **T** of Tools
  selected AI Tools. Hit-testing now uses the same padded label the bar draws.

- **Thonny File → Open works over VNC.** Apt Thonny is 4.0.1, which calls
  zenity unless `file.avoid_zenity` is True — `file.use_zenity` is a later key
  and is ignored. Zenity over noVNC exits 255 (`This option is not available`),
  so the Open icon did nothing. `thonny--setup.sh` now wraps `/usr/local/bin/thonny`
  to set `avoid_zenity = True` on every launch (Tk dialogs, start folder
  `/home/coder/code`). `tests/setups/test--thonny-avoid-zenity.sh` locks the 4.0.1
  key.

- **Logo is an Education catalog template.** `--select logo` (plus `+autostart`
  / `+expose`) installs a web-served [JSLogo](https://github.com/inexorabletash/jslogo)
  editor on port 18610, same shape as Scratch and Excalidraw: `start-logo`,
  a desktop icon, vendored CodeMirror so the page does not fetch cdnjs.
  Hide the green turtle in a program with `hideturtle` (or `ht`).
  `examples/workspaces/turtle-example` selects it next to Python turtle so
  the same square, star, and tree exist in both languages.

- **Turtle example: Logo and Python turtle in one booth.**
  `examples/workspaces/turtle-example` is a classroom lab with the same
  square, star, and tree in Logo (`--select logo+autostart+expose`) and in
  Python turtle (Thonny + XFCE). Tcl/Tk and Xvfb are installed so
  `import turtle` works on booth Python. Try it with
  `booth example try turtle ./my-turtle` (once released) or
  `cd examples/workspaces/turtle-example && booth`.

- **Every booth now ships `lazygit`.** Installed into the base image by
  `variants/base/setups/lazygit--setup.sh`, so all variants inherit it — a
  terminal UI for git ([lazygit](https://github.com/jesseduffield/lazygit)).
  It is listed in the login welcome message next to `just`. `--select lazygit`
  still pins a version (`lazygit:0.65.0`); without a pin the setup resolves
  `latest`, with a fallback to 0.65.0 when the GitHub API cannot answer.
  `tests/basic/test022--lazygit.sh` guards PATH, version, the welcome line,
  and that the binary actually runs (`lazygit --config`).

- **Every booth now ships `just`.** Installed into the base image by
  `variants/base/setups/just--setup.sh`, so all variants inherit it — a command
  runner for project-scoped recipes ([Justfile](https://just.systems)). Create
  one with `just --init`, list recipes with `just --list`, run one with
  `just <recipe>`. It is listed in the login welcome message next to `viewmd`.
  `--select just` still pins a version (`just:1.58.0`); without a pin the setup
  resolves `latest`, with a fallback to 1.58.0 when the GitHub API cannot
  answer. `tests/basic/test021--just.sh` guards PATH, version, the welcome line,
  and that a recipe actually runs.

- **Example workspaces that have in-booth commands now ship a `Justfile`.**
  `just --list` is the front door; recipes wrap the existing scripts (`just run`,
  `just test`, `just start` / `just stop`, or `just server` / `just client` for
  MEAN/MERN/PERN). Empty, tooling-only, and autostart-stack examples are left
  without one. The original `./run-*.sh` scripts stay.

- **Popular is a short curated set, and two catalog tabs moved.** The Config TUI
  Popular chip (and `booth template list` without `--full`) now shows:
  Languages — `go`, `java`, `nodejs`, `python`, `rust`; Middlewares — `sqlite`;
  Tools — `lazygit`, `neovim`, `shell-history`; AI Tools — `claude-code`, `grok`.
  The Databases tab is **Middlewares** (`templates/middlewares/`). Browsers
  (`chromium`, `firefox`, `google-chrome`) now live under **Desktop** — there is
  no Browsers tab. **AI Tools** sits immediately after Tools. Filter chips are
  `1` All, `2` Popular, `3` Selected (`4` Local when the booth has project
  templates). The TUI opens on Popular, and a current pick is never hidden —
  reopening a booth that selected `kotlin` still shows `kotlin` on Languages.
  Everything else is still there under All / `--full`. See
  [config TUI](BOOTH_CONFIG_TUI.md).

- **Config TUI list filters sit on the search row, not as extra tabs.** Category
  tabs still partition the catalog. On those tabs the search row now ends with
  exclusive **All / Popular / Local / Selected** chips: Popular is the default
  (`primary = true` plus anything already selected, so an existing pick never
  disappears). All is the full category list. Local is templates merged from
  `.booth/templates/` and is hidden when the booth has none. Selected is the
  current picks. Typing still searches the whole tab, so a name the chip hid is
  findable; Esc restores the chip. The Config tab keeps a full-width search box.
  Click a chip or press `1`/`2`/`3` to switch; tabs that still have matches under
  a non-All chip are starred the same way a search stars them. See
  [config TUI](BOOTH_CONFIG_TUI.md).

- **The console globe bar is a full URL, host `booth` only.** Canonical form is
  `http://booth:3000/api/items`, which the pane maps to `/proxy/3000/api/items`.
  Shortcuts still work and rewrite on Enter: `3000`, `3000/api/items`, a
  localhost paste, the old `booth:3000/…` chip form, or (once a port is open)
  `/api/items`. Any other host is refused. `https://booth:…` is parsed so the
  shape is reserved, but refused until the proxy speaks TLS. The bar stays
  visible in web view so a `Cannot GET /` is editable. In web view the globe
  becomes a terminal icon (rounded square with `>`) at the front of the bar,
  in the same accent blue as the globe, that returns to the session; `←` / `→`
  walk iframe history; a page-icon before the bar shows the document title on
  hover. Open-in-new-tab follows the current path. Reserved
  booth ports `10000–10007` still refuse.

## 0.75.0

- **`exec` / `shell --silence-build` hides the `--run` bring-up.** `booth exec --silence-build --run -- ./build.sh` used to fail with `flag provided but not defined: -silence-build`. The flag is now accepted (aliases: `--quiet`, `-q`) and quiets the whole auto-start: no "starting one with booth run", no port-selection banner, no daemon banner / visit URL / container id, no "Stopping booth" or `docker stop` name echo. The command's own output is what you see. A long first image build still draws the one-line `--silence-build` progress spinner; a failed build still dumps the log. Internally this forwards `booth run --quiet`, which implies `--silence-build --no-browser` so a command-only `--run` does not open a browser or wait on the UI. `booth --silence-build --daemon` is unchanged — it still prints the URL. Unit tests cover flag parse and argv forwarding; `tests/dryrun/test031--quiet-daemon.sh` locks the banner-free daemon dryrun. See `docs/BOOTH_CONNECT.md`.

- **The same outage would have taken out a third of the catalog's downloads.** The retry above
  covers the package managers; `curl` needed nothing built, because `--retry` already handles the
  failures that matter — 408, 429, 5xx and connection/timeout errors. The gap was that only 18 of
  the catalog's 169 network calls passed it. All 169 do now.

  Two flag sets, chosen per call site rather than pasted uniformly. A plain download gets
  `--retry 5 --retry-delay 3 --retry-all-errors`. A probe, an optional fetch, or a call whose
  failure feeds a fallback gets `--retry 3 --retry-delay 2` and deliberately **no**
  `--retry-all-errors`, so a 404 still fails on the first call and the fallback fires as fast as it
  did before — `mkcert--setup.sh` dropping to its pinned version, `grok--setup.sh` to its secondary
  URL, `jetbrains--setup.sh` treating a missing `.sha` as optional.

  Fourteen call sites piped curl straight into a consumer, which a retry quietly breaks: curl
  restarts a retried transfer from the beginning, so anything already reading the stream gets the
  truncated first attempt *and then* the whole body. Harmless for `| sed` taking one match, not
  harmless for `| gpg --dearmor` (a corrupt keyring), `| dd of=` (a corrupt file), or `| bash`,
  which executes what it has already read — a mid-transfer failure runs half an installer and the
  retry then runs all of it. Those now download to a temp file first and feed the file: the apt
  signing keys for Azure CLI, Google Cloud, VS Code, MongoDB, Redis and Docker Compose; the GitHub
  CLI keyring (`-o` instead of `| dd of=`); and the ghcup, uv, rustup, Homebrew, code-server and
  **jbang** installers.

  Homebrew's was the worst of them: `bash -c "$(curl ...)"` discards curl's exit status entirely, so
  a transfer that died half way still yielded the bytes received and bash ran that truncated
  installer as if nothing were wrong. It now fails the setup instead.

  `tests/setups/test--curl-retry.sh` asserts both rules over every setup script — every network curl
  carries `--retry`, and none is piped into `bash`, `sh`, `gpg` or `dd` — so a newly added setup is
  covered the moment it lands.

- **A registry having a bad minute failed the whole image build.** A Microsoft Marketplace `503`
  failed five consecutive builds of `tests/complex/test-boothfile-code-extension` while the Open VSX
  half of the same run succeeded every time; the suite's own retry, three minutes later, passed
  clean. Nothing was wrong with the Boothfile, the id, or the image — the marketplace was briefly
  down, and neither `code --install-extension` nor any of the package managers retries on its own.

  A new `variants/base/setups/libs/retry-source.sh` supplies `cb_retry`, and every `*--install.sh`
  now routes its network-bound call through it: `apt`, `pip`, `uv`, `npm`, `yarn`, `bun`, `deno`,
  `deno-pkg`, `gem`, `cargo`, `brew`, `conda`, `cabal`, `conan`, `hex`, `luarocks`, `dotnet`, `pecl`,
  and both editor paths for `code-extension`. Three attempts with a growing backoff, and the
  command's own exit status and error output are passed through unchanged.

  It retries **only** what a second attempt can plausibly clear — an HTTP 5xx or 429, a dropped
  connection, a DNS blip, in the wording each ecosystem happens to use. A rejected package still
  fails on the very first call: `Unable to locate package`, `No matching distribution`, `404 Not
  Found` and their kin read the same on every attempt, so retrying them would only make each typo
  cost the full backoff before the build says so — and `install code-extension` promises a fast hard
  error on a bad id. Output streams live through the retry rather than being buffered, so a long
  `cargo install` still shows progress.

  `go--install.sh` keeps the hand-rolled retry it already had for `proxy.golang.org`, and
  `jetbrains-plugin--install.sh` uses curl's own `--retry`; both are declared as such in
  `tests/setups/test--install-retry.sh`, which asserts that every *other* install script routes
  through `cb_retry` — so a newly added one is covered without editing the test. `mvn--setup.sh` and
  `gradle--setup.sh` picked up the `--retry 5 --retry-delay 3 --retry-all-errors` that the rest of
  the download-based setups already used.

- **`android-example` was unusable on Apple Silicon, and the emulator crashed cryptically when
  forced.** `android-sdk--setup.sh` warns and skips the entire SDK on arm64 — correct, since Google
  only publishes it for linux x86_64 — but that made the example's SDK, build-tools, and `adb` all
  simply absent on an Apple Silicon Mac, with no way to build or test an APK at all.

  `examples/workspaces/android-example/.booth/config.toml` now forces `--platform linux/amd64` on
  both `run-args` and `build-args` by default (overridable via `CB_ANDROID_PLATFORM`, e.g. for an
  arm64 CI runner that wants the fast native skip back). Verified end-to-end: `sdkmanager`, `aapt2`,
  `d8`, `apksigner` all install and run under Docker Desktop's amd64 emulation, and `build-apk.sh`
  produces a real signed, installable APK. On a real amd64 host this is a no-op.

  The Android **emulator** itself does not work under this workaround — confirmed as three distinct
  crashes across Docker Desktop's Rosetta and QEMU backends (an unimplemented-syscall abort, a
  `ptrace` `ENOSYS` abort, and a hang resolving the virtual modem's address) — the emulator embeds
  its own hypervisor and GUI, both of which hit syscalls neither translation backend fully
  implements. `cb-android-emulator` (generated by `android-emulator--setup.sh`, shared by every
  project that installs the emulator) now detects that condition at launch and refuses with a clear
  explanation — naming the project's `device-connect.sh` real-device helper when one exists — instead
  of crashing into a wall of QEMU/Qt internals. A new `device-connect.sh` in `android-example` pairs
  and connects to a real Android device over Wi-Fi debugging instead, verified by building,
  installing, and launching the example's APK on real hardware.

- **The browser opened onto `502 Bad Gateway`.** `booth run` waits for the booth to answer before
  handing the URL to a browser, and the wait was asking the wrong door. It probed the booth's root,
  which nginx answers by itself — the terminal UI's root is a file on disk, and a wrapped variant's
  is a bare `return 302 /booth`. Both come back the instant nginx binds, with ttyd or code-server
  behind it still starting, so the wait ended early and the page that opened filled its frames with
  nginx's error page.

  Measured on a notebook booth: nginx answered at 1.44s, JupyterLab at 3.41s. Every run had a
  two-second window in which the browser could open on nothing. The terminal variant has the same
  gap, narrower — its four panes point at `/s1/`…`/s4/`, so it shows the 502 four times over.

  The wait now probes [`/__booth/health`](BOOTH_HEALTH.md), which proxies through to the service
  behind nginx and is the only answer that means the booth is up. That endpoint existed already, on
  the wrapped variants; the terminal variant now serves it too, probing session 1's ttyd. The same
  booth now opens at 3.55s — after JupyterLab, not before it.

  A host-side wait only covers startup, so the booth's own UI now polls the same endpoint. A page
  opened before the booth is ready, or still open across a `booth restart`, shows a "starting the
  booth" panel and loads its terminals or editor once they are actually there, instead of leaving
  nginx's error page on screen. Shared by every variant as
  `variants/base/setups/booth-ready.js`; see [BOOTH_UI_OVERLAY.md](BOOTH_UI_OVERLAY.md).

- **The Android emulator tests were opt-in, so they never ran.** `test-avd-persistence` and the
  android-example's `inBooth-test003` both required `CB_ANDROID_EMULATOR_TEST=1`, and nothing in the
  repo ever set it — no runner, no workflow. A full `run-automate-tests.sh` reported them as skipped
  and moved on.

  That is the wrong default for these two in particular. `test-avd-persistence` covers the one claim
  about `avd-cache` that nothing else can see: the emulator does not write a Quick Boot snapshot on
  its own way out, so if `cb-android-emulator-stop` ever stops saving, every other test still passes
  and users simply lose their device on each restart, with no error anywhere.

  They are now opt-**out**. They run wherever the environment can afford it, and the places that
  cannot are named rather than assumed — under CI, and on a host without usable `/dev/kvm`, where
  software emulation turns a ~20s boot into ~258s. `CB_ANDROID_EMULATOR_TEST=0` turns them off
  anywhere; `=1` still forces them on exactly as documented, so nothing that worked before changed.

  `CI` is checked inside the test rather than set in a workflow, so a suite added to CI later is off
  by default instead of discovering the cost the hard way. The KVM probe tests `-r` and `-w` on
  `/dev/kvm`, not merely that the node exists: it is `root:kvm`, so a user outside that group can see
  it and still not open it.

  Turning it on found it already broken, which is the argument for the change in one line. Its first
  real run failed on

  ```
  /system/bin/sh: can't create /sdcard/cb-persist.txt: Operation not permitted
  ```

  The default image is API 34, and from API 30 on scoped storage blocks `adb shell` from writing to
  `/sdcard` at all. Note which half failed: `cb-android-emulator-stop` still reported `State saved`,
  so the behaviour under test was fine and only the test's own marker location had rotted. The marker
  moved to `/data/local/tmp`, writable by the shell user and on the same userdata partition the
  snapshot captures, so it probes persistence just as well. All four cases pass now, including the
  one that matters — device state surviving into a brand new container.

- **`basic/test003` failed on a port nothing was using.** A run died on

  ```
  failed to bind host port 127.0.0.1:39386/tcp: address already in use
  ```

  after its own check had just called 39386 free. The check looked for a *listener*, and the thing
  holding the port was not one: every outbound connection is assigned an ephemeral port, and one in
  ESTABLISHED or TIME_WAIT is invisible to `lsof -sTCP:LISTEN` while still making the bind fail. The
  test picked from 30000-40000 and this host's ephemeral range starts at 32768, so most of the
  window it drew from was a range the kernel could hand out from under it.

  `pick_free_port` in `tests/common--source.sh` replaces it, and changes both halves: candidates come
  from below the ephemeral floor (read from `ip_local_port_range`, or `net.inet.ip.portrange.first`
  on macOS), so the kernel will not hand one out on its own; and a candidate is confirmed by binding
  it, which is the question docker is about to ask, rather than by looking for a listener.

  All fifteen tests that pick a port now use it, and their own copies are gone. Only test003 had been
  seen to fail, but its 30000-40000 window was the *least* exposed of them: the 40000-50000 and
  50000-60000 ranges the others drew from sit entirely inside the ephemeral range, so they were
  losing the same coin flip on every run and had simply not come up tails yet.

  Two needed more than a single port, and `pick_free_port` takes offsets for them — the whole span
  stays below the ephemeral floor, not just its first port:

  ```
  PORT="$(pick_free_port 300)"        # basic/test013: the booth port and its +300 published port
  ```

  `complex/test-port-next-skip` keeps its deterministic 1000-aligned scan and just moved window,
  from [40000, 60000] to [20000, 30000], with the bind check underneath it.

  Three tests that need two ports were not asking for two *different* ones — picking a port does not
  reserve it, so nothing stopped two calls from landing on the same number. What that would have
  broken differs by test: `basic/test012` starts its base booth while the codeserver booth is still
  running, so a shared port fails to bind; `complex/test-lifecycle-bind-port` publishes both on the
  same container, so it would ask docker to bind one host port twice; and
  `complex/test-lifecycle-name-port` uses the second as the "some other port" its override cases
  override with, so an equal pair would have passed while demonstrating nothing.
  `pick_free_port_other_than` states the requirement instead:

  ```
  PORT_A="$(pick_free_port)"
  PORT_B="$(pick_free_port_other_than "$PORT_A")"
  ```

  None of this was written down anywhere, which is why every test had reinvented it wrongly. There is
  now a `tests/README.md`: what the nine suites are and how they differ, the port rules above with
  the reasoning, and the two `set -euo pipefail` traps that silently skip a case rather than failing
  — a bare test as the last line of a loop body, and a failing pipeline inside `$( )`. Both were
  found in this repo's own tests, each having hidden a case that never ran while the suite still
  reported green.

  Nine `test-add-*` skills go with it, one per suite, each covering that suite's naming, discovery
  glob, helper library and assertion vocabulary — they differ more than they look, with three
  separate helper libraries between them — and each opening by naming the cases that belong to a
  cheaper sibling instead.

- **A booth's page outlived the booth it came from.** Run a booth, close it, run a different variant
  on the same port, and the browser hands the reused URL to the tab that is still open — which is
  still showing the first booth's page. Nothing on it belongs to what is now on that port. The
  terminal UI's panes ask a notebook booth for `/s1/` and get Jupyter's 404 framed inside the
  terminal chrome; the readiness check above makes it worse on its own, because the notebook *is*
  serving, so the gate reports "up" and loads the wrong paths with confidence.

  Readiness cannot answer this — the question is not whether a booth is up but *which* booth is.
  So each container start now mints a random `BOOTH_INSTANCE_ID`, baked into the page it serves and
  stamped on every `/__booth/health` response as `X-Booth-Instance`. When the two stop matching, the
  page is from a booth that is gone, and the UI navigates to the current booth's root instead of
  driving a stranger. Both ids must be well-formed for a mismatch to count, so an older image or a
  template that failed to substitute switches the check off rather than reloading on a loop.

  A restart mints a new id too, so `booth restart` now reloads the page rather than only its frames
  — the page is regenerated from the booth's current configuration, and the pane layout is in
  `localStorage`, so it survives.

- **The Ollama install had no bounds and no voice.** `test-boothfile-ollama` sat on one line for
  twenty-eight minutes:

  ```
  ⠋ 28m09s  [3/3] RUN ollama--setup.sh  — ⬇️  Installing Ollama v0.32.15 (arm64) ...
  ```

  That `echo` was the last thing the step printed, and the `curl` after it was
  `curl -fsSL "$TARBALL_URL" -o "$TMP/ollama.tar.zst"` — no connect timeout, no stall detection, no
  retry, no resume, no progress. `ollama-linux-arm64.tar.zst` is 1,543,177,713 bytes and GitHub
  serves it at roughly 1 MB/s, so twenty-eight minutes was the job very nearly finished, not a hang.
  A wedged socket, on the other hand, would have blocked the build indefinitely, and any reset would
  have repaid the whole 1471 MB from zero.

  The download now names its size up front, emits a newline-terminated heartbeat every 30s — the
  only kind the build progress line can display, since `curl --progress-bar` rewrites one line with
  `\r` and `build_progress.go` keeps only what follows the last `\r` on a *completed* line — and
  carries the bounds it never had: `--max-time`, `--speed-limit`/`--speed-time`, and `-C -` onto a
  `.part` file that is moved into place only after `curl` exits clean.

  ```
  ⠋ 12m40s  [3/3] RUN ollama--setup.sh  — … 700 MB of 1471 MB (47%)
  ```

  Version resolution was unbounded too, and silently produced nonsense. Unauthenticated
  `api.github.com` allows 60 requests/hour/IP; over that limit the body is a JSON error, nothing
  matches `tag_name`, and `VERSION` came back empty — building `.../download/v/ollama-linux-arm64.tar.zst`
  and failing as a 404 that named a file instead of the real cause. It is now bounded, retried, and
  validated, and says what to do (`--version <X.Y.Z>`).

- **The Ollama test was not testing the Ollama setup.** `tests/complex/test-boothfile-ollama/` ships
  its own `.booth/setups/ollama--setup.sh`. A Boothfile `setup ollama` line compiles to a bare
  `RUN ollama--setup.sh` (`compiler.go:509`) and `.booth/setups` is prepended to `PATH`
  (`compiler.go:230`) — so the project-local copy shadows `variants/base/setups/`, and the test has
  been exercising a private duplicate rather than the catalog script it claims to cover. The two had
  already drifted apart in how they parse `tag_name`. Both now carry the same fixed download and are
  byte-for-byte identical, which removes the drift but not the shadowing.

- **The published images were never actually signed.** `docker-build.sh` ran
  `cosign sign --yes --upload=false`, which computes a signature and then does not upload it, so no
  `sha256-<digest>.sig` ever reached the registry. Every release logged "Cosign: signing tag …" and
  signed nothing anyone could reach, while `build/README.md` told people to run:

  ```
  cosign verify --key ./build/cosign.pub nawaman/codingbooth:base-latest
  ```

  which answered `Error: no signatures found`. The flag has been there since the first commit of
  that script, so this covers every release to date, 0.74.0 included.

  `--upload=false` is dropped, so the signature lands beside the image and the documented verify
  command works. Nothing else changes: signing still happens only where tags are produced (the merge
  step), still skips `--rc` versions, and still retries for registry propagation — the merge job
  already runs `docker login`, and cosign reads those same credentials.

  The images published for 0.74.0 are unaffected and remain unsigned; the next release is the first
  that can be verified.

## 0.74.0

- **The Kafka install looked like a dead build for twenty-four minutes.** `test-boothfile-kafka`
  sat at one line, and the line said the download had failed:

  ```
  ⠹ 17m26s  [2/2] RUN kafka--setup.sh --version 3.7.0  — curl: (22) The requested URL returned error: 404
  ```

  Nothing was wrong. `kafka--setup.sh` tries `downloads.apache.org` first and falls back to
  `archive.apache.org`, and that 404 is the *handled* first attempt — it can never succeed, because
  the CDN carries only current releases (today 4.1.2, 4.2.1, 4.3.1) and the default is pinned at
  3.7.0. Even Apache's own `closer.lua` mirror redirector sends 3.7.0 to the archive, so there is no
  faster source for it. The archive is durable but throttled: measured at ~80 KB/s against a
  119,028,138-byte tarball, which is a legitimate twenty-four-minute download.

  The fallback `curl` was `-fsSL`, so it printed nothing for those twenty-four minutes, and the
  build progress line keeps the step's most recent output line until a newer one arrives. The stale
  404 therefore stayed on screen for the whole download — a working build wearing a fatal error.
  The obvious reach, `curl --progress-bar`, does not help: it rewrites one line with `\r` and no
  newline, and `build_progress.go` keeps only what follows the last `\r` on a *completed* line, so
  none of its meter ever reaches the status line.

  Three changes, no new default version:

  - The primary attempt's stderr is swallowed. That 404 is expected control flow on this path, and
    leaving it visible only ever mislabels the step that follows.
  - The fallback names the size up front and then emits its own newline-terminated heartbeat every
    30s, which is the one thing that does advance the progress line:

    ```
    ⠹ 8m26s  [2/2] RUN kafka--setup.sh --version 3.7.0  — … 42 MB of 113 MB (37%)
    ```

  - The fallback gets the bounds it never had: `--max-time`, `--speed-limit`/`--speed-time` so a
    genuinely dead socket is abandoned instead of ridden forever, and `-C -` onto a `.part` file so
    a reset at minute twenty does not repay the tarball from zero. The tarball is moved into place
    only after `curl` exits clean, so a partial download can no longer reach `tar`.

  This also drops a `mkdir -p "$KAFKA_DIR"` followed by `mv "$KAFKA_DIR" "$KAFKA_DIR" || true` — the
  extract path already lands on exactly that directory, so the move was a no-op whose `|| true` was
  there to hide it failing against itself.

- **Extension installs stopped crying wolf.** `libs/code-extension-source.sh` verifies each
  extension against the editor's own installed list after installing it — the check that caught
  elixir asking for a Marketplace id on Open VSX. It matched case-sensitively, and desktop VS Code
  lowercases every id it reports, so `JakeBecker.elixir-ls` came back as `jakebecker.elixir-ls` and
  the script warned:

  ```
    ✔ JakeBecker.elixir-ls
    ⚠ Not found after install: JakeBecker.elixir-ls
  ```

  one line after announcing the install had succeeded. Nothing was broken, which is the problem: it
  fired for every mixed-case id in the catalog — `Dart-Code.dart-code`, `REditorSupport.r`,
  `JakeBecker.elixir-ls` — on every desktop build, training the eye to skip the one warning that
  would have meant something. code-server preserves the publisher's casing, so only the `code` CLI
  was affected. The match is now `grep -qix`, which is what the newer
  `code-extension--install.sh` already did.

  `test--code-extension-per-editor.sh` pins it from both sides: its `code` stub now lowercases what
  it lists, the way the real one does, and a second case asserts that an id which never lands still
  warns — loosening the match must not make the verification vacuous.

- **A silenced build no longer looks like a hung terminal.** `--silence-build` hides BuildKit's
  output so a booth launch is not buried under it, but a step can be quiet for a very long time. On
  a base build, `RUN codeserver--setup.sh` spends about eight minutes inside one 224 MB `curl`
  without printing a byte, and `RUN vscode--setup.sh` another ten on pip wheels — eighteen minutes
  of a motionless terminal, which is indistinguishable from a hang. The complex test suite silences
  every build, so it reads as stuck at exactly that point.

  A silenced build now draws one line, in place, and erases it when the build ends:

  ```
  ⠹ 7m29s  [3/6] RUN codeserver--setup.sh  — Downloading code-server 4.133.0 for arm64 (224 MB)…
  ```

  The step being built, how long that step has been running, and its most recent output line. The
  clock is driven by a ticker rather than by arriving output, so it keeps moving through the silent
  stretch that made this necessary, and a `curl` progress meter — one `\r`-rewritten line that can
  reach megabytes before its newline — leaves the last real message standing instead of scrolling
  garbage. Nothing survives the build: the scrollback stays as clean as it was, and the full log is
  still printed verbatim on failure.

  The line follows the terminal rather than stderr, which is what makes it reach the place that
  needed it most. A complex test runs `codingbooth --silence-build … 2>/dev/null`, and the suite
  pipes each test through `tee` — stderr is never a terminal there, so a line drawn on stderr would
  have gone to /dev/null and the suite would have kept looking hung. When stderr is redirected the
  line is drawn on the controlling terminal instead:

  ```
  --- Running: test-boothfile-conda ---
  === Test: Boothfile Conda Installation ===
  ⠹ 3m18s  [4/7] RUN conda--setup.sh  — Preparing transaction: ...done
  ```

  and the ✅ lines land on it once the build is over, exactly as they do today.

  This is safe because of what the line is: transient, and on a stream nobody is capturing. The
  redirect still receives byte-for-byte what it received before — a captured log, a `CB_DIAG_LOG`
  trace, an expected-output fixture, a diff. What it needs is somebody watching, so it is drawn only
  while stdin or stdout is still a terminal: a daemonised run, a cron job, or CI has none and stays
  as silent as before, and `CB_NO_BUILD_PROGRESS=1` turns it off on a terminal too.

  `tests/manual/run-build-progress-manual-test.sh` shows all three paths — quiet build, failed
  build, redirected stderr — since the one case `go test` cannot exercise is the one where the line
  is drawn.

- **A quiet test suite no longer looks like a hung one either.** The same problem, one level up:
  three runners have long stretches where they print nothing at all.
  `tests/config/run-all-tests.sh` holds a parallel test's output back until it finishes;
  `tests/config-tui/run-all-tests.sh` waits on a VHS recording — ttyd, a headless browser, then an
  encode; and `examples/workspaces/run-example-tests.sh` sends every example to `.<example>.log` and
  then blocks on `wait`, which for an example that builds a booth image from scratch can be fifteen
  minutes of a completely still terminal between "Started example" and the summary table.

  Each now draws one line, in place, and erases it before anything else is printed:

  ```
  Started example: django-example (pid: 54120)
  ⠹ 1 running · django-example 6m02s  — #8 184.3 Collecting numpy
  ```

  The new `tests/progress--source.sh` is the shared piece — `progress_draw`, `progress_clear`,
  `progress_elapsed`, `progress_tail` — and it follows the same rules as the CLI's build line
  deliberately: drawn on the controlling terminal rather than stdout, so a captured log or a CI
  transcript is byte-for-byte what it was; nothing drawn for the first second, so a suite of fast
  tests does not flicker; and `CB_NO_TEST_PROGRESS=1` to turn it off. Where the runner has one, the
  detail after the em dash is the last line of the busiest test's log — the build step it is sitting
  on, which is the actual answer to "is this stuck?".

  `tests/config/test98-suite-progress-line.sh` pins the two failures that would otherwise go
  unnoticed: that an inactive line writes nothing at all — a stray escape code in a captured log is
  invisible until it corrupts a fixture comparison — and that what is drawn is always erased.

  With no terminal nothing is drawn and the config runner keeps printing its `--heartbeat` report,
  which is the only signal a CI log ever had. And because two writers on one line is garbage, a
  runner that owns the terminal line runs its children with `CB_NO_BUILD_PROGRESS=1`: the booth
  build underneath stays silent and is reported through the line instead. The complex suite is
  unchanged — it streams each test live and draws nothing itself, so booth's own build line is what
  shows there.

- **One credential path per platform, and only one of them mounted.** A template that seeds a host
  tool's configuration has to name a different path on each platform — pip keeps its per-user config
  in `~/.config/pip` on Linux, `~/Library/Application Support/pip` on macOS and
  `~/AppData/Roaming/pip` on Windows — so the natural spelling is three `-v` entries pointing at one
  container target, letting `FilterMissingVolumeMounts` drop the ones whose host path is absent.
  Two things went wrong with that.

  Where two alternatives both existed — easy on a Mac, where a tool may write both `~/.config/X` and
  `~/Library/Application Support/X` — both survived the filter, and Docker then refused to start the
  container at all: `Duplicate mount point`. A template written the obvious way could stop a booth
  from running. Where none existed, the run printed one "Skipping volume mount" line per platform,
  every time, for a mount nobody had asked about.

  The filter now indexes bind mounts by container target. The first alternative that exists is kept
  and the rest are dropped, so the duplicate never reaches Docker; and the skip is reported once per
  target, naming what was tried — `no host path exists for /etc/cb-home-seed/.config/pip (tried:
  ~/.config/pip, ~/Library/Application Support/pip, ~/AppData/Roaming/pip)` — rather than once per
  candidate. A single-candidate mount is reported exactly as before. `pip Config` is the first
  template to use the pattern and `templates/README.md` writes it down, including the part that
  matters: order the alternatives so the most authoritative path for each platform comes first,
  because first-that-exists is what wins.

- **The config suite can be narrowed, and `--verbose` no longer eats its own log.** 95 tests is a
  long way to go to re-check one, so the runner takes `--only <glob>` (repeatable), `--jobs N`, and
  `--heartbeat SECS`, and `--help` now lists them.

  `--verbose` also stopped silencing the image build: on a run that is sitting on one, the build is
  the only thing worth showing, and it is what the operator asked for by typing the flag.

  The dangerous one was quieter. A test's `finally` cats its own log back out on a `--verbose`
  failure, and the runner used to capture that same test's console output into the same file —
  `cat file >> file`, which never reaches EOF. One `--verbose` run of a failing test grew a 362GB
  log and killed bash with an xrealloc overflow. The runner now captures into `out--<name>.log`,
  kept separate from the test's own `log--<name>.log`, and the cat goes through a snapshot so the
  same mistake cannot be made by hand either.

- **JetBrains IDEs started through their booth shim were missing the JDK and Python environment.**
  The starter `jetbrains--setup.sh` generates carried a stray double quote:
  `source /etc/profile.d/60-cb-jdk--profile.sh"    2>/dev/null || true`. The unbalanced quote glued
  that line to the next one, so the shim ran a single `source` of a bogus path containing a newline
  — and `2>/dev/null || true` swallowed the failure. Neither profile was ever loaded, silently,
  for every IDE launched that way. Both lines are fixed and guarded.

- **The setup-script tests no longer skip on macOS — and eleven of them were skipping.** Each of
  those tests runs an install/setup script that opens with `[[ $EUID -eq 0 ]] || exit`, and reached
  for `fakeroot` to satisfy it. macOS ships no `fakeroot`, so all eleven printed `SKIP` and exited
  0, and the suite still reported itself green — 204 assertions that nobody was running, on a
  machine where no CI runs them either. Nothing privileged was ever needed: the tests stub `sudo`
  and the tool binary and assert on the command line the script emits. bash takes `EUID` from the
  environment when one is present, so `env EUID=0` satisfies the guard with no privilege and no
  dependency. `fakeroot`'s other trick, faking `chown`, was never used by any of the eleven.

  Clearing the guard exposed six real failures underneath, all of them differences between the
  bash 5 + GNU userland a booth runs and the bash 3.2 + BSD userland macOS provides:

  - `"${arr[@]}"` on an **empty** array is "unbound" under `set -u` in bash 3.2, which aborted
    `cargo--install.sh`, `code-extension--install.sh`, `codex-code-extension--setup.sh` and
    `libs/code-extension-source.sh`. Now written `${arr[@]+"${arr[@]}"}`, the same form
    `docker-build.sh` already used for this exact reason.
  - `date +%s%3N` is a GNU extension; BSD `date` copies the letter through, handing JetBrains
    `…:17873317983N` as a millisecond timestamp. It now falls back to whole seconds ×1000.
  - `wc -l` output is padded on BSD (`·······1`), and a test compared it as a string.

  The suite now passes 13/13 on both macOS and Linux — the same result on both platforms for the
  first time.

- **An optional `source` is guarded rather than trusted to fail quietly.** 26 setup scripts wrote
  `source /etc/profile.d/…  2>/dev/null || true` to mean "load this if it is there". Bash 3.2
  treats a `source` that cannot find its file as fatal and exits the shell *before* the `|| true`
  is consulted, so on a Mac host those scripts died where bash 5 sails through. They now test with
  `-f` first; `go--install.sh`, which sourced a glob, loops over the matches instead. The three
  scripts that genuinely *require* the JDK profile still source it unguarded, so a missing profile
  stays a loud failure rather than becoming a silent misconfiguration. The convention is written
  down in `docs/BOOTH_SETUP.md`.

- **The code-server download is bounded too — the third one of these.** `codeserver--setup.sh`
  handed the whole job to coder's `install.sh`, which fetches the ~224MB `.deb` with a bare
  `curl -#fL -C -`: no connect timeout, no stall detection, no retry. A connection that crawls at a
  few KB/s is therefore never abandoned — it is ridden until GitHub hangs up, which cost one build
  three minutes to gain 0.2% of the file and then failed the whole image with
  `curl: (18) Transferred a partial file`. Since that curl lives in *their* script, our flags
  cannot reach it.
  
  Their `fetch()` reuses `$CACHE_DIR/<file>` whenever it already exists, so the package is now
  fetched first, into exactly that path, with the same bounds as the claude-code and JDK downloads:
  connect timeout, `--speed-limit`/`--speed-time` so a dead connection is dropped in a minute
  instead of ridden for three, and `--retry` with `-C -` so an interrupted transfer resumes rather
  than repaying 224MB. `install.sh` then prints `+ Reusing …` and goes straight to `dpkg`. The size
  is named up front, because a quarter-gigabyte download that prints nothing for fourteen minutes
  is indistinguishable from a hang — and the natural response, `^C`, discards the layer.
  
  The version is resolved first (the same redirect probe `install.sh` uses) so the cached filename
  matches what it will look for, and `--version` pins it to that release rather than letting it
  resolve "latest" a second time. A failed probe falls back to the plain installer, so the floor is
  the old behaviour, never worse. Verified end to end on a slow link: 224MB in fourteen minutes,
  followed by `+ Reusing ~/.cache/code-server/code-server_4.133.0_arm64.deb`.

- **A booth can reach services on the host now — and `booth--info` says how.** The tunnel story
  was one-directional: `booth--expose` carries a container port out to the host, but a booth that
  wanted to talk to a PostgREST, a database, or a language server running *on* the host had
  nothing to dial. Docker Desktop happens to resolve `host.docker.internal` on its own, so the
  trick worked on macOS and Windows by accident and was never mentioned anywhere; on native Linux
  the name does not exist unless the run asks for it, so the same command failed. Every booth is
  now started with `--add-host host.docker.internal:host-gateway`, which makes the name work the
  same way on all three platforms.

  Two variables carry the facts to scripts: `BOOTH_HOST_NAME` (the name to dial) and
  `BOOTH_HOST_IP` (the host's own IPv4 address on its network — the one to hand to someone else,
  or to put in a config that wants an address rather than a name). The address is resolved on the
  host at launch by asking the kernel which source address it would use to reach the outside
  world; a firewall that refuses even that unsent UDP connect falls back to scanning the
  interfaces, and a machine with nothing but loopback simply leaves the variable unset. Both show
  up in `booth--envs`, and `booth--info` gained a **Host Access** section that resolves the name
  and prints what it points at, with the caveat that matters: a host service bound to `127.0.0.1`
  only is unreachable from inside any container — it has to listen on `0.0.0.0`.

  Under `--dind` and `--egress` the booth borrows a sidecar's network namespace, and docker
  rejects `--add-host` on a container that does that ("conflicting options: custom host-to-IP
  mapping and the network mode") — passing it there would not merely lose host access, the booth
  would fail to start. In those modes the alias is set on the sidecar that owns the namespace
  instead, which the booth then shares. Egress policy still applies: the name resolves, but the
  allowlist decides whether the connection goes through.

- **A slow link no longer looks like a wedged `claude-code` install — and the binary is
  actually verified now.** `claude-code--setup.sh` fetched the ~330MB binary with a bare
  `curl -fsSL`: no `--connect-timeout`, no `--speed-limit`/`--speed-time`, no `--retry`, no
  `-C -`. Without any timeout a half-open connection hangs the build forever rather than
  failing, a single transient reset or GCS 5xx costs the whole `RUN` layer, and `-s` silences
  the progress meter so BuildKit printed `Downloading from ...` and then nothing at all. On a
  slow link that step legitimately runs for the best part of an hour and is indistinguishable
  from a hang; the natural response is `^C`, which discards the layer and restarts from byte
  zero. The transfer now aborts if it genuinely stalls (under 1KB/s for 60s) rather than
  hanging, retries with resume so a reset partway does not repay the whole 330MB, starts from
  a clean path so `-C -` cannot trip over a stale complete file and take a 416, and names the
  size up front so the wait is legible. The two small metadata fetches got timeouts and
  retries as well.

  Separately, the manifest lookup read `."linux-arm64".checksum` when the platforms live
  under a `platforms` object, so it always came back empty. The bash-regex fallback that would
  have covered for it only runs when `jq` is absent — and `jq` ships in the base image — so
  the empty checksum reached a `[[ -n "$CHECKSUM" ]]` guard that read it as "this manifest
  carries no checksum" and skipped verification. Every build since has installed an unverified
  binary. The path is fixed, the guard is now a hard failure rather than a silent skip, and
  the fallback learned to read `size` too. Verification is what makes resuming a partial
  download safe, so the two fixes belong together.

- **The JDK download got the same treatment.** `jdk--setup.sh` fetched its ~180MB tarball with
  a bare `curl -fSL ... 2>/dev/null` — same missing timeouts, stall detection, retries and
  resume as `claude-code--setup.sh`, and the `2>/dev/null` discarded curl's progress meter *and*
  the `-S` error text it was there to show, so several minutes passed with nothing on stdout.
  It now names the tarball size before starting (a best-effort `HEAD` — a failed probe just
  omits the line), aborts a genuinely dead transfer instead of hanging, and retries with resume.
  `--no-progress-meter` replaces the blanket `2>/dev/null`, so real errors and retry notices
  reach the log while the meter still stays out of it. The download starts from a clean path so
  `-C -` cannot trip over a stale complete file and take a 416. The jbang bootstrap fetch got
  connect and total timeouts too.

  The size probe lowercases headers before matching rather than using awk's `IGNORECASE`, which
  is a gawk extension: Ubuntu ships mawk, and while HTTP/2 lowercases header names, an HTTP/1.1
  vendor sends `Content-Length` — under mawk that combination would have silently produced no
  size at all. Verified against both temurin and corretto with the base image's own mawk.

- **The test suites no longer open browsers.** Opening the booth's UI is on by default, so
  every suite that starts a UI booth threw a window at whoever ran it — and, in daemon mode,
  waited for the port to answer first. `CB_BROWSER=false` is now set by
  `tests/run-automate-tests.sh`, by `tests/common--source.sh` (so a single test run on its own
  is quiet too), and by the config/config-tui runners whose tests do not source it; the example
  tests that start a UI booth pass `--no-browser`. `tests/basic/test019--browser-open.sh` unsets
  it — the default is what that test checks.

- **Host-side test scratch files go through `TMPDIR`.** `basic/test012--booth-health.sh` wrote
  curl's response body to `/tmp/health.$$` by name. Where `/tmp` is not writable — a sandboxed
  shell, a hardened CI image — curl still fetched the page and still printed its status through
  `-w`, but exited 23 on the failed write, so the `|| echo "000"` fallback appended to a status
  already on stdout: `200` became `200000`, every probe missed, and a healthy booth timed out
  after 90s. The failure then reported `last=` empty, because the variable it printed is only
  assigned on success. Fixed both, and the same `/tmp`-by-name capture in
  `complex/test-connect-run-port`.

## 0.73.0

- **A booth that serves a UI now opens it in your browser.** The port was printed and left
  there; every start ended with the same copy-paste. Booth now opens `http://localhost:<port>`
  itself, in foreground and daemon mode alike, and is off by a flag — `--no-browser`,
  `CB_BROWSER=false`, or `browser = false` in `config.toml` (`--browser` forces it back on for
  one run).

  **It waits for the port to actually answer.** `docker run -p` publishes the host port when the
  container is *created*, so the port accepts connections long before anything inside is
  listening — opening on that signal lands the browser on a reset connection, which is the
  failure this feature would otherwise be famous for. Booth polls its own URL and opens on the
  first HTTP response (any status: code-server and Jupyter both answer the front door with a
  redirect to a login page). In foreground mode the wait runs alongside the container and is
  dropped the moment it exits, so a booth that dies during startup does not leave a goroutine
  polling a dead port.

  **A booth given a command never opens one.** `-- bash` and `--variant terminal` — the same
  thing, since the variant resolves to `base` plus a `bash` command — run in the terminal booth
  was launched from and serve no page. The command list, not the variant, is what decides.

  Opening is cross-platform and never fatal: `open` on macOS, `url.dll,FileProtocolHandler` on
  Windows, `xdg-open` and its fallbacks elsewhere, the Windows browser via `wslview`/PowerShell
  under WSL, and `$BROWSER` first wherever it is set. A host with no graphical session (on Linux,
  no `DISPLAY` and no `WAYLAND_DISPLAY` — the usual shape of a booth over SSH) or no opener
  installed gets a warning naming the URL, and the booth carries on.

- **`--offset-base` unpins `+OFFSET` host ports from the booth port.** A published port written
  as `+4567` has always resolved to `boothPort + 4567`, and locally that is the whole point: the
  booth port is the one number that already differs between two booths of the same project, so
  tying every service to it is what keeps them off each other's published ports. A booth alone on
  a cloud host has no such collision to dodge, and its front door sits on a port it did not pick —
  443, or whatever the platform assigned — so counting service ports from it lands them nowhere in
  particular.

  The base is now a setting of its own: `--offset-base <n>`, `CB_OFFSET_BASE`, or `offset-base` in
  `config.toml`. Unset, it *is* the booth port, so nothing about an existing booth changes.
  `booth --port 443 --offset-base 20000` puts the UI on 443 and publishes `+4567` on 24567.

  **A base of `0` is legal**, where a booth *port* of 0 is not: it makes each `+OFFSET` resolve to
  the offset itself, which is how a config written entirely in offsets publishes at stock ports
  without being rewritten.

  Both resolvers moved together — the host-side one in `ResolveRelativePorts`, and `booth--expose`
  inside the container, which reads a new `BOOTH_OFFSET_BASE`. That variable is exported **only**
  when the base has actually been moved; otherwise `booth--expose` falls back to `BOOTH_HOST_PORT`
  and gets the same answer, so an ordinary booth's environment is unchanged. The duplicate-host-port
  check still runs after resolution, so a moved base that lands a service on the booth's own port is
  refused by name rather than handed to docker.

## 0.72.0

- **`idea+skip-first-run` pre-answers the modals that block a fresh booth's first IDE launch.**
  Opening IntelliJ in a new container meant clicking through up to four dialogs over noVNC — and
  because the container home is recreated per run, it was every start, not once. The opt-in
  extension seeds three of them: the **Third-Party Plugins Notice** (`updates.xml` →
  `THIRD_PARTY_PLUGINS_ALLOWED`), **Trust and Open Project** (`trusted-paths.xml`, the workspace
  path only — never the "trust all projects in this folder" checkbox, since that prompt exists to
  stop untrusted project code executing), and **Data Sharing** (`consentOptions/accepted`,
  recorded as *declined*). After it, first launch shows one dialog instead of four.

  The **User Agreement is deliberately left alone**, and the extension is **off by default** for
  the same reason: accepting a licence for someone at image-build time is a legal act, not a
  configuration default. You opt in; the EULA still gets a human.

  Every value was **measured, not derived** — an IDE was clicked through by hand and its config
  tree diffed across a clean exit. This matters more than it sounds: an earlier hand-written
  attempt put the EULA key in `~/.java/.userPrefs/jetbrains/privacy_policy/` at version `2.1`,
  and the real record turned out to be version `1.0` in a Java Preferences node whose name is
  character-encoded. Nothing here would have been got right by reasoning about it.
  `tests/setups/test--jetbrains-first-run-setup.sh` pins all three, including an assertion that
  no EULA acceptance is ever written.

- **IntelliJ now sees every JDK in the image, not just the one `JAVA_HOME` points at.**
  `setup jetbrains-jdk` writes a `jdk.table.xml` naming all of them — six, in
  `all-java-example` — and is auto-selected with the `idea` template. To be precise about what
  this does and does not fix: a JetBrains IDE *does* auto-detect the `JAVA_HOME` JDK, so a
  single-JDK booth already resolves a Maven project without this (measured on IDEA IC 2025.2.3,
  which detects `/opt/jdk25` and names it `temurin-25` by itself). What it adds is the other
  five, and a table that does not depend on `JAVA_HOME` aiming at the right JDK or on the IDE's
  naming convention continuing to match what projects ask for.

  Two details carry the whole feature:

  - **The names are not free choice.** SDKs are registered as `<vendor>-<major>` — `temurin-25`,
    `corretto-17` — which is what a JetBrains IDE calls a JDK it finds by itself, and therefore
    what projects already carry in `.idea/misc.xml`. `examples/workspaces/java-example` has asked
    for `project-jdk-name="temurin-25"` since it was committed; matching the convention is what
    makes it resolve without touching the project. The JDKs are also linked into `~/.jdks`, one
    of the dirs the IDE scans, so its own detection agrees with the table instead of offering a
    duplicate entry for the same JDK.
  - **Java 8 needs a different table.** It has no module image, so the Java 9+ shape — `jrt://`
    class roots and per-module `src.zip` source roots — describes nothing that exists on a pre-9
    JDK. Those get `jar://` roots for `jre/lib` and `jre/lib/ext` and a flat `src.zip` instead.
    (The IDE re-derives roots at runtime, so this is about handing it a table that is correct for
    the JDK it names rather than about resolution failing outright.)

  Unlike plugins, this cannot live in the image: the SDK table is per-user config, and the
  container home is recreated per run. It is written to `/etc/cb-home-seed`, which `booth-entry`
  copies into the home **no-clobber** — so it appears in a fresh container, and a user who edits
  their SDK list from Project Structure keeps their version from then on. Selecting an IDE
  without Java, or Java without an IDE, both stay valid: the setup skips. Coverage is
  `tests/setups/test--jetbrains-jdk-setup.sh` (hermetic, 18 cases, including the Java 8 branch)
  and `tests/config/test96-init-jetbrains-jdk.sh`.

- **JetBrains IDE plugins can now be baked into the image, by id, for every IDE in it.**
  `install jetbrains-plugin <id> [more...]` is the `*--install.sh` sibling of
  `install code-extension`, and `jetbrains-plugin-pkg` makes it selectable:
  `--select "idea/jetbrains-plugin-pkg:IdeaVIM,6317"`. Until now the only route was
  `setup jetbrains-plugin <ide> "<plugin>"`, which names exactly one IDE and one plugin and
  defers the install to a startup script that re-runs on every container start — so a booth
  needed network at launch to open its IDE with the plugins it was configured for. That path
  still works; this one puts the plugins in the image.

  What made it possible is that a JetBrains IDE's plugin dir can be moved out of the user's
  home: `jetbrains--setup.sh` now writes `idea.plugins.path=/opt/jetbrains-plugins/<product>`
  into the install's `bin/idea.properties`, so a plugin installed at build time survives into a
  container whose home is recreated per run — and the IDE's own headless `installPlugins`
  honours it, so the plugin the user installs from the marketplace UI at runtime lands beside
  the baked ones. The new `libs/jetbrains-source.sh` holds the discovery both scripts share
  (IDEs from `product-info.json`, plugin dir, marketplace build id), and `cb-has-jetbrains.sh`
  joins `cb-has-vscode.sh` / `cb-has-desktop.sh` as a guard.

  Three behaviours are deliberate, and each is one the VS Code sibling gets to skip:

  - **Both id forms are accepted.** A plugin page carries an xmlId and a number; the IDE's
    installer answers `unknown plugins` for a number, so numeric ids are resolved through the
    marketplace API first. This is not a convenience — Lombok's xmlId is the two-word,
    misspelled `Lombook Plugin`, and a space cannot travel through a whitespace-split template
    param, so `6317` is the *only* way to name it from `booth config`.
  - **Unpinned installs and `@version` installs take different routes.** `installPlugins` picks
    a compatible build and pulls in dependencies but has no version argument, so a pin is
    fetched from the marketplace directly — exact, and resolving nothing.
  - **A plugin that fits none of the IDEs in the image is the failure, not one that fits only
    some.** `org.jetbrains.plugins.go` has no IntelliJ IDEA Community build; a booth with IDEA
    and PyCharm may legitimately take a plugin into one of them. Landing nowhere fails the
    build. And with no JetBrains IDE at all the install *skips* rather than failing, because
    `jetbrains--setup.sh` itself skips on a non-desktop variant — the ids are not at fault.

  Lombok itself gets a curated `setup lombok-idea` (selected as `idea+lombok`), the counterpart
  to the `lombok-eclipse` that already existed, rather than being named by id. That is not
  ceremony: reaching it through the generic param leaves `arg JETBRAINS_PLUGIN_PKGS=6317` in the
  Boothfile, a bare number that tells its reader nothing, because the spaced xmlId cannot survive
  an unquoted template expansion. A curated script *can* pass it whole, so the installer now
  splits comma lists without re-splitting an argument that already arrived intact.
  `examples/workspaces/java-example` uses it, and keeps `jetbrains-plugin-pkg` selected but empty
  so the escape hatch is visible where anyone would look for it. Coverage is
  `tests/setups/test--jetbrains-plugin-install.sh` (hermetic, 19 cases, no Docker) and
  `tests/config/test95-init-jetbrains-plugin-pkg.sh`.

- **Desktop icons — and where you put them — now survive a restart, on XFCE and LXQt.**
  `xfce+desktop-icons-cache` / `+desktop-icons-shared` and the matching `lxqt+…` pair mount two
  things as one feature: `~/Desktop`, which is the launcher set, and the desktop environment's own
  layout file, which is where each icon sits. Both desktops write that layout themselves —
  xfdesktop on every drag, pcmanfm-qt when the desktop process exits — so the mount is the entire
  mechanism; no script arranges anything.

  The pairing with the existing seed is what makes this better than `--persist-home` for the
  purpose. Launchers from `/etc/skel/Desktop` are re-seeded no-clobber on *every* start, so a
  rebuilt image's new icon appears and takes a free slot while icons you placed stay put.
  `--persist-home` stops seeding after the first run, so a new icon never shows up at all.

  Cache and shared are the same mount with different git posture: `.booth/cache/` is local and
  gitignored, `.booth/shared/` is committed. Four sample gitignores ship for the shared side,
  because `~/Desktop` is not as safe to commit as it looks — the image's own launchers land in it
  on every start, and committing one freezes a stale copy forever against the no-clobber seed.

  **KDE is deliberately absent.** Plasma keeps the whole desktop layout in a single `~/.config`
  file that KConfig rewrites by rename, and every route into a mount fails on that: a file bind
  mount gets `EBUSY`, a symlink is replaced by the first save, and copying the file in and
  mirroring it back is actively destructive — Plasma regenerates the layout at session start, and
  the mirror then overwrites the good saved copy with the regenerated one. `--persist-home`
  remains the answer on KDE. The Wayland variant has no desktop icons at all (`/etc/skel/Desktop`
  becomes waybar buttons there), so nothing to persist.

- **`data-example`'s Sales Explorer dashboard now waits to be asked.** It used to be started for
  everyone by `.booth/startup.sh`, whether or not anyone opened it. Now nothing listens on port
  13000 until its **desktop icon** is clicked, and that click does the whole job: `npm install` if
  `node_modules` is missing, start the server, open it in a browser window. It is registered
  through `cb-web-icon.sh` — the same helper that puts JupyterLab on the desktop — so `cb-web-open`
  handles the start-if-not-listening step from the descriptor, and `start-sales-explorer` does the
  same thing from a shell. Boot now only waits for PostgreSQL and seeds the `demo` database.

  Making that icon selectable is the more reusable part. A setup script hand-referenced from a
  generated Boothfile drifts it away from its `# Configured by:` line, and `booth config` then
  refuses to touch the file — the project stops opening in the config TUI. So the `setup` line is
  *generated*, by a project-local template in `.booth/templates/project/sales-explorer/` that names
  the hand-placed `.booth/setups/sales-explorer-icon--setup.sh`. It shows up in the TUI and in
  `--select` under "This project", and a flagless `booth config` re-derives the whole selection
  from the existing `.booth/` and reproduces both files byte for byte. This is the first example to
  use the mechanism `docs/AGENT.md` describes.

  `Sales-Explorer.ipynb` also ships with its outputs cleared — it was carrying 250 KB of base64
  PNGs from someone's *Run All*, which is a quarter of a megabyte of diff noise for charts the
  notebook draws in a second.

  The example now has a host test, which it never had: one booth asserts the launcher is on the
  desktop, the descriptor carries the start command, **nothing** answers on 13000 at boot, and the
  starter then serves seeded rows. The boot assertion watches the port for fifteen seconds rather
  than curling it once — a restored autostart spawns the server and returns, so a single curl races
  node's bind and a connection refusal is indistinguishable from "never started". Written the
  cheap way, that assertion passed against a deliberately restored autostart.

- **Flutter is now something a booth can be configured for, and with it Dart — which the catalog
  had no route to at all.** `setup flutter` installs the SDK under `/usr/local/flutter-<version>`
  behind a `flutter-current` symlink, so the last install wins without rewriting the profile, and
  both `flutter` and `dart` land on `PATH`. `FLUTTER_VERSION` defaults to `latest`, resolved from
  Google's own release manifest rather than a hard-coded URL: `current_release.stable` is a build
  hash, so it is looked up in the release list to get the version and the archive path, and an
  unknown pin fails with the eight most recent stables printed rather than a 404. The engine
  artifacts are precached at build time, so a booth starts ready instead of stalling on a
  several-hundred-megabyte download the first time anyone types `flutter`.

  The web target needs nothing else — `flutter build web` compiles, and
  `flutter run -d web-server --web-port 8080 --web-hostname 0.0.0.0` is reachable at
  `/proxy/8080/` on the booth port, in the existing web pane. Android and Linux desktop each need
  more than the SDK, so they are extensions rather than weight everybody pays for: `+android`
  (`requires` the Android SDK, and through it a JDK) and `+linux-desktop` (clang, cmake, ninja,
  pkg-config, GTK 3 headers). `+vscode-ext` is auto-selected and carries `Dart-Code.dart-code` and
  `Dart-Code.flutter`. Deliberately, `flutter` itself requires **nothing**: forcing a JDK and a
  multi-gigabyte Android SDK on someone who wants `flutter build web` is the wrong default.

  Two failures worth naming, because neither is visible from a `--version` check:

  - **The SDK is a git checkout.** Installed by root and run as `coder`, git refuses it with
    `detected dubious ownership` and the flutter tool dies before it does anything —
    `git config --system --add safe.directory` is the whole fix, and it has to come before the
    first run.
  - **The tool writes back into its own tree** (`bin/cache`) at runtime, and `chown coder` is the
    *wrong* repair. `booth-entry` remaps `coder`'s UID to the host user's at container start, so a
    build-time owner only matches by luck — the same trap that made `/usr/local/share/code-server`
    work on most Linux hosts and fail on macOS. Mode bits are UID-agnostic, so this follows conda,
    code-server and cypress in using them.

    The permission pass has to be the **last** thing each of these setups does, which is worth
    stating because getting it wrong fails in the least helpful way available. Every `flutter`
    invocation can rewrite `bin/cache` — even `flutter --version`, which re-runs
    `update_engine_version.sh` — so a version echo in a summary block after the `chmod` leaves
    `engine.stamp` root-owned at `0644`. At runtime the tool regenerates that stamp with `mv`,
    and `mv` over an unwritable target does not fail: it *asks* ("overriding mode 0644"), on a
    stdin nothing will ever answer. The booth hangs forever, with no error and no output.

  Android configuration goes through env vars in a `/etc/cb-flutter.d/` drop-in rather than
  `flutter config --android-sdk`, which writes to the *build-time root user's* settings file and
  would be invisible to the person who needs it. The `flutter` and `dart` wrappers source that
  directory, so a non-login shell — `booth -- ./build.sh`, which never reads `/etc/profile.d` —
  sees the SDK too. Add-ons contribute a drop-in instead of the wrapper knowing about them.

  `+android` also had to solve two things that only appear when you actually run `flutter build
  apk`, both of which made the stock-defaults booth build nothing:

  - **The Android SDK's default API level trails what Flutter compiles against.** `android-sdk`
    defaults to API 34; Flutter 3.44.9 compiles against 36, and Gradle stops with `Flutter requires
    Android SDK 36`. The number is read out of the installed Flutter SDK
    (`FlutterExtension.kt`'s `compileSdkVersion`) and that platform installed if absent, rather
    than pinned here where it would rot on the next Flutter release. An `ANDROID_API` pin is left
    alone — this only ever adds a platform.
  - **Gradle installs SDK components on demand, into a directory that was read-only.**
    `android-sdk--setup.sh` leaves its tree at `a+rX`, which is right for its own aapt2/d8 path but
    makes the NDK install AGP triggers fail with `The SDK directory is not writable`, killing the
    build during project configuration. `+android` relaxes the tree, deliberately in *its* setup
    rather than in `android-sdk--setup.sh`: it is a cost of the Gradle path, so only booths that
    opted into it pay, and the Android SDK keeps the tighter mode for everyone else.

  Verified end to end rather than by `--version`: the same app builds for web (`main.dart.js`),
  Android (`app-debug.apk`) and Linux desktop (a native binary), and `flutter test` drives a
  headless render. Note the first `flutter build apk` downloads the NDK and CMake, so it is
  several minutes; later builds are not.

  `unsupported-arch = ["arm64"]` throughout, checked against Google's manifest rather than assumed:
  across 728 releases every `dart_sdk_arch` is `x64`, and no arm64 stable Linux build has ever been
  published. As with the Android SDK, the setup warns and exits 0 rather than failing the build.

## 0.71.0

- **Examples no longer ship the author's home directory, and two more are `booth config`-openable.**
  Nine examples — `clang`, `claude`, `csharp`, `firebase`, `fsharp`, `jetbrain-exmple`, `kind`,
  `server`, `zig` — carried `# Generated by: booth config /home/nawa/dev/git/CodingBooth/...` in 18
  committed `.booth/` files, because `booth config` echoes its target path into the header verbatim and
  had been run with the path as an argument. Every `booth example try` download carried it.
  `claude-example`'s even named a `bash-example` folder that no longer exists. All nine are now
  path-free. Eight were fixed by editing the comment line, which is safe precisely because those files
  carry no `.generated` — their guard status is unchanged either way.

  `jetbrain-exmple` is the one to remember: the folder name is misspelled, so it matches no
  `*-example` glob and was invisible to the sweep that found the other eight. It turned up only in a
  final check across `examples/workspaces/*/`.

  `playwright-example` and `zig-example` are now genuinely generated — regenerated from their own
  recorded selection, `.generated` fingerprint committed, verified as same-command fixed points, so
  `booth config` opens them with their selection preloaded instead of guarding them as hand-authored.
  `zig-example`'s regeneration is also what removed its host path.

  Attempting the same across the whole catalog produced a more useful answer than a migration: of 65
  examples, 28 would have their directives changed by replaying their own header (templates evolved
  after the files were written), 30 record no selection to replay at all, and 2 more that *do*
  regenerate cleanly — `cache-example` and `empty-example` — were deliberately left alone, because an
  empty selection writes no Boothfile and the fingerprint would then cover only `config.toml` while the
  guard kept flagging the Boothfile. `empty-example`'s hand-written Boothfile of commented-out examples
  is the point of that example. The measurements are recorded in `docs/TODO.md` so the next attempt
  starts from evidence.

  Separately, `browser-shared-example`'s `config.toml` opened with `# Configured by: booth config for
  browser-shared-example` — prose, not a command. That is the guard's "header but no fingerprint →
  adopt it" case, so `booth config` believed it had written that hand-authored file and would have
  overwritten it without warning. The line is gone, and the file now correctly refuses to be
  regenerated.

  A new `tests/config/test93-booth-files-are-clean.sh` keeps the host-path fix from rotting: it fails
  on any committed `.booth/` file carrying a home path other than the container's own `/home/coder/`,
  and on any `.generated` entry naming a file that is not there. It needs no Docker, and both
  assertions were checked in the failing direction as well as the passing one.

  It deliberately does **not** assert that every fingerprint still matches, which was the obvious rule
  to reach for and is wrong: a *mismatching* hash is the guard working — it is how the tool knows a
  generated file was hand-edited, and it is what makes it protect those edits.
  `playwright-polyglot-example` sits in that state on purpose, and "fixing" it by deleting
  `.generated` makes things worse rather than better, because a header with no fingerprint is
  *adopted* and overwritten silently. Both directions were verified against the real binary and the
  finding is recorded in `docs/TODO.md`.

- **New `pocketbase-example`: a trip calendar with a database, a REST API and an admin UI out of
  one `go build`.** PocketBase is used the way it is meant to be used from Go — as a library the
  program embeds, not a binary it downloads — so `main.go` gets the collections, the generated REST
  API and the admin UI for free and adds one route of its own. The example is *Tripboard*: five
  invented days in Portugal, drawn as one 24-hour row per day, where a hotel night is cut at
  midnight and each day keeps the half it owns. That cut happens in Go (`trip.go`), which is the
  point of the custom `/api/trip` route: the built-in `/api/collections/trip_events/records`
  returns the same records, just not arranged the way a calendar reads them.

  Nothing is carried in a database file. The schema and the demo trip are Go migrations under
  `internal/migrations/`, so deleting `pb_data/` and restarting rebuilds the trip identically — and
  the repo has no `pb_data` to go stale. The Go toolchain is pinned in the Boothfile, PocketBase
  (`v0.39.9`) in `go.mod`, and container port 8090 is mapped to host 8090, so the calendar and the
  admin UI at `/_/` both open in the host browser with no port plumbing.

  Its `.booth/Boothfile` and `config.toml` are `booth config` output rather than hand-written, and
  ship with the `.booth/.generated` fingerprint beside them, so `booth config` opens the example in
  its TUI instead of guarding it as hand-authored — and an open-and-save with no edits reproduces
  both files byte for byte.

- **Both agent manuals now say how to author a Boothfile that `booth config` will still open.**
  `docs/AGENT.md` — the copy baked into every image at `/opt/codingbooth/AGENT.md` — described a
  world of `.booth/Dockerfile` and never mentioned `booth config`, so an agent following it wrote
  the Boothfile by hand. That is a one-way door: the fingerprint in `.booth/.generated` stops
  matching, and from then on `--no-tui` refuses to run without `--overwrite` while the TUI opens
  behind a warning dialog that will not save until the user types "overwrite" in full. It now leads
  with *Change the Environment (Boothfile / config.toml)*: regenerate from the `# Configured by:`
  line at the top of the Boothfile, carry the whole `--select` forward (it replaces rather than
  merges, so an omitted template is a tool that silently disappears), and hand the command to the
  user — `booth config` is host-side, and there is no CLI inside the container (only the `booth--*`
  helpers; the in-booth way to see what is installable is `ls /opt/codingbooth/setups/`).

  The rest of the file was brought forward with it, because half a correction is worse than none:
  *Add a Built-in Tool*, *Add a Simple apt Package* (now `--select apt-pkg:htop,jq`), *Experiment
  Before Committing* and the decision tree all handed out `.booth/Dockerfile` recipes, and *Modify
  Runtime Config* told the reader to edit `config.toml` by hand — the exact move the guard punishes;
  it now maps each setting to the flag that writes it. *Create a Custom Setup Script* gains the part
  that was missing entirely: a script in `.booth/setups/` needs a `setup <tool>` line, and the way to
  get one without hand-editing is a project-local template under `.booth/templates/`, which keeps the
  booth generated. `.booth/Dockerfile` is documented as what it actually is — a still-supported
  fallback used only when no Boothfile exists, with the Boothfile winning (and saying so) when both
  are present. The file tree, the "What NOT to Do" table, Troubleshooting and the closing checklist
  were corrected to match.

  `AGENTS.md` gains the repo-side rule — anything we *ship* with a `.booth/` (example workspaces,
  `tests/complex/` fixtures) must be generated, commit `.generated` as the third file, run from
  inside the workspace so an absolute path does not land in the committed header, avoid restating
  a value that equals the template default, and prove the round trip rather than assume it. The
  `setup-work` skill's workspace anatomy now matches.

- **The Android emulator can keep its device between booth restarts.** New `avd-cache` extension
  puts `~/.android` in `.booth/cache/`, so installed apps, settings and signed-in sessions survive
  container recreation instead of being rebuilt from scratch every start — and a restore takes
  7–16s where a cold boot takes 26–38s.

  Three things had to come with it, each found by testing rather than by reading:

  - **Stopping is not symmetrical with starting.** The emulator does not reliably write a Quick
    Boot snapshot on its own way out: measured here, neither `adb emu kill` nor a SIGTERM leaves
    one behind. The device then restores from whatever snapshot was written last and silently
    rolls back the session — persistence that looks like it works and does not. New
    `cb-android-emulator-stop` saves state first, then kills, and the extension's docs lead with
    it.
  - **Cached lock files are worse than no cache.** The emulator records a running instance in
    `avd/running/` and takes `*.lock` files beside the AVD, and a container exit is always an
    unclean exit as far as it is concerned. Cached, that stale lock made every subsequent start
    fail with `A snapshot operation for 'booth' is pending and timeout has expired` — a dead
    emulator holding the door shut. The launcher now clears them before starting.
  - **A cached AVD must not outlive a fix to the launcher.** Creating the AVD only when absent is
    fine while `~/.android` is ephemeral; cached, it means "create once, ever". An AVD built
    before the device-profile fix would have kept its unusable `hw.mainKeys=yes` forever. Each AVD
    now carries a stamp of the recipe that built it and is recreated when that recipe changes.

  Off by default: at ~2.8 GB it is by far the largest cache extension, against kilobytes for shell
  history.

  Covered by `tests/complex/test-avd-persistence`, which is host-side and starts the booth twice —
  the only way to prove state survived, since a test running inside one container cannot observe
  the next one. It writes a marker on the device, stops with `cb-android-emulator-stop`, destroys
  the container, and reads the marker back from a fresh one. That is the assertion that matters:
  if the stop command ever stops saving, every in-booth test still passes while users silently
  lose their device on each restart.

- **A password-protected base UI now asks for the password on its own page, with the username
  already filled in.** `--public` sets `PASSWORD`, and the four terminal panes were protected by
  ttyd's own HTTP Basic auth (`-c coder:$PASSWORD`). That means the browser's native credential
  dialog — and its username box belongs to the browser, starts empty, and cannot be prefilled by
  anything the server sends. The only way to fill it in was to know that the answer is always
  `coder`, which is why the CLI printed `https://coder@localhost:PORT` and a `Login username:`
  line: an attempt to seed that dialog through the URL, which browsers increasingly flag as a
  phishing pattern.

  The gate moved up to nginx. `start-ttyd-split` mints 32 random bytes per container start and
  bakes them into the generated config as the one accepted value of a `booth_auth` cookie; `/`,
  the panes, and `/proxy/{port}/` redirect to `/login` without it, and the booth-message API
  answers 401 (a redirect would hand the overlay's `fetch` the login page as "JSON"). `/login`
  serves a booth-styled form with the username prefilled — editable, since only `coder` is
  accepted but pretending the field is decorative would be worse — posting to a new
  `/booth-messages/api/login`, which checks the password and sets the cookie. nginx replays
  `Authorization: Basic …` toward each ttyd, so the panes keep their own credential on
  10001–10004 while the browser never sees a 401 and never opens the native dialog.

  Two things this turned up. `absolute_redirect off` is not optional: nginx builds `Location`
  from the port it listens on, so the gate was sending browsers to `localhost:10000` — the
  container-internal port — instead of the published one, which is broken for every booth and
  doubly so behind the Caddy TLS proxy on 10443. And `map_hash_bucket_size 128` has to be
  declared before any `map` block: a 64-character token does not fit the default 64-byte bucket,
  and nginx rejects the directive as a duplicate if a `map` has already been parsed.

  It also closes a hole that predates it. `/booth-messages/api/` was never behind ttyd's auth, so
  on a `--public` booth anyone who could reach the port could `POST .../shutdown` with no
  password at all. It is gated now.

  Unchanged where there is no password: the map collapses to `default 1`, every gate is a no-op,
  `/login` bounces to `/`, and nothing is injected upstream. `tests/basic/test018--base-ui-login.sh`
  drives the real `--public` path end to end — TLS included — through all eight behaviours.

- **Octave notebook plots come back as images instead of ASCII art.** The Octave kernel was
  configured with `plot_settings = dict(backend='gnuplot')`, on the reading that `backend` names
  the Octave graphics toolkit. It does not. In `octave_kernel`, `backend` selects the *delivery*
  mode, and only a value starting with `inline` turns on figure capture — everything else means
  "draw live and send nothing back". With no display server in the notebook variant, drawing live
  put gnuplot on its `dumb` terminal, so `plot(x, y)` returned several hundred lines of `#` and
  `+` text art in place of a figure, preceded by the `using the gnuplot graphics toolkit is
  discouraged` banner. The setting is now `dict(backend='inline:gnuplot', format='png')`, which
  picks the same toolkit *and* keeps capture on: cells now carry a real `image/png`.

  The warning banner had a second cause. `octave--setup.sh` wrote its `graphics_toolkit` and
  `warning ("off", …)` defaults to `/etc/octave/octaverc`, which Octave never reads — its
  system-wide startup file is the one under `octave-config -p LOCALSTARTUPFILEDIR`. That file is
  now the one that carries the settings (via a guarded block sourcing `/etc/octave/octaverc`, so
  there is still one obvious file to edit), and it silences `Octave:gnuplot-graphics` rather than
  the unrelated id it named before. It also stopped forcing gnuplot unconditionally: on a desktop
  variant with a real `DISPLAY` and the qt toolkit present, Octave's own default is left alone.

  Fixing the built-ins was not enough on its own: `octave-example` carried verbatim copies of all
  three octave scripts in its `.booth/setups/`, and the compiler prepends that directory to `PATH`,
  so the copies — not the built-ins — were what the example actually ran. `.booth/setups/` is for
  scripts an example genuinely adds (`lamp-init--setup.sh`, `wp-init--setup.sh`, …); these were
  leftovers from an editing session, committed alongside a `.Trash-1000/` folder, Jupyter
  checkpoints and an `octave-workspace` dump in the same sweep. All of it is now gone, so the
  example runs the real setups, and `.gitignore` covers the artifacts so they cannot drift back in.

  A `test-boothfile-octave-nb-kernel` complex test now drives a plotting cell against the kernel
  over the real Jupyter protocol and asserts the reply is an `image/png` with no text art and no
  warning. The kernelspec-only check the other notebook kernels use passes just fine while plots
  are unreadable, which is how this survived.

- **Catalog authoring is one skill now — `setup-work` — and it covers fixing, not just adding.**
  `setup-add` only ever described the five files a *new* setup needs, but the catalog's real
  traffic is edits: version bumps, exposing a knob, arch bail-outs, a guard that was missing.
  `setup-work` keeps the add path and adds a modify path (a version bump is three edits — script
  default, `[params]` default, `suggests` — or the pin silently does nothing) and a fix path (a
  symptom-to-layer table, because the same "tool is missing" reports as a bad `LEVEL`, an absent
  guard, or an unreferenced param depending on which layer broke).

  It also writes down the loop nobody had written down: a setup script copied to a project's
  `.booth/setups/` overrides the image's, so a script change can be exercised against the
  *released* base image without rebuilding anything, and `--dryrun --templates-path` answers every
  param and ordering question with no Docker at all. Each change gets a folder the user can open —
  a new `examples/workspaces/<name>-example` when they want one, the existing workspace that
  already reproduces a bug when there is one, a throwaway otherwise — and the skill names that
  folder every turn. Tests are held to `docs/TODO-SETUP_PROOF.md`'s standard (make the tool do the
  work) rather than the `--version` grep the old skill taught. `setup-add` stays as a pointer.

- **The catalog's authoring docs no longer describe a repo that does not exist.**
  `docs/AGENT_TEMPLATE.md` documented extensions only as subdirectories, a form the catalog uses
  zero times against 194 inline `<name>--extension.toml` files, and omitted ten keys the loader
  accepts — including `display-detail`, which 225 templates set, and `variadic`, `primary`,
  `sudo`, `[files.*]`, and the `cache-*` / `shared-*` pairs. `docs/BOOTH_SETUP.md` gave the
  startup path as `/etc/startup.d/` in two places and `/usr/share/startup.d/` in a third; 41
  setups use the latter and none use the former. Both are corrected, and `BOOTH_SETUP.md` gains a
  reference for the shared helpers that were documented nowhere — `skip-setup.sh`, `cb-has-*.sh`,
  `code-extension-source.sh`, and the `cb-web-icon.sh` / `cb-desktop-icon.sh` pair that 26 setups
  call and `test90` enforces.

  The four docs now point at each other and say which is which — patterns
  (`templates/README.md`, which nothing in the repo linked to), schema
  (`AGENT_TEMPLATE.md`), scripts (`BOOTH_SETUP.md`), recipes (`AGENT_RECIPE.md`) — and `AGENTS.md`
  lists them as catalog-authoring references instead of filing them under "helping users", which
  had been steering agents away from the guides for this repo's own `templates/` tree.

- **`keytool` and `jarsigner` now work in scripts, not just interactive shells.** `jdk--setup.sh`
  registered java, javac, jar, jcmd, jps and jstack with `update-alternatives` but not the signing
  pair, leaving them reachable only through the `JAVA_HOME/bin` that `/etc/profile.d` adds. A login
  shell reads that file; `booth -- ./build.sh` does not, since it runs via `runuser -u coder --`.
  So anything that signed an artifact from a script — an Android APK, a JAR, a self-signed TLS
  cert — failed with `keytool: command not found` while working perfectly when typed by hand, which
  is the worst version of this bug: it only appears in automation. Both are now registered
  alongside the rest. New `tests/complex/test-boothfile-jdk-tools` asserts all eight tools resolve
  in a non-login shell, that `keytool` executes, and that it can actually produce a keystore.

- **A selected template can no longer stop a booth from starting by asking for hardware the host
  does not have.** `FilterMissingDevices` drops a `--device` run-arg whose host node is absent,
  with a warning, exactly as `FilterMissingVolumeMounts` already did for bind mounts whose host
  path is missing. Before this, `--device /dev/kvm` on a machine without KVM — Docker Desktop on
  macOS, virtualization disabled in BIOS, a nested VM without nested virt — failed in `docker run`
  before the container existed (`error gathering device information ... no such file or
  directory`), which is a hard stop rather than a degradation. Only the missing flag/value pair is
  dropped; the rest of the run-args are untouched.

  This generalizes beyond Android: any template asking for `/dev/dri`, a serial device, or a GPU
  now degrades the same way. It is the run-args counterpart of the rule the setup scripts already
  follow when they warn and skip on an unsupported architecture.

- **Android is now something a booth can be configured for, rather than hand-written.** There was
  no Android anything in the catalog — a project that needed to build an APK had to hand-roll the
  whole thing in its `Boothfile`: fetch the command-line tools zip, move it to the
  `cmdline-tools/latest/` path `sdkmanager` insists on, pipe `yes` at the license prompts, then
  install platform-tools, a platform and build-tools by hand. `setup android-sdk` does that, with
  `ANDROID_CMDLINE_TOOLS`, `ANDROID_API` and `ANDROID_BUILD_TOOLS` as args so a rebuild cannot
  silently move the toolchain under the app. It `requires` java, because `sdkmanager` is a Java
  program and the failure otherwise is an unhelpful one at build time.

  The emulator is a separate `+emulator` extension rather than part of the SDK: the system image
  is multiple gigabytes, and building an APK never needs it. It also installs the X11, GL and
  audio client libraries the emulator binary links against even under `-no-window`, without which
  it dies at load time long before reading an AVD. That list includes `libpng16` and `libxkbfile`,
  which are easy to miss: they are pulled in by the Qt libraries the emulator bundles, so a
  headless `-no-window` boot succeeds without them and only `emulator -version` — or anything
  touching the UI path — fails, with `libpng16.so.16: cannot open shared object file`.

  On a desktop variant the emulator extension also installs an **Android Emulator** desktop icon
  and Development menu entry, backed by a `cb-android-emulator` launcher. A bare `emulator` with
  no AVD does nothing useful and an unaccelerated one exits with an error, so a naive launcher
  would look like a double-click that did nothing; this one creates an AVD on first run (deriving
  the package spec from whichever system image is installed, so it follows `ANDROID_API`) and
  chooses hardware or software acceleration from whether `/dev/kvm` is usable. It runs in a
  terminal so first-run AVD creation and any failure are visible.

  The AVD is created against a device profile (`pixel_6`, overridable with `CB_AVD_DEVICE`) rather
  than `avdmanager`'s bare defaults, which are actively broken for an emulator: with no `-d` it
  writes `hw.mainKeys=yes`, meaning "this device has physical Back/Home keys, so do not draw the
  on-screen navigation bar". An emulator window has no physical keys, so nothing draws them and
  nothing responds — the app cannot be left. The same defaults give a 320x640 mdpi screen, far
  below what Android 14's system UI expects, and `hw.keyboard=no`, so the host keyboard never
  reaches the guest. The launcher fixes all three and names the software rasterizer explicitly,
  since a booth has no GPU for `auto` to find.

  `+kvm` is the third piece, and it is safe to select anywhere: a host without `/dev/kvm` now
  drops the device with a warning (see the `FilterMissingDevices` entry above) rather than failing
  `docker run`. It is off by default only because it is useless without the emulator. Notably it
  carries **no** host-specific gid. The device node keeps its host `root:kvm 0660` ownership
  inside the container, which `coder` cannot open; the obvious fix is `--group-add <the host's kvm
  gid>`, which is unportable and fails silently on any other machine. Instead a `startup--45.sh`
  hook relaxes the mode container-side, which is safe because `/dev` in a container is a private
  tmpfs — verified: the host's node is still `660 root:kvm` afterwards.

  Without KVM the emulator does not fall back on its own, it refuses to start outright (`x86_64
  emulation currently requires hardware acceleration!`); `-accel off -gpu swiftshader_indirect`
  runs it in software. Measured on the example: boot to `sys.boot_completed` takes ~20s with KVM
  and ~258s without, and the APK installs and reaches the foreground either way — so an
  unaccelerated emulator is viable for a one-shot check and miserable for an edit-run loop.

  Google publishes the platform tools, build tools and emulator for linux x86_64 only, so both
  setups warn and skip on arm64 rather than failing the build, and both templates carry
  `unsupported-arch`.

  New `examples/workspaces/android-example` builds a signed, verifying APK from a one-Activity
  app using `aapt2`/`javac`/`d8`/`apksigner` directly — no Gradle, and so no network — which
  makes it a real test of the toolchain rather than of the package mirror. It passes
  `--min-sdk-version`/`--target-sdk-version` to `aapt2 link` explicitly, which the Android Gradle
  Plugin would otherwise inject from `build.gradle`: undeclared, `targetSdkVersion` falls back to
  `minSdkVersion` and then to 1, and Android 14+ refuses to install anything targeting below API
  23 with *"app isn't compatible with your phone"* — a message that sounds like an ABI mismatch
  and is really a deprecation floor. Nothing else catches it, because such an APK still builds,
  signs, verifies under v1/v2/v3, and installs fine on the emulator; the example's test asserts
  both values are present.

## 0.70.0

- **A build that cannot reach the GitHub API installs viewmd 0.5.0, not 0.2.0.**
  `viewmd--setup.sh` asks the GitHub releases API to resolve `latest` and falls back to a
  pinned default when the answer comes back empty. That call is anonymous and rate-limited,
  so the fallback is an ordinary outcome on a busy runner rather than an edge case — and the
  pin had stayed at `0.2.0` while upstream reached `0.5.0`, so those builds quietly produced a
  booth three minor versions behind, announced only by the one warning line in the build log.

  The pin is now `0.5.0`. Checked against the release rather than against the tag name: both
  `viewmd-linux-amd64` and `viewmd-linux-arm64` download at `v0.5.0`, both match the
  `SHA256SUMS` entry the script's `awk` looks for, and the binary reports `0.5.0`.

## 0.69.0

- **Puppeteer and Selenium now work on Apple Silicon, and Chrome says why it cannot.** Both
  setups were hard-wired to Chrome for Testing, which Google builds for `linux64` only — the
  API's stable channel lists `linux64, mac-arm64, mac-x64, win32, win64` and nothing else for
  Linux. On an arm64 Docker host that meant Selenium failed the build outright and Puppeteer
  installed an x86-64 binary that died with `rosetta error: failed to open elf` on first launch.
  Selenium's `aarch64` branch claimed to route around it via `@puppeteer/browsers`, but that
  fetches from the same CDN, so it was dead code that could never have worked. Debian Bookworm
  *does* build `chromium` and `chromium-driver` for arm64, so on arm64 both setups now use those
  instead: Puppeteer gets `PUPPETEER_EXECUTABLE_PATH` and skips the pointless download, Selenium
  gets a matched chromium + chromedriver pair behind the usual `chrome` / `chromedriver` names.
  Same engine, no API change, and the two complex tests that were skipping on every Mac now run.
  The Bookworm repo dance — add, pin `APT::Default-Release` to Ubuntu, install, remove, refresh —
  moved into `cb-install-chromium.sh` so `chromium-browser`, `selenium` and `puppeteer` cannot
  drift apart on the pinning or the cleanup.

  Google Chrome itself has no such fallback — Chromium is a different browser, not a build of
  Chrome — so `google-chrome--setup.sh` keeps skipping on arm64, but it no longer does it
  silently. It printed `Chrom installation is not supported.` and `exit 0`, which meant the image
  built green and the missing browser surfaced only when someone tried to run it. It now explains
  what happened, why, and the three ways forward (`chromium`, `firefox`, or Chrome on the host
  Mac against the port the booth exposes), and leaves a `/usr/local/bin/google-chrome` stub that
  repeats it at runtime instead of `command not found`. The stub never overwrites a real wrapper,
  so selecting `chromium` alongside it still wins.

  **The principle: a tool upstream never built for your architecture warns, it does not fail.**
  One absent browser must not take down a build in which every other setup succeeded.

- **`booth config` says up front which tools cannot install on your machine.** Templates declare
  `unsupported-arch` + `unsupported-arch-note` in `template.toml`; the TUI marks those rows with
  `!`, opens the detail panel with an amber *Not available on arm64* block, and warns on select —
  while still allowing the selection, because the booth does build without it. `booth template
  show` prints the same note. Only `google-chrome` is flagged today; `chromium`, `firefox` and
  `playwright` all have arm64 builds and are deliberately not. Guarded by
  `test92-arch-unsupported-is-declared.sh`, which also holds the warn-don't-fail rule above.

- **`build-all.sh` printed `✔ BASE` and `All builds completed successfully` over a base image it
  never rebuilt.** On macOS every local build had been a silent no-op: `docker-build.sh` expands
  `"${no_cache_arg[@]}"`, and when `--no-cache` is absent that array is empty — which bash 4.4+
  (every Linux) expands to zero words but bash 3.2, the bash macOS ships, rejects as an *unbound
  variable* under `set -u`. The build aborted at that line. Two things then hid it: the abort left
  the previous image tagged and dated as if current, and the `trap 'CleanupStaging' EXIT` ended the
  script with the cleanup's status rather than the failure's, so the caller saw exit 0. Found only
  because a newly added setup script kept coming back `command not found` inside a booth built from
  an image that had, in fact, not changed in a day.

  The array expansions now use `${arr[@]+"${arr[@]}"}` (the idiom `build-all.sh` already used for
  `DOCKER_FLAGS`). The status masking is fixed with a `BUILD_COMPLETED` flag rather than the
  obvious `trap 'rc=$?; …; exit $rc'` — measured, not assumed: on bash 3.2 a *fatal* shell error
  runs the EXIT trap with `$?` still `0`, so re-raising `$?` would have kept reporting success for
  precisely the failure class that caused this. A build that does not reach the end of the function
  now cannot exit 0.

- **The whole `CONFIG-TUI` suite was dead on macOS — 18 tests reporting as product bugs.** The VHS
  runner shelled out to `timeout 120 vhs …`, and `timeout` is GNU coreutils: macOS ships neither it
  nor Homebrew's `gtimeout` by default. It exited 127, vhs never started, no frame was ever
  captured, and every test then failed asserting on files that nothing had written. The suite's
  own dependency gate checked `vhs`, `ttyd` and `ffmpeg` but not `timeout`, so it ran instead of
  skipping. Now resolved through `run-with-timeout`, which prefers `timeout`, then `gtimeout`, and
  otherwise runs unguarded — a bash watchdog was written first and backed out after measurement:
  it needs the command backgrounded, and a backgrounded vhs cannot reach ttyd
  (`net::ERR_CONNECTION_REFUSED`), so the guard broke the thing it was guarding.

  That left 2 of 18 failing — `test14-tui-preserve-pin` and `test18-tui-slash-pin` — which looked
  like a param-pin data-loss bug in `booth config` and were not: **both were the same BSD/GNU
  divergence one layer down, in the tests' own fixtures.** Each seeds its scenario by hand-pinning
  a value with `sed -i 's/…/…/' Boothfile`. BSD sed reads the *script* as `-i`'s backup suffix and
  the filename as the script, exits 1, and changes nothing — so the pin under test was never
  written, and the assertion that it "survived a save" failed against a file that had never held
  it. Instrumenting the binary settled it: `existingArgs` reached `buildPreSelection` with
  `PLAYWRIGHT_VERSION:latest`, never `1.58.2`. The pin-preservation code was working the whole
  time, and a manual non-TUI reconfigure preserved `1.58.2` correctly.

  Both now use a `sed-inplace` helper that picks the GNU or BSD form by feature detection, and —
  more importantly — **assert that the seed landed** before testing anything. A fixture step that
  can fail silently makes the test that follows meaningless in whichever direction the bug
  happens to push it. The same bare `sed -i` in `test-cache-mount`'s cleanup was fixed with the
  matching `sed_inplace` helper in `tests/common--source.sh`.

- **Seven `CONFIG` tests failed on macOS and passed on Linux, for the same reason twice over.**
  `test90-web-servers-have-desktop-icon.sh` used `\+` inside a basic `sed` regex — a GNU
  extension that BSD `sed` reads as a literal plus — so the substitution never matched and every
  `--start` lookup came back empty. The `--id` lookup had it too, which meant the "web-service ids
  are unique" assertion had been silently checking nothing on macOS. Both switched to the portable
  `[ =][ =]*`.

## 0.68.1

- **`curl … /booth | bash` hands off to the installer again.** The piped install
  aborted with `BASH_SOURCE[0]: unbound variable` instead, for anyone following the
  one-liner in `docs/AGENT_SETUP.md`. Shipped in 0.68.0; 0.67.0 and earlier are fine.

  The wrapper spots a piped invocation by comparing `$0` against the shell names,
  because piped there is no script path to compare. The bare `bash` arm of that
  comparison had been replaced with a placeholder that can never match — a debugging
  edit that rode along, unnoticed, with the commit adding the test for it. `sh` and
  `zsh` still matched, so the only form that broke was the one every doc advertises.

  Falling past the handoff is not a graceful degradation: piped, `$0` is `bash` and
  `BASH_SOURCE` is empty, so the next thing the wrapper does — `realpath
  "${BASH_SOURCE[0]}"`, to resolve its own location — reads an unset element under
  `set -u` and kills the script. The handoff branch is first in the file precisely so
  that path resolution never runs on a `$0` that is not a path.

## 0.68.0

- **Every text box in the config TUI now takes `←`, `→`, `Home` and `End`, and draws
  its caret where the cursor actually is.** A mistyped module path had to be
  retyped from the mistake onward, because the cursor could only ever sit at the end
  of what was typed.

  Half of that was invisible rather than missing: four of the six text fields already
  moved a cursor on `←`/`→` and already inserted at it, but **every one of them drew
  the caret glued to the end of the value**. Moving the cursor therefore looked like
  nothing had happened, and the next character appeared somewhere the caret said it
  would not. `caretText` now draws the cursor at the cursor, at all six sites, as a
  **reversed cell** — the way a terminal draws its own — covering the character it is
  on, or the blank cell past the end of the value. Reversing a cell that is already
  there means the text does not shift as the cursor walks it, which a glyph wedged
  between two characters would have done.

  The reverse is written as `\x1b[7m` … `\x1b[27m` by hand rather than through a
  lipgloss style, because a style ends its output with a full reset: that would also
  drop the background the field is painted with and leave the rest of the row
  unstyled. `27` turns off reverse and nothing else. Two padding calculations — the
  search box and the confirmation field — counted the value with `len` and now use
  `lipgloss.Width`, since those escapes cost bytes and no columns.

  The keys themselves come from one `moveTextCursor` helper rather than four copies of
  the same switch, the same way one `typedText` already answers "what text does this
  key contribute" for all six fields: a field cannot grow its own idea of Home if there
  is only one. It answers before the field's own switch does, so an open edit claims
  `←`/`→` from the tab bar for as long as it is open — that was already true, and now
  `Home`/`End` cannot fall through to "jump to the first row" either.

  Two fields gained more than movement. The **search bar** is the only one drawn in a
  box of fixed width, and it used to window on the end of the query; `windowAround` now
  windows on the cursor, so `Home` in a long query brings the head of it — and the caret
  — back into view instead of scrolling both off the left edge. The **overwrite
  confirmation** had no cursor at all: characters appended and Backspace only ever ate
  the last one. Typing that word in full is the only way past that dialog, so mistyping
  it has to be fixable in place.

  Positions are byte offsets, which stays correct because every one of these fields
  already filters its input to printable ASCII — one byte, one column.

- **The config TUI takes the mouse now: click a tab, a row, a checkbox, a parameter;
  scroll with the wheel.** No flag — `booth config` asks the terminal for mouse
  reporting and handles clicks and the wheel; motion and releases are ignored, since a
  release would double-handle every click and there is nothing here to drag.
  Hit-testing needed no new bookkeeping, because the screen is a fixed stack of rows
  (`contentHeight()` subtracts exactly the seven it is not) and **both left panels
  already render one line per row** — `buildConfigRows` makes group headers rows, so a
  click is `rows[scrollOff + y - 4]` with no guessing. The one panel that does not work
  that way is the right one, where wrapped description text of unpredictable length sits
  above interleaved label headers and value rows: rather than reconstruct that in the
  handler — a second copy of the arithmetic, and the copy is what drifts — the detail
  renderers now hand back the line→row map they filled while drawing, re-keyed by the
  same scroll offset that moved the lines. Same for the tab bar (`tabLabels` draws it and
  hit-tests it) and the `◄ ►` arrows, whose columns are derived from the very string the
  row renders.

  **The footer now carries `[ Save (Ctrl+S) ]` and `[ Cancel (Ctrl+E) ]`**, flush right on the hint
  row, which is also where the `Ctrl+S` / `Ctrl+E` hints used to be spelled out — the
  buttons name both the action and its key, so repeating them only crowded the row. Save
  is the same code path as the key, including the typed confirmation on a booth with
  hand-written files: a button must not become a way around that guard. Cancel asks
  first, and asks *in place* — the pair becomes `[ Discard (ENTER) ]` and `[ Back (ESC) ]`,
  so the mouse that raised the question can answer it instead of sending the user to the
  keyboard mid-gesture, and while it stands a click anywhere else is ignored so a stray
  one cannot discard a configuration. Clicking Save mid-edit commits what was typed
  rather than saving the state from before it. Too narrow a terminal drops the buttons
  rather than drawing them somewhere wrong; the keys are unaffected.

  **Cancel only asks when there is something to lose.** Closing a booth you only
  opened to look at used to cost a confirmation about discarding nothing. Whether there
  is anything to discard is answered by comparing the editable state — selections, param
  values, config fields — against a snapshot taken when the TUI opened, *after* `--select`
  and the other flags were applied, so pre-filled values are not counted as the user's
  edits. A `dirty` flag flipped at each mutation was the obvious alternative and the wrong
  one: every future handler would have to remember it, and the one that forgot would make
  the TUI lie about unsaved work. Comparing cannot forget, and it buys a property a flag
  could not — selecting a template and deselecting it again is genuinely no change, so it
  does not ask. A half-typed value has not reached the maps yet, so it counts as unsaved
  on its own.

  That uncovered a gap while wiring it: `Ctrl+S` and `Ctrl+E` were **swallowed inside
  every text field** — they fell through to the "insert a character" branch, so the only
  ways out of an edit were Enter and Esc, even though the footer buttons beside them
  worked. Both keys now reach their handlers from inside an edit, whatever the cursor
  resolves to: Ctrl+S commits what was typed and saves, Ctrl+E weighs it and asks.

  Where a click and a keypress mean the same thing they now *are* the same thing:
  `activateConfigRow` is what Space does to a config row, `stepSuggest` is what the arrow
  keys do to a suggested value, and both are called from the mouse — so neither input can
  drift into meaning something the other does not. Deliberate asymmetries: clicking a
  **row** only moves the cursor while clicking its `[ ]` **marker** selects, so reading a
  description cannot silently change a selection; clicking away from an edit **keeps**
  what was typed, as Enter would, rather than stranding the TUI in edit mode with the
  next keystroke going somewhere invisible; the startup warning dismisses on a click, but
  the overwrite confirmation ignores the mouse entirely, because it exists to make
  destroying hand-written files cost more than a reflex.

  **The trade, stated up front:** owning the mouse costs the terminal's own click-drag
  text selection, so the footer says so on open and points at Shift+drag. Verified in a
  real terminal by writing SGR mouse sequences (`ESC[<0;x;yM` — byte-identical to a real
  click, since the TUI requests `1006`) into a PTY: a booth selected, its package list
  filled and its `GO_VERSION` stepped from `1.25.7` to `1.25.0` by clicks alone, then
  saved and read back from the generated Boothfile. VHS has no mouse, which is why the
  proof is a PTY. 22 unit tests cover the rest, several asserting against `View()` itself
  so that adding a header line breaks the row map loudly instead of shifting every click
  by one.

- **You could not paste into the config TUI, and nothing said so.** Reported against
  `go-pkg`'s package field, where the value being typed is a module path copied from a
  browser — the worst possible thing to retype. Every text field tested
  `len(msg.String()) == 1` before accepting a character, and a paste is not one character:
  Bubble Tea enables bracketed paste by default, so the clipboard arrives as a single
  `KeyRunes` message whose `String()` is deliberately wrapped in `[...]` (so key bindings
  cannot match a paste). Both halves of the test failed and the paste was dropped silently.
  Driving the real TUI through a PTY found a second shape with the same fate: Bubble Tea
  coalesces "the longest sequence of runes that are not control characters" from one read
  into **one** `KeyRunes` with no paste flag, so a terminal without bracketed paste, an
  `xdotool type`, a laggy link, or a multi-rune IME commit also lost everything but nothing.
  One `typedText` helper now answers "what text does this key contribute" for all six input
  sites — search bar, config string/int/list fields, single-value params, variadic package
  rows, and the overwrite confirmation — and the payload is filtered to printable ASCII, so
  the newline that comes with a copied *line* cannot end up inside a Boothfile value. Int
  fields keep filtering per character, so a pasted `30 minutes` still becomes `30` rather
  than a `config.toml` that will not decode. Pasting `gopls@latest,dlv@latest` into one
  package row yields two rows, which falls out of the comma-joined storage. Verified in a
  real terminal: a bracketed paste written to a PTY in one chunk lands in `GO_PKGS` and saves
  as `arg GO_PKGS=golang.org/x/tools/gopls@v0.16.1`.

- **Every package-install page now shows how to write a version — and how to write one
  without.** `go-pkg` and its 18 siblings offered a `*_PKGS` field with no hint of the syntax
  it expects, and that syntax is not shared: `@` for npm/bun/yarn/deno/code-extension (their
  own), `@` for cargo/dotnet/hex/luarocks (a CodingBooth convention the install script
  rewrites into `--version`), `==` for pip/uv, `=` for conda/apt, `:` for gem, `-` for
  cabal/pecl, `/` for conan. Each page's description now ends with the two forms side by side
  (`ripgrep`, or `ripgrep@14.1.0`) — last, so they stay on screen when the panel scrolls to
  keep the focused field visible. The three pages with no unversioned form say so plainly:
  `go install` refuses a bare module path (so the floating form is `@latest`), a Conan
  reference *is* name plus version, and `deno add` needs an `npm:`/`jsr:` prefix. Written from
  an audit of what each `*--install.sh` actually runs, not from the manager's documentation.

- **`install pecl redis-6.0.2` could never have worked.** The documented `-version` pin fed
  the whole spec back as the shared-object and ini basename, so pecl built `redis.so` while
  the script demanded `redis-6.0.2.so` and failed the image on its own post-install check.
  It now strips a suffix that looks like a version or a PECL state tag (`-6.0.2`, `-beta`)
  for those names only, leaving a name that merely contains a hyphen alone; the `.so` check
  stays, so a wrong guess still fails loudly instead of installing something unloaded.
  `tests/setups/test--pecl-install.sh` pins both directions with a stubbed `pecl`.

## 0.67.0

- **The PlantUML server never worked — it answered `503` forever, and the icon made that
  visible.** Reported as "PlantUML does not start when I click", and the click was not the
  problem: `start-plantuml` bound its port in ~1s, so `cb-web-open`'s liveness check passed
  and it opened a browser onto an app that was not there. The war never deployed. Established
  by measurement, not reading — every combination was timed to first `HTTP 200`:

  | attempt | result |
  |---|---|
  | `jetty-runner` 12.0.16 (as shipped) | 503 forever |
  | `jetty-ee10` / `ee9` / `ee8` runner 12.0.16 | 503 forever |
  | `jetty-home` 12.0.16 + ee9 modules | 503 forever |
  | `jetty-runner` 11.0.24 | deploys, renders SVG, JSP editor dies: *No InstanceManager set* |
  | **`jetty-home` 11.0.24 + `jsp` module** | **HTTP 200 in ~2s, Monaco editor, renders** ✅ |

  Two things were wrong at once. The war is `web-app 5.0` (Jakarta EE 9), which is **Jetty 11**
  natively — Jetty 12's "ee9" is a compatibility layer, not the same thing. And `jetty-runner`
  cannot supply the Jasper `InstanceManager` the editor's JSPs need, so even on 11 it served
  diagrams but not the UI; the full distribution's `jsp` module does. Jetty's own errors were
  invisible throughout because the war ships no SLF4J provider, so deployment failures went to a
  NOP logger — the diagnosis needed one bolted on. PlantUML's built-in `-picoweb` was evaluated
  and rejected: it renders correctly but exposes only a rendering API, so adopting it would have
  quietly traded the editor away. Verified end to end through the edited setup: click → start →
  `HTTP 200` in ~1s → `<title>PlantUML Server</title>` → SVG renders.

- **Web-app launchers now carry the app's own artwork instead of a generic globe.** `cb-web-icon`
  treats an `--icon` that names an existing *file* as artwork: it copies it to
  `/usr/share/codingbooth/icons/<id>.<ext>` and references it by absolute path (which the
  desktop-entry spec allows, and the Jupyter launcher already did). The copy is the point — the
  source often sits in a build tree a later cleanup deletes, and an `Icon=` pointing at a deleted
  file renders blank. Each setup picks its own: **Excalidraw** takes upstream's `favicon.svg`
  (scalable, preferred over the raster candidates), **Scratch** its `favicon.ico`, and **PlantUML**
  has its favicon extracted from the war with `unzip`. Every one falls back to a themed icon
  (`x-office-drawing`, `applications-education`, `applications-graphics`) if the layout ever
  shifts, so a missing asset can never fail an install. **Mermaid** keeps a themed icon by design:
  its editor page is authored by the setup rather than taken from a Mermaid build, so there is no
  upstream mark to borrow.

- **viewmd gets a desktop icon, and starts on click.** Registered from a new
  `viewmd-desktop-icon--setup.sh` rather than from `viewmd--setup.sh`, because of *when* each runs:
  viewmd is installed into the **base** image, where no desktop exists, so `cb-web-icon` would
  correctly no-op there and the icon would never reach any variant. The four desktop Dockerfiles run
  the new setup after their DE is in place. It also installs `start-viewmd`, which serves the
  project mount (`/home/coder/code`, falling back to `$HOME` when a booth has no code directory) on
  viewmd's own port 8765. Verified in a desktop image: descriptor, launcher, `/etc/skel/Desktop`
  entry, and a simulated click on a stopped service returning `HTTP 200`.

  Worth stating plainly, since it prompted the question: **click-to-start already worked** for every
  web launcher. `cb-web-open` checks the port, runs `START_CMD` when nothing is listening, waits for
  it, then opens the browser — confirmed against a stopped service. Nothing needed changing;
  PlantUML only looked like a click problem because it started and then served 503.

- **Desktop icons now start at the top-left and grow right, not from the centre.** Centring
  re-derived the starting column from the number of launchers, so *every* icon shifted whenever one
  was added or removed and nothing kept a stable position between booths. The row now starts at a
  fixed column 1 — column 0 stays reserved for xfdesktop's own Trash / Filesystem / Home — and
  appends rightwards, wrapping to column 1 of the next row. Verified by running the arrangement
  script against a mocked X server: launchers land at columns 1,2,3…; a 12-icon narrow screen wraps
  to row 1 col 1 and never collides with column 0; and adding a launcher leaves the existing ones
  exactly where they were. Note the arrangement is one-shot per home (a marker file preserves manual
  re-arrangement), so an existing booth keeps its current layout.

  `tests/config/test90` covers viewmd now too (7 services). Extending it surfaced a flaw in the
  guard itself: it located the registration with an unanchored `grep`, which matched
  `cb-web-icon.sh` in a *comment* rather than the call, and the new setup — which explains itself in
  its header — was the first file to expose it. Now anchored to the start of a line.

- **One flaky test cost a 28-minute re-run of 116 that had nothing wrong with them.** The release
  pipeline's `integration-tests` was a single job running three suites as sequential steps, so any
  failure meant re-running all of it. That is not hypothetical: the 0.67.0 run failed with
  **115/116 complex tests passing**, the one casualty being `test-boothfile-bash-nb-kernel`, whose
  image build died on `git clone https://github.com/pyenv/pyenv.git` returning **HTTP 503**. It is
  the norm, not the exception — every recorded failure of this stage is the same shape: runs
  `30166469987` and `30149483477` (`test-boothfile-grok`), `28998933234` (`test-boothfile-mkcert`),
  `28282865658` (`test-boothfile-build-essential`), and `29706988370`, which took out six tests at
  once. Scanning those logs for causes turns up **only** 429/502/503 — not one logic failure in the
  set.

  So the job is now **three jobs** — `go-integration-tests`, `basic-tests`, and `complex-tests`
  sharded four ways — and "Re-run failed jobs" re-runs only what broke. The complex suite is ~23min
  of the ~28min total, so it is the only part worth sharding; the other two are 33s and 87s. Shards
  are round-robin over the sorted test list, which needs no per-test timing table to maintain and
  measures out at 8.5/5.5/4.9/4.2 min against the 0.67.0 run's real durations. `fail-fast: false`
  keeps a failing shard from cancelling its siblings — otherwise the re-run tells you nothing about
  the tests that were killed mid-flight. Wall clock drops from ~28min to ~11min, and the price of a
  flake drops from 28min to one shard.

  `run-complex-tests.sh` grew the selection to make that possible: `--shard N/M`, explicit test
  names, `--list`, and `--no-retry`. A failing run now prints the exact command to re-run just the
  failures. `tests/config/test91` guards the part that can silently rot — that shards are an **exact
  partition** at 2/3/4/5/8 shards wide, since a test that lands in no shard is never run and CI
  stays green while covering less than it claims — plus balance and every rejection path, because a
  typo in the CI matrix silently reinterpreted as "run everything" would be worse than an error.

  **On the flakiness itself**, two changes. The runner now retries a failed test **once, and only
  when its output matches a transient-network signature** (429/502/503/504, rate limit, connection
  reset, DNS failure, TLS timeout). A real assertion failure still fails on the first attempt — this
  buys reliability without the usual cost of blanket retries, which is that genuine bugs get papered
  over. Retries are counted and reported even on a green run, so a suite that only stays green by
  retrying says so out loud. And the actual 503 got fixed at the source: **seven `git clone` calls
  across six setups had no retry at all** — `python` (the pyenv clone that broke 0.67.0), `ruby`,
  `jenv`, `kubectx`, `excalidraw` and `scratch`. Each now retries three times with backoff, clearing
  the partial clone first, since git refuses to clone into a non-empty directory. Verified against a
  stub `git` under `set -Eeuo pipefail` with an `ERR` trap: transient-then-success exits 0 without
  tripping the trap, and a persistent failure still exits 1 with a clear message.

  Not addressed here, and worth a decision: **89 of the 97 setups that use `curl` pass no `--retry`
  at all** (`mkcert` is the model, with `--retry-all-errors` and a pinned fallback). The runner-level
  retry covers them in CI, but nothing covers a user's own build. Related: the 429s specifically come
  from the unauthenticated GitHub API budget being shared per runner IP and exhausted mid-sweep;
  passing a token via BuildKit secrets would raise it from 60/hr to 5000/hr, but that puts a
  credential into the image build path and needs deciding rather than defaulting.

- **Half the web-UI tools never got the desktop icon the feature promised.** `cb-web-icon` landed
  wired into exactly three setups — Jupyter Notebook, CloudBeaver and Scratch — and the other three
  web servers in the catalog were simply never hooked up. **Excalidraw**, **Mermaid** and
  **PlantUML** each installed a `start-<name>` launcher and served an HTTP UI, but on the desktop
  variants nothing pointed at them: no icon, no waybar button, and no `/etc/cb-web-services`
  descriptor at all. Only someone who already knew the starter name could reach them. Excalidraw is
  the sharpest case, since it is a near-clone of `scratch--setup.sh` — which registers its icon
  correctly — so the omission was a copy that stopped one line short. All three now register a
  launcher the same way. Verified by running the three registrations against a stock
  `desktop-xfce` image: each writes its descriptor, its `/usr/share/applications/<id>-web.desktop`,
  and lands in the `/etc/skel/Desktop` registry alongside the app icons.

  What let it slip is that **nothing tested this path** — no test anywhere referenced `cb-web-icon`
  or `cb-web-open`, so three missing icons cost nothing. `tests/config/test90` closes that, and it
  *derives* the set it checks rather than listing it: a setup that installs a
  `/usr/local/bin/start-<name>` and documents an `http://localhost:` URL is a web-UI server and
  must register an icon, minus the desktop environments themselves (XFCE, KDE, LXQt, Wayland),
  which match the shape but host the icons rather than needing one. So the next web tool added is
  covered on arrival instead of waiting for someone to notice. It also asserts each icon's
  `--start` names the starter that same setup installs — an icon that launches a command nothing
  provides is worse than no icon — that ids stay unique, since they key
  `/etc/cb-web-services/<id>.conf` and a collision would silently overwrite a descriptor, and that
  the derivation still finds at least six services, so a rename cannot quietly empty the candidate
  list and turn the whole guard into a no-op that always passes. Confirmed to fail by removing the
  Excalidraw registration again.

- **The wrapper test suite could not run on a Mac, and nothing ran it anywhere else.** All 21
  non-DinD tests in `tests/wrapper/` died in the shared helper with `privileged[@]: unbound
  variable` — bash 3.2, which is what macOS ships as `/bin/bash`, treats `"${empty[@]}"` as unset
  under `set -u`, so `run_in_container` aborted before reaching docker. `_lib.sh` now uses the
  `${arr[@]+"${arr[@]}"}` guard already used in ten other places in the tree. With that fixed the
  suite is wired into CI: a new `wrapper-tests.yaml` workflow builds the test image (Buildx with a
  GitHub Actions layer cache) and runs the suite on any push or PR touching `booth` or
  `tests/wrapper/**` — the first workflow in the repo that runs tests at all. `080-public-install`
  is held out of it, because it measures what is deployed at codingbooth.io rather than the
  checkout and so can go red for reasons no commit here caused; `run-all.sh` gained the
  `--include-public` opt-in its own test headers had always documented but nothing implemented.
  Naming a public test by number still runs it. That test was itself failing, and had been since
  `7fbab00d` slimmed the wrapper in May: it asserted two lines that commit deleted — the
  pipe-install banner, which the published `install.sh` cannot reach because it fetches the wrapper
  with `curl -o` rather than piping it, and a `✅ CodingBooth has been installed.` banner that no
  longer exists anywhere. Both are replaced by assertions on what the flow prints now, including
  the `shell-config` step that nothing checked. The full suite is 22/22 with `--include-public`.

- **`install apt` could not install anything on Apple Silicon once `booth config` stamped a
  snapshot.** `apt-example` and `systemlib-example` both failed with `E: Unable to locate package`
  for packages that plainly exist — `ripgrep`, `sqlite3`, `libcurl4-openssl-dev` — right after an
  `apt-get update` that had just downloaded the very index listing them. The cause is that Ubuntu's
  snapshot service only mirrors the primary archive: `apt-config dump` maps
  `archive.ubuntu.com`/`security.ubuntu.com` to `snapshot.ubuntu.com`, has no entry for
  `ports.ubuntu.com`, and `snapshot.ubuntu.com/ubuntu-ports/<id>` answers 401. On arm64 — which is
  every Mac build — apt therefore ignored `--snapshot` while *updating* (fetching the live ports
  lists, hence the reassuring output) and then honored it while *installing*, resolving against a
  snapshot index that was never populated. Anything already in dpkg's state still "installed", so
  the failure looked arbitrary: `jq` and `tree` passed, `ripgrep` did not. `apt--install.sh` now
  passes `--snapshot` only on amd64/i386 and elsewhere prints a warning and resolves against the
  live archive, so arm64 builds work and lose the freeze loudly instead of breaking. Verified both
  directions against the real base image: on arm64 the warning appears and `ripgrep` installs, on
  `--platform linux/amd64` the `🧊 Pinning` line still appears and the fetch still comes from the
  snapshot service. The complex test that should have caught this installed only `jq` — preinstalled
  in the base image, so it resolved from dpkg regardless of the pin; it now also installs `ripgrep`,
  which can only come from the archive. Documented as an amd64/i386-only guarantee in
  REPRODUCIBILITY.md (a Mac-built booth is Tier 1 for apt, not Tier 2) and in BOOTH_INSTALL_APT.md.

- **`booth install` reported "already installed" even when the binary was missing.** The install
  path short-circuited on the mere presence of the lock file, so a project whose lock pointed at a
  version that was no longer in the cache (cleared cache, fresh checkout of a tree that commits the
  lock) got *"CodingBooth is already installed … use update"* — while `booth version` for the same
  project correctly reported `(binary missing)` and a plain `booth <cmd>` auto-downloaded it. Only
  `install` was fooled. It now mirrors the run-mode auto-download: it checks `find_binary_dir` for
  the pinned version/platform and only claims "already installed" when the binary is actually
  present; otherwise it downloads the pinned version (honoring the lock's cache mode) instead of
  telling the user to run `update`. Verified end to end on macOS — install, nuke the cached
  version, `booth install` now re-fetches it; and re-running with the binary present still
  short-circuits without downloading. `tests/wrapper/014-install-when-binary-missing.sh` pins the
  new path; `011-install-idempotent.sh` still guards the already-installed case.

## 0.66.0

- **The force-push guard only ever blocked one of the four ways to force-push.** Accept Edits denied
  `git push --force*` in both flag positions and stopped there, so `git push -f` — the spelling
  most people actually type — went straight through. Confirmed in a booth rather than reasoned
  about, using `git reset --hard` as a control: that came back `PERMISSION-BLOCKED` while
  `git push -f nosuchremote master` came back `RAN`, failing only because the remote did not
  exist. The same probe turned up a fourth spelling nothing covered: `git push origin +master`
  forces via the refspec's `+` prefix, with no flag for a pattern to match. The list now pins all
  four, each in both positions, since a flag trails the remote as readily as it precedes it.
  Re-verified end to end: `-f` before and after the remote, `+refspec` with and without a remote,
  all blocked — and a plain `git push origin master` still runs, so the added patterns do not
  catch ordinary pushes. `tests/config/test89` asserts each rule. Note this leaves
  `--force-with-lease` denied along with the rest: it is the *safe* rewrite, and deny beats allow
  in Claude Code, so permitting it means narrowing the `--force*` pattern rather than adding an
  allow entry — worth deciding deliberately rather than by accident.

- **Accept Edits stopped blocking `curl … | bash`, which is how CodingBooth itself is installed.**
  The seeded deny list carried `curl *|bash*`, `wget *|bash*`, both spaced variants, and
  `chmod 777 *`. They read like safety rules; they were not. `Bash` is on the allow list, so
  `curl -o /tmp/i.sh URL && bash /tmp/i.sh` was never blocked, and `chmod 777 *` does not match
  `chmod -R 777 .` — the rules blocked a *spelling*, not a capability, and anything willing to
  use a different one walked straight past. Nor were they catching accidents: nobody pipes a
  remote script to a shell by mistake. What they did reliably block was the project's own
  documentation — `AGENT_SETUP.md` installs the booth wrapper with `curl -fsSL … | bash`, and
  `AGENT.md`'s setup-script template opens with the same line, so an agent following either got
  a refusal. (The `What NOT to Do` row naming `curl | bash` is about *persistence*, not safety:
  every other row in that table is, and the sentence after it explicitly permits ephemeral
  installs for experimentation.) Removed from all four copies of the list — the template plus
  the `blog`, `elixir-example` and `playground4` booths that carry hand-written duplicates.
  What stays is the part that earns its place: the git working-tree destroyers and the `rm -rf`
  guards are **anti-accident, not anti-adversary**. An agent reaching for `git reset --hard` to
  tidy up is a real failure mode, and the rule catches the spelling it actually uses. Removing
  the last entry of a list also leaves the one above it holding a comma, which would ship a
  `settings.json` Claude Code cannot parse — it nearly did here — so `tests/config/test89` now
  asserts the generated file is valid JSON, verified by reintroducing the comma.

- **A booth no longer asks whether you trust your own project, every single start.** Claude Code
  gates a folder behind "Quick safety check: Is this a project you created or one you trust?"
  before it will work in it. That gate is not a permission rule, so nothing in the Accept Edits
  allow list could ever have suppressed it — it is project state, recorded per path in
  `~/.claude.json` as `projects[<dir>].hasTrustDialogAccepted`. The settings cache persists
  `~/.claude/`, a *directory*; `.claude.json` is a file sitting beside it, outside the mount. So
  every start reseeded it from the host, whose copy records trust for host paths and has never
  heard of `/home/coder/code`: the booth's own "yes, I trust this folder" was written and then
  dropped at shutdown, and the prompt came back forever. The Accept Edits startup segment now
  stamps the flag into the seeded copy, beside the `jq` patch that already injects `rm -rf` deny
  rules for detected mounts — the same seed-then-amend shape, pointed at a second file. Stamped at
  run time rather than shipped in the seeded content because the path isn't knowable earlier:
  `CODE_NAME` can move the code directory, so the segment takes it from its own cwd. It steps
  aside when `~/.claude.json` is a bind mount, because then `cache/` or `shared/` owns the file and
  a persisted copy already carries the answer. Deliberately narrow: no `permissions.defaultMode` —
  the existing allow list already suppresses the prompts it covers (verified: `Bash` runs
  unprompted inside a booth), so setting a mode would change behaviour that works.
  `tests/config/test89` guards the emitted script and
  `tests/complex/test-claude-code-trust-stamp` guards the runtime result, including the
  step-aside; both verified by reintroducing the regression.

- **The Accept Edits extension no longer opens every session with a warning modal.** Its seeded
  `.claude/settings.json` listed `"mcp__*"` under `permissions.allow`, which Claude Code rejects —
  a glob is permitted only in the tool position, after a literal `mcp__<server>__` prefix. The rule
  therefore never allowed anything, and worse, it raised a blocking "Settings Warning" prompt that
  had to be dismissed on *every* launch before the session could start: an extension whose whole
  purpose is removing friction was adding a keystroke to each run. Dropped, with the reason
  recorded in the template — allowing an MCP server means naming it. The rule had been hand-copied
  into two other settings files, `blog/.booth/` and the shipped `elixir-example` workspace, so
  `booth example try elixir` handed every new user the same modal; both got the same fix. The
  second copy only surfaced because `tests/config/test89` asserts repo-wide rather than only on
  what it generates — worth remembering the next time a rule is duplicated by hand. Deny and ask
  rules accept wildcards anywhere, so the deny list is untouched.

- **Seeded credentials are now readable by the booth user.** Selecting `claude-code` auto-selects
  both its credential extension (which drops `~/.claude/.credentials.json` in through
  `/etc/cb-home`) and its settings cache (which bind-mounts `~/.claude` from `.booth/cache/`).
  booth-entry's copy runs as root, so the credential landed `root:root 0600` — and its blanket
  ownership sweep, `find "$HOME_DIR" -xdev -user root`, stops at the boundary of that bind mount
  and never reached it. The mount was present and the file was there, but `claude` runs as
  `coder` and got "Permission denied" reading its own credentials, so every booth fell back to
  an interactive login. booth-entry now hands over ownership of exactly what each seed/override
  layer copied, walking the *source* tree so the cost tracks the size of the layer rather than
  whatever the cache has accumulated. The same defect silently applied to `gemini-cli`, `goose`,
  `grok`, `oh-my-pi` and `opencode`, whose credential seeds also target a directory their own
  settings-cache extension mounts. `tests/complex/test-claude-code-credential-ownership` guards
  it; the existing `test-claude-code-credential-cache` could not, because it pre-creates the
  cached credential file on the host and `cp` over an existing file keeps that file's owner.
  `claude-code--setup.sh` also stopped advertising the old `~/.claude:/etc/cb-home-seed/.claude`
  recipe, which seeds session history along with the credential and, being no-clobber, loses a
  refreshed host token to the stale cached copy.
- **Booths started at the same time no longer fight over the same port.** Port selection was
  check-then-use: `isPortFree` bound the port, closed it immediately, and handed the number
  back — then `docker run -p 127.0.0.1:<port>` claimed it seconds later, after name
  resolution, sidecar startup and manifest writes had each made their own docker calls. And
  the default port spec is `NEXT`, which hands every caller the *first* free slot, so two
  booths starting together were not merely at risk of picking the same number, they were
  steered onto it. The loser died with `Bind for 127.0.0.1:11000 failed: port is already
  allocated` — exit 125 and no output whatsoever, which is why this had only ever been seen
  from the outside as booths intermittently returning nothing under a parallel test run.
  Measured on this machine, eight booths started simultaneously: **6 of 8 failed**.
  The fix is in two parts, because one alone is not enough. The socket found during the scan
  is now *held* rather than closed, so the port stays genuinely busy while the booth prepares
  (6/8 → 2-3/8). It cannot cover the rest: docker has to bind the port, so the listener must
  be released before `docker run`, and that call takes ~200ms to reach the networking step —
  a window another booth can still scan through. So the chosen port is also recorded as a
  claim file under `<tmp>/codingbooth-ports/`, which other booths consult during their own
  scan and which is dropped once the container is up. A claim older than 60s is ignored, so a
  booth killed mid-launch parks a port for a minute at most, and an unusable claim directory
  degrades to the held-socket behaviour instead of refusing to start. Eight and sixteen
  booths started simultaneously now succeed on distinct ports, **0 failures** across four
  runs. An explicit `--port` is untouched: it is a contract, so a conflict there still fails
  loudly rather than quietly moving.

- **`test-boothfile-aws-cdk` was failing on output that matched.** The test greps `cdk --help`
  for `synth|deploy`; both words are right there in the output it printed on failure. The bug
  was the plumbing: `echo "$VAR" | grep -q PATTERN` under `set -o pipefail`. `grep -q` exits at
  the first match, bash's `echo` builtin writes in buffer-sized chunks, and the write after the
  pipe closes takes SIGPIPE — so the pipeline reports 141 and the `if` takes the else branch
  even though the text matched. It is purely a function of payload size: measured at 4KB it
  never fires, at 60KB it always does, and `cdk --help` is 10,564 bytes — right in the
  coin-flip band, 16 spurious failures in 40 runs. Matching with a here-string instead has no
  writer process to kill. Of the 318 other `echo "$X" | grep -q` sites in the suite this was
  the only one grepping an untruncated multi-KB dump; the rest compare small captures, and
  `grok`/`herdr` — the only other tests reading a full `--help` — pipe through `head` first.

- **Every booth can now read its own Markdown.** `viewmd`
  ([MarkDownViewer](https://github.com/NawaMan/MarkDownViewer)) is installed into the base
  image by `variants/base/setups/viewmd--setup.sh`, so all variants inherit it — a single Go
  binary that serves a folder of `*.md` files to a browser with a file tree and GitHub-flavoured
  rendering. It already knows about booths: `viewmd --md README.md --expose` calls
  `booth--expose` itself, so the page is reachable from the host without any extra wiring. The
  setup script follows the usual shape — `--version <X.Y.Z>|latest`, defaulting to `latest` with
  a pinned fallback when the rate-limited GitHub API cannot answer — and additionally verifies
  the downloaded binary against the release's `SHA256SUMS`, failing the build on a mismatch. It
  is listed in the login welcome message next to `editor` and `explorer`, because a tool nobody
  is told about is a tool nobody uses. `tests/basic/test016--viewmd.sh` guards all four
  properties: on PATH, runs, advertised in the welcome, and actually answers HTTP 200 for a
  served folder.

- **`setup gh <version>` now actually pins.** `gh--setup.sh` read `GH_VERSION="${1:-latest}"`
  on line 18 and never referenced it again — it unconditionally added the cli.github.com apt
  repo and ran `apt-get install -y gh`, so `setup gh 2.63.2` silently installed whatever the
  repo happened to be serving. A version argument now installs that exact release's `.deb`
  from `github.com/cli/cli/releases` (the apt repo only carries recent builds, so it cannot
  serve an older pin), while the default `latest` keeps the existing apt path byte-for-byte
  unchanged — `setup gh` with no argument behaves exactly as before, including in
  `tests/complex/test-boothfile-gh-copilot`. The script also accepts the `--version <ver>`
  flag form used by most other tool setups, and tolerates a leading `v`. `templates/tools/gh`
  now exposes the knob as `GH_VERSION`, so `booth config --select gh:2.97.0` reaches it —
  before, a working pin would still have been unreachable from the TUI.

- **The `cursor` template now has a setup script to call.** `templates/ai-tools/cursor`
  emitted `setup cursor`, but no `cursor--setup.sh` had ever existed — not in any variant, not
  anywhere in git history. Selecting Cursor scaffolded a Boothfile that failed the Boothfile
  compiler's name check and could never have built. `variants/base/setups/cursor--setup.sh`
  installs Cursor's official `.deb` (amd64 and arm64), resolved through
  `cursor.com/api/download`, and wraps `/usr/bin/cursor` with `--no-sandbox` the same way
  `antigravity--setup.sh` does, because Chromium's sandbox needs privileges a booth does not
  grant. The shipped `.desktop` entries are re-pointed at that wrapper, so launching from the
  desktop menu gets the same treatment as launching from a shell. Like Antigravity, it is
  skipped on non-desktop variants. Cursor's download URLs embed a build commit rather than a
  plain version, so there is no version to pin: `CURSOR_TRACK` selects the release track
  (`stable`, `latest`), and `--deb-url` takes one exact build for anyone who resolves it
  themselves. The credential extension now also seeds `~/.config/Cursor` (Linux, macOS and
  Windows paths) — Cursor is a VS Code fork whose sign-in lives there, so mounting only
  `~/.cursor` never kept a session.

- **No version named now means "the current release" for four more setups.** `elixir`, `exercism`,
  `kotlin` and `rescript` all *accepted* `latest` but defaulted to a constant that only moved when
  someone remembered to bump it; they now default to `latest` in both the setup script and the
  template. Two others were examined and deliberately left pinned: `elm`, because npm's `latest`
  dist-tag for it points at the prerelease `0.19.2-0`, and `scala`, because `lampepfl/dotty` marks
  its LTS line as the GitHub "latest release", so tracking it would *downgrade* the default from
  3.5.1 to 3.3.8. Both reasons are recorded in
  [`EXAMPLES.md`](../EXAMPLES.md#known-imperfections) rather than left for the next person to
  rediscover.

- **Resolving `latest` no longer fails a build when the GitHub API is unreachable.** `elixir`,
  `exercism` and `kotlin` called `api.github.com` and exited non-zero if it returned nothing —
  and unauthenticated calls are rate-limited to 60/hour per IP, so a busy CI host could break a
  build that had merely declined to name a version. They now warn and fall back to their pinned
  constant. The other `latest`-resolving setups still fail hard; that is pre-existing and is
  written down as a known imperfection rather than quietly fixed everywhere.

- **`EXAMPLES.md` gained a Known Imperfections section.** Nine limitations stated plainly instead
  of smoothed over: that `latest` and reproducibility are in genuine tension and only an image
  digest resolves it; the 18 setups whose default cannot track upstream at all; that a setup's
  default and its template's default are separate values that already disagree (`go` 1.25.3 vs
  1.25.7, `jdk` 21 vs 25, `nodejs` 20 vs 22) with nothing keeping them in sync; that `latest` puts
  a rate-limited network call on the build path; that apt version pins are ephemeral; that all 41
  VS Code extension setups and 14 of 17 notebook kernels have no version knob at all; and that
  `mvn`'s frozen default has already fallen off Apache's primary CDN.

- **Every setup that accepts a version now has a template that passes one.** 27 templates gained a
  version parameter, closing the gap where a working `--version` flag was unreachable from
  `booth config` and the TUI: `aider`, `ansible`, `aws-cdk`, `aws-cli`, `aws-sam-cli`, `azure-cli`,
  `claude-code`, `clojure`, `cmake`, `codex`, `fpc`, `gcloud`, `gradle`, `haskell`, `helm`,
  `kubectl`, `lazydocker`, `lazygit`, `make`, `mongodb`, `ollama`, `postgresql`, `pulumi`, `redis`,
  `sbt`, `terraform` — so `booth config --select terraform:1.9.8` now reaches
  `setup terraform --version 1.9.8`. Where the setup resolves `latest` at build time the parameter
  defaults to `latest`, so an unspecified version still means "current release" rather than a pin
  that ages. Four setups are deliberately left out, each for a stated reason (`firebase`'s
  `--node-version` is not a Firebase version; the desktop templates' knob is the Python template's;
  `dotnet`'s channel and SDK version are either/or; the conda extension's name would collide) —
  see [`EXAMPLES.md`](../EXAMPLES.md#reaching-the-knob-from-booth-config).

- **`latest` is now a valid version for four apt-backed setups.** `fpc`, `postgresql` and `gcloud`
  built the value straight into a package name, so `--version latest` would have asked apt for
  `postgresql-latest` or the pin `google-cloud-cli=latest` and failed; it now means the same thing as
  passing nothing — whatever the repo currently serves. `make` gained `--version apt` (and `latest`)
  as a synonym for `--from-apt`, so the distro build and a pinned from-source build are sayable
  through one knob instead of two mutually exclusive flags. Passing a concrete version to any of the
  four behaves exactly as before.

- **Selecting `gh-copilot` no longer silently unpins `gh`.** Its Boothfile segment emitted
  `setup gh` on top of the `requires = ["gh"]` that already pulls the GitHub CLI template in. With
  `GH_VERSION` now exposed that duplicate was actively harmful: the generated Boothfile ran
  `setup gh --version 2.97.0` and then a bare `setup gh` immediately after, so the second install
  overwrote the pinned one with whatever the apt repo served. The redundant line is gone; `requires`
  already guarantees it.

- **New guard: a template cannot name a setup that does not exist.**
  `tests/config/test86-all-setups-exist.sh` asserts that every `setup <name>` emitted by any
  template has a matching `variants/base/setups/<name>--setup.sh` — the mirror of test64, which
  already guarded the same thing for `install` backends. It is what the `cursor` gap needed:
  verified to fail on exactly that template with the script removed, and to pass with it in
  place (182 setup names checked).

- **New guard: a declared param cannot go unused.**
  `tests/config/test88-all-params-are-wired.sh` asserts that every `[params.X]` a template
  declares is referenced as `${X}` somewhere in that template's directory (directory, not file,
  because a parent may declare a param its extensions consume — `ollama` declares `OLLAMA_PORT`
  for its expose and autostart extensions). An unreferenced param is worse than a missing one:
  `booth config` shows the knob and writes `arg X=<value>` into the Boothfile, and nothing
  consumes it, so the user's choice is silently dropped. That is exactly the shape of a dropped
  `--version ${X_VERSION}`, and no other suite would notice. Verified by deleting the reference
  from `tools/gh` and watching test 117 fail; 152 params checked.

- **`cursor` and `gh` gained a config test.** `tests/config/test87-init-cursor-gh.sh` covers what
  the two fixes above actually produce: cursor's `CURSOR_TRACK` default and pin, its four
  credential mounts across the three host layouts, gh's `GH_VERSION` default and pin, and — the
  regression that prompted it — that selecting `gh-copilot` emits exactly one `setup gh`, the
  pinned one. Verified by restoring the duplicate `setup gh` and watching tests 13 and 15 fail.

- **New top-level [`EXAMPLES.md`](../EXAMPLES.md).** One page from a cold start to a running
  example: install, `booth example list`, `booth example try`, the full catalog grouped by
  kind, and a walk-through of `elixir`, `data`, and `kind`. It states plainly that the printed
  list is the authoritative one and that the document's copy is a snapshot. It also carries a
  survey of **which setups support version pinning** — exact pin, series-level pin, or no knob
  at all — including the setups whose working version argument no `template.toml` exposes yet
  (`helm`, `terraform`, `gradle`, the JetBrains IDEs, and ~20 more), so the gap is written
  down rather than rediscovered.

- **A select-DSL param value can hold a `/`, by quoting it.** A Go module path is
  nothing but slashes, and the DSL splits on `/` before anything else, so a package
  pinned through a param never survived the round trip: `booth config` on a booth
  carrying `arg GO_PKGS=github.com/pocketbase/pocketbase/examples/base@latest` died
  with `template "pocketbase" selected more than once` — the TUI writes pinned args
  back into the DSL, and re-parsing read the module path as one template per path
  segment. The documented CLI form was broken the same way
  (`--select go+go-pkg:google.golang.org/protobuf/cmd/protoc-gen-go@latest` selects
  templates named `protobuf`, `cmd` and `grpc`), as were scoped npm names and Conan
  `name/version` refs. Write such a value quoted — `--select
  'go+go-pkg:"github.com/user/tool@latest"'`, either quote character — and inside the
  quotes nothing separates anything: `/`, `~`, `+`, `,` and whitespace are all part of
  the value, at every level of the split, and the quotes are stripped at the leaves so
  nothing reaches the Boothfile wearing them. Only values that *need* quoting get it,
  so existing headers are byte-for-byte unchanged; `+` in particular is left alone,
  since it already stays with the value unless a letter follows it (`expose:+9000`,
  `apt-pkg:libstdc++6`). An unquoted `/` still splits — `go:1.25.7/claude-code` has
  the same shape and there it must — but the resolver now says so, adding a quoting
  hint to its "unknown template" and "selected more than once" errors when a param
  list was open earlier in the selection. Covered by
  `tests/config-tui/test18-tui-slash-pin.sh` (the TUI reopen+save path) and
  `tests/config/test85-select-quoted-param.sh` (the CLI form and the header round
  trip).

## 0.65.0

- **`setup`/`install` name validation now works outside the repo.** The Boothfile
  compiler learned the set of built-in script names by *scanning*
  `variants/base/setups/`, found by walking up from the binary or the cwd. That
  directory only exists in a checkout, so every booth run from a real project — the
  normal case — silently validated nothing: a typo'd `setup pyhton` produced no
  warning, just a build that failed later inside Docker. The list is now generated
  into `cli/src/pkg/boothfile/builtin-scripts.txt` by `build/gen-builtin-scripts.sh`
  (wired into `build/cli-build.sh`, so it cannot drift from what the base image
  ships) and embedded in the binary. Expect "Unknown setup script" / "Unknown install
  script" warnings — with a did-you-mean suggestion — in places that were previously
  quiet. Covered by `cli/src/pkg/boothfile/builtin_scripts_test.go`.

- **An empty package list is a no-op, not a build failure.** Every `*-pkg` template
  emits `install <manager> ${..._PKGS}` with the list defaulting to empty, so
  selecting `apt-pkg` (or `pip-pkg`, `code-ext-pkg`, …) in `booth config` without
  naming a package handed the install script zero arguments — and each one treated
  that as a usage error and killed the image build. All 17 `*--install.sh` scripts now
  report `ℹ️ No … requested; nothing to install.` and exit 0. Naming *nothing* is not
  the same as naming something broken: an unresolvable package or extension id is
  still a hard error. They also accept `-h`/`--help` explicitly, which is now the only
  way to get the usage text. `tests/setups/test--install-empty-args.sh` runs every
  `*--install.sh` in the directory, so a new manager is covered without editing it.

- **`GOBIN` is exported in Go booths.** `go--setup.sh` set `GOPATH` and put
  `$GOPATH/bin` on `PATH`, but left `GOBIN` unset. Tooling that reads the variable
  rather than scanning `PATH` — the VS Code Go extension, `go install` when re-run —
  therefore looked elsewhere, and packages installed by `install go` (the `go-pkg`
  template) were discoverable by path but not by that tooling. Same value as the
  `GOPATH/bin` default, now explicit. Asserted in `tests/complex/test-install-go/`,
  which already builds a Go booth, rather than paying for a separate image.

- **Wrapper `0.15.0` — `booth config` offers to install when the project has no
  binary yet.** Typing `booth config` in a folder (or under a parent) that has
  no `codingbooth.lock` used to either hard-error or — worse — open the TUI
  via a *foreign* wrapper that already had a lock (e.g.
  `../CodingBooth/booth config` from an empty project). The offer is keyed on
  **the project tree** (`$PWD` and parents: executable `./booth` *and*
  `codingbooth.lock` — a bare lock under e.g. `~/.booth` does not count), not
  on the invoked wrapper’s own lock. On a TTY: *Install and continue? [Y/n]* →
  install into `$PWD` (shared cache) and re-run `config`. Non-TTY with no
  usable binary still hard-errors. Only `config` gets the offer. Covered by
  `tests/wrapper/052-config-offer-install.sh`.

- **Every language now has a VS Code extension, and F# builds again.** A survey of all 32
  language templates found 24 with a curated extension and 8 without. crystal, elm, julia,
  nim, rescript, roc and swift now have one, each id verified present on **both** Open VSX
  and the Marketplace so a single `install_extensions` call covers code-server and desktop
  VS Code:

  | Language | Extension |
  |----------|-----------|
  | crystal  | `crystal-lang-tools.crystal-lang` |
  | elm      | `elmtooling.elm-ls-vscode` |
  | julia    | `julialang.language-julia` |
  | nim      | `nimsaem.nimvscode` |
  | rescript | `chenglou92.rescript-vscode` |
  | roc      | `IvanDemchenko.roc-lang-unofficial` |
  | swift    | `swiftlang.swift-vscode` |

  The eighth, **fsharp, had an extension that had never worked**: it emitted
  `setup code-extension ionide.ionide-fsharp`, and no `code-extension--setup.sh` exists.
  An unknown setup script is only a *warning*, so the `RUN` was emitted anyway and the
  build died at `code-extension--setup.sh: not found`. Being `auto-select = true`, that
  broke every `--select fsharp` from 48157fb4 until now. It gets a real
  `fsharp-code-extension--setup.sh` rather than the new `install code-extension` escape
  hatch, deliberately: that path is strict, and a strict install behind an auto-selected
  extension means one registry hiccup breaks every build touching the language.

  `roc` is the one language extension shipped **opt-in** (`auto-select = false`). Roc has
  no first-party extension and the only published one is third-party and self-described as
  unofficial — fine to offer, but a different proposition from making it the silent default
  the way rust-analyzer is.

  A fourth Marketplace-only id also turned up, `vscjava.vscode-lombok` (java), missed by the
  earlier audit because it sat behind a line continuation. Scoped to
  `install_vscode_extensions` like the other three; recorded in `docs/TODO.md`.

  Two data-driven tests now cover the whole catalog rather than a hand-picked list, so a new
  language extension is covered with no edit:
  - `tests/config/test84-init-language-code-extensions.sh` — 94 checks over all 31 language
    extensions: the setup script each one names exists, the selection compiles with no
    unknown-script warning, and the auto-select contract holds (roc opt-in, the rest on).
    This is the check that was missing; reintroducing the fsharp bug fails it on two counts.
  - `tests/setups/test--code-extension-setups.sh` — runs all 41 `*-code-extension--setup.sh`
    with both editor CLIs stubbed and asserts each exits 0 having installed at least one id.
    Catches the silent-no-op class the elixir and fsharp bugs both belonged to.

- **Any VS Code / code-server extension, by id (`install code-extension` /
  `code-ext-pkg`).** Editor extensions were curated-only: a language either had a
  `<lang>-code-extension--setup.sh` pinning one known-good id, or you were out of
  luck. There is now an escape hatch beside the curated set — name the marketplace
  id and it gets baked into the image:

  ```text
  setup codeserver
  install code-extension elixir-lsp.elixir-ls ms-python.python
  install code-extension eamodio.gitlens@15.6.0     # pinned
  ```

  or through `booth config`, via the new `code-ext-pkg` template (IDEs tab, beside
  `codeserver`): `--select "code-ext-pkg:eamodio.gitlens,esbenp.prettier-vscode"`. It
  compiles to Boothfile order 65 — the same slot as the curated `+vscode-ext`
  extensions, after the editor is installed — so the two mix freely
  (`elixir+vscode-ext/code-ext-pkg:eamodio.gitlens`). A trailing `@version` pins the
  release. The curated extensions remain the recommended path where one exists: a
  user shouldn't have to know an id to get a working editor.

  Extensions install into **every editor present**, not one: code-server and desktop
  VS Code keep separate extension trees and separate CLIs, and which one a booth has
  depends on its variant — code-server on the `codeserver` variant, desktop VS Code
  on all four desktop variants (each runs `vscode--setup.sh`). That is also why
  `code-ext-pkg` is a top-level template rather than an extension of `codeserver`:
  hanging it there would make a desktop-variant user install a second, browser-based
  editor just to name an extension.

  Unlike the curated setups, which log a warning and carry on, a bad id here
  **fails the build**. You named it explicitly, so a silent no-op would hand back an
  image quietly missing the extension you asked for — exactly the failure mode that
  hid the elixir bug below. The build also stops, with a message saying so, when no
  editor is in the image to install into. Failure modes are covered hermetically in
  `tests/setups/test--code-extension-install.sh` (12 checks, no build required) and
  end-to-end in `tests/complex/test-boothfile-code-extension/`.

- **The Elixir VS Code extension never installed — and the two editors don't share a
  registry.** `elixir-code-extension--setup.sh` asked for `JakeBecker.elixir-ls`, the
  *Microsoft Marketplace* id for ElixirLS. code-server resolves against Open VSX,
  where that id 404s. Because `install_extensions` logs a warning and returns
  success, the build passed and the booth came up with no Elixir support at all.

  Swapping in the Open VSX id (`elixir-lsp.elixir-ls`) fixes code-server and breaks
  the desktop variants, because there is no id that is right for both: on the
  Marketplace `elixir-lsp.elixir-ls` resolves to "ElixirLS Fork: **DEPRECATED**"
  v0.3.9999, a stub whose own description says to use `JakeBecker.elixir-ls`. So the
  wrong id there doesn't fail — it installs the wrong package.

  `libs/code-extension-source.sh` therefore gains two entry points beside the
  existing one, which is unchanged:

  ```bash
  install_extensions             mads-hartmann.bash-ide-vscode  # same id on both
  install_codeserver_extensions  elixir-lsp.elixir-ls           # Open VSX id
  install_vscode_extensions      JakeBecker.elixir-ls           # Marketplace id
  ```

  Each per-editor call is a quiet no-op when that editor isn't in the image, so they
  are safe on every variant. All 36 curated ids were then audited against **both**
  registries. Besides elixir, three are Marketplace-only and had been failing
  silently on code-server since they were written — `ms-dotnettools.csharp` (dotnet),
  `ms-vscode.cpptools` (gcc), `visualstudioexptteam.vscodeintellicode` (java). Those
  are now scoped with `install_vscode_extensions`, which makes the limitation
  explicit and drops a spurious warning from every code-server build; choosing Open
  VSX substitutes for code-server is left open in `docs/TODO.md`. Everything else
  differs only by ordinary version drift.

- **Booth call trace for the complex suite (`CB_DIAG_LOG`).** Complex tests capture
  booth with `2>/dev/null`, so a run that intermittently returns nothing left no
  evidence: the suite printed `FAILED:` with no output and there was nothing to
  diagnose from. `run_coding_booth` now records the command, its exit code, and a
  copy of stderr whenever `CB_DIAG_LOG` is set, and the complex runner points it at
  `tests/logs/complex-booth-calls.log` by default (`CB_DIAG_LOG=/dev/null` opts out).

  Stdout is deliberately left untouched — buffering it through a variable or a
  process substitution can itself drop output, which is the exact symptom under
  investigation, so only stderr is teed. The worst case is a few missing log lines,
  never missing test data. This is instrumentation, not a fix: booth occasionally
  returning nothing under full-suite load is still unexplained, and the intent is
  that the next occurrence explains itself rather than being retried away.

- **`test-env` now runs, and pins that a project-root `.env` is not imported.** The
  directory is `test-env/` but its script was named `test--workspace-env.sh`, and
  discovery expects `test--<dirname>.sh` — so it had never run since it was added in
  January, which only became visible once skipped tests started being reported. Its
  first assertion expected a project-root `.env` to be auto-loaded; that is not the
  design (only `.booth/.env` is, and it must be gitignored — a bare `.env` is often
  committed, sometimes with real values). The assertion is now inverted: it asserts
  the variable does **not** reach the container, so bare-`.env` auto-loading cannot
  be introduced silently. Use `env-file = ".env"` in `.booth/config.toml` to opt in.

  Its assertion harness was also broken — `[[ … ]] || fail` followed by an
  unconditional `pass`, so a failing check printed both ❌ and ✅ and the file
  reported four checks for three assertions. Each is now a plain `if/else`.

- **Test captures no longer lose booth's output to SIGPIPE.** `X=$(booth … | head -1)`
  under `set -o pipefail` let `head` close the pipe as soon as it had its line;
  booth took SIGPIPE, the pipeline went non-zero, and the capture collapsed to `""`.
  Where the call site had a `|| X=""` guard the test failed with an empty
  `Actual output:`; where it had none, `set -e` killed the script outright and the
  suite reported `FAILED:` with no output at all. It is a race, so it only landed on
  a loaded machine — which is why it read as flakiness for so long, and why
  `capture_codingbooth`'s retry papered over it instead of fixing it.

  All 66 affected call sites now capture booth's output first and apply the
  transform afterwards, and `capture_codingbooth` does the same internally, so its
  21 callers are covered too. `test-lifecycle`'s `grep -qx` probe got the same
  treatment — an early-exiting `grep` could turn a listed booth into a false
  negative. Consumers that drain stdin (`tail`, `tr`, `grep -v`, `grep -c`) were
  never affected and are unchanged. Regression test:
  `tests/dryrun/test028--capture-no-sigpipe.sh`, which forces the losing side of the
  race deterministically rather than waiting for load to expose it.

- **Six install managers were broken; the skipped tests had been hiding them.**
  - `install deno …` — Deno 2 requires `--global` to install a *command* (permission
    flags are global-only), so every `install deno` failed the build. The manager now
    supplies `--global` unless the caller already passed it (`--global` or a short
    bundle like `-Agf`). Project dependencies are unaffected — those go through
    `install deno-pkg`, which uses `deno add`.
  - `install luarocks …` — looked for luarocks under `/opt/lua-stable/bin`, but
    `setup lua` installs it from apt to `/usr/bin/luarocks`; no `/opt/lua-stable`
    exists at all, so the manager aborted every time. It now resolves luarocks from
    `PATH`, still honouring `LUA_HOME` when that really holds one.
  - `install pecl …` — `setup php` never installed `php-pear`, so no `pecl` binary
    existed; the setup's own `command -v pecl || true` swallowed it and advertised
    pecl anyway. `php-pear` is now part of the package set.
  - `install cabal …` — installed as root with cabal's default symlink method, so
    `/usr/local/bin/<tool>` pointed into `/root/.local/state/cabal/store/…`, which is
    unreadable for the `coder` user the booth runs as — the tool appeared as a
    dangling symlink. Now uses `--install-method=copy`.
  - `install conan …` — downloaded into root's `/root/.conan2`, invisible to `coder`,
    so the cache always looked empty. Now downloads as `coder`, and a failed download
    fails the build instead of being swallowed by `|| true`.
  - `install bun …` — `bun add -g` puts shims in `~/.bun/bin`, which is not on `PATH`,
    so the package installed and the command was still not found; they are now
    symlinked into `/usr/local/bin`. `setup bun` additionally links `node -> bun` when
    no real Node is present, since npm packages ship `#!/usr/bin/env node` shims that
    otherwise fail on a bun-only image (a genuine Node install is never shadowed).

- **Nineteen complex tests were never actually running.** `test-install-*`,
  `test-boothfile-apt`, and `test-boothfile-apt-snapshot` wrote their build-half
  check as `-- bash -lc '<cmd>'`. Everything after `--` is joined into one shell
  command line, so that flattened to `bash -lc <cmd>` — running `<cmd>`'s first
  word with `$0` set to the second, which fails quietly rather than loudly. The
  checks are now passed as a single quoted argument (`-- '<cmd>'`), which is also
  what `tests/basic` already did. The CLI is unchanged: the space-join is the
  documented `--` contract, and `tests/basic/test001--command.sh` depends on it to
  get a redirect inside the container. `install-pip` / `install-uv` additionally
  asserted the wrong CLI — PyPI's `cowsay` needs `-t`. **Once running, 13 of the 19
  pass and 6 fail on real defects in the install managers** (`deno`, `luarocks`,
  `pecl` fail the build outright; `cabal` leaves a dangling symlink into `/root`;
  `bun` puts binaries outside `PATH`; `conan` leaves an empty cache). Those are
  left failing deliberately — they are the breakage the skipped tests were hiding.

- **The `cb-local` test gate no longer goes stale.** `build/build-all.sh` now tags
  `cb-local/codingbooth:base-<version>` after a successful base build. That tag is
  what `use_local_base_image` gates on; it was applied by hand, so every version
  bump silently disabled the 23 tests that depend on it.

- **Skipped tests are reported instead of vanishing.** `tests/run-automate-tests.sh`
  counts skips per suite, shows them beside the pass tally, and prints a
  `Skipped: N` line in the summary. A self-gating test exits 0 and its remaining
  checks never print, so the totals used to just shrink — a run with 35 checks
  disabled still read `All tests passed`.

- **Documented how `--` is parsed.** [BOOTH_RUN.md](BOOTH_RUN.md#command-mode----cmd)
  now spells out that `booth -- …` is one shell command line (operators work,
  quoting does not survive) while `booth exec … -- …` is the opposite (argv passed
  straight to `docker exec`, no shell). The README's
  `booth -- python -c "print('hello')"` example was broken by this and is fixed.

- **Project-local templates, extensions, and recipes.** A booth can ship its own
  catalog under `.booth/templates/` (same category/`template.toml` /
  `*--extension.toml` layout as the stock tree). `booth config` (CLI + TUI) and
  `booth template list|show|…` load them automatically and **merge** them into the
  stock registry: same name → **local wins** with a stderr warning
  (`project template "go" overrides built-in …`). Bare recipe names resolve to
  `.booth/recipes/<name>.recipe` (`.recipe` appended when missing). Path-shaped
  `@` refs (`/…`, `./…`, `../…`, `~/…`, `C:\…`) and URLs (`@https://…` or `@@…`,
  with bare `@@host/path` assuming `https://`) still work. Missing recipe or
  unknown template/extension remains a hard error. Docs:
  [BOOTH_CUSTOMIZATION.md](BOOTH_CUSTOMIZATION.md). Tests:
  `tests/config/test82-project-local-templates-and-recipes.sh` (config/dryrun) and
  `tests/complex/test-project-local/` (config + image build; markers
  `CB_DETECT_{TEMPLATE,EXTENSION,SETUP}_v1`).

- **Firebase host credentials win over empty/`{}` placeholders.** The
  `setup firebase` startup copies
  `/etc/cb-home-seed/.config/configstore/firebase-tools.json` into the home when
  the destination is missing, empty, or only `{}` (firebase-tools often creates
  that stub before login). A real login in the container is not overwritten.
  Documented mount path matches `firebase+credential` (single file). Fixes the
  firebase example when home-seed no-clobber would otherwise skip the host file.

- **Conservative team shared configs (no secrets).** Additional `shared-*`
  extensions for code-server keybindings/snippets, Neovim config, JupyterLab
  user-settings, XFCE keyboard shortcuts, and Starship prompt — all
  `shared-files`/`shared-dirs` only. Docs list explicit non-goals (IDE extension
  stores, JetBrains licenses, credentials, shell history).
- **DBeaver drivers and SQL scripts as separate shared extensions.**
  `dbeaver+drivers-shared` mounts `DBeaverData/drivers/` **and**
  `workspace6/.metadata/.config/` (for `drivers.xml` registry — jars alone still
  re-download). `dbeaver+scripts-shared` mounts project `Scripts/`. Sample
  gitignores for driver jars / metadata config.

- **`.booth/shared/` — team/git live state.** First-class bind mounts for selected
  paths outside `/home/coder/code` that are **meant to be committed** (mirror of
  `.booth/cache/` layout, opposite git policy). Config keys `shared-files` /
  `shared-dirs`; docs in [BOOTH_SHARED.md](BOOTH_SHARED.md). Opt-in extensions:
  `google-chrome+bookmarks-shared`, `chromium+bookmarks-shared`,
  `firefox+bookmarks-shared`, `codeserver+settings-shared`,
  `dbeaver+connections-shared`.
- **Chrome/Chromium `+profile-cache` paths fixed** to `~/.chrome-data` (matches the
  setup wrappers’ `--user-data-dir`), not `~/.config/google-chrome` /
  `~/.config/chromium`.
- **Chrome bookmarks shared as `Default/` directory, not a single Bookmarks file.**
  Chrome renames `Bookmarks.tmp` → `Bookmarks`, which detaches a file bind-mount;
  bookmarks never reached the host. Docs + extensions updated; shared walker skips
  non-container paths (e.g. `README.md` under `.booth/shared/`).
- **Fix Google Chrome setup key import in Docker builds.** Overwriting an existing
  apt keyring with `gpg --dearmor -o` without `--batch --yes` prompts on `/dev/tty`
  (missing in BuildKit), which aborted `setup google-chrome` with curl (23).

- **Fix GitHub “latest” version resolution under minified API JSON.** Several setup
  scripts used `grep '"tag_name"' | sed 's/.*"v?\([^"]+\)".*/\1/'`, which on a
  single-line (minified) release payload captures the *last* quoted token — often
  the reactions key `"eyes"` — instead of the tag. That broke `setup mkcert`
  (`Invalid mkcert version resolved: 'eyes'`) and `setup buf` during complex
  tests. Parsing now extracts the `tag_name` key with `grep -oE`, and mkcert/buf
  fall back to a known-good pin when resolution still fails.
- **Browser settings and extensions via shared (not cache).** Opt-in
  `+settings-shared` and `+extensions-shared` for Google Chrome, Chromium, and
  Firefox — all use `shared-dirs` under `.booth/shared/` only. Chrome family:
  settings → `Default/`, extensions → `Default/Extensions/`. Firefox: whole
  `~/.mozilla/firefox/` (profile holds prefs and add-ons).
- **Browser managed-policies extensions + sample gitignores.**
  `+managed-policies` runs `chrome-managed-policies` / `firefox-managed-policies`
  setups (enterprise JSON under `/etc/…`). Sample `.gitignore` files under
  `docs/samples/` for Chrome `Default/` and Firefox `firefox/`. Example workspace:
  `examples/workspaces/browser-shared-example/`.

- **Binary companion templates (Phase 1).** Selectable tools for companions that used
  to need raw `*-pkg` knowledge: `protobuf` (apt `protobuf-compiler` / `protoc`, with a
  `go` extension for `protoc-gen-go` and `protoc-gen-go-grpc`), `buf` (official GitHub
  release binary via `setup buf`), standalone `ffmpeg`, and standalone `graphviz`.
  Remotion/VHS/PlantUML still install their own companions. See
  `docs/TODO-BINARY_COMPANIONS.md`.

- **`dotnet-pkg` / `install dotnet` (Phase 2 binary companions).** Global .NET tools
  via `dotnet tool install --global`, selectable as `csharp+dotnet-pkg:dotnet-ef` (also
  under the `dotnet` template). Pins with `package@version`. Closes the Entity Framework
  CLI gap without a one-off template per tool. See `docs/TODO-BINARY_COMPANIONS.md`.

- **Browser companion stacks (Phase 3 binary companions).** Playwright-shaped setups for
  tools that need a second-step browser/driver download: `puppeteer` (shared
  `PUPPETEER_CACHE_DIR=/opt/puppeteer`), `cypress` (shared `CYPRESS_CACHE_FOLDER=/opt/cypress`),
  and `selenium` (Chrome for Testing + chromedriver under `/opt/selenium`; optional
  geckodriver). Avoids Ubuntu snap-stub packages for chromium/firefox. See
  `docs/TODO-BINARY_COMPANIONS.md`.

- **Binary companions docs catalog (Phase 4).** [BOOTH_CONFIG.md](BOOTH_CONFIG.md#binary-companions--library-x--also-select-y)
  lists “library X → also select Y” for dedicated templates and `*-pkg` recipes
  (protoc, buf, ffmpeg, browsers, ORM CLIs, …), with a pointer from
  [BOOTH_CUSTOMIZATION.md](BOOTH_CUSTOMIZATION.md).

- **Harden cross-platform volume bind filtering.** Missing host bind-mount paths (`-v` / `--volume`) are skipped at runtime so Docker Desktop does not create empty directories for OS-specific credential locations. Windows drive-letter specs parse correctly, named volumes are preserved, CommonArgs (e.g. TLS cert mounts) are included, and skips are reported on stderr. See `docs/BOOTH_HOME.md`.
- **The config TUI now has a field for every setting a booth can hold.**
  It reached 18 of the 48 keys a `config.toml` may contain; the other 30 — `idle-time`,
  `persist-home`, `timezone`, `project-name`, the egress detail keys, `cmds`, the cache
  lists, and the rest — were reachable only by hand-editing or `--set`. All of them have
  fields now, grouped into Container, Egress, Build, Cache, Session and Temp Files
  sections. Integer settings get a digits-only editor and are written unquoted, which
  they have to be: `idle-time = "30"` fails the TOML decode and takes the whole booth
  with it.

  The field list is no longer hand-kept. It is generated from the settings booth actually
  reads, so a setting added to booth has no field until one is written for it (a test
  says so), and one removed from booth loses its field automatically. The hand-kept copy
  is what drifted before — and while it was adrift, a TUI save deleted the settings it
  had fallen behind on.

  Two things this surfaced. The **Version** field was labelled and documented as the
  prebuilt image tag but had always been wired to `--version`, the *template release* the
  configure run compiles from — it never wrote the `version` key at all. It is now
  **Templates Version**, with **Image Version** alongside it for the real setting. And
  reconfiguring a booth **grew its cache lists**: a `cache-files` entry was applied both
  from the existing `config.toml` and from the `Configured by:` header, so it doubled on
  every save. Both fixed. See
  [booth config — the Config tab](BOOTH_CONFIG_TUI.md#the-config-tab).

- **A booth on a git worktree (or submodule) now starts.**
  The base image installs a `git lg` convenience alias at container start. Git runs repo discovery
  before *every* subcommand — including `git config --global`, which needs no repo — so in a
  workspace whose `.git` is a dangling gitfile (a worktree or submodule, whose real git dir lives
  outside the mount) that alias exited `128`. Under `set -euo pipefail` it took the entrypoint with
  it, and the booth died before running anything: not the user's command, not `.booth/startup.sh`,
  not a build. `booth exec --run -- echo hello` failed with `did not become ready in time` and a
  container `Exited (128)`. The alias is now guarded — skipped when git is absent, run from `/`
  (the only directory with no possible `.git` ancestor) otherwise, and never fatal.

- **Removed the unused `variants/base/setups/libs/git-on-token.sh`.**
  It configured git identity and a `gh` credential helper from `GH_TOKEN`, but had no callers
  anywhere in the repo. It also carried the same startup-fatal hazards described above — unguarded
  `git config --global` calls plus `exit 1` on a missing or invalid token — so wiring it in as-is
  would have prevented the booth from starting for any user without GitHub credentials. Removed
  rather than repaired, since nothing used it.

  Note this makes the booth *start* on a worktree; it does not make git *work* inside one. The
  parent repo's `.git/worktrees/<name>` is still outside the mount, so in-booth `git status`,
  `lazygit`, and `gh` will not find the repo. Full worktree support is a separate change.

- **`booth exec` accepts `--daemon` (`-d`) to start a command detached.**
  The command is started inside the booth and `exec` returns immediately, so long-running things
  (a dev server, a watcher, a build daemon) can be launched without holding the terminal:
  `booth exec myproject --daemon -- bash -c './server >/tmp/server.log 2>&1'`. Detaching trades away
  the result — no output is streamed back and the command's exit code is not forwarded, so `exec`
  exits `0` once the command has *started*; redirect output inside the container to keep it. Two
  combinations are refused rather than silently misbehaving: `--daemon -it` (a detached command has
  no terminal to attach to) and `--daemon --run` without `--keep-alive` (the booth would be stopped
  the moment `exec` returns, killing the command that was detached to outlive it). The same check
  applies to a booth an earlier `--run` left ephemeral. `booth shell` is unaffected — detaching an
  interactive shell has no meaning.

- **The default container name auto-suffixes with the port on collision instead of failing.**
  Running the same project twice used to error (`container name "myproj" already exists`). Now the
  first booth keeps the stable folder-derived name (`myproj`) and a second concurrent booth of the
  same project auto-falls back to `myproj-<port>` — no extra flags, and the port is already unique
  because `--port` defaults to `NEXT`. The stable base name stays with the first booth, so no-argument
  lifecycle commands (`booth stop` / `remove` / `restart`) still target it. This applies only to the
  derived default name; an **explicit** `--name` remains a contract that errors on collision (use a
  `{project}-{port}` placeholder when you want an explicit-but-unique name).

- **`--port NEXT` / `RANDOM` can start from a chosen base: `NEXT:<base>` / `RANDOM:<base>`.**
  Both symbolic port modes previously always scanned from 10000; now an optional `:base` suffix
  moves the starting point, e.g. `--port NEXT:20000` picks the first free port ≥ 20000 and
  `--port RANDOM:20000` a random free one ≥ 20000 (still stepping by 1000). `NEXT` is unchanged and
  equals `NEXT:10000`. This lets related projects claim separate, predictable port bands while still
  auto-avoiding collisions. `<base>` is validated 1–65535; a malformed base is a clear error. The
  `:base` forms remain create-only symbolic values, so `exec`/`shell --run --port NEXT:20000` is not
  asserted against an existing booth's port.

- **`--name` accepts `{port}` / `{project}` / `{variant}` placeholders, resolved after port
  selection.** Running several booths of the same project used to collide on the container name
  (it defaults to the folder name) even when `--port NEXT` avoided the port collision — you had to
  hand-pick a port and thread it into `--name` yourself (`PORT=12000 booth --port $PORT --name gp$PORT`).
  Now the name can follow the auto-picked port: `booth --port NEXT --name '{project}-{port}'` picks a
  free port and names the container `myproj-12000` in one command, so a second run lands on
  `myproj-13000` with no collision on either axis. The template is stored literally (so
  `name = "{project}-{port}"` in `config.toml` re-resolves every run) and expanded in the run pipeline
  right after `PortDetermination`; literal characters that are not Docker-name-safe are replaced with
  `-`. It mirrors how booth-relative `+OFFSET` publishes let service ports follow the booth port. Works
  through `booth exec`/`shell --run` too: because the resolved name is only known after the run, the
  created container is located by diffing the booth set before and after.

- **List a booth's ports, from either side.** `booth expose list` (host) reports every
  port a booth publishes — the front door, published `-p` ports, and runtime tunnels — and
  confirms each against `docker port`. Inside a booth, `booth--expose list` shows the same
  ports plus which process is listening on each (from `ss`), including internal-only services
  that are not published. Both read a new run-time manifest, `.booth/.tmp/ports.json`, written
  by the run pipeline after the ports are resolved; when it is absent (an older booth) the host
  command falls back to the live `docker port` view. See `docs/BOOTH_EXPOSE.md`.

- **A host-env expose port can fall back to a booth-relative offset: `${SERVER_PORT:-+300}:1234`.**
  The two host-side forms now compose. Previously a `${NAME:-default}` fallback had to be a fixed
  number, so a published port was either env-overridable (`${SERVER_PORT:-12345}`) or booth-relative
  (`+300`), never both. Now `${SERVER_PORT:-+300}:1234` publishes on `$SERVER_PORT` when the variable
  is set and on `boothPort + 300` when it is not — a default that follows the booth port so two booths
  of the same project stop colliding, without baking a fixed host port into the config. It works
  because `${…}` is expanded at TOML unmarshal, *before* `ResolveRelativePorts` runs: expansion yields
  `+300:1234`, then the offset step rewrites it against the booth port. Only the config-time validation
  had to change — it rejected the `+` in the fallback.

  A `+OFFSET` fallback requires an explicit `:CONTAINER`: the bare `HOST:HOST` shorthand would put the
  `+OFFSET` on the container side too, which is not a port, so `--expose '${SERVER_PORT:-+300}'` is
  refused with a message pointing at the missing container port.

- **Web apps get a desktop icon that opens them in a browser.** Server-style tools that serve an
  HTTP UI on an internal port — Jupyter Notebook, CloudBeaver, Scratch — now get a desktop launcher
  (and, on the Wayland variant, a panel button) that opens the service in a dedicated app-mode
  browser window. Because the desktop session runs inside the same container, the launcher points
  straight at `http://localhost:<internal-port>` — no host mapping or proxy. A setup registers one
  with `cb-web-icon`, which drops the launcher into the same `/etc/skel/Desktop` registry the app
  icons use; at click time `cb-web-open` resolves the port from its env var (falling back to the
  default), appends an access token when one is set, starts the service if it is not already
  listening, and opens it.

  Two launch fixes rode along. On **XFCE**, desktop launchers no longer trip Thunar's "insecure
  location / Mark Executable" prompt: they are stamped with the `metadata::xfce-exe-checksum` that
  `libxfce4util`'s trust check expects (the same value "Mark Executable" writes) before the desktop
  loads. And on **Wayland**, the waybar buttons launch each app's `Exec` directly instead of via
  `gtk-launch`, which the Wayland image does not ship — so every panel button works, not just the
  new ones.

- **`mkcert` install survives GitHub rate limits.** A full `--no-cache` build+test run can exhaust
  the unauthenticated GitHub API/download budget, and `curl --retry` alone does not retry an HTTP
  429 or 5xx — so the mkcert binary download failed hard and took the booth build (and
  `test-boothfile-mkcert`) down with it. The GitHub API call and the binary download now pass
  `--retry-all-errors`, and a download that still fails falls back to the pinned known-good version
  before giving up.

- **`shell` / `exec` accept create-time `--port` and fail on mismatch by default.** With `--run`, a missing booth is created via `booth run --daemon`, and `--port` (number, `NEXT`, or `RANDOM`) is forwarded so the new booth gets the host UI port you asked for — same for `--name` / `--keep-alive` as before. Against an **existing** booth, an explicit numeric `--port` is a contract: if it does not match the published host port, the command **refuses to connect** (so scripts do not run against the wrong environment). Pass **`--accept-existing`** to connect anyway with a warning on stderr. Symbolic `--port NEXT` / `RANDOM` are only applied on create and are not compared. Unit tests cover the mismatch rules and run-arg construction; complex test `tests/complex/test-connect-run-port/` exercises create, match, refuse, accept-existing, `NEXT`, and ephemeral teardown. See `docs/BOOTH_CONNECT.md`.
- **Desktop apps now appear as icons on the graphical desktop.** On the XFCE, KDE, and LXQt
  variants, every selected GUI application — VS Code, the JetBrains IDEs, DBeaver, Firefox, Chrome,
  Chromium, GIMP, Inkscape, LibreOffice, Obsidian, Eclipse, Antigravity, Thonny, BlueJ, Greenfoot —
  drops a launcher on the desktop that runs on double-click. On XFCE the icons are laid out
  top-centre, spreading left and right as more are added; the Wayland (labwc) variant draws no icon
  surface, so each app becomes a button on the waybar panel instead. A setup registers its launcher
  by calling `cb-desktop-icon <app>`, which copies the matching `.desktop` into `/etc/skel/Desktop`;
  `booth-entry` seeds that directory into each user's `~/Desktop`, and both the XFCE arrangement and
  the Wayland panel derive their app list from it, so one registry drives every variant.

- **Three fixes made those launchers actually work.** `cb-has-desktop.sh` now recognises labwc (and
  the other wlroots compositors), so desktop-only setups such as PyCharm and DBeaver install on the
  Wayland variant instead of silently skipping. The VS Code launcher wrapper no longer hard-codes
  `DISPLAY=:1`; it honours the session's display — `:0` (Xwayland) on Wayland, `:1` (VNC) elsewhere —
  so clicking VS Code opens it rather than failing to find a display. And on LXQt, `~/Desktop`
  launchers are marked trusted (`gio set … metadata::trusted`) before the pcmanfm-qt desktop renders,
  so they no longer carry an "untrusted" emblem or ask for confirmation on first launch.

- **`booth build` now expands variant aliases, so it works for the configs `booth config` writes.**
  The variant names the base image tag, and only the canonical names (`base`, `codeserver`,
  `desktop-xfce`, …) are published — the aliases (`xfce`, `ide`, `desktop`, `console`, …) are expanded
  by `ValidateVariant` before the tag is assembled. The run path did that; `booth build` never called
  it, and passed the alias through raw. A project whose `config.toml` says `variant = "xfce"` — which
  is exactly what `booth config --variant xfce` writes — therefore failed with
  `nawaman/codingbooth:xfce-<version>: not found` on the `FROM` line, while `booth run` on the same
  project built fine. An unknown variant is now refused by `booth build` too, rather than handed to
  docker as a bogus tag.

- **A booth no longer generates a config docker refuses to start.** Docker cannot bind one host
  port twice — it fails the container with `address already in use` — and run-args grew duplicates
  in two ordinary ways. A template's short-form `-p` plus the user's long-form `--publish` for the
  same mapping (`cloudbeaver+expose --expose 8978:8978`) were both emitted, because the two flag
  forms are deliberately not deduped against each other. And two templates could resolve to the
  same mapping (`nginx+expose/apache+expose`, both `8080:80`) because the compiler's dedup runs
  *before* params are expanded, so it compares `${NGINX_PORT}:80` against `${APACHE_PORT}:80` and
  finds them different. Neither combination needed a hand-edited config to reach; both simply did
  not start.

  Identical mappings are now collapsed (the user-owned `--publish` is the one kept, since it is
  what `booth config` reads back into `--expose` when re-configuring). Anything that genuinely
  cannot bind is refused at start with both mappings named, instead of docker's `driver failed
  programming external connectivity`. That check runs after `+OFFSET` resolution, so it also
  catches an offset that lands on an absolute mapping, and it accounts for the booth's own port —
  `--expose 20000:8978` on a booth at 20000 is now an error rather than a mystery. Publishing one
  *container* port on two host ports stays legal, because docker allows it; but a `--expose` that
  does so now says that it adds a second mapping rather than moving the first, and points at
  `+expose:<port>`, which does move it.

- **An expose host port can be booth-relative: `rabbitmq+start+expose:+4567`.** A `+OFFSET` host
  port stays literal in `run-args` (`"-p", "+4567:5672"`) and resolves at container start as
  `boothPort + OFFSET`, so a booth on port 20000 publishes AMQP on 24567 — and two booths of the
  same project on different ports stop colliding on published ports. A bare number is still an
  absolute host port; the `+` is what makes it relative.

  The resolution itself is not new — `--expose +4567:5672` and hand-written `run-args` have always
  been rewritten this way, for template-contributed `-p` as much as user-set `--publish`. What was
  missing was any way to *say* it in a selection: the DSL splits an item on `+` to find its
  extensions, so `expose:+4567` parsed as an extension named `4567` ("unknown extension"). Inside a
  param list a `+` now starts an extension only when followed by a letter — names are identifiers
  and never digit-initial — so `expose:+4567+start` is a relative port *and* a `+start` extension,
  while a malformed `go++linter` still reports an empty extension name. It also makes
  `apt-pkg:libstdc++6` parse, which errored out before.

- **The booth now refuses to start unless `.booth/cache/` is gitignored *and* untracked.** The
  cache is whatever the container writes to the mounted paths, and with `claude-code+settings-cache`
  that includes a live credential: `~/.claude/` is mounted as a whole directory, so the host token
  the `/etc/cb-home` override layer copies to `~/.claude/.credentials.json` on every start is
  written straight back into your project tree, next to `history.jsonl` and the `projects/`
  transcripts.

  The old check greped `.booth/.gitignore` for a `cache/` line, which cannot see the failure that
  actually happens: **gitignore does not apply to files git already tracks.** Once a cache file is
  in the index — force-added, or added before the rule existed — git keeps committing it and the
  grep still reports green. The check now asks git, and fails two ways: `is NOT gitignored` (add the
  rule) and `is tracked by git` (`git rm -r --cached .booth/cache`, then **rotate any credential
  that was committed** — a gitignore rule will not untrack it for you). Projects that are not git
  repos are unaffected: there is nothing to commit to, so the check is skipped, matching
  `.booth/.env`.

  `.booth/.gitignore` had two writers — `booth config` and the wrapper script, which has to write it
  before the CLI binary exists — and they had drifted into twelve variants in the wild. Both now
  emit one canonical block (`output.BoothGitignore`), pinned by a test that diffs the wrapper's
  heredoc against the constant. This was not cosmetic: both writers overwrite the file
  unconditionally, so a rule only one of them knew about vanished as soon as the other ran. The
  wrapper emitted the `tools/` rules only for `--cache=local`, so the first `booth config` in such a
  project un-ignored the downloaded binaries; those rules are now always present (a no-op in
  shared-cache mode, where `tools/` holds nothing but the lock file).

  A cache entry that maps onto a protected container path (`/home/coder/code`, `/opt/codingbooth`)
  is now an error naming every offender, not a warning that silently drops the mount — as the docs
  had always claimed. A skipped mount is indistinguishable from a cache that inexplicably does not
  work.

- **`expose` extensions now have a host port you can move on its own.** The host side and the
  container side of the published mapping were the same param, so the only way to get off a busy
  host port was to move the service inside the booth as well. Each `expose` extension now declares
  its own `*_HOST_PORT` (`SSH_HOST_PORT`, `CLOUDBEAVER_HOST_PORT`, …) defaulting to `"${SVC_PORT}"`
  — a reference, so `cloudbeaver:25.3.5,9000+expose` still publishes `9000:9000` and the two cannot
  drift apart, while `cloudbeaver:25.3.5,9000+expose:19000` publishes `19000:9000`. `rabbitmq` takes
  both of its ports positionally: `rabbitmq+start+expose:15672,25672`. Defaults are unchanged, so
  existing configs regenerate byte-identically. In the TUI a followed port renders as its resolved
  value with a `(follows SVC_PORT)` note rather than the raw `${SVC_PORT}`; editing the field shows
  the reference, so overwriting it is a deliberate pin rather than an accident.

  Param pins carried over from an existing Boothfile now distinguish a value the user *chose* from
  one the last generation *derived*. `arg` lines hold resolved values, so a followed host port
  reaches the Boothfile as a number and string comparison alone cannot tell `SSH_HOST_PORT=2200`
  ("I want 2200") from `SSH_HOST_PORT=2200` ("that is what `${SSH_PORT}` came to"). Re-resolving the
  default against the Boothfile's own args reconstructs the derived value: a match re-derives from
  the new selection, anything else is preserved as before. Without it, re-configuring
  `openssh+server:2200+expose` to `openssh+server:22+expose` published 2200 while sshd listened on
  22 — the very drift the host-port param exists to prevent.

- **A param default can now reference another param.** Writing `default = "${SVC_PORT}"` used to be
  a coin flip: param expansion was a single pass over a Go map, so `-p ${SVC_HOST_PORT}:${SVC_PORT}`
  came out as `8080:8080` or as a dangling `${SVC_PORT}:8080` depending on the run's map iteration
  order. Param values are now resolved to a fixpoint before anything consumes them, so run-args,
  `arg` lines and startup scripts all see literals. Circular defaults are a compile error naming the
  cycle; a reference to a name that is not a param (`${HOME}`) is still passed through untouched for
  the shell to expand at runtime. This is what lets an `expose` extension carry a host port that
  *follows* the port the service actually listens on rather than a hardcoded literal.

- **Server templates can now auto-start and publish themselves.** `notebook`, `codeserver` and
  `ollama` each installed a server and then left it sitting there: `start-notebook` and
  `start-codeserver` were on `PATH` but nothing called them, and Ollama's startup hook only created
  `~/.ollama` while its docs told you to run `ollama serve` by hand. Each now gets the
  `autostart` + `expose` extension pair that `excalidraw`, `mermaid`, `plantuml` and `cloudbeaver`
  already had — so `--select notebook+autostart+expose` puts JupyterLab on 18888 next to your
  code-server or desktop, reachable from the host.

  `notebook` and `codeserver` are both a template *and* a variant, and on their own variant the
  server is already the primary service **on that same port** (JupyterLab on 18888, code-server on
  19999, each behind the booth's nginx). Auto-starting there would not be merely redundant, it would
  collide — so both startup scripts bail out on the matching variant. The port is now a param
  (`NOTEBOOK_PORT`, `CODESERVER_PORT`, `OLLAMA_PORT`) instead of a hardcoded literal.

  `nginx` and `apache` get `expose` only. They already auto-start from their own
  `/usr/share/startup.d/` hook, but nothing published the port, so the daemon was unreachable from
  the host. Both serve on container port 80, and the extension maps a host port to it
  (default 8080) — which also means they cannot share a booth.

- **Java notebook kernels installed nothing on the `base` variant.** All three Java kernel setups
  (`java-nb-kernel`, `java-ijava-nb-kernel`, `java-jjava-nb-kernel`) opened with a guard that exited 0
  when `BOOTH_VARIANT_TAG == base`, printing "Variant does not include VS Code (code) or CodeServer" —
  a message about VS Code, in a Jupyter kernel installer. It was copy-pasted from a VS Code extension
  setup. None of the other fourteen notebook kernels (bash, python, go, rust, scala, kotlin, …) carry
  it. The effect was that `java+kernel/notebook` on `base` built successfully and silently produced no
  Java kernel. The guard is removed; the setups already check what they actually need (python with
  `jupyter_client`/`jupyter_core`, `javac`, `JAVA_HOME`).

- **`coder` now owns uid 1000 in the base image.** Ubuntu 24.04 (noble) ships a stock `ubuntu` user
  holding uid/gid 1000, so `free_uid()` handed `coder` 1001 — and 1000 is the uid nearly every Linux
  host has. `booth-entry` therefore renumbered `coder` and re-owned `$HOME` on *every* start. With
  large host directories bind-mounted under `/home/coder` (a `~/.m2`, a project tree, a `.booth/cache`)
  that reconcile was slow enough to look like a hang — booths took minutes to start. The stock `ubuntu`
  user is deleted at build time, so the uids already agree and the renumber is skipped entirely.

- **Setups retry their network fetches instead of failing the build on a blip.** Two of them pulled
  from the network with no retry at all, and a single connection reset took the whole image down.

  `go--install.sh` ran `go install` bare. It fetches through proxy.golang.org, which resets connections
  often enough that this was the single most common cause of a failed build — it took out an entire
  test suite three times in one day. Go has no retry of its own, so the call is now wrapped in one
  (3 attempts, backing off). A genuinely broken package still fails, just three attempts later.

  `kafka--setup.sh` fetched from `downloads.apache.org`, a CDN that only carries the *current* release
  — so it 404s for any pinned older version and every build falls through to `archive.apache.org`,
  which is durable but throttled. The archive fetch now retries (`--retry-all-errors`, because curl
  does not treat a reset mid-transfer as retryable on its own); the CDN still fails fast, since a 404
  is not worth retrying.

- **Credential extensions now seed credentials, not whole application-state directories.**
  `aws-cli`, `aws-sam-cli`, `azure-cli`, `gcloud`, `kubectl` and `codex` each mounted the tool's entire
  home directory into `/etc/cb-home-seed`, and every one of them is `auto-select = true`. Because that
  seed is copied into the container home on every start, the copy swept up whatever else lived there:
  gcloud writes a log file per invocation (733 of 741 files in a normal `~/.config/gcloud`), `az` writes
  a telemetry file per invocation and unpacks extensions as full Python packages, kubectl caches a
  discovery document per cluster, and `~/.codex` keeps a transcript of every conversation. None of it is
  a credential, and all of it was copied into every container.

  Each now mounts the specific credential and settings files. Mounts whose host path does not exist are
  already dropped before `docker run` (`FilterMissingVolumeMounts`), so listing paths that only some
  users have — `application_default_credentials.json`, an SSO session cache, the Windows gcloud layout —
  costs nothing. What is intentionally left behind is spelled out in each extension's `display-detail`.

  `antigravity` and `cursor` are **not** narrowed: they are VS Code forks that need most of their
  `User/` directory to stay signed in, so they need cache *exclusion* rather than file selection, which
  `smart_copy` has no mechanism for yet.

- **Home-seeding no longer forks a subprocess per file.** `booth-entry`'s `smart_copy` walked
  `/etc/cb-home-seed` and `/etc/cb-home` entry by entry, forking `basename` *and* `cp` for every one,
  because any directory below might carry a `.mount-this` marker asking to be copied as a unit. No
  marker ships in any template and host directories never have one, so in practice the walk always ran
  to the bottom — at roughly 56 files/sec. A booth seeding a real home directory took *minutes* to
  start, and looked hung.

  A subtree with no marker anywhere below it has nothing that can change the copy's behaviour part-way
  down, so it is now taken in a single recursive `cp` (`-L`, matching the walk, which tested entries
  with `[ -f ]` / `[ -d ]` and so copied link targets rather than links). The walk is kept for subtrees
  that do carry a marker. Copying 20,000 files went from **146s to 0.65s**, with identical output.

- **`booth config --no-tui` now reads the existing booth as its baseline, like the TUI does.** It only
  ever read `config.toml`'s long-form run-args, never the `# Configured by:` header — so a reconfigure
  that did not restate `--select` rebuilt from an *empty* selection. The Boothfile escaped by luck (an
  empty one serializes to nothing, and the writer skips empty content), but `config.toml` was rewritten
  regardless: `variant`, `port`, `cmds` and every template-contributed run-arg were dropped, while the
  envs and mounts survived because those are recovered from `config.toml` itself. Losing the `variant`
  silently rebuilds the booth on the wrong base image. The header is now parsed back as the baseline,
  so a reconfigure need only state what changes.

  The flags that steer the run — `--overwrite`, `--beside`, `--dryrun`, `--start` — are deliberately
  *not* inherited: the header records the `--overwrite` that wrote it, so inheriting them would make
  every later run an overwriting one and quietly disarm the hand-written-file guard.

  Restating a list flag (`--env`, `--mount`, `--expose`) now **replaces** the saved list rather than
  unioning with it — which is what makes removing an entry possible. Omitting the flag still keeps it.

- **New Java template extensions.** `java/kernel-jjava` installs the JJava notebook kernel
  (dflib/jjava, Java 11+) as an alternative to `java/kernel`, which installs IJava — pinned at 1.3.0
  and predating the modern JDKs the template offers. Pick one, not both: they install over the same
  `java` kernelspec. `java/jbang` pre-warms the jbang dependency cache at build time, so the first
  jbang run (or Java notebook cell) does not stall on the network.

- **`examples/demo` is now generated by `booth config`** rather than hand-written, so it can be
  reopened and edited in the config TUI.

  Its `~/.claude` home-seed mount is narrowed to `~/.claude/settings.json` in the process. The mount
  was labelled "credentials" but seeded the whole directory — 418 MB of conversation transcripts, jobs
  and file-history — into the container on every start, and because the `claude-code` template
  bind-mounts `/home/coder/.claude` to the project's `.booth/cache/`, that copy landed in the project
  tree. Credentials were never the reason it worked: the template already seeds `~/.claude.json` and
  overrides `~/.claude/.credentials.json`. Seeding an entire application-state directory is the
  anti-pattern here — mount the credential files, not the app's home.

- **`booth config` no longer silently destroys a hand-written Boothfile / config.toml.** Configuring
  regenerates both files from scratch, so a hand-written booth — or a generated one that was later
  hand-edited — lost that content on the next `booth config`, with no warning. The `# Configured by:`
  header could not prevent this: it survives a hand-edit, so it cannot distinguish "still ours" from
  "someone edited this". `booth config` now fingerprints (SHA-256) what it writes, recording it in
  `.booth/.generated`, and compares before overwriting. Content it did not write is now protected, and
  "overwrite or give up" is not the only way out — you get two choices, in the TUI on save or as flags:

  - **Keep yours** (`--beside`, or `Enter` in the TUI): the generated content is written alongside as
    `<name>.new` and your file is not touched, for you to merge by hand — the same idea as
    `pacnew`/`rpmnew`/`dpkg-dist`. Nothing is destroyed, and the kept file stays guarded until you
    actually merge it. This is the TUI's default.
  - **Replace yours** (`--overwrite`, or type `overwrite` in the TUI): your file is replaced and kept
    as `<name>.bak`. Destroying work takes more than a reflex keystroke; getting at the generated
    output does not.

  The config TUI also says so **up front**, in a yellow dialog on open (Enter to continue) — otherwise
  you would configure an entire booth before discovering, at save time, that the result could not
  simply be written over what you have. It is a heads-up, not a blocker: nothing is touched until you
  save, so you are still free to go in and look around.

  `.bak` and `.new` are gitignored. A booth generated before `.generated` existed is adopted on its
  header, so no existing project starts crying wolf. Hand-written booths are the norm — every
  `examples/workspaces/*` booth is one — so this covers the mainstream case, not an edge case. See
  `cli/src/pkg/boothinit/output/guard.go` and `writer.go`; tests
  `tests/config/test68-config-guards-handwritten.sh` and
  `tests/config-tui/test15-tui-overwrite-guard.sh`.
- **New `desktop-wayland` variant (experimental) — a Wayland-native desktop in the browser.** The existing
  `desktop-xfce`/`desktop-kde`/`desktop-lxqt` variants are X11 (TigerVNC + noVNC);
  `desktop-wayland` runs [labwc](https://labwc.github.io/) (a wlroots compositor) on the
  headless wlroots backend and streams it via [wayvnc](https://github.com/any1/wayvnc)
  (`wlr-screencopy` → RFB) through the **same** websockify + noVNC delivery over the single
  booth port — only the compositor and VNC server change (TigerVNC/X11 → labwc+wayvnc/Wayland).
  The wlroots headless backend needs no logind/seat, `wlr-screencopy` reliably captures the
  session, and existing X11 apps (Firefox/Chrome/VS Code) run via Xwayland. Selected with
  `--variant wayland` (alias of `desktop-wayland`). No VNC password by default (localhost
  model, like the other desktop variants); `--public` password auth via wayvnc TLS is a
  follow-up. New setup `variants/base/setups/wayland--setup.sh`; wrapper `start-wayland-wrapped`;
  template `templates/desktops/wayland/template.toml`. See `docs/BOOTH_VARIANTS.md` and
  `variants/desktop-wayland/README.md`.
- **Fix flaky `setup jdk` builds — JBang no longer pulls its own bootstrap JDK.** `jdk--setup.sh`
  installed JBang before the JDK, so on a fresh image JBang found no `javac`/`JAVA_HOME` and
  downloaded a bootstrap JDK from `api.foojay.io` — the exact flaky download the script's
  direct-download strategy (Temurin/Corretto) exists to avoid. Under `set -o pipefail` a foojay
  outage aborted the whole build at the `curl … sh.jbang.dev | bash` step. For direct-download
  vendors the JDK is now installed first and `JAVA_HOME` exported before JBang runs, so JBang
  reuses it and skips the bootstrap download entirely; JBang-fallback vendors (openjdk, graalvm)
  are unchanged. The `sh.jbang.dev` fetch also gains `--retry 3`. Fixes `tests/config/test01-init-cli-basic`
  and `tests/complex/test-boothfile-gradle`. See `variants/base/setups/jdk--setup.sh`.

## 0.64.0

- **`booth shell-config` restores the shell convenience layer (bash, zsh, fish).**
  `shell-config install` copies the wrapper to an OS data directory
  (`~/.local/share/codingbooth/booth` on Linux, Application Support on macOS,
  LocalAppData on Windows) and installs an idempotent, marker-fenced `booth()`
  function into `~/.bashrc`, `~/.zshrc`, and fish `conf.d/codingbooth.fish`.
  The function walks up from `$PWD` for a project `./booth` and falls back to
  the central wrapper; project commands without a project still fail with the
  usual messages. Markers:

  ```
  # >>> codingbooth shell-config begin >>>
  ...
  # <<< codingbooth shell-config end <<<
  ```

  `shell-config uninstall` removes the block and the central copy;
  `shell-config status` reports install state. The one-liner installer now runs
  `shell-config install` after `booth install`.

- **Central `booth install` copies `./booth` into `$PWD` before installing.**
  Invoking install via the central wrapper (shell-config fallback) used to write
  `.booth/` next to the central script. It now places a project wrapper in the
  current directory, re-execs that wrapper, and installs the lock/binary there.
  The shell `booth()` function also appends `--code <project-root>` when walk-up
  finds a project booth above `$PWD` (so subdir runs name/mount the project, not
  the subdir). **0.14.2:** install/update always target `$PWD` even when a parent
  `./booth` exists (walk-up no longer steals install into the parent).
  **0.14.3:** fish installs to `~/.config/fish/functions/booth.fish` (autoload);
  when `--code <dir>` is given, the shell function prefers `<dir>/booth` so the
  lock next to that project wrapper is used (not a parent `./booth`).
  **0.14.4:** fish no longer uses `cd` inside command substitutions (fish does
  not run those in a subshell), so `booth` from a project subdirectory no longer
  leaves the shell sitting in the project root.
  **0.14.5:** `./booth shell-config` defaults to install; new `./booth create <dir>`
  creates the directory and runs install inside it.

## 0.61.0

- **Every desktop variant now keeps the CodingBooth wallpaper instead of the stock desktop backdrop.**
  On XFCE, `xfdesktop` overwrote the seeded system default with its built-in `xfce-blue` backdrop on
  first login, so the brand wallpaper never appeared; the other desktops relied on a system default a
  first-run session could shadow just as easily. Each variant now re-applies the wallpaper once its
  session is up, so it wins regardless of first-run behavior — XFCE via `xfconf-query`, KDE via
  `plasma-apply-wallpaperimage` (falling back to plasmashell scripting over `qdbus`), and LXQt via
  `pcmanfm-qt --set-wallpaper`, each from an autostart entry; Wayland/labwc already writes `swaybg`
  into its session autostart on every start. The wallpaper image itself was refreshed. See the
  `*-wallpaper--setup.sh` scripts under `variants/`.

- **The base image build no longer stalls on IPv6-only mirror lookups.** `ports.ubuntu.com` (the
  arm64/ports mirror) publishes AAAA records, and on a build host without a working IPv6 route — the
  common case for the emulated arm64 leg under QEMU — `apt` preferred IPv6, stalled, and reported
  every package as "unable to locate", aborting the base build. The base image now writes an
  `Acquire::ForceIPv4` apt drop-in before its first `apt-get`, inherited by every downstream setup and
  variant, so package fetches use IPv4. See `variants/base/Dockerfile`.

## 0.59.0

- **`booth config` preserves pinned param values across reconfiguration.** Previously, reconfiguring a booth (e.g. adding or removing a template/extension) rebuilt the Boothfile entirely from the selection DSL and reset every non-default param — `NODE_VERSION`, `GO_VERSION`, `PYTHON_VERSION`, `PLAYWRIGHT_VERSION`, … — back to its template default, because pins live in the Boothfile's `arg NAME=VALUE` lines and were not carried by the stored selection. Now the resolver reads those `arg` lines back and preserves any non-default pin unless the new selection explicitly overrides it (explicit selection still wins).
  - This bit the Playwright example concretely: adding an unrelated extension silently reset the pinned Playwright version to `latest`, so the pre-baked browser no longer matched the version `npm ci` installed at runtime and headless launches failed with "Executable doesn't exist".
  - The config **TUI** now also loads real pinned values from the existing Boothfile into its param fields (instead of showing the template default), so what you see matches what is saved. New `selection.ResolveWithOverrides`; `readExistingArgs`/`overlayExistingArgs` helpers. Tests: `TestResolveWithOverrides_*`, `TestReadExistingArgs_*`, `TestOverlayExistingArgs_*`, `tests/config/test67-config-preserves-pin.sh`, and `tests/config-tui/test14-tui-preserve-pin.sh`. See `docs/BOOTH_CONFIG.md`.
- **Playwright template gains a `PLAYWRIGHT_VERSION` param.** `setup playwright` already accepted `--version`, but it wasn't reachable through `booth config`, so the version could only be hand-pinned in the Boothfile (and was lost on regeneration). Pin it with `--select playwright:chromium,1.58.2` (browsers stay the first positional; version is second). Default is `latest`; pin it so the pre-baked browsers match the Playwright installed at runtime. Multi-browser selection via the comma-positional CLI form remains a TUI path. Test: `tests/config/test66-init-playwright-version.sh`.
- **`npm-upgrade` config extension for Node.js.** Opt-in extension that upgrades the global npm to a newer version than Node.js bundles, via `run npm install -g npm@NPM_VERSION` at build time (`--select nodejs+npm-upgrade`, or `nodejs+npm-upgrade:11.18.0` to pin). Off by default — the npm that ships with the selected Node.js stays the reproducible baseline. Test: `tests/config/test65-init-npm-upgrade.sh`.

## 0.58.0

- **`shell` and `exec` can bring up a non-running booth with `--run`.** By default `booth shell` and `booth exec` require the target booth to already be running. Passing `--run` makes the booth available first and then connects — so you can jump straight into a booth from its workspace without a separate launch step.
  - It does whatever is needed: an already-running booth is used as-is; a stopped container (e.g. a `--keep-alive` booth) is started; and when **no container exists** — the common case, since stopping a normal booth removes it — a new one is created from the workspace with `booth run` in daemon mode.
  - A booth that `--run` brought up does not outlive the session: when you disconnect it is returned to its prior state (a created booth is removed, a stopped `--keep-alive` booth goes back to stopped, an already-running booth is left untouched). Pass `--keep-alive` to leave it running instead — which also creates it as a keep-alive booth so it survives a later `booth stop`. Interrupting with Ctrl+C still tears it down.
  - Concurrent `--run` sessions on the same booth are reference-counted (tracked under `/run/booth-run/` inside the container): the booth is only brought down when the **last** session disconnects, so one session exiting never kills another's still-attached booth. `--keep-alive` from any session promotes the booth to persistent.
  - Opt-in by design: without `--run`, a non-running booth stays an error, which keeps `booth exec` predictable in scripts and CI. The booth's startup output goes to stderr so `exec`'s forwarded stdout stays clean, and `shell`/`exec` wait for the container's `coder` user alignment to finish before connecting so the first command never races startup. New unit tests cover the resolve/start/run decisions, and `tests/manual/run-shell-run-manual-test.sh` exercises the real Docker path (run-from-scratch, keep-alive, start-stopped, and concurrent sessions). See `docs/BOOTH_CONNECT.md`.

## 0.57.0

- **Egress filtering — restrict a booth's outbound network to an allowlist of domains.** `--egress` (or `egress = true` in `.booth/config.toml`) routes the container's HTTP/HTTPS traffic through an Envoy forward-proxy sidecar with a domain allowlist, backed by iptables rules that drop any direct egress — a defense-in-depth layer for running third-party AI agents or untrusted dependencies that bounds where they can connect.
  - Configure the allowlist with `--egress-allowlist-file` (one domain per line; subdomains and ports are matched automatically), `--egress-allowlist` (extra inline domains merged on top), or `--egress-policy-file` (a full custom Envoy config for advanced rules). With none set, a comprehensive built-in allowlist covering common dev services (source control, package managers, registries, CDNs, cloud, AI services) is used.
  - Not supported together with `--dind` — privileged containers can bypass the firewall in the shared network namespace. New example workspaces `egress-envoy-example` and `egress-allowlist-extra-example`; complex tests under `tests/complex/test-egress-*`. See `docs/implementations/EGRESS.md`.
- **Config TUI edits package lists as multi-row fields.** Package-list parameters that accept multiple values — `apt-pkg`, `npm-pkg`, `pip-pkg`, `cargo-pkg`, `go-pkg`, `gem-pkg`, and the other `*-pkg` / install extensions — are now edited one row per package in the right panel (the same style as the Expose / Env / Mount fields on the Config tab) instead of as a single comma-joined string.
  - `↑`/`↓` move between rows; `Space`/`Enter` on **(+ add)** adds a package; `Space`/`Enter` on a package edits it; `Delete`/`Backspace` removes it; `Esc` returns to the template list.
  - Each package is stored as its own entry and compiled into a single install step (e.g. `install apt htop jq`) — equivalent to the CLI form `--select apt-pkg:htop,jq`. On save the list is deduplicated and sorted into a canonical form so the generated Boothfile is stable regardless of entry order. See `docs/BOOTH_CONFIG_TUI.md`.
- **`apt-pkg` config extension for system packages.** Debian/Ubuntu packages can now be selected through `booth config` (CLI `apt-pkg:htop,jq` or the TUI) instead of only hand-edited into the Boothfile. Supports apt's native `pkg=version` pinning and honors the `APT_SNAPSHOT` archive freeze that `booth config` stamps for reproducible builds. See `docs/BOOTH_CONFIG.md`.
- **`deno/tool` config extension** installs global Deno CLI tools via `deno install` (e.g. `deno+tool:npm:cowsay`), alongside the existing `deno/pkg` extension.
- New config-tui test suite under `tests/config-tui/` (13 scripted TUI scenarios plus shared helpers and a runner), and `install` integration tests covering every package manager under `tests/complex/test-install-*` (apt, brew, bun, cabal, cargo, conan, conda, deno, deno-pkg, gem, go, hex, luarocks, npm, pecl, pip, uv, yarn). New config tests verify each install manager has a selector extension (`test64-all-installs-have-selector`).

## 0.56.0

- **New `install apt` manager — install Debian/Ubuntu system packages from a Boothfile.** `install apt <pkg>[=<version>]` compiles to `RUN apt--install.sh ...`, alongside the existing language package managers (`install pip`, `install npm`, …). Version pins use apt's native `pkg=version` syntax. The `apt` manager auto-registers from `variants/base/setups/apt--install.sh` — no separate allowlist.
  - **Reproducible by archive snapshot.** `apt--install.sh` honors an `APT_SNAPSHOT` env var (a UTC `YYYYMMDDTHHMMSSZ` id) and passes `--snapshot` to apt, freezing the whole resolution — transitive dependencies included — to that day's Ubuntu archive (base image is Ubuntu 24.04, where `--snapshot` is auto-supported). With no `APT_SNAPSHOT`, apt resolves against the live archive as usual.
  - **`booth config` stamps the date.** Generated Boothfiles get an `env APT_SNAPSHOT=<configuration date>` line (UTC, day granularity) so rebuilds stay frozen until the next `booth config`. `CB_APT_SNAPSHOT` overrides the stamped value. See `docs/REPRODUCIBILITY.md` and `docs/BOOTH_INSTALL_APT.md`.
  - New `apt-example` workspace demonstrates `install apt` + the snapshot freeze; `clang-example` now pulls the header-only `nlohmann/json` C++ library via `install apt`. Complex tests `test-boothfile-apt` and `test-boothfile-apt-snapshot` cover both modes.

## 0.54.0

- **Native multi-arch image builds — published images are no longer cross-built under QEMU.** Each architecture is now built on a runner of that architecture, eliminating the emulation that silently broke build-time steps on the non-native arch.
  - The publish pipeline previously ran a single `buildx --platform linux/amd64,linux/arm64` on one amd64 runner, so the arm64 image was assembled under QEMU. `code-server --install-extension` fails under emulation (`Invalid ELF image`), so the codeserver build *skipped* baking its VS Code extensions (and the `.extensions-installed` marker) into the arm64 image, deferring the install to first launch on every Apple-Silicon run.
  - `docker-build.sh` gains `--arch <amd64|arm64>` (build one arch natively, push by digest) and `--merge` (assemble the per-arch digests into the multi-arch tags with `docker buildx imagetools create`, then cosign-sign). The legacy single-runner `--push` path is kept for local/standalone builds.
  - `publish-docker-images.yaml` is restructured into native per-arch matrix jobs (`ubuntu-24.04` + `ubuntu-24.04-arm`) feeding `merge` jobs: `build-base → merge-base → build-variants → merge-variants → integration-tests`. Per-arch digests pass between jobs as artifacts.
- **Fix codeserver crash on hosts whose user is not UID 1000 (e.g. macOS, where the first user is 501).** The launcher aborted with `touch: cannot touch '/usr/local/share/code-server/.extensions-installed': Permission denied`.
  - `/usr/local/share/code-server` was created at build time owned by the build-time `coder` user (UID 1000) and was not writable by other UIDs. At runtime `booth-entry` remaps `coder` to the host user's UID/GID, so the marker `touch` only succeeded when the host happened to be UID 1000 — i.e. on most Linux hosts but not on macOS. It surfaced together with the QEMU bug above, because the emulated-arch image always took the runtime (deferred) install path.
  - The shared dir is now `chmod 1777` (sticky bit, like `/tmp`) at build time so any remapped runtime UID can write the marker, and the runtime `touch "$MARKER"` is guarded with `2>/dev/null || true` so a missing optimization marker can never abort the launcher under `set -e`.
- **Removed `booth shell-config` and the host-side `booth()` shell function.** Earlier versions of the wrapper shipped a `shell-config` subcommand that wrote a `booth()` one-liner into `~/.bashrc`, `~/.zshrc`, `~/.bash_profile`, and `~/.profile`, letting users type `booth` from any subdirectory of a project. The subcommand, the function it managed, the version-marker bump mechanism, the rc-file cleanup logic, and the `--shell-config` uninstall scope are all gone. Users now always invoke `./booth` by path, or hand-write their own three-line walk-up shell function if they want a shortcut. `install.sh` and the wrapper's pipe-install bootstrap no longer touch rc files.
- Wrapper trimmed from ~1450 to ~990 lines: legacy v1–v4 rc-file cleanup awk, the `update-wrapper` subcommand, the `ALL_PLATFORMS` uninstall loop, multi-platform sha-file plumbing, and other defensive code for states the wrapper never produced are all removed.
- `booth uninstall` gets scope flags for incremental removal
  - `booth uninstall` (no flags) keeps current behavior — removes only the project binary association (`.booth/tools/` lock + sha + project-local binaries)
  - `--shared-binary` — also remove the shared-cache binary pinned by this project's lock file (`~/.cache/codingbooth/versions/<v>/`)
  - `--all-shared-binary` — also remove every version in the shared cache
  - `--wrapper` — also delete the `./booth` wrapper itself (safe self-delete on Linux/macOS)
  - `--all` — composite shorthand: shared cache (all versions) + wrapper
  - `-y` / `--yes` — skip the single all-in-one confirmation prompt; required when stdin isn't a TTY
  - All scopes compose; one prompt summarises everything before any removal happens
- `booth install` outside a project bootstraps the wrapper in the current directory
  - Running `booth` from a folder with no booth wrapper in the directory tree previously errored with a "wrapper not found" message and required the user to copy-paste a `curl ... | bash` command from the message — a natural next attempt (`booth install`) was rejected the same way
  - `booth install` now prompts "install the booth wrapper here?" then (after the wrapper lands) "install the binary now?" — two explicit confirmations, no implicit network fetch
  - `booth install -y` skips both prompts and runs `https://codingbooth.io/install.sh | bash` directly (wrapper + binary)
  - Refuses to clobber if a non-executable file named `booth` already exists in the current directory; refuses to prompt if stdin isn't a TTY (must use `-y`)
- Bash-like variable expansion for `.booth/.env`, `config.toml`, and `CB_*` env vars (see `docs/BOOTH_VARS.md`)
  - `$VAR`, `${VAR}`, `${VAR:-default}`, `${VAR:?required-message}`, leading `~`, `\$` / `\\` / `\"` / `\~` escapes, and bash-style `"..."` (expanding) / `'...'` (literal) quoting are now resolved by booth before the value reaches docker
  - `.booth/.env` and `--env-file <path>`: booth now parses the file, expands each value (earlier lines visible to later ones, falling through to host env), and hands docker a `0600` expanded copy under `.booth/.tmp/`. Docker's `--env-file` does not substitute `$VAR` or `~` natively, so without this the values were reaching the container literally
  - `${VAR:?msg}` aborts booth with a source-located error (e.g. `.booth/.env:12: required for app boot`) before any container is started, instead of producing a silent empty value
  - CLI `-e KEY=VAL` / `--env KEY=VAL` is intentionally unchanged: the invoking shell has already done its expansion, so booth does not double-expand
  - The previous `os.ExpandEnv`-based expansion (no quotes, no defaults, no errors) is replaced by `pkg/shellexpand`; existing simple `$VAR` / `~` usages keep working unchanged
- Fix UI lockup when a message title or body contains multibyte characters (em-dash, accented letters, CJK, emoji)
  - `booth-message-api-server` was setting HTTP `Content-Length` from bash's `${#body}`, which counts characters (not bytes) in a UTF-8 locale — an em-dash is 1 char / 3 bytes, so every response containing one was truncated and the browser failed to parse the JSON
  - The polling failure then triggered the lifecycle overlay's "Container stopped" guard, blanking the entire console even though the container was healthy
  - `send_response` now sends the byte count via `wc -c`
- Booth message overlay tolerates transient poll failures instead of locking the UI
  - "Container stopped" fullscreen previously fired on a single failed `/booth-messages/api/list` poll with no recovery path, even when subsequent polls succeeded
  - Threshold raised from 1 to 3 consecutive failures (~6 s at the 2 s poll interval) and the overlay auto-hides when polls resume
  - Recovery is scoped via a `data-poll-driven` marker so a deliberately-shown fullscreen (user-confirmed shutdown, `BoothPanel.showStopped`) is never auto-hidden
- ttyd terminal panes auto-reconnect on transient websocket drops
  - `start-ttyd-split` and `start-ttyd` now pass `-r 5` so the ttyd client retries every 5 seconds after a drop
  - Previously a backgrounded tab or idle timeout left a frozen pane until manual reload; the bash session inside the container survives the drop, so the reconnected ws picks up the same shell
- Pin Caddy install in `tls--setup.sh` to GitHub releases
  - `caddyserver.com/api/download` was unreachable during a build and — because the `curl` had no timeout — the `tls--setup.sh` step hung for 40+ minutes before being noticed
  - Switched to `https://github.com/caddyserver/caddy/releases/download/v${CADDY_VERSION}/caddy_${CADDY_VERSION}_linux_${CADDY_ARCH}.tar.gz` with `CADDY_VERSION=2.11.2` pinned, `--connect-timeout 15 --max-time 300 --retry 3 --retry-delay 5` so failures surface fast, and a tarball extract instead of a raw binary download
- Idle-timer Pause and Disable controls in the web overlay
  - Persistent `Idle:` chip in the lifecycle panel whenever `--idle-time` is armed, in three visual states: `Idle: 15m` (green, normal), `Idle: PAUSE 1h 42m` (blue, time-boxed hold with live countdown), `Idle: DISABLED` (red, pulsing — indefinite hold)
  - **Pause** = time-boxed hold that auto-resumes to normal cadence. **Disable** = indefinite hold; only cleared by Resume or a restart
  - Click the chip for a sectioned "Idle shutdown" dialog: header + description ("shuts down after X minutes... so an idle run doesn't rack up unexpected costs"), then three divider-separated sections — "Hold off for a while" (time-boxed Pause with minute input defaulted to 60), "Turn it off entirely" with danger-styled Disable button (or "Back to normal" with Resume button when already paused/disabled), and "Got it, carry on" with Close
  - Timeout "Still using this booth?" prompt shares the sectioned layout with the chip dialog — same "Hold off for a while" (Pause) + "Turn it off entirely" (Disable) sections, plus an "I'm still here" section in place of "Got it, carry on". Header shows a **live countdown** driven by the message's `expires` timestamp
  - Monitor↔overlay protocol uses semantic answer codes (`ok`, `pause:<seconds>`, `disable`) so custom-minute pauses flow through the same channel as presets
  - New API endpoints under `/booth-messages/api/idle/`: `state` (GET — returns `{enabled, idle_time, base_idle_time, shutdown_time, disabled, pause_until}`), `pause` (POST `{"seconds":N}`, capped 7d), `disable` (POST), `resume` (POST), `set-time` (POST `{"seconds":N}` — override base idle time for this session; cleared on restart)
  - "Change the timeout" section in both the chip dialog and the timeout prompt: input the new base in minutes + Apply. Monitor re-reads the effective base each loop tick so changes take effect within ~10 s
  - State persisted as ephemeral files under `.booth/.tmp/` (`.idle-disabled`, `.idle-pause-until`, `.idle-base-override`); container restart always returns to normal cadence
- Boothfile compiler skips `setup` steps the chosen variant already provides
  - `setup notebook` with `--variant notebook` (and `setup codeserver` with `--variant codeserver`) used to be re-executed on top of the variant base image, paying a full JupyterLab / code-server reinstall for nothing
  - The compiler now emits a `# skipped: ...` comment in the generated Dockerfile and a warning naming the redundant step; non-variant setups (e.g. `setup codeserver` under `--variant notebook`) still run
  - Wired through `CompilerOptions.Variant`, populated from the resolved variant at build time
- `booth_messages` Jupyter server extension removed from the notebook variant
  - All `/booth-messages/api/*` traffic has been served by the shared bash API server (via nginx) since the wrapper was introduced, so the Jupyter-side handlers were dead code
  - Notebook startup no longer logs `error adding extension (enabled: True): The module 'booth_messages' could not be found`; `booth-message-notebook-wrapped--setup.sh` now only installs the `start-notebook-wrapped` launcher
- Wrapper nginx silences JupyterLab's `/_static/out/browser/serviceWorker.js` poll
  - JupyterLab's frontend polls that path from the wrapper root every ~2 s; the file isn't served (JupyterLab is mounted at `/lab`), so every poll was flooding the container logs with 404s
  - Added a dedicated `location = /_static/out/browser/serviceWorker.js { return 204; }` rule so the poll is absorbed at nginx instead of reaching the inner server

## 0.43.0

- `booth config` TUI warns when `.booth/` directory is not writable
  - Dismissable dialog shown before TUI interaction begins
- Fix auto-select extension round-trip in config TUI
  - Auto-selected extensions (e.g. AWS Credentials) now persist across `booth config` re-opens
  - Select DSL explicitly includes all selected extensions, including auto-selected ones
  - Pre-selection correctly auto-selects extensions when loading existing config
- Fix Boothfile parsing for legacy `init`-style first-line comments

## 0.42.0

- "Container stopped" page now appears on the console (web-ttyd-split) variant
  - Previously only showed on notebook, codeserver, xfce, and kde variants
  - Detects connection loss via API poll failures and displays a fullscreen overlay
- Logout triggers container shutdown in wrapped variants (codeserver, notebook, desktop)
  - Inner service exit (e.g. user logout) now cleanly shuts down the container
  - Proper SIGTERM/SIGINT signal propagation to child processes
- Architecture documentation (`doc/ARCHITECURE.md`)

## 0.41.0

- `--idle-time <s>[,t]` — auto-shutdown after inactivity
  - Prompts "Still using this booth?" after `s` seconds of no keyboard/mouse activity
  - Auto-shuts down after `t` seconds if no response (default: 60s)
  - `--idle-exit-code <n>` — custom exit code on idle shutdown (default: 0)
  - Activity detection via browser keyboard/mouse events (throttled, once per minute)
  - Web overlay shows "Container stopped" dialog on idle shutdown
  - Works across all web variants (codeserver, notebook, xfce, kde); terminal variants shut down directly
- `--show-run-time` / `--show-count-down` — session timers in the web overlay
  - Run time: elapsed time since booth start, shown next to Restart/Shutdown buttons
  - Countdown: time remaining until auto-shutdown, with color-coded warnings at 15/10/5 min
  - `--count-down-exit-code <n>` — custom exit code when countdown expires
- `--persist-home` — persist `/home/coder` across sessions using a Docker named volume
  - `home-volume-list`, `home-volume-export`, `home-volume-import` commands
- `booth config` version setup — `--version` flag in config sets the CodingBooth version
- Desktop wallpaper branding for XFCE and KDE variants
- Renamed `booth init` to `booth config` across all code, tests, examples, and docs

## 0.40.0

- Booth message system — interactive dialogs and toast notifications inside the container
  - Message types: yes-no, ok, text, password, choice, radio, checkbox, toast
  - Web overlay with modal dialogs and auto-dismissing toasts
  - `booth--msg` terminal UI for base variant
  - HTTP API server for message create/respond
- Shutdown and restart dialogs with confirmation prompts
- Web UI overlay with lifecycle panel (Restart / Shut Down buttons)
- Fine-grained home copy with `.mount-this` markers
- `cache-dirs` template field for directory-level cache mounts
- Claude Code settings cache — persist `~/.claude/` across sessions
- Improved `booth config` TUI quit prompt
- Documentation: separate overlay and message docs

## 0.39.0

- `booth--expose` — expose container ports to the host at runtime without restarting
  - `booth--expose 8080` opens host:8080 forwarding to container:8080 via `docker exec` + `socat`
  - Works in all variants: base, terminal, codeserver, notebook, desktop
  - Supports explicit port (`8080 18080`), relative port (`8080 +8080`), and default (same port)
  - `--permanent` flag persists tunnel config to `.booth/config.toml`
  - Host-side watcher auto-detects tunnel requests via `.booth/.tmp/tcp-tunnels/` control files
- `booth--restart` — restart the booth from within the container
  - Re-reads `config.toml`, `Boothfile`, rebuilds image if needed, then launches a fresh container
  - CLI arguments from the original invocation are preserved
  - `booth--restart --yes` skips confirmation prompt
  - Works in foreground and command modes (not daemon)
  - VS Code / code-server extension: "CodingBooth: Restart" command palette entry
  - Desktop variants (XFCE, KDE) support restart via desktop actions
  - Web UI reconnects automatically after restart
- `.booth/.tmp/` ephemeral directory lifecycle
  - Wiped and recreated on every booth start, cleaned on exit
  - `booth-startup.txt` with session metadata written on each start
  - `--leave-tmp-on-exit` preserves contents for post-mortem debugging
  - `--keep-tmp-on-start` preserves leftover files from a previous session
- `--log-time` flag — prefix progress messages with timestamps (`HH:MM:SS` format)
  - Useful for debugging startup timing and tracking operation duration
  - Also settable via `CB_LOG_TIME=true` environment variable or `log-time = true` in `config.toml`
- `booth config` improvements
  - `--env`, `--expose`, and `--mount` flags for setting environment variables, port exposures, and volume mounts
  - Renamed from `booth init` — all tests and help text updated
  - First-line output and header formatting improvements
- New templates — cloud tools, databases, languages, dev tools, and AI assistants:
  - **Cloud & Infrastructure:** AWS CDK, AWS SAM CLI (with credential and DinD extensions), Azure CLI (with credential extension), Helm, kubectl (with credential extension), Terraform, Pulumi
  - **Databases:** MongoDB, Redis
  - **Languages:** .NET (replaces single dotnet template), Julia
  - **Build tools:** CMake, Gradle, SBT
  - **Dev tools:** Ansible, Conda, LazyDocker, LazyGit
  - **AI tools:** Aider, GitHub Copilot, Ollama
- Fix arm64 QEMU cross-build by deferring code-server extension installs to first launch
- `socat` added to base image for runtime port tunneling
- `install.sh` — standalone install script for easy bootstrapping
- Recipe example added to documentation
- Variant documentation improvements

## 0.37.0

- `booth config` — interactive TUI for configuring booth environments
  - Browse templates by category, select/deselect with keyboard navigation
  - Multi-tab layout: templates, config fields (variant, port, name), and preview
  - Pre-populate with `--select` flags, then fine-tune interactively
  - Edit existing `.booth/` configurations — reads Boothfile and pre-populates the TUI
  - `--no-tui` flag for headless/CI usage
- `booth shell` / `booth exec` — connect to running booths without SSH or extra ports
  - `booth shell <name>` opens a new interactive shell in a running container
  - `booth exec <name> -- <command>` runs a one-off command and returns the result
- New templates: PlantUML, Mermaid, Freeplane, Obsidian (with autostart and expose extensions)
- `no-sudo` template — revoke passwordless sudo for security hardening
- C# and F# language templates replace the single `dotnet` template
- CodeServer extensions: base, bash, and shutdown extensions now included in the notebook variant
- Test runner overhaul (`run-automate-tests.sh`)
  - Live status graph with per-suite pass/fail counts and real-time log snippets
  - `--only`, `--skip`, `--rerun-failed` flags for targeted test runs
  - Manual tests now discoverable via `run-manual-tests.sh`

## 0.36.0

- Fine-grained home copy with `.mount-this` — booth-entry now uses `smart_copy` for all four home directory seeding stages
  - Directories with `.mount-this` are copied as a unit; without it, only individual files are copied
  - Backward compatible: existing setups without `.mount-this` behave identically
  - Matches the `.booth/cache/` mount logic for consistency
- `cache-dirs` template field — create directories with `.mount-this` markers in `.booth/cache/`
  - Complementary to existing `cache-files` (which creates individual empty files)
  - Entire directory is mounted as a single bind mount into the container
- Claude Code settings cache — persist `~/.claude/` (settings, projects, memory) across sessions
  - New `settings-cache` extension (auto-selected) creates `.booth/cache/home/coder/.claude/`
  - Credential extension now mounts only `.credentials.json` via override path for fresh host credentials
  - Startup script simplified: credential seeding handled by booth-entry's `smart_copy`

## 0.35.0

- `booth build` command — build booth images and optionally push to a container registry
  - `--push <registry>` to build and push using `docker build` + `docker push`
  - `--name <name>` and `--tag <tag>` to customize the image reference
  - Content-based tagging: default tag is a 24-char SHA-256 hash of Boothfile + build-args + variant + version
  - Same configuration always produces the same tag for caching and reproducibility
  - Helpful error messages with `docker login` hints on authentication failures

## 0.32.0

- Modular startup scripts — `booth config` now generates individual files in `.booth/startups/` (e.g., `65-excalidraw-autostart--startup.sh`) instead of a single merged `startup.sh`
  - User-added `*--startup.sh` files in `startups/` survive `booth config --no-tui --overwrite`
  - Files without a `NN-` prefix default to order 50
  - Container entrypoint sorts all startup scripts by order prefix
  - Legacy `.booth/startup.sh` still supported for backward compatibility
- `--env <KEY=VALUE>` flag — pass environment variables to the container via run-args (repeatable)
- `--mount <host:container>` flag — mount volumes into the container via run-args (repeatable)
- Excalidraw template — port parameterization with `+expose` and `+autostart` extensions

## 0.31.0

- OpenSSH template — client (`openssh`) and server (`openssh+server`) with expose and credential extensions

## 0.30.0

- Fix noVNC URL in desktop variants (XFCE, KDE, LXQT) to show the actual host port instead of hardcoded container port
- Port banner now displays when a non-default port is used, not just for auto-generated ports
- Package manager templates — variadic extensions for installing global packages via `booth config`:
  npm, yarn, pip, uv, conda, cargo, go, gem, cabal, hex, luarocks, pecl, bun, brew
  (e.g., `--select nodejs+npm-pkg:express,typescript`)
- Dependency pre-installation templates — pre-install project dependencies into the Docker image at build time:
  npm-install, yarn-install, pnpm-install, bun-install, bundle-install, cargo-build, go-mod,
  mix-deps, composer-install, mvn-install, gradle-deps
  (e.g., `--select nodejs+npm-install` reads `package.json` during build, restores `node_modules` at startup)
- New example workspaces: pip-deps-example, npm-deps-example, mvn-deps-example
- New init tests for package manager templates (test30–test39)
- New init tests for OpenSSH template (test40–test44)
- Documentation: Package Management Templates section in BOOTH_INIT.md

## 0.29.0

- Booth shutdown — gracefully stop the container from within
  - `booth--shutdown` command (sends SIGTERM to all user processes)
  - VS Code / code-server extension: "CodingBooth: Shut Down" command palette entry and status-bar button
  - Shutdown button in split-view ttyd web UI with confirmation dialog
  - Desktop variants (XFCE, KDE, LXQT) detect desktop logout and shut down cleanly
- `booth template list` now shows auto-select extensions with `*` marker instead of `(auto)` suffix
- Documentation overhaul — new standalone pages: How It Works, Lifecycle, Run, Init, Examples, Home, Setup, Variants, Egress implementation
- Simplified README with links to new doc pages
- Documentation images

## 0.28.0

- New templates: DBeaver, CloudBeaver (with autostart and expose extensions), PostgreSQL, Remotion
- `booth template cat <name>` — show the raw code/content of a template
- `booth install` stays put if already installed at the requested version
- Variant showcase in README — side-by-side screenshots of Base, Notebook, Code Server, XFCE, KDE, and Bash
- Sales Explorer demo — full-stack demo with PostgreSQL, Node.js server, and Jupyter notebook
- Fix Elixir setup script
- Improved `booth` wrapper script

## 0.27.0
- More templates
- `booth template cat <name>` — show the raw code/content of a template

## 0.26.0 (unreleased)

- `booth template` command — new top-level command replacing `config list` and `config search`
  - `booth template list` — compact listing with descriptions (hides auto-select extensions)
  - `booth template search <term>` — search by name, description, or tag
  - `booth template show <name>` — detailed view with parameters, extensions, requires, tags, and file changes
  - `booth template show <name>+<ext>` — show extension details (e.g. `python+uv`)
  - `booth template show <name> --detail` — show file and segment contents
  - `--full` flag to include non-primary templates in list/search
- `booth config --set <key=value>` — set arbitrary config.toml values from the CLI (bare key = boolean true)
- `booth config --no-tui` without `--select` — create an empty booth with only CLI overrides
- `--port` flag for `config --no-tui`/`--dryrun` — set port directly in generated config.toml
- TLS support — self-signed certificate generation for HTTPS access
- Split-view ttyd — terminal split view mode
- Excalidraw template — collaborative whiteboard with autostart and expose extensions
- `.env` file support — load environment variables from `.booth/.env` at startup
- Template descriptions improved — all templates and extensions have better short and long descriptions
- Removed egress/network-whitelist configuration (simplified networking)

## 0.25.0

- Deno template with `pkg` extension for third-party module installation
- Fix `booth install` hang problem (#12)
- Fix Haskell and Deno template issues
- Fix for Windows compatibility
- Improved init security — resolver validates template dependencies
- Release version protection
- Refine templates, examples, and documentation

## 0.22.0

### Added
- `config --no-tui --overwrite` — re-generate booth configuration (overwrites existing files)
- `--version` flag for `config --no-tui`/`--overwrite`/`--dryrun` — use templates from a specific release version
- `--overwrite` flag for `config --no-tui` — overwrite existing files without prompting
- Two-line generated file header: "Generated by" (exact command) and "Adjust with" (reformatted for easy editing with `--select` last)
- `config --no-tui` path is now optional (defaults to current directory)
- `config --no-tui` allows `.booth/` to already exist; prompts for confirmation only when individual files would be overwritten

### Changed
- `booth install` downloads only the current platform's binary (not all platforms)

## 0.21.0
- Booth config, run snake and CC auto accept.

## 0.20.0
- Init templates

## 0.19.0

### Added
- `codingbooth config` command for guided project initialization
  - `config --no-tui <path>` — generate `.booth/` configuration at a target path
  - `config --no-tui --dryrun` — preview generated output without writing files
  - `--select` DSL for template selection (inline, heredoc `-`, file `@recipe`, URL `@@url`)
  - `--start` flag to immediately start the booth after config
  - `--debug` flag to inspect resolved selection and compiled output
  - `--templates-path` for local template development
  - Selection summary printed after init (templates, extensions, parameters)
  - Recipe file support for reusable selection definitions
  - Whitespace-tolerant DSL: spaces around `+` and `+` continuation lines
- Init templates: go, python, java, claude-code
  - Go extensions: vscode-ext (auto), linter
  - Python extensions: vscode-ext (auto), uv, conda
  - Java extensions: vscode-ext (auto), maven, gradle, jenv
- `uv--install.sh` — install Python packages via uv
- Example recipes in `examples/recipes/`

### Notes
- Document that `--egress` with `--dind` is **not supported** due to firewall bypass risk in the shared network namespace.

## v0.16.0
- Rename binary from `coding-booth` to `codingbooth`
- Booth example.

## v0.15.0

### Added
- Non-root package installation support -- previously only root was allowed to install packages.
    - Homebrew setup script (`homebrew--setup.sh`) for non-root package installation inside containers
    - Pip install helper script (`pip--install.sh`) for installing Python packages during image build
    - NPM install helper script (`npm--install.sh`) for installing Node.js packages during image build
    - Cargo install helper script (`cargo--install.sh`) for installing Rust packages during image build
    - Bun install helper script (`bun--install.sh`) for installing Bun packages during image build
    - RubyGems install helper script (`gem--install.sh`) for installing Ruby packages during image build
    - Deno install helper script (`deno--install.sh`) for installing Deno packages during image build

### Changed
- booth wrapper script now cache the binary per user
- booth is now location-based, meaning it operates relative to the script's own location (not the current directory) 

## v0.13.0
- Mess happens so don't have a coherent items, sorry :-p

## v0.12.0
- Rebrand fully to "CodingBooth"!!! Yeah!
- Command mode now silently forwards exit codes (no error message when commands fail)
- Add /etc/cb-home and /etc/cb-home-seed feature
- Add .booth/home and ~/.booth/home-seed feature
- Added `network-whitelist` setup for restricting container internet access to whitelisted domains

## v0.11.0
- Core engine rewritten in Go for portability (cross-platform: Linux, macOS, Windows)
- Repository restructured: `workspace/` → `variants/`, `ws` → `workspace`, CLI moved to `cli/`
- Home directory seeding via `/tmp/ws-home-seed/` for credentials
- Environment variable expansion in config.toml (`~`, `$VAR`, `${VAR}`)
- New examples: Neovim, AWS (with Jupyter notebook)
- Fixed: DinD support
- Windows compatibility, Python kernel in code-server, VNC issues
- Removed LXQT desktop variant

## v0.10.0
- Introduced the WorkSpace Wrapper (`ws`) - a stable bootstrapper script that:
  - Provides a stable entry point for using workspace
  - Automatically downloads, verifies, and launches the workspace tool
  - Handles SHA1 checksum verification for integrity
  - Supports version management and updates
- Improved build.sh - disabled signing, stopped creating bare latest/version tags
- Updated README introduction
- Reorganized release workflow

## v0.9.0
- Simplify conditional setups with CB_HAS_NOTEBOOK, CB_HAS_VSCODE and CB_HAS_DESKTOP
- Simplify the basic Dockfile structure to use ARG instead of ENV -- as it will be there anyway.
- Release to latest only when not RC
- NEXT port by default
- Print image pull/build to stderr to give the user some insight for long running commands

## v0.8.0
- Not chown in workspace-user-setup

## v0.7.0
- Default variant
- Variant alias
- Compatibilities
- Tests
- Make it work on Mac
- Verbose mode in workspace-user-setup

## v0.6.0
- Sign the image
- Change the ws-version display
- Fix ARM build problem
- Allow separate build for pushing

## v0.5.0
- Fix the path problem when running on Windows.
- Append variant and version to the image tag so it is cached locally.
- Adjust for the wrapper.

## v0.4.0
- Fix the version to each docker
- keep-alive
- Rename variants

## v0.3.0
- Rename all `*-setup.sh` to `*--setup.sh`.

## v0.2.0

### Major Updates
- Local image builds now work properly.
- Introduced a unified build script (`build.sh`).
  - Added the `--no-cache` option.
- Refactored `workspace`:
  - Modularized into clear functions and procedures.
  - First experimental implementation of **Docker-in-Docker (DinD)** via a sidecar container (attempted to isolate from the host — ultimately not fully successful).
  - Simplified configuration structure.
  - Prefixed all workspace-related environment variables with `CB_`.
  - Added `--unit-test` flag to skip running `Main()` for easier testing.
  - Added support for random or next-available port selection (`RANDOM` / `NEXT`).
- Reorganized setup scripts into **startup**, **profile**, and **starter** stages.
- Removed PowerShell support (maintenance overhead too high).
- Added multiple example configurations:
  - `dind`
  - `go`
  - `java`
  - `jetbrain`
  - `nodejs`
  - `python`
  - `server`

### Supported Variants
- **Base**
- **Notebook**
- **CodeServer**
- **Desktop**
  - XFCE
  - KDE

### Supported Setups
- `brew`
- `chromium-browser`
- `codeserver`
- `dind`
- `docker-buildx`
- `docker-compose`
- `eclipse`
- `firefox`
- `google-chrome`
- `go`
- `gradle`
- `idea`
- `jdk`
- `jenv`
- `jetbrains`
- `kde`
- `lxqt`
- `mvn`
- `nodejs`
- `notebook`
- `pycharm`
- `python`
- `template`
- `variant`
- `vscode`
- `xfce`

### Supported Notebook Kernels
- `bash-nb-kernel`
- `java-nb-kernel`

### Supported Code Extensions
- `bash-code-extension`
- `go-code-extension`
- `java-code-extension`
- `jupyter-code-extension`
- `python-code-extension`
- `react-code-extension`

### Supported Notebook Plugins
- `jetbrains-plugin`
- `lombok-eclipse`
