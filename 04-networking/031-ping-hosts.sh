#!/usr/bin/env bash
# 031 — Check host connectivity
# Usage: 031-ping-hosts.sh hosts.txt
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='031-ping-hosts.sh hosts.txt'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ping
need 1 "$#"; file "$1"; bad=0
while IFS= read -r host || [[ -n $host ]]; do
 [[ -z $host || $host == \#* ]] && continue; [[ $host != -* && $host != *[[:space:]]* ]] || die 'Invalid host'
 if ping -c 2 -W 2 "$host" >/dev/null; then echo "$host reachable"; else echo "$host unreachable"; bad=1; fi
done < "$1"; exit "$bad"
