# 07 — Cost and Resource Cleanup

## Cost assessment inputs
Prices supplied from the Azure pricing page during the exercise (Central India, INR):

| Pricing item | Supplied price |
|---|---:|
| Protected instance, 50 GB or less | ₹464.5438 per protected instance per month, plus storage |
| Backup storage, LRS Standard | ₹2.2856 per GB per month |

Guest OS used-data figures:
| VM | C: used data | Temporary D: drive |
|---|---:|---|
| VM-Web01 | 12.65 GiB | 16 GiB temporary drive; excluded from planning |
| VM-DB01 | 21.53 GiB | 16 GiB temporary drive; excluded from planning |
| Total | 34.18 GiB | Excluded |

The planning estimate was approximately ₹1,013 per month before snapshot charges and actual backup-storage variation. This was an estimate, not a guaranteed invoice. Actual billing depends on Azure's protected-instance measurement, stored backup data, retention, snapshots, and applicable taxes.

## Cleanup actions
- Deleted temporary `VM-DB01-RestoreTest`.
- Deleted its restored managed disk and removed its NIC.
- Deleted backup data for both original VMs.
- Confirmed both backup items entered soft-deleted state.
- Checked the staging storage account; no remaining entries were observed.
- Deleted the Recovery Services vault; it appeared under Manage Deleted Vaults.

## Vault soft-delete state
The deleted vault `RSV-Network-Lab1-CI` appeared in Manage Deleted Vaults with scheduled purge time. It was soft-deleted, not yet permanently purged, at the time of evidence capture.

## Cost-control recommendations
Review Cost Analysis after deletion because billing data can lag. Confirm there are no remaining managed disks, snapshots, staging blobs, or backup-related resources. Recheck the scheduled purge state before stating that all backup data has been permanently removed.
