#!/usr/bin/env bash
# 132 — Daily node CPU and memory Prometheus report
# Usage: 132-daily-resource-report.sh prometheus_url [output=resource-report.csv]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='132-daily-resource-report.sh prometheus_url [output=resource-report.csv]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 1 "$#"; out=${2:-resource-report.csv}; new_path "$out"; tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT
query() { http --get --data-urlencode "query=$1" "${base%/}/api/v1/query" | jq -e --arg m "$2" 'if .status=="success" and (.data.result|length)>0 then .data.result[]|[$m,(.metric.instance//"unknown"),.value[1]]|@csv else error("No metrics or API error") end' -r; }
base=$1; { printf 'metric,instance,value_percent\n'; query '100*(1-avg by(instance)(rate(node_cpu_seconds_total{mode="idle"}[5m])))' current_cpu_percent; query 'avg_over_time((100*(1-node_memory_MemAvailable_bytes/node_memory_MemTotal_bytes))[24h:5m])' avg_memory_24h; query 'avg_over_time((100*(1-avg by(instance)(rate(node_cpu_seconds_total{mode="idle"}[5m]))))[24h:5m])' avg_cpu_24h; } > "$tmp"; cp -- "$tmp" "$out"; log INFO "Report: $out"
