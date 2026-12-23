#!/bin/bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# -----------------------------------------------------------------------------
# Test: Boothfile AnTT Installation
#
# Verifies that `setup antt` + `setup antt-skills` (the antt+skills selection) give a booth in
# which AnTT checks a real proof over its installed standard library, refuses a false one,
# rechecks the proof with the slow kernel (antt-core), and in which Claude Code finds the
# upstream skill. x86-64 only: AnTT has no arm64 build.
# -----------------------------------------------------------------------------

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

source ../../../common--source.sh

echo "=== Test: Boothfile AnTT Installation ==="

if [[ "$(uname -m)" != x86_64 ]]; then
    echo "SKIP: AnTT is x86-64 only"
    exit 0
fi

FAILED=0

# One booth run; each line prints a marker the assertions read. No quotes in the script: it
# round-trips through codingbooth's COMMAND mode (argv -> joined string -> bash -c).
RUN_SCRIPT='
export ANTT_CACHE_DIR=/tmp/antt-cache
cd /home/coder/code/proof && antt check src >/tmp/ok.txt 2>&1 && echo PROOF-ACCEPTED || { echo PROOF-REFUSED; cat /tmp/ok.txt; }
antt-core --show demo.total /tmp/antt-cache >/tmp/core.txt 2>&1 && echo CORE-RECHECKED || { echo CORE-FAILED; cat /tmp/core.txt; }
cd /home/coder/code/wrong && antt check --no-cache src >/tmp/bad.txt 2>&1; echo WRONG-EXIT=$?
test -s /home/coder/.claude/skills/antt/SKILL.md && grep -q /opt/antt-current/lib /home/coder/.claude/skills/antt/SKILL.md && echo SKILL-PRESENT
'
ERRLOG="$(mktemp)"
ACTUAL=$(run_coding_booth --silence-build -- bash -c "$RUN_SCRIPT" 2>"$ERRLOG") || ACTUAL=""
if [[ -z "$ACTUAL" ]]; then
    # No output at all: the booth never ran (an image build that failed, say). Show why.
    echo "  The booth printed nothing; the end of its stderr:"
    tail -15 "$ERRLOG" | sed 's/^/    /'
fi
rm -f "$ERRLOG"

check() {
    local n="$1" pattern="$2" ok="$3" bad="$4"
    if echo "$ACTUAL" | grep -qx -- "$pattern"; then
        print_test_result "true" "$0" "$n" "$ok"
    else
        print_test_result "false" "$0" "$n" "$bad"
        echo "  Actual output: $ACTUAL"
        FAILED=$((FAILED + 1))
    fi
}

check 1 "PROOF-ACCEPTED" "antt checks a proof over /opt/antt-current/lib" "antt should accept the README's Bag proof"
check 2 "CORE-RECHECKED" "antt-core rechecks it with the slow kernel"     "antt-core should recheck demo.total"
check 3 "WRONG-EXIT=1"   "antt refuses a false total (exit 1)"            "antt should refuse sum ≡ 25 with exit 1"
check 4 "SKILL-PRESENT"  "the antt skill is in ~/.claude/skills/antt"     "antt+skills should stage ~/.claude/skills/antt"

exit $FAILED
