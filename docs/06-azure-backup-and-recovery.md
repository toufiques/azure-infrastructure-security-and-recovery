# 06 — Azure VM Backup and Recovery

## Vault and policy
| Setting | Value |
|---|---|
| Vault | `RSV-Network-Lab1-CI` |
| Region | Central India |
| Redundancy | LRS |
| Soft delete | Enabled |
| Policy | `POL-VM-Daily-7Days` |
| Policy type | Standard |
| Schedule | Daily, 11:00 PM IST |
| Daily retention | 7 days |
| Instant Restore snapshot retention | 1 day |

Both `VM-Web01` and `VM-DB01` were protected. Initial backup jobs completed successfully.

## Backup validation
For both VMs, recovery points were available and reported application-consistent. Snapshot, transfer-to-vault, and backup-validation sub-tasks all completed. The restore wizard displayed `Snapshot and Vault-Standard`.

## Alternate-location restore test
`VM-DB01` was restored as `VM-DB01-RestoreTest` in `RG-Network-Lab1`, using `VNet-Lab1` and `Subnet-DB`.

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

The original `VM-DB01` remained intact. The alternate restored VM, its restored managed disk, and NIC were subsequently deleted.

## Recovery interpretation and limitations
The alternate-location restore demonstrated that the selected recovery point could recreate a VM and recover the SQL workload. This was not a test of cross-region recovery, application failover, or measured production RTO/RPO.
