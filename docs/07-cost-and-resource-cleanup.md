# 07 — Cost and Resource Cleanup

## Cost assessment inputs

The following prices were supplied from the Azure pricing page during the exercise for Central India, in INR. They are retained here as historical planning inputs, not live pricing.

| Pricing item | Supplied price |
|---|---:|
| Protected instance, 50 GB or less | ₹464.5438 per protected instance per month, plus storage |
| Backup storage, LRS Standard | ₹2.2856 per GB per month |

## Guest OS used-data figures

| VM | C: used data | Temporary D: drive |
|---|---:|---|
| `VM-Web01` | 12.65 GiB | 16 GiB temporary drive; excluded from planning |
| `VM-DB01` | 21.53 GiB | 16 GiB temporary drive; excluded from planning |
| Total persistent used data | 34.18 GiB | Temporary drives excluded |

The planning estimate was approximately ₹1,013 per month before snapshot charges and actual backup-storage variation. This was an indicative estimate, not an actual invoice or guaranteed monthly charge. Actual billing depends on Azure's protected-instance measurement, stored backup data, retention, snapshots, billing units, and applicable taxes.

## Cleanup actions recorded

- Deleted temporary `VM-DB-RestoreTest`.
- Deleted its restored managed disk and removed its NIC.
- Deleted backup data for both original VMs.
- Confirmed both backup items entered soft-deleted state.
- Checked the staging storage account; no remaining entries were observed at that time.
- Deleted the Recovery Services vault; it appeared under Manage Deleted Vaults.

## Vault soft-delete state

The deleted vault (documented here as `RSV-Azure-Infra-CI`) appeared in Manage Deleted Vaults with a scheduled purge time. It was soft-deleted, not yet permanently purged, at the time of the recorded cleanup. This repository does not claim that the permanent purge was subsequently completed.

## Cost-control recommendations

- Review Cost Analysis after deletion because billing data can lag.
- Confirm there are no remaining managed disks, snapshots, staging blobs, or other billable resources.
- Recheck the deleted-vault state and scheduled purge status before claiming that all backup data has been permanently removed.
- Treat the historical price inputs as estimates only; recheck current regional pricing before planning another deployment.
