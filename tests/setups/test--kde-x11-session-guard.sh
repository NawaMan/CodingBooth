#!/bin/bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# kde--setup.sh must not build an image without the X11 session: when the first
# package install fails (an apt outage), its fallback install keeps
# plasma-session-x11/kwin-x11, and a missing startplasma-x11 fails the setup.
# 0.86.0's first KDE build hit a snapshot outage, fell back to
# kde-plasma-desktop alone and reported success with no startplasma-x11.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPT_DIR"
source ../common--source.sh

REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
SCRIPT="$REPO_ROOT/variants/base/setups/kde--setup.sh"

STUB=$(mktemp -d)
trap 'rm -rf "$STUB"' EXIT
mkdir -p "$STUB/bin"

# apt-cache show: every package exists. apt-get install: the first install
# (the full package list) fails like an outage; later ones succeed.
cat > "$STUB/bin/apt-cache" << 'EOF'
#!/bin/bash
exit 0
EOF
cat > "$STUB/bin/apt-get" << 'EOF'
#!/bin/bash
echo "STUB_APT $*" >> "$STUB_LOG"
if [[ "$1" == "install" && ! -e "$STUB_LOG.failed" ]]; then
  : > "$STUB_LOG.failed"
  exit 100
fi
exit 0
EOF
# rm: the setup clears /var/lib/apt/lists after installing; never on this host.
cat > "$STUB/bin/rm" << 'EOF'
#!/bin/bash
echo "STUB_RM $*" >> "$STUB_LOG"
EOF
chmod +x "$STUB/bin/apt-cache" "$STUB/bin/apt-get" "$STUB/bin/rm"

run_setup() {
    : > "$STUB/log"; rm -f "$STUB/log.failed"
    PATH="$1" STUB_LOG="$STUB/log" /usr/bin/env EUID=0 bash "$SCRIPT" 2>&1
}

ALL_PASSED=true

# Case 1: no startplasma-x11 after the install -> the setup fails, by name.
out=$(run_setup "$STUB/bin:/bin") && rc=0 || rc=$?
fallback=$(grep -E '^STUB_APT install .*kde-plasma-desktop' "$STUB/log" || true)
if [[ -n "$fallback" && "$fallback" == *plasma-session-x11* && "$fallback" == *kwin-x11* ]]; then
    print_test_result "true" "$0" "1" "the fallback install keeps plasma-session-x11 and kwin-x11"
else
    print_test_result "false" "$0" "1" "the fallback install should keep plasma-session-x11 and kwin-x11"
    echo "  log:"; sed 's/^/    /' "$STUB/log"
    ALL_PASSED=false
fi
if [[ $rc -ne 0 ]] && echo "$out" | grep -q "startplasma-x11 is missing"; then
    print_test_result "true" "$0" "2" "a missing startplasma-x11 fails the setup"
else
    print_test_result "false" "$0" "2" "a missing startplasma-x11 should fail the setup"
    echo "  rc=$rc"; echo "  out:"; echo "$out" | tail -15 | sed 's/^/    /'
    ALL_PASSED=false
fi

# Case 2: startplasma-x11 present -> the guard lets the setup carry on.
printf '#!/bin/bash\nexit 0\n' > "$STUB/bin/startplasma-x11"; chmod +x "$STUB/bin/startplasma-x11"
out=$(run_setup "$STUB/bin:/bin") && rc=0 || rc=$?
if ! echo "$out" | grep -q "startplasma-x11 is missing"; then
    print_test_result "true" "$0" "3" "the guard passes when startplasma-x11 is installed"
else
    print_test_result "false" "$0" "3" "the guard should pass when startplasma-x11 is installed"
    echo "  out:"; echo "$out" | tail -15 | sed 's/^/    /'
    ALL_PASSED=false
fi

if [[ "$ALL_PASSED" == true ]]; then
    echo "✅ All tests passed"
    exit 0
fi
echo "❌ Some tests failed"
exit 1
