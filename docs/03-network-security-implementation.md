# 03 — Network Security Implementation

## Objective

Reduce unnecessary inbound exposure and enforce the intended Web-tier-to-Database-tier communication path.

## Deployed network components

| Functional component | Deployed name |
|---|---|
| Web subnet NSG | `NSG-Web` |
| Database subnet NSG | `NSG-DB` |
| Web VM | `VM-Web01` (`10.10.1.4`) |
| Database VM | `VM-DB01` (`10.10.2.4`) |

The NSGs were associated with their respective subnets.

## Custom NSG rules recorded in the environment

| NSG | Priority | Rule | Direction | Protocol / port | Source | Destination | Action |
|---|---:|---|---|---|---|---|---|
| NSG-Web | 100 | Allow-Bastion-RDP | Inbound | TCP 3389 | `168.63.129.16/32` | Any | Allow |
| NSG-Web | 110 | Deny-VNet-RDP | Inbound | TCP 3389 | VirtualNetwork | Any | Deny |
| NSG-DB | 100 | Allow-Bastion-RDP | Inbound | TCP 3389 | `168.63.129.16/32` | Any | Allow |
| NSG-DB | 110 | Deny-VNet-RDP | Inbound | TCP 3389 | VirtualNetwork | Any | Deny |
| NSG-DB | 120 | Allow-SQL-From-Web | Inbound | TCP 1433 | `10.10.1.4/32` | `10.10.2.4/32` | Allow |
| NSG-DB | 130 | Deny-Other-VNet-SQL | Inbound | TCP 1433 | VirtualNetwork | `10.10.2.4/32` | Deny |

### Bastion rule qualification — read before reuse

The environment contained a custom rule named `Allow-Bastion-RDP` with source `168.63.129.16/32`, and Bastion connections to both VMs were tested successfully. However, the successful connection does not by itself prove that this source address represents the Bastion traffic source or that this rule was the rule permitting the session. Azure's platform virtual IP and Bastion traffic requirements are distinct concepts. Treat the recorded rule as an environment-specific configuration observation, not a reusable Bastion NSG template. Before reproducing it, verify the current requirements for the selected Bastion SKU, the Bastion deployment model, the target subnet, effective security rules, and actual traffic path.

## Windows Defender Firewall

An inbound Windows Defender Firewall rule on the Database VM allowed TCP 1433 only from `10.10.1.4` (the Web VM private IP).

## Validation

| Test | Observed result |
|---|---|
| Bastion RDP to both original VMs | Successful |
| Web VM to Database VM TCP 1433 | `TcpTestSucceeded: True` |
| Other VNet source to Database VM TCP 1433 | Denied by NSG IP flow verify |
| Other VNet source to either VM RDP TCP 3389 | Denied by NSG IP flow verify |

## Interpretation and limitations

Network Watcher IP flow verify evaluates Azure NSG rules for the specified flow. It does not validate the complete end-to-end packet path, the Windows Firewall decision, or application-layer behavior. The default `AllowVnetInBound` rule remained present. The implementation applies targeted RDP and SQL restrictions; it is not a general deny-by-default policy for all VNet traffic.
