#!/usr/bin/env bash
# 002 — Memory utilization monitor
# Usage: 002-memory-monitor.sh [threshold=85]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='002-memory-monitor.sh [threshold=85]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require awk
threshold=${1:-85}; percent "$threshold"
usage=$(awk '/^MemTotal:/{t=$2} /^MemAvailable:/{a=$2} END{if(t<=0 || !a) exit 1; printf "%d",100*(t-a)/t}' /proc/meminfo)
printf 'Memory utilization: %s%%\n' "$usage"
if ((usage >= threshold)); then log WARN 'High memory usage'; exit 1; fi
