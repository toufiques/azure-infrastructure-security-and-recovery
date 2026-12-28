# 06 — Azure VM Backup and Recovery

## Vault and policy configuration

| Setting | Value |
|---|---|
| Vault (documentation alias) | `RSV-Azure-Infra-CI` |
| Region | Central India |
| Redundancy | LRS |
| Soft delete | Enabled |
| Policy | `POL-VM-Daily-7Days` |
| Policy type | Standard |
| Schedule | Daily, 11:00 PM IST |
| Daily retention | 7 days |
| Instant Restore snapshot retention | 1 day |

Both original VMs (`VM-Web01` and `VM-DB01`) were protected. Initial backup jobs completed successfully.

## Backup validation

For both VMs, recovery points were available and reported application-consistent. Snapshot, transfer-to-vault, and backup-validation sub-tasks completed. The restore wizard displayed `Snapshot and Vault-Standard`.

## Alternate-location restore test

The Database VM was restored as `VM-DB-RestoreTest` in `RG-Azure-Infra`, using `VNet-Azure-Infra` and `Subnet-DB`.

| Validation | Result |
|---|---|
| Restore job | Completed (100%) |
| Transfer data from vault | Completed |
| Create restored VM | Completed |
| Restored VM power state | Running |
| Restored private IP | `10.10.2.5` |
| Bastion connectivity | Successful |
| SQL Server service | Running |
| `AppDB` present | Yes |
| Sample records | All three visible |

The original Database VM remained intact. The alternate restored VM, its restored managed disk, and NIC were subsequently deleted.

## Recovery interpretation and limitations

The alternate-location restore demonstrated that the selected recovery point could recreate a VM and recover the SQL workload in the tested environment. This was not a test of cross-region recovery, application failover, measured production RTO/RPO, or full business continuity.

## Cleanup state

Backup data for both original VMs was deleted, and the Recovery Services vault was deleted. The vault subsequently appeared in Azure's deleted-vault management view with a scheduled purge date. At the time of the recorded cleanup, it was soft-deleted and not yet permanently purged. Do not describe permanent purge as completed unless it is separately verified.
