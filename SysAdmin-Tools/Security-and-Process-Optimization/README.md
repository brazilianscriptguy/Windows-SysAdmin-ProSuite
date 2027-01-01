<div align="center">

# Security-and-Process-Optimization

### Endpoint & Infrastructure Security · Maintenance · Auditability

[![SysAdmin-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/SysAdmin-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/Security-and-Process-Optimization) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Script Catalog](https://img.shields.io/badge/Script%20Catalog-3978AD?style=flat-square)](#script-catalog)
[![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Review deletion, rename, RDP, connector and domain-unjoin targets before changes. Protect license keys and other sensitive output, and confirm backups and change approval.

<a name="overview"></a>

## 🧭 Overview

The **Security and Process Optimization** suite provides a focused collection of **PowerShell automation tools** designed to improve **file system compliance**, **licensing visibility**, **remote administration**, and **privileged access control**.

These scripts enable **safe automation of sensitive operations**, reduce manual administrative overhead, and strengthen the overall **security posture** of Windows enterprise environments.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **Access & Compliance Audits** | Product key inventory and controlled remote-administration tooling |
| **Storage & File Optimization** | Cleanup of empty, aged, or non-compliant files and long paths |
| **Safe Offboarding** | Secure domain unjoin with cleanup of AD, DNS, and metadata |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **⚙️ PowerShell** — Version **5.1 or later** (PowerShell 7.x where compatible)  
  ```powershell
  $PSVersionTable.PSVersion
  ```

- **🔑 Administrative Privileges** — Required for certificate stores, registry, disk, and AD operations  

- **🔧 Execution Policy** — Review the effective execution policy; follow organizational policy  
  ```powershell
  Get-ExecutionPolicy -List
  ```

---

<a name="script-catalog"></a>

## 📄 Script Catalog (Alphabetical)

| Script Name | Description |
|-------------|-------------|
| `Initiate-MultipleRDPSessions.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/Initiate-MultipleRDPSessions.ps1) | Launches multiple Remote Desktop (RDP) sessions simultaneously to streamline administrative access. |
| `Remove-EmptyFiles-or-DateRange.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/Remove-EmptyFiles-or-DateRange.ps1) | Removes empty files or files older than a specified age from selected directories. |
| `Repair-CyberArkIdentityConnector-DCReArm.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/Repair-CyberArkIdentityConnector-DCReArm.ps1) | Re-arms the CyberArk Identity Connector service on selected Active Directory Domain Controllers. |
| `Retrieve-Windows-ProductKey.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/Retrieve-Windows-ProductKey.ps1) | Retrieves the installed Windows product key for inventory, auditing, and asset management. |
| `Shorten-LongFileNames-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/Shorten-LongFileNames-Tool.ps1) | Renames excessively long file and folder paths to improve compatibility with backup, synchronization, and legacy applications. |
| `Unjoin-ADComputer-and-Cleanup.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/Unjoin-ADComputer-and-Cleanup.ps1) | Securely removes computers from Active Directory and performs post-unjoin cleanup operations. |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

1. Run scripts using **Run with PowerShell** or from an approved PowerShell console (elevate only when required)  
2. Provide required parameters or respond to input prompts (script-dependent)  
3. Review generated outputs and logs  

### 📂 Logs and Reports Locations

| Path | Purpose |
|------|---------|
| `C:\Scripts-LOGS\` | GPO synchronization, agents, and security tooling logs |
| `C:\Logs-TEMP\` | General-purpose, transient, and legacy script outputs |
| `%USERPROFILE%\Documents\` | CSV and exported reports for compliance and audits |

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🏷️ Prefer **GPO-compatible scripts** for domain-wide enforcement  
- 🔁 Schedule periodic cleanup using **Task Scheduler**  
- 🗂️ Maintain structured repositories for certificates and shared files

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
