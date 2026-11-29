#!/usr/bin/env bash
# 010 — OS and hardware inventory
# Usage: 010-hardware-inventory.sh [output=inventory.txt]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='010-hardware-inventory.sh [output=inventory.txt]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require uname lscpu lsblk
out=${1:-inventory.txt}; new_path "$out"
{ date -u; uname -a; cat /etc/os-release; lscpu; lsblk -o NAME,SIZE,TYPE,FSTYPE,MOUNTPOINT; } > "$out"
log INFO "Inventory: $out"
