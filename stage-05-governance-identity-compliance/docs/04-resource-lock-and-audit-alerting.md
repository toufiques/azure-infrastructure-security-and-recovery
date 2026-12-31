# Resource Protection and Activity Log Alerting

## Resource lock

| Setting | Confirmed value |
|---|---|
| Lock name | `LOCK-RG-CannotDelete` |
| Lock type | Delete (`CanNotDelete`) |
| Scope | `RG-Network-Lab1` |
| Inheritance | VM-DB01 inherits the lock |

An intentional VM deletion test was performed after applying the lock. The deletion was blocked, validating the control. The failed deletion event on 31 December 2026 is therefore expected and should not be classified as an unexplained failure.

A resource-group-level lock can block deletion of child resources and the resource group. Any planned deletion requires an authorized, controlled unlock process and appropriate change approval.

## Enabled Activity Log alerts

| Alert rule | Operation | Status |
|---|---|---|
| `ALERT-AZURE-VM-DELETE` | Delete Virtual Machine | Enabled |
| `ALERT-AZURE-VM-RESTART` | Restart Virtual Machine | Enabled |
| `ALERT-AZURE-NSG-WRITE` | Create or Update Network Security Group | Enabled |

The rules use the shared Action Group `AG-Azure-Monitor-Alerts`. The email receiver was verified and a test notification was received. This validates the receiver test path, not a real administrative event alert firing.

## Audit review
The Activity Log export contained 727 records for 25–31 December 2026. The CSV did not provide enough detail to independently attribute every failed event or establish the root cause. Detailed event properties should be inspected in the portal when investigating a specific operation.

The NSG alert covers Network Security Group create/update operations as configured; do not assume it necessarily captures every individual NSG rule operation unless the corresponding operation is included in the alert condition.
