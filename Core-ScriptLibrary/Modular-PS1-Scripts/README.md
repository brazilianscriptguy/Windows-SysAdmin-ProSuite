<div align="center">

# Modular-PS1-Scripts

### Modular Automation · Reusable Components · GUI Templates

[![Core-ScriptLibrary](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/Core-ScriptLibrary.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/Core-ScriptLibrary)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/Core-ScriptLibrary/Modular-PS1-Scripts) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=Core-ScriptLibrary) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Script Inventory](https://img.shields.io/badge/Script%20Inventory-3978AD?style=flat-square)](#script-inventory)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Logging and Output](https://img.shields.io/badge/Logging%20and%20Output-3978AD?style=flat-square)](#logging-and-output)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Additional Assistance](https://img.shields.io/badge/Additional%20Assistance-3978AD?style=flat-square)](#additional-assistance)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Treat generated scripts as scaffolding, not approved production code. Review error handling, permissions, parameter validation and logging before use.

<a name="overview"></a>

## 🧭 Overview

The **Modular-PS1-Scripts** directory provides foundational **PowerShell templates** that serve as building blocks for reusable modules and GUI-based tools. These scripts are designed to accelerate development, enforce consistency, and standardize operational execution across Windows environments.

- 📦 **Reusable Components** — Modular functions and standardized script scaffolds  
- 🎛️ **Dynamic Menus** — GUI launchers for faster navigation and execution  
- 🪵 **Unified Logging** — Deterministic `.log` generation for audit and troubleshooting  
- 📊 **Export Reports** — Structured `.csv` outputs for pipelines and documentation  

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

1. ⚙️ **PowerShell Version**  
   Ensure PowerShell **5.1+** is available:
   ```powershell
   $PSVersionTable.PSVersion
   ```

2. 🔑 **Administrator Privileges**  
   Required for scripts that modify system settings or protected resources.

3. 🖥️ **RSAT Tools**  
   Required when templates interact with **AD / DNS / DHCP**:
   ```powershell
   Get-WindowsCapability -Name RSAT* -Online
   ```

4. 🔧 **Execution Policy (Verify Effective Policy)**  
   Enable script execution for the current PowerShell session:
   ```powershell
   Get-ExecutionPolicy -List
   ```

---

<a name="script-inventory"></a>

## 📄 Script Inventory (Alphabetical)

| Script Name | Description |
|------------|-------------|
| `Create-Script-HeaderModel.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/Create-Script-HeaderModel.ps1) | Generates standardized PowerShell script headers with metadata and comment-based help blocks. |
| `Create-Script-LoggingMethod.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/Create-Script-LoggingMethod.ps1) | Implements a reusable, universal logging method for consistent audit trails and error tracking. |
| `Create-Script-MainCodeStructure-Body.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/Create-Script-MainCodeStructure-Body.ps1) | Builds a clean, structured script body scaffold aligned with PowerShell best practices. |
| `Export-MarkdownCompilationReport.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/Export-MarkdownCompilationReport.ps1) | Recursively collects `.md` files into a normalized compilation report with a table of contents. |
| `Extract-Script-TextHeaders.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/Extract-Script-TextHeaders.ps1) | Extracts comment-based header blocks from `.ps1` files and exports them to plain text. |
| `Launch-Script-AutomaticMenu.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/Core-ScriptLibrary/Modular-PS1-Scripts/Launch-Script-AutomaticMenu.ps1) | GUI-based script launcher with tabbed navigation, search, and execution controls. |

---

<a name="getting-started"></a>

## 🚀 Getting Started

1. **Clone the Repository**
   ```bash
   git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
   ```

2. **Navigate to Folder**
   ```bash
   cd Windows-SysAdmin-ProSuite/Core-ScriptLibrary/Modular-PS1-Scripts
   ```

3. **Review Documentation**  
   Each tool includes usage notes in its local `README.md`.

4. **Run Scripts**
   ```powershell
   .\ScriptName.ps1
   ```

5. **Check Logs and Outputs**  
   Review generated `.log` and `.csv` artifacts for traceability and reporting.

---

<a name="logging-and-output"></a>

## 📝 Logging and Output

- 📄 **Logs** — Runtime flow, warnings, user actions, and errors (`.log`)  
- 📊 **Reports** — Structured data exports (`.csv`) where applicable  

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- ⏲️ **Automate** — Use Task Scheduler or remote execution to trigger scripts  
- 🧩 **Customize** — Adapt scaffolds to match internal coding standards  
- 📁 **Centralize Logs** — Store `.log` and `.csv` artifacts in shared folders for audit and SOC visibility  

---

<a name="additional-assistance"></a>

## ❓ Additional Assistance

These templates are designed for adaptation. Customize header formats, logging behavior, and GUI layout to match your environment.  
Refer to each tool’s local `README.md` for detailed usage guidance.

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
