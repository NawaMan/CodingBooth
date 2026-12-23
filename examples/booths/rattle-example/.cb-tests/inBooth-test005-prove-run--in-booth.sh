#!/bin/bash
echo "=== The contract of max is proved, and the program runs ==="
cd "$(dirname "$0")/.."
out="$(just run 2>&1)" || { echo "  ✗ just run failed:"; echo "$out" | tail -40; exit 1; }
echo "$out" | grep -qx "max(3, 7) = 7"     || { echo "  ✗ wrong output:"; echo "$out" | tail -20; exit 1; }
echo "$out" | grep -qx "max(200, 9) = 200" || { echo "  ✗ wrong output:"; echo "$out" | tail -20; exit 1; }
echo "  ✓ proved, built and ran: max(3, 7) = 7, max(200, 9) = 200"
