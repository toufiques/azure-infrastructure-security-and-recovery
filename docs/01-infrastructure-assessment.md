# 01 — Infrastructure Assessment

## Purpose
Assess the initial two-VM Azure environment, identify operational and security gaps, and establish a baseline for remediation.

## Baseline
| Area | Observed configuration |
|---|---|
| Region | Central India |
| Resource group | `RG-Network-Lab1` |
| VNet | `VNet-Lab1` — `10.10.0.0/16` |
| Subnets | Web `10.10.1.0/24`; DB `10.10.2.0/24` |
| Compute | Two Windows Server 2022 VMs, Standard D2s v3 |
| OS disks | 30 GiB Standard HDD LRS each |
| Initial access | Public IPs existed during initial assessment |

## Findings and disposition
| Finding | Impact | Remediation / disposition |
|---|---|---|
| Public IPs on VMs | Unnecessary public exposure | Public IPs removed; administration moved to Bastion |
| Legacy custom RDP allow rules | Broader RDP access than required | Removed and replaced with explicit Bastion and deny rules |
| Obsolete HTTP allow rule on DB NSG | Unnecessary inbound access | Removed |
| SQL access needed restriction | Database exposure within VNet | Allowed TCP 1433 from Web VM only; denied other VNet sources |
| Backup initially absent | Reduced recovery capability | Native SQL backup and Azure VM Backup implemented |
| Monitoring, boot diagnostics, update and auto-shutdown settings needed review | Operational governance gaps | Identified for future review; not claimed as fully remediated |

## Scope limitations
This was not a formal security audit. RBAC, Entra ID governance, encryption posture, centralized logging, alerting, patch compliance, and production performance were not comprehensively assessed.
