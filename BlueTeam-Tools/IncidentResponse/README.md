<div align="center">

# IncidentResponse

### DFIR · Live Response · Evidence Preservation

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent: BlueTeam-Tools](https://img.shields.io/badge/Parent%3A%20BlueTeam--Tools-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/README.md) [![Parent Releases](https://img.shields.io/badge/Parent%20Releases-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Script Inventory](https://img.shields.io/badge/Script%20Inventory-3978AD?style=flat-square)](#script-inventory) [![Operational Workflow](https://img.shields.io/badge/Operational%20Workflow-3978AD?style=flat-square)](#operational-workflow) [![Requirements](https://img.shields.io/badge/Requirements-3978AD?style=flat-square)](#requirements) [![Logs and Reports](https://img.shields.io/badge/Logs%20and%20Reports-3978AD?style=flat-square)](#logs-and-reports) [![Validation & Limitations](https://img.shields.io/badge/Validation%20%26%20Limitations-3978AD?style=flat-square)](#validation-limitations) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Preserve evidence before remediation. Live acquisition, offline analysis, and destructive cleanup serve different purposes. Never run cleanup on a host or data set subject to investigation, legal hold, or evidence retention without documented authorization and completed preservation.

<a name="overview"></a>

## 🧭 Overview

IncidentResponse contains Windows PowerShell utilities for browser-artifact collection, offline email-content analysis, and post-incident file maintenance. It is a peer submodule of BlueTeam-Tools, not an independent release package.

The inventory below distinguishes collection and analysis from state-changing maintenance; it does not certify operational acceptance.

---

<a name="script-inventory"></a>

## 📦 Script Inventory (Alphabetical)

| Script | Purpose | Operational effect |
| --- | --- | --- |
| [![Collect-Browser-ForensicsArtifacts.ps1](https://img.shields.io/badge/Collect--Browser--ForensicsArtifacts.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Collect-Browser-ForensicsArtifacts.ps1) | Browser field triage, contextual artifacts, manifests, and hashes. | Live collection; writes evidence copies and reports to the local system. |
| [![Decipher-EML-MailMessages-Tool.ps1](https://img.shields.io/badge/Decipher--EML--MailMessages--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Decipher-EML-MailMessages-Tool.ps1) | Offline analysis of suspicious encoded email content. | Reads an EML working copy and writes a separate text report. |
| [![Delete-FilesByExtensionBulk-List.txt](https://img.shields.io/badge/Delete--FilesByExtensionBulk--List.txt-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Delete-FilesByExtensionBulk-List.txt) | Example extension-list input for the legacy maintenance utility. | Contains broad file classes, including potential evidence; not a safe default deletion policy. |
| [![Delete-FilesByExtensionBulk-Tool.ps1](https://img.shields.io/badge/Delete--FilesByExtensionBulk--Tool.ps1-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/IncidentResponse/Delete-FilesByExtensionBulk-Tool.ps1) | Legacy extension-based file maintenance. | Destructive; no built-in preview or final confirmation. Do not use on incident evidence. |

---

<a name="operational-workflow"></a>

## 🚀 Operational Workflow

1. **Authorize:** Confirm incident scope, affected endpoint, analyst authorization, legal holds, and approved evidence destination.
2. **Preserve:** Use the organization's approved acquisition procedure; document collection context, time, source, and chain of custody. A live triage collection is not a full forensic image.
3. **Analyze:** Work from verified copies. Treat decoded email content and attachments as untrusted data; do not execute or open suspicious payloads.
4. **Review:** Validate reports against their sources and independently verify integrity before transferring or retaining evidence.
5. **Remediate separately:** Use a separately approved containment or maintenance procedure after preservation; never treat irreversible cleanup or shutdown as an evidence acquisition step.

---

<a name="requirements"></a>

## 🛠️ Requirements

- Windows desktop environment with Windows PowerShell 5.1 and Windows Forms. PowerShell 7 and Windows Server compatibility must be validated per tool; no blanket compatibility claim is made.
- Use the minimum privileges necessary. Protected artifacts may require authorized elevation.
- Sufficient local storage for browser acquisition, with a restricted evidence destination and retention policy.
- Active Directory/RSAT are not direct prerequisites for the three listed scripts.

---

<a name="logs-and-reports"></a>

## 📊 Logs and Reports

| Tool | Output |
| --- | --- |
| Browser collection | Timestamped `C:\BrowserTriage_yyyyMMdd_HHmmss` directory; collection log, host context, manifest, hashes, reconstructed file timeline, indicator report, summary, and optional ZIP. |
| EML analysis | Analyst-selected text report (default under `C:\Logs-TEMP`) plus execution log; `LOG_PATH` may override the log directory. Use a separate report path to avoid overwriting an existing file. |
| Legacy file maintenance | Timestamped log under `C:\Logs-TEMP`; individual deletion outcomes must be reviewed rather than relying on the completion dialog. |

> [!WARNING]
> Browser and email outputs can contain sensitive personal data and authentication-related material. Restrict access, encrypt approved transfers, and never publish raw evidence or logs in GitHub issues.

---

<a name="validation-limitations"></a>

## 🔎 Validation & Limitations

- **Browser collection:** core browser databases are copied in full; date filtering applies only to selected high-volume artifacts. Live files may be locked or changing. Review collection failures and verify copies; the manifest and hash report do not establish completeness or chain of custody by themselves.
- **EML analysis:** decoded text and indicators are investigative leads, not proof of malicious activity. The chosen output file is replaced if it already exists.
- **File maintenance:** the existing utility recursively deletes matching files after the operator selects a folder and extension list. It does not provide a candidate review, dry-run, or final confirmation. Keep it out of incident playbooks pending independent safety validation.
- **Release acceptance:** automated syntax and lint checks do not establish Windows runtime behavior or forensic suitability. Validate using synthetic evidence in an isolated lab; never use production evidence to test new cleanup functionality.

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
