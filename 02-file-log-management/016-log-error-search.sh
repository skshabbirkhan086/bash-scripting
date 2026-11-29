#!/usr/bin/env bash
# 016 — Search application log errors
# Usage: 016-log-error-search.sh log_directory [regex=ERROR_or_FATAL]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='016-log-error-search.sh log_directory [regex=ERROR_or_FATAL]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require find grep zgrep
need 1 "$#"; dir "$1"; pattern=${2:-ERROR|FATAL}; bad=0
list=$(mktemp); trap 'rm -f -- "$list"' EXIT
find "$1" -type f \( -name '*.log' -o -name '*.log.gz' \) -print0 > "$list"
while IFS= read -r -d '' p; do
  if [[ $p == *.gz ]]; then cmd=zgrep; else cmd=grep; fi
  if "$cmd" -nHE -- "$pattern" "$p"; then :; else rc=$?; if ((rc>1)); then bad=1; fi; fi
done < "$list"
exit "$bad"
