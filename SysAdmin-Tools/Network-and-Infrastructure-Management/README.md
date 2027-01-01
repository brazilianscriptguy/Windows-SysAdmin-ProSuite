<div align="center">

# Network-and-Infrastructure-Management

### DNS · DHCP · WSUS · Infrastructure Automation

[![SysAdmin-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/SysAdmin-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/Network-and-Infrastructure-Management) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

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
> Validate affected DNS zones, DHCP scopes, network interfaces and service dependencies before changes. Separate inventory from remediation and preserve configuration backups.

<a name="overview"></a>

## 🧭 Overview

The **Network and Infrastructure Management** suite provides a collection of **PowerShell automation tools** focused on managing and maintaining critical Windows infrastructure services such as **DNS**, **DHCP**, **WSUS**, and core network components.

These tools are designed to help administrators ensure **service availability**, **configuration accuracy**, and **operational efficiency**, while producing **audit-ready logs and reports** suitable for enterprise and public-sector environments.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **GUI-Enabled Scripts** | User-friendly interfaces for selected tools |
| **Detailed Logging** | Structured `.log` files for traceability and troubleshooting |
| **Exportable Reports** | `.csv` outputs for reporting, documentation, and audits |
| **Infrastructure Automation** | Covers DHCP migration, DNS cleanup, WSUS auditing, and diagnostics |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **⚙️ PowerShell** — Version **5.1 or later** (PowerShell 7.x where compatible)  
  ```powershell
  $PSVersionTable.PSVersion
  ```

- **🔑 Administrative Privileges** — Required for system-level and network configuration tasks  

- **🖥️ RSAT Tools** — Required for DNS, DHCP, and WSUS administration  
  ```powershell
  Get-WindowsCapability -Name RSAT* -Online
  ```

- **🔧 Execution Policy** — Review the effective execution policy; follow organizational policy  
  ```powershell
  Get-ExecutionPolicy -List
  ```

- **📦 Required Modules**
  - `ActiveDirectory`
  - `DnsServer`
  - `DhcpServer` (when applicable)

---

<a name="script-catalog"></a>

## 📄 Script Catalog (Alphabetical)

| Script Name | Description |
|------------|-------------|
| `Create-n-Retrieve-DHCPReservations.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Create-n-Retrieve-DHCPReservations.ps1) | Creates and retrieves DHCP reservations, detects duplicate MAC or IP address assignments |
| `Check-ServicesPort-Connectivity.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Check-ServicesPort-Connectivity.ps1) | Tests network connectivity for service ports across target hosts |
| `Discovery-Network-ADComputers.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Discovery-Network-ADComputers.ps1) | Discovers AD computers, resolves IPv4 addresses, and exports results |
| `Restart-NetworkAdapter.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Restart-NetworkAdapter.ps1) | Safely restarts local or remote network adapters |
| `Restart-SpoolerPoolServices.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Restart-SpoolerPoolServices.ps1) | Restarts print spooler services with structured logging |
| `Retrieve-Empty-DNSReverseLookupZone.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Retrieve-Empty-DNSReverseLookupZone.ps1) | Identifies unused or empty reverse DNS lookup zones |
| `Retrieve-ServersDiskSpace.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Retrieve-ServersDiskSpace.ps1) | Retrieves disk usage information from multiple servers |
| `Synchronize-ADComputerTime.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Synchronize-ADComputerTime.ps1) | Forces time synchronization with domain controllers |
| `Transfer-DHCPScopes.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Transfer-DHCPScopes.ps1) | Transfers DHCP scopes between Windows DHCP servers |
| `Update-DNS-and-Sites-Services.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/Network-and-Infrastructure-Management/Update-DNS-and-Sites-Services.ps1) | Updates DNS records and AD Sites/Subnets using DHCP data |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

1. Run scripts using **Run with PowerShell** or from an approved PowerShell console (elevate only when required)  
2. Provide required parameters or interact via GUI (script-dependent)  
3. Review generated outputs  

### 📂 Logs and Reports Locations

| Path | Purpose |
|------|---------|
| `C:\Scripts-LOGS\` | GPO synchronization, agents, and security tooling logs |
| `C:\Logs-TEMP\` | General-purpose, transient, and legacy script outputs |
| `%USERPROFILE%\Documents\` | CSV and exported reports for compliance, audits, and analysis |

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🔁 Schedule recurring tasks using **Task Scheduler** or orchestration tools  
- 🧠 Customize script logic to reflect enterprise policies and naming standards  
- 🗂️ Centralize logs and reports to shared storage or SIEM pipelines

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
