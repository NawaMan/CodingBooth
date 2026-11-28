#!/usr/bin/env bash
# Copyright 2025-2026 : Nawa Manusitthipol
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.

# Which Ubuntu archive snapshot docker-build.sh builds the images against.
#
# Sourced by build/docker-build.sh, and by tests/setups/test--apt-snapshot-source.sh
# so the choice and its checks are tested without building an image.
#
# First match wins:
#
#   1. CB_APT_SNAPSHOT   — an id, or `today`. The release workflow sets it, once
#                          per release, for every build job (see
#                          .github/workflows/publish-docker-images.yaml), from
#                          apt-snapshot.txt.
#   2. apt-snapshot.txt  — the id pinned and committed when the release was cut
#                          (the release-push skill). A local rebuild of a release
#                          commit then gets the archive that release was actually
#                          built against, not "whatever today is". build/cli-build.sh
#                          stamps the same id into the CLI as a new booth's default.
#   3. today             — only when there is no pin file.
#
# `today` is a week back (UTC, day granularity), as it is for `booth config`: the
# current day can be one the snapshot service has not published yet, depending
# on the timezone and the hour.
#
# The id format and its checks match `booth config --apt-snapshot`
# (cli/src/pkg/boothinit/aptsnapshot). An image is always pinned, so unlike there,
# `none` is refused.

APT_SNAPSHOT_FILE="apt-snapshot.txt"
APT_SNAPSHOT_EARLIEST="20230301T000000Z"   # the first snapshot Ubuntu's service has

# apt_snapshot_check <id>: prints why <id> cannot be used, or nothing when it can.
apt_snapshot_check() {
  local id="$1"
  if [[ ! "$id" =~ ^[0-9]{8}T[0-9]{6}Z$ ]]; then
    echo "\"${id}\" is not a snapshot id — the format is YYYYMMDDTHHMMSSZ in UTC, e.g. 20260601T000000Z"
    return
  fi
  # A real date: GNU date first, then BSD (macOS). Either one reformats the id
  # back to itself only when every field was in range.
  local back
  back="$(date -u -d "${id:0:4}-${id:4:2}-${id:6:2} ${id:9:2}:${id:11:2}:${id:13:2}" +%Y%m%dT%H%M%SZ 2>/dev/null \
       || date -u -j -f %Y%m%dT%H%M%SZ "$id" +%Y%m%dT%H%M%SZ 2>/dev/null)" || true
  if [[ "$back" != "$id" ]]; then
    echo "\"${id}\" is not a real date and time"
    return
  fi
  if [[ "$id" < "$APT_SNAPSHOT_EARLIEST" ]]; then
    echo "\"${id}\" is before ${APT_SNAPSHOT_EARLIEST}, the first snapshot Ubuntu has"
    return
  fi
  if [[ "$id" > "$(date -u +%Y%m%dT%H%M%SZ)" ]]; then
    echo "\"${id}\" is in the future — no snapshot exists for it yet"
  fi
}

# apt_snapshot_today: the id `today` means — the UTC day a week ago. GNU date
# first, then BSD (macOS).
apt_snapshot_today() {
  local day
  day="$(date -u -d '7 days ago' +%Y%m%d 2>/dev/null || date -u -v-7d +%Y%m%d)"
  echo "${day}T000000Z"
}

# resolve_apt_snapshot: sets APT_SNAPSHOT (the id) and APT_SNAPSHOT_FROM (where it
# came from). On a value that cannot be used, prints what is wrong and how to fix
# it to stderr and returns 1.
resolve_apt_snapshot() {
  local today fix problem
  today="$(apt_snapshot_today)"

  if [[ -n "${CB_APT_SNAPSHOT:-}" ]]; then
    APT_SNAPSHOT="$CB_APT_SNAPSHOT"
    APT_SNAPSHOT_FROM="CB_APT_SNAPSHOT"
    fix="Unset CB_APT_SNAPSHOT to use ${APT_SNAPSHOT_FILE}, or set it to a snapshot id (e.g. 20260601T000000Z) or today."
    # tr, not ${APT_SNAPSHOT,,}: that expansion is bash 4, and this file is
    # sourced by docker-build.sh on the developer's own machine, where macOS
    # still ships bash 3.2 — the same reason apt_snapshot_check above carries a
    # BSD date fallback.
    case "$(printf '%s' "$APT_SNAPSHOT" | tr '[:upper:]' '[:lower:]')" in
      today) APT_SNAPSHOT="$today" ;;
      none)
        echo "❌ CB_APT_SNAPSHOT=none: images are always built against a snapshot." >&2
        echo "   ${fix}" >&2
        return 1 ;;
    esac
  elif [[ -s "$APT_SNAPSHOT_FILE" ]]; then
    APT_SNAPSHOT="$(tr -d ' \t\r\n' < "$APT_SNAPSHOT_FILE")"
    APT_SNAPSHOT_FROM="$APT_SNAPSHOT_FILE"
    fix="The release workflow writes ${APT_SNAPSHOT_FILE}; restore it with \`git checkout -- ${APT_SNAPSHOT_FILE}\`, or override it with CB_APT_SNAPSHOT=<id|today>."
  else
    APT_SNAPSHOT="$today"
    APT_SNAPSHOT_FROM="today"
    return 0
  fi

  problem="$(apt_snapshot_check "$APT_SNAPSHOT")"
  if [[ -n "$problem" ]]; then
    echo "❌ ${APT_SNAPSHOT_FROM}: ${problem}" >&2
    echo "   ${fix}" >&2
    return 1
  fi
}

# apt_snapshot_dockerfile_check <Dockerfile>: prints one line per problem, or
# nothing when the Dockerfile keeps every setup on the image's snapshot. In each
# stage (a FROM starts one):
#   - every RUN comes after `ARG APT_SNAPSHOT`: an ARG reaches only the RUNs after
#     it, so a setup above it installs from Ubuntu's live archive;
#   - every RUN of a setup (`*--setup.sh`, `apt--install.sh`) comes after
#     `RUN image-apt-snapshot--setup.sh pin`: many setups call apt-get themselves,
#     which ignores APT_SNAPSHOT unless apt's config pins it;
#   - the last RUN is `RUN image-apt-snapshot--setup.sh unpin`, so a booth built
#     FROM the image is not frozen to a snapshot it never asked for.
# Without these, 0.83.0's desktop-xfce held packages newer than its own snapshot,
# and a booth's pinned `install apt` could not resolve against them (libxi-dev
# wanted libxi6 2:1.8.2-2, the image had 2:1.8.2-2ubuntu0.26.04.1). A stage with
# no setup RUN needs neither pin nor unpin.
apt_snapshot_dockerfile_check() {
  awk -v f="$1" '
    function end_stage() {
      if (setups && last != "unpin")
        printf "%s:%d: the last RUN must be image-apt-snapshot--setup.sh unpin\n", f, lastline
    }
    /^[[:space:]]*FROM[[:space:]]/ { end_stage(); declared = 0; pinned = 0; setups = 0; last = ""; next }
    /^[[:space:]]*ARG[[:space:]]+APT_SNAPSHOT/ { declared = 1; next }
    /^[[:space:]]*RUN[[:space:]]/ {
      lastline = NR
      if (!declared) printf "%s:%d: RUN before ARG APT_SNAPSHOT=\n", f, NR
      if ($0 ~ /image-apt-snapshot--setup\.sh[[:space:]]+pin/)        { pinned = 1; last = "pin"; next }
      if ($0 ~ /image-apt-snapshot--setup\.sh[[:space:]]+unpin/)      { last = "unpin"; next }
      last = "other"
      if ($0 ~ /--setup\.sh|apt--install\.sh/) {
        setups = 1
        if (!pinned) printf "%s:%d: setup RUN before image-apt-snapshot--setup.sh pin\n", f, NR
      }
    }
    END { end_stage() }
  ' "$1"
}
