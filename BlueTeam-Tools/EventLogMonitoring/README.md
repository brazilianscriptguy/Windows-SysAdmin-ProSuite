<div align="center">

# EventLogMonitoring

### Log Analysis · Threat Detection · Audit Readiness

[![BlueTeam-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/BlueTeam-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools/EventLogMonitoring) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Core Capabilities](https://img.shields.io/badge/Core%20Capabilities-3978AD?style=flat-square)](#core-capabilities)
[![Repository File Inventory](https://img.shields.io/badge/Repository%20File%20Inventory-3978AD?style=flat-square)](#repository-file-inventory)
[![Windows Event IDs Covered by the Toolkit](https://img.shields.io/badge/Windows%20Event%20IDs%20Covered%20by%20the%20Toolkit-3978AD?style=flat-square)](#windows-event-ids-covered-by-the-toolkit)
[![How to Use](https://img.shields.io/badge/How%20to%20Use-3978AD?style=flat-square)](#how-to-use)
[![Technical Requirements](https://img.shields.io/badge/Technical%20Requirements-3978AD?style=flat-square)](#technical-requirements)
[![Outputs](https://img.shields.io/badge/Outputs-3978AD?style=flat-square)](#outputs)
[![Forensic Processing Architecture](https://img.shields.io/badge/Forensic%20Processing%20Architecture-3978AD?style=flat-square)](#forensic-processing-architecture)
[![Supporting Material](https://img.shields.io/badge/Supporting%20Material-3978AD?style=flat-square)](#supporting-material)
[![Operational Recommendations](https://img.shields.io/badge/Operational%20Recommendations-3978AD?style=flat-square)](#operational-recommendations)
[![Intended Usage](https://img.shields.io/badge/Intended%20Usage-3978AD?style=flat-square)](#intended-usage)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Preserve original EVTX files and exported evidence; work on verified copies, record collection scope and hash evidence where required. Treat decoded content and security logs as sensitive.

<a name="overview"></a>

## 🧭 Overview

The **EventLogMonitoring** folder contains focused event-specific **PowerShell scripts**, reference documentation, and support files designed to analyze and audit **Windows Event Logs (`.evtx`)**.

> [!NOTE]
> The nine integrated EVTX forensic utilities now reside in the sibling module below. This folder retains the focused monitoring scripts and supporting materials.
>
> [![Integrated-Forensic-Toolset](https://img.shields.io/badge/Integrated--Forensic--Toolset-6A5ACD?style=for-the-badge)](../Integrated-Forensic-Toolset/README.md)

This toolkit is designed for operational use by:

* **Blue Team operators**
* **DFIR analysts**
* **Windows administrators**
* **Security engineers**
* **Audit and compliance teams**

The toolkit prioritizes **forensic preservation, deterministic log parsing, and repeatable audit workflows**, enabling both **live log triage** and **retrospective investigation using archived `.evtx` files**.

---

<a name="core-capabilities"></a>

## 🔎 Core Capabilities

The scripts support multiple operational security and forensic workflows:

* authentication and logon analysis
* privileged access monitoring
* Active Directory object lifecycle tracking
* Kerberos authentication analysis
* scheduled task and service installation detection
* workstation lock and unlock tracking
* print activity auditing
* event log integrity monitoring
* restart, shutdown, and crash attribution
* bulk EVTX inventory and event frequency analysis

All scripts are structured for **Windows Server 2019 environments using PowerShell 5.1**, generating structured outputs suitable for:

* incident response investigations
* compliance and audit review
* digital forensic analysis
* long-term evidence preservation

---

<a name="repository-file-inventory"></a>

## 📦 Repository File Inventory

| File                                                             | Purpose                                                                                                                |
| ---------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `2017 - Audit of Event Logs - Master's Thesis.pdf` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/2017%20-%20Audit%20of%20Event%20Logs%20-%20Master's%20Thesis.pdf)             | Academic reference related to Windows event log auditing and the conceptual foundation of the toolkit.                 |
| `EventID-Count-AllEvtx-Events.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID-Count-AllEvtx-Events.ps1)                             | Counts all Event IDs across selected `.evtx` files and exports a frequency summary to `.csv`.                          |
| `EventID1102-EventLogCleared.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID1102-EventLogCleared.ps1)                              | Detects clearing of the Windows Security Event Log (Event ID 1102), often associated with anti-forensic activity.      |
| `EventID307-PrintingAudit.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID307-PrintingAudit.ps1)                                 | Audits print activity using PrintService Operational logging and Event ID 307.                                         |
| `EventID4624-4634-ADUserSessionAudit.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4624-4634-ADUserSessionAudit.ps1)                   | Correlates logon and logoff activity (Event IDs 4624 and 4634) to reconstruct user session timelines.                  |
| `EventID4625-ADUserLoginAccountFailed.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4625-ADUserLoginAccountFailed.ps1)                     | Captures failed authentication attempts (Event ID 4625) with contextual failure information.                           |
| `EventID4648-ExplicitCredentialsLogon.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4648-ExplicitCredentialsLogon.ps1)                     | Detects explicit credential usage (Event ID 4648), commonly linked to lateral movement attempts.                       |
| `EventID4663-TrackingObjectDeletions.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4663-TrackingObjectDeletions.ps1)                      | Tracks object deletion activity via Event ID 4663 with deletion access masks.                                          |
| `EventID4672-AdminPrivilegesAssigned.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4672-AdminPrivilegesAssigned.ps1)                      | Detects assignment of special administrative privileges during logon (Event ID 4672).                                  |
| `EventID4698-ScheduledTaskCreated.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4698-ScheduledTaskCreated.ps1)                         | Detects scheduled task creation events (Event ID 4698), often associated with persistence techniques.                  |
| `EventID4720to4756-PrivilegedAccessTracking.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4720to4756-PrivilegedAccessTracking.ps1)               | Monitors privileged account operations including account creation, deletion, group membership, and delegation changes. |
| `EventID4768-KerberosTGTRequest.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4768-KerberosTGTRequest.ps1)                           | Analyzes Kerberos Ticket Granting Ticket (TGT) request events (Event ID 4768).                                         |
| `EventID4769-KerberosServiceTicket.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4769-KerberosServiceTicket.ps1)                        | Analyzes Kerberos service ticket requests (Event ID 4769).                                                             |
| `EventID4771-KerberosPreAuthFailed.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4771-KerberosPreAuthFailed.ps1)                        | Detects Kerberos pre-authentication failures (Event ID 4771), often linked to password guessing attacks.               |
| `EventID4800and4801-WorkstationLockStatus.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID4800and4801-WorkstationLockStatus.ps1)                 | Records workstation lock and unlock activity to infer user presence and workstation usage.                             |
| `EventID5136-5137and5141-ADChanges-and-ObjectDeletions.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID5136-5137and5141-ADChanges-and-ObjectDeletions.ps1)    | Audits Active Directory object modification, creation, and deletion events.                                            |
| `EventID6005-6006-6008-6009-6013-1074-1076-SystemRestarts.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID6005-6006-6008-6009-6013-1074-1076-SystemRestarts.ps1) | Attributes system startups, shutdowns, crashes, uptime events, and user-initiated restart operations.                  |
| `EventID7045-ServiceInstalled.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/EventID7045-ServiceInstalled.ps1)                             | Detects installation of new Windows services (Event ID 7045), commonly associated with persistence mechanisms.         |
| `Extract-Evidences-FileServer-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/Extract-Evidences-FileServer-Tool.ps1) | Extracts forensic evidence from FileServer shares using NTFS permissions and Event ID 4663 access logs to identify access activity and involved files or folders. |
| `Migrate-WinEvtStructure-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/Migrate-WinEvtStructure-Tool.ps1)                             | Migrates Windows Event Log storage structure and updates the associated registry configuration.                        |
| **PrintService-Operational-EventLogs.md**                        | Documentation describing how to enable and configure PrintService Operational logging.                                 |
| `PrintService-Operational-EventLogs.reg` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/BlueTeam-Tools/EventLogMonitoring/PrintService-Operational-EventLogs.reg)                       | Registry configuration used to enable or configure PrintService Operational logging.                                   |

---

<a name="windows-event-ids-covered-by-the-toolkit"></a>

## 🧠 Windows Event IDs Covered by the Toolkit

This toolkit provides forensic-oriented PowerShell utilities for:

* live Windows Event Log acquisition
* archived `.evtx` forensic analysis
* timeline reconstruction
* privileged access auditing
* authentication tracking
* Active Directory object monitoring
* persistence detection
* restart attribution analysis
* file server evidence extraction

Depending on the selected script, available capabilities include:

* PowerShell 5.1+
* structured CSV exports
* forensic logging
* GUI-based execution
* PATH-AGNOSTIC archived EVTX processing
* recursive EVTX folder analysis
* live log acquisition and offline forensic workflows

---

<a name="authentication-and-logon-events"></a>

### 🔐 Authentication and Logon Events

```text
4624  Successful Logon
4625  Failed Logon
4634  Logoff
4648  Explicit Credentials Logon
4672  Special Privileges Assigned
4768  Kerberos TGT Request
4769  Kerberos Service Ticket Request
4771  Kerberos Pre-Authentication Failure
4800  Workstation Locked
4801  Workstation Unlocked
```

---

<a name="privileged-access-and-persistence-monitoring"></a>

### 👑 Privileged Access and Persistence Monitoring

```text
4672  Special Privileges Assigned
4698  Scheduled Task Creation
4720  User Account Created
4724  Password Reset
4728  User Added to Security Group
4732  User Added to Local Group
4735  Security Group Modified
4756  User Added to Universal Security Group
7045  Service Installation
```

---

<a name="active-directory-changes-and-object-tracking"></a>

### 🏛 Active Directory Changes and Object Tracking

```text
5136  Directory Object Modified
5137  Directory Object Created
5141  Directory Object Deleted
```

---

<a name="file-server-and-object-access-monitoring"></a>

### 📂 File Server and Object Access Monitoring

```text
4663  Object Access / Deletion Activity
```

Additional forensic extraction workflows support:

* bulk evidence extraction
* EVTX correlation
* file server investigation workflows
* timeline reconstruction

---

<a name="print-monitoring"></a>

### 🖨 Print Monitoring

```text
307  Print Job Activity
```

---

<a name="log-integrity-and-restart-attribution"></a>

### 🛡 Log Integrity and Restart Attribution

```text
1102  Security Log Cleared

6005  Event Log Service Started
6006  Event Log Service Stopped
6008  Unexpected Shutdown
6009  Operating System Version Logged
6013  System Uptime

1074  Planned Shutdown / Restart
1076  Unexpected Shutdown Reason
```

---

<a name="evtx-inventory-and-bulk-analysis"></a>

### 📦 EVTX Inventory and Bulk Analysis

The toolkit also supports:

* full EVTX inventory analysis
* Event ID counting across archived `.evtx` repositories
* recursive evidence scanning
* large-scale forensic event enumeration

---

<a name="how-to-use"></a>

## 🚀 How to Use

<a name="1-execute-the-desired-script"></a>

### 1️⃣ Execute the Desired Script

### GUI Execution

* Right-click → **Run with PowerShell**

### Console Execution

```powershell
powershell.exe -File .\ScriptName.ps1
```

---

<a name="2-choose-the-analysis-mode"></a>

### 2️⃣ Choose the Analysis Mode

### Live Log Mode

* reads directly from Windows Event Logs
* uses live acquisition workflows
* supports Security/System/Operational channels depending on the tool

### Archived EVTX Mode

* analyzes offline `.evtx` files
* supports recursive folder scanning
* supports PATH-AGNOSTIC evidence locations
* accepts `.evtx` files from:
  * local folders
  * mounted forensic images
  * external storage
  * network shares
  * exported evidence repositories

---

<a name="3-review-exported-artifacts"></a>

### 3️⃣ Review Exported Artifacts

| File Type | Purpose |
|---|---|
| `.csv` | Structured analytical evidence |
| `.log` | Execution trace and forensic processing lifecycle |

---

<a name="technical-requirements"></a>

## 🛠 Technical Requirements

<a name="powershell"></a>

### PowerShell

PowerShell **5.1 or later**

```powershell
$PSVersionTable.PSVersion
```

---

<a name="administrative-privileges"></a>

### Administrative Privileges

Scripts should be executed with:

* local Administrator privileges
* or equivalent forensic analyst privileges

---

<a name="microsoft-log-parser-2-2"></a>

### Microsoft Log Parser 2.2

Required by scripts using:

* Log Parser COM
* SQL-style EVTX parsing
* forensic correlation workflows

---

<a name="windows-event-logs"></a>

### Windows Event Logs

Supported evidence sources:

* live Windows Event Logs
* archived `.evtx` files
* exported forensic snapshots

---

<a name="outputs"></a>

## 📊 Outputs

<a name="execution-logs"></a>

### Execution Logs

Execution traces are written to:

```text
C:\Logs-TEMP
```

---

<a name="csv-reports"></a>

### CSV Reports

Structured reports are exported by default to:

```powershell
$env:USERPROFILE\Documents
```

Generated artifacts are suitable for:

* Excel analysis
* forensic timeline reconstruction
* SIEM ingestion
* DFIR workflows
* incident response
* audit evidence support
* administrative investigations

---

<a name="forensic-processing-architecture"></a>

## 🧬 Forensic Processing Architecture

Forensic processing capabilities vary by script. The integrated SQL-first, multi-event evidence reconstruction and schema-mapping architecture is documented in the sibling module; focused tools here may support:

* PATH-AGNOSTIC archived EVTX processing
* string-only EVTX path pipelines
* live acquisition separation
* offline evidence isolation
* recursive EVTX enumeration
* Log Parser COM + Get-WinEvent fallback workflows
* structured forensic normalization
* ordered evidence export schemas

---

<a name="supporting-material"></a>

## 📘 Supporting Material

<a name="academic-reference"></a>

### Academic Reference

### `2017 - Audit of Event Logs - Master's Thesis.pdf`

Provides conceptual background for:

* Windows Event Log auditing
* forensic event reconstruction
* evidence correlation
* security auditing methodologies

---

<a name="print-monitoring-support"></a>

### Print Monitoring Support

### Supporting Files

* `PrintService-Operational-EventLogs.md`
* `PrintService-Operational-EventLogs.reg`

These files assist with:

* enabling PrintService Operational logging
* configuring print auditing
* validating print forensic workflows

---

<a name="operational-recommendations"></a>

## 💡 Operational Recommendations

For enterprise and forensic deployments:

* preserve original `.evtx` files
* maintain evidence chain-of-custody
* centralize `.csv` and `.log` artifacts
* use archived EVTX mode for retrospective investigations
* use live mode for triage and recurring audits
* validate execution policy before running scripts
* preserve original timestamps and metadata
* avoid modifying source evidence repositories

---

<a name="intended-usage"></a>

## ⚖️ Intended Usage

This toolkit is intended for:

* DFIR
* Windows security auditing
* Active Directory investigations
* privileged access monitoring
* insider threat investigations
* administrative auditing
* incident response
* forensic evidence reconstruction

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
