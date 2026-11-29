#!/usr/bin/env bash
# 001 — CPU utilization monitor
# Usage: 001-cpu-monitor.sh [threshold=80] [sample_seconds=2]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='001-cpu-monitor.sh [threshold=80] [sample_seconds=2]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require awk sleep
threshold=${1:-80}; interval=${2:-2}; percent "$threshold"; positive "$interval"
read_cpu() { awk '/^cpu /{total=0; for(i=2;i<=9;i++) total+=$i; printf "%.0f %.0f\n", total, $5+$6; exit}' /proc/stat; }
read -r total1 idle1 < <(read_cpu)
sleep "$interval"
read -r total2 idle2 < <(read_cpu)
((total2 > total1)) || die 'CPU counters did not advance'
usage=$(awk -v t="$((total2-total1))" -v i="$((idle2-idle1))" 'BEGIN {printf "%d",100*(t-i)/t}')
printf 'CPU utilization: %s%% (threshold %s%%)\n' "$usage" "$threshold"
if ((usage >= threshold)); then log WARN 'High CPU usage'; exit 1; fi
