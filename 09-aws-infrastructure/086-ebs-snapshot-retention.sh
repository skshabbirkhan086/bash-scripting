#!/usr/bin/env bash
# 086 — Create EBS snapshot and review expired snapshots
# Usage: 086-ebs-snapshot-retention.sh volume_id [retention_days=30]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='086-ebs-snapshot-retention.sh volume_id [retention_days=30]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 1 "$#"; [[ $1 =~ ^vol-[a-f0-9]+$ ]] || die 'Invalid volume ID'; days=${2:-30}; positive "$days"; aws_guard
snap=$(aws ec2 create-snapshot --volume-id "$1" --description 'DevOps Bash lab' --tag-specifications 'ResourceType=snapshot,Tags=[{Key=ManagedBy,Value=devops-bash-lab}]' --query SnapshotId --output text); aws ec2 wait snapshot-completed --snapshot-ids "$snap"; printf 'Created %s\n' "$snap"; cutoff=$(date -u -d "$days days ago" +%Y-%m-%d)
aws ec2 describe-snapshots --owner-ids self --filters "Name=volume-id,Values=$1" Name=tag:ManagedBy,Values=devops-bash-lab --output json | jq -r --arg cutoff "$cutoff" '.Snapshots[]|select(.StartTime[0:10]<$cutoff)|[.SnapshotId,.StartTime]|@tsv'
