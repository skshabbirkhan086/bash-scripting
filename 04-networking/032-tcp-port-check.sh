#!/usr/bin/env bash
# 032 — TCP port connectivity check
# Usage: 032-tcp-port-check.sh host port
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='032-tcp-port-check.sh host port'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require nc timeout
need 2 "$#"; positive "$2"; (( $2<=65535 )) || die 'Invalid port'; [[ $1 != -* ]] || die 'Invalid host'
timeout 8 nc -z -v -w 5 "$1" "$2"
