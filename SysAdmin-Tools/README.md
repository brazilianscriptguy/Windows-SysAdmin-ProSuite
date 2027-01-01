<div align="center">

# SysAdmin-Tools

### Windows Administration · Active Directory · Infrastructure Automation

[![SysAdmin-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/SysAdmin-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Logging & Reporting](https://img.shields.io/badge/Logging%20%26%20Reporting-3978AD?style=flat-square)](#logging-reporting)
[![Support & Customization](https://img.shields.io/badge/Support%20%26%20Customization-3978AD?style=flat-square)](#support-customization)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Review tool-specific dependencies and scope before execution. Use the least privilege required, assessment or dry-run where provided, change approval, backups and post-change verification.

<a name="overview"></a>

## 🧭 Overview

Welcome to the **SysAdmin-Tools Suite** — a curated collection of **PowerShell automation tools** designed to centralize and standardize administration across:

- **Active Directory (AD)**
- **Windows Server roles**
- **Network and infrastructure services**
- **Workstation and server configuration baselines**

These tools are engineered to **reduce manual effort**, **improve operational visibility**, and **support security, governance, and compliance** in enterprise and public-sector environments.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **GUI-first experience** | Guided, user-friendly interfaces for daily operations |
| **Structured logging** | Each execution generates `.log` files for auditing and troubleshooting |
| **Export-ready reporting** | Many tools produce `.csv` outputs for compliance and analysis |

---

<a name="folder-structure"></a>

## 📁 Folder Structure

| Folder | Coverage | Documentation |
|------|----------|---------------|
| **ADCS-Management-Tools** | AD CS, enterprise PKI, certificate lifecycle and CA maintenance | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/README.md) |
| **ActiveDirectory-Management** | User, computer, group, OU, and GPO operations | [![Docs](https://img.shields.io/badge/Docs-AD%20Management-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/README.md) |
| **ActiveDirectory-SSO-Integrations** | LDAP and SSO integration patterns | [![Docs](https://img.shields.io/badge/Docs-SSO%20Integrations-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) |
| **GroupPolicyObjects-Templates** | Ready-to-import GPO templates | [![Docs](https://img.shields.io/badge/Docs-GPO%20Templates-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/GroupPolicyObjects-Templates/README.md) |
| **Network-and-Infrastructure-Management** | DNS, DHCP, WSUS, and infrastructure utilities | [![Docs](https://img.shields.io/badge/Docs-Network%20Management-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/README.md) |
| **Security-and-Process-Optimization** | Security hardening and governance tooling | [![Docs](https://img.shields.io/badge/Docs-Security%20Optimization-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/README.md) |
| **SystemConfiguration-and-Deployment** | System baselines and deployment consistency | [![Docs](https://img.shields.io/badge/Docs-System%20Deployment-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/README.md) |
| **WSUS-Management-Tools** | WSUS maintenance, cleanup, and reporting | [![Docs](https://img.shields.io/badge/Docs-WSUS%20Tools-0A66C2?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/README.md) |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **🖥️ RSAT Tools** — Required for AD, DNS, and DHCP administration  
  ```powershell
  Get-WindowsCapability -Name RSAT* -Online
  ```

- **⚙️ PowerShell** — Version **5.1 or later** (PowerShell 7.x where compatible)  
  ```powershell
  $PSVersionTable.PSVersion
  ```

- **🔑 Administrative Privileges** — Required for system-level operations  

- **🔧 Execution Policy** — Review the effective execution policy; follow organizational policy  
  ```powershell
  Get-ExecutionPolicy -List
  ```

- **📦 Modules** — Ensure availability of modules such as `ActiveDirectory`, `DhcpServer`, `DnsServer`, etc.

---

<a name="getting-started"></a>

## 🚀 Getting Started

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
```

1. Navigate to:  
   `Windows-SysAdmin-ProSuite/SysAdmin-Tools/`

2. Review the local `README.md` inside each folder  

3. Execute a script:  
   ```powershell
   .\ScriptName.ps1
   ```

4. **Review Outputs**

- Run scripts using **Run with PowerShell** or from an approved PowerShell console (elevate only when required)  
- Provide the required parameters or interact via the GUI (script-dependent)  
- Review the generated outputs  

### 📂 Output Locations

| Path                       | Purpose                                                                 |
|----------------------------|-------------------------------------------------------------------------|
| `C:\Scripts-LOGS\`         | GPO synchronization, agents, and security tooling logs                  |
| `C:\Logs-TEMP\`            | General-purpose, transient, and legacy script outputs                   |
| `%USERPROFILE%\Documents\` | CSV and exported reports for compliance, forensics, and ITSM workflows  |

---

<a name="logging-reporting"></a>

## 📝 Logging & Reporting

- **Logs** — `.log` files provide full execution traceability  
- **Reports** — `.csv` exports support compliance reviews and audits  

---

<a name="support-customization"></a>

## ❓ Support & Customization

All scripts are modular and designed for adaptation to institutional policies.  
Refer to the documentation within each folder or reach out via the channels below:

[![Email](https://img.shields.io/badge/Email-luizhamilton.lhr%40gmail.com-D14836?style=for-the-badge&logo=gmail)](mailto:luizhamilton.lhr@gmail.com) [![Patreon](https://img.shields.io/badge/Support-Patreon-red?style=for-the-badge&logo=patreon)](https://www.patreon.com/brazilianscriptguy) [![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-yellow?style=for-the-badge&logo=buymeacoffee)](https://buymeacoffee.com/brazilianscriptguy) [![Ko-fi](https://img.shields.io/badge/Ko--fi-blue?style=for-the-badge&logo=kofi)](https://ko-fi.com/brazilianscriptguy) [![GoFundMe](https://img.shields.io/badge/GoFundMe-green?style=for-the-badge&logo=gofundme)](https://gofund.me/4599d3e6) [![WhatsApp](https://img.shields.io/badge/Community-WhatsApp-25D366?style=for-the-badge&logo=whatsapp)](https://whatsapp.com/channel/0029VaEgqC50G0XZV1k4Mb1c) [![GitHub Issues](https://img.shields.io/badge/Report%20Issues-GitHub-blue?style=for-the-badge&logo=github)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues)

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
