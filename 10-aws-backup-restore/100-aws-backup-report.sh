#!/usr/bin/env bash
# 100 — AWS Backup and restore job status report
# Usage: 100-aws-backup-report.sh [days=7] [output_directory=backup-report]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='100-aws-backup-report.sh [days=7] [output_directory=backup-report]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
days=${1:-7}; positive "$days"; out=${2:-backup-report}; new_path "$out"; mkdir -p -- "$out"; since=$(date -u -d "$days days ago" +%FT%TZ)
aws backup list-backup-jobs --by-created-after "$since" --output json > "$out/backups.json"; aws backup list-restore-jobs --by-created-after "$since" --output json > "$out/restores.json"
jq -r '.BackupJobs[]|[.BackupJobId,.ResourceType,.State]|@tsv' "$out/backups.json"; jq -r '.RestoreJobs[]|[.RestoreJobId,.ResourceType,.Status]|@tsv' "$out/restores.json"; jq -e 'all(.BackupJobs[];.State!="FAILED" and .State!="ABORTED" and .State!="EXPIRED" and .State!="PARTIAL")' "$out/backups.json" >/dev/null && jq -e 'all(.RestoreJobs[];.Status!="FAILED" and .Status!="ABORTED")' "$out/restores.json" >/dev/null
