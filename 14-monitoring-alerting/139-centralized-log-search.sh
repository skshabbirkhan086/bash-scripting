#!/usr/bin/env bash
# 139 — Search Loki or OpenSearch logs
# Usage: 139-centralized-log-search.sh loki_or_opensearch base_url query [minutes=60]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='139-centralized-log-search.sh loki_or_opensearch base_url query [minutes=60]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 3 "$#"; mins=${4:-60}; positive "$mins"; base=${2%/}
case "$1" in
 loki) end=$(date +%s%N); start=$(date -d "$mins minutes ago" +%s%N); http --get --data-urlencode "query=$3" --data-urlencode "start=$start" --data-urlencode "end=$end" --data-urlencode 'limit=100' "$base/loki/api/v1/query_range" | jq -e 'select(.status=="success")|.data.result';;
 opensearch) index=${OPENSEARCH_INDEX:-logs-*}; [[ $index =~ ^[A-Za-z0-9_.*-]+$ ]] || die 'Invalid index pattern'; field=${TIMESTAMP_FIELD:-@timestamp}; payload=$(jq -nc --arg q "$3" --arg f "$field" --arg g "now-${mins}m" '{size:100,query:{bool:{must:[{query_string:{query:$q}}],filter:[{range:{($f):{gte:$g}}}]}},sort:[{($f):"desc"}]}'); http -X POST -H 'Content-Type: application/json' --data-binary "$payload" "$base/$index/_search" | jq -e '.hits.hits';;
 *) die "$USAGE";; esac
