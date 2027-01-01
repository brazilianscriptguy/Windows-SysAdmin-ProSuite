<div align="center">

# ITSM-Templates-WKS

### Workstation Standardization · Windows 10/11 Compliance · ITSM Automation

[![ITSM-Templates-WKS](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-WKS.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ITSM-Templates-WKS) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Script & Asset Catalog](https://img.shields.io/badge/Script%20%26%20Asset%20Catalog-3978AD?style=flat-square)](#script-asset-catalog)
[![Execution Order Summary](https://img.shields.io/badge/Execution%20Order%20Summary-3978AD?style=flat-square)](#execution-order-summary)
[![Hostname Format](https://img.shields.io/badge/Hostname%20Format-3978AD?style=flat-square)](#hostname-format)
[![Printer Compliance Steps](https://img.shields.io/badge/Printer%20Compliance%20Steps-3978AD?style=flat-square)](#printer-compliance-steps)
[![Domain Removal (Unjoin)](https://img.shields.io/badge/Domain%20Removal%20(Unjoin)-3978AD?style=flat-square)](#domain-removal-unjoin)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Logging & Reporting](https://img.shields.io/badge/Logging%20%26%20Reporting-3978AD?style=flat-square)](#logging-reporting)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Log File Paths](https://img.shields.io/badge/Log%20File%20Paths-3978AD?style=flat-square)](#log-file-paths)
[![Need Help?](https://img.shields.io/badge/Need%20Help%3F-3978AD?style=flat-square)](#need-help)
[![Document Classification](https://img.shields.io/badge/Document%20Classification-3978AD?style=flat-square)](#document-classification)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Some legacy workstation assets can relax firewall, Defender, UAC, account or domain-join protections. They are retained for review, not recommended as defaults. Preserve approved security baselines, test in a lab and obtain authorization for any exception; confirm a rollback and recovery plan.

<a name="overview"></a>

## 🧭 Overview

Welcome to **ITSM-Templates-WKS** — a standardized toolkit of **PowerShell, VBScript, and .REG automation files** designed for the configuration, standardization, and compliance enforcement of Windows 10 and 11 workstations across institutional environments.

📘 **Official Guide:**  
**JUNE-19-2025-ITSM-Templates Application Guide for Windows 10 and 11.pdf**  
This document includes step-by-step procedures across nine units: domain preparation, OS image deployment, printer and workstation configuration, registry and GPO compliance, hostname conventions, and removal of decommissioned assets.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **GUI Interfaces** | Designed for L1 and L2 Service Desk staff |
| **Structured Logging** | Logs saved to `C:\ITSM-Logs-WKS\` in `.log` format |
| **CSV Reporting** | Inventory and configuration reports generated in `.csv` format |
| **Windows tooling** | Mostly native Windows features; certain support utilities, agents or application assets may have additional dependencies |
| **Sysprep & Image Readiness** | Ensures cloned OS has unique SIDs, WSUS compliance, and domain readiness |

---

<a name="script-asset-catalog"></a>

## 📄 Script & Asset Catalog

| Stage | Repository entry | Purpose | Source |
| --- | --- | --- | --- |
| Before domain join | `ITSM-BeforeJoinDomain.hta` | Pre-join preparation, including workstation configuration, registry and theme workflows. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/BeforeJoinDomain/ITSM-BeforeJoinDomain.hta) |
| After domain join | `ITSM-AfterJoinDomain.hta` | Post-join configuration, domain-related procedures and validation. | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/AfterJoinDomain/ITSM-AfterJoinDomain.hta) |

### Additional support tools

The directory is spelled `Assets/AdditionalSupportScipts` in the repository. Individual tools reside in subdirectories.

[![Support Tools README](https://img.shields.io/badge/Support%20Tools%20README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/Assets/AdditionalSupportScipts/README.md)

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

### Configuration and documentation assets

| Folder | Contents & purpose | Source |
| --- | --- | --- |
| `Assets/Certificates` | Placeholder certificate files in ADCS-Server, RDS-Server and WSUS-Server. Replace only with approved, validated certificates. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/Certificates) |
| `Assets/CustomImages` | Wallpaper, OEM/profile images and hosts-file assets. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/CustomImages) |
| `Assets/MainDocs/Check-ListOrigin` | Editable DOCX and PDF application guide. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/MainDocs/Check-ListOrigin) |
| `Assets/MainDocs/DefaultUsersAccountImages` | Default user/account image templates. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/MainDocs/DefaultUsersAccountImages) |
| `Assets/ModifyReg/AllGeneralConfigs` | Registry configuration files and related baseline assets; review every setting before import. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/ModifyReg/AllGeneralConfigs) |
| `Assets/ModifyReg/DefaultBackground` | VBScript and registry assets for wallpaper, hosts, user images and desktop background. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/ModifyReg/DefaultBackground) |
| `Assets/ModifyReg/UserDesktopFolders` | Shortcut and web-portal assets. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/ModifyReg/UserDesktopFolders) |
| `Assets/ModifyReg/UserDesktopTheme` | Theme package, layout XML, msstyles and theme files. | [![Browse](https://img.shields.io/badge/Browse-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS/Assets/ModifyReg/UserDesktopTheme) |

[![Application Guide](https://img.shields.io/badge/Application%20Guide-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/JUNE-19-2025-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.pdf)

> [!WARNING]
> Review legacy registry, hosts, certificate and HTA/VBScript content before deployment. Do not treat security-reducing settings or example certificates as approved enterprise baselines.

---

<a name="execution-order-summary"></a>

## 🧭 Execution Order Summary

1. **Prepare system** — OOBE with Sysprep and approved account/lifecycle policy; preserve required recovery access  
2. **Apply Windows Updates** — Use `WSUS Offline` or centralized update repository  
3. **Execute `ITSM-BeforeJoinDomain.hta`** — Applies 20 pre-join configs (scripts + registry)  
4. **Rename drives** — `C:` = hostname, `D:` = `Personal-Files`  
5. **Join the Domain** — Manual or automated; authenticate using delegated account  
6. **Execute `ITSM-AfterJoinDomain.hta`** — Applies post-join fixes and logs DNS/GPO actions  
7. **Mandatory login cycles** — Perform 3× (Logon → Logoff → Reboot) under domain account  
8. **Validate logs** — In `C:\ITSM-Logs-WKS\` and `C:\Scripts-LOGS\`  

---

<a name="hostname-format"></a>

## 🏷️ Hostname Format

```text
<LOC><EQUIP><UNIT><ASSET>
Example: MIADSALESO11704
````

**Meaning of the example:**

* **MIA** — Location code (Miami)
* **D** — Equipment type (Desktop)
* **SALESO** — Organizational unit (Sales Office)
* **11704** — Unique asset registration number

➡️ This hostname identifies a **desktop workstation located in Miami, assigned to the Sales Office, with asset ID 11704**.

| Component | Meaning |
|----------|---------|
| LOC | 3-letter location (e.g., MIA, BOS, NYC) |
| EQUIP | D = Desktop, L = Laptop, P = Printer |
| UNIT | Division/Section code (e.g., SALESO) |
| ASSET | Unique asset ID number |

Drive C label = hostname  
Drive D label = `Personal-Files`

---

<a name="printer-compliance-steps"></a>

## 📠 Printer Compliance Steps

- Enable DHCP, configure hostname, and reserve MAC/IP  
- Access via Embedded Web Server (EWS)  
- Update firmware and restrict protocols  
- Prefer authenticated/encrypted SNMPv3 where supported  
- Sync time with `ntp1.company`  
- Assign user-friendly display name:  
  `PRINTER-ATL-L14510`, `PRINTER-TPA-HPCOLOR`

---

<a name="domain-removal-unjoin"></a>

## 🧹 Domain Removal (Unjoin)

Use GUI tool `Unjoin-ADComputer-and-Cleanup.ps1`:

1. **Leave Domain** → reboot  
2. **Post-Cleanup** → removes DNS and cached metadata  
3. Confirm system is no longer resolvable via DNS  

---

<a name="getting-started"></a>

## 🚀 Getting Started

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
```

```powershell
cd Windows-SysAdmin-ProSuite/ITSM-Templates-WKS/
.\ScriptName.ps1
```

Logs are saved to `C:\ITSM-Logs-WKS\`  
Reports are exported as `.csv` files within the same structure

---

<a name="logging-reporting"></a>

## 📝 Logging & Reporting

- **Logs** — Stored in `C:\ITSM-Logs-WKS\` and `C:\Scripts-LOGS\`  
- **Reports** — CSV summaries of config states, SID, BIOS, updates, apps, and more  

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🔁 Schedule with Task Scheduler or enforce via GPO  
- 🗂️ Centralize logs to a network share  
- 🧩 Customize scripts to match institutional policy  

---

<a name="log-file-paths"></a>

## 📁 Log File Paths

```text
C:\ITSM-Logs-WKS\
C:\Scripts-LOGS\
```

Includes:

- `ITSM-BeforeJoinDomain.log`  
- `ITSM-AfterJoinDomain.log`  
- `gpos-synch-and-sysmaint.log`  
- `libreoffice-fullpackage-install.log`  
- `kes-antivirus-install.log`  
- and more...  

---

<a name="need-help"></a>

## ❓ Need Help?

Check each folder’s `README.md` or contact support:

[![Email](https://img.shields.io/badge/Email-luizhamilton.lhr@gmail.com-D14836?style=for-the-badge&logo=gmail)](mailto:luizhamilton.lhr@gmail.com) [![Patreon](https://img.shields.io/badge/Support%20Me-Patreon-red?style=for-the-badge&logo=patreon)](https://www.patreon.com/brazilianscriptguy) [![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Support-yellow?style=for-the-badge&logo=buymeacoffee)](https://buymeacoffee.com/brazilianscriptguy) [![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20Me-blue?style=for-the-badge&logo=kofi)](https://ko-fi.com/brazilianscriptguy) [![WhatsApp](https://img.shields.io/badge/Join%20Us-WhatsApp-25D366?style=for-the-badge&logo=whatsapp)](https://whatsapp.com/channel/0029VaEgqC50G0XZV1k4Mb1c) [![GitHub Issues](https://img.shields.io/badge/Report%20Issues-GitHub-blue?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues)

---

<a name="document-classification"></a>

## 📌 Document Classification

Operational deployment records and environment-specific procedures are intended for authorized IT management teams. This repository README is public; never publish confidential production data.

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
