# Stage 05 — Governance, Identity and Resource Compliance

**Portfolio engagement | Azure Cloud & Infrastructure Engineering**

This package documents governance assessment and control validation for a self-directed Azure reference environment.

## Scope
- Reviewed Azure RBAC assignments and removed two no-longer-required subscription-level service principal role assignments.
- Reviewed resource tagging and configured Azure Policy tag inheritance.
- Implemented and validated a resource-group-level `CanNotDelete` lock.
- Reviewed Azure Policy compliance and documented one accepted exception.
- Reviewed Activity Log records and validated three enabled administrative alert rules.
- Consolidated findings, risks, recommendations, and operational follow-up.

## Key outcomes
- Two unnecessary subscription-level service principal role assignments were removed.
- The user's subscription-level Owner assignment remains.
- The policy remediation managed identity retains Contributor at resource-group scope for remediation.
- Five resource-group tags are present: Application, CostCenter, Criticality, Environment, and Owner.
- The Environment tag is inherited through Azure Policy; compliance was 20/21 (95%).
- One accepted exception remains for the Network Watcher VM extension on a deallocated VM.
- A resource-group-level Delete (`CanNotDelete`) lock was validated by an intentional deletion test.
- Three Activity Log alert rules remain enabled: VM deletion, VM restart, and NSG create/update.
- Activity Log review covered 727 records for 25–31 December 2026.

## Files
- `docs/01-governance-findings-and-risk-assessment.md`
- `docs/02-rbac-and-access-governance.md`
- `docs/03-tag-policy-and-compliance.md`
- `docs/04-resource-lock-and-audit-alerting.md`
- `docs/05-governance-closure-checklist.md`
- `diagrams/governance-control-model.mmd`

## Important limitations
This is a self-directed technical reference implementation, not a customer production deployment, formal audit, or compliance certification. The Activity Log CSV did not contain sufficient detail to attribute every failed operation or establish its root cause. The 95% policy compliance result includes one documented exception and should not be represented as full compliance.
