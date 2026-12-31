# Governance Findings and Risk Assessment

## Executive summary
The governance review covered identity and access management, resource tagging, Azure Policy, resource locks, Activity Log auditing, and administrative alerting. Two unnecessary subscription-level service principal role assignments were identified and removed. Resource tagging and deletion protection controls were implemented and validated. Azure Policy compliance remained at 20 of 21 resources (95%), with one accepted exception related to a VM extension on a deallocated virtual machine.

The reviewed controls are implemented and validated as documented, subject to the accepted exception and evidence limitations. This is not a formal audit or certification.

## Consolidated findings

| Domain | Evidence / current state | Risk | Recommendation |
|---|---|---|---|
| Subscription Owner access | User account retains subscription-level Owner | Medium | Periodically validate business need and protect privileged access |
| Service principal access | Two no-longer-required subscription-level assignments removed | Resolved | Reintroduce only with approved purpose and least-privilege scope |
| Policy remediation identity | Contributor at `RG-Network-Lab1` scope for remediation | Low / controlled | Retain only while required; periodically review |
| Resource tagging | Five tags present at resource-group scope | Low | Maintain a controlled tag taxonomy |
| Tag inheritance policy | Environment tag inherited from resource group | Low | Monitor compliance and remediation |
| Policy compliance | 20/21 resources compliant (95%) | Low / accepted exception | Track the remaining extension exception |
| Resource lock | Resource-group Delete (`CanNotDelete`) lock; inherited by VM-DB01 | Low | Retain and use controlled unlock/change approval |
| Activity Log alerting | Three selected administrative alert rules enabled | Low | Review signal coverage and notification routing |
| Audit evidence | CSV reviewed; some failures lack caller/error detail | Medium | Inspect detailed event properties when investigating |

Risk labels are qualitative classifications for this reference implementation, not a formal enterprise risk-scoring methodology.

## Accepted exception
`azurenetworkwatcherextension` associated with VM-DB01 remained noncompliant because the VM was deallocated and the extension could not be modified while stopped. The exception was accepted rather than starting the VM solely to remediate the tag. Reassess during planned maintenance if the VM is required to be running.

## Audit interpretation
The Activity Log export contained 727 records for 25–31 December 2026. The failed VM deletion event on 31 December was an intentional resource-lock validation test and is an expected control-validation result. Other failed records included policy/tag operations and status queries. The export did not provide sufficient caller, full resource ID, correlation ID, and detailed error information to attribute every failure or establish root cause. Failure status alone is not evidence of a security incident.

## Priority recommendations
1. Periodically review subscription-level Owner access and confirm continued business need.
2. Keep service principal permissions scoped to the minimum required resource scope and duration.
3. Review the policy remediation managed identity's Contributor assignment at resource-group scope.
4. Track the Network Watcher extension exception and reassess during planned maintenance.
5. Review Activity Log alert coverage and notification delivery periodically.
6. Use detailed event properties and change records when investigating failed operations.
7. Maintain the resource lock and document the approval process for any temporary unlock.

## Overall conclusion
The reviewed governance controls are implemented and validated with one accepted policy compliance exception and a limitation in the available Activity Log export detail. Removing the two unnecessary subscription-level service principal assignments reduced unnecessary privilege exposure.
