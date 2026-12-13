# 01 — Workload Migration Decision Matrix (HLD Compute, Database & Storage)

Use this matrix to classify workloads prior to wave assignment within the Azure CAF Landing Zone & Hub-and-Spoke architecture.

| Workload Type | Recommended Strategy | Target Azure Platform | High Availability & BCDR Pattern | Primary Tooling |
| :--- | :--- | :--- | :--- | :--- |
| Legacy Linux Billing & 3-Tier Apps | **Rehost (Lift & Shift)** | Azure VMs / VMSS (OS Disks & Custom Images) | Availability Sets / Zones + VM Backup + Azure Bastion | Terraform, Managed Disks, Custom VM Images |
| Web Tier & Event-Driven APIs | **Replatform (PaaS)** | Azure Web App / App Services / Azure Functions | AppGW WAF + Front Door Active/Active (India & USA) | Azure DevOps YAML, GitHub Actions, App Insights |
| Enterprise `.NET` Microservices | **Refactor / Containerize** | Azure Kubernetes Service (AKS) / ACS | Multi-zone Node Pools + HPA + Private Endpoints | Docker, ACR, Helm / K8s, Managed Identity |
| Relational Databases | **Migrate / Replatform** | PostgreSQL, SQL Server, MySQL | Dedicated Database Subnet + NSG + DB Backup + RTO/RPO DR | Private Endpoint, Azure Key Vault, Geo-Backup |
| Object & File Storage | **Consolidate & Tier** | Azure Storage Account | Storage Account Backup + Hot/Cool Lifecycle Tiering | Azure Policy, Lifecycle Management |

---

## Security & Identity Prerequisites

1. **Identity (IAM):** Entra ID setup with Users/Groups, AD Sync from On-Prem AD, RBAC, MFA, and PIM Roles.
2. **Zero-Trust Network:** Front Door -> Application Gateway with WAF -> Frontend Subnet -> Internal Load Balancer -> Backend Subnet -> Database Subnet, managed via Azure Bastion (zero direct internet RDP/SSH).
3. **Private Connectivity:** Hybrid workloads connect via **VPN Gateway (Site-to-Site)** or **ExpressRoute** into the Hub VNet.
