<div align="center">

# ActiveDirectory-Management

### Identity Administration · Domain Automation · AD Governance

[![SysAdmin-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/SysAdmin-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-Management) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Script Catalog](https://img.shields.io/badge/Script%20Catalog-3978AD?style=flat-square)](#script-catalog)
[![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions)
[![Complementary Files](https://img.shields.io/badge/Complementary%20Files-3978AD?style=flat-square)](#complementary-files)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Validate target domain/forest, DC selection and replication state, delegation, object scope and recovery plan before account changes or deletion. Use DRY-RUN where available; confirm candidates before COMMIT.

<a name="overview"></a>

## 🧭 Overview

The **Active Directory Management Tools** suite provides **enterprise-grade PowerShell automation** for managing and governing **Active Directory (AD)** environments.

These tools are designed to streamline and standardize operations such as:

- User and computer provisioning  
- OU structure creation and maintenance  
- Password, expiration, and lifecycle enforcement  
- GPO management and auditing  
- Inventory, reporting, and compliance validation  

All scripts follow the same engineering standards used across **Windows-SysAdmin-ProSuite**, ensuring **deterministic execution, structured logging, and audit-ready outputs**.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **GUI-Enabled Tools** | Simplified workflows for complex AD operations |
| **Comprehensive Logging** | Structured `.log` files for traceability and diagnostics |
| **Exportable Reports** | `.csv` outputs for documentation, audits, and compliance |
| **Efficient AD Automation** | Eliminates repetitive and error-prone manual tasks |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **⚙️ PowerShell** — Version **5.1 or later** (PowerShell 7.x where compatible)  
  ```powershell
  $PSVersionTable.PSVersion
  ```

- **📦 Active Directory Module** — Required for most scripts  
  ```powershell
  Import-Module ActiveDirectory
  ```

- **🖥️ RSAT Tools** — Required for AD administration  
  ```powershell
  Get-WindowsCapability -Name RSAT* -Online
  ```

- **🔑 Administrative Privileges** — Required to modify AD objects and policies  

- **🔧 Execution Policy** — Review the effective execution policy; follow organizational policy  
  ```powershell
  Get-ExecutionPolicy -List
  ```

---



<a name="script-catalog"></a>

## 📄 Script Catalog (Alphabetical)

| Script Name | Description |
|-------------|-------------|
| `Add-ADComputers-Pre-Staging.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Add-ADComputers-Pre-Staging.ps1) | Pre-stages Active Directory computer accounts in designated OUs, supporting controlled domain joins and delegated permissions. |
| `Add-ADInetOrgPerson.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Add-ADInetOrgPerson.ps1) | Creates Active Directory `inetOrgPerson` objects with extended enterprise attributes. |
| `Add-ADUserAccount.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Add-ADUserAccount.ps1) | Provides GUI-based Active Directory user account provisioning within designated OUs. |
| `Adjust-ExpirationDate-ADUserAccount.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Adjust-ExpirationDate-ADUserAccount.ps1) | Configures and updates Active Directory user account expiration dates. |
| `Check-Shorter-ADComputerNames.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Check-Shorter-ADComputerNames.ps1) | Identifies computer names that violate established naming conventions or length requirements. |
| `Cleanup-InactiveADComputersAccounts.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Cleanup-InactiveADComputersAccounts.ps1) | Identifies and removes eligible inactive Active Directory workstation accounts using controlled DRY-RUN and COMMIT modes. |
| `Cleanup-MetaData-ADForest-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Cleanup-MetaData-ADForest-Tool.ps1) | Removes orphaned Active Directory metadata and supports forest consistency remediation. |
| `Create-OUsDefaultADStructure.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Create-OUsDefaultADStructure.ps1) | Creates standardized Organizational Unit (OU) hierarchies across Active Directory domains. |
| `Enforce-Expiration-ADUserPasswords.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Enforce-Expiration-ADUserPasswords.ps1) | Applies password expiration governance controls to Active Directory user accounts. |
| `Export-n-Import-GPOsTool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Export-n-Import-GPOsTool.ps1) | Provides GUI-based backup, export, and import operations for Group Policy Objects (GPOs). |
| `Fix-ADForest-DNSDelegation.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Fix-ADForest-DNSDelegation.ps1) | Detects and repairs DNS delegation inconsistencies across Active Directory forest domains. |
| `Inventory-ADComputers-by-Domain.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADComputers-by-Domain.ps1) | Discovers, classifies, and inventories Active Directory workstations and servers across individual domains or an entire forest. |
| `Inventory-ADComputers-Collector.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADComputers-Collector.ps1) | Collects live hardware, operating system, logged-on user, BIOS, and network configuration details from remote Windows computers using CIM/WMI. |
| `Inventory-ADGroups-their-Members.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADGroups-their-Members.ps1) | Enumerates Active Directory security and distribution groups and their associated memberships. |
| `Inventory-ADMemberServers.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADMemberServers.ps1) | Collects inventory and operational information from Active Directory member servers. |
| `Inventory-ADUserAttributes.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADUserAttributes.ps1) | Exports comprehensive Active Directory user account attributes to CSV reports. |
| `Inventory-ADUserLastLogon.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADUserLastLogon.ps1) | Retrieves and analyzes Active Directory user logon timestamps. |
| `Inventory-ADUserWithNonExpiringPasswords.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADUserWithNonExpiringPasswords.ps1) | Identifies Active Directory user accounts configured with non-expiring passwords. |
| `Inventory-InactiveADComputerAccounts.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-InactiveADComputerAccounts.ps1) | Detects and reports stale or inactive Active Directory computer accounts. |
| `Manage-Disabled-Expired-ADUserAccounts.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Manage-Disabled-Expired-ADUserAccounts.ps1) | Audits and manages disabled, expired, and inactive Active Directory user accounts. |
| `Manage-FSMOs-Roles.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Manage-FSMOs-Roles.ps1) | Displays, validates, and transfers Flexible Single Master Operations (FSMO) roles across domain controllers. |
| `Manage-SMBShare-And-NTFSPermissions.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Manage-SMBShare-And-NTFSPermissions.ps1) | Manages SMB share permissions and audits NTFS access control entries. |
| `Move-ADComputer-betweenOUs.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Move-ADComputer-betweenOUs.ps1) | Moves Active Directory computer accounts between Organizational Units (OUs). |
| `Move-ADUser-betweenOUs.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Move-ADUser-betweenOUs.ps1) | Moves Active Directory user accounts between Organizational Units (OUs) with filtering controls. |
| `Reset-ADUserPasswordsToDefault.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Reset-ADUserPasswordsToDefault.ps1) | Performs controlled bulk password resets using standardized initial credentials. |
| `Retrieve-ADComputer-SharedFolders.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Retrieve-ADComputer-SharedFolders.ps1) | Retrieves and reports shared folder configurations from Active Directory computers. |
| `Retrieve-ADDomain-AuditPolicy-Configuration.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Retrieve-ADDomain-AuditPolicy-Configuration.ps1) | Collects and reports Active Directory domain audit policy configurations. |
| `Retrieve-Elevated-ADForestInfo.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Retrieve-Elevated-ADForestInfo.ps1) | Retrieves detailed Active Directory forest topology, privileged configuration, and infrastructure information. |
| `Synchronize-n-HealthCheck-ADForestDCs.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Synchronize-n-HealthCheck-ADForestDCs.ps1) | Initiates domain controller replication and validates Active Directory forest health. |
| `Update-ADComputer-Descriptions.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Update-ADComputer-Descriptions.ps1) | Updates and standardizes Active Directory computer object descriptions. |
| `Update-ADUserDisplayName.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Update-ADUserDisplayName.ps1) | Standardizes Active Directory user account display names. |
| `Update-ADUserLoginIdentity.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Update-ADUserLoginIdentity.ps1) | Updates and aligns `sAMAccountName` and `userPrincipalName` using an external identity mapping file. |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

1. Run scripts using **Run with PowerShell** or from an approved PowerShell console (elevate only when required)  
2. Provide the required parameters or interact via the GUI (script-dependent)  
3. Review the generated outputs  

### 📂 Logs and Reports Locations

| Path                        | Purpose                                                                 |
|-----------------------------|-------------------------------------------------------------------------|
| `C:\Scripts-LOGS\`          | GPO synchronization, agents, and security tooling logs                  |
| `C:\Logs-TEMP\`             | General-purpose, transient, and legacy script outputs                   |
| `%USERPROFILE%\Documents\`  | CSV and exported reports for compliance, forensics, and ITSM workflows  |

---

<a name="complementary-files"></a>

## 📄 Complementary Files

> The following names are illustrative references; the files are not present in this module's current source tree. Generate or provide approved equivalents for the target environment.

- `GPO-Template-Backup.zip` — Sample GPO export archive  
- `Default-AD-OUs.csv` — Reference OU structure used in provisioning  
- `Password-Reset-Log.log` — Example password reset audit log  

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🔁 Automate execution using Task Scheduler or GPOs  
- 🗂️ Centralize logs to a network share or SIEM pipeline  
- 🧩 Customize OU paths, naming standards, and policies to match enterprise design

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
