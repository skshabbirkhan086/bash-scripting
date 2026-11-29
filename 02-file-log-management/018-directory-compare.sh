#!/usr/bin/env bash
# 018 — Compare directory contents
# Usage: 018-directory-compare.sh directory_a directory_b
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='018-directory-compare.sh directory_a directory_b'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require diff
need 2 "$#"; dir "$1"; dir "$2"
diff -qr -- "$1" "$2"
