#!/usr/bin/env bash
# 126 — Scan Terraform IaC using Checkov
# Usage: 126-terraform-checkov.sh directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='126-terraform-checkov.sh directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require checkov
need 1 "$#"; dir "$1"; checkov -d "$1" --framework terraform --compact
