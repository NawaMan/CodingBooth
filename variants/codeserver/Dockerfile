# syntax=docker/dockerfile:1.7
ARG BOOTH_VERSION_TAG=latest
ARG FINAL_STAGE=base
FROM nawaman/codingbooth:base-${BOOTH_VERSION_TAG} AS base

# Given user is root and /opt/codingbooth/setups is in PATH (from base image)

# The apt snapshot every setup below installs from. It has to come before the
# first RUN: an ARG reaches only the RUNs after it, so a setup above it installs
# from Ubuntu's live archive and leaves packages newer than the snapshot, which
# a booth's own `install apt` (pinned to that snapshot) then cannot match.
ARG APT_SNAPSHOT=
# Every apt-get below, in setups that call it directly too, resolves against
# APT_SNAPSHOT; the last RUN lifts it (see image-apt-snapshot--setup.sh).
RUN image-apt-snapshot--setup.sh pin

ARG PYTHON_VERSION=3.12
RUN python--setup.sh ${PYTHON_VERSION}
# No port: start-codeserver keeps the setup's own default (13333), which is also
# the port start-codeserver-wrapped runs this variant's code-server on behind the
# booth port. A 10000 here made a bare `start-codeserver` aim at the booth port.
RUN codeserver--setup.sh
RUN jupyter-code-extension--setup.sh
RUN bash-code-extension--setup.sh
RUN booth-shutdown-code-extension--setup.sh
RUN booth-restart-code-extension--setup.sh
RUN booth-web-preview-code-extension--setup.sh
RUN booth-message-codeserver-wrapped--setup.sh
RUN bash-nb-kernel--setup.sh
RUN cleanup-after--setup.sh

# Clear the lock
RUN rm -f /etc/.pwd.lock /etc/passwd.lock /etc/shadow.lock /etc/group.lock

# Lift the build's apt pin: a booth built FROM this image pins itself, or not.
RUN image-apt-snapshot--setup.sh unpin

CMD ["bash","-lc","exec start-codeserver-wrapped"]
