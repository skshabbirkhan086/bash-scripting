#!/usr/bin/env bash
# 072 — Run application tests
# Usage: 072-application-tests.sh maven_or_gradle_or_dotnet project_directory
set -Eeuo pipefail
# shellcheck source=common/lib.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../common" && pwd)/lib.sh"
USAGE='072-application-tests.sh maven_or_gradle_or_dotnet project_directory'
if [[ ${1:-} == --help || ${1:-} == -h ]]; then printf '%s\n' "$USAGE"; exit 0; fi
require bash
need 2 "$#"; dir "$2"; cd -- "$2"
case "$1" in maven) require mvn; mvn -B test;; gradle) if [[ -x ./gradlew ]]; then ./gradlew --no-daemon test; else require gradle; gradle --no-daemon test; fi;; dotnet) require dotnet; dotnet test -c Release;; *) die "$USAGE";; esac
