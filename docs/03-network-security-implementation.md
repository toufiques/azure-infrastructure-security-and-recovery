# 03 — Network Security Implementation

## Objective
Reduce unnecessary inbound exposure and enforce the required Web-to-DB communication path.

## NSG rules implemented
| NSG | Priority | Rule | Direction | Protocol / port | Source | Destination | Action |
|---|---:|---|---|---|---|---|---|
| NSG-Web | 100 | Allow-Bastion-RDP | Inbound | TCP 3389 | `168.63.129.16/32` | Any | Allow |
| NSG-Web | 110 | Deny-VNet-RDP | Inbound | TCP 3389 | VirtualNetwork | Any | Deny |
| NSG-DB | 100 | Allow-Bastion-RDP | Inbound | TCP 3389 | `168.63.129.16/32` | Any | Allow |
| NSG-DB | 110 | Deny-VNet-RDP | Inbound | TCP 3389 | VirtualNetwork | Any | Deny |
| NSG-DB | 120 | Allow-SQL-From-Web | Inbound | TCP 1433 | `10.10.1.4/32` | `10.10.2.4/32` | Allow |
| NSG-DB | 130 | Deny-Other-VNet-SQL | Inbound | TCP 1433 | VirtualNetwork | `10.10.2.4/32` | Deny |

The Bastion source rule reflects the rule used and tested in this specific environment. Validate current Azure Bastion Developer connectivity requirements before reusing this source address elsewhere.

## Windows Firewall
An inbound Windows Defender Firewall rule on `VM-DB01` allowed TCP 1433 only from `10.10.1.4`.

## Validation
| Test | Observed result |
|---|---|
| Bastion RDP to both original VMs | Successful |
| Web VM to DB VM TCP 1433 | `TcpTestSucceeded: True` |
| Other VNet source to DB TCP 1433 | Denied by NSG IP flow verify |
| Other VNet source to either VM RDP 3389 | Denied by NSG IP flow verify |

## Interpretation
Network Watcher IP flow verify evaluates Azure NSG rules; it does not validate the full end-to-end packet path or Windows Firewall behavior. The default `AllowVnetInBound` rule remains present. The implementation applies targeted RDP and SQL restrictions; it is not a general deny-by-default policy for all VNet traffic.
