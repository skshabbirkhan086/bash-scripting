#!/usr/bin/env bash
# 074 — Poll Jenkins build status
# Usage: 074-jenkins-job-status.sh jenkins_build_url [attempts=60]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='074-jenkins-job-status.sh jenkins_build_url [attempts=60]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl jq
need 1 "$#"; max=${2:-60}; positive "$max"
for ((i=1;i<=max;i++)); do data=$(http "${1%/}/api/json?tree=building,result"); if jq -e '.building == false' <<< "$data" >/dev/null; then result=$(jq -r '.result' <<< "$data"); echo "$result"; [[ $result == SUCCESS ]]; exit; fi; sleep 5; done
die 'Build status timed out'
