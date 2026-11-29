#!/usr/bin/env bash
# 105 — Kubernetes pod CPU and memory snapshot
# Usage: 105-pod-resource-usage.sh [namespace=all]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='105-pod-resource-usage.sh [namespace=all]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl
ns=${1:-all}; opts=(-A); [[ $ns == all ]] || opts=(-n "$ns"); k top pods "${opts[@]}" --containers
