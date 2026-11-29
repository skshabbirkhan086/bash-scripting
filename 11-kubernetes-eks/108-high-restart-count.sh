#!/usr/bin/env bash
# 108 — Report containers exceeding restart threshold
# Usage: 108-high-restart-count.sh [threshold=5] [namespace=all]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='108-high-restart-count.sh [threshold=5] [namespace=all]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
limit=${1:-5}; positive "$limit"; ns=${2:-all}; opts=(-A); [[ $ns == all ]] || opts=(-n "$ns"); rows=$(k get pods "${opts[@]}" -o json | jq -r --argjson n "$limit" '.items[] as $p | ($p.status.initContainerStatuses[]?,$p.status.containerStatuses[]?) | select(.restartCount >= $n) | [$p.metadata.namespace,$p.metadata.name,.name,.restartCount]|@tsv'); printf '%s\n' "$rows"; [[ -z $rows ]]
