# 04 — Windows Server, IIS and SQL Server Implementation

## Windows Server
Two Windows Server 2022 VMs were used: `VM-Web01` for the Web tier and `VM-DB01` for the database tier. Both used Standard D2s v3 sizing and 30 GiB Standard HDD LRS OS disks during the exercise.

## IIS
IIS was installed on `VM-Web01`.
- World Wide Web Publishing Service (`W3SVC`) was running.
- TCP port 80 was listening locally.
- The default IIS welcome page loaded using `http://localhost`.
- IIS binding was reviewed.
- No broad HTTP/HTTPS inbound NSG access was opened because separate client access was not in scope.

No custom web application was deployed; IIS was used to validate the web-server role.

## SQL Server Express
SQL Server 2022 Express Database Engine was installed on `VM-DB01`.
- Default instance: `MSSQLSERVER`.
- TCP/IP enabled on port `1433`.
- SQL Server service running.
- SSMS installed.
- Mixed Mode authentication enabled for the test.
- Database `AppDB` and table `dbo.ApplicationUsers` created with three sample records.

## SQL access controls
A SQL login `app_web_login` was created and mapped to a database user. It was granted `SELECT`, `INSERT`, and `UPDATE` on `dbo.ApplicationUsers`; `DELETE` was not granted and was tested as denied. From `VM-Web01`, connectivity to `10.10.2.4:1433` and a SQL query using the application login succeeded.

## TLS note
The private test connection used `Encrypt=True;TrustServerCertificate=True`. This bypasses normal certificate trust validation and is not a production TLS configuration. Production should use a properly issued server certificate and validate its chain and server identity.
