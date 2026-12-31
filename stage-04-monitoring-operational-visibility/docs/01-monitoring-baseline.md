# Monitoring Baseline and Performance Review

## Objective
Establish a baseline for the two Windows Server virtual machines using the historical metrics available in Azure Monitor, and distinguish observed peaks from sustained resource pressure.

## Scope and method
The review used Azure Monitor Metrics for the two virtual machines over the preceding seven-day period. The VMs were deallocated during the later governance review; historical metric data was still available for analysis.

Metrics reviewed included CPU and available disk metrics. Network In/Out metrics were not available in the reviewed view. Missing network metrics were treated as unavailable, not as zero utilization.

## CPU observations

| Resource | Seven-day average CPU | Seven-day maximum CPU |
|---|---:|---:|
| VM-Web01 | 1.9688% | 76.4500% |
| VM-DB01 | 8.2811% | 99.8800% |

The database VM showed isolated peaks of approximately 95.73% on 23 December at 11:37 AM and 99.88% on 23 December at 3:52 PM. The overall average remained 8.2811%.

## Assessment
- The web VM's average CPU utilization was low during the reviewed period.
- The database VM had isolated high CPU peaks, but the seven-day average does not indicate sustained CPU saturation.
- A short-lived peak should be correlated with workload activity, process-level telemetry, disk latency, and application events before attributing it to a capacity issue.
- The reviewed data is historical and should not be interpreted as a live health check.

## Limitations
- No process-level or application-level telemetry was used to attribute the CPU peaks.
- Network In/Out metrics were unavailable in the reviewed view; no conclusion about network utilization can be made from their absence.
- The observations cover the exported/reviewed time window only.

## Operational recommendation
Retain threshold-based CPU alerts and review future alert events alongside VM metrics, guest OS performance counters, and application activity. Consider additional telemetry only if recurring symptoms or a defined operational requirement justify its cost.
