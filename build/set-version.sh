#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

#
# set-version.sh - Set the project version in version.txt (and, for a release, the docs)
#
# Usage: ./set-version.sh <version>
#   <version> must match  #.#.#  optionally followed by  --rc#
#   (where # is one or more digits), e.g. 0.54.0  or  0.54.0--rc1
#
# The "**Current Version:**" lines of README.md and CODINGBOOTH.md show the last stable release,
# so only a stable version (no --rc) is written there; an --rc version changes version.txt alone.
#
set -euo pipefail

# Resolve repo root from this script's location (build/..) so it works from any CWD.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION_FILE="$ROOT/version.txt"
README_FILE="$ROOT/README.md"
MANUAL_FILE="$ROOT/CODINGBOOTH.md"   # optional: updated alongside README.md when present

VERSION_RE='^[0-9]+\.[0-9]+\.[0-9]+(--rc[0-9]+)?$'

if [ "$#" -ne 1 ]; then
  echo "Usage: $(basename "$0") <version>" >&2
  echo "  e.g. $(basename "$0") 0.54.0" >&2
  echo "       $(basename "$0") 0.54.0--rc1" >&2
  exit 2
fi

VERSION="$1"

if ! [[ "$VERSION" =~ $VERSION_RE ]]; then
  echo "ERROR: invalid version: '$VERSION'" >&2
  echo "  Expected #.#.# optionally followed by --rc# (e.g. 0.54.0 or 0.54.0--rc1)" >&2
  exit 1
fi

for f in "$VERSION_FILE" "$README_FILE"; do
  if [ ! -f "$f" ]; then
    echo "ERROR: not found: $f" >&2
    exit 1
  fi
done

# README.md must carry the "**Current Version:** v..." marker the hook checks.
if ! grep -q '\*\*Current Version:\*\* v' "$README_FILE"; then
  echo "ERROR: '**Current Version:** v...' line not found in $README_FILE" >&2
  exit 1
fi

# version.txt: bare version, trailing newline (matches existing format).
printf '%s\n' "$VERSION" > "$VERSION_FILE"

echo "Version set to $VERSION"
echo "  $VERSION_FILE"

# The docs show the last stable release: leave them alone for an --rc.
if [[ "$VERSION" == *--rc* ]]; then
  echo "  (README.md unchanged: it shows the last stable release)"
  exit 0
fi

# Replace only the version token after the 'v', preserve the rest of the line
# (e.g. the " — [View Changelog](...)" suffix). Write via temp file so it is
# portable across BSD (macOS) and GNU sed.
for f in "$README_FILE" "$MANUAL_FILE"; do
  [ -f "$f" ] || continue
  tmp="$(mktemp)"
  sed "s|\(\*\*Current Version:\*\* v\)[^ ]*|\1${VERSION}|" "$f" > "$tmp"
  cat "$tmp" > "$f" && rm -f "$tmp"
  echo "  $f"
done
