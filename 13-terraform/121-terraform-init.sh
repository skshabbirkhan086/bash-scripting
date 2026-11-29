#!/usr/bin/env bash
# 121 — Initialize Terraform environment directories
# Usage: 121-terraform-init.sh directory [directory ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='121-terraform-init.sh directory [directory ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform
need 1 "$#"; for d in "$@"; do dir "$d"; terraform -chdir="$d" init -input=false; done
