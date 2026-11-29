#!/usr/bin/env bash
# 118 — Wait for Argo CD application sync and health
# Usage: 118-argocd-health.sh application [timeout_seconds=300]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='118-argocd-health.sh application [timeout_seconds=300]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require argocd
need 1 "$#"; seconds=${2:-300}; positive "$seconds"; argocd app wait "$1" --health --sync --timeout "$seconds"; argocd app get "$1"
