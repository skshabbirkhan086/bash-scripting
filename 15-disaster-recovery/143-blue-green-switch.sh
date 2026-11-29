#!/usr/bin/env bash
# 143 — Kubernetes blue-green traffic switch with rollback
# Usage: 143-blue-green-switch.sh namespace service blue_or_green target_deployment health_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='143-blue-green-switch.sh namespace service blue_or_green target_deployment health_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq curl
need 5 "$#"; [[ $3 == blue || $3 == green ]] || die 'Target must be blue or green'; kube_guard; ns=$1; svc=$2; target=$3
old=$(k -n "$ns" get service "$svc" -o json | jq -ce '.spec.selector|select(.app!=null and (.color=="blue" or .color=="green"))'); [[ $(jq -r '.color' <<< "$old") != "$target" ]] || die 'Already serving target color'
selector=$(jq -c --arg c "$target" '.color=$c' <<< "$old"); deployment=$(k -n "$ns" get deployment "$4" -o json); jq -e --argjson s "$selector" '.spec.template.metadata.labels as $labels | all($s|to_entries[]; $labels[.key]==.value)' <<< "$deployment" >/dev/null || die 'Deployment labels do not match service selector'
k -n "$ns" rollout status "deployment/$4" --timeout=180s
patch() { local payload; payload=$(jq -nc --argjson s "$1" '[{op:"replace",path:"/spec/selector",value:$s}]'); k -n "$ns" patch service "$svc" --type=json -p "$payload"; }
patch "$selector"; sleep 5
if retry 5 3 healthy "$5"; then log INFO "Traffic switched to $target"; else patch "$old"; retry 5 3 healthy "$5" || die 'Rollback health failed'; die 'New color unhealthy; selector rolled back'; fi
