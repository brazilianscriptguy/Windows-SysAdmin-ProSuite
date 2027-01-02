<div align="center">

# ITSM-Templates-WKS

### Enterprise Workstation Standardization · Windows 10/11 · PowerShell Automation

[![ITSM-Templates-WKS](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-WKS.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS) [![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](../README.md) [![PowerShell](https://img.shields.io/badge/Windows%20PowerShell-5.1-3978AD?style=for-the-badge&logo=powershell&logoColor=white)](ITSM-Templates-WKS.ps1) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](../LICENSE.txt)

</div>

[![Architecture](https://img.shields.io/badge/Architecture-3978AD?style=flat-square)](#architecture) [![Deployment](https://img.shields.io/badge/Deployment-3978AD?style=flat-square)](#deployment) [![Configuration](https://img.shields.io/badge/Configuration-3978AD?style=flat-square)](#configuration) [![Validation](https://img.shields.io/badge/Validation-3978AD?style=flat-square)](#validation) [![Support](https://img.shields.io/badge/Support-3978AD?style=flat-square)](#standalone-support)

## Overview

ITSM-Templates-WKS is the public, US-English workstation provisioning model maintained by BrazilianScriptGuy. The next-generation design replaces the HTA/VBScript-driven preparation workflow with phase-aware PowerShell, reusable components, profile-driven enterprise settings, explicit execution gates, and SHA-256 package verification.

> [!IMPORTANT]
> This is the 2027.03 remediation candidate, not a certified production release. Read the [![2027.03 operational addendum](https://img.shields.io/badge/2027.03%20operational%20addendum-3978AD?style=flat-square&logo=github&logoColor=white)](Assets/MainDocs/2027-03-Remediation-Addendum.md) before using the January 2027 guide. Validate on supported Windows 10 (ESU or supported servicing channel where applicable) and Windows 11 client builds before broad deployment. Use a trusted local package, an approved deployment profile, and an administrator-approved recovery plan.

## Architecture

| Layer | Purpose | Source |
| --- | --- | --- |
| Operator console | Phase-aware WinForms UI, hostname preparation, controlled reboot, evidence | [![Console](https://img.shields.io/badge/Console-3978AD?style=for-the-badge&logo=powershell)](ITSM-Templates-WKS.ps1) |
| Before domain join | Eligibility, baseline application, convergence | [![Pre--domain](https://img.shields.io/badge/Pre--domain-3978AD?style=for-the-badge)](BeforeJoinDomain/) |
| After domain join | Forest, secure channel, DNS, Group Policy and CA/WSUS checks | [![Post--domain](https://img.shields.io/badge/Post--domain-3978AD?style=for-the-badge)](AfterJoinDomain/) |
| Components | Security, network, hostname, appearance, PKI, WSUS and package integrity | [![Scripts](https://img.shields.io/badge/Scripts-3978AD?style=for-the-badge)](Assets/Scripts/) |
| Configuration | Explicit opt-in for organization-specific settings | [![Profile](https://img.shields.io/badge/Profile-3978AD?style=for-the-badge)](Config/Deployment.example.json) |
| Integrity | All shipped module files SHA-256 checks | [![Manifest](https://img.shields.io/badge/Manifest-3978AD?style=for-the-badge)](MANIFEST-SHA256.json) |
| L1 procedure | Preparation, validation and escalation | [![Guide](https://img.shields.io/badge/Operator%20Guide-3978AD?style=for-the-badge)](PREPARATION-ITSM-Templates-L1.html) |

## Deployment

| Gate | Procedure | Conditions |
| --- | --- | --- |
| 1 | Validate pre-domain | Local elevated Windows PowerShell; standalone workstation; reviewed package |
| 2 | Apply pre-domain | Explicit confirmation or CLI `-Apply`; local console |
| 3 | Validate convergence | Required settings and configured hostname checked; reboot only if needed |
| 4 | Validate post-domain | Join separately with delegated authorization; expected forest and secure channel checked |
| 5 | Apply post-domain | Refresh DNS registration and computer GPO, then validate again |

Copy the complete module to an administrator-controlled local directory. Keep the external deployment profile outside the repository and ensure it is writable only by authorized administrators.

```powershell
# Run in an elevated Windows PowerShell 5.1 console.
$env:ITSM_WKS_PROFILE = 'C:\Deployment\ITSM-Profile.json'
.\ITSM-Templates-WKS.ps1
```

The same workflow is available from the CLI:

```powershell
.\BeforeJoinDomain\Test-ITSMTemplates-PreDomain.ps1
.\BeforeJoinDomain\Invoke-ITSMTemplates-PreDomain.ps1 -Apply
.\Assets\Scripts\ComputerName\Set-PreDomainComputerName.ps1 -NewComputerName MIADSALESO11704
.\BeforeJoinDomain\Test-ITSMTemplates-PreDomainConvergence.ps1
# Restart deliberately if needed, then join the domain using authorized procedures.
.\AfterJoinDomain\Test-ITSMTemplates-PostDomain.ps1
.\AfterJoinDomain\Invoke-ITSMTemplates-PostDomain.ps1 -Apply
```

## Configuration

| Setting | Default/behavior |
| --- | --- |
| Expected forest | Reserved nonproduction example `ad.brazilianscriptguy.example`; replace before post-domain operations |
| Hostname | 15 uppercase ASCII letters/digits, not digits only; configurable length up to 15 |
| UAC and firewall | Enabled; no Defender disablement |
| Remote Desktop | Preserved unless explicitly enabled with restricted remote addresses; NLA required |
| Network | Audit only; no adapter reset, DNS server overwrite or IP release |
| Hosts | Disabled by default; explicit payload in a managed block; backup and hash-aware verification |
| Corporate CA | Disabled; operator-supplied public root certificate and independently verified SHA-256 |
| WSUS | Disabled until an approved HTTPS URL is provided; identity reset and detection are separate opt-ins |
| Appearance | Disabled by default; locally generated neutral BrazilianScriptGuy assets; layouts staged for supported GPO/MDM delivery |
| Legacy application ACL | Disabled unless an explicit path and AD group SID are provided; Modify, not Everyone FullControl |

Neither domain joining nor unjoining is performed by this provisioning pipeline. A controlled restart is a separate operator action. The source package's environment-specific policies are not copied into the public edition.

## Validation

| Layer | What to verify |
| --- | --- |
| Package | Manifest hashes, required files and download provenance |
| Pre-domain | Client eligibility, firewall, UAC, SMB, hostname and selected profile settings |
| Post-domain | Expected forest, DC locator, secure channel, DNS, effective Group Policy and selected PKI/WSUS controls |
| Evidence | Transcripts in `%ProgramData%\BrazilianScriptGuy-ITSM-Templates-WKS\Logs`; state and selected backups below the same protected root |
| Pilot | Fresh image, optional profiles, RDP recovery, hostname reboot, domain join, current/new user appearance and effective management policy |

[![Test Plan](https://img.shields.io/badge/Test%20Plan-3978AD?style=for-the-badge)](Tests/README.md) [![Migration Notes](https://img.shields.io/badge/Migration%20Notes-3978AD?style=for-the-badge)](Assets/MainDocs/Migration-Guide.md)

## Operational Documentation

| Reference | Purpose |
| --- | --- |
| [![Application Guide](https://img.shields.io/badge/Application%20Guide-3978AD?style=for-the-badge)](Assets/MainDocs/CheckListOrigin/ITSM-Templates-WKS-Application-Guide.md) | 2027.02 · Ten units, 24 Linux subsections, 37-page US-English guide · [![PDF](https://img.shields.io/badge/PDF-B23A48?style=for-the-badge)](JANUARY-01-2027-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.pdf) [![DOCX](https://img.shields.io/badge/DOCX-2456A6?style=for-the-badge)](Assets/MainDocs/CheckListOrigin/JANUARY-01-2027-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.docx) |
| [![Operational Checklist](https://img.shields.io/badge/Operational%20Checklist-3978AD?style=for-the-badge)](Assets/MainDocs/CheckListOrigin/ITSM-Templates-WKS-Operational-Checklist.md) | Pilot preparation and acceptance evidence · [![PDF](https://img.shields.io/badge/PDF-3978AD?style=flat-square&logo=github&logoColor=white)](Assets/MainDocs/CheckListOrigin/ITSM-Templates-WKS-Operational-Checklist.pdf) |
| [![File Reconciliation](https://img.shields.io/badge/File%20Reconciliation-3978AD?style=for-the-badge)](Assets/MainDocs/File-Migration-Reconciliation.csv) | Disposition of all 129 source files |
| [![Registry Reconciliation](https://img.shields.io/badge/Registry%20Reconciliation-3978AD?style=for-the-badge)](Assets/MainDocs/Registry-Policy-Reconciliation.csv) | Inventory of 71 original directives |
| [![Appearance Builder](https://img.shields.io/badge/Appearance%20Builder-3978AD?style=for-the-badge)](Assets/Themes/Build-PublicAppearanceAssets.ps1) | Generate neutral public images and a Windows theme cabinet locally |
| [![Desktop Profile](https://img.shields.io/badge/Desktop%20Profile-3978AD?style=for-the-badge)](Config/DesktopPayload.example.json) | Examples for application, web and shared-folder shortcuts |

## Standalone Support

The existing independent utilities remain isolated from the deployment workflow. The retired security-reducing tools are not executable in the active module.

[![Support Utilities](https://img.shields.io/badge/Support%20Utilities-3978AD?style=for-the-badge)](Assets/AdditionalSupportScipts/README.md)

## Contributing & Reuse

| Area | Guidance |
| --- | --- |
| Contributions | [![Contributing](https://img.shields.io/badge/Contributing-3978AD?style=flat-square)](../.github/CONTRIBUTING.md) Submit focused changes with test evidence. |
| Security | [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=flat-square)](../.github/SECURITY.md) Report privately; never commit live infrastructure or credentials. |
| License | [![MIT](https://img.shields.io/badge/MIT-238636?style=flat-square)](../LICENSE.txt) Preserve license and attribution. |

© 2027 Luiz Hamilton Silva · BrazilianScriptGuy · Windows-SysAdmin-ProSuite
