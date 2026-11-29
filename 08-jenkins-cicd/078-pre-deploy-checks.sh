#!/usr/bin/env bash
# 078 — Pre-deployment readiness checks
# Usage: 078-pre-deploy-checks.sh namespace manifest.yaml dependency_health_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='078-pre-deploy-checks.sh namespace manifest.yaml dependency_health_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require kubectl curl
need 3 "$#"; file "$2"; k get namespace "$1" >/dev/null; k -n "$1" apply --dry-run=server -f "$2" >/dev/null; healthy "$3"; log INFO 'Preflight passed'
