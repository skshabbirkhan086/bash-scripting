#!/usr/bin/env bash
# 043 — Application service control
# Usage: 043-service-control.sh start_or_stop_or_restart_or_status service
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='043-service-control.sh start_or_stop_or_restart_or_status service'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl
need 2 "$#"; action=$1; svc=$2
case "$action" in start|stop|restart) require_apply; systemctl "$action" -- "$svc";; status) systemctl status --no-pager -- "$svc";; *) die "$USAGE";; esac
