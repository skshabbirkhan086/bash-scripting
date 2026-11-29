#!/usr/bin/env bash
# 150 — Controlled service remediation with cooldown and health validation
# Usage: 150-controlled-self-healing.sh service health_url state_directory [cooldown_seconds=900]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='150-controlled-self-healing.sh service health_url state_directory [cooldown_seconds=900]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require systemctl curl flock
need 3 "$#"; service=$1; url=$2; state=$3; cooldown=${4:-900}; positive "$cooldown"; [[ $service =~ ^[A-Za-z0-9_.@-]+$ && $service != -* ]] || die 'Invalid service name'; dir "$state"; [[ ! -L $state ]] || die 'State directory must not be a symlink'; [[ $service == "${ALLOWED_SERVICE:-}" ]] || die 'Set ALLOWED_SERVICE to exact lab service'; exec 9>"$state/$service.lock"; flock -n 9 || die 'Remediation already in progress'
if systemctl is-active --quiet -- "$service" && healthy "$url"; then log INFO 'Service healthy; no remediation'; exit 0; fi
require_apply; stamp="$state/$service.last-attempt"; last=0; if [[ -f $stamp ]]; then read -r last < "$stamp"; [[ $last =~ ^[0-9]{1,12}$ ]] || die 'Invalid state timestamp'; fi; now=$(date +%s); ((now-last>=cooldown)) || die 'Cooldown active; escalate to operator'; printf '%s\n' "$now" > "$stamp"; systemctl restart -- "$service"; retry 5 3 systemctl is-active --quiet -- "$service" && retry 5 3 healthy "$url" || die 'Remediation failed; escalate to operator'; log INFO 'Service recovered'
