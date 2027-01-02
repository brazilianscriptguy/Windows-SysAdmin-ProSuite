<div align="center">

# SysAdmin-Tools

### Windows Administration · Active Directory · Infrastructure Automation

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Release Assets](https://img.shields.io/badge/Release%20Assets-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features) [![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure) [![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites) [![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started) [![Logging & Reporting](https://img.shields.io/badge/Logging%20%26%20Reporting-3978AD?style=flat-square)](#logging-reporting) [![Support & Customization](https://img.shields.io/badge/Support%20%26%20Customization-3978AD?style=flat-square)](#support-customization) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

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

| Folder | Coverage |
| --- | --- |
| [![ADCS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ADCS-Management-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/README.md) | AD CS, enterprise PKI, certificate lifecycle and CA maintenance |
| [![ActiveDirectory-Management](https://img.shields.io/badge/ActiveDirectory--Management-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/README.md) | User, computer, group, OU, and GPO operations |
| [![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) | LDAP and SSO integration patterns |
| [![GroupPolicyObjects-Templates](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/GroupPolicyObjects-Templates.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/GroupPolicyObjects-Templates/README.md) | Ready-to-import GPO templates |
| [![Network-and-Infrastructure-Management](https://img.shields.io/badge/Network--and--Infrastructure--Management-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/README.md) | DNS, DHCP, WSUS, and infrastructure utilities |
| [![Security-and-Process-Optimization](https://img.shields.io/badge/Security--and--Process--Optimization-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Security-and-Process-Optimization/README.md) | Security hardening and governance tooling |
| [![SystemConfiguration-and-Deployment](https://img.shields.io/badge/SystemConfiguration--and--Deployment-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/README.md) | System baselines and deployment consistency |
| [![WSUS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/WSUS-Management-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/README.md) | WSUS maintenance, cleanup, and reporting |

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

[![Suite Contact & Support](https://img.shields.io/badge/Suite%20Contact%20%26%20Support-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/README.md#support)

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
