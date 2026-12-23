#!/bin/bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# Heavy: the AnTT tests (001-003) take seconds, but 004 bootstraps the Rattle compiler into the
# booth-cache-rattle volume on its first run (4-6 hours on 12 cores, 32 GiB of memory; later
# runs find it built). Then the first build checks Rattle's standard library (about 5 minutes),
# and 007 builds Rattle's own verified compiler, exprc (about a minute here). Skipped by a
# default example run; run it with --example rattle-example.

set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$SCRIPT_DIR/../../../.."
source "$REPO_ROOT/tests/booth-bin--source.sh"
BOOTH="$(resolve_booth_bin)"

if "$BOOTH" --port "${CB_PORT:-50871}" -- "./.cb-tests/inBooth--run-all-tests.sh" 2>&1 | tee "$0.out"; then
    echo -e "${GREEN}All tests passed!${NC}"
else
    echo -e "${RED}Some tests failed!${NC}"
    exit 1
fi
