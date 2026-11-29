#!/usr/bin/env bash
# 134 — List active Alertmanager alerts
# Usage: 134-alertmanager-active-alerts.sh alertmanager_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='134-alertmanager-active-alerts.sh alertmanager_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 1 "$#"; http "${1%/}/api/v2/alerts?active=true&silenced=false&inhibited=false&unprocessed=false" | jq -r '(["alert","severity","namespace","starts_at"],(.[]|[.labels.alertname,(.labels.severity//""),(.labels.namespace//""),.startsAt]))|@csv'
