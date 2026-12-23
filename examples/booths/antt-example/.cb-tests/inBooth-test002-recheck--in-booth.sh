#!/bin/bash
echo "=== antt-core rechecks them, with no axioms ==="
cd "$(dirname "$0")/.."
out="$(just recheck 2>&1)" || { echo "  ✗ just recheck failed:"; echo "$out" | tail -30; exit 1; }
echo "$out" | grep -qx "passed" || { echo "  ✗ antt-core did not pass:"; echo "$out" | tail -10; exit 1; }
show="$(just show example.Lists.reverse-reverse 2>&1)" || { echo "  ✗ just show failed:"; echo "$show" | tail -20; exit 1; }
echo "$show" | grep -q "axioms: none" || { echo "  ✗ reverse-reverse rests on an axiom:"; echo "$show" | tail -10; exit 1; }
echo "  ✓ antt-core passed; reverse-reverse rests on no axiom"
