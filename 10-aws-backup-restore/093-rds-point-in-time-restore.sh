#!/usr/bin/env bash
# 093 — Restore RDS instance to a specified time
# Usage: 093-rds-point-in-time-restore.sh source_db target_db restore_time_utc subnet_group security_group_id
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='093-rds-point-in-time-restore.sh source_db target_db restore_time_utc subnet_group security_group_id'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws
need 5 "$#"; [[ $1 != "$2" ]] || die 'Target must differ'; [[ $3 =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z$ ]] || die 'Use UTC ISO timestamp'; aws_guard
aws rds restore-db-instance-to-point-in-time --source-db-instance-identifier "$1" --target-db-instance-identifier "$2" --restore-time "$3" --db-subnet-group-name "$4" --vpc-security-group-ids "$5" --no-publicly-accessible >/dev/null; aws rds wait db-instance-available --db-instance-identifier "$2"; aws rds describe-db-instances --db-instance-identifier "$2" --query 'DBInstances[0].[DBInstanceStatus,Endpoint.Address]' --output table
