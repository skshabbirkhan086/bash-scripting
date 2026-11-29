#!/usr/bin/env bash
# 135 — Back up Grafana dashboards and folder references
# Usage: 135-grafana-dashboard-backup.sh grafana_url output_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='135-grafana-dashboard-backup.sh grafana_url output_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 2 "$#"; [[ -n ${CURL_CONFIG:-} ]] || die 'Set CURL_CONFIG'; new_path "$2"; mkdir -p -- "$2"; page=1
while :; do data=$(http --get --data-urlencode 'type=dash-db' --data-urlencode 'limit=100' --data-urlencode "page=$page" "${1%/}/api/search"); n=$(jq -er 'if type=="array" then length else error("Expected array") end' <<< "$data"); uids=$(jq -r '.[].uid' <<< "$data"); while IFS= read -r uid; do [[ -n $uid ]] || continue; [[ $uid =~ ^[A-Za-z0-9_-]+$ ]] || die 'Unexpected dashboard UID'; http "${1%/}/api/dashboards/uid/$uid" | jq -e 'select(.dashboard.uid!=null)' > "$2/$uid.json"; done <<< "$uids"; ((n==100)) || break; page=$((page+1)); done
log INFO 'Dashboard export complete'
