#!/usr/bin/env bash
# 102 — Find CrashLoopBackOff containers
# Usage: 102-crashloop-pods.sh [namespace=all]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='102-crashloop-pods.sh [namespace=all]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
ns=${1:-all}; opts=(-A); [[ $ns == all ]] || opts=(-n "$ns"); data=$(k get pods "${opts[@]}" -o json)
rows=$(jq -r '.items[] as $p | ($p.status.initContainerStatuses[]?,$p.status.containerStatuses[]?) | select(.state.waiting.reason=="CrashLoopBackOff") | [$p.metadata.namespace,$p.metadata.name,.name,.restartCount]|@tsv' <<< "$data"); printf '%s\n' "$rows"; [[ -z $rows ]]
