#!/usr/bin/env bash
# 040 — Database TCP connectivity
# Usage: 040-database-connectivity.sh db_host db_port [attempts=3]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='040-database-connectivity.sh db_host db_port [attempts=3]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require nc timeout
need 2 "$#"; positive "$2"; (($2<=65535)) || die 'Invalid port'; [[ $1 != -* ]] || die 'Invalid host'
retry "${3:-3}" 2 timeout 8 nc -z -w 5 "$1" "$2" || die 'Database TCP connection failed'
log INFO 'Database TCP reachable'
