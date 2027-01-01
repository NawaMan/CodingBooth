#!/bin/bash
echo "=== Testing the Haskell notebook kernel ==="
cd "$(dirname "$0")/.."
# The kernel's GHC is catalog data: read it from the setup that installed the kernel.
kernel_ghc="$(sed -n 's/^KERNEL_GHC_VERSION="\(.*\)"$/\1/p' "$(command -v haskell-nb-kernel--setup.sh)")"
[[ -n "$kernel_ghc" ]] || { echo "cannot read KERNEL_GHC_VERSION from haskell-nb-kernel--setup.sh" >&2; exit 1; }
KERNEL_GHC="$kernel_ghc" python - <<'PY'
import os, nbformat, nbclient
nb = nbformat.read("Haskell-Tour.ipynb", as_version=4)
nbclient.NotebookClient(nb, kernel_name="haskell", timeout=300).execute()
text = "\n".join(str(o.get("data", {}).get("text/plain", o.get("text", ""))) for c in nb.cells if c.cell_type == "code" for o in c.outputs)
for want in ["15511210043330985984000000", '("the",3)', '("cat",11)', os.environ["KERNEL_GHC"]]:
    assert want in text, f"missing {want!r} in notebook output:\n{text}"
print("notebook OK")
PY
