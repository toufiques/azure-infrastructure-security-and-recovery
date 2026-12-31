# RBAC and Access Governance

## Reviewed assignments and decisions

| Identity | Role | Scope | Current disposition |
|---|---|---|---|
| User account | Owner | Subscription | Retained |
| Service principal A | Contributor | Subscription | Removed; no longer required |
| Service principal B | Storage Blob Data Contributor | Subscription | Removed; no longer required |
| Policy remediation managed identity | Contributor | `RG-Network-Lab1` resource group | Retained for Azure Policy remediation |

The two service principal subscription-level role assignments were removed after confirming they were no longer required. This reduces unnecessary standing privilege.

## Governance assessment
- Subscription-level Owner remains a broad administrative assignment and should be periodically reviewed.
- The policy remediation identity's Contributor role is scoped to the resource group rather than the subscription. It remains a powerful role and should be retained only while required by the remediation workflow.
- A separate Reader-role test was not performed because no separate test identity or security group was available. Do not claim that a least-privilege test assignment was validated.

## Recommendations
- Review Owner and other privileged assignments periodically.
- Grant service principals only the roles and scopes required for their workload.
- Prefer resource-group or resource scope over subscription scope where feasible.
- Remove obsolete role assignments promptly.
- Record the purpose, owner, and review date for each automation identity.
