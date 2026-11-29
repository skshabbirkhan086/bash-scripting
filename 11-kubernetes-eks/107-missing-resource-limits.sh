#!/usr/bin/env bash
# 107 — Audit missing container resource requests and limits
# Usage: 107-missing-resource-limits.sh [namespace=all]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='107-missing-resource-limits.sh [namespace=all]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl jq
ns=${1:-all}; opts=(-A); [[ $ns == all ]] || opts=(-n "$ns"); rows=$(k get pods "${opts[@]}" -o json | jq -r '.items[] as $p | ($p.spec.initContainers[]?,$p.spec.containers[]) | select(.resources.requests.cpu==null or .resources.requests.memory==null or .resources.limits.cpu==null or .resources.limits.memory==null) | [$p.metadata.namespace,$p.metadata.name,.name,((.resources//{})|tojson)]|@tsv'); printf '%s\n' "$rows"; [[ -z $rows ]]
