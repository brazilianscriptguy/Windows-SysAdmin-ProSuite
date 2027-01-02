<div align="center">

# SystemConfiguration-and-Deployment

### Software Deployment · GPO Enforcement · Environment Standardization

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent: SysAdmin-Tools](https://img.shields.io/badge/Parent%3A%20SysAdmin--Tools-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Parent Releases](https://img.shields.io/badge/Parent%20Releases-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features) [![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites) [![Script Catalog](https://img.shields.io/badge/Script%20Catalog-3978AD?style=flat-square)](#script-catalog) [![PowerShell Automation Suite (.ps1)](https://img.shields.io/badge/PowerShell%20Automation%20Suite%20(.ps1)-3978AD?style=flat-square)](#powershell-automation-suite-ps1) [![GLPI Agent Deferred Scheduled Task](https://img.shields.io/badge/GLPI%20Agent%20Deferred%20Scheduled%20Task-3978AD?style=flat-square)](#glpi-agent-deferred-scheduled-task) [![Scheduled Task Configuration](https://img.shields.io/badge/Scheduled%20Task%20Configuration-3978AD?style=flat-square)](#scheduled-task-configuration) [![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions) [![Complementary Files](https://img.shields.io/badge/Complementary%20Files-3978AD?style=flat-square)](#complementary-files) [![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Review deployment scopes, software allowlists, scheduled tasks and restart behavior; test on a representative pilot before GPO deployment. Use approved maintenance windows and rollback plans.

<a name="overview"></a>

## 🧭 Overview

The **System Configuration and Deployment** suite provides a comprehensive set of **PowerShell automation tools** for **software deployment**, **GPO enforcement**, and **system baseline configuration** across **Windows workstations and servers** joined to **Active Directory (AD)**.

These tools are designed to support **large-scale deployments**, **secure configuration enforcement**, and **repeatable operational workflows**, ensuring consistency across environments while reducing manual administrative effort.

All scripts align with the engineering standards used throughout **Windows-SysAdmin-ProSuite**, including **GUI-first usability**, **structured logging**, and **audit-ready outputs**.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **GUI-First Experience** | Interactive tools suitable for administrators and support teams |
| **Centralized Logging** | Structured `.log` files generated on every execution |
| **Streamlined Deployment** | Automated installation, update, and removal of software via GPO |
| **Configuration Baselines** | Enforces naming standards, volume labels, policies, and system settings |
| **Policy Compliance** | Removes unauthorized software and reapplies domain policies consistently |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **⚙️ PowerShell** — Version **5.1 or later** (PowerShell 7.x where compatible)  
  ```powershell
  $PSVersionTable.PSVersion
  ```

- **🔑 Administrative Privileges** — Required for deployment, registry, GPO, and system configuration tasks  

- **🖥️ RSAT Tools** — Required for Group Policy administration  
  ```powershell
  Get-WindowsCapability -Name RSAT* -Online
  ```

- **📦 Required Modules**
  - `GroupPolicy`
  - `PSWindowsUpdate` (when applicable)

- **🔧 Execution Policy** — Review the effective execution policy; follow organizational policy  
  ```powershell
  Get-ExecutionPolicy -List
  ```

---

<a name="script-catalog"></a>

## 📄 Script Catalog

<a name="powershell-automation-suite-ps1"></a>

## 🟦 PowerShell Automation Suite (.ps1)

| Script Name | Function |
|------------|----------|
| [![Baseline-Maintenance-Server.ps1](https://img.shields.io/badge/Baseline--Maintenance--Server.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Baseline-Maintenance-Server.ps1) | Performs server health checks (SFC/DISM), light Windows Update reset, **forced reboot with fallback guarantee**, and structured logging — optimized for Scheduled Task deployment via GPO |
| [![Baseline-Maintenance-Workstation.ps1](https://img.shields.io/badge/Baseline--Maintenance--Workstation.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Baseline-Maintenance-Workstation.ps1) | Performs workstation remediation (Windows Update reset, local GPO cleanup, SFC/DISM repair), **user-aware reboot control**, and structured logging — optimized for Scheduled Task deployment via GPO |
| [![Broadcast-ADUser-LogonMessage-viaGPO.ps1](https://img.shields.io/badge/Broadcast--ADUser--LogonMessage--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Broadcast-ADUser-LogonMessage-viaGPO.ps1) | Delivers customized logon messages to domain users via GPO |
| [![Cleanup-WebBrowsers-Tool.ps1](https://img.shields.io/badge/Cleanup--WebBrowsers--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Cleanup-WebBrowsers-Tool.ps1) | Cleans browser cache, cookies, and session data locally |
| [![Clear-and-ReSyncGPOs-ADComputers.ps1](https://img.shields.io/badge/Clear--and--ReSyncGPOs--ADComputers.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Clear-and-ReSyncGPOs-ADComputers.ps1) | Resets and reapplies GPOs across domain-joined machines |
| [![Copy-and-Sync-Folder-to-ADComputers-viaGPO.ps1](https://img.shields.io/badge/Copy--and--Sync--Folder--to--ADComputers--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Copy-and-Sync-Folder-to-ADComputers-viaGPO.ps1) | Synchronizes folders from network shares via GPO |
| [![Deploy-FortiClientVPN-viaGPO.ps1](https://img.shields.io/badge/Deploy--FortiClientVPN--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-FortiClientVPN-viaGPO.ps1) | Deploys FortiClient VPN across endpoints via GPO |
| [![Deploy-FusionInventoryAgent-viaGPO.ps1](https://img.shields.io/badge/Deploy--FusionInventoryAgent--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-FusionInventoryAgent-viaGPO.ps1) | Deploys FusionInventory Agent for inventory tracking via GPO |
| [![Deploy-GLPI-Agent-viaGPO.ps1](https://img.shields.io/badge/Deploy--GLPI--Agent--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-GLPI-Agent-viaGPO.ps1) | Deploys GLPI Agent for asset and lifecycle management via GPO |
| [![Deploy-JavaJRE-viaGPO.ps1](https://img.shields.io/badge/Deploy--JavaJRE--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-JavaJRE-viaGPO.ps1) | Installs Java Runtime Environment silently via GPO |
| [![Deploy-KasperskyAV-viaGPO.ps1](https://img.shields.io/badge/Deploy--KasperskyAV--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-KasperskyAV-viaGPO.ps1) | Deploys Kaspersky Endpoint Security via GPO |
| [![Deploy-LibreOfficeFullPackage-viaGPO.ps1](https://img.shields.io/badge/Deploy--LibreOfficeFullPackage--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-LibreOfficeFullPackage-viaGPO.ps1) | Installs LibreOffice suite silently via GPO |
| [![Deploy-PowerShell-viaGPO.ps1](https://img.shields.io/badge/Deploy--PowerShell--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-PowerShell-viaGPO.ps1) | Ensures PowerShell runtime installation and updates via GPO |
| [![Deploy-ZoomWorkplace-viaGPO.ps1](https://img.shields.io/badge/Deploy--ZoomWorkplace--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Deploy-ZoomWorkplace-viaGPO.ps1) | Deploys Zoom Workplace for enterprise communication via GPO |
| [![Enhance-BGInfoDisplay-viaGPO.ps1](https://img.shields.io/badge/Enhance--BGInfoDisplay--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Enhance-BGInfoDisplay-viaGPO.ps1) | Applies BGInfo overlays with system metadata via GPO |
| [![Install-KMSLicensingServer-Tool.ps1](https://img.shields.io/badge/Install--KMSLicensingServer--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Install-KMSLicensingServer-Tool.ps1) | Installs and configures a KMS licensing server locally |
| [![Install-RDSLicensingServer-Tool.ps1](https://img.shields.io/badge/Install--RDSLicensingServer--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Install-RDSLicensingServer-Tool.ps1) | Installs and configures RDS Licensing Server and CAL management locally |
| [![Install-Winget-on-Windows-Servers-viaGPO.ps1](https://img.shields.io/badge/Install--Winget--on--Windows--Servers--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Install-Winget-on-Windows-Servers-viaGPO.ps1) | Installs `winget` CLI on Windows Server systems via GPO |
| [![Remove-n-Clean-Winget-on-Windows-Servers.ps1](https://img.shields.io/badge/Remove--n--Clean--Winget--on--Windows--Servers.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Remove-n-Clean-Winget-on-Windows-Servers.ps1) | Removes and cleans `winget` CLI on Windows Server systems locally |
| [![Remove-ReaQtaHive-Services-Tool.ps1](https://img.shields.io/badge/Remove--ReaQtaHive--Services--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Remove-ReaQtaHive-Services-Tool.ps1) | Removes ReaQta services and residual components locally |
| [![Remove-SharedFolders-and-Drives-viaGPO.ps1](https://img.shields.io/badge/Remove--SharedFolders--and--Drives--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Remove-SharedFolders-and-Drives-viaGPO.ps1) | Removes non-compliant shared folders and mapped drives via GPO |
| [![Remove-Softwares-NonCompliance-Tool.ps1](https://img.shields.io/badge/Remove--Softwares--NonCompliance--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Remove-Softwares-NonCompliance-Tool.ps1) | Uninstalls non-compliant software locally |
| [![Remove-Softwares-NonCompliance-viaGPO.ps1](https://img.shields.io/badge/Remove--Softwares--NonCompliance--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Remove-Softwares-NonCompliance-viaGPO.ps1) | Removes non-compliant software across domain machines via GPO |
| [![Rename-DiskVolumes-viaGPO.ps1](https://img.shields.io/badge/Rename--DiskVolumes--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Rename-DiskVolumes-viaGPO.ps1) | Renames disk volumes to enforce standardized labels via GPO |
| [![Reset-and-Sync-DomainGPOs-viaGPO.ps1](https://img.shields.io/badge/Reset--and--Sync--DomainGPOs--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Reset-and-Sync-DomainGPOs-viaGPO.ps1) | Resets and reapplies all domain GPOs via GPO |
| [![Retrieve-LocalMachine-InstalledSoftwareList.ps1](https://img.shields.io/badge/Retrieve--LocalMachine--InstalledSoftwareList.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Retrieve-LocalMachine-InstalledSoftwareList.ps1) | Exports installed software inventory to `.csv` (ANSI encoded) |
| [![Uninstall-SelectedApp-Tool.ps1](https://img.shields.io/badge/Uninstall--SelectedApp--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Uninstall-SelectedApp-Tool.ps1) | Provides GUI-based application selection and removal |
| [![Update-ADComputer-Winget-Explicit.ps1](https://img.shields.io/badge/Update--ADComputer--Winget--Explicit.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Update-ADComputer-Winget-Explicit.ps1) | Updates selected packages via `winget` locally |
| [![Update-ADComputer-Winget-viaGPO.ps1](https://img.shields.io/badge/Update--ADComputer--Winget--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/SystemConfiguration-and-Deployment/Update-ADComputer-Winget-viaGPO.ps1) | Applies scheduled `winget` updates across domain machines via GPO |

Execution on elevated account:
```powershell
powershell -File Remove-n-Clean-Winget-on-Windows-Servers.ps1
```

---

<a name="glpi-agent-deferred-scheduled-task"></a>

## 🗓️ GLPI Agent Deferred Scheduled Task

The `Deploy-GLPI-Agent-viaGPO.ps1` deployment framework uses a **deferred Scheduled Task orchestration model** instead of directly executing `glpi-inventory.bat`.

This enterprise architecture improves:
- deployment stability;
- inventory convergence reliability;
- offline execution resilience;
- local repair capability;
- artifact consistency;
- enterprise-scale maintainability.

---

<a name="scheduled-task-configuration"></a>

## ⚙️ Scheduled Task Configuration

| Field | Value |
|---|---|
| Action | `Start a program` |
| Program/script | `C:\ProgramData\SCRIPTGUY\GLPI-Agent-Deploy\run-glpi-agent-deferred.cmd` |
| Add arguments | *(leave empty)* |
| Start in | `C:\ProgramData\SCRIPTGUY\GLPI-Agent-Deploy` |
| Run As | `SYSTEM` |
| Run Level | `Highest privileges` |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

1. Run scripts using **Run with PowerShell** or from an approved PowerShell console (elevate only when required)  
2. Provide required parameters or interact via GUI (script-dependent)  
3. Review generated logs and reports  

### 📂 Logs and Reports Locations

| Path | Purpose |
|------|---------|
| `C:\Logs-TEMP\` | General-purpose deployment and execution logs |
| `C:\Scripts-LOGS\` | GPO synchronization and automation logs |
| `%USERPROFILE%\Documents\` | CSV and exported compliance reports |

---

<a name="complementary-files"></a>

## 📁 Complementary Files

- **Broadcast-ADUser-LogonMessage-viaGPO.hta** — GUI editor for domain logon messages  
- **Enhance-BGInfoDisplay-viaGPO.bgi** — BGInfo template for system metadata overlay  
- **Remove-Softwares-NonCompliance-Tool.txt** — Software removal definition list  

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🔁 Use **GPO startup scripts** for consistent deployment timing  
- 🗓️ Schedule maintenance with **Task Scheduler** where appropriate  
- 🗂️ Centralize logs for auditing and compliance review  
- 🧩 Parameterize scripts for reuse across environments

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
