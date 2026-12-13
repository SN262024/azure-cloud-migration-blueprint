# 03 — Pre / During / Post-Migration Checklists

## Pre-Migration Checklist
- [ ] Confirm target CAF Management Group, Subscription RBAC, and Azure Policies are applied.
- [ ] Verify Hub-and-Spoke VNet Peering, NSG rules, and Azure Firewall UDRs (`0.0.0.0/0`).
- [ ] Validate OS disk health / custom VM image generalization or Docker image Trivy scan.
- [ ] Confirm Azure Monitor, Log Analytics workspace, and Action Group alert contacts are active.
- [ ] Log change ticket in Azure Boards / Remedy with rollback criteria and maintenance window.

## During-Migration Checklist
- [ ] Provision target VMs (Availability Zones/Sets + extra NICs/data disks) or AKS workloads via Terraform / YAML pipelines.
- [ ] Execute `scripts/pre-cutover-healthcheck.sh` against target endpoints and ports.
- [ ] Verify private IP routing through Hub Azure Firewall and confirm no unintended public exposure.
- [ ] Validate Prometheus metrics scraping, Grafana dashboards, and Azure Monitor telemetry.

## Post-Migration Checklist
- [ ] Confirm application smoke tests pass with Dev and QA teams.
- [ ] Verify Azure Metrics and Action Group alert rules trigger cleanly on test thresholds.
- [ ] Review VM/AKS CPU & memory utilization for immediate right-sizing opportunities.
- [ ] Close Azure Boards / Remedy ticket and archive golden disk snapshots per retention policy.
