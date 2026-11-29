#!/usr/bin/env bash
# 144 — Validate canary Prometheus metric and rollback if unhealthy
# Usage: 144-canary-validation.sh namespace canary_deployment prometheus_url scalar_promql max_value rollback_revision [samples=3]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='144-canary-validation.sh namespace canary_deployment prometheus_url scalar_promql max_value rollback_revision [samples=3]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl curl jq awk
need 6 "$#"; [[ $5 =~ ^[0-9]+([.][0-9]+)?$ ]] || die 'Invalid numeric threshold'; positive "$6"; samples=${7:-3}; positive "$samples"; bad=0
for ((i=1;i<=samples;i++)); do
 data=$(http --get --data-urlencode "query=$4" "${3%/}/api/v1/query"); value=$(jq -er 'select(.status=="success")|.data|if .resultType=="scalar" then .result[1] elif .resultType=="vector" and (.result|length)==1 then .result[0].value[1] else error("Expected scalar or one series") end|tonumber' <<< "$data"); [[ $value =~ ^-?[0-9]+([.][0-9]+)?([eE][+-]?[0-9]+)?$ ]] || die 'Invalid metric value'; log INFO "Metric sample $i: $value"; if awk -v v="$value" -v m="$5" 'BEGIN{exit !(v>m)}'; then bad=1; break; fi; if ((i<samples)); then sleep 10; fi
done
if ((bad)); then kube_guard; k -n "$1" rollout undo "deployment/$2" --to-revision="$6"; k -n "$1" rollout status "deployment/$2" --timeout=180s; die 'Canary failed; rolled back'; fi
log INFO 'Canary metric within threshold'
