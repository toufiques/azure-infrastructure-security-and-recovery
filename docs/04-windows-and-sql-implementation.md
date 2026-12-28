# 04 — Windows Server, IIS, and SQL Server Implementation

## Windows Server environment

Two Windows Server 2022 virtual machines were used:

| Functional role | Deployed VM | Size | OS disk |
|---|---|---|---|
| Web tier | `VM-Web01` | Standard D2s v3 | 30 GiB Standard HDD LRS |
| Database tier | `VM-DB01` | Standard D2s v3 | 30 GiB Standard HDD LRS |

Both VMs used private IP addresses in separate subnets. Public IP addresses were removed from the original VMs.

## IIS configuration and validation

IIS was installed on the Web VM (`VM-Web01`).

- World Wide Web Publishing Service (`W3SVC`) was running.
- TCP port 80 was listening locally.
- The default IIS welcome page loaded using `http://localhost`.
- IIS binding was reviewed.
- No broad HTTP/HTTPS inbound NSG access was opened because external client access was not part of the exercise.

No custom web application was deployed; IIS was used to validate the Web Server role.

## SQL Server Express configuration

SQL Server 2022 Express Database Engine was installed on the Database VM (`VM-DB01`).

- Default instance: `MSSQLSERVER`.
- TCP/IP enabled on port `1433`.
- SQL Server service running.
- SQL Server Management Studio (SSMS) installed.
- Mixed Mode authentication enabled for the test configuration.
- Database `AppDB` and table `dbo.ApplicationUsers` created with three sample records.

## SQL access controls and connectivity

A SQL login `app_web_login` was created and mapped to a database user. It was granted `SELECT`, `INSERT`, and `UPDATE` on `dbo.ApplicationUsers`. `DELETE` was not granted and was tested as denied.

From the Web VM, connectivity to `10.10.2.4:1433` and a SQL query using the application login succeeded.

## TLS qualification

The private test connection used `Encrypt=True;TrustServerCertificate=True`. This bypasses normal certificate trust validation. It was used for this test only and should not be treated as a production TLS configuration. Production deployments should use a properly issued server certificate and validate its chain and server identity.
