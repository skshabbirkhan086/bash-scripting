#!/usr/bin/env bash
# 147 — Consul snapshot backup and restore
# Usage: 147-consul-snapshot-recovery.sh backup_or_restore snapshot.snap
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='147-consul-snapshot-recovery.sh backup_or_restore snapshot.snap'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require consul
need 2 "$#"; [[ -n ${CONSUL_HTTP_ADDR:-} ]] || die 'Set CONSUL_HTTP_ADDR'; case "$1" in
 backup) new_path "$2"; consul snapshot save "$2"; chmod 600 "$2"; consul snapshot inspect "$2";;
 restore) file "$2"; consul snapshot inspect "$2"; require_apply; [[ ${CONSUL_RESTORE_TARGET:-} == "$CONSUL_HTTP_ADDR" ]] || die 'Confirm isolated CONSUL_RESTORE_TARGET'; consul snapshot restore "$2"; consul members;;
 *) die "$USAGE";; esac
