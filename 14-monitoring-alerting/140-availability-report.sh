#!/usr/bin/env bash
# 140 — Prometheus daily availability and latency report
# Usage: 140-availability-report.sh prometheus_url availability_promql latency_promql [output=availability.csv]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='140-availability-report.sh prometheus_url availability_promql latency_promql [output=availability.csv]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 3 "$#"; out=${4:-availability.csv}; new_path "$out"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT; base=${1%/}
query() { http --get --data-urlencode "query=$2" "$base/api/v1/query" | jq -er --arg kind "$1" 'if .status=="success" and (.data.result|length)>0 then .data.result[]|[$kind,(.metric|tojson),.value[1]]|@csv else error("Missing results or query failed") end'; }
{ echo 'metric,labels,value'; query availability "$2"; query latency "$3"; } > "$tmp"; cp -- "$tmp" "$out"
