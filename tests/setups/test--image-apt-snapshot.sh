#!/bin/bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# -----------------------------------------------------------------------------
# image-apt-snapshot--setup.sh pin|unpin: a catalog image build writes
# `APT::Snapshot "<id>";` to apt.conf.d so that setups calling apt-get directly
# also resolve against the image's snapshot, then removes it before the image
# ships. dpkg is stubbed (architecture); the conf path is redirected to a temp dir.
# -----------------------------------------------------------------------------

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"
source ../common--source.sh

REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SETUP="$REPO_ROOT/variants/base/setups/image-apt-snapshot--setup.sh"

WORK=$(mktemp -d)
trap "rm -rf $WORK" EXIT
mkdir -p "$WORK/stub"
export CB_IMAGE_APT_SNAPSHOT_CONF="$WORK/50-cb-image-snapshot"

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

# run <arch> <APT_SNAPSHOT> <args...>: run the setup with dpkg reporting <arch>.
run() {
    local arch="$1" snap="$2"; shift 2
    printf '#!/bin/sh\necho %s\n' "$arch" > "$WORK/stub/dpkg"; chmod +x "$WORK/stub/dpkg"
    PATH="$WORK/stub:$PATH" APT_SNAPSHOT="$snap" bash "$SETUP" "$@" 2>&1
}

conf() { cat "$CB_IMAGE_APT_SNAPSHOT_CONF" 2>/dev/null || true; }

rm -f "$CB_IMAGE_APT_SNAPSHOT_CONF"
out="$(run amd64 20261115T000000Z pin)"
check "pin on amd64 writes APT::Snapshot for every later apt-get" \
    "$([[ "$(conf)" == 'APT::Snapshot "20261115T000000Z";' ]] && echo true || echo false)" "$out"$'\n'"conf: $(conf)"

out="$(run amd64 20261115T000000Z unpin)"
check "unpin removes it, so a booth FROM the image is not frozen" \
    "$([[ ! -e "$CB_IMAGE_APT_SNAPSHOT_CONF" ]] && echo true || echo false)" "$out"

out="$(run amd64 "" pin)"
check "pin with an empty APT_SNAPSHOT leaves apt live (no file)" \
    "$([[ ! -e "$CB_IMAGE_APT_SNAPSHOT_CONF" && "$out" == *"live archive"* ]] && echo true || echo false)" "$out"

out="$(run arm64 20261115T000000Z pin)"
check "pin on arm64 warns and leaves apt live: ports.ubuntu.com has no snapshots" \
    "$([[ ! -e "$CB_IMAGE_APT_SNAPSHOT_CONF" && "$out" == *"not pinned on arm64"* ]] && echo true || echo false)" "$out"

out="$(run amd64 20261115T000000Z unpin)"
check "unpin with nothing pinned is fine" "$([[ $? -eq 0 ]] && echo true || echo false)" "$out"

status=0; out="$(run amd64 20261115T000000Z bogus)" || status=$?
check "an unknown action fails with usage" \
    "$([[ $status -eq 2 && "$out" == *"Usage:"* ]] && echo true || echo false)" "$out"

$ALL_PASSED
