<div align="center">

# BlueTeam-Tools

### DFIR · Forensic Readiness · Security Visibility

[![BlueTeam-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/BlueTeam-Tools.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=BlueTeam-Tools) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Core Capabilities](https://img.shields.io/badge/Core%20Capabilities-3978AD?style=flat-square)](#core-capabilities)
[![Script Categories & Architecture](https://img.shields.io/badge/Script%20Categories%20%26%20Architecture-3978AD?style=flat-square)](#script-categories-architecture)
[![Scope & Target Audience](https://img.shields.io/badge/Scope%20%26%20Target%20Audience-3978AD?style=flat-square)](#scope-target-audience)
[![Requirements & Environment](https://img.shields.io/badge/Requirements%20%26%20Environment-3978AD?style=flat-square)](#requirements-environment)
[![Getting Started](https://img.shields.io/badge/Getting%20Started-3978AD?style=flat-square)](#getting-started)
[![Integration & Interoperability](https://img.shields.io/badge/Integration%20%26%20Interoperability-3978AD?style=flat-square)](#integration-interoperability)
[![Support & Community](https://img.shields.io/badge/Support%20%26%20Community-3978AD?style=flat-square)](#support-community)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Only collect or analyze data within an authorized scope. Protect evidence, preserve original artifacts and obtain explicit approval before remediation.

<a name="overview"></a>

## 🧭 Overview

![Purpose](https://img.shields.io/badge/Purpose-Forensic%20Operations-blue?style=for-the-badge)
![Design](https://img.shields.io/badge/Design-Auditable-success?style=for-the-badge)
![Execution](https://img.shields.io/badge/Execution-Deterministic-6A5ACD?style=for-the-badge)

The **BlueTeam-Tools Suite** is a **forensic-grade PowerShell toolkit** designed for **Blue Team**, **DFIR**, and **Cybersecurity Operations** within Windows enterprise and public-sector environments.

The suite is organized into **three peer operational modules**: targeted event monitoring, integrated forensic reconstruction, and incident response. It provides **repeatable**, **auditable**, and **incident-ready** tooling to support:

- Live-response operations  
- Event correlation and threat hunting  
- Evidence collection and forensic readiness  
- Security posture validation and audit support  

All tools follow the same engineering principles applied across **Windows-SysAdmin-ProSuite**:  
**deterministic execution, structured logging, and governance alignment**.

---

<a name="core-capabilities"></a>

## 🧪 Core Capabilities

![Forensics](https://img.shields.io/badge/Forensics-Ready-black?style=for-the-badge)
![Logging](https://img.shields.io/badge/Logging-Structured-success?style=for-the-badge)
![Reports](https://img.shields.io/badge/Reports-CSV%20%7C%20LOG-informational?style=for-the-badge)
![GUI](https://img.shields.io/badge/GUI-Available-blueviolet?style=for-the-badge)

- 🔍 **Forensic Automation**  
  Extraction of Windows Event Logs, registry artifacts, network sessions, user activity, and volatile system state.

- 🛡️ **Incident Response Support**  
  Live-response data capture, evidence preservation, and correlation during active or post-incident scenarios.

- 📊 **Security Visibility & Auditability**  
  Policy validation, configuration auditing, and exportable `.csv` / `.log` artifacts suitable for compliance and investigations.

---

<a name="script-categories-architecture"></a>

## 🧩 Script Categories & Architecture

![Architecture](https://img.shields.io/badge/Architecture-Modular-008080?style=for-the-badge)
![Integration](https://img.shields.io/badge/Integration-IR%20Pipelines-4B0082?style=for-the-badge)
![Structure](https://img.shields.io/badge/Structure-Folder%20Based-2F4F4F?style=for-the-badge)

| Component | Operational purpose | Documentation |
| --- | --- | --- |
| [![EventLogMonitoring](https://img.shields.io/badge/EventLogMonitoring-3978AD?style=for-the-badge)](./EventLogMonitoring/) | Focused event-specific auditing, live/archived log analysis, EVTX counting, and supporting log-management utilities. | [![README](https://img.shields.io/badge/README-0A66C2?style=for-the-badge&logo=github&logoColor=white)](./EventLogMonitoring/README.md) |
| [![Integrated-Forensic-Toolset](https://img.shields.io/badge/Integrated--Forensic--Toolset-6A5ACD?style=for-the-badge)](./Integrated-Forensic-Toolset/) | Integrated EVTX evidence reconstruction, multi-event timelines, identity correlation, SQL-first parsing and schema intelligence. | [![README](https://img.shields.io/badge/README-0A66C2?style=for-the-badge&logo=github&logoColor=white)](./Integrated-Forensic-Toolset/README.md) |
| [![IncidentResponse](https://img.shields.io/badge/IncidentResponse-B45C26?style=for-the-badge)](./IncidentResponse/) | Live-response and post-incident utilities for volatile artifacts, active sessions, system metadata and threat indicators. | [![README](https://img.shields.io/badge/README-0A66C2?style=for-the-badge&logo=github&logoColor=white)](./IncidentResponse/README.md) |

> Folder structure reflects **operational separation**, not execution order.

---

<a name="scope-target-audience"></a>

## 🏛️ Scope & Target Audience

![Audience](https://img.shields.io/badge/Audience-Blue%20Team-orange?style=for-the-badge)
![Audience](https://img.shields.io/badge/Audience-DFIR-darkred?style=for-the-badge)
![Audience](https://img.shields.io/badge/Audience-Public%20Sector-0047AB?style=for-the-badge)
![Audience](https://img.shields.io/badge/Audience-Enterprise%20SOC-2E8B57?style=for-the-badge)

Designed for professionals operating in:

- Security Operations Centers (SOC)
- Digital Forensics & Incident Response (DFIR)
- Identity & Access Management investigations
- Compliance, audit, and governance workflows
- Public-sector and regulated environments

---

<a name="requirements-environment"></a>

## ⚙️ Requirements & Environment

![PS](https://img.shields.io/badge/PowerShell-Minimum%205.1-5391FE?style=for-the-badge&logo=powershell)
![Privileges](https://img.shields.io/badge/Privileges-Administrator-critical?style=for-the-badge)
![Compatibility](https://img.shields.io/badge/Compatibility-Windows%20Native-success?style=for-the-badge)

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

![Clone](https://img.shields.io/badge/Access-Git%20Clone-181717?style=for-the-badge&logo=github)
![Workflow](https://img.shields.io/badge/Workflow-Review%20→%20Execute-blue?style=for-the-badge)

```powershell
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
cd Windows-SysAdmin-ProSuite/BlueTeam-Tools
```

**Recommended workflow:**

| Step | Action |
| --- | --- |
| Select | Choose EventLogMonitoring for focused event auditing, Integrated-Forensic-Toolset for correlated EVTX evidence, or IncidentResponse for response and collection utilities. |
| Review | Read the selected module README, script prerequisites, evidence sources, and privilege requirements. |
| Execute | Run the chosen tool within the authorized scope; distinguish live acquisition from offline evidence analysis. |
| Validate | Review exported `.log` and `.csv` artifacts, record collection context, and preserve original evidence. |  

> ⚠️ Always validate execution context before running in production or investigative environments.

---

<a name="integration-interoperability"></a>

## 🔗 Integration & Interoperability

![Integration](https://img.shields.io/badge/Integration-GPO-blue?style=for-the-badge)
![Integration](https://img.shields.io/badge/Integration-Scheduled%20Tasks-4682B4?style=for-the-badge)
![Integration](https://img.shields.io/badge/Integration-SIEM-informational?style=for-the-badge)

BlueTeam tools are designed to integrate with:

- Incident response playbooks  
- GPO-based execution models  
- Scheduled forensic snapshots  
- SIEM ingestion pipelines  
- Compliance and audit evidence chains  

---

<a name="support-community"></a>

## 🤝 Support & Community

[![Email](https://img.shields.io/badge/Email-luizhamilton.lhr@gmail.com-D14836?style=for-the-badge&logo=gmail)](mailto:luizhamilton.lhr@gmail.com)
[![Patreon](https://img.shields.io/badge/Support-Patreon-red?style=for-the-badge&logo=patreon)](https://patreon.com/brazilianscriptguy)
[![BuyMeACoffee](https://img.shields.io/badge/Support-Buy%20Me%20a%20Coffee-yellow?style=for-the-badge&logo=buymeacoffee)](https://buymeacoffee.com/brazilianscriptguy)
[![Ko-fi](https://img.shields.io/badge/Support-Ko--fi-blue?style=for-the-badge&logo=kofi)](https://ko-fi.com/brazilianscriptguy)
[![GoFundMe](https://img.shields.io/badge/Support-GoFundMe-green?style=for-the-badge&logo=gofundme)](https://gofundme.com/f/brazilianscriptguy)

---

> 🛡️ _BlueTeam-Tools Suite is engineered for environments where **forensics, response, governance, and auditability converge**._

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
