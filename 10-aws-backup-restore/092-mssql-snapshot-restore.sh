#!/usr/bin/env bash
# 092 — Restore RDS SQL Server snapshot and validate
# Usage: 092-mssql-snapshot-restore.sh snapshot_identifier new_db_identifier subnet_group security_group_id instance_class
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='092-mssql-snapshot-restore.sh snapshot_identifier new_db_identifier subnet_group security_group_id instance_class'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws
need 5 "$#"; aws_guard; engine=$(aws rds describe-db-snapshots --db-snapshot-identifier "$1" --query 'DBSnapshots[0].Engine' --output text); [[ $engine == sqlserver-* ]] || die 'Not a SQL Server snapshot'
aws rds restore-db-instance-from-db-snapshot --db-instance-identifier "$2" --db-snapshot-identifier "$1" --db-instance-class "$5" --db-subnet-group-name "$3" --vpc-security-group-ids "$4" --no-publicly-accessible >/dev/null
aws rds wait db-instance-available --db-instance-identifier "$2"; endpoint=$(aws rds describe-db-instances --db-instance-identifier "$2" --query 'DBInstances[0].Endpoint.Address' --output text); printf 'Restored endpoint: %s\n' "$endpoint"
if [[ -n ${SQLCMDUSER:-} && -n ${SQLCMDPASSWORD:-} ]]; then require sqlcmd; sqlcmd -S "$endpoint" -U "$SQLCMDUSER" -b -Q 'SELECT name FROM sys.databases;'; else log WARN 'SQL authentication/data validation still required'; fi
