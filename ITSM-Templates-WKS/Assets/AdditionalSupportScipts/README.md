<div align="center">

# AdditionalSupportScipts

### Workstation Troubleshooting · L1/L2 Support · ITSM Operations

[![ITSM-Templates-WKS](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-WKS.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ITSM-Templates-WKS) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Capabilities](https://img.shields.io/badge/Key%20Capabilities-3978AD?style=flat-square)](#key-capabilities)
[![Script Catalog](https://img.shields.io/badge/Script%20Catalog-3978AD?style=flat-square)](#script-catalog)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Logging & Reporting](https://img.shields.io/badge/Logging%20%26%20Reporting-3978AD?style=flat-square)](#logging-reporting)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> These tools include privileged and potentially disruptive maintenance, domain unjoin, legacy account reuse and security-control changes. Do not disable Defender, firewall or other protections as a routine support action; preserve evidence and user data and follow approved change procedures.

<a name="overview"></a>

## 🧭 Overview

The `AdditionalSupportScipts` folder (the existing repository spelling) contains PowerShell support utilities and a SID lookup executable for L1/L2 troubleshooting, system administration and maintenance. The tools are intended for authorized operators working under institutional procedures.

<a name="key-capabilities"></a>

## 🌟 Key Capabilities

| Capability | Operational scope |
| --- | --- |
| Administrative troubleshooting | Targeted system configuration, printer repair and domain lifecycle support. |
| Inventory | Software, hardware and network configuration reports. |
| Structured outputs | Tool-specific logs, including the documented `C:\ITSM-Logs-WKS\` location; CSV exports where implemented. |
| Guided execution | GUI interfaces where implemented; inspect the individual source and requirements. |

<a name="script-catalog"></a>

## 📋 Script Catalog

| Script / Utility | Purpose | Source |
| --- | --- | --- |
| `Activate-All-AdminShares.ps1` | Administrative-share and Remote Desktop configuration; legacy behavior may relax endpoint protections. Review only under explicitly approved exceptions. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/ActivateAllAdminShare/Activate-All-AdminShares.ps1) |
| `Exports-CustomThemes-Files.ps1` | Exports Windows theme resources, layouts and desktop packaging for standardization. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/ExportCustomThemesFiles/Exports-CustomThemes-Files.ps1) |
| `Fix-PrinterDriver-Issues.ps1` | GUI-assisted spooler reset, print queue cleanup, and printer driver removal. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/FixPrinterDriverIssues/Fix-PrinterDriver-Issues.ps1) |
| `PsGetsid64.exe` | Sysinternals utility for resolving account or computer SIDs; verify binary provenance. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/GetSID/PsGetsid64.exe) |
| `Inventory-InstalledSoftwareList.ps1` | Exports installed applications to CSV for inventory and compliance. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/InventoryInstalledSoftwareList/Inventory-InstalledSoftwareList.ps1) |
| `LegacyWorkstationIngress.ps1` | Legacy domain-join account reuse configuration; not recommended as an alternative to supported secure account reuse. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/LegacyWorkstationIngress/LegacyWorkstationIngress.ps1) |
| `RenameDiskVolumes.ps1` | Sets C: volume label to the hostname and D: to Personal-Files where applicable. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/RenameDiskVolumes/RenameDiskVolumes.ps1) |
| `System-Maintenance-Workstations.ps1` | System repair (SFC/DISM), GPO and update-cache remediation, user image cleanup and possible reboot. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/SystemMaintenanceWorkstations/System-Maintenance-Workstations.ps1) |
| `Unjoin-ADComputer-and-Cleanup.ps1` | GUI-assisted domain unjoin and local cleanup; validate delegated access, profile/data retention and DNS state. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/UnjoinADComputer-and-Cleanup/Unjoin-ADComputer-and-Cleanup.ps1) |
| `Update-KasperskyAgent.ps1` | Reassigns endpoint-management agent configuration and refreshes local certificates where applicable. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/Update-KasperskyAgent/Update-KasperskyAgent.ps1) |
| `Workstation-ConfigReport.ps1` | Exports BIOS, OS, hardware and network details to CSV for inventory and diagnostics. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/WorkStationConfigReport/Workstation-ConfigReport.ps1) |
| `Workstation-TimeSync.ps1` | Synchronizes workstation time, date and time-zone configuration with domain infrastructure. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/WorkstationTimeSync/Workstation-TimeSync.ps1) |

<a name="getting-started"></a>

## 🚀 Getting Started

1. Locate the required tool in the catalog; scripts are in separate tool subdirectories.
2. Review the code, target scope, permissions, dependencies and institutional approval requirements.
3. Open an approved PowerShell session, navigate to that tool directory and run only the reviewed script. Do not launch every tool as administrator.
4. Confirm the result and retain logs and reports according to the applicable retention policy.

<a name="logging-reporting"></a>

## 📝 Logging & Reporting

| Artifact | Location / guidance |
| --- | --- |
| Logs | `C:\ITSM-Logs-WKS\` is the documented workstation log location; check the selected script for its actual path. |
| CSV reports | Tool-specific outputs, including workstation configuration and installed-software reports. |
| Support | Consult the L1 support coordinator and the parent documentation for workflow guidance. |

[![Workstation README](https://img.shields.io/badge/Workstation%20README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/README.md) [![Email](https://img.shields.io/badge/Email-D14836?style=flat-square&logo=gmail&logoColor=white)](mailto:luizhamilton.lhr@gmail.com) [![Patreon](https://img.shields.io/badge/Patreon-B45C26?style=flat-square&logo=patreon&logoColor=white)](https://www.patreon.com/brazilianscriptguy)

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

| Area | Guidance | Resource |
| --- | --- | --- |
| Contribution | Submit focused fixes with validation and rationale. | [![Contributing](https://img.shields.io/badge/Contributing-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) |
| Issue reporting | Include affected tool, runtime, reproduction steps and sanitized logs. | [![Issues](https://img.shields.io/badge/Issues-8957E5?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) |
| Security | Report suspected vulnerabilities privately; never publish secrets or production data. | [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) |
| Reuse & citation | Comply with the MIT license and use the project citation metadata for scholarly or institutional reuse. | [![MIT](https://img.shields.io/badge/MIT-238636?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt) [![CITATION.cff](https://img.shields.io/badge/CITATION.cff-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff) |

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
