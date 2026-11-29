#!/usr/bin/env bash
# 095 — Restore DynamoDB backup and check a known item
# Usage: 095-dynamodb-restore.sh backup_arn new_table key.json
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='095-dynamodb-restore.sh backup_arn new_table key.json'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 3 "$#"; file "$3"; jq -e 'type=="object" and length>0' "$3" >/dev/null; aws_guard; aws dynamodb restore-table-from-backup --target-table-name "$2" --backup-arn "$1" >/dev/null; aws dynamodb wait table-exists --table-name "$2"; aws dynamodb get-item --table-name "$2" --key "file://$3" --consistent-read --output json | jq -e '.Item | objects'
