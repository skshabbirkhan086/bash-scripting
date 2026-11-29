#!/usr/bin/env bash
# 066 — Preview and prune expired Docker objects
# Usage: 066-docker-cleanup.sh [hours=168]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='066-docker-cleanup.sh [hours=168]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker
hours=${1:-168}; positive "$hours"; docker ps -a --filter status=exited; docker image ls --filter dangling=true
if [[ ${APPLY:-0} == 1 ]]; then docker container prune -f --filter "until=${hours}h"; docker image prune -f --filter "until=${hours}h"; else log INFO 'Preview is approximate; no changes'; fi
