#!/usr/bin/env bash
# 037 — Validate DNS resolution
# Usage: 037-dns-validation.sh hostname [hostname ...]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='037-dns-validation.sh hostname [hostname ...]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require dig
need 1 "$#"; bad=0
for host in "$@"; do
 [[ $host =~ ^[A-Za-z0-9_.-]+$ && $host != -* ]] || die 'Invalid hostname'
 a=$(dig +time=3 +tries=1 +short "$host" A); aaaa=$(dig +time=3 +tries=1 +short "$host" AAAA)
 printf '%s\n%s\n%s\n' "$host" "$a" "$aaaa"
 if ! grep -Eq '^[0-9]+(\.[0-9]+){3}$|^[0-9a-fA-F:]+:[0-9a-fA-F:]+$' <<< "$a"$'\n'"$aaaa"; then bad=1; fi
done; exit "$bad"
