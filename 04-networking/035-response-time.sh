#!/usr/bin/env bash
# 035 — HTTP response time monitor
# Usage: 035-response-time.sh url [limit_ms=1000]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='035-response-time.sh url [limit_ms=1000]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl awk
need 1 "$#"; limit=${2:-1000}; positive "$limit"
time=$(http -o /dev/null -w '%{time_total}' "$1")
awk -v s="$time" -v l="$limit" 'BEGIN{ms=s*1000; printf "Response time: %.0f ms (limit %d ms)\n",ms,l; exit(ms>=l)}'
