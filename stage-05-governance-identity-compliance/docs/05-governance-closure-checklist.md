# Governance Closure Checklist

## Completed evidence
- [x] Reviewed subscription-level RBAC assignments.
- [x] Removed two no-longer-required subscription-level service principal role assignments.
- [x] Retained the resource-group-scoped policy remediation managed identity Contributor assignment.
- [x] Confirmed five resource-group tags.
- [x] Confirmed Azure Policy tag inheritance configuration.
- [x] Reviewed policy compliance: 20/21 (95%).
- [x] Documented the Network Watcher extension exception on the deallocated VM.
- [x] Confirmed resource-group-level Delete (`CanNotDelete`) lock.
- [x] Validated lock behavior through an intentional deletion test.
- [x] Confirmed three Activity Log alert rules remain enabled.
- [x] Reviewed Activity Log export and documented evidence limitations.
- [x] Prepared consolidated governance findings and recommendations.

## Accepted follow-up items
1. Periodically review subscription-level Owner access.
2. Review the resource-group-scoped policy remediation identity permission.
3. Reassess the Network Watcher extension exception during planned VM maintenance if appropriate.
4. Periodically test and review Activity Log alert routing and signal coverage.
5. Inspect detailed Activity Log properties when investigating failed operations.

## Closure statement
The governance assessment is complete for the defined reference scope. Controls were reviewed and validated as documented. One Azure Policy compliance exception remains accepted, and the Activity Log export has evidence-detail limitations. This closure is not a formal audit opinion or production compliance certification.
