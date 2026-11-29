#!/usr/bin/env bash
# 025 — Audit sudo privileges
# Usage: 025-sudo-audit.sh [user ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='025-sudo-audit.sh [user ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require sudo getent awk
((EUID==0)) || die 'Run as root for audit'
if (($#==0)); then mapfile -t users < <(getent passwd | awk -F: '$3>=1000 && $3<65534{print $1}'); else users=("$@"); fi
for u in "${users[@]}"; do printf '\n== %s ==\n' "$u"; if ! sudo -n -l -U "$u"; then log WARN "No access or policy query failed: $u"; fi; done
