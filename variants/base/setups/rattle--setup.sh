#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# cb-version: 0.1.1

# rattle--setup.sh — Prepare a booth for Rattle (anthropics/rattle), Anthropic's verified
# Rust-like language: Bazelisk as `bazel`, gcc and git, plus `rattle-bootstrap`, which fetches
# the source and builds the compiler on request into /opt/rattle (a shared volume).
#
# Nothing is compiled here. Upstream publishes no compiler binary: it comes only from a
# self-hosting bootstrap of 4-6 hours with 32 GiB of memory, which `rattle-bootstrap` runs once
# inside a booth, on the user's request, and every later booth reuses through the volume.
set -Eeuo pipefail
trap 'echo "❌ Error on line $LINENO"; exit 1' ERR

# The commit of anthropics/rattle that rattle-bootstrap checks out by default.
DEFAULT_COMMIT="3237c1496bb7566637d2bacf51c67d8c984d4e56"
# Known-good Bazelisk when the GitHub API is rate-limited.
FALLBACK_BAZELISK="1.31.0"

usage() {
  cat <<USAGE
Usage:
  $0 [--commit <sha>] [--bazelisk-version <X.Y.Z>|latest]

Examples:
  $0                                   # pinned commit ${DEFAULT_COMMIT:0:7}, latest Bazelisk
  $0 --commit 3237c1496bb7566637d2bacf51c67d8c984d4e56

Notes:
- Installs Bazelisk as bazel (Rattle's .bazelversion picks Bazel), gcc, git and rattle-bootstrap.
- The source, the compiler, its Rust toolchain and Bazel's caches live under /opt/rattle,
  which the rattle template mounts as the volume booth-cache-rattle, shared by every booth.
- rattle-bootstrap (run it in the booth) clones the commit and runs Rattle's ./bootstrap.sh:
  4-6 hours on 12 cores, 32 GiB of memory, about 10 GB of disk. Once per volume.
- x86-64 Linux with AVX2 only. On arm64 this setup warns and installs nothing.
- Research preview, not security audited: see https://github.com/anthropics/rattle
USAGE
}

[[ $EUID -eq 0 ]] || { echo "❌ Run as root (sudo)"; exit 1; }

COMMIT="$DEFAULT_COMMIT"
BAZELISK_VERSION="latest"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --commit)           shift; COMMIT="${1:-}"; shift ;;
    --bazelisk-version) shift; BAZELISK_VERSION="${1:-latest}"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "❌ Unknown arg: $1" >&2; usage; exit 2 ;;
  esac
done
[[ -z "$COMMIT" || "$COMMIT" == latest ]] && COMMIT="$DEFAULT_COMMIT"
if ! [[ "$COMMIT" =~ ^[0-9a-f]{40}$ ]]; then
  echo "❌ Not a full commit of anthropics/rattle: '${COMMIT}' (40 hex digits)" >&2
  exit 2
fi

arch="$(dpkg --print-architecture)"   # amd64 or arm64
if [[ "$arch" == "arm64" ]]; then
  cat >&2 <<'WARN'

⚠️  Rattle is not available on arm64 — skipping.

    Rattle compiles to, and runs on, x86-64 Linux only (its proofs end at a model of x86),
    and this booth is being built for arm64 (the default on Apple Silicon). The rest of the
    booth is unaffected.

    What to use instead:
      • lean — Lean 4 with Mathlib, for proofs, on arm64.
      • An x86-64 machine with AVX2 and 32 GiB of memory, for Rattle itself.
WARN
  exit 0
fi

export DEBIAN_FRONTEND=noninteractive
apt-get update
# gcc: Bazel's C toolchain and AnTT's mimalloc; git: the source; util-linux: flock.
apt-get install -y --no-install-recommends build-essential git curl ca-certificates util-linux
rm -rf /var/lib/apt/lists/*

# ---- Bazelisk, as bazel ----
if [[ "$BAZELISK_VERSION" == latest ]]; then
  BAZELISK_VERSION=$(cb-github-api.sh repos/bazelbuild/bazelisk/releases/latest 2>/dev/null \
      | grep -oE '"tag_name"[[:space:]]*:[[:space:]]*"v?[^"]+"' | head -1 \
      | sed -E 's/.*"v?([^"]+)".*/\1/' || true)
  if ! [[ "$BAZELISK_VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "⚠️  Could not resolve the latest Bazelisk (got '${BAZELISK_VERSION:-empty}'); using v${FALLBACK_BAZELISK}." >&2
    BAZELISK_VERSION="$FALLBACK_BAZELISK"
  fi
fi
BAZELISK_VERSION="${BAZELISK_VERSION#v}"
echo "⬇️  Installing Bazelisk v${BAZELISK_VERSION} ..."
curl --connect-timeout 15 --retry 3 -fsSL \
  "https://github.com/bazelbuild/bazelisk/releases/download/v${BAZELISK_VERSION}/bazelisk-linux-amd64" \
  -o /usr/local/bin/bazelisk
chmod 755 /usr/local/bin/bazelisk
ln -sfn bazelisk /usr/local/bin/bazel

# ---- /opt/rattle: the volume's mount point ----
# A new named volume is seeded from the image's folder, mode included, so 1777 lets the
# runtime user (whatever its uid) write there without a recursive chown at every start.
mkdir -p /opt/rattle
chmod 1777 /opt/rattle
mkdir -p /etc/rattle
echo "$COMMIT" > /etc/rattle/commit

# Bazel's download and action caches go in the volume, so a second project (or a recreated
# booth) does not fetch and recheck Rattle's standard library again. Upstream: "Do not share
# AnTT's or Bazel's cache with people or jobs that you do not trust" — this volume is local.
cat > /etc/bazel.bazelrc <<'EOF'
# Written by rattle--setup.sh: keep Bazel's caches in the booth-cache-rattle volume.
common --repository_cache=/opt/rattle/cache/bazel-repository
build --disk_cache=/opt/rattle/cache/bazel-disk
EOF
chmod 644 /etc/bazel.bazelrc
# BAZELISK_HOME (/opt/rattle/cache/bazelisk, so Bazel itself is downloaded once per volume)
# is set by the rattle template's `env` line, for every process and not only login shells.

# ---- rattle-bootstrap ----
cat > /usr/local/bin/rattle-bootstrap <<'EOF'
#!/usr/bin/env bash
# rattle-bootstrap — fetch anthropics/rattle and build its compiler, once, into /opt/rattle.
# Written by rattle--setup.sh.
set -euo pipefail

ROOT=/opt/rattle
SRC=$ROOT/src
WANT=$(cat /etc/rattle/commit)
FORCE=0; FETCH_ONLY=0; FROM=""; CHECK=0

usage() {
  cat <<USAGE
Usage: rattle-bootstrap [--fetch-only] [--force] [--from <compiler>]

  (no flags)        clone anthropics/rattle at ${WANT:0:7} into $SRC, then run its
                    ./bootstrap.sh: 4-6 hours on 12 cores, 32 GiB of memory, ~10 GB of disk.
                    Does nothing when $SRC/rattle/build/rattle already exists.
  --fetch-only      clone (or move to the pinned commit) and install the Rust toolchain; no build.
  --force           build again even if a compiler exists (e.g. after moving to a new commit).
  --from <compiler> rebuild from an existing compiler, as ./bootstrap.sh <compiler> (~45 min).
  --check           exit 0 if the compiler is built; otherwise say how to build it and exit 1.

The log is $ROOT/bootstrap.log. Every booth that mounts the booth-cache-rattle volume
shares the result; only one bootstrap runs at a time.
USAGE
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --force)      FORCE=1; shift ;;
    --fetch-only) FETCH_ONLY=1; shift ;;
    --check)      CHECK=1; shift ;;
    --from)       shift; FROM="$(realpath "${1:?--from needs a compiler}")"; shift ;;
    -h|--help)    usage; exit 0 ;;
    *) echo "❌ Unknown arg: $1" >&2; usage; exit 2 ;;
  esac
done

if (( CHECK )); then
  if [[ -x "$SRC/rattle/build/rattle" ]]; then
    echo "✅ Rattle is built: $SRC/rattle/build/rattle"
    exit 0
  fi
  if flock -n "$ROOT/.bootstrap.lock" true 2>/dev/null || [[ ! -e "$ROOT/.bootstrap.lock" ]]; then
    echo "❌ Rattle is not built yet. Run rattle-bootstrap (or \`just bootstrap\`) once: 4-6 hours, 32 GiB." >&2
  else
    echo "❌ Rattle is still bootstrapping (in this or another booth); see $ROOT/bootstrap.log." >&2
  fi
  exit 1
fi

grep -qw avx2 /proc/cpuinfo || { echo "❌ This CPU has no AVX2, which Rattle requires." >&2; exit 1; }
mem_gib=$(( $(awk '/^MemTotal:/ {print $2}' /proc/meminfo) / 1024 / 1024 ))
if (( mem_gib < 30 )) && (( FETCH_ONLY == 0 )); then
  echo "⚠️  This booth sees ${mem_gib} GiB of memory; Rattle's bootstrap needs 32 GiB." >&2
fi
[[ -w "$ROOT" ]] || { echo "❌ $ROOT is not writable (is the booth-cache-rattle volume mounted?)." >&2; exit 1; }

exec 9> "$ROOT/.bootstrap.lock"
flock -n 9 || { echo "❌ Another booth is bootstrapping Rattle in this volume; wait for it (see $ROOT/bootstrap.log)." >&2; exit 1; }

HAVE=""
if [[ ! -f "$ROOT/.src-checked-out" ]]; then
  # A missing marker means no clone, or one that stopped before its checkout finished.
  echo "⬇️  Cloning anthropics/rattle into $SRC ..."
  rm -rf "$SRC"
  git clone -q --filter=blob:none --no-checkout https://github.com/anthropics/rattle "$SRC"
  git -C "$SRC" -c advice.detachedHead=false checkout -q "$WANT"
  echo "$WANT" > "$ROOT/.src-checked-out"
else
  HAVE=$(git -C "$SRC" rev-parse -q --verify HEAD 2>/dev/null || true)
fi
if [[ -n "$HAVE" && "$HAVE" != "$WANT" ]]; then
  echo "ℹ️  $SRC is at ${HAVE:0:7}; this booth pins ${WANT:0:7}. Moving to it."
  git -C "$SRC" cat-file -e "$WANT^{commit}" 2>/dev/null || git -C "$SRC" fetch -q origin
  git -C "$SRC" -c advice.detachedHead=false checkout -q "$WANT"
  echo "$WANT" > "$ROOT/.src-checked-out"
  FORCE=1
fi

# rustup in the volume. antt's rust-toolchain.toml picks the nightly; the bootstrap
# builds antt for musl.
export RUSTUP_HOME=$ROOT/rustup CARGO_HOME=$ROOT/cargo
export PATH="$CARGO_HOME/bin:$PATH"
if [[ ! -x "$CARGO_HOME/bin/rustup" ]]; then
  echo "⬇️  Installing rustup into $ROOT ..."
  curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs \
    | sh -s -- -y -q --profile minimal --default-toolchain none --no-modify-path
fi
(cd "$SRC/antt" && rustup target add x86_64-unknown-linux-musl)

if (( FETCH_ONLY )); then
  echo "✅ Rattle source at $SRC (${WANT:0:7}) and its Rust toolchain are ready. Run rattle-bootstrap to build."
  exit 0
fi
if [[ -x "$SRC/rattle/build/rattle" && $FORCE -eq 0 && -z "$FROM" ]]; then
  echo "✅ Rattle is already built: $SRC/rattle/build/rattle (use --force to rebuild)."
  exit 0
fi

echo "🔨 Bootstrapping Rattle ${FROM:+from $FROM }— a healthy run can be silent for an hour. Log: $ROOT/bootstrap.log"
start=$(date +%s)
(cd "$SRC/rattle" && ./bootstrap.sh ${FROM:+"$FROM"}) 2>&1 | tee "$ROOT/bootstrap.log"
echo "✅ Rattle built in $(( ($(date +%s) - start) / 60 )) minutes: $SRC/rattle/build/rattle"
EOF
chmod 755 /usr/local/bin/rattle-bootstrap

# ---- rattle: the built compiler, or a pointer to rattle-bootstrap ----
cat > /usr/local/bin/rattle <<'EOF'
#!/usr/bin/env bash
# Written by rattle--setup.sh: runs the compiler that rattle-bootstrap built.
compiler=/opt/rattle/src/rattle/build/rattle
if [[ ! -x "$compiler" ]]; then
  echo "rattle: not built yet. Run rattle-bootstrap (once per booth-cache-rattle volume; 4-6 hours)." >&2
  exit 127
fi
exec "$compiler" "$@"
EOF
chmod 755 /usr/local/bin/rattle

echo "✅ Rattle prerequisites installed (Bazelisk ${BAZELISK_VERSION}, gcc, git); pinned commit ${COMMIT:0:7}."
cat <<'EON'
ℹ️ Ready to use:
- Build the compiler (once per volume, 4-6 h):  rattle-bootstrap
- Prove and run a program:   bazel run //:program     (a MODULE.bazel with
                             local_path_override(module_name = "rattle", path = "/opt/rattle/src/rattle"))
- Skip proofs while iterating:  rattle build --unproved ...
- Learn it:  /opt/rattle/src/rattle/docs/GUIDE.md   (after rattle-bootstrap --fetch-only)
EON
