# Standalone Support Utilities

These legacy tools are separate from the new provisioning pipeline. No support utility is executed by the GUI, phase controllers, or deployment manifest.

| Utility | Purpose | Usage status |
| --- | --- | --- |
| ExportCustomThemesFiles | Export appearance assets | Standalone, review output |
| InventoryInstalledSoftwareList | Inventory installed applications | Standalone, read-only intent |
| RenameDiskVolumes | Change volume labels | Operator-approved |
| WorkStationConfigReport | Export workstation inventory | Standalone, sanitize reports |
| WorkstationTimeSync | Synchronize workstation time | Operator-approved |
| FixPrinterDriverIssues | Repair printing configuration | Maintenance window and backup required |
| SystemMaintenanceWorkstations | Repair and reset local components | Maintenance window and backup required |
| UnjoinADComputer-and-Cleanup | Domain removal and cleanup | Separate authorization, data retention and recovery plan required |
| Update-KasperskyAgent | Reconfigure endpoint agent | Review vendor configuration and reboot behavior |
| GetSID | Existing Sysinternals binary | Verify Authenticode signature and obtain current trusted vendor version |
| ActivateAllAdminShare | Deprecated security-reducing configuration | Retired; source history only |
| LegacyWorkstationIngress | Deprecated account reuse bypass | Retired; source history only |

The directory spelling is retained for compatibility with existing links. These independent tools are not certified by the new module's static or runtime tests. The two retired scripts have been removed from the active tree; Git history preserves their earlier content.
