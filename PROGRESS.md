# Progress checklist

Mark an exercise complete after running success and failure cases, verifying output, and documenting any environment-specific adjustments.

## 01-linux-administration

- [ ] [001 — CPU utilization monitor](01-linux-administration/001-cpu-monitor.md)
- [ ] [002 — Memory utilization monitor](01-linux-administration/002-memory-monitor.md)
- [ ] [003 — Disk utilization monitor](01-linux-administration/003-disk-monitor.md)
- [ ] [004 — Disk inode utilization](01-linux-administration/004-inode-monitor.md)
- [ ] [005 — Top memory consuming processes](01-linux-administration/005-top-memory-processes.md)
- [ ] [006 — Top CPU consuming processes](01-linux-administration/006-top-cpu-processes.md)
- [ ] [007 — Server health report](01-linux-administration/007-server-health-report.md)
- [ ] [008 — Linux service status check](01-linux-administration/008-service-status.md)
- [ ] [009 — Restart inactive application service](01-linux-administration/009-service-restart.md)
- [ ] [010 — OS and hardware inventory](01-linux-administration/010-hardware-inventory.md)

## 02-file-log-management

- [ ] [011 — Remove expired files safely](02-file-log-management/011-old-file-cleanup.md)
- [ ] [012 — Archive old application logs](02-file-log-management/012-archive-old-logs.md)
- [ ] [013 — Rotate a closed or quiesced log by size](02-file-log-management/013-rotate-log.md)
- [ ] [014 — Find largest files](02-file-log-management/014-largest-files.md)
- [ ] [015 — Find empty files and directories](02-file-log-management/015-empty-files.md)
- [ ] [016 — Search application log errors](02-file-log-management/016-log-error-search.md)
- [ ] [017 — Timestamped configuration backup](02-file-log-management/017-config-backup.md)
- [ ] [018 — Compare directory contents](02-file-log-management/018-directory-compare.md)
- [ ] [019 — File integrity baseline and verification](02-file-log-management/019-file-integrity.md)
- [ ] [020 — Incremental directory synchronization](02-file-log-management/020-incremental-backup.md)

## 03-linux-security

- [ ] [021 — Create Linux users from CSV](03-linux-security/021-bulk-users.md)
- [ ] [022 — Create group and assign users](03-linux-security/022-group-assignment.md)
- [ ] [023 — Inactive Linux user report](03-linux-security/023-inactive-users.md)
- [ ] [024 — Password expiration audit](03-linux-security/024-password-expiration.md)
- [ ] [025 — Audit sudo privileges](03-linux-security/025-sudo-audit.md)
- [ ] [026 — Insecure file permissions audit](03-linux-security/026-permission-audit.md)
- [ ] [027 — Failed SSH login report](03-linux-security/027-ssh-failures.md)
- [ ] [028 — SSH authorized-key fingerprint audit](03-linux-security/028-ssh-key-audit.md)
- [ ] [029 — Listening service and port audit](03-linux-security/029-listening-ports.md)
- [ ] [030 — Linux baseline security report](03-linux-security/030-security-report.md)

## 04-networking

- [ ] [031 — Check host connectivity](04-networking/031-ping-hosts.md)
- [ ] [032 — TCP port connectivity check](04-networking/032-tcp-port-check.md)
- [ ] [033 — Website availability monitor](04-networking/033-website-availability.md)
- [ ] [034 — HTTP response status check](04-networking/034-http-status.md)
- [ ] [035 — HTTP response time monitor](04-networking/035-response-time.md)
- [ ] [036 — TLS certificate expiration check](04-networking/036-ssl-expiration.md)
- [ ] [037 — Validate DNS resolution](04-networking/037-dns-validation.md)
- [ ] [038 — Find process listening on port](04-networking/038-port-process.md)
- [ ] [039 — Network interface and routing report](04-networking/039-network-report.md)
- [ ] [040 — Database TCP connectivity](04-networking/040-database-connectivity.md)

## 05-application-management

- [ ] [041 — Install and configure Nginx](05-application-management/041-install-nginx.md)
- [ ] [042 — Install and configure Apache](05-application-management/042-install-apache.md)
- [ ] [043 — Application service control](05-application-management/043-service-control.md)
- [ ] [044 — Application JSON health check](05-application-management/044-application-health.md)
- [ ] [045 — Render environment-based configuration](05-application-management/045-render-config.md)
- [ ] [046 — Validate JSON and YAML syntax](05-application-management/046-validate-config.md)
- [ ] [047 — Retrieve Vault KV secret securely](05-application-management/047-vault-secret.md)
- [ ] [048 — Retrieve Consul KV configuration](05-application-management/048-consul-config.md)
- [ ] [049 — Symlink-based release deployment and rollback](05-application-management/049-symlink-deploy-rollback.md)
- [ ] [050 — Sequential deployment across EC2 hosts](05-application-management/050-rolling-ssh-deploy.md)

## 06-git-automation

- [ ] [051 — Clone multiple Git repositories](06-git-automation/051-bulk-clone.md)
- [ ] [052 — Fast-forward multiple Git repositories](06-git-automation/052-bulk-pull.md)
- [ ] [053 — Stale and merged Git branch report](06-git-automation/053-stale-branches.md)
- [ ] [054 — Create annotated release tag](06-git-automation/054-release-tag.md)
- [ ] [055 — Generate release notes between tags](06-git-automation/055-release-notes.md)
- [ ] [056 — List changed files between commits](06-git-automation/056-changed-files.md)
- [ ] [057 — Validate conventional commit message](06-git-automation/057-commit-message.md)
- [ ] [058 — Scan Git history for secrets](06-git-automation/058-git-secret-scan.md)
- [ ] [059 — Mirror Git repository backup](06-git-automation/059-git-mirror-backup.md)
- [ ] [060 — Report uncommitted repository changes](06-git-automation/060-dirty-repositories.md)

## 07-docker-automation

- [ ] [061 — Build Docker image](07-docker-automation/061-docker-build.md)
- [ ] [062 — Build and push registry image](07-docker-automation/062-docker-push.md)
- [ ] [063 — Running container report](07-docker-automation/063-docker-running.md)
- [ ] [064 — Unhealthy Docker container report](07-docker-automation/064-docker-unhealthy.md)
- [ ] [065 — Container resource utilization](07-docker-automation/065-docker-resources.md)
- [ ] [066 — Preview and prune expired Docker objects](07-docker-automation/066-docker-cleanup.md)
- [ ] [067 — Collect logs from Docker containers](07-docker-automation/067-docker-log-collection.md)
- [ ] [068 — Backup and restore Docker volume](07-docker-automation/068-docker-volume-recovery.md)
- [ ] [069 — Scan image vulnerabilities](07-docker-automation/069-docker-image-scan.md)
- [ ] [070 — Deploy Docker Compose application](07-docker-automation/070-compose-deploy.md)

## 08-jenkins-cicd

- [ ] [071 — Environment-aware application build](08-jenkins-cicd/071-application-build.md)
- [ ] [072 — Run application tests](08-jenkins-cicd/072-application-tests.md)
- [ ] [073 — Trigger Jenkins job through API](08-jenkins-cicd/073-jenkins-trigger.md)
- [ ] [074 — Poll Jenkins build status](08-jenkins-cicd/074-jenkins-job-status.md)
- [ ] [075 — Download and verify Nexus artifact](08-jenkins-cicd/075-nexus-download.md)
- [ ] [076 — Upload artifact to Nexus raw or S3](08-jenkins-cicd/076-artifact-upload.md)
- [ ] [077 — Check SonarQube analysis quality gate](08-jenkins-cicd/077-sonarqube-quality-gate.md)
- [ ] [078 — Pre-deployment readiness checks](08-jenkins-cicd/078-pre-deploy-checks.md)
- [ ] [079 — Post-deployment smoke tests](08-jenkins-cicd/079-smoke-tests.md)
- [ ] [080 — Send CI/CD status webhook](08-jenkins-cicd/080-pipeline-notify.md)

## 09-aws-infrastructure

- [ ] [081 — Start or stop tagged EC2 instances](09-aws-infrastructure/081-ec2-tag-control.md)
- [ ] [082 — EC2 inventory across regions](09-aws-infrastructure/082-ec2-inventory.md)
- [ ] [083 — Report stopped and low CPU EC2 instances](09-aws-infrastructure/083-ec2-underutilized.md)
- [ ] [084 — Find unattached EBS volumes](09-aws-infrastructure/084-unused-ebs.md)
- [ ] [085 — Find unassociated Elastic IPs](09-aws-infrastructure/085-unused-eip.md)
- [ ] [086 — Create EBS snapshot and review expired snapshots](09-aws-infrastructure/086-ebs-snapshot-retention.md)
- [ ] [087 — S3 bucket security audit](09-aws-infrastructure/087-s3-security-audit.md)
- [ ] [088 — Find internet-open security group rules](09-aws-infrastructure/088-security-group-audit.md)
- [ ] [089 — ALB target group health check](09-aws-infrastructure/089-alb-target-health.md)
- [ ] [090 — Multi-account AWS inventory using profiles](09-aws-infrastructure/090-multi-account-inventory.md)

## 10-aws-backup-restore

- [ ] [091 — Create and verify RDS DB snapshot](10-aws-backup-restore/091-rds-snapshot.md)
- [ ] [092 — Restore RDS SQL Server snapshot and validate](10-aws-backup-restore/092-mssql-snapshot-restore.md)
- [ ] [093 — Restore RDS instance to a specified time](10-aws-backup-restore/093-rds-point-in-time-restore.md)
- [ ] [094 — Restore DocumentDB cluster from snapshot](10-aws-backup-restore/094-documentdb-snapshot-restore.md)
- [ ] [095 — Restore DynamoDB backup and check a known item](10-aws-backup-restore/095-dynamodb-restore.md)
- [ ] [096 — Recover a versioned S3 object to a local file](10-aws-backup-restore/096-s3-version-recovery.md)
- [ ] [097 — Restore EBS recovery point using AWS Backup](10-aws-backup-restore/097-aws-backup-ebs-restore.md)
- [ ] [098 — Restore EFS recovery point using AWS Backup](10-aws-backup-restore/098-aws-backup-efs-restore.md)
- [ ] [099 — Restore FSx Windows recovery point using AWS Backup](10-aws-backup-restore/099-aws-backup-fsx-restore.md)
- [ ] [100 — AWS Backup and restore job status report](10-aws-backup-restore/100-aws-backup-report.md)

## 11-kubernetes-eks

- [ ] [101 — Kubernetes cluster health report](11-kubernetes-eks/101-cluster-health.md)
- [ ] [102 — Find CrashLoopBackOff containers](11-kubernetes-eks/102-crashloop-pods.md)
- [ ] [103 — Collect Pending pod diagnostics](11-kubernetes-eks/103-pending-pods.md)
- [ ] [104 — Collect bounded logs for every container](11-kubernetes-eks/104-namespace-logs.md)
- [ ] [105 — Kubernetes pod CPU and memory snapshot](11-kubernetes-eks/105-pod-resource-usage.md)
- [ ] [106 — Kubernetes node utilization snapshot](11-kubernetes-eks/106-node-resource-usage.md)
- [ ] [107 — Audit missing container resource requests and limits](11-kubernetes-eks/107-missing-resource-limits.md)
- [ ] [108 — Report containers exceeding restart threshold](11-kubernetes-eks/108-high-restart-count.md)
- [ ] [109 — Deploy Kubernetes manifests and wait for rollout](11-kubernetes-eks/109-deployment-rollout.md)
- [ ] [110 — Roll back Kubernetes deployment revision](11-kubernetes-eks/110-deployment-rollback.md)

## 12-helm-argocd

- [ ] [111 — Lint Helm chart](12-helm-argocd/111-helm-lint.md)
- [ ] [112 — Render and schema-validate Helm templates](12-helm-argocd/112-helm-render-validate.md)
- [ ] [113 — Package sign and publish Helm chart](12-helm-argocd/113-helm-sign-publish.md)
- [ ] [114 — Deploy Helm release with environment values](12-helm-argocd/114-helm-deploy.md)
- [ ] [115 — Rollback Helm release to known revision](12-helm-argocd/115-helm-rollback.md)
- [ ] [116 — List Helm releases across namespaces](12-helm-argocd/116-helm-inventory.md)
- [ ] [117 — Update deployment image in GitOps repository](12-helm-argocd/117-gitops-image-update.md)
- [ ] [118 — Wait for Argo CD application sync and health](12-helm-argocd/118-argocd-health.md)
- [ ] [119 — Report out-of-sync Argo CD applications](12-helm-argocd/119-argocd-outofsync.md)
- [ ] [120 — Generate a PostgreSQL Helm pre-upgrade backup hook](12-helm-argocd/120-helm-preupgrade-backup.md)

## 13-terraform

- [ ] [121 — Initialize Terraform environment directories](13-terraform/121-terraform-init.md)
- [ ] [122 — Check Terraform formatting and validity](13-terraform/122-terraform-validate.md)
- [ ] [123 — Create saved Terraform plan](13-terraform/123-terraform-plan.md)
- [ ] [124 — Summarize Terraform planned changes](13-terraform/124-terraform-plan-report.md)
- [ ] [125 — Detect Terraform drift](13-terraform/125-terraform-drift.md)
- [ ] [126 — Scan Terraform IaC using Checkov](13-terraform/126-terraform-checkov.md)
- [ ] [127 — Backup Terraform state to a private local file](13-terraform/127-terraform-state-backup.md)
- [ ] [128 — Recover historical S3 Terraform state to local file](13-terraform/128-terraform-state-recovery.md)
- [ ] [129 — Import existing resource into Terraform state](13-terraform/129-terraform-import.md)
- [ ] [130 — Apply an explicitly approved saved Terraform plan](13-terraform/130-terraform-approved-apply.md)

## 14-monitoring-alerting

- [ ] [131 — Query Prometheus instant metrics](14-monitoring-alerting/131-prometheus-query.md)
- [ ] [132 — Daily node CPU and memory Prometheus report](14-monitoring-alerting/132-daily-resource-report.md)
- [ ] [133 — Detect unhealthy Prometheus scrape targets](14-monitoring-alerting/133-prometheus-targets.md)
- [ ] [134 — List active Alertmanager alerts](14-monitoring-alerting/134-alertmanager-active-alerts.md)
- [ ] [135 — Back up Grafana dashboards and folder references](14-monitoring-alerting/135-grafana-dashboard-backup.md)
- [ ] [136 — Restore Grafana dashboards without overwriting](14-monitoring-alerting/136-grafana-dashboard-restore.md)
- [ ] [137 — Validate Prometheus config and alert rules](14-monitoring-alerting/137-prometheus-validate.md)
- [ ] [138 — Send custom monitoring webhook notification](14-monitoring-alerting/138-monitoring-webhook.md)
- [ ] [139 — Search Loki or OpenSearch logs](14-monitoring-alerting/139-centralized-log-search.md)
- [ ] [140 — Prometheus daily availability and latency report](14-monitoring-alerting/140-availability-report.md)

## 15-disaster-recovery

- [ ] [141 — Parallel SSH fleet health checks](15-disaster-recovery/141-parallel-server-health.md)
- [ ] [142 — Controlled Linux OS patching](15-disaster-recovery/142-os-patch.md)
- [ ] [143 — Kubernetes blue-green traffic switch with rollback](15-disaster-recovery/143-blue-green-switch.md)
- [ ] [144 — Validate canary Prometheus metric and rollback if unhealthy](15-disaster-recovery/144-canary-validation.md)
- [ ] [145 — Back up a stopped Jenkins controller home](15-disaster-recovery/145-jenkins-backup.md)
- [ ] [146 — Vault integrated-storage Raft snapshot backup and restore](15-disaster-recovery/146-vault-raft-recovery.md)
- [ ] [147 — Consul snapshot backup and restore](15-disaster-recovery/147-consul-snapshot-recovery.md)
- [ ] [148 — Velero namespace backup or mapped restore](15-disaster-recovery/148-velero-namespace-recovery.md)
- [ ] [149 — Collect Kubernetes and optional AWS incident diagnostics](15-disaster-recovery/149-incident-collection.md)
- [ ] [150 — Controlled service remediation with cooldown and health validation](15-disaster-recovery/150-controlled-self-healing.md)

