#!/usr/bin/env bash
# 079 — Post-deployment smoke tests
# Usage: 079-smoke-tests.sh urls.txt [attempts=3]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='079-smoke-tests.sh urls.txt [attempts=3]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl
need 1 "$#"; file "$1"; max=${2:-3}; positive "$max"; bad=0; count=0
while IFS= read -r url || [[ -n $url ]]; do [[ -z $url || $url == \#* ]] && continue; count=$((count+1)); if retry "$max" 2 healthy "$url"; then log INFO "Endpoint $count healthy"; else log WARN "Endpoint $count failed"; bad=1; fi; done < "$1"; ((count>0)) || die 'No endpoints'; exit "$bad"
