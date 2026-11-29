#!/usr/bin/env bash
# 129 — Import existing resource into Terraform state
# Usage: 129-terraform-import.sh directory resource_address provider_resource_id
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='129-terraform-import.sh directory resource_address provider_resource_id'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform
need 3 "$#"; dir "$1"; require_apply; [[ -n ${EXPECTED_TF_WORKSPACE:-} ]] || die 'Set EXPECTED_TF_WORKSPACE'; actual=$(terraform -chdir="$1" workspace show); [[ $actual == "$EXPECTED_TF_WORKSPACE" ]] || die 'Wrong workspace'; terraform -chdir="$1" import -input=false "$2" "$3"; terraform -chdir="$1" state list
