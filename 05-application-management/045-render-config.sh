#!/usr/bin/env bash
# 045 — Render environment-based configuration
# Usage: 045-render-config.sh template output [variable_list]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='045-render-config.sh template output [variable_list]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require envsubst
need 2 "$#"; file "$1"; new_path "$2"; vars=${3:-'${APP_HOST} ${APP_PORT}'}
while IFS= read -r v; do [[ -v $v ]] || die "Unset environment variable: $v"; done < <(envsubst --variables "$vars")
envsubst "$vars" < "$1" > "$2"; log INFO 'Configuration rendered'
