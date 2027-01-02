<div align="center">

# Core-ScriptLibrary

### Modular Automation · Reusable Components · Packaging Engine

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Release Assets](https://img.shields.io/badge/Release%20Assets-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=Core-ScriptLibrary)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Key Capabilities](https://img.shields.io/badge/Key%20Capabilities-3978AD?style=flat-square)](#key-capabilities) [![Repository Structure](https://img.shields.io/badge/Repository%20Structure-3978AD?style=flat-square)](#repository-structure) [![Requirements & Environment](https://img.shields.io/badge/Requirements%20%26%20Environment-3978AD?style=flat-square)](#requirements-environment) [![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started) [![Logging & Outputs](https://img.shields.io/badge/Logging%20%26%20Outputs-3978AD?style=flat-square)](#logging-outputs) [![Operational Best Practices](https://img.shields.io/badge/Operational%20Best%20Practices-3978AD?style=flat-square)](#operational-best-practices) [![Support & Community](https://img.shields.io/badge/Support%20%26%20Community-3978AD?style=flat-square)](#support-community) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Review generated scripts and packages before execution or publication. Apply least privilege and preserve secret handling, version metadata and reproducibility.

<a name="overview"></a>

## 🧭 Overview

The **Core Script Library** is a foundational component of the  
`Windows-SysAdmin-ProSuite/Core-ScriptLibrary/` directory.

It provides **enterprise-grade PowerShell building blocks** used across the entire repository, enabling:

- Reusable script scaffolding  
- GUI-driven administrative tools  
- Centralized logging and reporting  
- Automated NuGet packaging and publishing  

All components are designed with **determinism**, **auditability**, and **reuse** as first‑class principles.

---

<a name="key-capabilities"></a>

## 🌟 Key Capabilities

| Capability | Purpose |
| --- | --- |
| **Modular Architecture** | Reusable functions, helpers, and UI components |
| **GUI-Ready Templates** | Windows Forms–based execution models |
| **Structured Logging** | Deterministic `.log` generation |
| **Exportable Outputs** | `.csv` and `.txt` artifacts |
| **Packaging Engine** | Automated NuGet creation and publishing |

---

<a name="repository-structure"></a>

## 📁 Repository Structure

| Subfolder | Purpose |
| --- | --- |
| [![Modular-PS1-Scripts](https://img.shields.io/badge/Modular--PS1--Scripts-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/README.md) | PowerShell scaffolds for reusable automation, GUI menus, standardized headers, and centralized logging. |
| [![Nuget-Package-Publisher](https://img.shields.io/badge/Nuget--Package--Publisher-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Nuget-Package-Publisher/README.md) | End‑to‑end automation for building and publishing NuGet packages using PowerShell and GUI workflows. |

---

<a name="requirements-environment"></a>

## 🛠️ Requirements & Environment

### 1️⃣ PowerShell

```powershell
$PSVersionTable.PSVersion
```

- Minimum: **PowerShell 5.1**  
- Recommended: **PowerShell 7+**

---

### 2️⃣ Administrative Privileges

Administrator rights are required for:

- File system access  
- Service interaction  
- Package publishing  
- Registry and system configuration  

---

### 3️⃣ RSAT (Required for Modular-PS1-Scripts)

```powershell
Get-WindowsCapability -Name RSAT* -Online
```

RSAT is required when scripts interact with:

- Active Directory  
- DNS / DHCP  
- Group Policy Objects  

---

### 4️⃣ NuGet CLI (Nuget-Package-Publisher)

- Place `nuget.exe` in the script directory **or** ensure it is available in `PATH`.

```powershell
Test-Path (Join-Path $PSScriptRoot "nuget.exe")
```

---

### 5️⃣ GitHub Personal Access Token (PAT)

Required for publishing packages:

- Scope: `package:write`  
- Used by the NuGet publishing workflow  

---

### 6️⃣ Execution Policy (Verify Effective Policy)

```powershell
Get-ExecutionPolicy -List
```

---

<a name="getting-started"></a>

## 🚀 Getting Started

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
```

```bash
cd Windows-SysAdmin-ProSuite/Core-ScriptLibrary
```

### Recommended Workflow

1. Review the README of the target subfolder  
2. Customize templates or configuration files  
3. Execute the script:

```powershell
.\ScriptName.ps1
```

4. Review generated logs and artifacts  

---

<a name="logging-outputs"></a>

## 📝 Logging & Outputs

- **Logs**
  - `Modular-PS1-Scripts`: Local `.log` files
  - `Nuget-Package-Publisher`: `%LOCALAPPDATA%\NuGetPublisher\Logs`

- **Reports & Artifacts**
  - `.csv` exports
  - `.txt` execution summaries
  - `.nupkg` and `.snupkg` files

---

<a name="operational-best-practices"></a>

## 💡 Operational Best Practices

- 🔁 Schedule executions via **Task Scheduler**
- 📁 Centralize logs on shared storage for audits
- 🧪 Validate scripts in test environments first
- 🧾 Maintain standardized headers and metadata
- 📦 Automate package publishing via CI/CD

---

<a name="support-community"></a>

## 🤝 Support & Community

[![Suite Contact & Support](https://img.shields.io/badge/Suite%20Contact%20%26%20Support-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/README.md#support)

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
