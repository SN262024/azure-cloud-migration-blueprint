# 04 — Production Cutover & Rollback Runbook

## 1. Cutover Window Roles
- **Migration Lead (DevOps / Infra):** Executes Terraform/YAML deployments, network cutover, and health verification.
- **App / QA Lead:** Runs functional smoke tests on `.NET` microservices and Linux billing/management apps.
- **Change Coordinator:** Tracks milestones in Azure Boards / Remedy service tickets.

## 2. Cutover Sequence
1. **T-60 min:** Freeze non-emergency merges; capture final OS-disk snapshot / DB backup.
2. **T-30 min:** Run `pwsh scripts/validate-landing-zone.ps1` to confirm NSGs, VNet peering, and AKS/VM readiness.
3. **T-15 min:** Deploy target workloads or shift traffic weight via Azure Firewall / Ingress / DNS.
4. **T+00 min:** Execute `./scripts/pre-cutover-healthcheck.sh` and QA smoke tests.
5. **T+30 min:** Monitor Azure Monitor, Log Analytics, Prometheus, and Grafana for error spikes or latency.

## 3. Rollback Criteria & Steps
Trigger rollback immediately if:
- Critical health endpoints fail after 2 consecutive verification attempts.
- Network packet drops occur across Hub-and-Spoke VNet peering or Azure Firewall rules.
- AKS pods enter `CrashLoopBackOff` or CPU saturation exceeds safe thresholds.

**Rollback Procedure:**
1. Revert DNS / Azure Firewall / Ingress route back to previous healthy backend.
2. Restore prior AKS deployment revision (`kubectl rollout undo deployment/<name> -n <ns>`) or re-attach previous healthy OS disk snapshot.
3. Document root cause in Azure Boards / Remedy before scheduling re-attempt.
