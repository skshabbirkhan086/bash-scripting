#!/usr/bin/env bash
# 021 — Create Linux users from CSV
# Usage: 021-bulk-users.sh users.csv
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='021-bulk-users.sh users.csv'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require useradd getent
need 1 "$#"; file "$1"; require_apply; ((EUID==0)) || die 'Run as root in lab'
while IFS=, read -r username comment extra || [[ -n $username ]]; do
 [[ $username == username || -z $username ]] && continue
 [[ $username =~ ^[a-z_][a-z0-9_-]{0,30}$ && -z $extra ]] || die 'Invalid CSV row'
 if getent passwd "$username" >/dev/null; then log INFO "$username exists"; else useradd -m -c "${comment:-}" -- "$username"; fi
done < "$1"
