#!/usr/bin/env bash
# 124 — Summarize Terraform planned changes
# Usage: 124-terraform-plan-report.sh plan.tfplan [terraform_directory=.]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='124-terraform-plan-report.sh plan.tfplan [terraform_directory=.]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform jq
need 1 "$#"; file "$1"; path=$(realpath -- "$1"); terraform -chdir="${2:-.}" show -json "$path" | jq -r '(["address","actions"],(.resource_changes[]?|[.address,(.change.actions|join("+"))]))|@csv'
