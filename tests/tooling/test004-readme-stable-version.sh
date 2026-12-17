#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# README.md's "**Current Version:**" line shows the last STABLE release, while version.txt carries
# the version in development (--rcN, or a worktree's --<name>); CODINGBOOTH.md's line follows
# README's. Covers the two pieces that keep that rule: .githooks/pre-commit and
# build/set-version.sh. Throwaway git repos; no Docker.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$SCRIPT_DIR/../.."
HOOK="$REPO/.githooks/pre-commit"

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

failures=0
pass() { echo "✅ $1"; }
fail() { echo "❌ $1"; failures=$((failures + 1)); }
check() { # check <name> <expected> <actual>
  if [[ "$2" == "$3" ]]; then pass "$1"; else fail "$1"; echo "   expected: $2"; echo "   actual:   $3"; fi
}

readme_version() { sed -n 's/.*\*\*Current Version:\*\* v\([^ ]*\).*/\1/p' README.md; }

# --- pre-commit hook: stage <version.txt> <README version>, expect accept|reject.
mkdir -p "$TMP/hook" && cd "$TMP/hook"
git init -q -b main
hook_case() { # hook_case <expect> <version.txt> <readme version>
  printf '%s\n' "$2" > version.txt
  printf '# X\n\n**Current Version:** v%s — [View Changelog](docs/CHANGELOG.md)\n' "$3" > README.md
  git add version.txt README.md
  local got=reject
  if "$HOOK" >/dev/null 2>&1; then got=accept; fi
  check "hook: version.txt $2, README $3 → $1" "$1" "$got"
}
hook_case accept 0.85.0                 0.85.0
hook_case reject 0.85.0                 0.84.0
hook_case accept 0.86.0--rc1            0.85.0
hook_case accept 0.86.0--rc2            0.84.0
hook_case accept 0.86.0--my-session     0.85.0
hook_case accept 0.85.0--my-session     0.85.0
hook_case reject 0.86.0--rc1            0.86.0--rc1
hook_case reject 0.86.0--my-session     0.86.0--my-session
hook_case reject 0.86.0--rc1            0.87.0
hook_case reject 0.86.0--rc1            1.0.0
hook_case accept 1.0.0--rc1             0.99.12

# CODINGBOOTH.md must agree with README.md.
printf '0.86.0--rc1\n' > version.txt
printf '# X\n\n**Current Version:** v0.85.0\n' > README.md
printf '# M\n\n**Current Version:** v0.50.0--rc1 — [View Changelog](docs/CHANGELOG.md)\n' > CODINGBOOTH.md
git add -A
if "$HOOK" >/dev/null 2>&1; then fail "hook: stale CODINGBOOTH.md is rejected"; else pass "hook: stale CODINGBOOTH.md is rejected"; fi
sed -i 's/v0\.50\.0--rc1/v0.85.0/' CODINGBOOTH.md && git add -A
if "$HOOK" >/dev/null 2>&1; then pass "hook: matching CODINGBOOTH.md is accepted"; else fail "hook: matching CODINGBOOTH.md is accepted"; fi

# Not staged → not checked.
git commit -qm init --no-verify
printf '9.9.9--rc1\n' > version.txt
printf '# X\n\n**Current Version:** v9.9.9--rc1\n' > README.md
echo other > other.txt && git add other.txt
if "$HOOK" >/dev/null 2>&1; then pass "hook: ignores commits that stage neither file"
else fail "hook: ignores commits that stage neither file"; fi

# --- set-version.sh: a release writes both files; an --rc writes version.txt alone.
mkdir -p "$TMP/sv/build" && cd "$TMP/sv"
cp "$REPO/build/set-version.sh" build/
printf '0.85.0--rc1\n' > version.txt
printf '# X\n\n**Current Version:** v0.84.0 — [View Changelog](docs/CHANGELOG.md)\n' > README.md
printf '# M\n\n**Current Version:** v0.84.0 — [View Changelog](docs/CHANGELOG.md)\n' > CODINGBOOTH.md
manual_version() { sed -n 's/.*\*\*Current Version:\*\* v\([^ ]*\).*/\1/p' CODINGBOOTH.md; }

./build/set-version.sh 0.85.0 >/dev/null
check "set-version release: version.txt" "0.85.0" "$(cat version.txt)"
check "set-version release: README"      "0.85.0" "$(readme_version)"
check "set-version release: line suffix kept" "1" "$(grep -c 'View Changelog' README.md)"
check "set-version release: CODINGBOOTH.md" "0.85.0" "$(manual_version)"

./build/set-version.sh 0.86.0--rc1 >/dev/null
check "set-version rc: version.txt"      "0.86.0--rc1" "$(cat version.txt)"
check "set-version rc: README unchanged" "0.85.0"      "$(readme_version)"
check "set-version rc: CODINGBOOTH.md unchanged" "0.85.0" "$(manual_version)"

echo
if [[ $failures -eq 0 ]]; then echo "All readme-stable-version checks passed"; else echo "$failures check(s) failed"; exit 1; fi
