<div align="center">

# ActiveDirectory-Management

### Identity Administration · Domain Automation · AD Governance

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent: SysAdmin-Tools](https://img.shields.io/badge/Parent%3A%20SysAdmin--Tools-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Parent Releases](https://img.shields.io/badge/Parent%20Releases-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features) [![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites) [![Script Catalog](https://img.shields.io/badge/Script%20Catalog-3978AD?style=flat-square)](#script-catalog) [![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions) [![Complementary Files](https://img.shields.io/badge/Complementary%20Files-3978AD?style=flat-square)](#complementary-files) [![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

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
| [![Add-ADComputers-Pre-Staging.ps1](https://img.shields.io/badge/Add--ADComputers--Pre--Staging.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Add-ADComputers-Pre-Staging.ps1) | Pre-stages Active Directory computer accounts in designated OUs, supporting controlled domain joins and delegated permissions. |
| [![Add-ADInetOrgPerson.ps1](https://img.shields.io/badge/Add--ADInetOrgPerson.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Add-ADInetOrgPerson.ps1) | Creates Active Directory `inetOrgPerson` objects with extended enterprise attributes. |
| [![Add-ADUserAccount.ps1](https://img.shields.io/badge/Add--ADUserAccount.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Add-ADUserAccount.ps1) | Provides GUI-based Active Directory user account provisioning within designated OUs. |
| [![Adjust-ExpirationDate-ADUserAccount.ps1](https://img.shields.io/badge/Adjust--ExpirationDate--ADUserAccount.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Adjust-ExpirationDate-ADUserAccount.ps1) | Configures and updates Active Directory user account expiration dates. |
| [![Check-Shorter-ADComputerNames.ps1](https://img.shields.io/badge/Check--Shorter--ADComputerNames.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Check-Shorter-ADComputerNames.ps1) | Identifies computer names that violate established naming conventions or length requirements. |
| [![Cleanup-InactiveADComputersAccounts.ps1](https://img.shields.io/badge/Cleanup--InactiveADComputersAccounts.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Cleanup-InactiveADComputersAccounts.ps1) | Identifies and removes eligible inactive Active Directory workstation accounts using controlled DRY-RUN and COMMIT modes. |
| [![Cleanup-MetaData-ADForest-Tool.ps1](https://img.shields.io/badge/Cleanup--MetaData--ADForest--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Cleanup-MetaData-ADForest-Tool.ps1) | Removes orphaned Active Directory metadata and supports forest consistency remediation. |
| [![Create-OUsDefaultADStructure.ps1](https://img.shields.io/badge/Create--OUsDefaultADStructure.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Create-OUsDefaultADStructure.ps1) | Creates standardized Organizational Unit (OU) hierarchies across Active Directory domains. |
| [![Enforce-Expiration-ADUserPasswords.ps1](https://img.shields.io/badge/Enforce--Expiration--ADUserPasswords.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Enforce-Expiration-ADUserPasswords.ps1) | Applies password expiration governance controls to Active Directory user accounts. |
| [![Export-n-Import-GPOsTool.ps1](https://img.shields.io/badge/Export--n--Import--GPOsTool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Export-n-Import-GPOsTool.ps1) | Provides GUI-based backup, export, and import operations for Group Policy Objects (GPOs). |
| [![Fix-ADForest-DNSDelegation.ps1](https://img.shields.io/badge/Fix--ADForest--DNSDelegation.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Fix-ADForest-DNSDelegation.ps1) | Detects and repairs DNS delegation inconsistencies across Active Directory forest domains. |
| [![Inventory-ADComputers-by-Domain.ps1](https://img.shields.io/badge/Inventory--ADComputers--by--Domain.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADComputers-by-Domain.ps1) | Discovers and inventories AD computers by domain or forest, with ObjectGUID and explicit per-domain outcomes. |
| [![Inventory-ADComputers-Collector.ps1](https://img.shields.io/badge/Inventory--ADComputers--Collector.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADComputers-Collector.ps1) | Collects live hardware, operating system, logged-on user, BIOS, and network configuration details from remote Windows computers using CIM/WMI. |
| [![Inventory-ADGroups-their-Members.ps1](https://img.shields.io/badge/Inventory--ADGroups--their--Members.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADGroups-their-Members.ps1) | Exports recursive user-only group membership with group DN/GUID and user GUID; not a complete membership graph. |
| [![Inventory-ADMemberServers.ps1](https://img.shields.io/badge/Inventory--ADMemberServers.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADMemberServers.ps1) | Inventories server-class AD computers in the selected domain, excluding discovered domain controllers; records domain and identity. |
| [![Inventory-ADUserAttributes.ps1](https://img.shields.io/badge/Inventory--ADUserAttributes.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADUserAttributes.ps1) | Exports selected-domain user attributes, enabled/disabled status filters and stable identity. |
| [![Inventory-ADUserLastLogon.ps1](https://img.shields.io/badge/Inventory--ADUserLastLogon.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADUserLastLogon.ps1) | Reports selected-domain inactive accounts using replicated LastLogonDate, with domain and stable identity. |
| [![Inventory-ADUserWithNonExpiringPasswords.ps1](https://img.shields.io/badge/Inventory--ADUserWithNonExpiringPasswords.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-ADUserWithNonExpiringPasswords.ps1) | Identifies Active Directory user accounts configured with non-expiring passwords. |
| [![Inventory-InactiveADComputerAccounts.ps1](https://img.shields.io/badge/Inventory--InactiveADComputerAccounts.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Inventory-InactiveADComputerAccounts.ps1) | Detects and reports stale or inactive Active Directory computer accounts. |
| [![Manage-Disabled-Expired-ADUserAccounts.ps1](https://img.shields.io/badge/Manage--Disabled--Expired--ADUserAccounts.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Manage-Disabled-Expired-ADUserAccounts.ps1) | Audits and manages disabled, expired, and inactive Active Directory user accounts. |
| [![Manage-FSMOs-Roles.ps1](https://img.shields.io/badge/Manage--FSMOs--Roles.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Manage-FSMOs-Roles.ps1) | Displays, validates, and transfers Flexible Single Master Operations (FSMO) roles across domain controllers. |
| [![Manage-SMBShare-And-NTFSPermissions.ps1](https://img.shields.io/badge/Manage--SMBShare--And--NTFSPermissions.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Manage-SMBShare-And-NTFSPermissions.ps1) | Manages SMB share permissions and audits NTFS access control entries. |
| [![Move-ADComputer-betweenOUs.ps1](https://img.shields.io/badge/Move--ADComputer--betweenOUs.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Move-ADComputer-betweenOUs.ps1) | Moves Active Directory computer accounts between Organizational Units (OUs). |
| [![Move-ADUser-betweenOUs.ps1](https://img.shields.io/badge/Move--ADUser--betweenOUs.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Move-ADUser-betweenOUs.ps1) | Moves Active Directory user accounts between Organizational Units (OUs) with filtering controls. |
| [![Reset-ADUserPasswordsToDefault.ps1](https://img.shields.io/badge/Reset--ADUserPasswordsToDefault.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Reset-ADUserPasswordsToDefault.ps1) | Performs controlled bulk password resets using standardized initial credentials. |
| [![Retrieve-ADComputer-SharedFolders.ps1](https://img.shields.io/badge/Retrieve--ADComputer--SharedFolders.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Retrieve-ADComputer-SharedFolders.ps1) | Retrieves and reports shared folder configurations from Active Directory computers. |
| [![Retrieve-ADDomain-AuditPolicy-Configuration.ps1](https://img.shields.io/badge/Retrieve--ADDomain--AuditPolicy--Configuration.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Retrieve-ADDomain-AuditPolicy-Configuration.ps1) | Reports selected-server RSOP GPO-name mappings, with source/time and ambiguity; does not certify effective audit configuration. |
| [![Retrieve-Elevated-ADForestInfo.ps1](https://img.shields.io/badge/Retrieve--Elevated--ADForestInfo.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Retrieve-Elevated-ADForestInfo.ps1) | Reports selected-domain account/group heuristics based on names/descriptions; not an authoritative privilege inventory. |
| [![Synchronize-n-HealthCheck-ADForestDCs.ps1](https://img.shields.io/badge/Synchronize--n--HealthCheck--ADForestDCs.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Synchronize-n-HealthCheck-ADForestDCs.ps1) | Initiates domain controller replication and validates Active Directory forest health. |
| [![Update-ADComputer-Descriptions.ps1](https://img.shields.io/badge/Update--ADComputer--Descriptions.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Update-ADComputer-Descriptions.ps1) | Updates and standardizes Active Directory computer object descriptions. |
| [![Update-ADUserDisplayName.ps1](https://img.shields.io/badge/Update--ADUserDisplayName.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Update-ADUserDisplayName.ps1) | Standardizes Active Directory user account display names. |
| [![Update-ADUserLoginIdentity.ps1](https://img.shields.io/badge/Update--ADUserLoginIdentity.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-Management/Update-ADUserLoginIdentity.ps1) | Updates and aligns `sAMAccountName` and `userPrincipalName` using an external identity mapping file. |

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

[![Report contract](https://img.shields.io/badge/Report%20contract-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./Tests/REPORT-CONTRACT.md) [![Operational Validation](https://img.shields.io/badge/Operational%20Validation-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../../.github/OPERATIONAL-VALIDATION.md)

The additive source IDs, explicit domain outcomes and synthetic report-contract tests support reconciliation. Actual multi-domain lab acceptance remains required for issues #119–#123.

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

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
