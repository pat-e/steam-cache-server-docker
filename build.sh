#!/bin/sh
# Build the image. Override the tag with IMAGE_TAG, e.g.
#   IMAGE_TAG=ghcr.io/pat-e/steam-cache-server-docker:latest ./build.sh
# Extra arguments are passed to `docker build` (e.g. --no-cache).
#
# Steam's client is x86_64/i386 only, so always build linux/amd64, also on
# ARM hosts (Apple Silicon, Raspberry Pi); those need QEMU emulation.
set -eu
cd "$(dirname "$0")"
IMAGE_TAG="${IMAGE_TAG:-steam-cache-server:local}"
version="$(git describe --tags --always --dirty 2>/dev/null || echo local)"
exec docker build --pull --platform linux/amd64 \
    --build-arg DOCKER_IMAGE_VERSION="$version" \
    -t "$IMAGE_TAG" "$@" .
