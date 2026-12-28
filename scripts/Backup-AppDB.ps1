# Automated SQL Server Express full backup
# Database: AppDB | Instance: localhost
# Run under a Windows account with SQL backup permissions.
# Ensure the SQL Server service identity can write to the backup folder.
# This script does not run RESTORE VERIFYONLY or perform a restore test.
# Validate backup integrity separately and protect this script from unauthorized changes.

$ErrorActionPreference = "Stop"

$BackupFolder = "C:\SQLBackups"
$LogFolder = Join-Path $BackupFolder "BackupLogs"
$Database = "AppDB"
$Server = "localhost"

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$BackupFile = Join-Path $BackupFolder "AppDB_Full_$Timestamp.bak"
$LogFile = Join-Path $LogFolder "Backup_$Timestamp.log"

try {
    New-Item -ItemType Directory -Path $LogFolder -Force | Out-Null
    $SqlCmdPath = (Get-Command sqlcmd.exe -ErrorAction Stop).Source

    Add-Content $LogFile "$(Get-Date): Starting backup of $Database"

    $SqlQuery = @"
BACKUP DATABASE [$Database]
TO DISK = N'$BackupFile'
WITH INIT, CHECKSUM;
"@

    $Output = & $SqlCmdPath `
        -S $Server `
        -E `
        -b `
        -Q $SqlQuery 2>&1

    $ExitCode = $LASTEXITCODE
    $Output | Out-File -FilePath $LogFile -Append

    if ($ExitCode -ne 0) {
        throw "sqlcmd backup failed with exit code $ExitCode"
    }
    if (-not (Test-Path $BackupFile)) {
        throw "Backup file was not created."
    }
    if ((Get-Item $BackupFile).Length -eq 0) {
        throw "Backup file is empty."
    }

    Add-Content $LogFile "$(Get-Date): Backup completed successfully."

    $CutoffDate = (Get-Date).AddDays(-7)
    Get-ChildItem -Path $BackupFolder -Filter "AppDB_Full_*.bak" -File |
        Where-Object { $_.LastWriteTime -lt $CutoffDate } |
        Remove-Item -Force

    Add-Content $LogFile "$(Get-Date): Retention cleanup completed."
}
catch {
    Add-Content -Path $LogFile -Value "$(Get-Date): ERROR - $($_.Exception.Message)"
    exit 1
}
