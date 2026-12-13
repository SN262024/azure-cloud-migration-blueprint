# 01 — Workload Migration Decision Matrix (5Rs for Azure)

Use this matrix to classify workloads prior to wave assignment within the Azure CAF Landing Zone.

| Workload Type | Recommended Strategy | Target Azure Platform | High Availability Pattern | Primary Tooling |
| :--- | :--- | :--- | :--- | :--- |
| Legacy Linux Billing & Line-of-Business Apps | **Rehost (Lift & Shift)** | Azure VMs (from OS Disks / Custom Images) | Availability Sets (2+ FDs) or Availability Zones | Terraform, Azure Managed Disks, Custom VM Images |
| Standard Enterprise Web / API Services (.NET) | **Refactor / Containerize** | Azure Kubernetes Service (AKS) | Multi-zone Node Pools + HPA Autoscaling | Docker, ACR, Azure DevOps YAML, Helm / K8s |
| Stateful File / Data Tier Dependencies | **Rehost with Dedicated Data Disks** | Azure VMs + Attached Managed Data Disks | Premium LRS/ZRS Managed Disks + Snapshots | Terraform `vm-ha` module, Azure Backup |
| Static / Deprecated Utilities | **Retire / Consolidate** | Decommissioned post-validation | N/A | Azure Boards / Remedy CMDB tracking |

---

## Selection Criteria

1. **Rehost via Custom Image / OS Disk:** Selected when OS-level dependencies or tight cutover windows prohibit immediate code changes.
2. **Containerize onto AKS:** Selected for `.NET` microservices requiring rapid CI/CD release cadence, horizontal autoscaling, and centralized Prometheus/Grafana observability.
3. **Network & Security Alignment:** Every migrated workload lands inside a Spoke VNet behind Hub Azure Firewall and Subnet NSGs—never directly exposed via uninspected Public IPs.
