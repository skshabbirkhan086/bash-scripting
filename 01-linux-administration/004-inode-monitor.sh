#!/usr/bin/env bash
# 004 — Disk inode utilization
# Usage: 004-inode-monitor.sh [threshold=80]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='004-inode-monitor.sh [threshold=80]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require df awk
threshold=${1:-80}; percent "$threshold"
df -Pi -x tmpfs -x devtmpfs | awk -v limit="$threshold" 'NR==1{print;next} {print; if($5~/^[0-9]+%$/){p=$5; sub(/%/,"",p); if(p+0>=limit){print "WARN: " $0 > "/dev/stderr"; bad=1}}} END{exit bad}'
