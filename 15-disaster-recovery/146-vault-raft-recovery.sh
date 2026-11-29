#!/usr/bin/env bash
# 146 — Vault integrated-storage Raft snapshot backup and restore
# Usage: 146-vault-raft-recovery.sh backup_or_restore snapshot.snap
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='146-vault-raft-recovery.sh backup_or_restore snapshot.snap'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require vault
need 2 "$#"; [[ -n ${VAULT_ADDR:-} ]] || die 'Set VAULT_ADDR'; case "$1" in
 backup) new_path "$2"; vault operator raft snapshot save "$2"; chmod 600 "$2"; vault operator raft snapshot inspect "$2";;
 restore) file "$2"; vault operator raft snapshot inspect "$2"; require_apply; [[ ${VAULT_RESTORE_TARGET:-} == "$VAULT_ADDR" ]] || die 'Confirm isolated VAULT_RESTORE_TARGET'; vault operator raft snapshot restore "$2"; vault status;;
 *) die "$USAGE";; esac
