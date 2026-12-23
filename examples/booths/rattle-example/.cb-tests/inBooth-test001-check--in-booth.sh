#!/bin/bash
echo "=== Every proof in antt/src checks ==="
cd "$(dirname "$0")/.."
out="$(just check 2>&1)" || { echo "  ✗ just check failed:"; echo "$out" | tail -30; exit 1; }
echo "$out" | grep -q "11 declaration(s) admitted, 0 not" || { echo "  ✗ unexpected count:"; echo "$out" | tail -10; exit 1; }
echo "  ✓ 11 declarations admitted: reverse-reverse, Bag's sum, total, ..."
