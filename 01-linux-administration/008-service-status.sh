#!/usr/bin/env bash
# 008 — Linux service status check
# Usage: 008-service-status.sh service [service ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='008-service-status.sh service [service ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl
need 1 "$#"; bad=0
for svc in "$@"; do if systemctl is-active --quiet -- "$svc"; then printf '%s active\n' "$svc"; else printf '%s NOT ACTIVE\n' "$svc"; bad=1; fi; done
exit "$bad"
