# Azure Infrastructure Security and Recovery

**Portfolio engagement | Azure Cloud & Infrastructure Engineering**

A hands-on Azure reference implementation covering infrastructure assessment, network security hardening, Windows Server and SQL Server Express configuration, backup automation, Azure VM Backup, and recovery validation.

> **Scope:** This repository documents a self-directed implementation in an Azure pay-as-you-go subscription. It is not a claim of a customer production deployment.

## Objectives
- Assess a two-VM Azure environment.
- Harden network access using subnet-level NSGs.
- Configure Windows Server 2022, IIS, and SQL Server 2022 Express.
- Validate restricted Web-to-DB connectivity.
- Implement native SQL full backups and scheduled automation.
- Configure Azure VM Backup and validate alternate-location VM recovery.

## Environment summary

| Component | Configuration |
|---|---|
| Cloud | Microsoft Azure, Central India |
| Resource group | `RG-Network-Lab1` |
| VNet | `VNet-Lab1` — `10.10.0.0/16` |
| Web subnet | `Subnet-Web` — `10.10.1.0/24` |
| DB subnet | `Subnet-DB` — `10.10.2.0/24` |
| Web VM | `VM-Web01`, Windows Server 2022, IIS |
| DB VM | `VM-DB01`, Windows Server 2022, SQL Server 2022 Express |
| Database | `AppDB` |
| Administration | Azure Bastion Developer |

The VMs used static private IPs during the exercise: Web `10.10.1.4`, DB `10.10.2.4`. Public IPs were removed from the original VMs.

## Architecture

```mermaid
flowchart TB
  Admin[Administrator] --> Bastion[Azure Bastion Developer]
  Bastion --> Web[VM-Web01<br/>Windows Server 2022 / IIS]
  Bastion --> DB[VM-DB01<br/>Windows Server 2022 / SQL Server Express]
  Web -->|TCP 1433, restricted| DB
  subgraph VNet-Lab1[Azure VNet-Lab1 — 10.10.0.0/16]
    subgraph WebSubnet[Subnet-Web — 10.10.1.0/24]
      Web
    end
    subgraph DBSubnet[Subnet-DB — 10.10.2.0/24]
      DB
    end
  end
  Task[Windows Task Scheduler] --> SQLBackup[SQL full backup script]
  SQLBackup --> DB
  Vault[Recovery Services vault] -. VM protection .-> Web
  Vault -. VM protection .-> DB
```

## Repository contents
- `docs/01-infrastructure-assessment.md` — baseline and gaps
- `docs/02-architecture-and-design.md` — topology and design decisions
- `docs/03-network-security-implementation.md` — NSG rules and validation
- `docs/04-windows-and-sql-implementation.md` — IIS and SQL configuration
- `docs/05-sql-backup-and-automation.md` — SQL backup automation
- `docs/06-azure-backup-and-recovery.md` — Azure VM Backup and recovery
- `docs/07-cost-and-resource-cleanup.md` — cost model and cleanup
- `docs/08-validation-and-operational-runbook.md` — validation and runbook
- `diagrams/` — Mermaid source diagrams
- `scripts/Backup-AppDB.ps1` — backup automation script
- `screenshots/` — portal evidence

## Key outcomes
- Removed public IP exposure from original VMs and used Bastion for administration.
- Added explicit NSG rules for Bastion RDP and restricted Web-to-DB SQL traffic.
- Verified allowed and denied flows using Network Watcher IP flow verify.
- Validated IIS, SQL Server TCP connectivity, and SQL permissions.
- Automated daily SQL full backups with seven-day file retention.
- Created application-consistent Azure VM recovery points for both VMs.
- Restored `VM-DB01` to an alternate VM, verified SQL Server and three sample records, then deleted temporary restored resources.

## Security and publication notes
- Never publish credentials, subscription IDs, tenant IDs, personal IP addresses, tokens, or unredacted screenshots.
- SQL application-login password is excluded.
- The private test SQL connection used `TrustServerCertificate=True`; production should use properly issued and validated TLS certificates.
- IIS default page was used for validation; no custom production application was deployed.
- Sample database records are test data only.

## Disclaimer
This is a technical learning and portfolio reference, not a formal security audit or production-readiness approval. Validate current Azure behavior, pricing, regional availability, and organizational policies before reuse.
