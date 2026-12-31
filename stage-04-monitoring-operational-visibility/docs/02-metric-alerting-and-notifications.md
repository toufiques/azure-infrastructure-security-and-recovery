# Metric Alerting and Notification Configuration

## Objective
Provide threshold-based notification for sustained high CPU utilization on the web and database virtual machines.

## Alert configuration

| Setting | Database VM | Web VM |
|---|---|---|
| Alert rule | `ALERT-VM-DB01-HighCPU` | `ALERT-VM-WEB01-HighCPU` |
| Metric | Percentage CPU | Percentage CPU |
| Aggregation | Average | Average |
| Condition | Greater than 85% | Greater than 80% |
| Threshold type | Static | Static |
| Evaluation frequency | 5 minutes | 5 minutes |
| Lookback window | 15 minutes | 15 minutes |
| Severity | Sev 2 — Warning | Sev 2 — Warning |
| Auto-resolve | Enabled | Enabled |
| Action Group | `AG-Azure-Monitor-Alerts` | `AG-Azure-Monitor-Alerts` |

## Notification configuration
A shared Action Group named `AG-Azure-Monitor-Alerts` was configured with an email receiver. The receiver's email address was verified in Azure. A test notification was sent and received successfully.

## Validation and evidence boundary
The Action Group test confirms that the configured email receiver can receive a test notification. It does not demonstrate that a real CPU threshold breach occurred, nor does it validate delivery for every possible alert state or recipient environment.

## Operational considerations
- Review thresholds against workload baselines and service objectives; thresholds in this reference implementation are not universal production defaults.
- Confirm alert scope, dimensions, evaluation frequency, lookback period, severity, and auto-resolution behavior during operational handover.
- Maintain an actionable response procedure for each alert.
- Review alert noise and tune thresholds based on observed workload patterns.
- Confirm notification routing and escalation coverage with the service owner.

## Cost note
The portal estimate at configuration time was approximately USD 0.10 per month per metric alert. Actual billing can vary by region, pricing changes, and alert configuration. Validate current charges in Azure Cost Management.
