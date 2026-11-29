#!/usr/bin/env bash
# 114 — Deploy Helm release with environment values
# Usage: 114-helm-deploy.sh release chart namespace values.yaml
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='114-helm-deploy.sh release chart namespace values.yaml'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require helm kubectl
need 4 "$#"; file "$4"; kube_guard; helm lint "$2" -f "$4"; helm --kube-context "$KUBE_CONTEXT" upgrade --install "$1" "$2" --namespace "$3" --create-namespace -f "$4" --atomic --wait --timeout 5m; helm --kube-context "$KUBE_CONTEXT" status "$1" -n "$3"
