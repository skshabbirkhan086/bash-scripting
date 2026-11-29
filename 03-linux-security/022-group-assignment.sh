#!/usr/bin/env bash
# 022 — Create group and assign users
# Usage: 022-group-assignment.sh group user [user ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='022-group-assignment.sh group user [user ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require groupadd usermod getent
need 2 "$#"; group=$1; shift; [[ $group =~ ^[a-z_][a-z0-9_-]{0,30}$ ]] || die 'Invalid group'
for u in "$@"; do getent passwd "$u" >/dev/null || die "Unknown user: $u"; done
require_apply; ((EUID==0)) || die 'Run as root in lab'
getent group "$group" >/dev/null || groupadd -- "$group"
for u in "$@"; do usermod -aG "$group" -- "$u"; id "$u"; done
