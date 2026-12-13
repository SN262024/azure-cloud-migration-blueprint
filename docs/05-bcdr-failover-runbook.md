# 05 — Backup & Disaster Recovery (BCDR) Failover Runbook

Aligned with HLD **Domain 8 (Backup)** and **Domain 9 (Disaster Recovery)**.

## 1. Backup Coverage Matrix

| Asset Tier | Backup Scope | Storage & Retention |
| :--- | :--- | :--- |
| **Compute (Frontend / Backend VMs)** | Daily VM Snapshot & Recovery Services Vault Backup | Cross-region / Geo-redundant recovery point |
| **Databases (PostgreSQL / SQL Server / MySQL)** | Automated Point-in-Time Restore (PITR) + Long-Term DB Backup | Encrypted with Key Vault-managed policies |
| **Storage Accounts** | Soft-delete + Storage Account Backup & Geo-Replication | Hot / Cool lifecycle compliance |

---

## 2. Disaster Recovery Topologies & RTO / RPO

| Topology | Use Case | Routing Mechanism | Failover Execution |
| :--- | :--- | :--- | :--- |
| **Active / Active (India & USA)** | Global customer-facing 3-Tier Web Apps | **Azure Front Door** & **Traffic Manager** health probes | Automatic origin health-probe shift to healthy region WAF App Gateway |
| **Active / Passive** | Regional stateful databases & internal LOB systems | DNS / VPN Gateway / ExpressRoute failover | Promote passive replica, validate Private Endpoints, run smoke test |

---

## 3. Scheduled Failover Testing Checklist

- [ ] Verify **RTO** (Recovery Time Objective) and **RPO** (Recovery Point Objective) targets against SLA prior to drill.
- [ ] Simulate India region origin health-probe failure in **Azure Front Door** and confirm seamless routing to **USA** Application Gateway (WAF).
- [ ] Validate **Azure Bastion**, **Azure Key Vault**, and **Internal Load Balancer** connectivity in the target failover region.
- [ ] Verify **Azure Monitor**, **Log Analytics**, and **Application Insights** telemetry continuity during failover.
- [ ] Record drill timings and sign-off in Azure Boards / Remedy change logs.
