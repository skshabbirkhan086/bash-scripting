#!/usr/bin/env bash
# 082 — EC2 inventory across regions
# Usage: 082-ec2-inventory.sh region [region ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='082-ec2-inventory.sh region [region ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 1 "$#"; printf 'region,instance_id,state,type,private_ip\n'
for region in "$@"; do aws ec2 describe-instances --region "$region" --output json | jq -r --arg r "$region" '.Reservations[].Instances[] | [$r,.InstanceId,.State.Name,.InstanceType,(.PrivateIpAddress//"")] | @csv'; done
