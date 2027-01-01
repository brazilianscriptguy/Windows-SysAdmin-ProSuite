<div align="center">

# GroupPolicyObjects-Templates

### GPO Automation · Security Baselines · Domain & Forest Governance

[![GroupPolicyObjects-Templates](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/GroupPolicyObjects-Templates.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=GPO-Templates) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Template Catalog](https://img.shields.io/badge/Template%20Catalog-3978AD?style=flat-square)](#template-catalog)
[![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions)
[![Logging & Reporting](https://img.shields.io/badge/Logging%20%26%20Reporting-3978AD?style=flat-square)](#logging-reporting)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Inspect each imported GPO, back up existing policies and test in a dedicated OU. Some legacy templates relax security controls; do not import or link them as a default baseline. Validate scope, filtering, precedence and rollback.

<a name="overview"></a>

## 🧭 Overview

The **GroupPolicyObjects-Templates** suite provides a comprehensive collection of **reusable Group Policy Object (GPO) templates** designed to standardize administration across **Windows Server domain and forest environments**.

These templates address **security hardening**, **operational consistency**, **performance optimization**, and **ITSM compliance**, delivering ready-to-import configurations for both **workstations** and **servers**.

All templates are designed to integrate seamlessly with automated import/export tooling and structured logging workflows.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **Preconfigured GPOs** | Ready-to-import templates for common enterprise scenarios |
| **Cross-Scope Compatibility** | Applicable at domain or forest level |
| **Script-Driven Automation** | Integrated with PowerShell import/export tools |
| **Security & Compliance** | Implements best practices for authentication, auditing, RDS, firewall, and more |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **🖥️ Domain or Forest Controller**  
  A properly configured Windows Server acting as a **Domain Controller** or **Global Catalog**

- **📦 Import / Export Tool**  
  Use the following PowerShell tool to manage GPO templates:  
  ```powershell
  SysAdmin-Tools\ActiveDirectory-Management\Export-n-Import-GPOsTool.ps1
  ```

- **📂 Deployment Path**  
  GPOs are imported into:  
  ```text
  \\your-forest-domain\SYSVOL\your-domain\Policies\
  ```

- **📝 Logging Path**  
  Execution logs are stored in:  
  ```text
  C:\Logs-TEMP\
  ```

---

<a name="template-catalog"></a>

## 📄 Template Catalog (Alphabetical)

| Template Name | Description |
|--------------|-------------|
| `admin-entire-Forest-LEVEL3` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/admin-entire-Forest-LEVEL3) | Forest-level administrative access (ITSM Level 3) |
| `admin-local-Workstations-LEVEL1-2` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/admin-local-Workstations-LEVEL1-2) | Local admin rights for Level 1 and 2 support |
| `deploly-printer-template` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/deploly-printer-template) | Printer deployment via GPO |
| `disable-firewall-domain-workstations` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/disable-firewall-domain-workstations) | Legacy firewall-disable template; review only, do not deploy as a recommended baseline |
| `enable-audit-logs-DC-servers` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-audit-logs-DC-servers) | Enables auditing on Domain Controllers |
| `enable-audit-logs-FILE-servers` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-audit-logs-FILE-servers) | Enables auditing on file servers |
| `enable-biometrics-logon` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-biometrics-logon) | Enables biometric authentication |
| `enable-ldap-bind-servers` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-ldap-bind-servers) | Configures secure LDAP binding |
| `enable-licensing-RDS` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-licensing-RDS) | Configures Remote Desktop licensing |
| `enable-logon-message-workstations` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-logon-message-workstations) | Displays logon disclaimer or banner |
| `enable-network-discovery` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-network-discovery) | Enables network discovery on trusted networks |
| `enable-RDP-configs-users-RPC-gpos` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-RDP-configs-users-RPC-gpos) | Applies RDP settings for specific users or OUs |
| `enable-WDS-ports` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-WDS-ports) | Opens required ports for Windows Deployment Services |
| `enable-WinRM-service` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-WinRM-service) | Enables WinRM for remote administration |
| `enable-zabbix-ports-servers` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/enable-zabbix-ports-servers) | Allows Zabbix monitoring traffic |
| `install-certificates-forest` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-certificates-forest) | Deploys internal PKI certificates |
| `install-cmdb-fusioninventory-agent` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-cmdb-fusioninventory-agent) | Installs FusionInventory agents |
| `install-forticlient-vpn` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-forticlient-vpn) | Deploys FortiClient VPN |
| `install-kasperskyfull-workstations` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-kasperskyfull-workstations) | Deploys Kaspersky on workstations |
| `install-powershell7` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-powershell7) | Installs PowerShell 7 |
| `install-update-winget-apps` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-update-winget-apps) | Schedules software updates via Winget |
| `install-zoom-workplace-32bits` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/install-zoom-workplace-32bits) | Installs Zoom (32-bit) |
| `itsm-disable-monitor-after-06hours` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/itsm-disable-monitor-after-06hours) | Turns off inactive displays after 6 hours |
| **itsm-template-ALL-servers** | Baseline configuration for all servers |
| **itsm-template-ALL-workstations** | Baseline configuration for all workstations |
| `itsm-VMs-dont-shutdown` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/itsm-VMs-dont-shutdown) | Prevents idle VM shutdown |
| `mapping-storage-template` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/mapping-storage-template) | Applies mapped network drives |
| `password-policy-all-domain-users` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/password-policy-all-domain-users) | Enforces password policy for all users |
| `password-policy-all-servers-machines` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/password-policy-all-servers-machines) | Stronger password policy for servers |
| `password-policy-only-IT-TEAM-users` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/password-policy-only-IT-TEAM-users) | Custom password policy for IT staff |
| `purge-expired-certificates` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/purge-expired-certificates) | Removes expired certificates |
| `remove-shared-local-folders-workstations` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/remove-shared-local-folders-workstations) | Removes unauthorized local shares |
| `remove-softwares-non-compliance` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/remove-softwares-non-compliance) | Uninstalls non-compliant software |
| `rename-disks-volumes-workstations` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/rename-disks-volumes-workstations) | Enforces disk volume naming standards |
| `wsus-update-servers-template` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/wsus-update-servers-template) | WSUS configuration for servers |
| `wsus-update-workstation-template` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates/wsus-update-workstation-template) | WSUS configuration for workstations |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

1. Launch **Export-n-Import-GPOsTool.ps1** with elevated PowerShell  
2. Select **Import Templates** mode  
3. Confirm import status via GUI or console feedback  
4. Review logs in `C:\Logs-TEMP\`  

---

<a name="logging-reporting"></a>

## 📝 Logging & Reporting

| Path                       | Purpose                                                                |
| -------------------------- | ---------------------------------------------------------------------- |
| `C:\Scripts-LOGS\`         | GPO synchronization, agents, and security tooling logs                 |
| `C:\Logs-TEMP\`            | General-purpose, transient, and legacy script outputs                  |
| `%USERPROFILE%\Documents\` | CSV and exported reports for compliance, forensics, and ITSM workflows |

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🔁 Schedule periodic GPO validation across OUs  
- 🗂️ Version-control exported GPO backups using Git  
- 🏷️ Tag critical GPOs with prefixes such as `[SEC]`, `[CORE]`, or `[AUDIT]`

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
