#!/usr/bin/env bash
# 011 — Remove expired files safely
# Usage: 011-old-file-cleanup.sh directory [days=30]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='011-old-file-cleanup.sh directory [days=30]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require find realpath
need 1 "$#"; target=$(cleanup_dir "$1"); days=${2:-30}; positive "$days"
find "$target" -xdev -type f -mtime "+$days" -print
if [[ ${APPLY:-0} == 1 ]]; then find "$target" -xdev -type f -mtime "+$days" -delete; else log INFO 'Preview only; APPLY=1 enables deletion'; fi
