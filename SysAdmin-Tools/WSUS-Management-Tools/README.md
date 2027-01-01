<div align="center">

# WSUS-Management-Tools

### WSUS Management Tools

[![WSUS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/WSUS-Management-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/WSUS-Management-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/WSUS-Management-Tools) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=WSUS-Management-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Capabilities](https://img.shields.io/badge/Key%20Capabilities-3978AD?style=flat-square)](#key-capabilities)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Script Inventory](https://img.shields.io/badge/Script%20Inventory-3978AD?style=flat-square)](#script-inventory)
[![Usage (Recommended Workflow)](https://img.shields.io/badge/Usage%20(Recommended%20Workflow)-3978AD?style=flat-square)](#usage-recommended-workflow)
[![Output Structure](https://img.shields.io/badge/Output%20Structure-3978AD?style=flat-square)](#output-structure)
[![Corporate Operational Best Practices](https://img.shields.io/badge/Corporate%20Operational%20Best%20Practices-3978AD?style=flat-square)](#corporate-operational-best-practices)
[![Optional Policy: Legacy Platform Decline (Allowlist-Based)](https://img.shields.io/badge/Optional%20Policy%3A%20Legacy%20Platform%20Decline%20(Allowlist--Based)-3978AD?style=flat-square)](#optional-policy-legacy-platform-decline-allowlist-based)
[![Security & Scheduling](https://img.shields.io/badge/Security%20%26%20Scheduling-3978AD?style=flat-square)](#security-scheduling)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Verify WSUS endpoint, WID/SQL instance, database backups and update classification. Separate assessment from decline, cleanup or reindex operations and verify results in a controlled maintenance window.

<a name="overview"></a>

## 📝 Overview

The **WSUS Management Tools** suite delivers an enterprise-grade, fully auditable **PowerShell GUI solution** for managing **Windows Server Update Services (WSUS)**, including structured maintenance of **SUSDB** on both **Windows Internal Database (WID)** and full **SQL Server** deployments.

This repository follows the same **GUI standards, logging model, execution safeguards, and operational patterns** used across **Windows-SysAdmin-ProSuite**. It is designed for corporate environments requiring:

* Repeatable execution
* Deterministic sequencing
* Safe defaults
* Guardrails against destructive actions
* Clear audit trails and structured logs

---

✅ **Current Flagship (All-in-One Tool)**
`Maintenance-WSUS-Admin-Tool.ps1`

A hardened, consolidated GUI that integrates:

* Preflight validation
* Environment inventory
* Decline routines
* Cleanup execution
* SUSDB/WID SQL maintenance
* Enterprise-grade sequencing controls

**Hardened Branch Includes:**

* Database-first execution pipeline
* Resilient cleanup (timeout-aware continuation)
* StrictMode-compliant UI configuration handling

---

<a name="key-capabilities"></a>

## ✅ Key Capabilities

### 🧰 Unified WSUS Maintenance GUI

* Single consolidated tool for:

  * Preflight validation
  * Inventory export
  * Decline & cleanup operations
  * SQL script generation
  * SUSDB maintenance
* Safe-by-default execution model
* Explicit logging boundaries and deterministic flow

---

### 🔎 Preflight & WSUS API Validation (Hardened)

Automatic validation and discovery of:

* `Microsoft.UpdateServices.Administration.dll`
* `UpdateServices` PowerShell module (when present)

Includes:

* WSUS Admin API connectivity validation (server / port / SSL)
* Service validation:

  * `W3SVC`
  * `WSUSService`
* IIS Application Pool validation:

  * `WsusPool` (start-only by default; recycle is opt-in)

---

### 🧾 Environment Inventory (Exportable & Auditable)

Exports structured **JSON + CSV summaries** capturing:

* WSUS endpoint (server / port / SSL)
* WSUS Admin API readiness
* `wsusutil.exe` detection
* `sqlcmd.exe` detection
* WID / SQL connectivity validation
* IIS and service states
* Configured WSUS paths

Designed for compliance evidence and operational auditing.

---

### 🧹 Decline & Cleanup Workflow (Wizard-Aligned)

Decline routines (policy-driven):

* Unapproved updates (older-than threshold)
* Expired updates
* Superseded updates
* Optional legacy platform declines (allowlist-based policy)

WSUS Cleanup Wizard-aligned operations:

* Obsolete updates (**timeout-aware**)
* Unneeded content files
* Obsolete computers
* Optional compression (guarded execution)

> ⚠️ Note: `CleanupObsoleteUpdates` may legitimately time out on large SUSDB/WID deployments.
> The tool logs the timeout event and continues safely with remaining selected actions.

---

### 🗄️ SUSDB Health & Performance (WID / SQL Server)

Structured SQL maintenance scripts generated for repeatable database optimization:

* `wsus-verify-fragmentation.sql` — Fragmentation visibility and recommendations
* `wsus-reindex-smart.sql` — Dynamic REORGANIZE (<30%) vs REBUILD (≥30%)
* `SUSDB-WID-IndexMaintenance-Reindex-UpdateStats.sql` — Full enterprise maintenance (Microsoft-recommended indexes + dynamic reindex + statistics update)
* `wsusdbmaintenance-classic.sql` — Optional legacy maintenance routine

Database integrity validation:

* `DBCC CHECKDB (SUSDB) WITH NO_INFOMSGS`

Execution model:

* Uses `sqlcmd.exe` with robust argument quoting
* Prevents command parsing failures in scheduled or automated contexts

---

### 🧠 Enterprise Execution Model Enhancements

**Database-first pipeline (recommended for large environments):**

1. SUSDB index maintenance
2. WSUS cleanup operations
3. Decline routines

Additional architectural improvements:

* Single WSUS server connection per execution cycle (connection reuse)
* Per-action timeout handling
* No aggressive IIS AppPool recycling during long maintenance
* StrictMode-safe UI configuration persistence

---

### 📊 Logging, Reports & Deterministic Outputs

Default session log:

```text
C:\Logs-TEMP\WSUS-GUI\Logs\Maintenance-WSUS-Admin-Tool.log
```

Includes:

* Structured INFO / WARN / ERROR boundaries
* Timestamped inventory exports
* Predictable output paths
* Clear failure visibility

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

### 1️⃣ PowerShell

* Windows PowerShell **5.1+** (recommended on WSUS host)

```powershell
$PSVersionTable.PSVersion
```

---

### 2️⃣ Administrator Privileges

* Execution must be elevated
* Required for:

  * WSUS Admin API operations
  * IIS interaction
  * Database tasks

---

### 3️⃣ WSUS Administration Components

Required:

* `Microsoft.UpdateServices.Administration.dll`

Default location:

```text
C:\Program Files\Update Services\Api\
```

---

### 4️⃣ SQLCMD Utilities (Required for SUSDB Maintenance)

Required to query WID or SQL Server.

Typical WID named pipe:

```text
np:\\.\pipe\MICROSOFT##WID\tsql\query
```

`sqlcmd.exe` must be:

* Installed (ODBC 17/18 Client SDK commonly used)
* Available in system `PATH`

---

### 5️⃣ Execution Policy (Verify Effective Policy)

```powershell
Get-ExecutionPolicy -List
```

---

<a name="script-inventory"></a>

## 📜 Script Inventory

| Script                              | Purpose                                                                                                                                                                                          |
| ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `Check-WSUS-AdminAssembly.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/Check-WSUS-AdminAssembly.ps1)    | Validates availability and loading of the Microsoft WSUS Administration assembly required for WSUS API operations.                                                                               |
| `Generate-WSUS-ReindexScript.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/Generate-WSUS-ReindexScript.ps1) | Generates SQL reindexing and database-maintenance scripts for WSUS SUSDB optimization.                                                                                                           |
| `Inventory-WSUS-Environment.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/Inventory-WSUS-Environment.ps1)  | Inventories the WSUS environment and collects operational information about the server, services, database, and supporting components.                                                           |
| `Inventory-WSUSConfigs-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/Inventory-WSUSConfigs-Tool.ps1)  | Collects WSUS configuration, patch status, and repository metrics for administration and auditing.                                                                                               |
| `Maintenance-WSUS-Admin-Tool.ps1` [![View](https://img.shields.io/badge/View-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/WSUS-Management-Tools/Maintenance-WSUS-Admin-Tool.ps1) | Consolidated enterprise WSUS GUI: preflight validation, inventory export, decline & cleanup operations, SQL generation, SUSDB maintenance (WID/SQL), sequencing controls, and safety guardrails. |

### Tool Roles

* **`Maintenance-WSUS-Admin-Tool.ps1`** — Primary all-in-one administration and maintenance interface
* **`Check-WSUS-AdminAssembly.ps1`** — WSUS Administration API prerequisite validation
* **`Generate-WSUS-ReindexScript.ps1`** — SUSDB reindexing and SQL maintenance generation
* **`Inventory-WSUS-Environment.ps1`** — Infrastructure and operational environment discovery
* **`Inventory-WSUSConfigs-Tool.ps1`** — WSUS configuration, update, and repository inventory

---

<a name="usage-recommended-workflow"></a>

## 🚀 Usage (Recommended Workflow)

1. Copy the required WSUS management scripts to the WSUS host
2. Run **as Administrator**
3. Use the supporting tools as required to validate and inventory the environment:

   * `Check-WSUS-AdminAssembly.ps1`
   * `Inventory-WSUS-Environment.ps1`
   * `Inventory-WSUSConfigs-Tool.ps1`
4. Launch `Maintenance-WSUS-Admin-Tool.ps1`
5. Confirm:

   * WSUS Server (default: local FQDN)
   * Port (default: 8530)
   * SSL setting (if applicable)
6. Execute **Preflight**
7. Review inventory exports
8. Run database and WSUS maintenance steps
9. Review logs and generated SQL output

---

<a name="output-structure"></a>

## 📁 Output Structure

Default base directory:

```text
C:\Logs-TEMP\WSUS-GUI\
├── Logs\
│   ├── Maintenance-WSUS-Admin-Tool.log
│   └── Inventory\
│       ├── wsus-inventory-YYYYMMDD-HHMMSS.json
│       └── wsus-inventory-summary-YYYYMMDD-HHMMSS.csv
├── Scripts\
│   └── SUSDB\
│       ├── wsus-verify-fragmentation.sql
│       ├── wsus-reindex-smart.sql
│       ├── SUSDB-WID-IndexMaintenance-Reindex-UpdateStats.sql
│       └── wsusdbmaintenance-classic.sql
└── settings.json
```

Optional SQL generation path:

```text
C:\Scripts\SUSDB\
├── wsus-verify-fragmentation.sql
├── wsus-reindex-smart.sql
├── SUSDB-WID-IndexMaintenance-Reindex-UpdateStats.sql
└── wsusdbmaintenance-classic.sql
```

---

<a name="corporate-operational-best-practices"></a>

## 💡 Corporate Operational Best Practices

* Schedule maintenance during off-peak hours
* Recommended order for large SUSDB/WID environments:

  * Database maintenance → WSUS cleanup → Decline routines
* Maintain backups before database maintenance
* Restrict execution to WSUS administrators
* Post-maintenance validation:

  * WSUS console responsiveness
  * Sync health
  * Client reporting behavior

---

<a name="optional-policy-legacy-platform-decline-allowlist-based"></a>

## 🧩 Optional Policy: Legacy Platform Decline (Allowlist-Based)

Declining legacy platform updates requires strict allowlisting.

If enabled:

* Must use approved product/classification patterns
* Must enforce maximum decline cap
* Should always log declined update IDs

---

<a name="security-scheduling"></a>

## 🔒 Security & Scheduling

* Task Scheduler compatible
* GPO startup compatible (machine context)
* Headless-friendly deterministic execution model
* No `Get-Credential` dependency
* Designed for enterprise auditability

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
