#!/usr/bin/env bash
# 080 — Send CI/CD status webhook
# Usage: 080-pipeline-notify.sh success_or_failure application environment build_id
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='080-pipeline-notify.sh success_or_failure application environment build_id'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 4 "$#"; [[ $1 == success || $1 == failure ]] || die 'Invalid status'; [[ -n ${WEBHOOK_URL:-} ]] || die 'Set WEBHOOK_URL'; payload=$(jq -nc --arg text "CI/CD $1: $2 ($3), build $4" '{text:$text}')
http -X POST -H 'Content-Type: application/json' --data-binary "$payload" "$WEBHOOK_URL" >/dev/null; log INFO 'Notification sent'
