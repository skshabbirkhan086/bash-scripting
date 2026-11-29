#!/usr/bin/env bash
# 073 — Trigger Jenkins job through API
# Usage: 073-jenkins-trigger.sh jenkins_job_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='073-jenkins-trigger.sh jenkins_job_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl
need 1 "$#"; require_apply; [[ -n ${CURL_CONFIG:-} ]] || die 'Set CURL_CONFIG for Jenkins API authentication'
http -X POST -D - -o /dev/null "${1%/}/build"
