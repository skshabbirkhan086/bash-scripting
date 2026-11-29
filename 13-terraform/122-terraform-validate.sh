#!/usr/bin/env bash
# 122 — Check Terraform formatting and validity
# Usage: 122-terraform-validate.sh directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='122-terraform-validate.sh directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform
need 1 "$#"; dir "$1"; terraform -chdir="$1" fmt -check -recursive -diff; terraform -chdir="$1" validate
