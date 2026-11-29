#!/usr/bin/env bash
# 109 — Deploy Kubernetes manifests and wait for rollout
# Usage: 109-deployment-rollout.sh namespace manifest.yaml deployment [timeout=180s]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='109-deployment-rollout.sh namespace manifest.yaml deployment [timeout=180s]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl
need 3 "$#"; file "$2"; kube_guard; k -n "$1" apply --dry-run=server -f "$2" >/dev/null; k -n "$1" apply -f "$2"; k -n "$1" rollout status "deployment/$3" --timeout="${4:-180s}"
