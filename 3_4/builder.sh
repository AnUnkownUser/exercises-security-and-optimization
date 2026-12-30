#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: builder <github-repo> <docker-image>"
  exit 1
fi

if [ -z "$DOCKER_USER" ] || [ -z "$DOCKER_PWD" ]; then
  echo "DOCKER_USER and DOCKER_PWD must be set"
  exit 1
fi

set -e

GITHUB_REPO="$1"
DOCKER_IMAGE="$2"

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

git clone --depth 1 "https://github.com/$GITHUB_REPO.git" "$TMP_DIR"

printf '%s' "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

docker build -t "$DOCKER_IMAGE" "$TMP_DIR"
docker push "$DOCKER_IMAGE"
