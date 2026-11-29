#!/usr/bin/env bash
# 026 — Insecure file permissions audit
# Usage: 026-permission-audit.sh directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='026-permission-audit.sh directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require find
need 1 "$#"; dir "$1"; find "$1" -xdev \( -type f -o -type d \) -perm -0002 -printf '%m %u:%g %p\n'
