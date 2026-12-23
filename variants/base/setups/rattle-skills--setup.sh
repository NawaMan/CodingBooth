#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# cb-version: 0.1.0

# rattle-skills--setup.sh — Give Claude Code the upstream rattle and antt agent skills, from the
# commit of anthropics/rattle that rattle--setup.sh pinned (/etc/rattle/commit).
set -Eeuo pipefail
trap 'echo "❌ Error on line $LINENO"; exit 1' ERR

usage() {
  cat <<USAGE
Usage:
  $0

Notes:
- Run after rattle--setup.sh. Fetches skills/ of anthropics/rattle at its pinned commit and
  stages skills/rattle and skills/antt at /etc/cb-home/.claude/skills/, which booth-entry copies
  into ~/.claude/skills/ on every start. An antt skill that antt-skills--setup.sh staged is kept.
- The skills name files from the root of Rattle's repository; a short section at the end of
  each says that, in a booth, that root is /opt/rattle/src (cloned by rattle-bootstrap).
USAGE
}

[[ $EUID -eq 0 ]] || { echo "❌ Run as root (sudo)"; exit 1; }
case "${1:-}" in
  "") ;;
  -h|--help) usage; exit 0 ;;
  *) echo "❌ Unknown arg: $1" >&2; usage; exit 2 ;;
esac

arch="$(dpkg --print-architecture)"   # amd64 or arm64
if [[ "$arch" == "arm64" ]]; then
  echo "⚠️  Rattle is not available on arm64 (see rattle--setup.sh), so there are no skills to add — skipping." >&2
  exit 0
fi

[[ -r /etc/rattle/commit ]] || { echo "❌ /etc/rattle/commit not found: run rattle--setup.sh first (select the rattle template)." >&2; exit 1; }
COMMIT=$(cat /etc/rattle/commit)

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
echo "⬇️  Fetching skills/ of anthropics/rattle at ${COMMIT:0:7} ..."
git -C "$TMP" init -q src
git -C "$TMP/src" remote add origin https://github.com/anthropics/rattle
git -C "$TMP/src" sparse-checkout set --no-cone '/skills/'
git -C "$TMP/src" fetch -q --depth 1 --filter=blob:none origin "$COMMIT"
git -C "$TMP/src" -c advice.detachedHead=false checkout -q FETCH_HEAD
[[ -f "$TMP/src/skills/rattle/SKILL.md" ]] || { echo "❌ ${COMMIT:0:7} has no skills/rattle/SKILL.md" >&2; exit 1; }

NOTE='
## In this CodingBooth booth

The root of Rattle'"'"'s repository is `/opt/rattle/src` (`/opt/rattle/src/rattle` and
`/opt/rattle/src/antt`), cloned by `rattle-bootstrap`, which also builds the compiler at
`/opt/rattle/src/rattle/build/rattle` (`rattle` on `PATH` runs it). If that folder is missing,
ask the user to run `rattle-bootstrap` (4-6 hours, once): do not start it yourself. A Bazel module
of your own points at the `rattle/` folder:
`local_path_override(module_name = "rattle", path = "/opt/rattle/src/rattle")`.'

SKILLS=/etc/cb-home/.claude/skills
mkdir -p "$SKILLS"
rm -rf "$SKILLS/rattle"
cp -r "$TMP/src/skills/rattle" "$SKILLS/rattle"
printf '%s\n' "$NOTE" >> "$SKILLS/rattle/SKILL.md"
if [[ -f "$SKILLS/antt/SKILL.md" ]]; then
  echo "ℹ️  Keeping the antt skill that antt-skills--setup.sh staged."
else
  cp -r "$TMP/src/skills/antt" "$SKILLS/antt"
  printf '%s\n' "$NOTE" >> "$SKILLS/antt/SKILL.md"
fi
chmod -R a+rX /etc/cb-home/.claude

echo "✅ rattle and antt skills staged at ${SKILLS}; they appear in ~/.claude/skills when the booth starts."
cat <<'EON'
ℹ️ Ready to use:
- In Claude Code:   /rattle  or  /antt   (or just ask it to prove a contract)
- Read them:        ~/.claude/skills/rattle/SKILL.md
EON
