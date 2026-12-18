#!/bin/bash
set -euo pipefail
echo "=== Testing the OCaml toolchain ==="
# The version the booth pins (.booth/Boothfile), so a pin bump needs no edit here.
want=$(sed -nE 's/^arg OCAML_VERSION=([0-9.]+).*/\1/p' "$(dirname "$0")/../.booth/Boothfile")
[[ -n "$want" ]] && ocaml -version | grep -qF "$want"
dune --version
utop -version
ocamlformat --version
opam switch show | grep -qx booth
