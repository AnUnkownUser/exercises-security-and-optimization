#!/bin/sh 

if [ "$#" -ne 2 ]; then
  echo "Usage: ./builder.sh <github-repo> <docker-image>"
  exit 1
fi

# Stop at the first failing command
set -e

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"

# Clone into a temporary directory that is removed when the script exits
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

git clone --depth 1 "https://github.com/$GITHUB_REPO.git" "$TMP_DIR"
docker build -t "$DOCKER_IMAGE" "$TMP_DIR"
docker push "$DOCKER_IMAGE"
