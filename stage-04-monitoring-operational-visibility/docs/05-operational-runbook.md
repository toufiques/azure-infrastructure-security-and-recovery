# Monitoring and Alerting Operational Runbook

## Daily / event-driven review
1. Review active Azure Monitor alerts and identify the affected resource, metric, condition, and time window.
2. Open the relevant VM metrics and compare the alert window with the historical baseline.
3. Correlate CPU, disk, network, guest OS, and application observations where available.
4. Review recent Activity Log events for administrative changes that may explain the symptom.
5. Record the incident timeline, findings, action taken, and validation result.

## High CPU triage
1. Confirm whether the alert is active, resolved, or a test notification.
2. Review Percentage CPU over the alert's lookback period and a wider comparison window.
3. Determine whether the spike is sustained or isolated.
4. Correlate with workload schedules, Windows processes, disk latency, and application events.
5. Do not resize a VM based on a single isolated peak without workload evidence and capacity review.

## Administrative change audit
1. Open Monitor → Activity Log.
2. Set the correct subscription and time range.
3. Filter by category, operation, status, resource group, or resource.
4. Open the event and inspect caller, timestamp, target resource, correlation ID, and detailed status/error properties.
5. Correlate the event with an approved change or test record.

## Notification validation
- The Action Group email receiver was verified and a test notification was received during implementation.
- A test notification is not proof of a real metric threshold breach.
- Revalidate notification routing after recipient, Action Group, or subscription changes.

## Cost review
- Review Cost Management by service, resource, and meter.
- Distinguish compute runtime from retained disk, network, backup, and monitoring charges.
- Record the review period and currency with every cost summary.
