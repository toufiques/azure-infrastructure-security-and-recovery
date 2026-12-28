# 05 — SQL Backup and Automation

## Objective
Implement native SQL Server Express full backups, automate execution, retain recent backup files, and verify integrity.

## Backup location and permissions
- Backup directory: `C:\SQLBackups`
- Log directory: `C:\SQLBackups\BackupLogs`
- Database: `AppDB`
- SQL instance: `localhost`

The SQL Server service identity was granted required folder permissions. The Windows account running the scheduled task also required SQL backup permissions and NTFS permissions for logging and retention cleanup.

## Manual backup and restore validation
A full backup was created using SSMS. The initial backup was approximately 4.30 MB. `RESTORE VERIFYONLY` reported that the backup set was valid. A separate database `AppDB_RestoreTest` was restored and the three expected sample records were verified; the original `AppDB` remained intact.

## Scheduled backup
SQL Server Express does not include SQL Server Agent. Windows Task Scheduler was used.

| Setting | Configuration |
|---|---|
| Task | `Daily-AppDB-Full-Backup` |
| Schedule | Daily at 10:00 PM (VM local time) |
| Script | `C:\SQLBackups\Backup-AppDB.ps1` |
| Authentication | Windows Authentication (`sqlcmd -E`) |
| Retention | Timestamped files older than seven days removed |
| Logging | `C:\SQLBackups\BackupLogs` |

The task was manually run from Task Scheduler. Last Run Result was `0x0`. A timestamped backup and log were created, and `RESTORE VERIFYONLY` succeeded against the scheduled backup file.

## Operational cautions
- The scheduled-task identity must have SQL backup permissions.
- The SQL Server service identity must be able to write backup files.
- The task identity needs folder permissions for logs and retention cleanup.
- File existence and non-zero size alone do not prove integrity; use `RESTORE VERIFYONLY` and periodic restore tests.
- A backup stored only on the same VM does not protect against loss of that VM or its underlying storage.
