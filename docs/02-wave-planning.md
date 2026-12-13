# 02 — Migration Wave Planning

Workloads are executed in structured, low-risk waves tracked through **Azure Boards** sprints and enterprise change tickets.

| Wave | Scope | Dependencies | Validation Gate | Target Outcome |
| :--- | :--- | :--- | :--- | :--- |
| **Wave 0 — Foundation** | CAF Management Groups, RBAC, Azure Policy, Hub-and-Spoke VNets, Azure Firewall, NSGs | Subscription readiness & IPAM allocation | `validate-landing-zone.ps1` passes | Secure, policy-compliant Landing Zone |
| **Wave 1 — Non-Prod & Custom Images** | Generalized custom VM images, Dev/UAT OS-disk VM builds, additional NICs & data disks | Wave 0 Hub-and-Spoke live | Image boot & NSG flow verification | Repeatable golden VM provisioning |
| **Wave 2 — Production HA VMs** | Linux billing/management workloads deployed across Availability Sets & Zones | Wave 1 golden images + Action Group alerts | Azure Metrics & Action Group alert test | Fault-tolerant production VM tier |
| **Wave 3 — AKS Microservices** | Containerized `.NET` microservices deployed via Azure DevOps YAML + SonarQube/Trivy gates | Wave 0 ACR + AKS + Log Analytics | Pod readiness, HPA & Prometheus scrape check | Automated Dev-to-Prod container delivery |
