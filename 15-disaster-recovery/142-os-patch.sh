#!/usr/bin/env bash
# 142 — Controlled Linux OS patching
# Usage: 142-os-patch.sh apt_or_dnf output_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='142-os-patch.sh apt_or_dnf output_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl
need 2 "$#"; ((EUID==0)) || die 'Run as root in lab'; new_path "$2"; mkdir -p -- "$2"; mode=$1
health() { { date -u; uptime; df -h; systemctl --failed --no-pager; } > "$1"; }
health "$2/before.txt"
case "$mode" in
 apt) require apt-get; apt-get -s upgrade > "$2/available.txt";;
 dnf) require dnf; if dnf check-update --security > "$2/available.txt"; then :; else rc=$?; ((rc==100)) || exit "$rc"; fi;; *) die "$USAGE";; esac
if [[ ${APPLY:-0} == 1 ]]; then [[ ${PATCH_WINDOW_APPROVED:-0} == 1 ]] || die 'Set PATCH_WINDOW_APPROVED=1 after snapshot and approval'; case "$mode" in apt) apt-get update; apt-get upgrade -y;; dnf) dnf upgrade --security -y;; esac; health "$2/after.txt"; if [[ -e /var/run/reboot-required ]]; then log WARN 'Reboot required; schedule separately'; fi; else log INFO 'Preview only; apt uses existing package indexes'; fi
