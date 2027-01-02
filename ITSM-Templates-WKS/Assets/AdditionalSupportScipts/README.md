# Standalone Support Utilities — 2027.03 candidate

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Module Docs](https://img.shields.io/badge/Module%20Docs-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS) [![Security](https://img.shields.io/badge/Security-B45C26?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md)

These independent PowerShell 5.1 tools are not automatically launched by the Hub or the managed five-gate workflow. Launch directly from a trusted elevated local console with explicit approved options. Use `Get-Help` and review the script. The redesigned commands default to audit/read-only or require explicit input: they do not automatically reset policy, delete profiles, clear update caches, or force reboots.

| Utility | Contract |
| --- | --- |
| UnjoinADComputer-and-Cleanup | List profiles; delegated unjoin only with `-Apply -BackupVerified -RecoveryVerified -Credential`; never deletes profiles; separately authorize reboot |
| SystemMaintenanceWorkstations | Audit component store; selected DISM/SFC repair with explicit Apply, no policy/GPO removal |
| FixPrinterDriverIssues | Read-only printer/driver inventory; optional scoped spooler restart with Apply |
| WorkstationTimeSync | Audit time; domain hierarchy or approved standalone peer, explicit Apply |
| Update-KasperskyAgent | Explicit approved server, trusted vendor signature and native result checks; no reboot |
| RenameDiskVolumes | Report/one fixed volume approved label with Apply |
| InventoryInstalledSoftwareList | Registry inventory; optional protected report export |
| WorkStationConfigReport | Redacted inventory by default; identifiers explicit, protected export |
| ExportCustomThemesFiles | Native neutral theme cabinet generation, explicit new output directory |
| GetSID | Vendor download reference; no executable bundled |

The old destructive implementations and formerly retired utilities remain in Git history only. Direct mutation tools use ShouldProcess where applicable. Runtime and vendor-specific behavior must pass isolated Windows pilot testing before operational use. No support utility is automatically deployed.
