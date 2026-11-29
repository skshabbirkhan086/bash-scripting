#!/usr/bin/env bash
# 044 — Application JSON health check
# Usage: 044-application-health.sh health_url [jq_filter='.status == "UP"']
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='044-application-health.sh health_url [jq_filter='"'"'.status == "UP"'"'"']'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 1 "$#"; filter=${2:-'.status == "UP"'}
http "$1" | jq -e "$filter" >/dev/null || die 'Application health predicate failed'; log INFO 'Application healthy'
