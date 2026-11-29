#!/usr/bin/env bash
# Shared utilities. Source this file; do not execute it directly.
umask 077
export LC_ALL=C
export AWS_PAGER=""
export AWS_CLI_AUTO_PROMPT=off
log() { printf '[%s] [%s] %s\n' "$(date -u '+%FT%TZ')" "$1" "$2" >&2; }
die() { log ERROR "$*"; exit 1; }
require() { local cmd; for cmd in "$@"; do command -v "$cmd" >/dev/null 2>&1 || die "Missing dependency: $cmd"; done; }
need() { local minimum=$1 actual=$2; (( actual >= minimum )) || die "Usage: $USAGE"; }
uint() { [[ $1 =~ ^(0|[1-9][0-9]{0,8})$ ]] || die "Expected a nonnegative integer (up to 9 digits): $1"; }
positive() { uint "$1"; (( $1 > 0 )) || die 'Expected positive integer'; }
percent() { uint "$1"; (( $1 <= 100 )) || die 'Threshold must be 0–100'; }
file() { [[ -f $1 && -r $1 ]] || die "Readable file required: $1"; }
dir() { [[ -d $1 ]] || die "Directory required: $1"; }
new_path() { [[ ! -e $1 && ! -L $1 ]] || die "Refusing to overwrite: $1"; }
require_apply() { [[ ${APPLY:-0} == 1 ]] || die 'Mutation blocked; review target and rerun with APPLY=1'; }
aws_guard() {
  require_apply
  [[ ${EXPECTED_AWS_ACCOUNT:-} =~ ^[0-9]{12}$ ]] || die 'Set EXPECTED_AWS_ACCOUNT to your lab AWS account ID'
  local actual; actual=$(aws sts get-caller-identity --query Account --output text)
  [[ $actual == "$EXPECTED_AWS_ACCOUNT" ]] || die "Wrong AWS account: $actual"
}
k() { if [[ -n ${KUBE_CONTEXT:-} ]]; then kubectl --context "$KUBE_CONTEXT" "$@"; else kubectl "$@"; fi; }
kube_guard() { require_apply; [[ -n ${KUBE_CONTEXT:-} ]] || die 'Set KUBE_CONTEXT explicitly'; k cluster-info >/dev/null; }
http() { local -a opts=(); if [[ -n ${CURL_CONFIG:-} ]]; then file "$CURL_CONFIG"; opts=(--config "$CURL_CONFIG"); fi; curl -q "${opts[@]}" --proto '=http,https' --fail --silent --show-error --connect-timeout 5 --max-time "${HTTP_TIMEOUT:-30}" "$@"; }
retry() { local max=$1 delay=$2; shift 2; positive "$max"; uint "$delay"; local i; for ((i=1;i<=max;i++)); do if "$@"; then return 0; fi; if ((i<max)); then sleep "$delay"; fi; done; return 1; }
# Reject root and major system paths as recursive cleanup targets.
cleanup_dir() { dir "$1"; local p; p=$(realpath -- "$1"); case "$p" in /|/etc|/usr|/var|/home|/root|/opt|/tmp|/bin|/sbin|/lib|/boot|/dev|/proc|/sys|/run|/mnt|/media|/etc/*|/usr/*|/var/lib/*|/bin/*|/sbin/*|/lib/*|/boot/*|/dev/*|/proc/*|/sys/*|/run/*) die "Unsafe cleanup root: $p";; esac; printf '%s\n' "$p"; }
# A simple JSON/HTTP health probe; HTTP errors count as failures.
healthy() { http -o /dev/null "$1"; }
