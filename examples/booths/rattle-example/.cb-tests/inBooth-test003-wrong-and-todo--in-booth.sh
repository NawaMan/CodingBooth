#!/bin/bash
echo "=== A false statement is refused; a hole shows its goal ==="
cd "$(dirname "$0")/.."
if out="$(just wrong 2>&1)"; then
    echo "  ✗ 2 + 2 ≡ 5 was accepted:"; echo "$out" | tail -10; exit 1
fi
echo "$out" | grep -q "TypeMismatch" || { echo "  ✗ refused without a TypeMismatch:"; echo "$out" | tail -10; exit 1; }
out="$(just todo 2>&1)" || { echo "  ✗ just todo failed:"; echo "$out" | tail -10; exit 1; }
echo "$out" | grep -q "goal ?step" || { echo "  ✗ no goal for ?step:"; echo "$out" | tail -10; exit 1; }
echo "$out" | grep -qF "succ (add n 0) ≡ succ n" || { echo "  ✗ unexpected goal:"; echo "$out" | tail -10; exit 1; }
echo "  ✓ 2 + 2 ≡ 5 refused; ?step's goal is succ (add n 0) ≡ succ n"
