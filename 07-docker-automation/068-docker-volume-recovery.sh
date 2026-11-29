#!/usr/bin/env bash
# 068 — Backup and restore Docker volume
# Usage: 068-docker-volume-recovery.sh backup_or_restore volume archive.tar.gz
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='068-docker-volume-recovery.sh backup_or_restore volume archive.tar.gz'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker tar realpath
need 3 "$#"; action=$1; volume=$2; archive=$(realpath -m -- "$3"); [[ $volume =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || die 'Invalid volume'; docker volume inspect "$volume" >/dev/null; [[ ${VOLUME_QUIESCED:-0} == 1 ]] || die 'Quiesce all writers and set VOLUME_QUIESCED=1'; [[ -z $(docker ps -q --filter "volume=$volume") ]] || die 'Volume attached to running container'
case "$action" in
 backup) new_path "$archive"; docker run --rm -v "$volume:/data:ro" alpine tar -C /data -czf - . > "$archive"; tar -tzf "$archive" >/dev/null;;
 restore) require_apply; file "$archive"; tar -tzf "$archive" >/dev/null; docker run --rm -i -v "$volume:/data" alpine sh -ec 'test -z "$(ls -A /data)"; tar -C /data -xzf -' < "$archive";;
 *) die "$USAGE";; esac
