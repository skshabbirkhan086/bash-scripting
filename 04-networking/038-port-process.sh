#!/usr/bin/env bash
# 038 — Find process listening on port
# Usage: 038-port-process.sh port
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='038-port-process.sh port'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ss
need 1 "$#"; positive "$1"; (($1<=65535)) || die 'Invalid port'; ss -lntup "sport = :$1"
