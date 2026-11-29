#!/usr/bin/env bash
# 071 — Environment-aware application build
# Usage: 071-application-build.sh maven_or_gradle_or_dotnet project_directory [environment=dev]
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='071-application-build.sh maven_or_gradle_or_dotnet project_directory [environment=dev]'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require bash
need 2 "$#"; dir "$2"; export APP_ENV=${3:-dev}; [[ $APP_ENV =~ ^[a-zA-Z0-9_-]+$ ]] || die 'Invalid environment'; cd -- "$2"
case "$1" in maven) require mvn; mvn -B -DskipTests package;; gradle) if [[ -x ./gradlew ]]; then ./gradlew --no-daemon assemble; else require gradle; gradle --no-daemon assemble; fi;; dotnet) require dotnet; dotnet build -c Release;; *) die "$USAGE";; esac
