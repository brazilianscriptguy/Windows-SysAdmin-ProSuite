<div align="center">

# Nuget-Package-Publisher

### Packaging Automation · Metadata Validation · GitHub Packages Delivery

[![Core-ScriptLibrary](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/Core-ScriptLibrary.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/Core-ScriptLibrary)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/Core-ScriptLibrary/Nuget-Package-Publisher) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=Core-ScriptLibrary) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure)
[![Script Description](https://img.shields.io/badge/Script%20Description-3978AD?style=flat-square)](#script-description)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Logging and Output](https://img.shields.io/badge/Logging%20and%20Output-3978AD?style=flat-square)](#logging-and-output)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Additional Assistance](https://img.shields.io/badge/Additional%20Assistance-3978AD?style=flat-square)](#additional-assistance)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Publish only reviewed artifacts to the intended package destination. Verify the manifest, package contents and build output; keep tokens in approved secret stores.

<a name="overview"></a>

## 🧭 Overview

The **NuGet Package Publisher Suite** includes a specialized PowerShell tool named **`Generate-NuGet-Package.ps1`** that automates the **creation**, **validation**, and **publication** of NuGet packages to **GitHub Packages**.

It provides a GUI-driven workflow plus reusable components that streamline publishing for Windows administrators and developers.

- 📦 **Package Automation** — Build and publish NuGet packages deterministically  
- 🎛️ **GUI Interface** — Configure metadata and execution parameters interactively  
- 🪵 **Detailed Logging** — Generates `.log` files for full traceability  
- 📊 **Artifact Reports** — Emits `NuGetReport_*.txt` summaries per publish run  

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

1. ⚙️ **PowerShell Version**  
   PowerShell **5.1+** is required:
   ```powershell
   $PSVersionTable.PSVersion
   ```

2. 🔑 **Administrator Privileges**  
   Recommended for filesystem and protected path operations.

3. 🔧 **NuGet CLI**  
   Download `nuget.exe` and place it in the folder or add it to `PATH`:
   ```powershell
   Test-Path (Join-Path $PSScriptRoot "nuget.exe")
   ```
   ![Download](https://img.shields.io/badge/Download-nuget.exe-004880?style=for-the-badge&logo=nuget&logoColor=white)

4. 🔐 **GitHub Personal Access Token (PAT)**  
   Must include **`package:write`** scope for GitHub Packages publishing.

5. 🔧 **Execution Policy (Verify Effective Policy)**  
   Enable script execution for the current session:
   ```powershell
   Get-ExecutionPolicy -List
   ```

---

<a name="folder-structure"></a>

## 📂 Folder Structure

> The current source folder contains `Generate-NuGet-Package.ps1` and `nuspec-generator.ps1`. Additional files shown below are optional/generated or operator-provided rather than necessarily present in the checkout.

Recommended layout under:  
`Windows-SysAdmin-ProSuite/Core-ScriptLibrary/Nuget-Package-Publisher/`

- `Generate-NuGet-Package.ps1` — Main script (GUI + logic)  
- `config.json` (optional) — Stores metadata like ID, version, description, and PAT  
- `artifacts/` — Stores `.nupkg` files and reports such as `NuGetReport_*.txt`  
- `%LOCALAPPDATA%\NuGetPublisher\Logs\` — Execution logs  
- `nuget.exe` (optional) — NuGet CLI binary placed in the root folder  

---

<a name="script-description"></a>

## 📄 Script Description

| Script Name | Description |
|------------|-------------|
| `Generate-NuGet-Package.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Nuget-Package-Publisher/Generate-NuGet-Package.ps1) | Automates NuGet packaging and publishing with GUI, config options, validation, reporting, and execution logging. |

---

<a name="getting-started"></a>

## 🚀 Getting Started

1. **Clone the Repository**
   ```bash
   git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
   ```

2. **Navigate to the Script Folder**
   ```bash
   cd Windows-SysAdmin-ProSuite/Core-ScriptLibrary/Nuget-Package-Publisher
   ```

3. **Install NuGet CLI**
   - Place `nuget.exe` in the folder **or** add it to `PATH`.

4. **Prepare Folder Structure**
   - Ensure `artifacts/` exists  
   - Ensure the log directory is writable

5. **Run the Script**
   ```powershell
   .\Generate-NuGet-Package.ps1
   ```

6. **Review Logs and Output**
   - Logs: `%LOCALAPPDATA%\NuGetPublisher\Logs\`
   - Artifacts: `artifacts\`

---

<a name="logging-and-output"></a>

## 📝 Logging and Output

- 📄 **Logs**
  ```text
  %LOCALAPPDATA%\NuGetPublisher\Logs
  ```

- 📊 **Reports**
  - `NuGetReport_*.txt` inside `artifacts\`

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- ⏱️ **Automate Publishing** — Schedule via Task Scheduler for routine publishing  
- ✍️ **Customize Metadata** — Use the GUI or `config.json` to preload IDs, tags, versions, and descriptions  
- 📁 **Centralize Artifacts** — Redirect `artifacts\` to a shared path for collaboration and retention  

---

<a name="additional-assistance"></a>

## ❓ Additional Assistance

The `Generate-NuGet-Package.ps1` tool is designed for customization. You can tailor the GUI behavior or use `config.json` to preload metadata. Refer to inline comments or support channels if needed.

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
