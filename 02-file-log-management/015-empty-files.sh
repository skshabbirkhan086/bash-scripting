#!/usr/bin/env bash
# 015 — Find empty files and directories
# Usage: 015-empty-files.sh directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='015-empty-files.sh directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require find
need 1 "$#"; dir "$1"
find "$1" -xdev \( -type f -o -type d \) -empty -print
