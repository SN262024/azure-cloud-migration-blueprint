# Azure Cloud Migration Blueprint & Cutover Runbook

![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-Migration_Blueprint-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Architecture](https://img.shields.io/badge/Architecture-CAF_%26_Hub--Spoke-00D2FF?style=for-the-badge)
![Runbook](https://img.shields.io/badge/Operations-Cutover_%26_HA-A78BFA?style=for-the-badge)
![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

End-to-end **Azure Cloud Migration Architecture Blueprint**, covering workload decision matrices (VM OS-disk/custom-image rehost vs. Docker/AKS `.NET` microservice refactoring), wave planning, pre/during/post-migration checklists, production cutover/rollback runbooks, and pre-cutover validation scripts.

---

## Migration Architecture & Wave Flow

```mermaid
flowchart LR
    Assess["Workload Assessment & Decision Matrix"] --> Wave0["Wave 0: CAF Landing Zone & Hub-Spoke"]
    Wave0 --> Wave1["Wave 1: Custom VM Images & UAT Validation"]
    Wave1 --> Wave2["Wave 2: Production HA VMs (Zones / AvSets)"]
    Wave1 --> Wave3["Wave 3: Docker & AKS .NET Microservices"]
    Wave2 --> Cutover["Cutover Runbook & Health Checks"]
    Wave3 --> Cutover
    Cutover --> Monitor["Azure Monitor + Prometheus + Grafana"]
```

---

## Repository Structure

```text
azure-cloud-migration-blueprint/
├── .gitignore
├── LICENSE
├── README.md
├── docs/
│   ├── 01-decision-matrix.md          # Rehost (VM/OS Disk) vs Refactor (Docker/AKS) matrix
│   ├── 02-wave-planning.md            # Phased Wave 0-3 migration plan
│   ├── 03-migration-checklists.md     # Pre, During, and Post-migration checklists
│   └── 04-cutover-runbook.md          # Cutover sequence & rollback procedure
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
# Verify target service readiness during cutover window
chmod +x ./scripts/pre-cutover-healthcheck.sh
./scripts/pre-cutover-healthcheck.sh "https://orders-internal.corp.local/health/ready" 200
```
