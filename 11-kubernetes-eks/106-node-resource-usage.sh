#!/usr/bin/env bash
# 106 — Kubernetes node utilization snapshot
# Usage: 106-node-resource-usage.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=106-node-resource-usage.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl
k top nodes
