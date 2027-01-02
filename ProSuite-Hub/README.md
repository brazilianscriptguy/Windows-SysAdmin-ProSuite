<div align="center">

# ProSuite-Hub

### Windows Forms · Tool Discovery · Operational Orchestration

[![ProSuite-Hub](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ProSuite-Hub.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ProSuite-Hub) [![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ProSuite-Hub) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=ProSuite-Hub) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Key Capabilities](https://img.shields.io/badge/Key%20Capabilities-3978AD?style=flat-square)](#key-capabilities) [![Module Structure](https://img.shields.io/badge/Module%20Structure-3978AD?style=flat-square)](#module-structure) [![Requirements](https://img.shields.io/badge/Requirements-3978AD?style=flat-square)](#requirements) [![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started) [![Operator Controls](https://img.shields.io/badge/Operator%20Controls-3978AD?style=flat-square)](#operator-controls) [![Configuration & Logging](https://img.shields.io/badge/Configuration%20%26%20Logging-3978AD?style=flat-square)](#configuration-logging) [![Known Limitations](https://img.shields.io/badge/Known%20Limitations-3978AD?style=flat-square)](#known-limitations) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Review the selected script independently before launching. The current Hub runner uses process-level execution-policy bypass for PowerShell and may request elevation based on a heuristic; if this conflicts with organizational policy, use the approved manual execution path instead. An elevated launch reports process start, not verified completion.

<a name="overview"></a>

## 🧭 Overview

**ProSuite-Hub** is a Windows Forms launcher built with Windows PowerShell 5.1. It indexes supported scripts from configured repository roots, displays their names, domains, modules, paths, inferred privilege requirements and nearest README, and provides a common launch and logging interface.

The checked-in Hub manifest identifies its own app version as **0.1.0**; this is separate from the aggregate NuGet distribution version 2.0.2 and the archived research citation version 1.8.8.

<a name="key-capabilities"></a>

## 🌟 Key Capabilities

| Capability | Implementation |
| --- | --- |
| Tool discovery | Recursively indexes configured roots for `.ps1`, `.vbs`, and `.hta` files. |
| Search and navigation | TreeView organized by domain/module; list filtering by name, module, path and synopsis. |
| Documentation | Shows the nearest existing README as plain text in the Help / README tab. |
| Execution routing | Uses the corresponding Windows host for each supported file extension. |
| Logging | Creates per-tool Hub logs and displays redirected process output for non-elevated launches. |
| Manifest maintenance | Reloads the current manifest or regenerates it from Settings.json. |

<a name="module-structure"></a>

## 📁 Module Structure

| File | Role | Source |
| --- | --- | --- |
| `App.ps1` | Windows Forms entry point and operator UI | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/App.ps1) |
| `Generate-Manifest.ps1` | Scans configured roots and rebuilds Manifest.json | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Generate-Manifest.ps1) |
| `Manifest.json` | Generated tool index and metadata | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Manifest.json) |
| `Settings.json` | Root list, extension filters, display names and log directory | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Settings.json) |
| `Core/ProSuite.Helpers.ps1` | Path discovery, JSON loading, README discovery and privilege heuristic | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Core/ProSuite.Helpers.ps1) |
| `Core/ProSuite.Logging.ps1` | Log creation, messages and timestamped entries | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Core/ProSuite.Logging.ps1) |
| `Core/ProSuite.Runner.ps1` | Process execution and output handling | [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ProSuite-Hub/Core/ProSuite.Runner.ps1) |

<a name="requirements"></a>

## 🛠️ Requirements

| Requirement | Guidance |
| --- | --- |
| Windows | Windows desktop environment with Windows Forms and System.Drawing; verify support and patch status. |
| Windows PowerShell | 5.1 is the baseline used by the Hub. |
| Repository layout | Keep ProSuite-Hub beside the other module folders and retain its Core files and JSON settings. |
| Permissions | Ordinary UI access where possible; individual tools may require delegated or elevated permissions. |

<a name="getting-started"></a>

## 🚀 Getting Started

From a reviewed clone of the repository, open an approved Windows PowerShell 5.1 session:

```powershell
Set-Location .\ProSuite-Hub
Get-Content -LiteralPath .\Settings.json
```

Review the runner's execution-policy behavior and the selected source before use. If organizational policy permits the current implementation, launch the UI with `.\App.ps1` from this folder. To refresh the tool list after repository changes, review and run `.\Generate-Manifest.ps1` under approved execution policy; it overwrites `Manifest.json`.

<a name="operator-controls"></a>

## 🖥️ Operator Controls

| Control | Function |
| --- | --- |
| Search | Filters the displayed tools. |
| Reload | Reloads Manifest.json without a full discovery scan. |
| Rebuild Manifest | Regenerates the index and reloads it. |
| Run / Run as Admin | Launches the selected tool; the latter explicitly requests elevation. |
| Open Folder | Opens the selected tool's containing directory. |
| Open Hub Logs / Open Hub Log | Opens the configured log directory or latest available log. |
| Help / README and Output | Displays associated documentation and process messages where available. |

<a name="configuration-logging"></a>

## ⚙️ Configuration & Logging

| Setting | Behavior |
| --- | --- |
| `hubLogDir` | Defaults to `C:\Logs-TEMP`. |
| `index.roots` | BlueTeam-Tools, Core-ScriptLibrary, ITSM-Templates-SVR, ITSM-Templates-WKS, SysAdmin-Tools. |
| `index.includeExtensions` | PS1, VBS and HTA. |
| `index.excludePrefixes` / `includePrefixes` | Excludes workstation Assets by default, explicitly includes `Assets\AdditionalSupportScipts`. |
| `index.uiDisplayNames` | Friendly labels for configured roots. |

Hub logs use a sanitized tool ID and timestamp. Underlying tools may write additional logs and reports to their own locations. The manifest may become stale after source changes; missing paths are not launchable. The server module currently contains documentation rather than executable tools.

<a name="known-limitations"></a>

## 🔒 Known Limitations

- Privilege detection is heuristic, not an authorization or security decision.
- The current elevated process path reports launch success, not exit status or confirmed operation completion; review underlying tool logs.
- Non-elevated output capture does not guarantee visibility into every GUI or child process.
- The runner invokes PowerShell with process-level execution-policy bypass; this requires review against organizational policy and is not a recommendation to weaken it.
- This README describes the checked-in implementation; Windows execution and integration testing were not performed during the documentation update.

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
