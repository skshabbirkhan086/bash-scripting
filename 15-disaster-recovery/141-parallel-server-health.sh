#!/usr/bin/env bash
# 141 — Parallel SSH fleet health checks
# Usage: 141-parallel-server-health.sh hosts.txt output_directory [concurrency=4]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='141-parallel-server-health.sh hosts.txt output_directory [concurrency=4]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ssh xargs
need 2 "$#"; file "$1"; new_path "$2"; workers=${3:-4}; positive "$workers"; ((workers<=32)) || die 'Maximum concurrency 32'; mkdir -p -- "$2"; export REPORT_DIR=$(realpath -- "$2")
list=$(mktemp); trap 'rm -f -- "$list"' EXIT
while IFS= read -r host || [[ -n $host ]]; do [[ -z $host || $host == \#* ]] && continue; [[ $host =~ ^[A-Za-z0-9_.@-]+$ && $host != -* ]] || die 'Invalid host'; printf '%s\0' "$host"; done < "$1" > "$list"
xargs -0 -r -P "$workers" -n 1 bash -c 'host=$1; ssh -n -o BatchMode=yes -o StrictHostKeyChecking=yes -o ConnectTimeout=5 -- "$host" "hostname; uptime; free -h; df -h" > "$REPORT_DIR/$host.txt" 2>&1' _ < "$list"
