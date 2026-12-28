# Azure Infrastructure Security and Recovery

**Portfolio engagement | Azure Cloud & Infrastructure Engineering**

A hands-on Azure reference implementation covering infrastructure assessment, network security hardening, Windows Server and SQL Server Express configuration, backup automation, Azure VM Backup, and recovery validation.

> **Scope:** This repository documents a self-directed implementation in an Azure pay-as-you-go subscription. It is not a claim of a customer production deployment.

## Objectives

- Assess a two-VM Azure environment.
- Harden network access using subnet-level Network Security Groups (NSGs).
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

The VMs used static private IP addresses during the implementation:

- Web VM: `10.10.1.4`
- DB VM: `10.10.2.4`

Public IP addresses were removed from the original VMs to support private administration and internal communication.

## Architecture

```mermaid
flowchart TB
  Admin[Administrator] --> Bastion[Azure Bastion Developer]
  Bastion --> Web[VM-Web01<br/>Windows Server 2022 / IIS]
  Bastion --> DB[VM-DB01<br/>Windows Server 2022 / SQL Server Express]
  Web -->|TCP 1433 - Restricted| DB

  subgraph VNet-Lab1[Azure VNet-Lab1 - 10.10.0.0/16]
    subgraph WebSubnet[Subnet-Web - 10.10.1.0/24]
      Web
    end
    subgraph DBSubnet[Subnet-DB - 10.10.2.0/24]
      DB
    end
  end

  Task[Windows Task Scheduler] --> SQLBackup[SQL Full Backup Script]
  SQLBackup --> DB
  Vault[Recovery Services Vault] -. VM Protection .-> Web
  Vault -. VM Protection .-> DB
```

## Repository contents

- `docs/01-infrastructure-assessment.md` — baseline assessment and identified gaps
- `docs/02-architecture-and-design.md` — topology and design decisions
- `docs/03-network-security-implementation.md` — NSG rules and network validation
- `docs/04-windows-and-sql-implementation.md` — IIS and SQL Server configuration
- `docs/05-sql-backup-and-automation.md` — SQL backup automation
- `docs/06-azure-backup-and-recovery.md` — Azure VM Backup and recovery validation
- `docs/07-cost-and-resource-cleanup.md` — cost considerations and resource cleanup
- `docs/08-validation-and-operational-runbook.md` — validation procedures and operational runbook
- `diagrams/` — Mermaid architecture and recovery-flow diagrams
- `scripts/Backup-AppDB.ps1` — SQL backup automation script

## Network security implementation

Network access was controlled using subnet-level NSG associations.

Key controls implemented:

- Removed previously configured RDP access rules.
- Added Bastion-related RDP access rules for administrative connectivity.
- Added explicit deny rules to restrict direct RDP access from the virtual network.
- Allowed SQL traffic on TCP 1433 only from the designated Web VM to the DB VM.
- Added a deny rule for other virtual-network sources attempting to access SQL on the DB VM.
- Configured Windows Firewall on the DB VM to restrict SQL traffic to the Web VM's private IP.

Network Watcher IP flow verify was used to validate the intended allowed and denied NSG flows.

## SQL Server backup and automation

SQL Server Express was configured with a native full database backup process.

The implementation included:

- Full database backup of `AppDB`.
- Backup storage under `C:\SQLBackups`.
- PowerShell automation using `sqlcmd`.
- Windows Task Scheduler for daily execution.
- Timestamped backup files and execution logs.
- Seven-day backup file retention.
- Backup validation using SQL Server `RESTORE VERIFYONLY`.

SQL backup file retention was managed by the PowerShell script. Azure VM Backup used a separate daily backup policy with seven-day retention.

## Azure VM Backup and recovery validation

Azure VM Backup was configured for both original VMs using a Recovery Services vault.

The implementation included:

- Daily backup policy with seven-day retention.
- Initial backup execution and recovery-point validation.
- Application-consistent recovery points for both VMs.
- Alternate-location restore of `VM-DB01`.
- Validation of the restored VM's SQL Server service and `AppDB` records.
- Deletion of temporary restored resources after validation.

The Recovery Services vault and associated backup data were subsequently deleted. The vault remained subject to Azure soft-delete retention and its scheduled purge date; permanent purge was not claimed as completed.

## Key outcomes

- Removed public IP exposure from the original VMs and used Azure Bastion Developer for administration.
- Implemented subnet-level NSG controls to restrict RDP access and permit SQL traffic only from the designated Web VM.
- Added explicit deny rules for unauthorized RDP and SQL traffic.
- Verified allowed and denied network flows using Network Watcher IP flow verify.
- Configured IIS and SQL Server Express, including SQL authentication and database permissions.
- Automated daily SQL full backups using Windows Task Scheduler and PowerShell, with seven-day file retention.
- Configured Azure VM Backup and created application-consistent recovery points for both VMs.
- Performed alternate-location recovery of `VM-DB01` and validated SQL Server availability and sample database records.
- Removed temporary recovery resources and deleted the Recovery Services vault, subject to Azure soft-delete retention.

## Security and publication notes

- Credentials, subscription IDs, tenant IDs, personal IP addresses, access tokens, and other sensitive information must not be published.
- The SQL application-login password is excluded from this repository.
- The private test SQL connection used `TrustServerCertificate=True`; production deployments should use properly issued and validated TLS certificates.
- IIS default page was used for validation; no custom production application was deployed.
- Sample database records are test data only.
- The implementation used SQL Server Express and should not be interpreted as a production SQL Server deployment.

## Scope limitations

This reference implementation focused on infrastructure security, connectivity, backup, and recovery validation. The following areas were outside its implementation scope:

- High availability and clustering.
- Cross-region disaster recovery.
- Centralized monitoring and alerting.
- Comprehensive Entra ID and RBAC governance review.
- Production application deployment.
- Formal security audit or compliance certification.

## Disclaimer

This repository is a technical learning and portfolio reference, not a formal security audit or production-readiness approval. Validate current Azure behavior, pricing, regional availability, security requirements, and organizational policies before reusing the implementation in another environment.
