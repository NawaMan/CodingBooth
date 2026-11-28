#!/bin/bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# cb-version: 1.0.0

# image-apt-snapshot--setup.sh pin|unpin
#
# Freezes every apt-get in a catalog image build to the image's snapshot, then
# lifts the freeze before the image ships. Only for the variant Dockerfiles: the
# first setup RUN of a stage is `pin`, the last RUN is `unpin`.
#
# Why a config file and not APT_SNAPSHOT alone: apt--install.sh reads
# APT_SNAPSHOT and passes --snapshot per command, but many setups (xfce, kde,
# firefox, vscode, ...) call apt-get themselves and never saw it. They installed
# from the live archive, so 0.83.0's desktop-xfce held packages newer than the
# snapshot it is labelled with, and a booth's own pinned `install apt` could not
# resolve against them (libxi-dev wanted libxi6 2:1.8.2-2, the image had
# 2:1.8.2-2ubuntu0.26.04.1). `APT::Snapshot` in apt.conf.d applies to every
# apt-get. Launchpad PPAs stay live through base's 50-cb-snapshot-archive-only.
#
# `unpin` removes the file so a booth built FROM the image is not frozen to a
# snapshot it never asked for; a booth pins itself with its own APT_SNAPSHOT.
#
# Same limits as apt--install.sh: nothing to do when APT_SNAPSHOT is empty, and
# only amd64/i386 have snapshots (ports.ubuntu.com, for arm64 and the rest, has
# none), so elsewhere it warns and leaves apt live.

set -euo pipefail

CONF="${CB_IMAGE_APT_SNAPSHOT_CONF:-/etc/apt/apt.conf.d/50-cb-image-snapshot}"   # overridable for tests

case "${1:-}" in
  pin)
    if [ -z "${APT_SNAPSHOT:-}" ]; then
      echo "ℹ️  APT_SNAPSHOT is empty: apt stays on the live archive."
      exit 0
    fi
    ARCH="$(dpkg --print-architecture)"
    case "$ARCH" in
      amd64|i386) ;;
      *)
        echo "⚠️  APT_SNAPSHOT=${APT_SNAPSHOT} not pinned on ${ARCH}: Ubuntu's snapshot service"
        echo "    covers only amd64/i386, so this image resolves against the live archive."
        exit 0
        ;;
    esac
    printf 'APT::Snapshot "%s";\n' "$APT_SNAPSHOT" > "$CONF"
    echo "🧊 apt-get pinned to snapshot ${APT_SNAPSHOT} for the rest of this image build (${CONF})"
    ;;
  unpin)
    rm -f "$CONF"
    echo "🔓 apt snapshot pin removed (${CONF})"
    ;;
  *)
    echo "Usage: $0 pin|unpin" >&2
    exit 2
    ;;
esac
