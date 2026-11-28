# syntax=docker/dockerfile:1.7
ARG BOOTH_VERSION_TAG=latest
FROM nawaman/codingbooth:base-${BOOTH_VERSION_TAG}

# The least memory a booth from this image needs. Engine apple (Apple container)
# runs each booth in its own VM, 1 GB by default, which a desktop outgrows; the
# CLI gives the VM this much when no --vm-memory is set. Images built FROM this
# one inherit it. Docker and Podman ignore it. See docs/CONTAINER_SUPPORT.md.
LABEL com.codingbooth.vm-memory-min="4g"

# GUI apps from `booth exec`. The label tells the CLI this booth has a Wayland
# desktop, so exec waits for `booth--desktop-ready wayland` and runs the command
# with the env it prints (XDG_RUNTIME_DIR, WAYLAND_DISPLAY, Xwayland's DISPLAY).
# No ENV here: the compositor is picked at run time and its socket name differs,
# and XDG_RUNTIME_DIR follows coder's uid. Images built FROM this one inherit it.
LABEL com.codingbooth.desktop="wayland"

# Given user is root and /opt/codingbooth/setups is in PATH (from base image)

ARG APT_SNAPSHOT=
# Every apt-get below, in setups that call it directly too, resolves against
# APT_SNAPSHOT; the last RUN lifts it (see image-apt-snapshot--setup.sh).
RUN image-apt-snapshot--setup.sh pin

# Wayland-native desktop: labwc (wlroots) + wayvnc + noVNC.
# See docs/BOOTH_VARIANTS.md and variants/desktop-wayland/README.md.
# APT_SNAPSHOT is declared before this RUN so wayland--setup.sh's own
# apt--install.sh call (inherited as an env var, same as every other ARG
# used inside a RUN) resolves against the pinned archive instead of whatever
# Ubuntu's live archive serves at build time.
RUN wayland--setup.sh

RUN firefox--setup.sh
RUN google-chrome--setup.sh

RUN vscode--setup.sh
RUN base-code-extension--setup.sh
RUN bash-code-extension--setup.sh
RUN python-code-extension--setup.sh
RUN jupyter-code-extension--setup.sh
RUN booth-shutdown-code-extension--setup.sh
RUN booth-restart-code-extension--setup.sh
RUN booth-message-desktop-wrapped--setup.sh
RUN booth-desktop-actions--setup.sh
RUN viewmd-desktop-icon--setup.sh
RUN python-nb-kernel--setup.sh
RUN bash-nb-kernel--setup.sh

# Cleanup to reduce image size
RUN cleanup-after--setup.sh

# CodingBooth wallpaper: base image already carries wallpaper.jpg, which
# swaybg reads directly from that branded path — nothing to do here.

# Clear the lock
RUN rm -f /etc/.pwd.lock /etc/passwd.lock /etc/shadow.lock /etc/group.lock

# Lift the build's apt pin: a booth built FROM this image pins itself, or not.
RUN image-apt-snapshot--setup.sh unpin

CMD ["start-wayland-wrapped"]
