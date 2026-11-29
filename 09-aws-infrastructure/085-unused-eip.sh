#!/usr/bin/env bash
# 085 — Find unassociated Elastic IPs
# Usage: 085-unused-eip.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=085-unused-eip.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
aws ec2 describe-addresses --output json | jq -r '(["allocation_id","public_ip"],(.Addresses[]|select(.AssociationId==null)|[.AllocationId,.PublicIp]))|@csv'
