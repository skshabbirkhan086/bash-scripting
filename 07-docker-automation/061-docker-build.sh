#!/usr/bin/env bash
# 061 — Build Docker image
# Usage: 061-docker-build.sh context_directory image_tag [dockerfile]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='061-docker-build.sh context_directory image_tag [dockerfile]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker
need 2 "$#"; dir "$1"; dockerfile=${3:-$1/Dockerfile}; file "$dockerfile"; docker build -f "$dockerfile" -t "$2" -- "$1"; docker image inspect --format '{{.Id}}' "$2"
