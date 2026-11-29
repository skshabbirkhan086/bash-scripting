#!/usr/bin/env bash
# 110 — Roll back Kubernetes deployment revision
# Usage: 110-deployment-rollback.sh namespace deployment [revision]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='110-deployment-rollback.sh namespace deployment [revision]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl
need 2 "$#"; k -n "$1" rollout history "deployment/$2"; kube_guard; opts=(); if [[ -n ${3:-} ]]; then positive "$3"; opts=(--to-revision="$3"); fi; k -n "$1" rollout undo "deployment/$2" "${opts[@]}"; k -n "$1" rollout status "deployment/$2" --timeout=180s
