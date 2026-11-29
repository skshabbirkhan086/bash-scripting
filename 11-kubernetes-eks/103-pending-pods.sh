#!/usr/bin/env bash
# 103 — Collect Pending pod diagnostics
# Usage: 103-pending-pods.sh [namespace=all] [output_directory=pending-diagnostics]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='103-pending-pods.sh [namespace=all] [output_directory=pending-diagnostics]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
ns=${1:-all}; out=${2:-pending-diagnostics}; new_path "$out"; mkdir -p -- "$out"; opts=(-A); [[ $ns == all ]] || opts=(-n "$ns"); rows=$(k get pods "${opts[@]}" --field-selector status.phase=Pending -o json | jq -r '.items[]|[.metadata.namespace,.metadata.name]|@tsv'); bad=0
while IFS=$'\t' read -r namespace pod; do [[ -n $pod ]] || continue; bad=1; k -n "$namespace" describe pod "$pod" > "$out/$namespace--$pod.txt"; printf '%s/%s\n' "$namespace" "$pod"; done <<< "$rows"; exit "$bad"
