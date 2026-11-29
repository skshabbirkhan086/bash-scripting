#!/usr/bin/env bash
# 119 — Report out-of-sync Argo CD applications
# Usage: 119-argocd-outofsync.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=119-argocd-outofsync.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require argocd jq
rows=$(argocd app list -o json | jq -r '.[]|select(.status.sync.status!="Synced")|[.metadata.name,.status.sync.status,.status.health.status]|@tsv'); printf '%s\n' "$rows"; [[ -z $rows ]]
