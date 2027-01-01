<div align="center">

# Integrated-Forensic-Toolset

### Windows EVTX Forensics · Evidence Reconstruction · DFIR Engineering

[![BlueTeam-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/BlueTeam-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools)

![PowerShell 5.1](https://img.shields.io/badge/PowerShell-5.1-5391FE?style=for-the-badge&logo=powershell&logoColor=white) ![Tools](https://img.shields.io/badge/Forensic%20Tools-9-6A5ACD?style=for-the-badge) ![Evidence](https://img.shields.io/badge/Evidence-Live%20%7C%20Offline-008080?style=for-the-badge) ![Platform](https://img.shields.io/badge/Platform-Windows-3978AD?style=for-the-badge)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](../../README.md) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](../README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](./) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](../../LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Engineering Principles](https://img.shields.io/badge/Engineering%20Principles-3978AD?style=flat-square)](#engineering-principles)
[![Tool Inventory](https://img.shields.io/badge/Tool%20Inventory-3978AD?style=flat-square)](#tool-inventory)
[![Forensic Architecture](https://img.shields.io/badge/Forensic%20Architecture-3978AD?style=flat-square)](#forensic-architecture)
[![Requirements](https://img.shields.io/badge/Requirements-3978AD?style=flat-square)](#requirements)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Evidence Outputs](https://img.shields.io/badge/Evidence%20Outputs-3978AD?style=flat-square)](#evidence-outputs)
[![Operational Guidance](https://img.shields.io/badge/Operational%20Guidance-3978AD?style=flat-square)](#operational-guidance)
[![Support & Community](https://img.shields.io/badge/Support%20%26%20Community-3978AD?style=flat-square)](#support-community)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Operate only within an authorized investigative scope. Preserve original EVTX evidence and work on verified copies. Exported CSV hashes do not replace source-file hashes, acquisition records, or a documented chain of custody.

<a name="overview"></a>

## 🧭 Overview

The **Integrated-Forensic-Toolset** is a standalone operational module of **BlueTeam-Tools**, focused on evidence reconstruction across Windows Event Logs. Its nine PowerShell utilities support live channel snapshots and retrospective analysis of archived EVTX files, with specialized audit workflows for authentication, privileged access, Active Directory, file servers, system integrity and print activity.

| Operational domain | Investigation objective |
| --- | --- |
| Identity & Access Management | Reconstruct logon, Kerberos, directory object and privileged account activity. |
| Endpoint & server integrity | Examine log clearing, restart attribution and system lifecycle evidence. |
| File & print services | Review object access, SMB shares, print jobs and supporting identity context. |
| EVTX forensics engineering | Inventory event populations and map provider-specific Strings and XML structures. |
| DFIR & compliance | Generate structured evidence for analyst review, timeline correlation and controlled reporting. |

The module complements [![EventLogMonitoring](https://img.shields.io/badge/EventLogMonitoring-3978AD?style=for-the-badge)](../EventLogMonitoring/README.md) for focused event auditing and [![IncidentResponse](https://img.shields.io/badge/IncidentResponse-B45C26?style=for-the-badge)](../IncidentResponse/README.md) for incident-response and collection workflows.

---

<a name="engineering-principles"></a>

## 🏛️ Engineering Principles

| Principle | Implementation / operational value |
| --- | --- |
| Evidence preservation | Separate live acquisition and offline analysis; choose a controlled output directory outside original evidence storage. |
| Path-agnostic archive processing | Select readable EVTX evidence from local storage, external media, mounted images or authorized network shares; recursive enumeration is available in the integrated tools. |
| SQL-first analysis | Use Microsoft Log Parser 2.2 where implemented; Get-WinEvent / XML fallback varies by script and execution path. |
| Structured normalization | Generate case-reviewable CSV records with tool-specific schemas; the Strings mapping utility adds dynamic token columns. |
| Evidence traceability | Use EvidenceId and SHA-256 IntegrityHash fields where generated; retain source paths, record identifiers, logs and independent source-file hashes. |
| Windows-native execution | Windows Forms interface, PowerShell 5.1 baseline and optional console visibility through the documented script switch. |
| Least privilege | Use only the event-log permissions needed; administrative access may be required for protected live channels. |

---

<a name="tool-inventory"></a>

## 🧩 Tool Inventory

![Inventory](https://img.shields.io/badge/Inventory-9%20PowerShell%20Scripts-6A5ACD?style=for-the-badge&logo=powershell&logoColor=white)

| Forensic utility | Event IDs / evidence sources | Operational purpose | Source |
| --- | --- | --- | --- |
| **System integrity & restart attribution** | 1102, 6005, 6006, 6008, 6009, 6013, 1074, 1076<br>Security / System | Audit log clearing, boot/shutdown history, unexpected restart, uptime and restart-reason evidence. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-1102-6005-6006-6008-6009-6013-1074-1076-SystemIntegrityRestartAudit.ps1) |
| **Print activity audit** | 307<br>PrintService Operational | Completed print-job evidence; normalize provider fields and enrich printer, queue, workstation and document metadata. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-307-PrintingService-Audit.ps1) |
| **Authentication timeline** | 4624, 4625, 4634, 4648, 4768, 4769, 4771, 4800, 4801<br>Security | Correlate logon/logoff, explicit credentials, Kerberos and workstation lock/unlock activity. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-4624-4625-4634-4648-4768-4769-4771-4800-4801-AuthenticationTimelineAudit.ps1) |
| **File server evidence** | 4663, 5140, 5145<br>Security | Reconstruct object and SMB share access evidence; depends on audit policy and retained records. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-4663-5140-5145-FileServerEvidenceAudit.ps1) |
| **Privileged access & persistence** | 4672, 4698, 4720, 4724, 4728, 4732, 4735, 4756, 7045<br>Security / System | Review privileged logons, account and group changes, scheduled tasks and service installations. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-4672-4698-4720-4724-4728-4732-4735-4756-7045-PrivAccessPersistenceAudit.ps1) |
| **AD object changes** | 5136, 5137, 5141<br>Security (domain controllers) | Audit directory object modification, creation and deletion when Directory Service Changes auditing is configured. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-5136-5137-5141-ADObjectChangeAudit.ps1) |
| **EVTX forensic count** | Dynamic<br>Selected channel / EVTX | Inventory and count Event IDs across live snapshots or archived EVTX evidence. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-EVTX-ForensicCountAudit.ps1) |
| **EVTX Strings structure mapping** | Dynamic<br>Selected channel / EVTX | Discover serialized Strings token positions, XML field lineage, provider schemas and dynamic CSV mappings. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-EVTX-Strings-StructureMapping.ps1) |
| **Print identity reconstruction** | 307 + correlation context<br>PrintService Operational / supporting evidence | Enrich print-job records through multi-source identity and timeline correlation; validate candidate attribution against original evidence. | [![View Script](https://img.shields.io/badge/View%20Script-3978AD?style=for-the-badge&logo=github&logoColor=white)](./EventID-PrintServiceIdentityReconstructionAudit.ps1) |

### Repository file paths

```text
BlueTeam-Tools/
├── EventLogMonitoring/
├── Integrated-Forensic-Toolset/
│   ├── EventID-1102-6005-6006-6008-6009-6013-1074-1076-SystemIntegrityRestartAudit.ps1
│   ├── EventID-307-PrintingService-Audit.ps1
│   ├── EventID-4624-4625-4634-4648-4768-4769-4771-4800-4801-AuthenticationTimelineAudit.ps1
│   ├── EventID-4663-5140-5145-FileServerEvidenceAudit.ps1
│   ├── EventID-4672-4698-4720-4724-4728-4732-4735-4756-7045-PrivAccessPersistenceAudit.ps1
│   ├── EventID-5136-5137-5141-ADObjectChangeAudit.ps1
│   ├── EventID-EVTX-ForensicCountAudit.ps1
│   ├── EventID-EVTX-Strings-StructureMapping.ps1
│   ├── EventID-PrintServiceIdentityReconstructionAudit.ps1
│   └── README.md
└── IncidentResponse/
```

---

<a name="forensic-architecture"></a>

## 🧬 Forensic Architecture

| Stage | Live workflow | Offline workflow |
| --- | --- | --- |
| Source selection | Select the supported Windows event channel. | Select a verified EVTX file or evidence folder. |
| Acquisition | Resolve the channel and acquire a snapshot using the script's live export workflow. | Read the existing copy without initiating a live capture. |
| Extraction | Query the snapshot using Log Parser where supported. | Query archived EVTX evidence using the selected parser path. |
| Normalization & enrichment | Map event fields, metadata and supporting context according to the tool. | Preserve archived source provenance; correlate only available evidence. |
| Export & review | Write structured reports and execution traces to the selected output location. | Validate source identities, timelines, hashes and analytical limitations. |

---

<a name="requirements"></a>

## ⚙️ Requirements & Environment

| Requirement | Baseline |
| --- | --- |
| Runtime | Windows PowerShell 5.1 on Windows; Windows Forms support. Validate other PowerShell/runtime combinations before use. |
| Event access | Administrative or delegated read access to the selected protected event logs; readable EVTX files for offline workflows. |
| Microsoft Log Parser 2.2 | Install locally for SQL-first extraction. Some scripts implement Get-WinEvent fallback, but availability differs by tool; do not assume Log Parser is optional. |
| Audit policy | Relevant Security, System or PrintService Operational records must have been generated and retained. Configure auditing separately under approved change control. |
| Output storage | Writable report destination and `C:\Logs-TEMP`; enough capacity for EVTX snapshots and CSV reports. |
| Print correlation | Additional log evidence may be needed for identity reconstruction; unavailable context must not be inferred as confirmed identity. |

[![Print Logging Guide](https://img.shields.io/badge/Print%20Logging%20Guide-3978AD?style=for-the-badge)](../EventLogMonitoring/PrintService-Operational-EventLogs.md)

---

<a name="getting-started"></a>

## 🚀 Getting Started

```powershell
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
Set-Location .\Windows-SysAdmin-ProSuite\BlueTeam-Tools\Integrated-Forensic-Toolset
Get-ChildItem -Filter '*.ps1'
```

Review the selected script before execution. For example, start the EVTX forensic count utility from Windows PowerShell:

```powershell
.\EventID-EVTX-ForensicCountAudit.ps1 -ShowConsole
```

| Step | Recommended action |
| --- | --- |
| 1. Define scope | Record host, channels, time range, authorization and evidence sources. |
| 2. Select a tool | Choose the event family or EVTX inventory utility from the inventory above. |
| 3. Choose mode | For live collection, resolve the relevant channel. For offline analysis, select the verified EVTX copy or folder. |
| 4. Set filters | Use the available date, Event ID, provider or text filters where supported. |
| 5. Export | Select an approved output directory separate from original evidence. |
| 6. Validate | Compare counts, key fields and timestamps with the source EVTX; retain logs, report hashes and case notes. |

---

<a name="evidence-outputs"></a>

## 📊 Evidence Outputs

| Artifact | Default location / scope | Review purpose |
| --- | --- | --- |
| CSV evidence reports | Current user's Documents folder, or selected output directory | Structured event records, timelines, counts, correlation or schema intelligence. |
| Execution logs | `C:\Logs-TEMP\<script-name>.log` | Processing trace, parser activity, warnings and errors. |
| SQL audit files | `C:\Logs-TEMP\SQL` where implemented | Reproduce or inspect SQL-first queries. |
| EVTX snapshots | Script-managed live acquisition location | Source material for processing; retain and hash separately when required. |
| Strings / lineage reports | Selected report destination (Strings mapping utility) | Inventory, token depth, field lineage and XML mapping as available. |

EvidenceId and IntegrityHash fields support record traceability; they are not proof of evidentiary authenticity by themselves.

---

<a name="operational-guidance"></a>

## 🛡️ Operational Guidance

| Control | Recommendation |
| --- | --- |
| Chain of custody | Document provenance and access; hash original and copied evidence with an approved tool. |
| Completeness | Check retention, collection scope, audit policy, partial exports and parser warnings; the absence of an event is not proof of absence of activity. |
| Correlation | Compare time zones, clock skew, source hosts, record identifiers and independent evidence before attributing activity. |
| Privacy | Restrict access to identity, authentication and print metadata; sanitize exports before sharing. |
| Migration | Update local shortcuts, saved paths and deployment references to `BlueTeam-Tools/Integrated-Forensic-Toolset/`; the former nested location is no longer the source directory. |

---

<a name="support-community"></a>

## 🤝 Support & Community

[![Email](https://img.shields.io/badge/Email-luizhamilton.lhr@gmail.com-D14836?style=for-the-badge&logo=gmail)](mailto:luizhamilton.lhr@gmail.com)
[![Patreon](https://img.shields.io/badge/Support-Patreon-red?style=for-the-badge&logo=patreon)](https://patreon.com/brazilianscriptguy)
[![BuyMeACoffee](https://img.shields.io/badge/Support-Buy%20Me%20a%20Coffee-yellow?style=for-the-badge&logo=buymeacoffee)](https://buymeacoffee.com/brazilianscriptguy)
[![Ko-fi](https://img.shields.io/badge/Support-Ko--fi-blue?style=for-the-badge&logo=kofi)](https://ko-fi.com/brazilianscriptguy)
[![GoFundMe](https://img.shields.io/badge/Support-GoFundMe-green?style=for-the-badge&logo=gofundme)](https://gofundme.com/f/brazilianscriptguy)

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
