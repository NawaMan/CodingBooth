#!/bin/bash
# Compile an expression with Rattle's verified compiler, exprc, and run what it writes.
# Usage (in the booth): ./compile.sh '1 2 add 7 mul neg'   — or `just compile` from anywhere.
set -euo pipefail
expr="${1:-1 2 add 7 mul neg}"
cd "$(dirname "$0")"
rattle-bootstrap --check
bazel build @rattle//examples/exprc/cli
mkdir -p out
cp /usr/bin/true out/program     # writing over a copy keeps it executable
echo "$expr" | bazel-bin/external/rattle+/examples/exprc/cli/cli > out/program
echo "$expr = $(out/program)"
