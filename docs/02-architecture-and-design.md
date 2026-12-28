# 02 — Architecture and Design

## Naming convention used in this documentation

Resource names in this public documentation are generalized aliases, not literal deployed Azure resource names. They are used consistently to make the topology readable without disclosing the original resource naming.

| Functional documentation alias | Used for |
|---|---|
| Resource group | Resource grouping |
| Application VNet | Virtual network |
| Web subnet | Web workload subnet |
| Database subnet | Database workload subnet |
| Web VM | Windows Server / IIS |
| Database VM | Windows Server / SQL Server Express |
| Recovery Services vault | Temporary VM protection |

## Logical topology

```mermaid
flowchart TB
  Operator[Administrator] --> Bastion[Azure Bastion Developer]
  Bastion --> WEB[Web VM<br/>Windows Server 2022 / IIS]
  Bastion --> DB[Database VM<br/>Windows Server 2022 / SQL Server Express]
  WEB -->|TCP 1433 - restricted| DB
  subgraph Azure[Azure - Central India]
    subgraph VNet[Application VNet - 10.10.0.0/16]
      subgraph S1[Web subnet - 10.10.1.0/24]
        WEB
      end
      subgraph S2[Database subnet - 10.10.2.0/24]
        DB
      end
    end
  end
```

## Addressing

| Functional component | Documentation description | Address / range |
|---|---|---|
| Application VNet | Virtual network | `10.10.0.0/16` |
| Web subnet | Web workload subnet | `10.10.1.0/24` |
| Database subnet | Database workload subnet | `10.10.2.0/24` |
| Web VM | Windows Server / IIS | `10.10.1.4` |
| Database VM | Windows Server / SQL Server Express | `10.10.2.4` |

## Design decisions

- Separate Web and database workloads into dedicated subnets.
- Keep the original VMs without public IP addresses and use Azure Bastion Developer for administrative access.
- Permit SQL traffic from the Web VM private IP to the Database VM private IP on TCP 1433.
- Apply Windows Firewall restriction in addition to NSG rules.
- Retain SQL-native backups as a database-level recovery mechanism alongside VM-level backup.
- Use LRS for the short-duration Azure VM Backup exercise.

## Design limitations

This is a compact reference topology, not a highly available production architecture. No load balancer, Application Gateway, redundant VM instances, private endpoint design, centralized monitoring platform, or multi-region disaster recovery was implemented. The network controls were targeted to selected RDP and SQL flows; a comprehensive deny-by-default VNet policy was not implemented.
