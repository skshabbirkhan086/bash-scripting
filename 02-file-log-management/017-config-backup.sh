#!/usr/bin/env bash
# 017 — Timestamped configuration backup
# Usage: 017-config-backup.sh source_file backup_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='017-config-backup.sh source_file backup_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require cp sha256sum
need 2 "$#"; file "$1"; dir "$2"; dest="$2/$(basename -- "$1").$(date -u +%Y%m%dT%H%M%S)"; new_path "$dest"; new_path "$dest.sha256"
cp -- "$1" "$dest"; chmod 600 "$dest"; sha256sum -- "$dest" > "$dest.sha256"; sha256sum -c "$dest.sha256"
