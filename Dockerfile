# Pi (coding agent) image for the pld script.
# Based on the plain-Docker setup in pi's docs/containerization.md.
#
# Build from the repository root:
#   docker build -t pi-llama-docker -f Dockerfile .
#
# The image installs pi from npm and runs as an entrypoint, so any args
# are forwarded to pi. The pld script passes --user <host uid>:<host gid>,
# a host-network for reachability of the local backend server (strata or
# the llama.cpp router), and the
# working directory (and ~/.pi/agent config) as bind mounts.
# Floating tag: always the latest Node.js release on Debian bookworm.
FROM node:bookworm-slim

# Install the latest published pi version by default. Override with
# --build-arg PI_VERSION=<version> to pin a specific release.
ARG PI_VERSION=latest

RUN apt-get update \
  && apt-get install -y --no-install-recommends bash ca-certificates git ripgrep \
  && rm -rf /var/lib/apt/lists/* \
  && npm install -g --ignore-scripts @earendil-works/pi-coding-agent@${PI_VERSION}

# pi resolves its config directory as $HOME/.pi/agent. The pld script sets
# HOME=/workspace at runtime and bind-mounts $PWD there plus $PWD/.pi/agent
# from the host's $HOME/.pi/agent, so settings, auth, and sessions persist
# on the host and stay owned by the user.
ENV HOME=/workspace
WORKDIR /workspace

ENTRYPOINT ["pi"]
