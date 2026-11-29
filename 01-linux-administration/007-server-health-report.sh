#!/usr/bin/env bash
# 007 — Server health report
# Usage: 007-server-health-report.sh [output=server-health.txt]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='007-server-health-report.sh [output=server-health.txt]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require hostname uptime free df ps
out=${1:-server-health.txt}; new_path "$out"
{ date -u; hostname; uptime; free -h; df -h; ps -eo pid,pcpu,pmem,comm --sort=-pcpu | awk 'NR<=11'; } > "$out"
log INFO "Report: $out"
