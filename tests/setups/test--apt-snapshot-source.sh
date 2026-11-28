#!/bin/bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# -----------------------------------------------------------------------------
# build/apt-snapshot--source.sh picks the snapshot docker-build.sh builds images
# against — CB_APT_SNAPSHOT, then apt-snapshot.txt, then today (a week back) —
# and refuses a value apt cannot use, saying what is wrong and how to fix it.
# No image built.
# -----------------------------------------------------------------------------

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"
source ../common--source.sh

REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SOURCE="$REPO_ROOT/build/apt-snapshot--source.sh"

WORK=$(mktemp -d)
trap "rm -rf $WORK" EXIT

ALL_PASSED=true
TEST_NUM=0

check() {
    local desc="$1" ok="$2" detail="${3:-}"
    TEST_NUM=$((TEST_NUM + 1))
    if [[ "$ok" == "true" ]]; then
        print_test_result "true" "$0" "$TEST_NUM" "$desc"
    else
        print_test_result "false" "$0" "$TEST_NUM" "$desc"
        [[ -n "$detail" ]] && echo "$detail" | sed 's/^/      /' | head -20
        ALL_PASSED=false
    fi
}

# resolve [<pin-file-content>] — run resolve_apt_snapshot in $WORK with whatever
# CB_APT_SNAPSHOT the caller exported. Prints "<status>|<id>|<from>" then stderr.
resolve() {
    rm -f "$WORK/apt-snapshot.txt"
    [[ $# -gt 0 ]] && printf '%s\n' "$1" > "$WORK/apt-snapshot.txt"
    (
        cd "$WORK"
        source "$SOURCE"
        status=0
        resolve_apt_snapshot 2> "$WORK/err" || status=$?
        echo "${status}|${APT_SNAPSHOT:-}|${APT_SNAPSHOT_FROM:-}"
        cat "$WORK/err"
    )
}

# `today` is a week back, so it never names a day the snapshot service has not reached.
today="$(date -u -d '7 days ago' +%Y%m%d 2>/dev/null || date -u -v-7d +%Y%m%d)T000000Z"
future="$(date -u -d '+2 days' +%Y%m%d 2>/dev/null || date -u -v+2d +%Y%m%d)T000000Z"

unset CB_APT_SNAPSHOT

out="$(resolve)"
check "no CB_APT_SNAPSHOT and no pin file: today (a week back)" \
    "$([[ "$out" == "0|${today}|today" ]] && echo true || echo false)" "$out"

out="$(resolve 20250901T000000Z)"
check "no CB_APT_SNAPSHOT: the release's pin in apt-snapshot.txt" \
    "$([[ "$out" == "0|20250901T000000Z|apt-snapshot.txt" ]] && echo true || echo false)" "$out"

out="$(CB_APT_SNAPSHOT=20250101T000000Z resolve 20250901T000000Z)"
check "CB_APT_SNAPSHOT wins over the pin file" \
    "$([[ "$out" == "0|20250101T000000Z|CB_APT_SNAPSHOT" ]] && echo true || echo false)" "$out"

out="$(CB_APT_SNAPSHOT=today resolve 20250901T000000Z)"
check "CB_APT_SNAPSHOT=today is a week back" \
    "$([[ "$out" == "0|${today}|CB_APT_SNAPSHOT" ]] && echo true || echo false)" "$out"

# expect_refused <desc> <reason> <fix> — the last resolve failed, naming both.
expect_refused() {
    local desc="$1" reason="$2" fix="$3"
    [[ "$out" == 1\|* && "$out" == *"$reason"* && "$out" == *"$fix"* ]] \
        && check "$desc" true || check "$desc" false "$out"
}

out="$(CB_APT_SNAPSHOT=2026-01-01 resolve)"
expect_refused "a malformed CB_APT_SNAPSHOT is refused with the format" \
    '❌ CB_APT_SNAPSHOT: "2026-01-01" is not a snapshot id — the format is YYYYMMDDTHHMMSSZ' "Unset CB_APT_SNAPSHOT"

out="$(CB_APT_SNAPSHOT=20260230T000000Z resolve)"
expect_refused "a day that does not exist is refused" '"20260230T000000Z" is not a real date and time' "Unset CB_APT_SNAPSHOT"

out="$(CB_APT_SNAPSHOT=20220101T000000Z resolve)"
expect_refused "a snapshot before Ubuntu's first is refused" "is before 20230301T000000Z" "Unset CB_APT_SNAPSHOT"

out="$(CB_APT_SNAPSHOT=$future resolve)"
expect_refused "a future snapshot is refused" "is in the future" "Unset CB_APT_SNAPSHOT"

out="$(CB_APT_SNAPSHOT=none resolve)"
expect_refused "CB_APT_SNAPSHOT=none is refused: images are always pinned" "images are always built against a snapshot" "Unset CB_APT_SNAPSHOT"

out="$(resolve garbage)"
expect_refused "a broken pin file is refused, with how to restore it" \
    '❌ apt-snapshot.txt: "garbage" is not a snapshot id' 'git checkout -- apt-snapshot.txt'

# The repo's own pin must always pass its own check.
out="$(cp "$REPO_ROOT/apt-snapshot.txt" "$WORK/pin" && resolve "$(cat "$WORK/pin")")"
check "the committed apt-snapshot.txt is a valid pin" \
    "$([[ "$out" == 0\|*\|apt-snapshot.txt ]] && echo true || echo false)" "$out"

# --- apt_snapshot_dockerfile_check: no RUN before its stage's ARG APT_SNAPSHOT ---

# dfcheck <Dockerfile-content>: prints what the check reports (empty = clean).
dfcheck() {
    printf '%s\n' "$1" > "$WORK/Dockerfile"
    ( source "$SOURCE"; apt_snapshot_dockerfile_check "$WORK/Dockerfile" )
}

out="$(dfcheck $'FROM x\nARG APT_SNAPSHOT=\nRUN a.sh\nRUN b.sh')"
check "ARG before every RUN passes" "$([[ -z "$out" ]] && echo true || echo false)" "$out"

out="$(dfcheck $'FROM x\nRUN a.sh\nRUN b.sh\nARG APT_SNAPSHOT=\nRUN c.sh')"
check "each RUN above the ARG is named by line (0.83.0's desktop images)" \
    "$([[ "$out" == *"Dockerfile:2: RUN before ARG APT_SNAPSHOT="* && "$out" == *"Dockerfile:3: RUN before"* && "$out" != *":5:"* ]] && echo true || echo false)" "$out"

out="$(dfcheck $'FROM x\nARG PYTHON_VERSION=3.12\nRUN python--setup.sh')"
check "a Dockerfile with RUN and no ARG APT_SNAPSHOT at all fails" \
    "$([[ "$out" == *"Dockerfile:3: RUN before"* ]] && echo true || echo false)" "$out"

out="$(dfcheck $'ARG APT_SNAPSHOT=\nFROM x\nRUN a.sh')"
check "an ARG before FROM does not count: it does not reach the stage's RUNs" \
    "$([[ "$out" == *"Dockerfile:3: RUN before"* ]] && echo true || echo false)" "$out"

out="$(dfcheck $'FROM x AS one\nARG APT_SNAPSHOT=\nRUN a.sh\nFROM one AS two\nRUN b.sh')"
check "each stage needs its own ARG" \
    "$([[ "$out" == *"Dockerfile:5: RUN before"* && "$out" != *":3:"* ]] && echo true || echo false)" "$out"

P='RUN image-apt-snapshot--setup.sh pin'
U='RUN image-apt-snapshot--setup.sh unpin'

out="$(dfcheck "FROM x"$'\n'"ARG APT_SNAPSHOT="$'\n'"$P"$'\n'"RUN xfce--setup.sh"$'\n'"RUN apt--install.sh zip"$'\n'"$U")"
check "pin, setups, then unpin last passes" "$([[ -z "$out" ]] && echo true || echo false)" "$out"

out="$(dfcheck "FROM x"$'\n'"ARG APT_SNAPSHOT="$'\n'"RUN xfce--setup.sh"$'\n'"$P"$'\n'"RUN firefox--setup.sh"$'\n'"$U")"
check "a setup RUN before the pin is named: its own apt-get would go live" \
    "$([[ "$out" == *"Dockerfile:3: setup RUN before image-apt-snapshot--setup.sh pin"* && "$out" != *":5:"* ]] && echo true || echo false)" "$out"

out="$(dfcheck "FROM x"$'\n'"ARG APT_SNAPSHOT="$'\n'"$P"$'\n'"RUN xfce--setup.sh")"
check "a missing unpin is named: booths would inherit the build's pin" \
    "$([[ "$out" == *"Dockerfile:4: the last RUN must be image-apt-snapshot--setup.sh unpin"* ]] && echo true || echo false)" "$out"

out="$(dfcheck "FROM x"$'\n'"ARG APT_SNAPSHOT="$'\n'"$P"$'\n'"$U"$'\n'"RUN vscode--setup.sh")"
check "a setup RUN after the unpin is named" \
    "$([[ "$out" == *"Dockerfile:5: the last RUN must be"* ]] && echo true || echo false)" "$out"

# Every shipped variant must pass, so no catalog image installs from the live archive.
for df in "$REPO_ROOT"/variants/*/Dockerfile; do
    out="$( source "$SOURCE"; apt_snapshot_dockerfile_check "$df" )"
    check "variants/$(basename "$(dirname "$df")")/Dockerfile keeps every setup on the snapshot" \
        "$([[ -z "$out" ]] && echo true || echo false)" "$out"
done

$ALL_PASSED
