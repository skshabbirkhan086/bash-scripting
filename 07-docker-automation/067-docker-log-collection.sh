#!/usr/bin/env bash
# 067 — Collect logs from Docker containers
# Usage: 067-docker-log-collection.sh output_directory [tail_lines=200]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='067-docker-log-collection.sh output_directory [tail_lines=200]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker
need 1 "$#"; new_path "$1"; lines=${2:-200}; positive "$lines"; mkdir -p -- "$1"; ids=$(docker ps -aq); bad=0
while IFS= read -r id; do [[ -n $id ]] || continue; if ! docker logs --timestamps --tail "$lines" "$id" > "$1/$id.log" 2>&1; then bad=1; fi; done <<< "$ids"; exit "$bad"
