#!/usr/bin/env bash
# 130 — Apply an explicitly approved saved Terraform plan
# Usage: 130-terraform-approved-apply.sh directory plan.tfplan approved_sha256
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='130-terraform-approved-apply.sh directory plan.tfplan approved_sha256'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require terraform sha256sum
need 3 "$#"; dir "$1"; file "$2"; [[ $3 =~ ^[a-fA-F0-9]{64}$ ]] || die 'Invalid approved hash'; require_apply; [[ -n ${EXPECTED_TF_WORKSPACE:-} ]] || die 'Set EXPECTED_TF_WORKSPACE'; actual=$(terraform -chdir="$1" workspace show); [[ $actual == "$EXPECTED_TF_WORKSPACE" ]] || die 'Wrong workspace'; plan=$(realpath -- "$2"); tmp=$(mktemp); trap 'rm -f -- "$tmp"' EXIT; cp -- "$plan" "$tmp"; hash=$(sha256sum "$tmp"); [[ ${hash:0:64} == "${3,,}" ]] || die 'Plan hash mismatch'; terraform -chdir="$1" apply -input=false "$tmp"
