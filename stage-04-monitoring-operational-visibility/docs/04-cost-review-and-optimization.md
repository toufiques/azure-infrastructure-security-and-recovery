# Cost Review and Optimization Findings

## Review scope
A Cost Management CSV export covering 23–29 December 2026 was reviewed. The export contained 79 billing records.

## Cost summary

| Service category | Cost (INR) |
|---|---:|
| Virtual Machines | 427.68 |
| Virtual Network | 133.53 |
| Storage | 96.33 |
| Backup | 36.44 |
| Bandwidth | 0.01 |
| Azure Monitor | 0.00 |
| Network Watcher | 0.00 |
| **Total** | **693.99** |

The Azure Portal displayed INR 694.00; the INR 0.01 difference is attributable to rounding.

## Notable resource-level costs
- VM-DB01: INR 211.10.
- VM-Web01: INR 210.18.
- Temporary restore-test VM: INR 6.41.
- VM OS disk storage: DB disk INR 50.00; web disk INR 44.33.
- Recovery Services vault backup charges: INR 36.44, including protected-instance and storage charges.

Two unrelated Public IP resources were excluded from this engagement's analysis.

## Findings
1. Virtual Machines were the largest cost category in the reviewed period.
2. Virtual Network charges were the second-largest category and should be investigated by meter/SKU if further optimization is required; the category total alone does not identify the exact charge driver.
3. Storage charges continued to accrue for managed disks even when VMs were deallocated.
4. Backup charges reflected the temporary Azure VM Backup deployment and associated protected-instance/storage usage.
5. No separately identifiable Azure Monitor charge appeared in this export. This does not establish that future alerting or monitoring charges will be zero.

## Cost-control recommendations
- Keep non-operational VMs deallocated when they are not required. Deallocation does not eliminate managed disk and other retained-resource charges.
- Review VM size and disk SKU against workload requirements before changing production capacity.
- Review network and storage meters in Cost Analysis before attributing charges to a specific service component.
- Remove temporary backup protection and recovery resources only after confirming retention, recovery, and organizational requirements.
- Recheck Cost Management after temporary resources are removed and after the next billing cycle.

## Evidence boundary
The figures represent the exported seven-day period only. They are not a monthly run-rate forecast and should not be extrapolated without considering resource runtime, billing meters, discounts, and regional pricing.
