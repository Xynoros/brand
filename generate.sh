#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd -P)"
source "$ROOT/build-tools/container-runtime.sh"
RUNTIME="$(detect_container_runtime)"
RENDERER=xynoros/brand-renderer:local
"$RUNTIME" build --platform linux/amd64 --tag "$RENDERER" \
  --file "$ROOT/renderer/Dockerfile" "$ROOT/renderer"
"$RUNTIME" run --rm --platform linux/amd64 \
  --volume "$ROOT:/brand" \
  "$RENDERER" python3 /brand/generate.py /brand
