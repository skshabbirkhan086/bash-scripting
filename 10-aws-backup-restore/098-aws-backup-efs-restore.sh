#!/usr/bin/env bash
# 098 — Restore EFS recovery point using AWS Backup
# Usage: 098-aws-backup-efs-restore.sh recovery_point_arn restore_role_arn metadata.json
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='098-aws-backup-efs-restore.sh recovery_point_arn restore_role_arn metadata.json'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 3 "$#"; file "$3"; jq -e '.newFileSystem == "true"' "$3" >/dev/null || die 'Lab requires newFileSystem=true'; source "$(dirname -- "${BASH_SOURCE[0]}")/../common/aws-backup.sh"; backup_restore EFS "$1" "$2" "$3"; printf 'Restored resource: %s\n' "$RESTORED_ARN"
