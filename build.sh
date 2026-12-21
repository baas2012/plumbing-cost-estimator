#!/usr/bin/env sh
set -eu
cd "$(dirname "$0")"
IMAGE="${IMAGE:-baas-plumbing-estimate:1.0.0}"
docker build -t "$IMAGE" .
docker run --rm --entrypoint sh "$IMAGE" -c 'test -f /usr/share/nginx/html/index.html'
printf 'Built %s\n' "$IMAGE"
