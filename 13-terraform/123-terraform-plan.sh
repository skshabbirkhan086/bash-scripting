#!/usr/bin/env bash
# 123 — Create saved Terraform plan
# Usage: 123-terraform-plan.sh directory output.tfplan [variables.tfvars]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='123-terraform-plan.sh directory output.tfplan [variables.tfvars]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform realpath
need 2 "$#"; dir "$1"; out=$(realpath -m -- "$2"); new_path "$out"; opts=(); if [[ -n ${3:-} ]]; then file "$3"; opts=(-var-file="$(realpath -- "$3")"); fi; terraform -chdir="$1" plan -input=false -out="$out" "${opts[@]}"; chmod 600 "$out"
