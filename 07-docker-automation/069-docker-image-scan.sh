#!/usr/bin/env bash
# 069 — Scan image vulnerabilities
# Usage: 069-docker-image-scan.sh image [severity=HIGH,CRITICAL]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='069-docker-image-scan.sh image [severity=HIGH,CRITICAL]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require trivy
need 1 "$#"; trivy image --exit-code 1 --severity "${2:-HIGH,CRITICAL}" --no-progress "$1"
