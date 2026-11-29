#!/usr/bin/env bash
# 057 — Validate conventional commit message
# Usage: 057-commit-message.sh commit_message_file
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='057-commit-message.sh commit_message_file'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require grep
need 1 "$#"; file "$1"; IFS= read -r line < "$1" || [[ -n $line ]]
if [[ $line =~ ^(feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert)(\([a-zA-Z0-9._/-]+\))?!?:[[:space:]][^[:space:]].*$ ]]; then log INFO 'Commit message accepted'; else die 'Use type(scope): description'; fi
