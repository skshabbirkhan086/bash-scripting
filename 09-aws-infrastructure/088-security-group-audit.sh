#!/usr/bin/env bash
# 088 — Find internet-open security group rules
# Usage: 088-security-group-audit.sh 
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE=088-security-group-audit.sh
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require aws jq
aws ec2 describe-security-groups --output json | jq -r '(["group","name","protocol","from","to","cidr"],(.SecurityGroups[] as $g | $g.IpPermissions[] as $p | ($p.IpRanges[]?.CidrIp,$p.Ipv6Ranges[]?.CidrIpv6) | select(.=="0.0.0.0/0" or .=="::/0") | [$g.GroupId,$g.GroupName,$p.IpProtocol,($p.FromPort//"all"),($p.ToPort//"all"),.]))|@csv'
