#!/usr/bin/env bash
# 089 — ALB target group health check
# Usage: 089-alb-target-health.sh target_group_arn
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='089-alb-target-health.sh target_group_arn'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
need 1 "$#"; data=$(aws elbv2 describe-target-health --target-group-arn "$1" --output json); jq -r '.TargetHealthDescriptions[]|[.Target.Id,.TargetHealth.State,(.TargetHealth.Reason//"")]|@tsv' <<< "$data"; jq -e '.TargetHealthDescriptions|length>0 and all(.[];.TargetHealth.State=="healthy")' <<< "$data" >/dev/null
