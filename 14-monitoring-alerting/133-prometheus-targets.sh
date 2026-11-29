#!/usr/bin/env bash
# 133 — Detect unhealthy Prometheus scrape targets
# Usage: 133-prometheus-targets.sh prometheus_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='133-prometheus-targets.sh prometheus_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 1 "$#"; data=$(http "${1%/}/api/v1/targets?state=active"); jq -e '.status=="success"' <<< "$data" >/dev/null; jq -r '.data.activeTargets[]|select(.health!="up")|[.scrapeUrl,.health,.lastError]|@tsv' <<< "$data"; jq -e '.data.activeTargets|length>0 and all(.[];.health=="up")' <<< "$data" >/dev/null
