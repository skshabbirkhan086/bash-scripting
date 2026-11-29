#!/usr/bin/env bash
# 125 — Detect Terraform drift
# Usage: 125-terraform-drift.sh directory [variables.tfvars]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='125-terraform-drift.sh directory [variables.tfvars]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform
need 1 "$#"; dir "$1"; opts=(); if [[ -n ${2:-} ]]; then file "$2"; opts=(-var-file="$(realpath -- "$2")"); fi
if terraform -chdir="$1" plan -refresh-only -detailed-exitcode -input=false "${opts[@]}"; then log INFO 'No drift'; else rc=$?; if ((rc==2)); then log WARN 'Drift detected'; else log ERROR 'Plan failed'; fi; exit "$rc"; fi
