# 02 — Architecture and Design

## Logical topology
```mermaid
flowchart TB
  Operator[Administrator] --> Bastion[Azure Bastion Developer]
  Bastion --> WEB[VM-Web01<br/>Windows Server 2022 / IIS]
  Bastion --> DB[VM-DB01<br/>Windows Server 2022 / SQL Server Express]
  WEB -->|TCP 1433| DB
  subgraph Azure[Azure — Central India]
    subgraph VNet[VNet-Lab1 — 10.10.0.0/16]
      subgraph S1[Subnet-Web — 10.10.1.0/24]
        WEB
      end
      subgraph S2[Subnet-DB — 10.10.2.0/24]
        DB
      end
    end
  end
```

## Addressing
| Resource | Address / range |
|---|---|
| VNet-Lab1 | `10.10.0.0/16` |
| Subnet-Web | `10.10.1.0/24` |
| Subnet-DB | `10.10.2.0/24` |
| VM-Web01 | `10.10.1.4` |
| VM-DB01 | `10.10.2.4` |

## Design decisions
- Separate Web and DB workloads into dedicated subnets.
- Keep original VMs private; avoid public-IP RDP.
- Use Azure Bastion Developer for administration.
- Permit SQL traffic only from the Web VM private IP to the DB VM private IP on TCP 1433.
- Retain SQL-native backups in addition to VM-level backup.
- Use LRS for the short-duration Azure Backup exercise.

## Limitations
This is a compact reference topology, not a highly available production architecture. No load balancer, application gateway, redundant VM instances, private endpoint design, centralized monitoring platform, or multi-region disaster recovery was implemented.
