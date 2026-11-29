#!/usr/bin/env bash
# 077 — Check SonarQube analysis quality gate
# Usage: 077-sonarqube-quality-gate.sh sonar_base_url report-task.txt [attempts=60]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='077-sonarqube-quality-gate.sh sonar_base_url report-task.txt [attempts=60]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 2 "$#"; file "$2"; task=$(sed -n 's/^ceTaskId=//p' "$2"); [[ $task =~ ^[A-Za-z0-9_-]+$ ]] || die 'Invalid ceTaskId'; max=${3:-60}; positive "$max"
for ((i=1;i<=max;i++)); do
 data=$(http --get --data-urlencode "id=$task" "${1%/}/api/ce/task"); status=$(jq -r '.task.status' <<< "$data")
 case "$status" in SUCCESS) analysis=$(jq -er '.task.analysisId' <<< "$data"); http --get --data-urlencode "analysisId=$analysis" "${1%/}/api/qualitygates/project_status" | jq -e '.projectStatus.status == "OK"'; exit;; FAILED|CANCELED) die "Analysis $status";; PENDING|IN_PROGRESS) sleep 5;; *) die "Unknown task status: $status";; esac
done; die 'Analysis timed out'
