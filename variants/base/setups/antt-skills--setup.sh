#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# cb-version: 0.1.0

# antt-skills--setup.sh — Give Claude Code the upstream AnTT agent skill, from the AnTT that
# antt--setup.sh installed (/opt/antt-current/skills/antt).
set -Eeuo pipefail
trap 'echo "❌ Error on line $LINENO"; exit 1' ERR

usage() {
  cat <<USAGE
Usage:
  $0

Notes:
- Run after antt--setup.sh. Copies its skills/antt to /etc/cb-home/.claude/skills/antt, which
  booth-entry copies into ~/.claude/skills/antt on every start (so it follows the image's AnTT).
- The skill names files relative to the AnTT folder, "ANTT"; a short section at its end says
  that, in a booth, ANTT is /opt/antt-current.
- Other agents read it from /opt/antt-current/skills/antt/SKILL.md.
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
  echo "⚠️  AnTT is not available on arm64 (see antt--setup.sh), so there is no skill to add — skipping." >&2
  exit 0
fi

SRC=/opt/antt-current/skills/antt
if [[ ! -f "$SRC/SKILL.md" ]]; then
  echo "❌ $SRC/SKILL.md not found: run antt--setup.sh first (select the antt template)." >&2
  exit 1
fi

DEST=/etc/cb-home/.claude/skills/antt
rm -rf "$DEST"
mkdir -p "$DEST"
cp -r "$SRC/." "$DEST/"
cat >> "$DEST/SKILL.md" <<'NOTE'

## In this CodingBooth booth

`ANTT` is `/opt/antt-current`: the standard library is `/opt/antt-current/lib` and the docs are
`/opt/antt-current/docs` (start with `primer.md`). `antt` and `antt-core` are on `PATH`, already
built, so skip the `cargo build` step. A project mounts the library by its absolute path:
`{"name": "demo", "mounts": {"std": "/opt/antt-current/lib", "native": "/opt/antt-current/lib/native"}, "native-extensions": ["nat"]}`.
NOTE
chmod -R a+rX /etc/cb-home/.claude

echo "✅ AnTT skill staged at ${DEST}; it appears as ~/.claude/skills/antt when the booth starts."
cat <<'EON'
ℹ️ Ready to use:
- In Claude Code:   /antt   (or just ask it to prove something in a .antt file)
- Read it:          /opt/antt-current/skills/antt/SKILL.md
EON
