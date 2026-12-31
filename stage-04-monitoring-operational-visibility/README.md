# Stage 04 — Monitoring and Operational Visibility

**Portfolio engagement | Azure Cloud & Infrastructure Engineering**

This package documents the monitoring, alerting, activity auditing, and cost-review work completed for an Azure two-tier infrastructure reference environment.

## Scope
- Reviewed available Azure VM performance metrics and established a baseline.
- Configured CPU metric alerts and a shared email Action Group.
- Configured Activity Log alerts for selected administrative operations.
- Reviewed Activity Log records, including successful and failed operations.
- Reviewed a seven-day Cost Management export and identified major cost drivers.

## Implementation evidence
- Two VM CPU metric alerts: database threshold 85%; web threshold 80%.
- Evaluation frequency: 5 minutes; lookback window: 15 minutes.
- Both metric alerts use Average aggregation, static thresholds, Severity 2 (Warning), and auto-resolve.
- Shared Action Group: `AG-Azure-Monitor-Alerts`; email receiver was verified and a test notification was received.
- Three enabled Activity Log alerts: VM deletion, VM restart, and Network Security Group create/update.
- The Activity Log alert rules were configured at subscription scope and use the shared Action Group.

## Results
- VM-Web01 CPU: 7-day average 1.9688%; maximum 76.4500%.
- VM-DB01 CPU: 7-day average 8.2811%; maximum 99.8800%.
- The database VM had isolated high CPU observations; the available seven-day summary did not establish a sustained CPU bottleneck.
- Cost export total: INR 693.99 for 23–29 December 2026. The portal displayed INR 694.00 due to rounding.
- No separately identifiable Azure Monitor charge appeared in that export. This is not a guarantee of zero future alert or monitoring charges.

## Repository map
- `docs/01-monitoring-baseline.md`
- `docs/02-metric-alerting-and-notifications.md`
- `docs/03-activity-log-alerting-and-audit.md`
- `docs/04-cost-review-and-optimization.md`
- `docs/05-operational-runbook.md`
- `diagrams/monitoring-and-alerting-architecture.mmd`
- `diagrams/operational-alert-flow.mmd`
- `README-SECTION.md` — suggested section to merge into the parent repository README.

## Publication and security notes
This is a self-directed Azure reference implementation, not evidence of a customer production deployment or formal production-readiness approval. Resource names are retained where needed to identify the implemented configuration; replace them with approved organizational names before reuse. Do not publish tenant IDs, subscription IDs, personal email addresses, IP addresses, credentials, or unredacted portal exports.

The CPU email test validated the Action Group receiver. It did not prove that either CPU threshold was breached or that a real metric alert fired.
