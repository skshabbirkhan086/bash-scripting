#!/usr/bin/env bash
# 090 — Multi-account AWS inventory using profiles
# Usage: 090-multi-account-inventory.sh profiles.txt region
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='090-multi-account-inventory.sh profiles.txt region'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 2 "$#"; file "$1"; printf 'profile,account,region,ec2,ebs,rds\n'
while IFS= read -r p || [[ -n $p ]]; do [[ -z $p || $p == \#* ]] && continue; account=$(aws --profile "$p" sts get-caller-identity --query Account --output text); ec2=$(aws --profile "$p" --region "$2" ec2 describe-instances --output json | jq '[.Reservations[].Instances[]]|length'); ebs=$(aws --profile "$p" --region "$2" ec2 describe-volumes --output json | jq '.Volumes|length'); rds=$(aws --profile "$p" --region "$2" rds describe-db-instances --output json | jq '.DBInstances|length'); printf '%s,%s,%s,%s,%s,%s\n' "$p" "$account" "$2" "$ec2" "$ebs" "$rds"; done < "$1"
