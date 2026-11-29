#!/usr/bin/env bash
# 115 — Rollback Helm release to known revision
# Usage: 115-helm-rollback.sh release namespace revision
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='115-helm-rollback.sh release namespace revision'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require helm kubectl
need 3 "$#"; positive "$3"; kube_guard; helm --kube-context "$KUBE_CONTEXT" history "$1" -n "$2"; helm --kube-context "$KUBE_CONTEXT" rollback "$1" "$3" -n "$2" --wait --timeout 5m; helm --kube-context "$KUBE_CONTEXT" status "$1" -n "$2"
