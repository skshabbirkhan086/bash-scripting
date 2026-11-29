#!/usr/bin/env bash
# 104 — Collect bounded logs for every container
# Usage: 104-namespace-logs.sh namespace output_directory [tail_lines=200]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='104-namespace-logs.sh namespace output_directory [tail_lines=200]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
need 2 "$#"; new_path "$2"; lines=${3:-200}; positive "$lines"; mkdir -p -- "$2"; rows=$(k -n "$1" get pods -o json | jq -r '.items[] as $p | ($p.spec.initContainers[]?,$p.spec.containers[]) | [$p.metadata.name,.name]|@tsv'); bad=0
while IFS=$'\t' read -r pod container; do [[ -n $container ]] || continue; if ! k -n "$1" logs "$pod" -c "$container" --tail="$lines" --timestamps > "$2/$pod--$container.log" 2>&1; then bad=1; fi; if k -n "$1" logs "$pod" -c "$container" --previous --tail="$lines" --timestamps > "$2/$pod--$container.previous.log" 2>/dev/null; then :; else rm -- "$2/$pod--$container.previous.log"; fi; done <<< "$rows"; exit "$bad"
