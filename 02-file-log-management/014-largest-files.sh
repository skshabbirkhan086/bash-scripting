#!/usr/bin/env bash
# 014 — Find largest files
# Usage: 014-largest-files.sh directory [count=10]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='014-largest-files.sh directory [count=10]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require find sort awk
need 1 "$#"; dir "$1"; count=${2:-10}; positive "$count"
find "$1" -xdev -type f -printf '%s\t%p\n' | sort -nr | awk -v n="$count" 'NR<=n'
