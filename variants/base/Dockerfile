# syntax=docker/dockerfile:1.7

# Dockerfile for CodingBooth container (the base)
ARG UBUNTU_VERSION=26.04
FROM ubuntu:${UBUNTU_VERSION}

ENV DEBIAN_FRONTEND=noninteractive
ARG LOCALE=en_US.UTF-8

# Reproducibility: same mechanism as apt--install.sh (see that script for the
# arch caveat — snapshot.ubuntu.com covers amd64/i386 only). Unlike downstream
# setups, this can't just call apt--install.sh: it runs before /opt/codingbooth/
# is copied in, so the snapshot pin is inlined for these two base install steps.
ARG APT_SNAPSHOT=

# Every apt-get update and apt-get install below runs inside a retry loop. Plain
# `apt-get update` treats an index it could not fetch as a warning and exits 0, so
# a snapshot.ubuntu.com 503 surfaced one command later as "Unable to locate
# package curl", with nothing left to retry — hence APT::Update::Error-Mode=any.
# Installs get Acquire::Retries=5 (apt's per-file retry, default 3, with backoff)
# and the same loop: a .deb that keeps 503ing fails the install, and the next
# attempt fetches only what is still missing, since the downloaded archives stay
# in /var/cache/apt/archives until the step cleans up. The loop is for outages
# that outlast apt's own retries — snapshot.ubuntu.com has been seen 502/503ing
# for 10-15 minutes at a stretch — so it makes 8 attempts, waiting 30s, 60s, …
# 210s between them (about 14 minutes in all). apt--install.sh uses the same
# window (CB_APT_RETRY_ATTEMPTS / CB_APT_RETRY_DELAY), so a setup step outlasts
# the same outage this image's own steps do. apt has no overall
# time limit, and a desktop-kde build once hung in apt-get update for hours with
# every connection closed, so each attempt also runs under `timeout`: 10 minutes
# for update, 30 for install (a slow but healthy snapshot service took 15 for
# this image's essentials). A killed install can leave packages half-configured,
# so a failed attempt runs `dpkg --configure -a` before the next one. These
# options are passed per command, not set in apt.conf.d, so the setups and
# booths built on this image keep apt's usual behaviour.

# The snapshot this image's packages come from, kept for apt--install.sh: a
# Boothfile pinning an older one cannot always install on top of these packages,
# and the script says so, with the fix. A different name from APT_SNAPSHOT on
# purpose — that one, as an ENV, would freeze every booth's apt installs.
ENV CB_IMAGE_APT_SNAPSHOT=${APT_SNAPSHOT}

# Safer default shell
SHELL ["/bin/bash","-o","pipefail","-lc"]

# Force apt onto IPv4. ports.ubuntu.com (the arm64/ports mirror) publishes AAAA
# records; on build hosts without a working IPv6 route — common for the emulated
# arm64 leg under QEMU — apt prefers IPv6, stalls, and every package fails to
# fetch. This drop-in is inherited by all downstream setups and variants.
RUN echo 'Acquire::ForceIPv4 "true";' > /etc/apt/apt.conf.d/99-force-ipv4

# An apt snapshot pin freezes Ubuntu's archive only: a Launchpad PPA's snapshot may
# not carry the release yet on the pinned day, which fails the whole update. This
# keeps a plain `apt-get --snapshot` in a booth in line with apt--install.sh, which
# passes the same thing per command (so images built before this get it too).
RUN printf '#clear Acquire::Snapshots::URI::Host::ppa.launchpad.net;\n#clear Acquire::Snapshots::URI::Host::ppa.launchpadcontent.net;\n' \
      > /etc/apt/apt.conf.d/50-cb-snapshot-archive-only


# Setup logs -- setup scripts can use this and user can bind this to host and check the logs.
RUN touch /tmp/setup.log \
  ; chmod 777 /tmp/setup.log

# Startup logs -- startup scripts can use this and user can bind this to host and check the logs.
RUN touch /tmp/startups.log \
  ; chmod 777 /tmp/startups.log


# Update base OS, install packages, generate locale
# NOTE: we intentionally DO NOT install python3-pip (it can pull in an old setuptools)

# ubuntu:26.04 (like 24.04) ships with no CA trust store at all, and Ubuntu's snapshot
# service is HTTPS-only — so a pinned apt-get here can't yet verify
# snapshot.ubuntu.com's certificate to install the very package that would let
# it. Bootstrap ca-certificates first, unpinned, off the plain (HTTP-capable)
# archive; every apt-get from here on can use APT_SNAPSHOT. Left unpinned on
# purpose even once that's possible: a snapshotted root CA bundle is a stale
# root CA bundle, and freshness is the point of this particular package.
RUN set -euo pipefail \
  ; for attempt in 1 2 3 4 5 6 7 8; do \
      timeout --kill-after=30 600 apt-get update -o APT::Update::Error-Mode=any && break \
    ; [ "$attempt" -lt 8 ] || exit 1 \
    ; echo "⚠️  apt-get update failed (attempt $attempt of 8); retrying in $((attempt * 30))s" \
    ; sleep $((attempt * 30)) \
    ; done \
  ; for attempt in 1 2 3 4 5 6 7 8; do \
      timeout --kill-after=30 1800 apt-get install -y --no-install-recommends -o Acquire::Retries=5 ca-certificates && break \
    ; dpkg --configure -a || true \
    ; [ "$attempt" -lt 8 ] || exit 1 \
    ; echo "⚠️  apt-get install failed (attempt $attempt of 8); retrying in $((attempt * 30))s" \
    ; sleep $((attempt * 30)) \
    ; done \
  ; rm -rf /var/lib/apt/lists/*

# Essential system setup
RUN set -euo pipefail \
  ; SNAPSHOT_ARGS=() \
  ; if [ -n "${APT_SNAPSHOT:-}" ]; then \
      case "$(dpkg --print-architecture)" in \
        amd64|i386) SNAPSHOT_ARGS=(--snapshot "${APT_SNAPSHOT}") ;; \
        *) echo "⚠️  APT_SNAPSHOT=${APT_SNAPSHOT} ignored on $(dpkg --print-architecture): no ports.ubuntu.com snapshots" ;; \
      esac \
    fi \
  ; for attempt in 1 2 3 4 5 6 7 8; do \
      timeout --kill-after=30 600 apt-get update -o APT::Update::Error-Mode=any "${SNAPSHOT_ARGS[@]}" && break \
    ; [ "$attempt" -lt 8 ] || exit 1 \
    ; echo "⚠️  apt-get update failed (attempt $attempt of 8); retrying in $((attempt * 30))s" \
    ; sleep $((attempt * 30)) \
    ; done \
  ; PACKAGES=( \
      bash                   \
      curl                   \
      debian-archive-keyring \
      file                   \
      gettext-base           \
      git                    \
      gnupg                  \
      less                   \
      locales                \
      sudo                   \
      tar                    \
      tini                   \
      tzdata                 \
      ttyd                   \
      unzip                  \
      wget                   \
      xz-utils               \
      zip                    \
    ) \
  ; for attempt in 1 2 3 4 5 6 7 8; do \
      timeout --kill-after=30 1800 apt-get install -y --no-install-recommends -o Acquire::Retries=5 "${SNAPSHOT_ARGS[@]}" "${PACKAGES[@]}" && break \
    ; dpkg --configure -a || true \
    ; [ "$attempt" -lt 8 ] || exit 1 \
    ; echo "⚠️  apt-get install failed (attempt $attempt of 8); retrying in $((attempt * 30))s" \
    ; sleep $((attempt * 30)) \
    ; done \
  ; rm -rf /var/lib/apt/lists/*      \
  ; rm -rf /var/cache/apt/archives/* \
  ; rm -rf /var/cache/apt/archives/partial/*


# Optional + niceties
RUN set -euo pipefail \
  ; SNAPSHOT_ARGS=() \
  ; if [ -n "${APT_SNAPSHOT:-}" ]; then \
      case "$(dpkg --print-architecture)" in \
        amd64|i386) SNAPSHOT_ARGS=(--snapshot "${APT_SNAPSHOT}") ;; \
        *) echo "⚠️  APT_SNAPSHOT=${APT_SNAPSHOT} ignored on $(dpkg --print-architecture): no ports.ubuntu.com snapshots" ;; \
      esac \
    fi \
  ; for attempt in 1 2 3 4 5 6 7 8; do \
      timeout --kill-after=30 600 apt-get update -o APT::Update::Error-Mode=any "${SNAPSHOT_ARGS[@]}" && break \
    ; [ "$attempt" -lt 8 ] || exit 1 \
    ; echo "⚠️  apt-get update failed (attempt $attempt of 8); retrying in $((attempt * 30))s" \
    ; sleep $((attempt * 30)) \
    ; done \
  ; PACKAGES=( \
      direnv   \
      jq       \
      mc       \
      nano     \
      nginx    \
      socat    \
      tig      \
      tilde    \
      tmux     \
      tree     \
      whiptail \
      zsh      \
    ) \
  ; for attempt in 1 2 3 4 5 6 7 8; do \
      timeout --kill-after=30 1800 apt-get install -y --no-install-recommends -o Acquire::Retries=5 "${SNAPSHOT_ARGS[@]}" "${PACKAGES[@]}" && break \
    ; dpkg --configure -a || true \
    ; [ "$attempt" -lt 8 ] || exit 1 \
    ; echo "⚠️  apt-get install failed (attempt $attempt of 8); retrying in $((attempt * 30))s" \
    ; sleep $((attempt * 30)) \
    ; done \
  ; rm -rf /var/lib/apt/lists/*      \
  ; rm -rf /var/cache/apt/archives/* \
  ; rm -rf /var/cache/apt/archives/partial/*

# Every pane in the Console UI (start-ttyd/start-ttyd-split) lives inside a
# tmux session, and tmux keeps its whole display on the terminal's alternate
# screen. With tmux's own "mouse" left at its default (off), it never asks
# xterm.js for real mouse reporting — so xterm.js falls back to its built-in
# alt-screen behavior of translating wheel scroll into Up/Down key presses,
# which lands on whatever's running in the pane. At an idle prompt that's
# bash's readline: scroll up/down ends up paging through command history
# instead of scrolling the overflowed output. Turning tmux's mouse mode on
# makes tmux request real mouse reporting itself, so wheel events scroll the
# pane's own history (via copy-mode) instead. System-wide so it applies no
# matter which user or session starts the tmux server; a project's own
# ~/.tmux.conf (if any) is read after this and can still override it.
#
# Mouse mode leaves the left button to tmux's own default bindings: a click
# or drag goes to the app when the app asked for the mouse (Fresh, vim, htop),
# and selects in copy-mode when it did not. tmux's copy, and an app's own copy,
# reach the browser as OSC 52 (set-clipboard on lets an app's through too).
# ttyd's xterm.js has no OSC 52 handler, so the pane page adds one that writes
# the host clipboard (cbTermClipboard in nginx.conf.template and
# ttyd-nerd-font-index--setup.sh). Shift+drag is the browser's own selection.
#
# The status bar is a soft pastel purple in place of tmux's bright green,
# which every Console UI pane shows along its bottom.
RUN printf '%s\n' \
  'set -g mouse on' \
  'set -g set-clipboard on' \
  'set -g status-style "bg=#b9aee0,fg=#2a2440"' \
  > /etc/tmux.conf

RUN  set -euo pipefail \
  ; sed -i "s/^#\s*\(${LOCALE}[[:space:]]\+UTF-8\)/\1/" /etc/locale.gen \
  ; locale-gen "${LOCALE}"

# Setup locale, PATH and terminal environment
ENV LANG=${LOCALE}
ENV LC_ALL=${LOCALE}
ENV TERM=xterm-256color

# Seed a 'coder' user/group + (clean) home directory safely
# We need to create a brand new user (+group) so that there is no existing home directory (and possible permission problem that might come with it).
# We use -M to not create a home directory so that we can avoid getting the skeleton files when the user is created.
# Then we can create the home directory manually and set the permissions as we want.
#
# Ubuntu 26.04 (resolute), like 24.04, ships a stock 'ubuntu' user holding uid/gid 1000. Nothing here
# uses it, but leaving it in place makes free_uid() hand coder 1001 — and 1000 is the
# uid nearly every Linux host has. booth-entry then has to renumber coder on every
# single start (step 4), and re-own $HOME to match (step 5). With large host
# directories bind-mounted under /home/coder — a ~/.m2, a project tree, a .booth/cache
# — that reconcile is slow enough to look like a hang: booths took minutes to start.
# Reclaiming 1000 here makes the uids already agree, so the whole renumber is skipped.
RUN set -euo pipefail \
  ; if id -u ubuntu       >/dev/null 2>&1; then userdel -r ubuntu 2>/dev/null || userdel ubuntu; fi \
  ; if getent group ubuntu >/dev/null 2>&1; then groupdel ubuntu || true; fi \
  ; free_uid() { local uid=1000; while getent passwd "$uid" >/dev/null; do uid=$((uid+1)); done; echo "$uid"; } \
  ; free_gid() { local gid=1000; while getent group  "$gid" >/dev/null; do gid=$((gid+1)); done; echo "$gid"; } \
  ; if ! getent group coder >/dev/null;      then gid="$(free_gid)"; groupadd -g    "$gid"                       coder; fi \
  ; if ! id -u coder        >/dev/null 2>&1; then uid="$(free_uid)"; useradd  -M -u "$uid" -g coder -s /bin/bash coder; fi \
  ; mkdir -p          /home/coder/code \
  ; chown coder:coder /home/coder      \
  ; chown coder:coder /home/coder/code \
  ; chmod 755         /home/coder      \
  ; chmod 755         /home/coder/code

RUN set -euo pipefail \
  ; echo "coder ALL=(ALL) NOPASSWD:ALL" >/etc/sudoers.d/coder\
  ; chmod 0440 /etc/sudoers.d/coder

# Startup scripts directory - scripts here run once at first container start
RUN mkdir -p /usr/share/startup.d


# Make sudo see setup scripts (extend secure_path)
RUN set -euo pipefail \
  ; printf 'Defaults secure_path="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/opt/codingbooth/setups:/usr/local/uv/bin"\n' \
  > /etc/sudoers.d/50-cb-base-secure-path \
  ; chmod  0440 /etc/sudoers.d/50-cb-base-secure-path \
  ; visudo -cf  /etc/sudoers.d/50-cb-base-secure-path

# Suppress the WSL Visual Studio Code prompt
ENV DONT_PROMPT_WSL_INSTALL=1

# Set common tools aliases
ENV EDITOR=ttt
ENV EXPLORER=mc
ENV GITVIEW=tig
RUN set -euo pipefail                             \
  ; ln -sf /usr/bin/mc    /usr/local/bin/explorer \
  ; ln -sf /usr/bin/tig   /usr/local/bin/gitview


# Copy setup scripts and work in that directory
COPY --chmod=0755 ./setups/ /opt/codingbooth/setups/
ENV PATH=/opt/codingbooth/setups:/home/coder/.local/bin:$PATH

# Every apt-get below, in setups that call it directly too, resolves against
# APT_SNAPSHOT; the last RUN lifts it (see image-apt-snapshot--setup.sh).
RUN image-apt-snapshot--setup.sh pin

# Branded wallpaper, shared by every desktop variant (kde/lxqt/xfce/wayland) so
# it lives once here instead of duplicated per variant. Non-desktop variants
# carry the few unused KB too, in exchange for one copy instead of four.
# --chmod on the files also stamps every directory Docker implicitly creates
# along the destination path (/usr/share/backgrounds did not exist in this
# non-desktop base image), stripping their execute bit — the desktop session
# runs as non-root `coder`, which then can't traverse the path at all. Fix
# both levels up explicitly, same as /opt/codingbooth/variants/ below.
COPY --chmod=0644 ./wallpaper.png ./wallpaper.jpg /usr/share/backgrounds/codingbooth/
RUN chmod 0755 /usr/share/backgrounds /usr/share/backgrounds/codingbooth

# Copy documentation files (staged by build script)
# These provide self-documenting environment for users/agents inside the container
COPY --chmod=0644 ./_stage/README.md   /opt/codingbooth/
COPY --chmod=0644 ./_stage/LICENSE     /opt/codingbooth/
COPY --chmod=0644 ./_stage/version.txt /opt/codingbooth/
COPY --chmod=0644 ./_stage/AGENT.md    /opt/codingbooth/
COPY --chmod=0644 ./_stage/GUIDE.md    /opt/codingbooth/
# Directories need 0755 for traversal; files inside are still readable
COPY ./_stage/variants/ /opt/codingbooth/variants/
RUN chmod -R a+rX /opt/codingbooth/variants
# Documentation (markdown only, ~300KB)
COPY ./_stage/docs/ /opt/codingbooth/docs/
RUN chmod -R a+rX /opt/codingbooth/docs
# Built-in browser-tab icon, staged from docs/favicon.png. --chmod on the
# file also stamps the new parent directory without execute, and coder (who
# runs nginx) then cannot traverse it.
COPY --chmod=0644 ./_stage/favicon.png /usr/local/share/codingbooth/favicon.png
RUN chmod 0755 /usr/local/share/codingbooth

# WebSocket-to-TCP bridge for booth--expose tunnels

# TLS reverse proxy (Caddy) - activated by BOOTH_TLS=true (set by --public)
RUN tls--setup.sh

# Markdown viewer (viewmd) - every booth can serve a folder of .md files to a browser
RUN viewmd--setup.sh

# Terminal Markdown renderer (glow) - pinned; the glow template picks another release
RUN glow--setup.sh --version 3.0.0

# GnuPG 2.5 (Ubuntu ships the end-of-life 2.4) - built into /usr/local, ahead of /usr/bin on PATH
RUN gnupg--setup.sh --version 2.5.24

# Texts and secrets as env vars (envfolio, on pass) - every booth can keep and load its own
RUN envfolio--setup.sh

# Command runner (just) - every booth can run recipes from a Justfile
RUN just--setup.sh

# Git TUI (lazygit) - every booth can manage git from the terminal
RUN lazygit--setup.sh

# Modern file manager (superfile, spf) - pinned; the superfile template picks
# another release. $EXPLORER and `explorer` stay Midnight Commander (mc).
RUN superfile--setup.sh --version 1.6.0

# Agent change review (differ) - pinned; review what an agent changed and send
# it line comments in its tmux pane. The differ template picks another release.
RUN differ--setup.sh --version 1.8.1

# Default text editor (TTT) - pinned; the ttt template picks another release.
# ttt-lsp points it at whichever language servers a booth installs.
RUN ttt--setup.sh --version 1.9.0 \
  && ttt-lsp--setup.sh \
  && ln -sf /usr/local/bin/ttt /usr/local/bin/editor

# Fira Code Nerd Font - lets the built-in web terminal (ttyd) render icon
# glyphs. ttyd's terminal renders client-side in the visitor's own browser, so
# this alone does nothing visible; start-ttyd-split's nginx layer and
# ttyd-nerd-font-index--setup.sh (below) are what actually get the font bytes
# to that browser.
RUN fira-code-nerd-font--setup.sh

# Bakes a custom ttyd index.html with the font embedded, for the non-split
# fallback mode (BOOTH_WEB_SPLIT=false), which has no nginx layer to inject
# it. See the script for why the split mode doesn't need this.
RUN ttyd-nerd-font-index--setup.sh

# Cleanup to reduce image size
RUN cleanup-after--setup.sh

# Entry that aligns coder's uid/gid to host, then drops privileges
COPY --chmod=0755 booth-entry /usr/local/bin/booth-entry
# Starts coder's processes for booth-entry (and the CLI's exec sessions in an
# --apple-low-ports booth); see the script.
COPY --chmod=0755 booth--as-coder /usr/local/bin/booth--as-coder
# Keeps single Cache/Shared files rename-safe; see the script. The label tells the
# CLI to stage such files for it (an image without it gets them mounted directly).
COPY --chmod=0755 booth--file-sync /usr/local/bin/booth--file-sync
# Forwards localhost to a --dind-isolation kata sidecar's ports; see the script.
COPY --chmod=0755 booth--dind-forward /usr/local/bin/booth--dind-forward
# Answers whether the desktop's display is up; `booth exec` polls it on images
# labelled com.codingbooth.desktop (the desktop variants). See the script.
COPY --chmod=0755 booth--desktop-ready /usr/local/bin/booth--desktop-ready
COPY --chmod=0755 56-cb-dind-forward--startup.sh /usr/share/startup.d/56-cb-dind-forward--startup.sh
LABEL com.codingbooth.file-sync="1"
# Gives tilde the mouse inside tmux (Console UI panes); see the script.
COPY --chmod=0755 tilde /usr/local/bin/tilde
# Main CodingBooth profile script with helper functions
COPY --chmod=0644 99z-cb--profile.sh /etc/profile.d/99z-cb--profile.sh
# Startup file: to be executed at first container start
COPY --chmod=0755 99z-cb--startup.sh /usr/share/startup.d/99z-cb--startup.sh

# Clear the lock
RUN rm -f /etc/.pwd.lock /etc/passwd.lock /etc/shadow.lock /etc/group.lock


# tini as PID 1, then run booth-entry which execs CMD as 'coder'
# This is needed as booth-entry ends up running CMD which is a child process,
#   so we need tini to handle signals properly.
ENTRYPOINT ["tini","-g","--","/usr/local/bin/booth-entry"]

# start-ttyd wrapper: supports PASSWORD env var for basic auth
COPY --chmod=0755 start-ttyd /usr/local/bin/start-ttyd
COPY --chmod=0755 start-ttyd-split /usr/local/bin/start-ttyd-split
# start-webconsole: the same console, started by hand next to another variant's service (11111)
COPY --chmod=0755 start-webconsole /usr/local/bin/start-webconsole
COPY --chmod=0644 web-ttyd-split/index.html /usr/local/share/ttyd-split/index.html
COPY --chmod=0644 web-ttyd-split/login.html /usr/local/share/ttyd-split/login.html
COPY --chmod=0644 web-ttyd-split/nginx.conf.template /usr/local/share/ttyd-split/nginx.conf.template
COPY --chmod=0644 web-ttyd-split/tiling.js /usr/local/share/ttyd-split/tiling.js
COPY --chmod=0644 web-ttyd-split/console-ui-tile-keys.webp /usr/local/share/ttyd-split/console-ui-tile-keys.webp
RUN chmod 0755 /usr/local/share/ttyd-split

# Shared booth message wrapper infrastructure (nginx + overlay for all variants)
RUN booth-message-wrapper--setup.sh

# Lift the build's apt pin: a booth built FROM this image pins itself, or not.
RUN image-apt-snapshot--setup.sh unpin

# By default, start ttyd on port 10000 in the home directory (the online terminal)
CMD ["bash","-lc","exec start-ttyd"]
