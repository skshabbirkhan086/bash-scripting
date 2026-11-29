#!/usr/bin/env bash
# 084 — Find unattached EBS volumes
# Usage: 084-unused-ebs.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=084-unused-ebs.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
aws ec2 describe-volumes --filters Name=status,Values=available --output json | jq -r '(["volume","size_gib","type","created"],(.Volumes[]|[.VolumeId,.Size,.VolumeType,.CreateTime]))|@csv'
