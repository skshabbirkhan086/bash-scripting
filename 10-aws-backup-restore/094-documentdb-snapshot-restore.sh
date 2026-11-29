#!/usr/bin/env bash
# 094 — Restore DocumentDB cluster from snapshot
# Usage: 094-documentdb-snapshot-restore.sh snapshot_identifier new_cluster subnet_group security_group_id [instance_class=db.t3.medium]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='094-documentdb-snapshot-restore.sh snapshot_identifier new_cluster subnet_group security_group_id [instance_class=db.t3.medium]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws
need 4 "$#"; aws_guard; aws docdb restore-db-cluster-from-snapshot --db-cluster-identifier "$2" --snapshot-identifier "$1" --engine docdb --db-subnet-group-name "$3" --vpc-security-group-ids "$4" >/dev/null; aws docdb wait db-cluster-available --db-cluster-identifier "$2"
instance="$2-instance-1"; aws docdb create-db-instance --db-instance-identifier "$instance" --db-cluster-identifier "$2" --db-instance-class "${5:-db.t3.medium}" --engine docdb >/dev/null; aws docdb wait db-instance-available --db-instance-identifier "$instance"; aws docdb describe-db-clusters --db-cluster-identifier "$2" --query 'DBClusters[0].[Status,Endpoint,ReaderEndpoint]' --output table
