#!/usr/bin/env bash
# 020 — Incremental directory synchronization
# Usage: 020-incremental-backup.sh source_directory destination_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='020-incremental-backup.sh source_directory destination_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require rsync realpath
need 2 "$#"; dir "$1"; dir "$2"; src=$(realpath -- "$1"); dst=$(realpath -- "$2"); [[ $src != / && $dst != / && $src != "$dst" && $dst != "$src/"* && $src != "$dst/"* ]] || die 'Unsafe overlapping paths'
opts=(-a --itemize-changes); [[ ${APPLY:-0} == 1 ]] || opts+=(--dry-run)
rsync "${opts[@]}" -- "$src/" "$dst/"
