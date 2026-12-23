#!/bin/bash
echo "=== Rattle compiler is built (bootstrapped once per booth-cache-rattle volume) ==="
set -o pipefail
# A no-op when the volume already holds a compiler.
rattle-bootstrap || { echo "  ✗ rattle-bootstrap failed (log: /opt/rattle/bootstrap.log)"; exit 1; }
out="$(rattle --help 2>&1 | head -5)"
[[ -x /opt/rattle/src/rattle/build/rattle ]] || { echo "  ✗ no compiler at /opt/rattle/src/rattle/build/rattle"; exit 1; }
echo "  ✓ rattle runs: $(head -1 <<< "$out")"
