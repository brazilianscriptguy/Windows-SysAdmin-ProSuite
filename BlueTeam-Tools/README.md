<div align="center">

# BlueTeam-Tools

### DFIR · Forensic Readiness · Security Visibility

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Release Assets](https://img.shields.io/badge/Release%20Assets-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview) [![Core Capabilities](https://img.shields.io/badge/Core%20Capabilities-3978AD?style=flat-square)](#core-capabilities) [![Script Categories & Architecture](https://img.shields.io/badge/Script%20Categories%20%26%20Architecture-3978AD?style=flat-square)](#script-categories-architecture) [![Scope & Target Audience](https://img.shields.io/badge/Scope%20%26%20Target%20Audience-3978AD?style=flat-square)](#scope-target-audience) [![Requirements & Environment](https://img.shields.io/badge/Requirements%20%26%20Environment-3978AD?style=flat-square)](#requirements-environment) [![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started) [![Integration & Interoperability](https://img.shields.io/badge/Integration%20%26%20Interoperability-3978AD?style=flat-square)](#integration-interoperability) [![Support & Community](https://img.shields.io/badge/Support%20%26%20Community-3978AD?style=flat-square)](#support-community) [![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Only collect or analyze data within an authorized scope. Protect evidence, preserve original artifacts and obtain explicit approval before remediation.

<a name="overview"></a>

## 🧭 Overview

![Purpose](https://img.shields.io/badge/Purpose-Forensic%20Operations-3978AD?style=for-the-badge&labelColor=244E74) ![Design](https://img.shields.io/badge/Design-Auditable-238636?style=for-the-badge&labelColor=1A6329) ![Execution](https://img.shields.io/badge/Execution-Deterministic-7B49AE?style=for-the-badge&labelColor=4D2E76)

The **BlueTeam-Tools Suite** is a **forensic-grade PowerShell toolkit** designed for **Blue Team**, **DFIR**, and **Cybersecurity Operations** within Windows enterprise and public-sector environments.

The suite is organized into **four peer folders**: endpoint protection (pending operational validation), targeted event monitoring, integrated forensic reconstruction, and incident response. It provides **repeatable**, **auditable**, and **incident-ready** tooling to support:

- Live-response operations  
- Event correlation and threat hunting  
- Evidence collection and forensic readiness  
- Security posture validation and audit support  

All tools follow the same engineering principles applied across **Windows-SysAdmin-ProSuite**:  
**deterministic execution, structured logging, and governance alignment**.

---

<a name="core-capabilities"></a>

## 🧪 Core Capabilities

![Forensics](https://img.shields.io/badge/Forensics-Ready-black?style=for-the-badge&labelColor=244E74) ![Logging](https://img.shields.io/badge/Logging-Structured-238636?style=for-the-badge&labelColor=1A6329) ![Reports](https://img.shields.io/badge/Reports-CSV%20%7C%20LOG-informational?style=for-the-badge&labelColor=244E74) ![GUI](https://img.shields.io/badge/GUI-Available-7B49AE?style=for-the-badge&labelColor=4D2E76)

- 🔍 **Forensic Automation**  
  Extraction of Windows Event Logs, registry artifacts, network sessions, user activity, and volatile system state.

- 🛡️ **Incident Response Support**  
  Live-response data capture, evidence preservation, and correlation during active or post-incident scenarios.

- 📊 **Security Visibility & Auditability**  
  Policy validation, configuration auditing, and exportable `.csv` / `.log` artifacts suitable for compliance and investigations.

---

<a name="script-categories-architecture"></a>

## 🧩 Script Categories & Architecture

![Architecture](https://img.shields.io/badge/Architecture-Modular-008080?style=for-the-badge&labelColor=244E74) ![Integration](https://img.shields.io/badge/Integration-IR%20Pipelines-4B0082?style=for-the-badge&labelColor=244E74) ![Structure](https://img.shields.io/badge/Structure-Folder%20Based-2F4F4F?style=for-the-badge&labelColor=244E74)

| Component | Operational purpose |
| --- | --- |
| [![Endpoint-Protection](https://img.shields.io/badge/Endpoint--Protection-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./Endpoint-Protection/README.md) | Endpoint security and containment tooling; initial upload pending operational validation. Separate from forensic evidence collection. |
| [![EventLogMonitoring](https://img.shields.io/badge/EventLogMonitoring-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./EventLogMonitoring/README.md) | Focused event-specific auditing, live/archived log analysis, EVTX counting, and supporting log-management utilities. |
| [![Integrated-Forensic-Toolset](https://img.shields.io/badge/Integrated--Forensic--Toolset-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./Integrated-Forensic-Toolset/README.md) | Integrated EVTX evidence reconstruction, multi-event timelines, identity correlation, SQL-first parsing and schema intelligence. |
| [![IncidentResponse](https://img.shields.io/badge/IncidentResponse-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](./IncidentResponse/README.md) | Browser-artifact collection and offline email analysis; legacy destructive maintenance is explicitly separated from evidence preservation. |

> Folder structure reflects **operational separation**, not execution order.

---

<a name="scope-target-audience"></a>

## 🏛️ Scope & Target Audience

![Audience](https://img.shields.io/badge/Audience-Blue%20Team-orange?style=for-the-badge&labelColor=244E74) ![Audience](https://img.shields.io/badge/Audience-DFIR-darkred?style=for-the-badge&labelColor=244E74) ![Audience](https://img.shields.io/badge/Audience-Public%20Sector-0047AB?style=for-the-badge&labelColor=244E74) ![Audience](https://img.shields.io/badge/Audience-Enterprise%20SOC-2E8B57?style=for-the-badge&labelColor=244E74)

Designed for professionals operating in:

- Security Operations Centers (SOC)
- Digital Forensics & Incident Response (DFIR)
- Identity & Access Management investigations
- Compliance, audit, and governance workflows
- Public-sector and regulated environments

---

<a name="requirements-environment"></a>

## ⚙️ Requirements & Environment

![PS](https://img.shields.io/badge/PowerShell-Minimum%205.1-3975C6?style=for-the-badge&logo=powershell&labelColor=224D87&logoColor=white) ![Privileges](https://img.shields.io/badge/Privileges-Administrator-critical?style=for-the-badge&labelColor=244E74) ![Compatibility](https://img.shields.io/badge/Compatibility-Windows%20Native-238636?style=for-the-badge&labelColor=1A6329)

- **PowerShell**  
  Minimum **5.1** (PowerShell 7+ supported)

```powershell
$PSVersionTable.PSVersion
```

- **Administrative Privileges**  
  Required to access protected system artifacts.

- **RSAT (when applicable)**

```powershell
Get-WindowsCapability -Name RSAT* -Online
```

- **Execution Policy (session-scoped)**

```powershell
Get-ExecutionPolicy -List
```

- **Optional Modules**  
  `ActiveDirectory`, `Defender`, `DHCPServer`

---

<a name="getting-started"></a>

## 🚀 Getting Started

![Clone](https://img.shields.io/badge/Access-Git%20Clone-181717?style=for-the-badge&logo=github&labelColor=161B22&logoColor=white) ![Workflow](https://img.shields.io/badge/Workflow-Review%20→%20Execute-3978AD?style=for-the-badge&labelColor=244E74)

```powershell
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
cd Windows-SysAdmin-ProSuite/BlueTeam-Tools
```

**Recommended workflow:**

| Step | Action |
| --- | --- |
| Select | Choose EventLogMonitoring for focused event auditing, Integrated-Forensic-Toolset for correlated EVTX evidence, or IncidentResponse for response and collection utilities. Endpoint-Protection is under operational review. |
| Review | Read the selected module README, script prerequisites, evidence sources, and privilege requirements. |
| Execute | Run the chosen tool within the authorized scope; distinguish live acquisition from offline evidence analysis. |
| Validate | Review exported `.log` and `.csv` artifacts, record collection context, and preserve original evidence. |  

> ⚠️ Always validate execution context before running in production or investigative environments.

---

<a name="integration-interoperability"></a>

## 🔗 Integration & Interoperability

![Integration](https://img.shields.io/badge/Integration-GPO-3978AD?style=for-the-badge&labelColor=244E74) ![Integration](https://img.shields.io/badge/Integration-Scheduled%20Tasks-4682B4?style=for-the-badge&labelColor=244E74) ![Integration](https://img.shields.io/badge/Integration-SIEM-informational?style=for-the-badge&labelColor=244E74)

BlueTeam tools are designed to integrate with:

- Incident response playbooks  
- GPO-based execution models  
- Scheduled forensic snapshots  
- SIEM ingestion pipelines  
- Compliance and audit evidence chains  

---

<a name="support-community"></a>

## 🤝 Support & Community

[![Suite Contact & Support](https://img.shields.io/badge/Suite%20Contact%20%26%20Support-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/README.md#support)

---

> 🛡️ _BlueTeam-Tools Suite is engineered for environments where **forensics, response, governance, and auditability converge**._

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

Submit focused changes or reproducible issues with sanitized evidence; report security concerns privately and retain license and citation attribution.

[![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) [![Issues](https://img.shields.io/badge/Issues-8957E5?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=for-the-badge&logo=open-source-initiative&logoColor=white&labelColor=256D24)](../LICENSE.txt) [![Citation](https://img.shields.io/badge/Citation-1682D4?style=for-the-badge&logo=zenodo&logoColor=white&labelColor=115A91)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
