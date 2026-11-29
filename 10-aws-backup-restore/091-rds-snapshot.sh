#!/usr/bin/env bash
# 091 — Create and verify RDS DB snapshot
# Usage: 091-rds-snapshot.sh source_db_instance new_snapshot_identifier
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='091-rds-snapshot.sh source_db_instance new_snapshot_identifier'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws
need 2 "$#"; aws_guard; aws rds create-db-snapshot --db-instance-identifier "$1" --db-snapshot-identifier "$2" >/dev/null; aws rds wait db-snapshot-available --db-snapshot-identifier "$2"; aws rds describe-db-snapshots --db-snapshot-identifier "$2" --query 'DBSnapshots[0].[DBSnapshotIdentifier,Status,SnapshotCreateTime]' --output table
