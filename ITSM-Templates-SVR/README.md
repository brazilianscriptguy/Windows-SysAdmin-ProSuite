<div align="center">

# ITSM-Templates-SVR

### Windows Server Standardization · Domain Compliance · ITSM Automation

[![ITSM-Templates-SVR](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-SVR.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-SVR)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-SVR) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ITSM-Templates-SVR) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Intended Capabilities](https://img.shields.io/badge/Intended%20Capabilities-3978AD?style=flat-square)](#intended-capabilities)
[![Planned Script Catalog](https://img.shields.io/badge/Planned%20Script%20Catalog-3978AD?style=flat-square)](#planned-script-catalog)
[![Proposed Execution Order (Design Reference)](https://img.shields.io/badge/Proposed%20Execution%20Order%20(Design%20Reference)-3978AD?style=flat-square)](#proposed-execution-order-design-reference)
[![Hostname Format (Servers)](https://img.shields.io/badge/Hostname%20Format%20(Servers)-3978AD?style=flat-square)](#hostname-format-servers)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Planned Logging & Reporting](https://img.shields.io/badge/Planned%20Logging%20%26%20Reporting-3978AD?style=flat-square)](#planned-logging-reporting)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Document Classification](https://img.shields.io/badge/Document%20Classification-3978AD?style=flat-square)](#document-classification)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> This directory is documentation-only in the current repository snapshot; the listed server scripts are planned/reference specifications, not runnable files. Do not attempt to execute them until an implementation has been added and validated.

<a name="overview"></a>

## 🧭 Overview

**ITSM-Templates-SVR** documents a proposed standardized automation framework using **PowerShell and VBScript** to enforce **baseline configuration, security hardening, and operational compliance** across **Windows Server environments**.

This suite mirrors the structure and governance model of **ITSM-Templates-WKS**, adapted for **server-class workloads**, including **member servers, infrastructure roles, and domain services**.

---

<a name="intended-capabilities"></a>

## 🌟 Intended Capabilities

- 🖼️ **Admin-Friendly Execution** — Scripts designed for Infrastructure and Server teams (L2/L3)  
- 📝 **Structured Logging** — Logs saved to `C:\ITSM-Logs-SVR\`  
- 📊 **CSV & Audit Reports** — Inventories and compliance outputs  
- 🔒 **Security & Baseline Enforcement** — Hardened defaults aligned with enterprise policy  
- 📦 **Role-Oriented Templates** — Ready for File Servers, Application Servers, and Infrastructure roles  

---

<a name="planned-script-catalog"></a>

## 📄 Planned Script Catalog

> The following interfaces and paths are design references, not files present in this checkout. The current module is documentation-only.

### Folder: `/BeforeJoinDomain/`

| Script Name | Purpose |
|------------|---------|
| **ITSM-BeforeJoinDomain-SVR.ps1** | Pre-join server preparation: hostname, time sync, firewall baseline, WSUS, registry and role prerequisites. |

### Folder: `/AfterJoinDomain/`

| Script Name | Purpose |
|------------|---------|
| **ITSM-AfterJoinDomain-SVR.ps1** | Post-join automation: DNS registration, GPO refresh, service validation, and domain alignment. |

### Folder: `/Assets/AdditionalSupportScripts/`

| Script Name | Purpose |
|------------|---------|
| **CheckServerRoles.ps1** | Lists installed roles/features for validation. |
| **ExportServerConfig.ps1** | Exports server configuration to CSV. |
| **FixNTFSPermissions.ps1** | Repairs NTFS permission inconsistencies. |
| **InventoryServerSoftware.ps1** | Generates inventory of installed software. |
| **ITSM-HardenServer.ps1** | Applies security hardening (SMB, accounts, protocols). |
| **ResetGPOSettings.ps1** | Forces reapplication of domain GPOs. |
| **ServerTimeSync.ps1** | Syncs server time with domain controllers. |
| **UnjoinADServer-and-Cleanup.ps1** | Safely removes server from domain and cleans metadata. |

---

<a name="proposed-execution-order-design-reference"></a>

## 🧭 Proposed Execution Order (Design Reference)

1. Prepare OS and patch baseline  
2. Execute **ITSM-BeforeJoinDomain-SVR.ps1**  
3. Rename disks and validate storage layout  
4. Join domain using delegated account  
5. Execute **ITSM-AfterJoinDomain-SVR.ps1**  
6. Validate logs and compliance reports  

---

<a name="hostname-format-servers"></a>

## 🏷️ Hostname Format (Servers)

```text
<LOC><ROLE><UNIT><ASSET>
Example: MIASRVFILEO23017
```

| Component | Meaning |
|----------|---------|
| LOC | Location code (e.g., MIA, BOS) |
| ROLE | SRVFILE, SRVAPP, SRVDC |
| UNIT | Organizational unit |
| ASSET | Asset ID |

---

<a name="getting-started"></a>

## 🚀 Getting Started

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
```

```powershell
Set-Location Windows-SysAdmin-ProSuite/ITSM-Templates-SVR
Get-ChildItem
```

No runnable server automation is currently present in this directory. Review the proposed design; do not attempt the listed script commands.

---

<a name="planned-logging-reporting"></a>

## 📝 Planned Logging & Reporting

- **Logs:** `C:\ITSM-Logs-SVR\`  
- **Reports:** CSV exports per execution  

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🔁 Schedule enforcement via Task Scheduler or GPO  
- 🗂️ Centralize logs to secured network share  
- 🧩 Clone templates per server role  

---

<a name="document-classification"></a>

## 📌 Document Classification

Operational deployment records and environment-specific procedures are intended for authorized Infrastructure and Security teams. This repository README is public; never publish confidential production data.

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
