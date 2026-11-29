# DevOps Bash Scripting Lab — 150 practical exercises

A repository-ready, progressively structured Bash practice collection covering Linux operations, CI/CD, AWS, Kubernetes, GitOps, infrastructure as code, observability and disaster recovery. Each numbered exercise has an executable `.sh` file and a matching Markdown guide. Scripts are examples for a disposable lab, not pre-approved production runbooks.

## 1. Curriculum

| Section | Exercises | Area |
|---|---:|---|
| [01](01-linux-administration/) | 001–010 | Linux administration |
| [02](02-file-log-management/) | 011–020 | File and log management |
| [03](03-linux-security/) | 021–030 | Linux users and security |
| [04](04-networking/) | 031–040 | Networking and connectivity |
| [05](05-application-management/) | 041–050 | Application management |
| [06](06-git-automation/) | 051–060 | Git automation |
| [07](07-docker-automation/) | 061–070 | Docker |
| [08](08-jenkins-cicd/) | 071–080 | Jenkins and CI/CD |
| [09](09-aws-infrastructure/) | 081–090 | AWS infrastructure |
| [10](10-aws-backup-restore/) | 091–100 | AWS backup and recovery |
| [11](11-kubernetes-eks/) | 101–110 | Kubernetes and EKS |
| [12](12-helm-argocd/) | 111–120 | Helm and Argo CD |
| [13](13-terraform/) | 121–130 | Terraform |
| [14](14-monitoring-alerting/) | 131–140 | Monitoring and alerting |
| [15](15-disaster-recovery/) | 141–150 | Production operations and recovery |

**[Complete script catalogue](CATALOG.md)** · **[Practice fixtures](examples/README.md)** · **[Validation report](TESTING.md)** · **[Progress checklist](PROGRESS.md)**

## 2. Start on Ubuntu or WSL2

Use Bash 4.4+ on GNU/Linux; Bash 5.x is recommended. The scripts use GNU command options and Linux `/proc`, so they are not native PowerShell or portable POSIX `sh` scripts. Windows users should extract into a WSL Linux filesystem (for example, `~/projects`) if possible, rather than relying on Windows executable permissions. Keep the original directory structure because every exercise sources the shared library.

On Ubuntu/Debian, install basic dependencies:

```bash
sudo apt-get update
sudo apt-get install -y bash coreutils findutils grep gawk sed procps util-linux \
  curl jq git rsync gettext-base openssl dnsutils iproute2 iputils-ping \
  netcat-openbsd python3 shellcheck
```

Only install the additional CLI(s) needed by each guide. `systemctl` exercises require a disposable systemd-enabled machine and, for administrative changes, root or sudo. Docker requires an accessible daemon; membership in its group is effectively privileged. Do not use `sudo` for unrelated scripts.

From the extracted directory:

```bash
cd devops-bash-scripting
# If extraction on Windows lost executable permissions:
find . -type f -name '*.sh' -exec chmod +x {} +
bash tests/validate.sh
bash tests/smoke.sh
```

The smoke suite uses a local Python HTTP fixture, disposable local files/Git repos and mock AWS, kubectl and Terraform commands. It does not contact real cloud accounts. It expects a Linux host with spare disk/memory capacity and loopback sockets enabled. Bash syntax and `--help` checks do not prove runtime success.

## 3. First practicals (copy/paste)

```bash
# Read the script and guide first.
cat 01-linux-administration/001-cpu-monitor.md
bash 01-linux-administration/001-cpu-monitor.sh --help
bash 01-linux-administration/001-cpu-monitor.sh 80 2
bash 01-linux-administration/002-memory-monitor.sh 85
bash 01-linux-administration/003-disk-monitor.sh 80

mkdir -p work/logs work/backup
cp examples/files/app.log work/logs/
touch -d '45 days ago' work/logs/old.log
bash 02-file-log-management/016-log-error-search.sh work/logs
bash 02-file-log-management/012-archive-old-logs.sh work/logs work/old-logs.tar.gz 7
# Safe preview first:
bash 02-file-log-management/011-old-file-cleanup.sh work/logs 30
# Only delete the disposable fixture after review:
APPLY=1 bash 02-file-log-management/011-old-file-cleanup.sh work/logs 30

bash 06-git-automation/057-commit-message.sh examples/git/commit-message.txt
export APP_HOST=localhost APP_PORT=8080
bash 05-application-management/045-render-config.sh \
  examples/application/app.conf.template work/app.conf
```

For each exercise: read the guide, run the underlying command manually, run the script with lab inputs, simulate a failure, inspect outputs/exit code, modify the script, and mark the progress checklist. Some monitoring scripts deliberately return nonzero when a threshold is exceeded; this is the alert signal, not a syntax defect. Guides show usage signatures: square brackets identify optional arguments and `name=value` indicates defaults, not literal tokens to enter. Use `--help` without installing the external dependencies.

## 4. Shared safety conventions

| Setting | Meaning |
|---|---|
| `APPLY=1` | Explicit opt-in for higher-risk changes; otherwise preview or refuse. Not every benign action is gated (e.g., local reports, builds, clones, downloads, and notifications). |
| `EXPECTED_AWS_ACCOUNT` | Required for AWS mutation scripts; actual STS account must match. Also set AWS profile and region correctly. |
| `KUBE_CONTEXT` | Required for Kubernetes mutations; read-only operations otherwise use current context. |
| `EXPECTED_TF_WORKSPACE` | Required for Terraform import/apply; independently confirm backend and provider account. |
| `CURL_CONFIG` | Path to a private curl configuration file containing authentication/TLS settings. |
| `WEBHOOK_URL` | Private webhook endpoint used by notification exercises. |
| `HTTP_TIMEOUT` | Curl max-time in seconds (default 30); set appropriately for large downloads. |
| `RESTORE_POLL_ATTEMPTS` | Maximum AWS Backup polling attempts, 30 seconds apart (default 240). |

The shared library sets `umask 077`, validates dependencies/inputs, provides logging, bounded retries and explicit mutation checks. These are safeguards, **not a sandbox**. `APPLY=1` is not proof of authorization and does not validate every service-specific constraint. Some operations can overwrite destination data or modify local Git history/configuration; inspect each guide. No automatic production deletion or cutover is included in the restore exercises. Cleanup previews may differ from actual eligibility when files or resources change between commands.

Keep credentials and generated outputs in `work/` or outside the repo. Some logs, archives, dashboard exports, plan files and Terraform state contain secrets. Never commit them. Avoid passing passwords on the command line or enabling `set -x` around secrets. Use AWS profiles/SSO, IAM roles, Kubernetes RBAC, Vault authentication and private service accounts; don't embed credentials. Use HTTPS with certificate validation for real service APIs. A trusted local curl configuration is allowed; it may contain credentials and should be mode 600. Use a separate config for each API and never reuse a privileged token for an untrusted URL.

Example curl config (store **outside** Git and replace token securely):

```text
header = "Authorization: Bearer REPLACE_WITH_LAB_TOKEN"
```

For Jenkins API token authentication use a private config with `user = "LAB_USER:LAB_API_TOKEN"` instead. Different APIs need different auth settings. The provided webhook examples use Slack-compatible JSON text; Zoom or other platforms may require their own payload format. The supplied OpenSearch HTTP example assumes an accessible endpoint with compatible authentication; AWS SigV4 endpoints require separately configured signing.

## 5. Tool and environment prerequisites by area

- AWS: AWS CLI v2, jq, configured credentials and Region; confirm `aws sts get-caller-identity`. IAM permission, service quotas, supported instance classes and network access vary. Snapshots and restored resources can incur charges even in a lab.
- Kubernetes: kubectl compatible with your cluster; metrics-server for `kubectl top`; dedicated namespace and RBAC; use kind/minikube for local practice or a disposable EKS cluster. Helm deployment examples target Helm 3.x. Install Mike Farah yq v4 (not the Python yq wrapper), kubeconform, Argo CD CLI and Velero where specified. Do not imperatively mutate GitOps-owned workloads; commit changes instead.
- CI/CD: authenticated Jenkins/Nexus/SonarQube endpoints and compatible build tools; Docker Compose v2 with `--wait`; Gitleaks v8.19+, Trivy and Checkov for the scans. Tool-specific commands are explained in individual guides.
- Terraform: Terraform CLI with initialized backends/providers; example uses Terraform 1.4+ and built-in `terraform_data`. Import/apply scripts check workspace and, for apply, approved SHA-256; they do not validate the AWS provider account automatically.
- Monitoring and recovery: Prometheus/promtool, Alertmanager v2 API, Grafana legacy dashboard API, Loki or OpenSearch HTTP endpoint; Vault integrated Raft and Consul server snapshot privileges; Velero backup plugins, object storage and compatible volume snapshot/data mover configuration.

## 6. AWS and Kubernetes practical examples

Replace all placeholders with lab values. Use an isolated account and region. Read-only commands do not need APPLY.

```bash
export AWS_PROFILE=lab-dev AWS_REGION=ap-south-1
aws sts get-caller-identity
bash 09-aws-infrastructure/084-unused-ebs.sh
bash 09-aws-infrastructure/081-ec2-tag-control.sh start Lab yes
# Only after reviewing selected IDs and the actual account:
# EXPECTED_AWS_ACCOUNT=123456789012 APPLY=1 \
#   bash 09-aws-infrastructure/081-ec2-tag-control.sh start Lab yes

kubectl config get-contexts
export KUBE_CONTEXT=kind-bash-lab  # replace with your verified lab context
bash 11-kubernetes-eks/102-crashloop-pods.sh
# Create a lab namespace separately if needed.
# APPLY=1 bash 11-kubernetes-eks/109-deployment-rollout.sh \
#   bash-lab examples/kubernetes/deployment.yaml bash-lab
```

### AWS Backup restore metadata for exercises 097–099

Obtain metadata using your own recovery point and backup vault, then review and edit for a separate restore target. Never paste real metadata in Git. AWS Backup expects a map with string-valued keys; embedded JSON must be encoded as strings. EFS exercise 098 requires `newFileSystem` set to the string `true`.

```bash
mkdir -p work
# Set VAULT_NAME, RECOVERY_POINT_ARN and RESTORE_ROLE_ARN for your lab first.
aws backup get-recovery-point-restore-metadata \
  --backup-vault-name "$VAULT_NAME" \
  --recovery-point-arn "$RECOVERY_POINT_ARN" \
  --query RestoreMetadata --output json > work/restore-metadata.json
# Review metadata and update all target-specific AZ, subnet, encryption and role values.
# Example EBS restore (requires explicit approval and confirmed AWS account):
# EXPECTED_AWS_ACCOUNT=123456789012 APPLY=1 \
#   bash 10-aws-backup-restore/097-aws-backup-ebs-restore.sh \
#     "$RECOVERY_POINT_ARN" "$RESTORE_ROLE_ARN" work/restore-metadata.json
```

Read AWS official [restore metadata guidance](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-a-backup.html), [EBS](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-ebs.html), [EFS](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-efs.html) and [FSx](https://docs.aws.amazon.com/aws-backup/latest/devguide/restoring-fsx.html) before running. Job completion is only infrastructure-level validation; mount restored storage, compare known file checksums, query known database records, and test application functionality before any cutover. A polling timeout does not cancel a restore. Remove chargeable lab resources after validation through an approved cleanup procedure.

## 7. Suggested integrated projects

| Project | Combine exercises |
|---|---|
| Linux health and scheduled alerts | 001–009, 033, 036, 138 |
| Log archival and retention | 011–020 |
| EC2 application deployment | 044, 049–050, 75, 79–80 |
| AWS cost optimization | 081–090 |
| Jenkins CI/CD | 058, 061–062, 069, 071–080 |
| Kubernetes incident automation | 101–110, 149 |
| Terraform infrastructure workflow | 121–130 |
| Disaster recovery | 091–100, 145–148 |
| GitOps delivery | 062, 111–119 |
| Controlled remediation | 133–134, 138, 149–150 |

These are suggested combinations of the individual exercises, not additional fully provisioned systems. Build a Jenkinsfile, CronJob or schedule for your own lab after the standalone exercises work. For unattended execution, use least-privilege identities, concurrency locks, explicit limits, monitoring and human approval for risky changes. Bash is useful glue; rely on native controllers, managed backups, configuration management and proper monitoring for persistent production automation.

## 8. Testing and GitHub CI

```bash
bash tests/validate.sh
bash tests/smoke.sh
# Optional deeper linting (review findings rather than ignoring them):
shellcheck -x common/*.sh 01-linux-administration/*.sh
```

The included GitHub Actions workflow runs the inventory/syntax/help check and representative behavioral suite on pushes and pull requests. It needs no cloud credentials. See [TESTING.md](TESTING.md) for the actual checks completed when this package was generated and limitations. External systems were not provisioned for package creation. All scripts should be validated with the exact tool versions and configuration in your lab before relying on them.

## 9. Push to your GitHub repository

Create an empty repository named `devops-bash-scripting` on GitHub (without a generated README). Then, from this extracted directory:

```bash
git init -b main
git add .
git status --short  # inspect staged files and ensure no secrets or reports
git commit -m "feat: add 150 DevOps Bash scripting practicals"
git remote add origin git@github.com:YOUR_GITHUB_USERNAME/devops-bash-scripting.git
git push -u origin main
```

Replace `YOUR_GITHUB_USERNAME` and use your existing SSH configuration, or an authenticated HTTPS remote. The ZIP contains no `.git` directory and does not create or modify any remote repository. A license is intentionally not selected; choose one before publishing if you want to specify reuse terms.
