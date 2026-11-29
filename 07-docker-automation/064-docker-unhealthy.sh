#!/usr/bin/env bash
# 064 — Unhealthy Docker container report
# Usage: 064-docker-unhealthy.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=064-docker-unhealthy.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker
ids=$(docker ps --filter health=unhealthy -q); [[ -n $ids ]] || { log INFO 'No unhealthy containers'; exit 0; }
while IFS= read -r id; do docker inspect --format '{{.Name}} {{.State.Health.Status}} failing={{.State.Health.FailingStreak}}' "$id"; docker logs --tail 30 "$id"; done <<< "$ids"; exit 1
