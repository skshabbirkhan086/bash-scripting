#!/usr/bin/env bash
# 013 — Rotate a closed or quiesced log by size
# Usage: 013-rotate-log.sh logfile [size_mib=10]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='013-rotate-log.sh logfile [size_mib=10]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require stat gzip flock
need 1 "$#"; path=$1; file "$path"; [[ ! -L $path ]] || die 'Symlink not allowed'; limit=${2:-10}; positive "$limit"
exec 9>"$path.rotate.lock"; flock -n 9 || die 'Another rotation is active'
size=$(stat -c %s -- "$path"); ((size >= limit*1024*1024)) || { log INFO 'Below threshold'; exit 0; }
require_apply; [[ ${LOG_WRITER_STOPPED:-0} == 1 ]] || die 'Stop writer and set LOG_WRITER_STOPPED=1'
archive="$path.$(date -u +%Y%m%dT%H%M%S).gz"; new_path "$archive"
gzip -c -- "$path" > "$archive"; gzip -t -- "$archive"; : > "$path"
log INFO "Rotated to $archive"
