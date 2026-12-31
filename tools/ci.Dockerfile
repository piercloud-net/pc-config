# syntax=docker/dockerfile:1@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183
# ci.Dockerfile -- the container pc-config's gate runs in.
#
# pc-host's tools/ci-run.sh --tree <this repo> --container re-execs itself inside this image. It is only
# the container runtime, never a second CI implementation (pc-host #1286: the runner is pc-host's).
# The one job needs git and jq; the runner itself needs bash, git and python3. Nothing of this repository
# is copied in: the runner mounts a committed snapshot read-only, and every phase runs --network none.
# The base is pinned by its index digest, the same one pc-mint's gate uses.
FROM debian:bookworm-slim@sha256:3783cc01769c7b2b1b83a5c5ad96c815348e28ed7da68e2e3687004faa906251 AS ci

RUN printf '#!/bin/sh\nexit 101\n' > /usr/sbin/policy-rc.d \
 && chmod 0755 /usr/sbin/policy-rc.d \
 && apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates git jq python3 \
 && rm -rf /var/lib/apt/lists/*

# Sanity: a missing tool fails the build, not a job.
RUN git --version >/dev/null && jq --version >/dev/null && python3 --version >/dev/null
