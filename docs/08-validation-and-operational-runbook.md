# 08 — Validation and Operational Runbook

## Validation summary
| Area | Validation | Outcome |
|---|---|---|
| Network administration | Bastion access to both original VMs | Successful |
| NSG rules | IP flow verify for targeted RDP and SQL flows | Expected allow/deny results |
| Web role | IIS service, port 80 listener, local default page | Successful |
| Database role | SQL Server service, TCP 1433 listener, local query | Successful |
| Web-to-DB path | TCP 1433 and SQL login query from Web VM | Successful |
| SQL permissions | SELECT/INSERT/UPDATE granted; DELETE denied | Verified |
| SQL backup | Manual full backup and `RESTORE VERIFYONLY` | Successful |
| SQL restore | Restored to `AppDB_RestoreTest`; three records checked | Successful |
| SQL automation | Task Scheduler result `0x0`; file and log created | Successful |
| Azure VM Backup | Initial jobs and sub-tasks | Completed |
| Recovery points | Application-consistent recovery points for both VMs | Confirmed |
| Alternate VM restore | OS, Bastion, SQL service and AppDB validated | Successful |
| Cleanup | Restore-test VM, disk and NIC deleted; vault soft-deleted | Completed as recorded |

## SQL backup runbook
1. Confirm SQL Server service is running.
2. Confirm `C:\SQLBackups` exists and has adequate free space.
3. Check the latest `Backup_*.log`.
4. Confirm a new timestamped `AppDB_Full_*.bak` exists and is non-zero.
5. Review Task Scheduler `Daily-AppDB-Full-Backup` Last Run Result.
6. Periodically run `RESTORE VERIFYONLY` against a recent backup.
7. Perform a separate restore test periodically.

## Network validation runbook
1. Confirm intended NSG association on each subnet.
2. Review effective security rules after changes.
3. Use Network Watcher IP flow verify for the specific source, destination, protocol and port.
4. Test the real application connection separately; IP flow verify is not an end-to-end application test.
5. Review Windows Defender Firewall independently.

## Azure VM Backup runbook
1. Review protected-item health and backup job history.
2. Confirm latest recovery point exists.
3. Check consistency and vault transfer status.
4. For restore tests, use an alternate VM name and avoid replacing the original.
5. Validate OS startup, network configuration, application services and data.
6. Clean up temporary restored resources after validation.

## Known limitations and follow-up areas
No custom web application, high availability, cross-region DR, centralized monitoring or alerting were implemented. RBAC, Entra ID governance, disk encryption posture and patch compliance require separate assessment. NSG restrictions were targeted to RDP and SQL; there is no comprehensive deny-by-default VNet policy.
