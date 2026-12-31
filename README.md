# Azure Infrastructure Security, Recovery, Monitoring and Governance

**Portfolio engagement | Azure Cloud & Infrastructure Engineering**

A self-directed Microsoft Azure reference implementation demonstrating infrastructure assessment, network security hardening, Windows Server and SQL Server Express administration, backup and recovery validation, monitoring, alerting, cost review, and governance controls.

> **Engagement scope:** This repository documents a self-directed technical implementation in an Azure pay-as-you-go subscription. It is a portfolio reference, not a customer production deployment, formal security audit, or production-readiness certification.

## Objectives

- Assess an Azure two-tier infrastructure environment and identify operational and security gaps.
- Apply network segmentation and restrict administrative and application traffic.
- Configure Windows Server 2022, IIS, and SQL Server 2022 Express.
- Validate application-to-database connectivity and database permission boundaries.
- Implement native SQL database backup automation and validate Azure VM backup and recovery.
- Establish Azure Monitor metric alerting and Activity Log alerting.
- Review infrastructure costs and identify cost-control opportunities.
- Assess RBAC, resource tagging, Azure Policy remediation, resource locks, and audit visibility.

## Reference environment

The implementation used a two-VM Azure environment in Central India.

| Component | Reference configuration |
|---|---|
| Cloud platform | Microsoft Azure |
| Region | Central India |
| Network | One virtual network with separate web and database subnets |
| Web tier | Windows Server 2022 with IIS |
| Database tier | Windows Server 2022 with SQL Server 2022 Express |
| Database | `AppDB` (test data) |
| Administration | Azure Bastion Developer |
| Network security | Subnet-level Network Security Groups and guest firewall controls |
| Monitoring | Azure Monitor Metrics and Activity Log alerts |
| Governance | Azure RBAC, Azure Policy, resource tags and resource lock |

## Architecture overview

```mermaid
flowchart TB
    Admin[Administrator] --> Bastion[Azure Bastion]
    subgraph Azure["Microsoft Azure"]
        subgraph Network["Virtual network"]
            subgraph WebSubnet["Web subnet"]
                WEB["Web VM<br/>Windows Server 2022<br/>IIS"]
            end
            subgraph DbSubnet["Database subnet"]
                DB["Database VM<br/>Windows Server 2022<br/>SQL Server Express"]
            end
            WEB -->|"Restricted SQL traffic<br/>TCP 1433"| DB
        end
        Backup["Azure VM Backup<br/>temporary protection and recovery validation"]
        WEB -. "VM protection" .-> Backup
        DB -. "VM protection" .-> Backup
        Monitor["Azure Monitor"]
        WEB --> Monitor
        DB --> Monitor
        Policy["Azure Policy<br/>tag inheritance"]
        Lock["Resource lock<br/>CanNotDelete"]
        Monitor --> Alerts["Metric and Activity Log alerts"]
        Alerts --> ActionGroup["Action Group<br/>email notification"]
    end
    Bastion --> WEB
    Bastion --> DB
```

## Engagement workstreams and documentation

### 1. Infrastructure assessment and architecture

- `docs/01-infrastructure-assessment.md` — baseline assessment and identified gaps.
- `docs/02-architecture-and-design.md` — topology and design decisions.

### 2. Network security and workload configuration

- `docs/03-network-security-implementation.md` — NSG configuration and network validation.
- `docs/04-windows-and-sql-implementation.md` — Windows Server, IIS and SQL configuration.

### 3. Backup, recovery and operational validation

- `docs/05-sql-backup-and-automation.md` — native SQL backup and scheduled execution.
- `docs/06-azure-backup-and-recovery.md` — Azure VM Backup and alternate-location recovery validation.
- `docs/07-cost-and-resource-cleanup.md` — earlier cost observations and temporary resource cleanup.
- `docs/08-validation-and-operational-runbook.md` — validation outcomes and operational procedures.

### 4. Monitoring and operational visibility

- `stage-04-monitoring-operational-visibility/README.md` — workstream overview.
- `stage-04-monitoring-operational-visibility/docs/01-monitoring-baseline.md` — VM performance baseline.
- `stage-04-monitoring-operational-visibility/docs/02-metric-alerting-and-notifications.md` — CPU metric alerts and email notification.
- `stage-04-monitoring-operational-visibility/docs/03-activity-log-alerting-and-audit.md` — administrative alert rules and Activity Log review.
- `stage-04-monitoring-operational-visibility/docs/04-cost-review-and-optimization.md` — seven-day cost review.
- `stage-04-monitoring-operational-visibility/docs/05-operational-runbook.md` — monitoring and alert response runbook.
- `stage-04-monitoring-operational-visibility/diagrams/` — Mermaid source diagrams.

### 5. Governance, identity and resource compliance

- `stage-05-governance-identity-compliance/README.md` — governance workstream overview.
- `stage-05-governance-identity-compliance/docs/01-governance-findings-and-risk-assessment.md` — consolidated governance findings and recommendations.
- `stage-05-governance-identity-compliance/docs/02-rbac-and-access-governance.md` — RBAC review and access decisions.
- `stage-05-governance-identity-compliance/docs/03-tag-policy-and-compliance.md` — resource tags, policy inheritance and compliance exception.
- `stage-05-governance-identity-compliance/docs/04-resource-lock-and-audit-alerting.md` — deletion protection and Activity Log alerting.
- `stage-05-governance-identity-compliance/docs/05-governance-closure-checklist.md` — closure evidence and follow-up.
- `stage-05-governance-identity-compliance/diagrams/` — Mermaid governance control diagram.

### Supporting repository assets

- `diagrams/` — architecture and implementation diagrams.
- `scripts/Backup-AppDB.ps1` — SQL backup automation script.

## Key implementation outcomes

### Infrastructure and network security
- Removed public IP exposure from the original workload VMs and used Azure Bastion for administration.
- Applied subnet-level NSG controls for administrative and application traffic.
- Restricted SQL connectivity to the authorized web workload and validated allowed and denied network flows using Network Watcher IP flow verification.
- Configured a Windows Firewall rule to restrict SQL Server TCP access.
- Validated IIS-to-SQL connectivity and database permission boundaries.

### Backup and recovery
- Configured scheduled native SQL full backups with seven-day file retention.
- Verified backup integrity using SQL Server restore verification.
- Configured Azure VM Backup temporarily and obtained application-consistent recovery points.
- Restored a VM to an alternate target, validated SQL Server service availability and sample database records, and removed temporary restore resources after testing.
- Deleted the temporary Recovery Services vault protection data after the recovery exercise; backup was not retained as an ongoing service.

### Monitoring and alerting
- Reviewed seven-day CPU metrics: web VM average 1.9688% and maximum 76.45%; database VM average 8.2811% and maximum 99.88%.
- Configured CPU metric alerts for the database VM (>85% average) and web VM (>80% average), with five-minute evaluation frequency and a 15-minute lookback window.
- Configured a shared email Action Group and verified its email receiver with a test notification.
- Enabled Activity Log alert rules for VM deletion, VM restart, and Network Security Group create/update operations.
- Reviewed 727 Activity Log records for 25–31 December 2026 and documented the limitations of the exported event details.

### Governance and identity
- Removed two no-longer-required subscription-level service principal role assignments: Contributor and Storage Blob Data Contributor.
- Retained the user's subscription-level Owner assignment and the policy remediation managed identity's Contributor role scoped to the resource group.
- Confirmed five resource-group tags and Azure Policy inheritance for the Environment tag.
- Reviewed policy compliance at 20 of 21 resources (95%); documented the Network Watcher VM extension exception because the VM was deallocated.
- Implemented a resource-group-level Delete (`CanNotDelete`) lock and validated that it blocked an intentional VM deletion attempt.
- Confirmed three Activity Log alert rules remained enabled.

### Cost review
- Reviewed 79 Cost Management records for 23–29 December 2026.
- The exported total was INR 693.99; the Azure Portal displayed INR 694.00 due to rounding.
- Virtual Machines were the largest service category in the reviewed period, followed by Virtual Network and Storage.
- The cost figures are historical for the stated seven-day window and are not a monthly forecast.

## Security, limitations and publication notes

- Do not commit credentials, passwords, tokens, subscription IDs, tenant IDs, personal email addresses, or personal public IP addresses.
- The SQL application-login password is excluded from the repository.
- The test SQL connection used `TrustServerCertificate=True`; a production deployment should use properly issued and validated TLS certificates.
- IIS default content and sample database records were used for validation; no custom production application or production data was deployed.
- The email Action Group test validated the receiver. It did not prove that a real CPU threshold breach occurred or that a metric alert fired.
- The VM deletion failure recorded on 31 December 2026 was an intentional resource-lock validation test and is not treated as an unexplained operational failure.
- The Azure Policy compliance review had one accepted exception: the Network Watcher extension could not be remediated while its VM was deallocated.
- The Activity Log CSV did not contain enough detail to attribute every failed operation or establish its root cause. Event status alone is not evidence of a security incident.
- Cost figures reflect the specific review period and may differ from current Azure pricing and future usage.
- Azure service capabilities, pricing, regional availability, and portal workflows can change; validate them before reusing this reference design.

## Disclaimer

This repository demonstrates technical implementation and validation in a self-directed Azure environment. It is not a formal security assessment, customer case study, or production-readiness approval. Production adoption requires workload-specific architecture review, security assessment, operational ownership, resilience objectives, monitoring coverage, and cost validation.
