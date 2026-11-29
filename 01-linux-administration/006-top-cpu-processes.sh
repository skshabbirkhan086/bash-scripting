#!/usr/bin/env bash
# 006 — Top CPU consuming processes
# Usage: 006-top-cpu-processes.sh [count=10]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='006-top-cpu-processes.sh [count=10]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ps awk
count=${1:-10}; positive "$count"
ps -eo pid,user,pcpu,etime,comm --sort=-pcpu | awk -v n="$count" 'NR<=n+1'
