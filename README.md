# Azure Infrastructure Security and Recovery

**Portfolio engagement | Azure Cloud & Infrastructure Engineering**

A self-directed Azure reference implementation covering infrastructure assessment, network security hardening, Windows Server and SQL Server Express configuration, native SQL backup automation, Azure VM Backup, and alternate-location recovery validation.

> **Engagement context:** This repository documents hands-on work performed in a personal Azure pay-as-you-go subscription. It is not a customer production deployment, formal security audit, or production-readiness certification.

## Objectives

- Assess a two-VM Azure environment and document infrastructure gaps.
- Apply targeted network access controls using subnet-associated Network Security Groups (NSGs).
- Configure Windows Server 2022, IIS, and SQL Server 2022 Express.
- Validate restricted Web-tier-to-Database-tier connectivity.
- Implement native SQL full backups with scheduled execution and file retention.
- Configure Azure VM Backup temporarily and validate alternate-location recovery.

## Environment overview

Resource names in this public repository are generalized documentation aliases. They are not asserted to be the literal names used in the subscription. Network ranges, VM roles, service versions, and observed validation outcomes describe the implementation.

| Functional name | Deployed resource name | Configuration |
|---|---|---|
| Resource group | `RG-Azure-Infra` | Central India |
| Application VNet | `VNet-Azure-Infra` | `10.10.0.0/16` |
| Web subnet | `Subnet-Web` | `10.10.1.0/24` |
| Database subnet | `Subnet-DB` | `10.10.2.0/24` |
| Web VM | `VM-Web01` | Windows Server 2022, IIS, Standard D2s v3 |
| Database VM | `VM-DB01` | Windows Server 2022, SQL Server 2022 Express, Standard D2s v3 |
| Test database | `AppDB` | SQL Server Express database |
| Administrative access | Azure Bastion Developer | Used to connect to both original VMs |

Private IP addresses used during the implementation:

- Web VM: `10.10.1.4`
- Database VM: `10.10.2.4`

Public IP addresses were removed from the two original VMs. Azure Bastion Developer was used for administrative access. The aliases above are used consistently across this repository to avoid publishing environment-specific resource naming.

## Architecture

```mermaid
flowchart TB
  Admin[Administrator] --> Bastion[Azure Bastion Developer]
  Bastion --> Web[Web VM<br/>Windows Server 2022 / IIS]
  Bastion --> DB[Database VM<br/>Windows Server 2022 / SQL Server Express]
  Web -->|TCP 1433 - restricted| DB
  subgraph VNet[Application VNet - 10.10.0.0/16]
    subgraph WebSubnet[Web subnet - 10.10.1.0/24]
      Web
    end
    subgraph DbSubnet[Database subnet - 10.10.2.0/24]
      DB
    end
  end
  Task[Windows Task Scheduler] --> Script[SQL full-backup script]
  Script --> DB
  Vault[Recovery Services vault<br/>temporary protection] -. VM protection .-> Web
  Vault -. VM protection .-> DB
```

## Repository contents

- `docs/01-infrastructure-assessment.md` — baseline assessment and identified gaps
- `docs/02-architecture-and-design.md` — topology, resource mapping, and design decisions
- `docs/03-network-security-implementation.md` — NSG rules, Windows Firewall, and validation
- `docs/04-windows-and-sql-implementation.md` — Windows Server, IIS, and SQL configuration
- `docs/05-sql-backup-and-automation.md` — native SQL backup and Task Scheduler automation
- `docs/06-azure-backup-and-recovery.md` — temporary Azure VM Backup configuration and restore validation
- `docs/07-cost-and-resource-cleanup.md` — indicative cost model and cleanup status
- `docs/08-validation-and-operational-runbook.md` — validation summary and operational checks
- `diagrams/` — Mermaid architecture and recovery-flow source files
- `scripts/Backup-AppDB.ps1` — SQL Server Express backup automation script

## Implementation summary

### Infrastructure assessment

The initial review identified public IP exposure on the two VMs, legacy custom RDP rules, an obsolete HTTP rule on the database NSG, and the absence of a tested backup/recovery process. Monitoring, boot diagnostics, update configuration, auto-shutdown, RBAC, Entra ID governance, encryption posture, and patch compliance were recorded as areas requiring further review rather than claimed as completed remediations.

### Network security

- Removed public IP addresses from the original VMs.
- Removed legacy custom RDP allow rules and the obsolete HTTP rule on the database NSG.
- Added targeted RDP and deny rules, and SQL allow/deny rules for the database VM.
- Restricted Windows Firewall SQL ingress to the Web VM private IP.
- Used Network Watcher IP flow verify to check selected NSG allow/deny outcomes.

**Important Bastion rule qualification:** The custom RDP rule in the environment used source `168.63.129.16/32` and was named `Allow-Bastion-RDP`. Bastion connectivity was tested successfully, but this observation alone does not establish that this address is the correct or complete Bastion source for other deployments. Validate the current Azure Bastion SKU-specific NSG requirements and the actual traffic path before reusing the rule. The default `AllowVnetInBound` rule remained present; this was not a comprehensive deny-by-default network policy.

### Windows, IIS, and SQL Server

- Installed IIS on the Web VM and validated the default IIS welcome page locally.
- Installed SQL Server 2022 Express Database Engine on the Database VM.
- Configured TCP/IP on port 1433 and created `AppDB` with a sample table and three test records.
- Created a SQL application login and validated its `SELECT`, `INSERT`, and `UPDATE` permissions; `DELETE` was denied.
- Validated SQL connectivity from the Web VM to the Database VM.

No custom web application was deployed. The SQL test connection used `TrustServerCertificate=True`; production deployments should use a properly issued certificate and validate the certificate chain and server identity.

### SQL backup automation

- Created native full backups of `AppDB` under `C:\SQLBackups`.
- Used PowerShell, `sqlcmd`, and Windows Task Scheduler because SQL Server Express does not include SQL Server Agent.
- Configured daily execution at 10:00 PM VM local time, timestamped output, log files, and seven-day file retention.
- Validated manual and scheduled backup files with `RESTORE VERIFYONLY`; a separate restore test to `AppDB_RestoreTest` also succeeded.

The script checks command exit status, backup-file existence, and non-zero size. `RESTORE VERIFYONLY` and restore testing were separate validation activities, not automated by this script.

### Azure VM Backup and recovery

Both original VMs were temporarily protected by a Recovery Services vault using a daily policy with seven-day retention. Application-consistent recovery points were created. The Database VM was restored to an alternate VM, and Windows startup, Bastion access, SQL Server service, `AppDB`, and three sample records were validated.

Temporary restored resources were deleted. Backup data and the Recovery Services vault were subsequently deleted; the vault appeared in Azure's soft-deleted state with a scheduled purge date at the time of the recorded cleanup. Permanent purge was not claimed as completed.

## Key outcomes

- Removed public IP exposure from the original VMs and validated Bastion administration.
- Implemented targeted subnet-level NSG controls and Windows Firewall restrictions for SQL traffic.
- Verified selected network flows using Network Watcher IP flow verify.
- Configured IIS and SQL Server Express, including SQL authentication and database permissions.
- Automated daily SQL full backups with seven-day file retention and separately validated backup integrity.
- Created application-consistent Azure VM recovery points and completed an alternate-location VM restore test.
- Cleaned up temporary restore resources and deleted the Recovery Services vault, subject to soft-delete retention.

## Scope boundaries and limitations

The implementation did not include:

- A custom production application or public web ingress.
- High availability, clustering, load balancing, or cross-region disaster recovery.
- Centralized monitoring, alerting, or a full operational observability stack.
- A comprehensive Entra ID, RBAC, encryption, or patch-compliance assessment.
- A general deny-by-default VNet security policy.
- Formal security audit, compliance certification, or production RTO/RPO testing.

## Security and publication notes

- Do not publish credentials, subscription IDs, tenant IDs, personal public IP addresses, access tokens, private keys, or unredacted screenshots.
- The SQL application-login password is not included.
- Private RFC1918 addresses and resource names are included as implementation details; remove or generalize them if you prefer not to disclose your topology.
- The backup script assumes the executing Windows identity has SQL backup permissions and required NTFS permissions. The SQL Server service identity must be able to write to the backup folder.
- Sample database records are test data only.

## Disclaimer

This repository is a technical portfolio reference describing a self-directed implementation. It is not a customer case study, formal security audit, or production-readiness approval. Validate current Azure behavior, SKU-specific requirements, pricing, regional availability, and organizational security policies before adapting the design.
