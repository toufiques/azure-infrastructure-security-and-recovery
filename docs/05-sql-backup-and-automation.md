# 05 — SQL Backup and Automation

## Objective

Implement native SQL Server Express full backups, automate execution, retain recent backup files, and validate backup integrity through separate verification activities.

## Backup location and permissions

- Backup directory: `C:\SQLBackups`
- Log directory: `C:\SQLBackups\BackupLogs`
- Database: `AppDB`
- SQL instance: `localhost`
- Script: `C:\SQLBackups\Backup-AppDB.ps1`

The SQL Server service identity was granted the required folder permissions to write backup files. The Windows account running the scheduled task required SQL backup permissions and NTFS permissions for logging and retention cleanup.

## Manual backup and restore validation

A full backup was created using SSMS. The initial backup was approximately 4.30 MB. `RESTORE VERIFYONLY` reported that the backup set was valid. A separate database, `AppDB_RestoreTest`, was restored and the three expected sample records were verified; the original `AppDB` remained intact.

## Scheduled backup configuration

SQL Server Express does not include SQL Server Agent. Windows Task Scheduler was used to run the PowerShell script.

| Setting | Configuration |
|---|---|
| Task | `Daily-AppDB-Full-Backup` |
| Schedule | Daily at 10:00 PM (VM local time) |
| Script | `C:\SQLBackups\Backup-AppDB.ps1` |
| Authentication | Windows Authentication (`sqlcmd -E`) |
| Retention | Timestamped `.bak` files older than seven days removed |
| Logging | `C:\SQLBackups\BackupLogs` |

The task was manually run from Task Scheduler. Last Run Result was `0x0`. A timestamped backup and log were created, and `RESTORE VERIFYONLY` succeeded against the scheduled backup file.

## What the script does — and does not do

The published script:

1. Creates the log directory if required.
2. Locates `sqlcmd.exe`.
3. Runs a native SQL full backup with `CHECKSUM` using Windows Authentication.
4. Checks the `sqlcmd` exit code.
5. Checks that the backup file exists and is non-zero in size.
6. Removes matching backup files older than seven days.
7. Writes execution messages to a timestamped log.

The script does **not** run `RESTORE VERIFYONLY`, perform a restore test, upload backup files to external storage, or independently validate that a backup is recoverable. Those checks were performed separately during the exercise. File existence and non-zero size alone do not prove integrity.

## Operational cautions

- The scheduled-task identity must have SQL backup permissions.
- The SQL Server service identity must be able to write backup files.
- The task identity needs folder permissions for logs and retention cleanup.
- Periodically run `RESTORE VERIFYONLY` and perform a separate restore test.
- A backup stored only on the same VM does not protect against loss of that VM or its underlying storage.
- Protect the script and scheduled task from unauthorized modification in any operational environment.
