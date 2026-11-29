# Validation report

## Checks completed during packaging

- All 150 unique exercise IDs and matching Markdown guides verified.
- All 150 exercise files checked for executable mode and valid `bash -n` syntax.
- All 150 `--help` invocations executed successfully without requiring external services.
- Shared utility scripts and test scripts passed Bash syntax validation.
- 69 local and mock behavioral assertions passed. These include valid/invalid inputs, file archive contents and retention, checksum detection, local Git releases, loopback HTTP and Prometheus API simulations, simulated AWS mutation/account guards, simulated Kubernetes diagnostic filters, and Terraform approval hash checks.

## Not verified

There was no live AWS account, Kubernetes cluster, Docker daemon, Jenkins, Nexus, SonarQube, Grafana, Vault, Consul, or Velero environment provisioned for these tests. ShellCheck and shfmt were not installed in the package-generation environment. Some exercises intentionally require third-party tools or explicitly configured service resources. These are functioning Bash implementations with tested syntax and representative behavior, not a guarantee of zero runtime errors in every installation. Individual live-service validation and destructive-action testing remain necessary in a dedicated lab. Infrastructure health checks do not substitute for application-level data validation.

## Actual test output

```text
PASS: 150 unique numbered executable scripts, 150 guides, 150 syntax and help checks, shared/test syntax.
PASS 001 CPU sample
PASS 001 invalid threshold
PASS 002 memory sample
PASS 003 disk monitor
PASS 004 inode monitor
PASS 005 memory process list
PASS 006 CPU process list
PASS 007 health report
PASS 007 refuses output overwrite
PASS 011 cleanup preview
PASS 011 preview preserves data
PASS 012 log archive
PASS 012 archive contains expired log
PASS 011 approved cleanup
PASS 011 removes only expired fixture
PASS 014 largest files
PASS 015 empty files
PASS 016 log error search
PASS 016 expected error found
PASS 017 config backup
PASS 019 checksum baseline
PASS 019 checksum match
PASS 019 checksum detects change
PASS 020 rsync preview
PASS 020 dry-run preserves target
PASS 020 rsync copy
PASS 018 equal directories
PASS 018 detects directory differences
PASS 045 render configuration
PASS 045 substituted environment variable
PASS 057 valid commit message
PASS 057 invalid commit message
PASS 054 create release tag
PASS 055 release notes
PASS 056 changed files
PASS 059 Git mirror
PASS 060 clean repository
PASS 060 dirty repository
PASS 033 website health
PASS 033 unavailable endpoint
PASS 034 expected status
PASS 034 wrong status
PASS 035 response time
PASS 044 healthy application
PASS 044 unhealthy application
PASS 074 Jenkins simulated build status
PASS 079 HTTP smoke test
PASS 131 Prometheus query
PASS 131 invalid Prometheus query
PASS 132 resource report
PASS 133 Prometheus target health
PASS 134 Alertmanager report
PASS 140 availability report
PASS 081 AWS preview
PASS 081 preview never calls mutation
PASS 081 wrong account blocks mutation
PASS 081 wrong account preserved target
PASS 081 authorized mock mutation
PASS 081 authorized mutation reached mock
PASS 084 unattached EBS report
PASS 089 healthy ALB targets
PASS 102 crash-loop detection
PASS 107 missing requests/limits
PASS 108 restart threshold
PASS 125 drift returns nonzero
PASS 130 invalid approved hash blocks apply
PASS 130 wrong hash preserved target
PASS 130 matching hash applies mock plan
PASS 130 correct hash reached mock apply

69 behavioral assertions passed.

```
