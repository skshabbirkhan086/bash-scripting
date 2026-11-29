#!/usr/bin/env bash
# 028 — SSH authorized-key fingerprint audit
# Usage: 028-ssh-key-audit.sh hosts.txt
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='028-ssh-key-audit.sh hosts.txt'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ssh
need 1 "$#"; file "$1"; bad=0
while IFS= read -r host || [[ -n $host ]]; do
 [[ -z $host || $host == \#* ]] && continue; [[ $host != -* && $host != *[[:space:]]* ]] || die 'Invalid host'
 printf '\n== %s ==\n' "$host"
 if ! ssh -n -o BatchMode=yes -o ConnectTimeout=5 -o StrictHostKeyChecking=yes -- "$host" 'if test -f "$HOME/.ssh/authorized_keys"; then ssh-keygen -lf "$HOME/.ssh/authorized_keys"; else echo "No authorized_keys"; fi'; then bad=1; fi
done < "$1"; exit "$bad"
