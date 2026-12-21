#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# cb-version: 0.1.0

# antt--setup.sh — Install AnTT, the proof assistant of Anthropic's Rattle (anthropics/rattle),
# prebuilt from NawaMan/CodingBoothPrebuilt.
set -Eeuo pipefail
trap 'echo "❌ Error on line $LINENO"; exit 1' ERR

# The commit of anthropics/rattle this setup installs by default, as <commit date>-<short commit>.
DEFAULT_VERSION="2026.12.17-3237c14"

usage() {
  cat <<USAGE
Usage:
  $0 [--version <YYYY.MM.DD-commit>]

Examples:
  $0                                  # install AnTT at the pinned commit (${DEFAULT_VERSION})
  $0 --version 2026.12.17-3237c14     # name a commit of anthropics/rattle, as <commit date>-<short commit>

Notes:
- Upstream publishes no releases or tags, so a version names a commit of anthropics/rattle.
- Installs antt and antt-core, the standard library (lib/), the docs (primer and references),
  the editor grammars and the upstream agent skill to /opt/antt/antt-<version>, linked at
  /opt/antt-current. A project names the library in its antt-project.json:
    {"name": "demo", "mounts": {"std": "/opt/antt-current/lib"}}
- x86-64 only, as upstream tests it. On arm64 this setup warns and installs nothing.
- Prebuilt only: a version with no published archive fails, and nothing is compiled.
  Request it in NawaMan/CodingBoothPrebuilt's Actions (tools=antt, versions=<version>).
- Research preview, not security audited: see https://github.com/anthropics/rattle
USAGE
}

[[ $EUID -eq 0 ]] || { echo "❌ Run as root (sudo)"; exit 1; }

VERSION="$DEFAULT_VERSION"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --version) shift; VERSION="${1:-}"; [[ -z "$VERSION" || "$VERSION" == latest ]] && VERSION="$DEFAULT_VERSION"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "❌ Unknown arg: $1" >&2; usage; exit 2 ;;
  esac
done

if ! [[ "$VERSION" =~ ^[0-9]{4}\.[0-9]{2}\.[0-9]{2}-[0-9a-f]{7}$ ]]; then
  echo "❌ Not an AnTT version: '${VERSION}' (expected <commit date>-<short commit>, e.g. ${DEFAULT_VERSION})" >&2
  exit 2
fi

arch="$(dpkg --print-architecture)"   # amd64 or arm64
if [[ "$arch" == "arm64" ]]; then
  cat >&2 <<'WARN'

⚠️  AnTT is not available on arm64 — skipping.

    AnTT has been tested on x86-64 Linux only, and Rattle, the language it serves, runs on
    x86-64 alone, so CodingBoothPrebuilt builds no arm64 archive. This booth is being built
    for arm64 (the default on Apple Silicon). The rest of the booth is unaffected.

    What to use instead:
      • lean — Lean 4 with Mathlib, which builds for arm64.
      • Build the booth for amd64 (docker's --platform linux/amd64; slow under emulation).
WARN
  exit 0
fi

SETUP_LIBS_DIR="${SETUP_LIBS_DIR:-/opt/codingbooth/setups/libs}"
if [ ! -r "${SETUP_LIBS_DIR}/prebuilt-source.sh" ]; then
  SETUP_LIBS_DIR="$(dirname "$0")/libs"
fi
source "${SETUP_LIBS_DIR}/prebuilt-source.sh"

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y --no-install-recommends curl ca-certificates tar
rm -rf /var/lib/apt/lists/*

TARGET_DIR="/opt/antt/antt-${VERSION}"
LINK_DIR="/opt/antt-current"

rm -rf "$TARGET_DIR"
if ! cb_prebuilt_install antt "$VERSION" native "$TARGET_DIR"; then
  echo "❌ No prebuilt AnTT ${VERSION} for this Ubuntu and CPU; this setup never compiles it." >&2
  echo "   Request tools=antt, versions=${VERSION} in NawaMan/CodingBoothPrebuilt Actions." >&2
  exit 1
fi
chmod -R a+rX "$TARGET_DIR"
ln -sfn "$TARGET_DIR" "$LINK_DIR"
ln -sfn "$LINK_DIR/bin/antt"      /usr/local/bin/antt
ln -sfn "$LINK_DIR/bin/antt-core" /usr/local/bin/antt-core

echo "✅ AnTT ${VERSION} installed at ${TARGET_DIR} (linked at ${LINK_DIR})."

cat <<'EON'
ℹ️ Ready to use:
- A project:        antt-project.json  {"name": "demo", "mounts": {"std": "/opt/antt-current/lib"}}
                    and src/Lib.antt, its root module
- While working:    antt check --allow-holes src/Lib.antt
- To finish:        antt check src            (exit 0: no hole and no error left)
- Recheck a proof:  ANTT_CACHE_DIR=$(mktemp -d) antt check src && antt-core --show NAME $ANTT_CACHE_DIR
- Learn it:         /opt/antt-current/docs/primer.md   |   language server: antt lsp
EON
