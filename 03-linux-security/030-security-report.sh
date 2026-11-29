#!/usr/bin/env bash
# 030 — Linux baseline security report
# Usage: 030-security-report.sh [output=security-report.txt]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='030-security-report.sh [output=security-report.txt]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ss stat getent
out=${1:-security-report.txt}; new_path "$out"
{ date -u; printf '\nUID 0 accounts:\n'; getent passwd | awk -F: '$3==0{print $1}'; printf '\nListeners:\n'; ss -lntu; for p in /etc/passwd /etc/shadow /etc/ssh/sshd_config; do if [[ -e $p ]]; then stat -c '%a %U:%G %n' "$p"; fi; done; } > "$out"
log INFO "Report: $out"
