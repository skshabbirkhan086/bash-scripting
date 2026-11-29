#!/usr/bin/env bash
# 005 — Top memory consuming processes
# Usage: 005-top-memory-processes.sh [count=10]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='005-top-memory-processes.sh [count=10]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ps awk
count=${1:-10}; positive "$count"
ps -eo pid,user,rss,pmem,comm --sort=-rss | awk -v n="$count" 'NR<=n+1'
