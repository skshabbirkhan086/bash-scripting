#!/usr/bin/env bash
# 053 — Stale and merged Git branch report
# Usage: 053-stale-branches.sh repo [base=main] [days=90]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='053-stale-branches.sh repo [base=main] [days=90]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require git awk
need 1 "$#"; repo=$1; base=${2:-main}; days=${3:-90}; positive "$days"; cutoff=$(date -d "$days days ago" +%s)
printf 'Stale local branches:\n'; git -C "$repo" for-each-ref --format='%(committerdate:unix) %(refname:short)' refs/heads | awk -v c="$cutoff" '$1<c'
printf 'Merged branches:\n'; git -C "$repo" branch --merged "$base"
