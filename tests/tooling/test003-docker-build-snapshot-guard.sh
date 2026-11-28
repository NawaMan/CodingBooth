#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# build/docker-build.sh refuses a variant Dockerfile whose setups would not all install from the
# image's apt snapshot (0.83.0's desktop-xfce held 16 packages newer than its own snapshot), and
# does so before any docker command runs. It runs in a throwaway copy of the project root with a
# `docker` stub that only records its calls; no real Docker, no network.
# The rules themselves are unit-tested in tests/setups/test--apt-snapshot-source.sh.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "$SCRIPT_DIR/../.." && pwd)"

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

failures=0
pass() { echo "✅ $1"; }
fail() { echo "❌ $1"; failures=$((failures + 1)); }

mkdir -p "$TMP/bin"
cat > "$TMP/bin/docker" <<'EOF'
#!/usr/bin/env bash
echo "docker $*" >> "$CALLS"
exit 0
EOF
chmod +x "$TMP/bin/docker"

# run_build <case> <Dockerfile body>: builds variant notebook (no base staging) in a fresh root.
# Sets OUT (stdout+stderr), RC, and CALLED (the docker calls, one per line).
run_build() {
  local root="$TMP/$1"
  mkdir -p "$root/build" "$root/variants/notebook"
  cp "$REPO/build/docker-build.sh" "$REPO/build/apt-snapshot--source.sh" "$root/build/"
  echo "9.9.9--rc1" > "$root/version.txt"
  printf '%s\n' "$2" > "$root/variants/notebook/Dockerfile"
  export CALLS="$root/calls.log"; : > "$CALLS"
  set +e
  OUT="$(PATH="$TMP/bin:$PATH" CB_APT_SNAPSHOT=20261115T000000Z \
        bash "$root/build/docker-build.sh" notebook 2>&1)"
  RC=$?
  set -e
  CALLED="$(cat "$CALLS")"
}

# --- a setup before the ARG: refused, nothing built -------------------------------------------
run_build arg-late 'FROM nawaman/codingbooth:base-latest
RUN firefox--setup.sh
ARG APT_SNAPSHOT=
RUN image-apt-snapshot--setup.sh pin
RUN image-apt-snapshot--setup.sh unpin'
if [[ $RC -ne 0 ]]; then pass "ARG after a setup: refused (exit $RC)"; else fail "ARG after a setup: not refused"; fi
if [[ "$OUT" == *"RUN before ARG APT_SNAPSHOT="* ]]; then pass "ARG after a setup: names the problem"
else fail "ARG after a setup: problem not named"; echo "$OUT" | tail -5; fi
if [[ "$OUT" == *"every setup must install from the pinned snapshot"* ]]; then pass "ARG after a setup: says the rule"
else fail "ARG after a setup: rule not said"; fi
if [[ "$CALLED" != *"build"* ]]; then pass "ARG after a setup: no docker build ran"
else fail "ARG after a setup: docker build ran"; echo "$CALLED"; fi

# --- no pin: refused ----------------------------------------------------------------------------
run_build no-pin 'FROM nawaman/codingbooth:base-latest
ARG APT_SNAPSHOT=
RUN firefox--setup.sh
RUN image-apt-snapshot--setup.sh unpin'
if [[ $RC -ne 0 && "$OUT" == *"setup RUN before image-apt-snapshot--setup.sh pin"* ]]; then pass "no pin: refused"
else fail "no pin: not refused (exit $RC)"; echo "$OUT" | tail -5; fi
[[ "$CALLED" != *"build"* ]] && pass "no pin: no docker build ran" || fail "no pin: docker build ran"

# --- no unpin: refused --------------------------------------------------------------------------
run_build no-unpin 'FROM nawaman/codingbooth:base-latest
ARG APT_SNAPSHOT=
RUN image-apt-snapshot--setup.sh pin
RUN firefox--setup.sh'
if [[ $RC -ne 0 && "$OUT" == *"the last RUN must be image-apt-snapshot--setup.sh unpin"* ]]; then pass "no unpin: refused"
else fail "no unpin: not refused (exit $RC)"; echo "$OUT" | tail -5; fi
[[ "$CALLED" != *"build"* ]] && pass "no unpin: no docker build ran" || fail "no unpin: docker build ran"

# --- the right shape: built, with the snapshot passed in -------------------------------------------
run_build good 'FROM nawaman/codingbooth:base-latest
ARG APT_SNAPSHOT=
RUN image-apt-snapshot--setup.sh pin
RUN firefox--setup.sh
RUN image-apt-snapshot--setup.sh unpin'
if [[ $RC -eq 0 ]]; then pass "pin, setups, unpin: accepted"
else fail "pin, setups, unpin: refused (exit $RC)"; echo "$OUT" | tail -5; fi
if [[ "$CALLED" == *"build"*"--build-arg APT_SNAPSHOT=20261115T000000Z"* ]]; then pass "pin, setups, unpin: docker build gets the snapshot"
else fail "pin, setups, unpin: docker build missing or without the snapshot"; echo "$CALLED"; fi

echo
if (( failures == 0 )); then echo "PASS: test003-docker-build-snapshot-guard"; else echo "FAIL: $failures case(s)"; exit 1; fi
