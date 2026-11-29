#!/usr/bin/env bash
# 138 — Send custom monitoring webhook notification
# Usage: 138-monitoring-webhook.sh severity message
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='138-monitoring-webhook.sh severity message'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 2 "$#"; [[ -n ${WEBHOOK_URL:-} ]] || die 'Set WEBHOOK_URL'; payload=$(jq -nc --arg text "[$1] $2" '{text:$text}'); http -X POST -H 'Content-Type: application/json' --data-binary "$payload" "$WEBHOOK_URL" >/dev/null; log INFO 'Alert sent'
