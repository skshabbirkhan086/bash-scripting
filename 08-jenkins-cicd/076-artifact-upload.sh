#!/usr/bin/env bash
# 076 — Upload artifact to Nexus raw or S3
# Usage: 076-artifact-upload.sh nexus_or_s3 source_file destination_url
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='076-artifact-upload.sh nexus_or_s3 source_file destination_url'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl
need 3 "$#"; file "$2"; require_apply
case "$1" in nexus) [[ -n ${CURL_CONFIG:-} ]] || die 'Set CURL_CONFIG'; http --upload-file "$2" "$3";; s3) require aws; aws_guard; [[ $3 == s3://* && $3 != */ ]] || die 'Use full object URI'; aws s3 cp "$2" "$3" --only-show-errors;; *) die "$USAGE";; esac
