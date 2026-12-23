#!/bin/bash
echo "=== Rattle's own verified compiler (exprc) builds, and what it compiles runs ==="
cd "$(dirname "$0")/.."
out="$(just compile '1 2 add 7 mul neg' 2>&1)" || { echo "  ✗ just compile failed:"; echo "$out" | tail -30; exit 1; }
echo "$out" | grep -qx "1 2 add 7 mul neg = -21" || { echo "  ✗ wrong result:"; echo "$out" | tail -20; exit 1; }
out="$(just compile '6 7 mul' 2>&1)" || { echo "  ✗ just compile failed:"; echo "$out" | tail -30; exit 1; }
echo "$out" | grep -qx "6 7 mul = 42" || { echo "  ✗ wrong result:"; echo "$out" | tail -20; exit 1; }
echo "  ✓ exprc compiled '1 2 add 7 mul neg' to an x86 program printing -21, and '6 7 mul' to one printing 42"
