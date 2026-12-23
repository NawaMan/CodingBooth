#!/bin/bash
echo "=== A false contract does not build ==="
cd "$(dirname "$0")/.."
bad="$(mktemp -d)/bad"
mkdir -p "$bad"
cp -r MODULE.bazel .bazelrc .bazelversion BUILD.bazel src specs proofs "$bad/"
# False: max(3, 7) is 7, not x = 3. The proof in proofs/Lib.antt can't close it.
sed -i 's/ensures { result ≡ specs.larger x y }/ensures { result ≡ x }/' "$bad/src/main.rt"
grep -q 'ensures { result ≡ x }' "$bad/src/main.rt" || { echo "  ✗ could not plant the false contract"; exit 1; }
if out="$(cd "$bad" && bazel build //:largest 2>&1)"; then
    echo "  ✗ a false contract was proved:"; echo "$out" | tail -20; exit 1
fi
echo "$out" | grep -qi "error" || { echo "  ✗ failed without an error:"; echo "$out" | tail -20; exit 1; }
echo "  ✓ 'result ≡ x' for max is rejected"
