#!/usr/bin/env bash
# 003 — Disk utilization monitor
# Usage: 003-disk-monitor.sh [threshold=80]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='003-disk-monitor.sh [threshold=80]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require df awk
threshold=${1:-80}; percent "$threshold"
df -P -x tmpfs -x devtmpfs | awk -v limit="$threshold" 'NR==1{print;next} {print; p=$5; sub(/%/,"",p); if(p+0>=limit){print "WARN: " $0 > "/dev/stderr"; bad=1}} END{exit bad}'
