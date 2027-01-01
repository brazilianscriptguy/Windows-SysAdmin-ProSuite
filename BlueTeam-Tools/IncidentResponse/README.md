<div align="center">

# IncidentResponse

### DFIR · Live Response · Evidence Preservation

[![BlueTeam-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/BlueTeam-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools/IncidentResponse) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Script Inventory](https://img.shields.io/badge/Script%20Inventory-3978AD?style=flat-square)](#script-inventory)
[![How to Use](https://img.shields.io/badge/How%20to%20Use-3978AD?style=flat-square)](#how-to-use)
[![Requirements](https://img.shields.io/badge/Requirements-3978AD?style=flat-square)](#requirements)
[![Logs and Reports](https://img.shields.io/badge/Logs%20and%20Reports-3978AD?style=flat-square)](#logs-and-reports)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Collect and preserve evidence before remediation. Do not schedule unattended bulk deletion against incident evidence; require authorized scope, a verified candidate list and recovery/retention approval.

<a name="overview"></a>

## 🧭 Overview

The **IncidentResponse** folder contains focused **PowerShell scripts** designed for real-time **incident response** in **Active Directory** and **Windows Server** environments. These tools support security teams in rapid assessment, cleanup, and documentation — minimizing downtime while preserving forensic data.

- 🧠 **Forensic Precision:** Decodes encoded messages, logs attacker behavior, and sanitizes compromised files.  
- 🛡️ **Rapid Cleanup:** Automates post-incident file removal and data decoding.  
- 📝 **Audit-Friendly:** Generates `.log` and `.csv` for evidence and reports.  
- 🎛️ **GUI-Enhanced:** User-friendly interfaces reduce analyst workload.

---

<a name="script-inventory"></a>

## 📦 Script Inventory (Alphabetical)

| Script | Description |
|--------|-------------|
| `Collect-Browser-ForensicsArtifacts.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Collect-Browser-ForensicsArtifacts.ps1) | Collects browser-related forensic artifacts; work within authorized scope and preserve source evidence. |
| `Decipher-EML-MailMessages-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Decipher-EML-MailMessages-Tool.ps1) | Decodes suspicious email content using ROT13, Caesar, base64, and ASCII shift to expose embedded payloads. |
| `Delete-FilesByExtensionBulk-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Delete-FilesByExtensionBulk-Tool.ps1) | Bulk deletes files by extension using `Delete-FilesByExtensionBulk-List.txt`. Use only for authorized remediation after evidence preservation; deletion is not secure erasure. |

---

<a name="how-to-use"></a>

## 🚀 How to Use

1. **Run the Script**  
   Right-click → `Run with PowerShell` or execute via CLI.

2. **Provide Inputs**  
   Follow prompts or load config files as instructed by each script.

3. **Review Outputs**  
   Check `.log` and `.csv` files for validation and documentation.

---

### 🔬 Example Scenarios

- **🧩 Decipher-EML-MailMessages-Tool.ps1**
  - Decode phishing messages and C2 beacons embedded in email headers or body.
  - Review the log for decoded strings and match results.

- **🧹 Delete-FilesByExtensionBulk-Tool.ps1**
  - Populate `Delete-FilesByExtensionBulk-List.txt` with extensions like `.tmp`, `.bak`, `.vbs`.
  - Review the candidate set, preserve evidence and execute only approved remediation after validating scope and recovery readiness.

---

<a name="requirements"></a>

## 🛠️ Requirements

- ✅ Windows PowerShell 5.1; PowerShell 7.x where compatible
```powershell
$PSVersionTable.PSVersion
```

- 🔐 Administrator rights  

- 🖥️ RSAT installed (for AD-related tools)
```powershell
Get-WindowsCapability -Name RSAT* -Online
```

- 📦 Active Directory module:
```powershell
Import-Module ActiveDirectory
```

---

<a name="logs-and-reports"></a>

## 📊 Logs and Reports

- `.log`: Execution flow, exceptions, and summary of activities  
- `.csv`: Structured export for incident report inclusion or SIEM ingestion

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- 🕓 **Automate Actions:** Schedule only reviewed, non-evidence-destroying tasks under approved retention and change controls  
- 📁 **Centralize Outputs:** Store logs and reports in `\\server\\IncidentResponseLogs` for SOC review  
- 🔧 **Customize Templates:** Adjust `.txt` config files for tailored remediation per incident type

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
