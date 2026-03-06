#!/bin/bash
set -e

# Configuration
IMAGE_NAME="fedora-builder"
ISO_NAME="custom-fedora-live.iso"

echo "Building Docker environment..."
docker build -t "$IMAGE_NAME" .

echo "Running ISO creation process inside Docker..."
# Ensure the current directory is mounted
# Running privileged is required because livecd-tools uses loop devices to create images
docker run --rm --privileged -v "$(pwd):/workspace" "$IMAGE_NAME" \
    livecd-creator --verbose \
    --config=/workspace/custom-os.ks \
    --fslabel=Custom-Fedora \
    --cache=/workspace/cache

echo "Build complete. If successful, your ISO should be in this directory."
