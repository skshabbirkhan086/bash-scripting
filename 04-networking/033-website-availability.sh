#!/usr/bin/env bash
# 033 — Website availability monitor
# Usage: 033-website-availability.sh url [attempts=3]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='033-website-availability.sh url [attempts=3]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl
need 1 "$#"; attempts=${2:-3}; positive "$attempts"
retry "$attempts" 2 healthy "$1" || die 'Website unavailable'; log INFO 'Website reachable'
