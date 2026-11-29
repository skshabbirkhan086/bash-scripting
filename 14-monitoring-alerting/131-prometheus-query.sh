#!/usr/bin/env bash
# 131 — Query Prometheus instant metrics
# Usage: 131-prometheus-query.sh prometheus_url promql_expression
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='131-prometheus-query.sh prometheus_url promql_expression'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 2 "$#"; http --get --data-urlencode "query=$2" "${1%/}/api/v1/query" | jq -e 'if .status=="success" then .data else error(.error//"Prometheus API error") end'
