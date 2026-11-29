#!/usr/bin/env bash
# 034 — HTTP response status check
# Usage: 034-http-status.sh url [expected=200]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='034-http-status.sh url [expected=200]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require curl
need 1 "$#"; expected=${2:-200}; [[ $expected =~ ^[1-5][0-9]{2}$ ]] || die 'Invalid HTTP status'
actual=$(curl --silent --show-error --connect-timeout 5 --max-time 15 -o /dev/null -w '%{http_code}' -- "$1")
printf 'Expected %s; actual %s\n' "$expected" "$actual"; [[ $actual == "$expected" ]]
