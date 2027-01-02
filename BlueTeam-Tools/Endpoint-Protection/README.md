<div align="center">

# Endpoint-Protection

### Notebook Anti-Theft · Readiness · Emergency Protection

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent: BlueTeam-Tools](https://img.shields.io/badge/Parent%3A%20BlueTeam--Tools-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/README.md) [![Parent Releases](https://img.shields.io/badge/Parent%20Releases-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools)

![Status](https://img.shields.io/badge/Status-Validation%20Candidate-B45C26?style=for-the-badge&labelColor=161B22)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Script Inventory](https://img.shields.io/badge/Script%20Inventory-3978AD?style=flat-square)](#script-inventory) [![How to Use](https://img.shields.io/badge/How%20to%20Use-3978AD?style=flat-square)](#how-to-use) [![Safety & Scope](https://img.shields.io/badge/Safety%20%26%20Scope-3978AD?style=flat-square)](#safety-scope) [![Validation](https://img.shields.io/badge/Validation-3978AD?style=flat-square)](#validation) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> This is a **local notebook anti-theft readiness and emergency protection** candidate. It is not a remote-wipe utility, forensic evidence destruction tool, tracking service, or guarantee against theft. Operate only on a device you own or administer with authorization.

<a name="overview"></a>

## 🧭 Overview

The tool helps protect a Windows 11 notebook **before** it leaves the owner's physical control. It reports security readiness and can explicitly request a local workstation lock or a standard shutdown. Data-at-rest protection depends on the device's existing encryption and security configuration.

---

<a name="script-inventory"></a>

## 📦 Script Inventory

| Script | Purpose | Status |
| --- | --- | --- |
| [![endpoint-protection-PANIC-BUTTON.ps1](https://img.shields.io/badge/endpoint--protection--PANIC--BUTTON.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./endpoint-protection-PANIC-BUTTON.ps1) | Windows 11 readiness assessment, explicit local lock or graceful shutdown. | v4.4.0 review candidate; Windows 11 interactive acceptance pending. |
| [![Test-EndpointProtection.ps1](https://img.shields.io/badge/Test--EndpointProtection.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./Tests/Test-EndpointProtection.ps1) | Synthetic Windows PowerShell safety checks; no actual hardware action. | CI validation. |

---

<a name="how-to-use"></a>

## 🚀 How to Use

Use a local Windows 11 PowerShell 5.1 session. Assess is the default.

```powershell
.\endpoint-protection-PANIC-BUTTON.ps1 -WhatIf
.\endpoint-protection-PANIC-BUTTON.ps1
.\endpoint-protection-PANIC-BUTTON.ps1 -Action Lock -WhatIf
.\endpoint-protection-PANIC-BUTTON.ps1 -Action Shutdown -WhatIf
```

Remove `-WhatIf` only when you intend to take the selected action on your authorized notebook. Lock and Shutdown require an explicit action parameter and a successfully written local audit record. Use the standard Windows lock or shutdown control if you must protect a notebook immediately and the script cannot run.

---

<a name="safety-scope"></a>

## 🛡️ Safety & Scope

- Assessment observes Secure Boot, TPM, system-drive BitLocker protection, Defender and firewall state. Unavailable probes are recorded as UNKNOWN, not PASS.
- Lock is an asynchronous request to Windows; an accepted request is not proof that the screen has locked.
- Shutdown is a normal local request without forcing applications to close. Save work beforehand if possible; completion is not guaranteed.
- Failure during prevalidation, reporting or action execution does not trigger an alternate shutdown. `-WhatIf` writes no files and requests no hardware action.
- Reports use unique local JSON names; no prior files are overwritten. A durable approval record is written before any requested lock or shutdown. It does not certify that the Windows action completed.
- No user-data deletion, browser cleanup, registry history removal, storage sanitization, encryption changes, process termination or network isolation is performed.
- For additional physical-access protection, configure BitLocker and appropriate preboot authentication using your organization's approved policy. This tool does not enable or change encryption.
- The v4.1/v4.3 maintenance workflow remains in the PR's previous commits; it is not part of the redesigned public candidate. Earlier runtime reports do not apply to this revision.

[![BitLocker guidance](https://img.shields.io/badge/BitLocker%20guidance-3978AD?style=flat-square&logo=microsoft&logoColor=white&labelColor=161B22)](https://learn.microsoft.com/en-us/windows/security/operating-system-security/data-protection/bitlocker/countermeasures) [![Windows workstation locking](https://img.shields.io/badge/Workstation%20locking-3978AD?style=flat-square&logo=microsoft&logoColor=white&labelColor=161B22)](https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-lockworkstation) [![PowerShell shutdown](https://img.shields.io/badge/PowerShell%20shutdown-3978AD?style=flat-square&logo=powershell&logoColor=white&labelColor=161B22)](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/stop-computer?view=powershell-5.1)

---

<a name="validation"></a>

## 🔎 Validation

Static analysis and synthetic Windows PowerShell tests check report generation, privacy redaction, unknown probe outcomes, no-write WhatIf behavior, unsupported-platform rejection and reporting failures. No real lock or shutdown is triggered in CI. Validate the intended local Windows 11 edition, privilege and interactive context using a disposable authorized test device before operational rollout.

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
