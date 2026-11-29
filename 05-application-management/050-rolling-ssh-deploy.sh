#!/usr/bin/env bash
# 050 — Sequential deployment across EC2 hosts
# Usage: 050-rolling-ssh-deploy.sh hosts.txt local_artifact remote_release_directory remote_deploy_script
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='050-rolling-ssh-deploy.sh hosts.txt local_artifact remote_release_directory remote_deploy_script'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require ssh scp
need 4 "$#"; file "$1"; file "$2"; [[ $3 =~ ^/[A-Za-z0-9_./-]+$ && $4 =~ ^/[A-Za-z0-9_./-]+$ ]] || die 'Use simple absolute remote paths'; artifact=$(basename -- "$2"); [[ $artifact =~ ^[A-Za-z0-9_.-]+$ ]] || die 'Invalid artifact filename'; require_apply
while IFS= read -r host || [[ -n $host ]]; do
 [[ -z $host || $host == \#* ]] && continue; [[ $host =~ ^[A-Za-z0-9_.@-]+$ && $host != -* ]] || die 'Invalid host'
 scp -o BatchMode=yes -o StrictHostKeyChecking=yes -- "$2" "$host:$3/$artifact"
 ssh -n -o BatchMode=yes -o StrictHostKeyChecking=yes -- "$host" "$4" "$3/$artifact"
 log INFO "Deployment hook succeeded: $host"
done < "$1"
