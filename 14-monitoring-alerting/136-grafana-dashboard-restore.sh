#!/usr/bin/env bash
# 136 — Restore Grafana dashboards without overwriting
# Usage: 136-grafana-dashboard-restore.sh grafana_url backup_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='136-grafana-dashboard-restore.sh grafana_url backup_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 2 "$#"; dir "$2"; [[ -n ${CURL_CONFIG:-} ]] || die 'Set CURL_CONFIG'; require_apply; shopt -s nullglob; files=("$2"/*.json); ((${#files[@]})) || die 'No dashboard JSON files'
for p in "${files[@]}"; do payload=$(jq -ce 'select(.dashboard.uid!=null) | {dashboard:(.dashboard|.id=null|.version=0),folderUid:(.meta.folderUid//""),overwrite:false}' "$p"); http -X POST -H 'Content-Type: application/json' --data-binary "$payload" "${1%/}/api/dashboards/db" | jq -e 'select(.status=="success")|{uid,url,status}'; done
