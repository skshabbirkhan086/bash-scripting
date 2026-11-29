#!/usr/bin/env bash
# 009 — Restart inactive application service
# Usage: 009-service-restart.sh service
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='009-service-restart.sh service'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl
need 1 "$#"; svc=$1
if systemctl is-active --quiet -- "$svc"; then log INFO "$svc already active"; exit 0; fi
require_apply
systemctl restart -- "$svc"
retry 5 2 systemctl is-active --quiet -- "$svc" || die "$svc did not become active"
log INFO "$svc active"
