# Resource Tagging, Azure Policy and Compliance

## Resource-group tag standard

| Tag | Value |
|---|---|
| Application | Web-DB |
| CostCenter | IT-Infrastructure |
| Criticality | Medium |
| Environment | Practice |
| Owner | Cloud-Engineering |

All five tags were confirmed present on `RG-Network-Lab1`.

## Policy implementation
The built-in Azure Policy definition **Inherit a tag from the resource group if missing** was assigned at the resource-group scope to inherit the `Environment` tag. The policy assignment used a system-assigned managed identity with Contributor permission scoped to the resource group to perform remediation.

## Compliance result

| Measure | Result |
|---|---:|
| Resources evaluated | 21 |
| Compliant | 20 |
| Noncompliant | 1 |
| Compliance | 95% |

## Accepted exception
`azurenetworkwatcherextension` associated with VM-DB01 remained noncompliant because the VM was deallocated and Azure could not modify its extension while stopped. The exception was accepted rather than starting the VM solely to remediate the tag.

## Recommendations
- Maintain the resource-group tag taxonomy and ownership.
- Review policy compliance after material resource changes.
- Reassess the extension exception during a planned VM maintenance window if the VM is brought online.
- Avoid claiming full compliance while the 20/21 result remains.
