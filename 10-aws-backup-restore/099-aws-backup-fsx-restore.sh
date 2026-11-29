#!/usr/bin/env bash
# 099 — Restore FSx Windows recovery point using AWS Backup
# Usage: 099-aws-backup-fsx-restore.sh recovery_point_arn restore_role_arn metadata.json
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='099-aws-backup-fsx-restore.sh recovery_point_arn restore_role_arn metadata.json'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 3 "$#"; source "$(dirname -- "${BASH_SOURCE[0]}")/../common/aws-backup.sh"; backup_restore FSx "$1" "$2" "$3"; aws fsx describe-file-systems --file-system-ids "${RESTORED_ARN##*/}" --query 'FileSystems[0].[FileSystemId,Lifecycle,DNSName]' --output table
