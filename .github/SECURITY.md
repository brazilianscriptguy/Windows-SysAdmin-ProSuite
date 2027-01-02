# Security Policy

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](../README.md) [![Contributing](https://img.shields.io/badge/Contributing-3DA639?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](CONTRIBUTING.md) [![Code of Conduct](https://img.shields.io/badge/Code%20of%20Conduct-7B49AE?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](CODE_OF_CONDUCT.md)

Windows-SysAdmin-ProSuite contains enterprise administration and security automation for Windows environments, including PowerShell, VBScript, Active Directory, IAM, AD CS/PKI, Group Policy, WSUS/SUSDB, Windows Server, ITSM, Blue Team, and DFIR components.

This policy defines supported project scope, vulnerability reporting, disclosure expectations, and repository security controls.

---

## Supported Project Scope

Security reports are accepted for the repository's 10 canonical Suite Modules, including documentation and integration examples. ITSM-Templates-SVR is currently documentation-only:

| Module                  | Security-Relevant Scope                                                                                                       |
| ----------------------- | ----------------------------------------------------------------------------------------------------------------------------- |
| `ADCS-Management-Tools` | AD CS, CA administration, certificates, PKI lifecycle, repository handling                                                    |
| `AD-SSO-Integrations`   | LDAP/LDAPS, SSO, authentication integration, credential/configuration handling                                                |
| `BlueTeam-Tools`        | EventLogMonitoring, Integrated-Forensic-Toolset, IncidentResponse; evidence preservation, forensic collection and correlation |
| `Core-ScriptLibrary`    | Shared PowerShell framework, packaging, reusable execution patterns                                                           |
| `GPO-Templates`         | Group Policy, security baselines, domain/forest configuration                                                                 |
| `ITSM-Templates-SVR`    | Windows Server provisioning, maintenance, hardening, lifecycle operations                                                     |
| `ITSM-Templates-WKS`    | Windows workstation provisioning, maintenance, hardening, lifecycle operations                                                |
| `ProSuite-Hub`          | Tool discovery, GUI launch/orchestration, execution routing                                                                   |
| `SysAdmin-Tools`        | AD, DNS, DHCP, RDS, infrastructure and system administration                                                                  |
| `WSUS-Management-Tools` | WSUS, Windows Update infrastructure, SUSDB, WID/SQL maintenance                                                               |

The aggregate `All-Repository-Files` and `READMEs-Files-Package` distributions inherit the security status of the components and documentation they contain.

Repository CI/CD, release automation, packaging metadata, GitHub Actions, secret-scanning configuration, and supply-chain controls are also in scope.

---

## Supported Releases

Security fixes are prioritized for the **current `main` branch and the latest published release artifacts**.

Older generated component releases may be superseded by newer builds. After a complete verified replacement preview batch, superseded managed release objects and assets are removed; Git tags, drafts, unrelated releases and the v1.8.8 citation are preserved. Stable NuGet publication remains subject to separate maintainer acceptance. Unless a release is explicitly identified as supported, users should upgrade to the latest available repository state or release package before requesting a backport.

The project does not guarantee long-term security maintenance for historical release artifacts.

---

## Platform Compatibility and Security Support

Compatibility varies by module and underlying Microsoft platform.

The project is **Windows PowerShell 5.1-first** unless a component explicitly documents another runtime requirement.

Security support does not override Microsoft lifecycle status. A platform or dependency that is no longer supported by its vendor may receive only best-effort project assistance.

Users are responsible for validating vendor support, patch level, prerequisites, backup/recovery readiness, and change-control requirements in their own environments.

---

## Reporting a Vulnerability

Do **not** open a public GitHub Issue for a suspected vulnerability.

Report security concerns privately using [![Private Security Advisory](https://img.shields.io/badge/Private%20Security%20Advisory-B45C26?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/security/advisories/new) when private vulnerability reporting is available. Otherwise, email **luizhamilton.lhr@gmail.com**.

Include, when applicable:

- Affected module, script, workflow, package, or repository path
- Affected release/tag/commit
- Technical description
- Reproduction steps or proof of concept
- Preconditions and required privileges
- Potential confidentiality, integrity, or availability impact
- Sanitized logs, screenshots, or traces
- Suggested remediation, if known

Do not send live passwords, production tokens, private keys, sensitive personal data, or unnecessary confidential material.

---

## Response and Disclosure

The maintainer will make reasonable efforts to:

1. Acknowledge a credible report within **3 business days**.
2. Validate and assess the issue.
3. Determine affected components and release artifacts.
4. Develop a fix, mitigation, or documented workaround where feasible.
5. Update affected documentation, CHANGELOG entries, workflows, or release artifacts as appropriate.

Complex vulnerabilities, upstream dependency issues, or infrastructure-specific problems may require additional time.

Please avoid public disclosure until a fix, mitigation, or coordinated disclosure plan is available.

---

## Security Engineering Controls

### Static Analysis and Quality Controls

- PSScriptAnalyzer
- SARIF reporting and GitHub code scanning
- GitHub-native CodeQL default setup for GitHub Actions, C#, Java/Kotlin, JavaScript/TypeScript, and Python. Other languages require complementary tooling.
- SARIF upload from custom PowerShell, VBScript/HTA and Gitleaks workflows; scanner errors, limitations, and historical results must be triaged separately.
- EditorConfig and Prettier
- VBScript validation where applicable

### Secret and Credential Controls

- Gitleaks scanning: PR commit-range findings fail the check; full-history scans report findings for controlled remediation. Tool failures fail the check.
- Built-in Gitleaks rules; no repository-wide exemptions for README files or environment templates. Introduce only narrowly scoped, reviewed exceptions for verified false positives.
- GitHub-native Secret Protection and push protection complement the required Gitleaks gate.
- On confirmed credential exposure: revoke or rotate immediately, assess access and downstream dependencies, and close the alert only after remediation is verified. Removing a file does not invalidate credentials in Git history.
- Policy prohibiting hardcoded production credentials and private key material
- Ignore/package rules for common secret-bearing files

### Release and Supply-Chain Controls

- Canonical 12-package release taxonomy
- Component-specific CHANGELOG extraction
- Scoped GitHub Actions permissions
- GitHub Actions pinned to verified full commit SHAs; reviewed dependency updates through Dependabot across Actions, npm, pip, Composer, NuGet, and Maven.
- Native Dependabot vulnerability alerts and automatic security-update pull requests enabled; security updates remain subject to protected-branch checks.
- ZIP artifact generation
- SHA256 integrity manifests
- MIT license inclusion in distributed software artifacts
- Deterministic package naming and release traceability
- Scheduled release candidates are build-only; explicit preview publication replaces superseded managed releases only after all 12 replacements and 24 remote assets are verified. Git tags and the v1.8.8 citation are preserved. Stable NuGet publication requires operational acceptance.
- Report-only findings require review; tool failures or incomplete scans are not evidence of a clean result
- CI Gitleaks and EditorConfig Checker archives and the versioned NuGet executable are verified against pinned SHA-256 digests before use. The Gitleaks gate publishes only sanitized finding metadata and status artifacts.
- NuGet manual dispatch builds artifacts by default. Publication requires explicit opt-in on main; stable publication additionally requires documented operational acceptance.

### Administrative Safety Controls

- Windows PowerShell 5.1 compatibility baseline
- Explicit change intent for state-changing operations
- Prerequisite/dependency validation
- Least-privilege execution
- Structured logging/reporting
- Post-change verification
- Idempotent or repeatable behavior where practical
- Recovery/rollback consideration for high-impact changes

---

## Security-Sensitive Repository Areas

Additional scrutiny is expected for changes involving Active Directory privileges, AD CS/private keys/certificates, LDAP/SSO, GPO security baselines, WSUS/SUSDB maintenance, remote execution, secrets/tokens, GitHub Actions permissions, package publication, release automation, and DFIR evidence handling.

---

## Security Resources

- [![Repository](https://img.shields.io/badge/Repository-24292F?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite)
- [![ADCS-Management-Tools](https://img.shields.io/badge/ADCS--Management--Tools-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ADCS-Management-Tools)
- [![ActiveDirectory-SSO-Integrations](https://img.shields.io/badge/ActiveDirectory--SSO--Integrations-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)
- [![BlueTeam-Tools](https://img.shields.io/badge/BlueTeam--Tools-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/BlueTeam-Tools)
- [![Core-ScriptLibrary](https://img.shields.io/badge/Core--ScriptLibrary-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/Core-ScriptLibrary)
- [![GroupPolicyObjects-Templates](https://img.shields.io/badge/GroupPolicyObjects--Templates-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/GroupPolicyObjects-Templates)
- [![ITSM-Templates-SVR](https://img.shields.io/badge/ITSM--Templates--SVR-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-SVR)
- [![ITSM-Templates-WKS](https://img.shields.io/badge/ITSM--Templates--WKS-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS)
- [![ProSuite-Hub](https://img.shields.io/badge/ProSuite--Hub-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ProSuite-Hub)
- [![SysAdmin-Tools](https://img.shields.io/badge/SysAdmin--Tools-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools)
- [![WSUS-Management-Tools](https://img.shields.io/badge/WSUS--Management--Tools-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/WSUS-Management-Tools)
- [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=flat-square&logo=open-source-initiative&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)
- [![CHANGELOG](https://img.shields.io/badge/CHANGELOG-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CHANGELOG.md)

---

## Policy Version History

| Version | Date       | Changes                                                                                                                                                                      |
| ------- | ---------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 4.4     | 2027-01-01 | Align CI artifact privacy, download integrity and explicit NuGet publication controls                                                                                        |
| 4.3     | 2027-01-01 | Document native CodeQL, Dependabot alerts and Secret Protection; clarify incident response and scanner coverage                                                              |
| 4.2     | 2027-01-01 | Enforce new PR secret findings, pin Gitleaks archive digest, and align release readiness and retention policy                                                                |
| 4.1     | 2027-01-01 | Aligned private reporting, integrated forensic module, secret scanning, release retention and report-only interpretation                                                     |
| 4.0     | 2026-08-23 | Aligned security scope with 10 functional modules, 12-package release governance, AD CS/PKI, WSUS/SUSDB, supply-chain controls, and current repository engineering standards |
| 3.0     | 2026-02-03 | Refreshed tag/release support policy and CI/security measures                                                                                                                |
| 2.8     | 2025-07-21 | Added Active Directory integration tooling                                                                                                                                   |
| 1.2     | 2024-04-27 | Updated support tables and repository links                                                                                                                                  |
| 1.1     | 2023-06-15 | Added templates and Core library                                                                                                                                             |
| 1.0     | 2023-01-01 | Initial policy                                                                                                                                                               |

---

Copyright (c) 2027 Luiz Hamilton Roberto da Silva.

Windows-SysAdmin-ProSuite is distributed under the repository-wide [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=flat-square&logo=open-source-initiative&logoColor=white)](../LICENSE.txt).
