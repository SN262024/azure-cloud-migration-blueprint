# Azure Cloud Migration & BCDR Blueprint

![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-Migration_%26_BCDR-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-Front_Door_%26_Hub--Spoke-00D2FF?style=for-the-badge)
![BCDR](https://img.shields.io/badge/DR-Active%2FActive_%26_Active%2FPassive-A78BFA?style=for-the-badge)
![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

End-to-end **Azure Cloud Migration, Backup & Disaster Recovery Blueprint**, covering workload decision matrices (VMs/VMSS, Web App/App Services, Functions, AKS/ACS, PostgreSQL/SQL Server/MySQL), wave planning, pre/during/post-migration checklists, cutover/rollback runbooks, Active/Active (India + USA) failover testing, and validation scripts.

---

## Migration & Active/Active BCDR Flow

```mermaid
flowchart LR
    Assess["Workload Decision Matrix (VM/VMSS/PaaS/AKS/DB)"] --> Wave0["Wave 0: CAF Policy, Entra ID/PIM & Hub-Spoke"]
    Wave0 --> Wave1["Wave 1: Custom VM Images & UAT Validation"]
    Wave1 --> Wave2["Wave 2: Production 3-Tier VMs & DB Backup"]
    Wave1 --> Wave3["Wave 3: AKS .NET Microservices & App Services"]
    Wave2 --> Cutover["Cutover Runbook & Health Checks"]
    Wave3 --> Cutover
    Cutover --> BCDR["Active/Active (India & USA Front Door) + Failover Testing"]
```

---

## Repository Structure

```text
azure-cloud-migration-blueprint/
├── .gitignore
├── LICENSE
├── README.md
├── docs/
│   ├── 01-decision-matrix.md          # Compute, DB & Storage migration decision matrix
│   ├── 02-wave-planning.md            # Phased Wave 0-3 migration plan
│   ├── 03-migration-checklists.md     # Pre, During, and Post-migration checklists
│   ├── 04-cutover-runbook.md          # Cutover sequence & rollback procedure
│   └── 05-bcdr-failover-runbook.md    # VM/DB/Storage Backup, RTO/RPO & Active/Active DR
└── scripts/
    ├── validate-landing-zone.ps1      # PowerShell Hub-Spoke peering & NSG validator
    └── pre-cutover-healthcheck.sh     # Bash HTTP endpoint readiness verifier
```

---

## Quick Start

```powershell
# Validate Hub-and-Spoke peering and NSGs prior to Wave cutover
pwsh ./scripts/validate-landing-zone.ps1 -HubResourceGroup "rg-hub-prod" -SpokeResourceGroup "rg-spoke-prod"
```

```bash
# Verify target service readiness during cutover or failover drill
chmod +x ./scripts/pre-cutover-healthcheck.sh
./scripts/pre-cutover-healthcheck.sh "https://orders-internal.corp.local/health/ready" 200
```
