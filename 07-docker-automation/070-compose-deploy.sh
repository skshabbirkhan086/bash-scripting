#!/usr/bin/env bash
# 070 — Deploy Docker Compose application
# Usage: 070-compose-deploy.sh compose.yaml project_name
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='070-compose-deploy.sh compose.yaml project_name'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require docker
need 2 "$#"; file "$1"; docker compose -f "$1" -p "$2" config --quiet; require_apply; docker compose -f "$1" -p "$2" up -d --wait --wait-timeout 120; docker compose -f "$1" -p "$2" ps
