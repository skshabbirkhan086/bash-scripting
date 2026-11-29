#!/usr/bin/env bash
# 039 — Network interface and routing report
# Usage: 039-network-report.sh [output=network-report.txt]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='039-network-report.sh [output=network-report.txt]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ip ss
out=${1:-network-report.txt}; new_path "$out"
{ date -u; ip -brief address; ip route show; ip -6 route show; ss -s; } > "$out"
log INFO "Report: $out"
