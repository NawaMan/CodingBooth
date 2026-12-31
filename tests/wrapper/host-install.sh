#!/usr/bin/env bash
# host-install — run this checkout's install.sh on the host itself, not in a
# container, the way a user does: `curl … install.sh | bash` from a project
# folder. Exists for the macOS and Windows CI jobs (GitHub's Mac runners have no
# Docker, and its Windows runners run no Linux containers, so the containerised
# tests/wrapper/ suite cannot run on either), and works on Linux too. On Windows
# it runs in Git Bash, the shell booth needs there.
#
# install.sh fetches the wrapper from CB_WRAPPER_URL, pointed here at this
# checkout's ./booth, so both files under test are the ones in this commit. The
# CodingBooth binary itself is still downloaded from GitHub Releases, as on a
# user's machine.
#
# Nothing outside a temporary folder is touched: HOME, the XDG dirs, Windows'
# LOCALAPPDATA and the booth cache are all redirected into it, so the rc files and the central
# wrapper copy that shell-config writes land there and are deleted at the end.
#
# Usage: tests/wrapper/host-install.sh        (exit 0 = pass)
#
# Not named ###-*.sh on purpose: run-all.sh runs those inside a container.

set -euo pipefail

REPO_ROOT="$(cd -P "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
WORK="$(mktemp -d "${TMPDIR:-/tmp}/booth-host-install.XXXXXX")"
trap 'rm -rf "$WORK"' EXIT

export HOME="$WORK/home"
unset XDG_DATA_HOME XDG_CACHE_HOME XDG_CONFIG_HOME BOOTH_CACHE_DIR
mkdir -p "$HOME" "$WORK/proj/src/deep"

case "$(uname -s)" in
    MINGW*|MSYS*|CYGWIN*)
        # The wrapper keeps its cache and central copy in %LOCALAPPDATA% here.
        export LOCALAPPDATA="$WORK/localappdata"
        mkdir -p "$LOCALAPPDATA"
        # Git Bash's curl is a Windows program: it wants file:///D:/a/..., not
        # the shell's /d/a/... form.
        export CB_WRAPPER_URL="file:///$(cygpath -m "$REPO_ROOT/booth")"
        ;;
    *)
        export CB_WRAPPER_URL="file://$REPO_ROOT/booth"
        ;;
esac

failures=0
ok()   { echo "  ok    $1"; }
bad()  { echo "  FAIL  $1"; failures=$((failures + 1)); }
check() { local what="$1"; shift; if "$@" >/dev/null 2>&1; then ok "$what"; else bad "$what"; fi; }

echo "=== $(uname -s) $(uname -m), /bin/bash ${BASH_VERSINFO[0]}.${BASH_VERSINFO[1]} running the test; installer runs under /bin/bash"

# --- the install itself: piped into the system bash, as users do ---
# /bin/bash, not the first bash on PATH: on macOS that is 3.2, which is what
# `curl | bash` gets on a stock Mac even when a newer bash is installed.
cd "$WORK/proj"
if ! out=$(/bin/bash < "$REPO_ROOT/install.sh" 2>&1); then
    echo "$out"
    echo "FAIL: install.sh exited non-zero"
    exit 1
fi
echo "$out" | sed 's/^/  | /'

# --- what it should leave behind ---
case "$(uname -s)" in
    Darwin*)              data_dir="$HOME/Library/Application Support/codingbooth" ;;
    MINGW*|MSYS*|CYGWIN*) data_dir="$LOCALAPPDATA/codingbooth" ;;
    *)                    data_dir="$HOME/.local/share/codingbooth" ;;
esac

check "./booth is executable"                    test -x ./booth
check "./booth is this checkout's wrapper"       cmp -s ./booth "$REPO_ROOT/booth"
check "lock file written"                        test -f .booth/tools/codingbooth.lock
check "central wrapper copy in data dir"         cmp -s "$data_dir/booth" "$REPO_ROOT/booth"
check "~/.bashrc holds the shell-config block"   grep -q 'codingbooth shell-config begin' "$HOME/.bashrc"
check "~/.zshrc holds the shell-config block"    grep -q 'codingbooth shell-config begin' "$HOME/.zshrc"

out=$(./booth version 2>&1) || true
lock_version=$(sed -n 's/^version=//p' .booth/tools/codingbooth.lock)
if [[ -n "$lock_version" && "$out" == *"$lock_version"* ]]; then
    ok "./booth version reports the locked version ($lock_version)"
else
    bad "./booth version reports the locked version ($lock_version): $out"
fi

# --- a new shell: the booth() function finds the project from a subfolder ---
# -i so the rc file is read; stdin closed so nothing waits on a prompt. The
# shell must see booth as a *function*: a booth already on the machine's PATH
# (a developer's own install, Homebrew's) would otherwise answer instead.
for sh in bash zsh; do
    if ! command -v "$sh" >/dev/null 2>&1; then
        echo "  skip  $sh not installed"
        continue
    fi
    case "$sh" in
        bash) probe='echo "kind=$(type -t booth)"; booth version' ;;
        zsh)  probe='echo "kind=${$(whence -w booth)#booth: }"; booth version' ;;
    esac
    out=$(cd "$WORK/proj/src/deep" && "$sh" -ic "$probe" </dev/null 2>&1) || true
    if [[ "$out" == *"kind=function"* && "$out" == *"Cache mode: shared"* ]]; then
        ok "$sh: booth() from a subfolder reaches the project"
    else
        bad "$sh: booth() from a subfolder reaches the project: $out"
    fi
done

echo
if (( failures > 0 )); then
    echo "FAIL: $failures check(s) failed"
    exit 1
fi
echo "PASS"
