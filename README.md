<div align="center">

# Windows-SysAdmin-ProSuite — v2.0.2

### Enterprise Windows Administration · Identity & Access Management · Security Automation

**Active Directory · AD CS / PKI · Group Policy · WSUS · ITSM · Blue Team · DFIR**

[![NuGet](https://img.shields.io/badge/NuGet-2.0.2-004880?style=for-the-badge&logo=nuget&logoColor=white&labelColor=003052)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/pkgs/nuget/sysadmin-prosuite) [![License](https://img.shields.io/badge/License-MIT-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt) ![PowerShell](https://img.shields.io/badge/PowerShell-5.1%20%7C%207.x-3975C6?style=for-the-badge&logo=powershell&logoColor=white&labelColor=224D87) ![Windows](https://img.shields.io/badge/Windows-Server%20%7C%2010%20%7C%2011-0078D4?style=for-the-badge&logo=windows&logoColor=white&labelColor=005A9E) [![CI](https://img.shields.io/badge/CI-GitHub%20Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white&labelColor=1558A6)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions) [![Code Scanning](https://img.shields.io/badge/Code%20Scanning-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/security/code-scanning) [![Releases](https://img.shields.io/badge/Releases-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases) [![Source ZIP](https://img.shields.io/badge/Source%20ZIP-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/archive/refs/heads/main.zip) [![Wiki](https://img.shields.io/badge/Wiki-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/wiki) [![Changelog](https://img.shields.io/badge/Changelog-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CHANGELOG.md) [![Security](https://img.shields.io/badge/Security-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/security) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Zenodo DOI](https://img.shields.io/badge/Zenodo%20DOI-1.8.8%20citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://doi.org/10.5281/zenodo.18487320)

**Current NuGet distribution:** 2.0.2 · **Archived research citation:** 1.8.8 · **Component ZIP releases:** commit-specific tags

</div>

**Explore the suite:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started) [![Who This Is For](https://img.shields.io/badge/Who%20This%20Is%20For-3978AD?style=flat-square)](#audience) [![Modules](https://img.shields.io/badge/Modules-3978AD?style=flat-square)](#modules) [![Distribution](https://img.shields.io/badge/Distribution-3978AD?style=flat-square)](#distribution) [![Engineering](https://img.shields.io/badge/Engineering-3978AD?style=flat-square)](#engineering) [![Quality](https://img.shields.io/badge/Quality-3978AD?style=flat-square)](#quality) [![Languages](https://img.shields.io/badge/Languages-3978AD?style=flat-square)](#languages) [![Research](https://img.shields.io/badge/Research-3978AD?style=flat-square)](#research) [![Author](https://img.shields.io/badge/Author-3978AD?style=flat-square)](#author) [![Contribute](https://img.shields.io/badge/Contribute-3978AD?style=flat-square)](#contribute) [![Support](https://img.shields.io/badge/Support-3978AD?style=flat-square)](#support)

---

<a name="overview"></a>

## 🧭 Overview

**Windows-SysAdmin-ProSuite** is an enterprise-grade, research-aligned automation platform for **Windows Server, Windows 10/11, Active Directory, Identity and Access Management, enterprise PKI, WSUS, Group Policy, ITSM, Blue Team, and DFIR operations** — authored and maintained by **Luiz Hamilton Silva**.

[![Maintainer](https://img.shields.io/badge/Maintainer-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy)

Built around production-oriented **PowerShell and VBScript automation**, reusable administrative frameworks, structured logging, deterministic packaging, and GitHub Actions-based release engineering, the suite addresses seven core operational pillars:

| Pillar | Scope |
|--------|-------|
| 🔐 Identity & Access Management | Active Directory lifecycle · LDAP/SSO · IAM · credential hygiene |
| 🔏 Enterprise PKI & Certificate Services | AD CS · CA administration · certificate lifecycle · repository management |
| 🖥️ ITSM-Aligned Provisioning | Windows workstation lifecycle automation · planned server lifecycle design |
| 🛡️ Cybersecurity & Hardening | Group Policy · security baselines · configuration control · drift remediation |
| 🔬 Digital Forensics & DFIR | EVTX analysis · event correlation · evidence collection · incident response |
| 🔄 Update & Infrastructure Management | WSUS · SUSDB · DNS · DHCP · network services · infrastructure administration |
| 📋 Operational Auditability | Structured `.log` output · `.csv` reporting · validation · traceable execution |

> Tooling is engineered around **runtime safety, explicit administrative intent, deterministic logging, operational traceability, PowerShell 5.1 compatibility, and controlled change management**.

---

<a name="getting-started"></a>

## 🚀 Getting Started

### 1. Choose a distribution

[![Browse Releases](https://img.shields.io/badge/Browse%20Releases-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases) [![View Source](https://img.shields.io/badge/View%20Source-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main) [![Hub Launcher](https://img.shields.io/badge/Hub%20Launcher-3975C6?style=for-the-badge&logo=powershell&logoColor=white&labelColor=224D87)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/App.ps1)

- **NuGet distribution:** the published `sysadmin-prosuite` package is version **2.0.2**. It is a content/tools package; inspect the package contents and module prerequisites before running scripts.
- **Full suite (ZIP):** use the `All-Repository-Files` distribution for an integrated repository snapshot.
- **Individual tools:** select the appropriate component release or open the corresponding folder in the module catalog.
- **Documentation only:** use `READMEs-Files-Package` for the collected module documentation.

Release tags are component-specific. Select the required package on the Releases page rather than assuming the most recent tag contains the full suite. The NuGet registry is the authoritative source for published package versions.

[![NuGet 2.0.2](https://img.shields.io/badge/NuGet%202.0.2-004880?style=for-the-badge&logo=nuget&logoColor=white&labelColor=003052)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/pkgs/nuget/sysadmin-prosuite) [![Publication CI](https://img.shields.io/badge/Publication%20CI-2088FF?style=for-the-badge&logo=githubactions&logoColor=white&labelColor=1558A6)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53236389656) [![Release Readiness](https://img.shields.io/badge/Release%20Readiness-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/RELEASE-READINESS.md) [![Wiki](https://img.shields.io/badge/Wiki-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/wiki)

### 2. Verify prerequisites and artifact integrity

| Requirement | Guidance |
| --- | --- |
| Windows platform | Use a supported Windows Server or Windows 10/11 environment appropriate to the selected tool. Verify vendor lifecycle and patch status. |
| PowerShell | Windows PowerShell 5.1 is the compatibility baseline; use PowerShell 7.x only where supported by the component. |
| Dependencies | Review each module's documentation. AD, DNS, DHCP, GPO, AD CS and WSUS workflows may require role-specific tools, RSAT, APIs or database access. |
| Permissions | Use the least privilege required for the particular operation; elevate only when necessary. |
| Operational readiness | Review execution scope and prerequisites, validate backups or rollback plans where appropriate, and test in a non-production environment. |

Download the matching SHA256 manifest for a release ZIP and compare the published digest with the calculated digest before extracting or executing its contents.

```powershell
Get-FileHash -LiteralPath '.\All-Repository-Files.zip' -Algorithm SHA256
```

The filename above is an example; substitute the actual downloaded package name. A matching hash verifies artifact integrity against the published manifest, not publisher identity on its own.

### 3. Explore the source and launch the Hub if needed

To obtain the repository source using Git:

```powershell
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
Set-Location Windows-SysAdmin-ProSuite
$PSVersionTable.PSVersion
```

Review the relevant module documentation, script, configuration and execution requirements before use. The Windows Forms launcher is available in `ProSuite-Hub/App.ps1`; it expects its adjacent Core scripts, manifest and settings. Keep the repository directory structure intact.

[![Hub App](https://img.shields.io/badge/Hub%20App-3975C6?style=for-the-badge&logo=powershell&logoColor=white&labelColor=224D87)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/App.ps1) [![Hub Manifest](https://img.shields.io/badge/Hub%20Manifest-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Manifest.json) [![Hub Settings](https://img.shields.io/badge/Hub%20Settings-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Settings.json) [![Hub README](https://img.shields.io/badge/Hub%20README-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/README.md)

> [!IMPORTANT]
> This suite includes privileged infrastructure automation. Do not bypass execution policy, disable security controls, or run every script with elevated privileges. Use assessment, dry-run or confirmation support where the selected tool provides it, and validate outcomes after any state-changing operation.

---

<a name="audience"></a>

## 🎯 Who This Is For

This repository is not intended as a collection of isolated demonstrations or disposable scripts. It is a cohesive automation and administration suite designed for production-oriented use across:

| Environment | Primary Use Case |
|---|---|
| 🏛️ Public sector & judicial institutions | Compliance-driven administration · standardized provisioning · operational audit trails |
| 🏢 Enterprise & hybrid infrastructures | Active Directory · PKI · WSUS · DNS · DHCP · GPO · Windows Server administration |
| 🔐 IAM & identity engineering | AD lifecycle · LDAP/SSO integration · access governance · credential hygiene |
| 🔏 PKI & certificate services | AD CS · Certificate Authority administration · certificate lifecycle and repository management |
| 🛡️ Blue Team / DFIR operations | Threat hunting · EVTX analysis · incident response · forensic collection |
| 📋 Governance, risk & compliance teams | GPO enforcement · configuration control · ITSM-aligned change management |
| 🎓 Academic & research environments | Citeable automation and security tooling supported by documented research |

---

<a name="modules"></a>

## 📦 Suite Modules

Ten canonical modules — collectively organized through a common engineering, documentation, and release model. The ITSM server module is currently documentation-only; some integration examples require implementation work before deployment. Select any module badge to open its exact repository folder.

> The repository release architecture manages **12 distribution packages**: the 10 module distributions below (including the documentation-only server module) plus the aggregate `All-Repository-Files` and `READMEs-Files-Package` distributions.

| Module | Purpose | Key Capabilities |
|--------|---------|------------------|
| [![ADCS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ADCS-Management-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ADCS-Management-Tools) | Enterprise **Active Directory Certificate Services and PKI administration**. | AD CS · CA maintenance · certificate lifecycle · repository management · certificate hygiene |
| [![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations) | Cross-platform **Active Directory LDAP / SSO integration patterns** for applications and services. | PHP · .NET · Flask · Node.js · Spring Boot · secure bind · environment-based configuration |
| [![BlueTeam-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/BlueTeam-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools) | Defensive security and **digital forensics / incident response** tooling. | DFIR collection · EVTX analysis · event correlation · credential auditing · threat hunting |
| [![Core-ScriptLibrary](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/Core-ScriptLibrary.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/Core-ScriptLibrary) | Shared **modular PowerShell framework and release foundation**. | Reusable helpers · structured logging · common execution patterns · NuGet · SHA256 automation |
| [![GroupPolicyObjects-Templates](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/GroupPolicyObjects-Templates.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates) | Reusable **Group Policy Object templates** for Active Directory governance. | Security baselines · configuration policies · forest/domain templates · GPO export/import · lifecycle management |
| [![ITSM-Templates-SVR](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-SVR.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-SVR) | **Windows Server provisioning, standardization, hardening, and ITSM lifecycle design** (documentation-only in the current checkout). | Planned server baselines · provisioning · role configuration · validation · maintenance · compliance |
| [![ITSM-Templates-WKS](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-WKS.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS) | **Windows 10/11 workstation lifecycle automation** aligned with ITSM practices. | Pre/post-join automation · workstation baselines · profile and printer standardization · compliance hardening |
| [![ProSuite-Hub](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ProSuite-Hub.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ProSuite-Hub) | Unified **GUI launcher and module orchestration layer** for the suite. | Centralized tool discovery · menu-driven operation · module orchestration · single administrative entry point |
| [![SysAdmin-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/SysAdmin-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools) | Comprehensive PowerShell toolset for **Windows systems and infrastructure administration**. | AD & OU lifecycle · DNS · DHCP · network services · system configuration · deployment · administrative automation |
| [![WSUS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/WSUS-Management-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/WSUS-Management-Tools) | Dedicated **Windows Server Update Services and SUSDB administration** toolkit. | WSUS inventory · configuration auditing · cleanup · Admin API validation · WID/SQL · SUSDB reindexing |

### Blue Team component architecture

The four peer folders below are part of `BlueTeam-Tools`, not additional standalone release identities.

| Component | Operational Scope |
| --- | --- |
| [![Endpoint-Protection](https://img.shields.io/badge/Endpoint--Protection-315A8A?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/Endpoint-Protection/README.md) | Endpoint security and containment; pending operational validation. |
| [![EventLogMonitoring](https://img.shields.io/badge/EventLogMonitoring-315A8A?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/README.md) | Windows event-log monitoring, security audit visibility, and event analysis. |
| [![IncidentResponse](https://img.shields.io/badge/IncidentResponse-315A8A?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/README.md) | Incident triage, investigation, collection, and response support. |
| [![Integrated-Forensic-Toolset](https://img.shields.io/badge/Integrated--Forensic--Toolset-315A8A?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/Integrated-Forensic-Toolset/README.md) | Integrated forensic collection, examination, and evidence-oriented workflows. |

---

<a name="distribution"></a>

## 📦 Distribution Architecture

The GitHub Actions release pipeline manages **12 canonical distribution packages** using synchronized CHANGELOG headings, managed tag prefixes, release matrices, ZIP archives, SHA256 manifests, and GitHub Releases. The catalog below describes the scope of each distribution and links to its published ZIP archives and SHA256 manifests.

| Distribution Package | Classification | Package Contents & Purpose | Release Assets |
| --- | --- | --- | --- |
| `ADCS-Management-Tools` | Functional module | AD CS, CA maintenance, certificate lifecycle, and PKI repository administration. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ADCS-Management-Tools) |
| `AD-SSO-Integrations` | Functional module | LDAP/SSO integration examples for PHP, .NET, Flask, Node.js, and Spring Boot. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) |
| `All-Repository-Files` | Aggregate repository distribution | Integrated snapshot of the six top-level suite directories, their nested modules, and selected root metadata. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=All-Repository-Files) |
| `BlueTeam-Tools` | Functional module | Defensive security, event-log analysis, forensic collection, and incident response. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools) |
| `Core-ScriptLibrary` | Functional module | Reusable PowerShell scaffolding, shared helpers, and packaging automation. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=Core-ScriptLibrary) |
| `GPO-Templates` | Functional module | Group Policy templates, security baselines, and centralized configuration governance. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=GPO-Templates) |
| `ITSM-Templates-SVR` | Documentation-only module | Documentation-only server provisioning, standardization and hardening design. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ITSM-Templates-SVR) |
| `ITSM-Templates-WKS` | Functional module | Windows 10/11 workstation provisioning, standardization, and lifecycle management. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ITSM-Templates-WKS) |
| `ProSuite-Hub` | Functional module | Windows Forms launcher, tool discovery, and orchestration components. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ProSuite-Hub) |
| `READMEs-Files-Package` | Aggregate documentation distribution | Collected root, module, and subordinate README documentation for offline reference. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=READMEs-Files-Package) |
| `SysAdmin-Tools` | Functional module | Windows administration, AD, infrastructure, network services, and automation. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=SysAdmin-Tools) |
| `WSUS-Management-Tools` | Functional module | WSUS inventory, auditing, cleanup, and SUSDB maintenance. | [![ZIP / SHA256](https://img.shields.io/badge/ZIP%20%2F%20SHA256-D87900?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=WSUS-Management-Tools) |

The module badges use the exact repository directory names. The distribution identifiers `AD-SSO-Integrations` and `GPO-Templates` correspond to the directories `ActiveDirectory-SSO-Integrations` and `GroupPolicyObjects-Templates`, respectively; release package names are intentionally unchanged.

Nested components under `SysAdmin-Tools` retain dedicated release identities while participating in parent and repository-wide distributions. Changes to applicable nested components therefore propagate to their standalone package, `SysAdmin-Tools`, and `All-Repository-Files`. The three Blue Team peer components are included in `BlueTeam-Tools` and the aggregate distributions.

The scheduled and applicable pull-request ZIP workflows build and verify candidate archives and SHA-256 manifests. An explicit main-branch dispatch can publish verified **preview releases**. After all 12 replacement prereleases and 24 published assets are verified, superseded related releases (including legacy package aliases) are removed. Git tags, drafts, unrelated releases and the archived v1.8.8 citation remain intact; failed or incomplete publication does not retire older releases. No existing tag is overwritten. Release notes identify the source commit, package scope, and readiness. The ITSM server module remains **documentation-only**.

### NuGet distribution

**sysadmin-prosuite 2.0.2** was published to GitHub Packages on 2 January 2027 (UTC), with the previous 1.8.8 retained. The aggregate content/tools package includes the six top-level module directories, root metadata, and an explicit documentation catalog, including the three Blue Team component READMEs. It declares no separate NuGet package dependencies; the embedded SSO sample retains its independently versioned .NET dependency. The workflow verifies package identity, contents, and SHA-256 integrity before authenticated publication using the .NET client with TLS verification enabled. Stable publication requires documented operational acceptance; the historical Zenodo citation remains unchanged.

[![GitHub Packages](https://img.shields.io/badge/GitHub%20Packages-2.0.2-004880?style=for-the-badge&logo=nuget&logoColor=white&labelColor=003052)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/pkgs/nuget/sysadmin-prosuite) [![Verified Publish Run](https://img.shields.io/badge/Verified%20Publish%20Run-238636?style=for-the-badge&logo=githubactions&logoColor=white&labelColor=1558A6)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53236389656) [![Release Readiness](https://img.shields.io/badge/Release%20Readiness-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/RELEASE-READINESS.md) [![ZIP Release Workflow](https://img.shields.io/badge/ZIP%20Release%20Workflow-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/workflows/make-update-github-releases.yml) [![NuGet Workflow](https://img.shields.io/badge/NuGet%20Workflow-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/workflows/publish-nuget-package-to-github.yml) [![NuGet Manifest](https://img.shields.io/badge/NuGet%20Manifest-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/sysadmin-prosuite.nuspec)

---

<a name="engineering"></a>

## 🏗️ Engineering Principles

The suite follows a common engineering and operational-safety contract:

| Engineering Principle | Implementation & Operational Safeguards | Expected Outcome |
| --- | --- | --- |
| **PowerShell 5.1 first** | Target Windows PowerShell 5.1 as the primary runtime; validate PowerShell 7.x compatibility where applicable and document component-specific dependencies. | Predictable compatibility across supported Windows environments. |
| **Explicit administrative intent** | Require controlled execution for potentially disruptive operations. Use appropriate confirmation, dry-run, `-WhatIf`, or equivalent safeguards where supported. | Reduced risk of unintended infrastructure changes. |
| **Validation-first execution** | Validate prerequisites, dependencies, permissions, targets, and operational state before applicable changes; surface unmet requirements to the operator. | Earlier detection of misconfiguration and safer execution. |
| **Idempotent behavior where practical** | Evaluate existing state and avoid unnecessary changes; design repeated execution to converge toward the intended configuration where practical. | Repeatable automation with reduced configuration drift. |
| **Structured logging and reporting** | Record significant operations and results in traceable `.log`, `.csv`, or equivalent structured output where applicable; exclude secrets and sensitive material. | Actionable audit trails, operational visibility, and troubleshooting evidence. |
| **No silent failures** | Surface actionable errors, warnings, and validation results; distinguish failed, skipped, and completed operations where applicable. | Faster diagnosis and improved accountability for execution outcomes. |
| **Credential hygiene by design** | Externalize production secrets and credentials rather than embedding them in source code; avoid secret exposure in logs and generated reports. | Reduced credential-exposure and source-code leakage risk. |
| **Least-privilege administration** | Constrain privileged operations to the permissions and scope required for the task; elevate only when necessary. | Reduced administrative attack surface and tighter authorization boundaries. |
| **Post-change verification** | Validate the resulting state after applicable administrative operations, compare against the intended outcome, and report any discrepancies. | Evidence-based confirmation of changes and improved remediation readiness. |
| **ITSM-aligned change management** | Organize provisioning, maintenance, remediation, and lifecycle workflows around repeatability, controlled execution, documentation, and auditability. | Consistent, supportable operational processes and change records. |
| **Deterministic release engineering** | Preserve canonical package and release identities; create ZIP archives and SHA256 integrity manifests through the managed release automation with component-specific metadata. | Reproducible distribution structure, integrity checks, and traceable release delivery. |

> Repository quality and security controls are continuously evaluated through **PowerShell syntax parsing, PSScriptAnalyzer, SARIF reporting, Gitleaks, VBScript syntax validation, formatting controls, and GitHub Actions CI**, with findings feeding controlled remediation and engineering cycles.

---

<a name="quality"></a>

## 🔍 Quality Assurance & Static Analysis

| Tool | Role |
|------|------|
| [![PSScriptAnalyzer](https://img.shields.io/badge/PSScriptAnalyzer-ON-3975C6?style=flat-square&logo=powershell&logoColor=white)](https://github.com/PowerShell/PSScriptAnalyzer) | PowerShell syntax parsing, rule analysis, and engineering-quality findings |
| [![Gitleaks](https://img.shields.io/badge/Gitleaks-ON-red?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/gitleaks/gitleaks) | Secret scanning and credential-exposure detection |
| [![Prettier](https://img.shields.io/badge/Prettier-ON-D65D9E?style=flat-square&logo=prettier&logoColor=white)](https://prettier.io) | Markdown and supported web-asset formatting consistency |
| [![EditorConfig](https://img.shields.io/badge/EditorConfig-ON-E0A526?style=flat-square&logo=editorconfig&logoColor=white)](https://editorconfig.org) | Cross-editor formatting and whitespace standardization |
| [![NuGet](https://img.shields.io/badge/NuGet-Packaging-004880?style=flat-square&logo=nuget&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions) | Package creation and publication support |
| [![SHA256](https://img.shields.io/badge/SHA256-Integrity-2E8B57?style=flat-square&logo=securityscorecard&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases) | Release artifact integrity verification |
| [![SARIF](https://img.shields.io/badge/SARIF-Static%20Analysis-24292F?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/security/code-scanning) | PowerShell findings uploaded to GitHub code scanning via the SARIF upload action |
| [![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-CI%2FCD-2088FF?style=flat-square&logo=githubactions&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions) | Automated validation, CHANGELOG maintenance, packaging, and release orchestration |
| [![VBScript Validator](https://img.shields.io/badge/VBScript%20Validator-3978AD?style=flat-square&logo=githubactions&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/workflows/vbscript-syntax-validation.yml) | VBScript syntax validation and report generation |

> Quality check completion is not a guarantee of zero findings. PowerShell files rejected by the syntax parser are reported separately from files analyzed by PSScriptAnalyzer. Review the generated reports and code-scanning findings before treating scripts as production-ready.

### Root configuration & governance

| Configuration Area | Repository Files | Purpose |
| --- | --- | --- |
| Source control and development | [![.gitignore](https://img.shields.io/badge/.gitignore-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.gitignore) [![.gitattributes](https://img.shields.io/badge/.gitattributes-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.gitattributes) [![.editorconfig](https://img.shields.io/badge/.editorconfig-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.editorconfig) | Source hygiene, line endings, encoding, and editor consistency. |
| Context and package exclusions | [![.dockerignore](https://img.shields.io/badge/.dockerignore-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.dockerignore) [![.npmignore](https://img.shields.io/badge/.npmignore-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.npmignore) | Exclude generated outputs and local private material from applicable contexts. |
| Formatting and tooling | [![.prettierrc](https://img.shields.io/badge/.prettierrc-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.prettierrc) [![.prettierignore](https://img.shields.io/badge/.prettierignore-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.prettierignore) [![package.json](https://img.shields.io/badge/package.json-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/package.json) [![package-lock.json](https://img.shields.io/badge/package--lock.json-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/package-lock.json) | Pinned Prettier dependency and reproducible root tooling; use Node.js 24 LTS to match CI. |
| Static analysis and secrets | [![.psscriptanalyzer.psd1](https://img.shields.io/badge/.psscriptanalyzer.psd1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.psscriptanalyzer.psd1) [![.psscriptanalyzer.json](https://img.shields.io/badge/.psscriptanalyzer.json-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.psscriptanalyzer.json) [![.gitleaks.toml](https://img.shields.io/badge/.gitleaks.toml-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.gitleaks.toml) | PowerShell analysis rule settings and default secret-scanning policy. |
| Package, citation, and licensing | [![sysadmin-prosuite.nuspec](https://img.shields.io/badge/sysadmin--prosuite.nuspec-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/sysadmin-prosuite.nuspec) [![CITATION.cff](https://img.shields.io/badge/CITATION.cff-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff) [![LICENSE.txt](https://img.shields.io/badge/LICENSE.txt-3DA639?style=flat-square&logo=open-source-initiative&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt) [![CHANGELOG.md](https://img.shields.io/badge/CHANGELOG.md-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CHANGELOG.md) | Distribution metadata, research attribution, licensing, and managed release history. |

For local repository formatting, install the root development dependency with `npm ci` and run `npm run format:check` using Node.js 24 LTS. This requirement applies only to root developer tooling; the Windows scripts and individual integration examples retain their documented runtimes.

---

<a name="languages"></a>

## 🌐 Language Composition

The repository is predominantly PowerShell, with supporting technologies used where required by integration, legacy administration, reporting, and database-maintenance scenarios.

| Language / Technology | Primary Use |
|-----------------------|-------------|
| PowerShell | Windows administration · IAM · AD CS · WSUS · DFIR · ITSM · automation |
| VBScript | Legacy Windows and workstation automation |
| T-SQL / SQL | WSUS SUSDB maintenance and database operations |
| HTML / Web assets | GUI components, documentation, and report presentation |
| PHP | LDAP / SSO integration examples |
| .NET | Active Directory and SSO integration examples |
| Python / Flask | Cross-platform LDAP / SSO integration examples |
| Node.js | Cross-platform LDAP / SSO integration examples |
| Java / Spring Boot | Enterprise LDAP / SSO integration examples |

> Exact language percentages may change as the repository evolves; GitHub's repository language statistics remain the authoritative current measurement.

---

<a name="research"></a>

## 📚 Research Foundation & Citation

[![DOI](https://img.shields.io/badge/DOI-10.5281%2Fzenodo.18487320-1682D4?style=for-the-badge&logo=zenodo&labelColor=115A91&logoColor=white)](https://doi.org/10.5281/zenodo.18487320) [![CITATION.cff](https://img.shields.io/badge/CITATION.cff-Available-informational?style=for-the-badge&labelColor=244E74)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff) [![ORCID](https://img.shields.io/badge/ORCID-0000--0003--3705--7468-A6CE39?style=for-the-badge&logo=orcid&labelColor=6C9A20&logoColor=white)](https://orcid.org/0000-0003-3705-7468)

**Windows-SysAdmin-ProSuite** combines production-oriented Windows systems engineering with research-informed practices in **cybersecurity, Identity and Access Management (IAM), Active Directory, enterprise PKI, Group Policy, WSUS, Digital Forensics & Incident Response (DFIR), and IT governance**.

The project is structured to support **academic, technical, institutional, professional, and policy-oriented citation**, providing persistent research identifiers through **Zenodo DOI**, structured citation metadata through **`CITATION.cff`**, and author attribution through **ORCID**.

### Software Citation

**APA:**

> Roberto da Silva, L. H. (2026). *Windows-SysAdmin-ProSuite* (Version 1.8.8) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.18487320

**Repository DOI:** `10.5281/zenodo.18487320`  
**Archived citation version:** `1.8.8` (not the current NuGet package version)  
**License:** MIT  
**Citation metadata:** [![CITATION.cff](https://img.shields.io/badge/CITATION.cff-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

### 🔬 Peer-Reviewed Research

**2025**

[![DOI](https://img.shields.io/badge/DOI-10.69849%2Frevistaft%2Fth102502121360-1678A5?style=for-the-badge&logo=crossref&labelColor=105270&logoColor=white)](https://doi.org/10.69849/revistaft/th102502121360) [![ISSN](https://img.shields.io/badge/ISSN-1678--0817-008C95?style=for-the-badge&logo=readthedocs&labelColor=005F73&logoColor=white)](https://doi.org/10.69849/revistaft/th102502121360) [![Qualis](https://img.shields.io/badge/Qualis-B2-008C95?style=for-the-badge&logo=academia&logoColor=white&labelColor=005F73)](https://doi.org/10.69849/revistaft/th102502121360)

**Roberto da Silva, Luiz Hamilton**  
**_"SQL Syntax Models for Building Parsers to Query Event Logs in EVTX Format"_**  
*Revista FT — Computer Science*, Vol. 29, Issue 142, January 2025  
ISSN: **1678-0817** · Qualis: **B2**  
DOI: **10.69849/revistaft/th102502121360**

> Presents a structured SQL-oriented methodology for querying and parsing **Windows Event Log (EVTX)** data, supporting security auditing, incident investigation, event correlation, authentication analysis, and Active Directory traceability.

### 🎓 Master's Research

**2017 — Federal University of Pernambuco (UFPE)**

[![UFPE Repository](https://img.shields.io/badge/UFPE-Academic%20Repository-008C95?style=for-the-badge&logo=academia&labelColor=005F73&logoColor=white)](https://repositorio.ufpe.br/handle/123456789/27515) [![Institution](https://img.shields.io/badge/Institution-UFPE-008C95?style=for-the-badge&logo=academia&labelColor=005F73&logoColor=white)](https://repositorio.ufpe.br/handle/123456789/27515) [![Field](https://img.shields.io/badge/Field-Computer%20Science-008C95?style=for-the-badge&logo=academia&logoColor=white&labelColor=005F73)](https://repositorio.ufpe.br/handle/123456789/27515)

**Roberto da Silva, Luiz Hamilton**  
**_"Event Logs: Applying a Log Analysis Model for Auditing Event Record Registration"_**  
Federal University of Pernambuco (UFPE), 2017  
Master's Thesis · **Computer Science**  
Keywords: **Log Auditing · Digital Forensics · Event Logs · Security Monitoring**

> Defines a structured methodology for event-log auditing and digital forensic analysis, applying Syslog principles and PowerShell-driven workflows to security-event examination, forensic readiness, operational monitoring, and governance.

### 📘 Selected Books

**2024**

[![DOI](https://img.shields.io/badge/DOI-10.54466%2Fsorianed.978--65--5453--366--9-1678A5?style=for-the-badge&logo=crossref&labelColor=105270&logoColor=white)](https://doi.org/10.54466/sorianed.978-65-5453-366-9) [![Print ISBN](https://img.shields.io/badge/Print%20ISBN-978--65--5453--346--1-526B87?style=for-the-badge&logo=bookstack&labelColor=34475F&logoColor=white)](https://www.magazineluiza.com.br/log-de-eventos-aplicacao-de-um-modelo-de-analise-de-logs-para-auditoria-de-registro-de-eventos-editora-sorian/p/ek6e33k93h/li/adml/?seller_id=sorianeditorial) [![eBook ISBN](https://img.shields.io/badge/eBook%20ISBN-978--65--5453--366--9-526B87?style=for-the-badge&logo=bookstack&labelColor=34475F&logoColor=white)](https://www.magazineluiza.com.br/log-de-eventos-aplicacao-de-um-modelo-de-analise-de-logs-para-auditoria-de-registro-de-eventos-editora-sorian/p/ek6e33k93h/li/adml/?seller_id=sorianeditorial)

**Roberto da Silva, Luiz Hamilton**  
**_Event Logs: Applying a Log Analysis Model for Auditing Event Record Registration_**  
Sorian, 1st ed., 2024  
Print ISBN: **978-65-5453-346-1** · eBook ISBN: **978-65-5453-366-9**  
DOI: **10.54466/sorianed.978-65-5453-366-9**

> A practitioner-focused scholarly work on **Windows Event Log auditing, forensic readiness, security-event analysis, and vulnerability identification**, connecting research methodology with PowerShell-enabled operational workflows.

**2009**

[![DOI](https://img.shields.io/badge/DOI-10.54236%2Fedcimo.001-1678A5?style=for-the-badge&logo=crossref&labelColor=105270&logoColor=white)](https://doi.org/10.54236/edcimo.001) [![ISBN](https://img.shields.io/badge/ISBN-978--85--7393--835--7-526B87?style=for-the-badge&logo=bookstack&labelColor=34475F&logoColor=white)](https://www.worldcat.org/isbn/9788573938357)

**Roberto da Silva, Luiz Hamilton**  
**_Computer Networking Technology: Using GPOs to Secure Corporate Domains_**  
Ciência Moderna, 1st ed., 2009  
ISBN: **978-85-7393-835-7**  
DOI: **10.54236/edcimo.001**

> Focused on the application of **Group Policy Objects (GPOs)** to secure and standardize Windows domain environments through centralized policy enforcement, Active Directory administration, security baselines, configuration governance, and domain-level hardening.

---

<a name="author"></a>

## 👤 Author & Stewardship

**Luiz Hamilton Silva** — `@brazilianscriptguy`

**Identity & Access Management · Active Directory · Windows Server Architecture · Enterprise PKI · PowerShell Automation · Windows Security · Digital Forensics & Incident Response**

[![GitHub](https://img.shields.io/badge/GitHub-@brazilianscriptguy-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy) [![LinkedIn](https://img.shields.io/badge/LinkedIn-in%2Fbrazilianscriptguy-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white&labelColor=004182)](https://www.linkedin.com/in/brazilianscriptguy/) [![ORCID](https://img.shields.io/badge/ORCID-0000--0003--3705--7468-A6CE39?style=for-the-badge&logo=orcid&labelColor=6C9A20&logoColor=white)](https://orcid.org/0000-0003-3705-7468) [![YouTube](https://img.shields.io/badge/YouTube-@brazilianscriptguy-FF0033?style=for-the-badge&logo=youtube&logoColor=white&labelColor=CC0000)](https://www.youtube.com/@brazilianscriptguy) [![X](https://img.shields.io/badge/X-@brazscriptguy-14171A?style=for-the-badge&logo=x&logoColor=white&labelColor=000000)](https://x.com/brazscriptguy)

The project is maintained at the intersection of **enterprise Windows engineering, identity architecture, cybersecurity, infrastructure automation, PKI, DFIR, and applied research**.

Its engineering model emphasizes:

- **Production-oriented automation** for Windows Server and Windows 10/11 environments
- **Identity engineering** across Active Directory, LDAP, SSO, and IAM workflows
- **Enterprise PKI administration** through Active Directory Certificate Services and certificate lifecycle management
- **Infrastructure management** spanning Group Policy, DNS, DHCP, WSUS, SUSDB, and Windows services
- **Security engineering and DFIR** through event-log analysis, forensic readiness, security auditing, and incident-response tooling
- **Reproducibility and auditability** through structured logging, deterministic packaging, SHA256 integrity validation, and controlled release automation
- **Research-informed engineering** connecting academic methodology with operational systems administration and cybersecurity practice

> **Windows-SysAdmin-ProSuite** represents the convergence of operational Windows engineering, identity and security architecture, automation, and research — developed as a maintainable, auditable, reproducible, and citeable open-source platform.

---

<a name="contribute"></a>

## 🤝 Contributing & Reuse

Contributions are welcome. Review the contribution guidelines and code of conduct before submitting a pull request. The following practices preserve the project's engineering, licensing, security, and release-governance standards.

| Contribution / Reuse Area | Guidelines & Responsibilities | Resources |
| --- | --- | --- |
| **Pull requests** | Submit focused bug fixes, documentation improvements, security enhancements, automation changes, or new tools aligned with repository engineering principles. Include applicable validation and rationale. | [![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Pull Requests](https://img.shields.io/badge/Pull%20Requests-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/pulls) |
| **Bug reports & feature requests** | Use issue forms to describe reproducible problems or proposed changes. Include relevant versions, expected behavior and sanitized diagnostic information. | [![Open an Issue](https://img.shields.io/badge/Open%20an%20Issue-8957E5?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) |
| **Community conduct** | Review the code of conduct and maintain professional, respectful, and constructive collaboration. | [![Code of Conduct](https://img.shields.io/badge/Code%20of%20Conduct-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CODE_OF_CONDUCT.md) |
| **Attribution & reuse** | Reuse and derivative works must comply with the repository's MIT License terms, including retention of applicable copyright and permission notices. | [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=flat-square&logo=open-source-initiative&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt) |
| **Academic / institutional reuse** | Cite the repository DOI or use the structured citation metadata for research, reports, educational materials, and institutional documentation. | [![CITATION.cff](https://img.shields.io/badge/CITATION.cff-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff) [![Zenodo DOI](https://img.shields.io/badge/Zenodo%20DOI-1682D4?style=flat-square&logo=zenodo&logoColor=white)](https://doi.org/10.5281/zenodo.18487320) |
| **Security disclosures** | Follow the responsible-disclosure process in the security policy; do not open public issues for suspected vulnerabilities or share secrets or sensitive production data. | [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) |
| **Release governance** | Preserve canonical component names, CHANGELOG headings, and release metadata compatible with the automated 12-package architecture. Avoid uncoordinated renaming or packaging changes. | [![CHANGELOG](https://img.shields.io/badge/CHANGELOG-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CHANGELOG.md) [![Release Workflow](https://img.shields.io/badge/Release%20Workflow-2088FF?style=flat-square&logo=githubactions&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/workflows/make-update-github-releases.yml) |

---

<a name="support"></a>

## 📬 Contact & Support

[![Email](https://img.shields.io/badge/Email-luizhamilton.lhr%40gmail.com-D14836?style=for-the-badge&logo=gmail&labelColor=244E74&logoColor=white)](mailto:luizhamilton.lhr@gmail.com) [![Patreon](https://img.shields.io/badge/Patreon-Become%20a%20Patron-FF424D?style=for-the-badge&logo=patreon&labelColor=B72430&logoColor=white)](https://www.patreon.com/brazilianscriptguy) [![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-Support-E3B800?style=for-the-badge&logo=buymeacoffee&labelColor=916F00&logoColor=white)](https://buymeacoffee.com/brazilianscriptguy) [![Ko-fi](https://img.shields.io/badge/Ko--fi-Support-229BD1?style=for-the-badge&logo=kofi&labelColor=15668B&logoColor=white)](https://ko-fi.com/brazilianscriptguy) [![GoFundMe](https://img.shields.io/badge/GoFundMe-Donate-00A85C?style=for-the-badge&logo=gofundme&labelColor=006F3D&logoColor=white)](https://www.gofundme.com/f/brazilianscriptguy) [![WhatsApp](https://img.shields.io/badge/WhatsApp-PowerShellBR-25D366?style=for-the-badge&logo=whatsapp&logoColor=white&labelColor=128C7E)](https://whatsapp.com/channel/0029VaEgqC50G0XZV1k4Mb1c)

---

> *"Engineering secure, auditable, and scalable Windows automation for enterprise and public-sector environments — grounded in operational practice and research."*

© 2027 Luiz Hamilton Silva · MIT License

[![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt) [![CHANGELOG](https://img.shields.io/badge/CHANGELOG-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](CHANGELOG.md) [![CITATION](https://img.shields.io/badge/CITATION-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](CITATION.cff)

---

<!-- ATS-optimized keyword layer -->

**Core Expertise:** PowerShell automation · Windows PowerShell 5.1 · PowerShell 7 · Windows systems administration · Windows Server · Windows 10 · Windows 11 · Active Directory · Active Directory Domain Services · AD DS · Active Directory Certificate Services · AD CS · enterprise PKI · Public Key Infrastructure · Certificate Authority administration · CA maintenance · certificate lifecycle management · certificate repository management · certificate hygiene · Identity and Access Management · IAM · LDAP · LDAPS · Single Sign-On · SSO · authentication integration · Group Policy · Group Policy Objects · GPO · GPO lifecycle management · DNS · DHCP · Windows Server Update Services · WSUS · SUSDB · Windows Internal Database · WID · SQL Server · patch management · update infrastructure · WSUS maintenance · WSUS cleanup · SUSDB reindexing · network infrastructure administration · system configuration · software deployment · ITSM · workstation lifecycle management · server lifecycle management · security hardening · configuration baselines · configuration drift remediation · least privilege · credential hygiene · Blue Team · Digital Forensics and Incident Response · DFIR · incident response · Windows Event Log monitoring · EVTX analysis · event correlation · threat hunting · security auditing · compliance · governance · structured logging · operational traceability · validation-first automation · idempotent automation · PowerShell modular architecture · GUI administration · GitHub Actions · CI/CD · release automation · automated CHANGELOG management · Semantic Versioning · deterministic packaging · NuGet packaging · ZIP distribution · SHA256 integrity validation · PSScriptAnalyzer · SARIF · CodeQL · EditorConfig · Prettier · Gitleaks · secure DevOps · enterprise automation · Windows infrastructure automation · public-sector IT
