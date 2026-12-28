# 01 — Infrastructure Assessment

## Purpose

Assess the initial two-VM Azure environment, identify operational and security gaps, and establish a baseline for the subsequent configuration work.

## Environment baseline

| Functional component | Deployed resource / observed configuration |
|---|---|
| Region | Central India |
| Resource group | `RG-Azure-Infra` |
| Application VNet | `VNet-Azure-Infra` — `10.10.0.0/16` |
| Web subnet | `Subnet-Web` — `10.10.1.0/24` |
| Database subnet | `Subnet-DB` — `10.10.2.0/24` |
| Web VM | `VM-Web01`, Windows Server 2022, Standard D2s v3 |
| Database VM | `VM-DB01`, Windows Server 2022, Standard D2s v3 |
| OS disks | 30 GiB Standard HDD LRS each |
| Initial administration | Public IP addresses were present during initial assessment |

## Findings and disposition

| Finding | Potential impact | Remediation / disposition |
|---|---|---|
| Public IP addresses on the VMs | Unnecessary public exposure | Public IPs removed; Bastion used for administration |
| Legacy custom RDP allow rules | Broader RDP access than required | Removed; targeted RDP and deny rules configured |
| Obsolete HTTP allow rule on database NSG | Unnecessary inbound access to database tier | Removed |
| SQL access required restriction | Unnecessary database reachability within the VNet | TCP 1433 allowed from the Web VM private IP; other VNet sources explicitly denied by the custom rule |
| Backup process initially absent | Limited recovery capability | Native SQL backup and temporary Azure VM Backup configured and tested |
| Monitoring, boot diagnostics, update and auto-shutdown settings required review | Operational governance gaps | Recorded for future review; not claimed as fully remediated |

## Scope limitations

This was a focused infrastructure exercise, not a formal security audit. RBAC, Entra ID governance, encryption posture, centralized logging, alerting, patch compliance, vulnerability management, and production performance were not comprehensively assessed. The assessment did not establish compliance with any regulatory framework.
