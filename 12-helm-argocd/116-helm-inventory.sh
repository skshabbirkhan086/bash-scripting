#!/usr/bin/env bash
# 116 — List Helm releases across namespaces
# Usage: 116-helm-inventory.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=116-helm-inventory.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require helm jq
opts=(); [[ -z ${KUBE_CONTEXT:-} ]] || opts=(--kube-context "$KUBE_CONTEXT"); printf 'namespace,name,revision,status,chart,app_version\n'; offset=0
while :; do data=$(helm "${opts[@]}" list -A --all --max 100 --offset "$offset" -o json); jq -r '.[]|[.namespace,.name,.revision,.status,.chart,.app_version]|@csv' <<< "$data"; n=$(jq 'length' <<< "$data"); ((n==100)) || break; offset=$((offset+n)); done
