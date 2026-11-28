# syntax=docker/dockerfile:1.7
ARG BOOTH_VERSION_TAG=latest
FROM nawaman/codingbooth:base-${BOOTH_VERSION_TAG}

# The least memory a booth from this image needs. Engine apple (Apple container)
# runs each booth in its own VM, 1 GB by default, which a desktop outgrows; the
# CLI gives the VM this much when no --vm-memory is set. Images built FROM this
# one inherit it. Docker and Podman ignore it. See docs/CONTAINER_SUPPORT.md.
LABEL com.codingbooth.vm-memory-min="4g"

# GUI apps from `booth exec`. An exec session gets no login shell, so the desktop's
# profile DISPLAY never reaches it; set it here instead. The label tells the CLI
# this booth has an X11 desktop, so exec waits for booth--desktop-ready before it
# runs the command. Images built FROM this one inherit both.
ENV DISPLAY=:1
LABEL com.codingbooth.desktop="x11"

# Given user is root and /opt/codingbooth/setups is in PATH (from base image)

# The apt snapshot every setup below installs from. It has to come before the
# first RUN: an ARG reaches only the RUNs after it, so a setup above it installs
# from Ubuntu's live archive and leaves packages newer than the snapshot, which
# a booth's own `install apt` (pinned to that snapshot) then cannot match.
ARG APT_SNAPSHOT=
# Every apt-get below, in setups that call it directly too, resolves against
# APT_SNAPSHOT; the last RUN lifts it (see image-apt-snapshot--setup.sh).
RUN image-apt-snapshot--setup.sh pin

RUN xfce--setup.sh
# Modern look. The packs only install; xfce-theme--setup.sh then picks the
# defaults (Greybird-dark apps and windows, Reversal-dark icons, Gruppled White
# cursor), so it runs after them. Only the default look is installed; other
# themes are opt-in templates. Switch in the booth with booth--theme. Plank seeds
# its launchers on first login, so the browsers and VS Code installed below
# still land on the dock.
RUN reversal-icons--setup.sh
RUN gruppled-cursors--setup.sh
RUN xfce-theme--setup.sh
RUN plank--setup.sh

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

# This is so that some basic GTK would work. apt--install.sh (already on PATH
# from the base image) applies APT_SNAPSHOT the same way every setup script does.
RUN apt--install.sh      \
  breeze-gtk-theme        \
  gnome-themes-extra      \
  libgtk-3-0              \
  libcanberra-gtk3-module \
  lxappearance            \
  kde-config-gtk-style


# Cleanup to reduce image size
RUN cleanup-after--setup.sh

# CodingBooth wallpaper: base image already carries wallpaper.jpg and the
# xfce-wallpaper--setup.sh script; this sets it as the XFCE default via xfconf XML.
RUN xfce-wallpaper--setup.sh

# Clear the lock
RUN rm -f /etc/.pwd.lock /etc/passwd.lock /etc/shadow.lock /etc/group.lock

# Lift the build's apt pin: a booth built FROM this image pins itself, or not.
RUN image-apt-snapshot--setup.sh unpin

CMD ["start-xfce-wrapped"]
