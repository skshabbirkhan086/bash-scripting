#!/usr/bin/env bash
# 097 — Restore EBS recovery point using AWS Backup
# Usage: 097-aws-backup-ebs-restore.sh recovery_point_arn restore_role_arn metadata.json
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='097-aws-backup-ebs-restore.sh recovery_point_arn restore_role_arn metadata.json'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 3 "$#"; source "$(dirname -- "${BASH_SOURCE[0]}")/../common/aws-backup.sh"; backup_restore EBS "$1" "$2" "$3"; aws ec2 describe-volumes --volume-ids "${RESTORED_ARN##*/}" --query 'Volumes[0].[VolumeId,State,AvailabilityZone,Size,Encrypted]' --output table
