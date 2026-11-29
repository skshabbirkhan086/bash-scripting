#!/usr/bin/env bash
# Local functional checks and isolated mock tests. Never invokes real cloud APIs.
set -Eeuo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
tmp=$(mktemp -d)
server_pid=''
cleanup() { if [[ -n $server_pid ]]; then kill "$server_pid" 2>/dev/null || true; wait "$server_pid" 2>/dev/null || true; fi; rm -rf -- "$tmp"; }
trap cleanup EXIT
export APPLY=0
unset CURL_CONFIG KUBE_CONTEXT EXPECTED_AWS_ACCOUNT HTTP_TIMEOUT || true
count=0
script() { local n=$1; shift; local -a matches=("$root"/[0-9]*-*/"$n"-*.sh); [[ ${#matches[@]} == 1 && -f ${matches[0]} ]] || return 99; bash "${matches[0]}" "$@"; }
pass() { count=$((count+1)); printf 'PASS %s\n' "$1"; }
ok() { local name=$1; shift; if "$@" > "$tmp/test-output" 2>&1; then pass "$name"; else cat "$tmp/test-output"; echo "FAIL $name" >&2; exit 1; fi; }
fail() { local name=$1; shift; if "$@" > "$tmp/test-output" 2>&1; then echo "FAIL expected nonzero: $name" >&2; exit 1; else pass "$name"; fi; }
for tool in python3 git jq curl rsync envsubst; do command -v "$tool" >/dev/null || { echo "Missing test dependency: $tool"; exit 1; }; done
mkdir -p "$tmp/logs" "$tmp/dst" "$tmp/backup" "$tmp/repos"
cp "$root/examples/files/app.log" "$tmp/logs/app.log"
touch -d '45 days ago' "$tmp/logs/old.log"
printf 'data' > "$tmp/logs/new.log"
ok '001 CPU sample' script 001 100 1
fail '001 invalid threshold' script 001 101 1
ok '002 memory sample' script 002 100
ok '003 disk monitor' script 003 100
ok '004 inode monitor' script 004 100
ok '005 memory process list' script 005 3
ok '006 CPU process list' script 006 3
ok '007 health report' script 007 "$tmp/health.txt"
fail '007 refuses output overwrite' script 007 "$tmp/health.txt"
ok '011 cleanup preview' script 011 "$tmp/logs" 30
[[ -f $tmp/logs/old.log ]]; pass '011 preview preserves data'
ok '012 log archive' script 012 "$tmp/logs" "$tmp/logs.tar.gz" 7
tar -tzf "$tmp/logs.tar.gz" | grep -F 'old.log' >/dev/null; pass '012 archive contains expired log'
export APPLY=1
ok '011 approved cleanup' script 011 "$tmp/logs" 30
export APPLY=0
[[ ! -e $tmp/logs/old.log && -f $tmp/logs/new.log ]]; pass '011 removes only expired fixture'
ok '014 largest files' script 014 "$tmp/logs" 2
ok '015 empty files' script 015 "$tmp/logs"
ok '016 log error search' script 016 "$tmp/logs"
grep -F 'simulated database timeout' "$tmp/test-output" >/dev/null; pass '016 expected error found'
ok '017 config backup' script 017 "$tmp/logs/new.log" "$tmp/backup"
ok '019 checksum baseline' script 019 init "$tmp/logs/new.log" "$tmp/checksum"
ok '019 checksum match' script 019 check "$tmp/logs/new.log" "$tmp/checksum"
echo change >> "$tmp/logs/new.log"
fail '019 checksum detects change' script 019 check "$tmp/logs/new.log" "$tmp/checksum"
ok '020 rsync preview' script 020 "$tmp/logs" "$tmp/dst"
[[ ! -e $tmp/dst/new.log ]]; pass '020 dry-run preserves target'
export APPLY=1
ok '020 rsync copy' script 020 "$tmp/logs" "$tmp/dst"
export APPLY=0
ok '018 equal directories' script 018 "$tmp/logs" "$tmp/dst"
echo difference >> "$tmp/dst/new.log"
fail '018 detects directory differences' script 018 "$tmp/logs" "$tmp/dst"
export APP_HOST=localhost APP_PORT=8080
ok '045 render configuration' script 045 "$root/examples/application/app.conf.template" "$tmp/app.conf"
grep -Fx 'port=8080' "$tmp/app.conf" >/dev/null; pass '045 substituted environment variable'
ok '057 valid commit message' script 057 "$root/examples/git/commit-message.txt"
echo 'invalid' > "$tmp/message"; fail '057 invalid commit message' script 057 "$tmp/message"
git init -q -b main "$tmp/repos/demo"; git -C "$tmp/repos/demo" config user.name 'Lab Test'; git -C "$tmp/repos/demo" config user.email 'lab@example.invalid'
echo initial > "$tmp/repos/demo/data"; git -C "$tmp/repos/demo" add .; git -C "$tmp/repos/demo" commit -qm 'feat: initial'; git -C "$tmp/repos/demo" tag v1
export APPLY=1
ok '054 create release tag' script 054 "$tmp/repos/demo" v1.1
export APPLY=0
echo next >> "$tmp/repos/demo/data"; git -C "$tmp/repos/demo" commit -qam 'fix: update data'; git -C "$tmp/repos/demo" tag v2
ok '055 release notes' script 055 "$tmp/repos/demo" v1 v2 "$tmp/release.md"
ok '056 changed files' script 056 "$tmp/repos/demo" v1 v2
ok '059 Git mirror' script 059 "$tmp/repos/demo" "$tmp/mirror.git"
ok '060 clean repository' script 060 "$tmp/repos"
echo dirty >> "$tmp/repos/demo/data"; fail '060 dirty repository' script 060 "$tmp/repos"
python3 "$root/tests/mock_http.py" "$tmp/http-port" & server_pid=$!
for ((i=0;i<50;i++)); do [[ -s $tmp/http-port ]] && break; sleep .1; done
[[ -s $tmp/http-port ]]; base="http://127.0.0.1:$(cat "$tmp/http-port")"
ok '033 website health' script 033 "$base/" 1
fail '033 unavailable endpoint' script 033 "$base/missing" 1
ok '034 expected status' script 034 "$base/missing" 404
fail '034 wrong status' script 034 "$base/missing" 200
ok '035 response time' script 035 "$base/" 5000
ok '044 healthy application' script 044 "$base/"
fail '044 unhealthy application' script 044 "$base/down"
ok '074 Jenkins simulated build status' script 074 "$base/job/demo/1" 1
printf '%s/\n' "$base" > "$tmp/urls.txt"; ok '079 HTTP smoke test' script 079 "$tmp/urls.txt" 1
ok '131 Prometheus query' script 131 "$base" up
fail '131 invalid Prometheus query' script 131 "$base" bad
ok '132 resource report' script 132 "$base" "$tmp/metrics.csv"
ok '133 Prometheus target health' script 133 "$base"
ok '134 Alertmanager report' script 134 "$base"
ok '140 availability report' script 140 "$base" up up "$tmp/availability.csv"
# Replace CLIs with local fixtures. No real AWS, kube or Terraform traffic.
mkdir -p "$tmp/bin"
cat > "$tmp/bin/aws" <<'MOCK'
#!/usr/bin/env bash
case "$1 $2" in
 'sts get-caller-identity') echo 111111111111;;
 'ec2 describe-instances') echo 'i-1234567890abcdef0';;
 'ec2 start-instances') touch "$MOCK_MUTATION";;
 'ec2 wait') :;;
 'ec2 describe-volumes') echo '{"Volumes":[{"VolumeId":"vol-123","Size":8,"VolumeType":"gp3","CreateTime":"2026-01-01"}]}';;
 'elbv2 describe-target-health') echo '{"TargetHealthDescriptions":[{"Target":{"Id":"i-123"},"TargetHealth":{"State":"healthy"}}]}';;
 *) exit 97;;
esac
MOCK
cat > "$tmp/bin/kubectl" <<'MOCK'
#!/usr/bin/env bash
if [[ $1 == --context ]]; then shift 2; fi
if [[ $1 == get && $2 == pods ]]; then
cat <<'JSON'
{"items":[{"metadata":{"name":"lab-pod","namespace":"lab"},"spec":{"containers":[{"name":"app","resources":{}}]},"status":{"phase":"Running","containerStatuses":[{"name":"app","restartCount":9,"state":{"waiting":{"reason":"CrashLoopBackOff"}}}]}}]}
JSON
else exit 97; fi
MOCK
cat > "$tmp/bin/terraform" <<'MOCK'
#!/usr/bin/env bash
[[ $1 == -chdir=* ]] && shift
case "$1" in
 workspace) echo lab;;
 plan) exit 2;;
 apply) touch "$MOCK_MUTATION";;
 *) exit 97;;
esac
MOCK
chmod +x "$tmp/bin/"*; export PATH="$tmp/bin:$PATH" MOCK_MUTATION="$tmp/mutation"
ok '081 AWS preview' script 081 start Lab yes
[[ ! -e $MOCK_MUTATION ]]; pass '081 preview never calls mutation'
export APPLY=1 EXPECTED_AWS_ACCOUNT=222222222222
fail '081 wrong account blocks mutation' script 081 start Lab yes
[[ ! -e $MOCK_MUTATION ]]; pass '081 wrong account preserved target'
export EXPECTED_AWS_ACCOUNT=111111111111
ok '081 authorized mock mutation' script 081 start Lab yes
[[ -e $MOCK_MUTATION ]]; pass '081 authorized mutation reached mock'
rm -- "$MOCK_MUTATION"; export APPLY=0
ok '084 unattached EBS report' script 084
ok '089 healthy ALB targets' script 089 arn:example
fail '102 crash-loop detection' script 102
fail '107 missing requests/limits' script 107
fail '108 restart threshold' script 108 5
fail '125 drift returns nonzero' script 125 "$tmp"
echo 'plan data' > "$tmp/plan.tfplan"; export APPLY=1 EXPECTED_TF_WORKSPACE=lab
fail '130 invalid approved hash blocks apply' script 130 "$tmp" "$tmp/plan.tfplan" "$(printf '%064d' 0)"
[[ ! -e $MOCK_MUTATION ]]; pass '130 wrong hash preserved target'
hash=$(sha256sum "$tmp/plan.tfplan"); ok '130 matching hash applies mock plan' script 130 "$tmp" "$tmp/plan.tfplan" "${hash:0:64}"
[[ -e $MOCK_MUTATION ]]; pass '130 correct hash reached mock apply'
printf '\n%s behavioral assertions passed.\n' "$count"
