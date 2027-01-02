<div align="center">

# ADCS-Management-Tools

### Certificate Hygiene · Compliance Audits · Privileged Operations

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent: SysAdmin-Tools](https://img.shields.io/badge/Parent%3A%20SysAdmin--Tools-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Release Assets](https://img.shields.io/badge/Release%20Assets-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ADCS-Management-Tools)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features) [![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites) [![Script Catalog](https://img.shields.io/badge/Script%20Catalog-3978AD?style=flat-square)](#script-catalog) [![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions) [![Complementary Files](https://img.shields.io/badge/Complementary%20Files-3978AD?style=flat-square)](#complementary-files) [![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Validate the target CA, store, template and certificate selection. Review dependencies, private-key protection, backups and revocation/retention requirements before cleanup or lifecycle operations. Use assessment/dry-run when provided.

<a name="overview"></a>

## 🧭 Overview

The **ADCS Management Tools** suite provides **enterprise-grade PowerShell automation** for managing certificate hygiene, lifecycle governance, repository maintenance, and privileged operations across **Microsoft Active Directory Certificate Services (AD CS)** and Windows certificate environments.

These tools are designed to streamline and standardize operations such as:

* Certificate Authority database cleanup and maintenance
* Expired certificate detection and removal
* Certificate repository organization and lifecycle hygiene
* PKI certificate lifecycle management and automated revocation
* CRL publication and governance reporting
* Installed certificate remediation across Windows systems
* Group Policy-based certificate cleanup and compliance enforcement

All scripts follow the same engineering standards used across **Windows-SysAdmin-ProSuite**, ensuring **deterministic execution, structured logging, and audit-ready outputs**.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **Certificate Management** | Cleanup of expired certificates and organization of shared repositories |
| **Comprehensive Logging** | Structured `.log` files for traceability and diagnostics |
| **Exportable Reports** | Outputs for documentation, audits, governance, and compliance |
| **Efficient PKI Automation** | Eliminates repetitive and error-prone manual certificate-management tasks |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

* **⚙️ PowerShell** — Version **5.1 or later** (PowerShell 7.x where compatible)

  ```powershell
  $PSVersionTable.PSVersion
  ```

* **🔑 Administrative Privileges** — Required for certificate stores, registry, disk, and AD operations

* **🔧 Execution Policy** — Review the effective execution policy; follow organizational policy

  ```powershell
  Get-ExecutionPolicy -List
  ```

---

<a name="script-catalog"></a>

## 📄 Script Catalog (Alphabetical)

| Script Name                                         | Description                                                                                                                              |
| --------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| [![Cleanup-CertificateAuthority-Tool.ps1](https://img.shields.io/badge/Cleanup--CertificateAuthority--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/Cleanup-CertificateAuthority-Tool.ps1) | Removes obsolete certificate records from Microsoft AD CS Certificate Authority databases based on configurable retention policies.      |
| [![Cleanup-Repository-ExpiredCertificates-Tool.ps1](https://img.shields.io/badge/Cleanup--Repository--ExpiredCertificates--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/Cleanup-Repository-ExpiredCertificates-Tool.ps1) | Removes expired certificate files from repository locations according to configurable retention policies.                                |
| [![Manage-PKICertificateLifecycle-Tool.ps1](https://img.shields.io/badge/Manage--PKICertificateLifecycle--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/Manage-PKICertificateLifecycle-Tool.ps1) | Manages Microsoft AD CS certificate lifecycle, automated revocation, CA database maintenance, CRL publication, and governance reporting. |
| [![Organize-CERTs-Repository.ps1](https://img.shields.io/badge/Organize--CERTs--Repository.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/Organize-CERTs-Repository.ps1) | Organizes and standardizes certificate repository contents to improve certificate storage hygiene and administration.                    |
| [![Purge-ExpiredInstalledCertificates-Tool.ps1](https://img.shields.io/badge/Purge--ExpiredInstalledCertificates--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/Purge-ExpiredInstalledCertificates-Tool.ps1) | Identifies and removes expired certificates installed in Windows certificate stores through controlled administrative remediation.       |
| [![Purge-ExpiredInstalledCertificates-viaGPO.ps1](https://img.shields.io/badge/Purge--ExpiredInstalledCertificates--viaGPO.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ADCS-Management-Tools/Purge-ExpiredInstalledCertificates-viaGPO.ps1) | Automates expired installed-certificate cleanup across managed Windows systems through Group Policy deployment.                          |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

1. Run scripts using **Run with PowerShell** or from an approved PowerShell console (elevate only when required)
2. Provide the required parameters or interact via the GUI (script-dependent)
3. Review the generated outputs

### 📂 Logs and Reports Locations

| Path                       | Purpose                                                                    |
| -------------------------- | -------------------------------------------------------------------------- |
| `C:\Scripts-LOGS\`         | Certificate lifecycle, cleanup, GPO remediation, and security tooling logs |
| `C:\Logs-TEMP\`            | General-purpose, transient, and legacy script outputs                      |
| `%USERPROFILE%\Documents\` | CSV and exported reports for compliance, auditing, and PKI workflows       |

---

<a name="complementary-files"></a>

## 📄 Complementary Files

* Certificate repository content — Source and managed certificate files used by repository maintenance operations
* PKI lifecycle reports — Certificate lifecycle, revocation, CA maintenance, and governance outputs
* Certificate cleanup logs — Operational and audit records generated during remediation workflows

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

* 🔁 Automate recurring certificate hygiene and lifecycle operations using Task Scheduler or GPOs
* 🗂️ Centralize PKI and certificate-management logs to a network share or SIEM pipeline
* 🧩 Customize retention policies, certificate repositories, and remediation scope to match enterprise PKI design

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
