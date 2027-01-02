# Contributing to Windows-SysAdmin-ProSuite

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](../README.md) [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](SECURITY.md) [![Code of Conduct](https://img.shields.io/badge/Code%20of%20Conduct-7B49AE?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](CODE_OF_CONDUCT.md)

Thank you for your interest in contributing to **Windows-SysAdmin-ProSuite**.

The repository is an enterprise-oriented Windows automation platform covering Active Directory, IAM, LDAP/SSO, AD CS and enterprise PKI, Group Policy, Windows Server, Windows 10/11, WSUS and SUSDB, ITSM-aligned lifecycle automation, Blue Team operations, and DFIR.

Contributions are welcome when they preserve the repository's engineering, security, documentation, licensing, and release-governance standards.

---

## Repository Architecture

The project maintains **10 canonical Suite Modules**. ITSM-Templates-SVR is documentation-only until its implementation and operational validation are complete:

| Suite module                                                                                                                                                                                      | Repository location                                |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------- |
| [![ADCS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ADCS-Management-Tools.svg)](../SysAdmin-Tools/ADCS-Management-Tools/README.md)        | `SysAdmin-Tools/ADCS-Management-Tools/`            |
| [![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](../SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) | `SysAdmin-Tools/ActiveDirectory-SSO-Integrations/` |
| [![BlueTeam-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/BlueTeam-Tools.svg)](../BlueTeam-Tools/README.md)                                             | `BlueTeam-Tools/`                                  |
| [![Core-ScriptLibrary](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/Core-ScriptLibrary.svg)](../Core-ScriptLibrary/README.md)                                 | `Core-ScriptLibrary/`                              |
| [![GroupPolicyObjects-Templates](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/GroupPolicyObjects-Templates.svg)](../SysAdmin-Tools/GroupPolicyObjects-Templates/README.md)                  | `SysAdmin-Tools/GroupPolicyObjects-Templates/`     |
| [![ITSM-Templates-SVR](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-SVR.svg)](../ITSM-Templates-SVR/README.md)                                | `ITSM-Templates-SVR/`                              |
| [![ITSM-Templates-WKS](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ITSM-Templates-WKS.svg)](../ITSM-Templates-WKS/README.md)                                | `ITSM-Templates-WKS/`                              |
| [![ProSuite-Hub](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ProSuite-Hub.svg)](../ProSuite-Hub/README.md)                                                   | `ProSuite-Hub/`                                    |
| [![SysAdmin-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/SysAdmin-Tools.svg)](../SysAdmin-Tools/README.md)                                             | `SysAdmin-Tools/`                                  |
| [![WSUS-Management-Tools](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/WSUS-Management-Tools.svg)](../SysAdmin-Tools/WSUS-Management-Tools/README.md)        | `SysAdmin-Tools/WSUS-Management-Tools/`            |

The BlueTeam module contains the peer folders Endpoint-Protection (pending operational validation), EventLogMonitoring, Integrated-Forensic-Toolset, and IncidentResponse. These are not additional release identities.

GitHub Actions manages **12 distribution packages**: the 10 modules above plus:

- `All-Repository-Files`
- `READMEs-Files-Package`

Canonical component names, directory paths, CHANGELOG headings, release tags, ZIP names, SHA256 manifests, and release metadata must remain synchronized.

---

## Ways to Contribute

### Reporting Bugs

Use the repository's GitHub Issue Forms for defects, regressions, or unexpected behavior.

Include:

- Clear reproduction steps
- Expected and actual behavior
- Affected module, script, or workflow
- Operating system and version
- Windows PowerShell or PowerShell version
- Relevant server role or infrastructure context
- Sanitized logs, screenshots, or diagnostic output where useful

Do not include passwords, tokens, private keys, production credentials, personal data, or other secrets.

### Requesting Features

Use the Feature Request issue form and describe the problem, proposed solution, alternatives, operational/security impact, affected module, and compatibility considerations.

### Operational Validation

Use the Operational Validation issue form for isolated lab acceptance or reproducible validation evidence. Identify the tested source commit or release, environment and prerequisites, planned versus completed checks, sanitized evidence, and the remaining acceptance decision. Do not close a validation issue solely because static CI passed.

### Security Vulnerabilities

Do not open a public Issue for a suspected vulnerability. Follow [![SECURITY.md](https://img.shields.io/badge/SECURITY.md-B45C26?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](SECURITY.md).

---

## Pull Request Workflow

### 1. Fork and Branch

Fork the repository and create a branch from `main`.

Recommended branch naming:

```text
feature/add-dhcp-tool
feature/add-wsus-assessment
bugfix/fix-null-check
security/harden-credential-handling
docs/update-adcs-readme
ci/update-release-workflow
```

### 2. Keep Changes Focused

- Do not mix unrelated changes in one PR.
- Do not modify release versions unless the PR explicitly owns a versioning change.
- Do not rename canonical Suite Modules or CHANGELOG headings without updating dependent workflows in the same PR.
- Preserve repository folder boundaries and module responsibilities.

### 3. PowerShell Engineering Standards

PowerShell contributions should:

- Target **Windows PowerShell 5.1** as the primary compatibility baseline unless explicitly documented otherwise.
- Use four-space indentation.
- Avoid `Write-Host` for operational output unless a narrowly justified interactive scenario requires it.
- Include comment-based help for reusable scripts and functions.
- Use structured, actionable error handling.
- Avoid hardcoded production credentials, secrets, passwords, or private key material.
- Use least privilege and explicit administrative intent.
- Implement `SupportsShouldProcess`, dry-run behavior, confirmation controls, or equivalent safeguards for state-changing operations where technically appropriate.
- Perform prerequisite/dependency validation before high-impact operations.
- Perform post-change verification when state is modified.
- Use the repository's established logging/reporting patterns or a configurable path rather than introducing a new fixed logging root.
- Preserve idempotent or repeatable behavior where practical.

### 4. Formatting and Static Analysis

Before submission:

- Run PSScriptAnalyzer with repository settings.
- Run Prettier checks for supported Markdown, YAML, JSON, and web/configuration assets.
- Respect `.editorconfig`, `.gitattributes`, `.prettierrc`, and `.prettierignore`.
- Review Gitleaks findings. Do not commit secrets or use broad documentation exceptions.
- Review relevant SARIF, tool execution status, and code-scanning findings. A successful report-only workflow does not certify that findings are absent.

### 5. Documentation and Release Governance

Update documentation when behavior, prerequisites, configuration, output, module inventory, security requirements, or operational impact changes.

**Markdown visual standard**

- Use the actual directory name once in each module or subfolder README title; add a short descriptive subtitle only when useful. Do not repeat the title as a decorative badge or link to the folder already being viewed.
- Follow the [![Profile README](https://img.shields.io/badge/Profile%20README-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/brazilianscriptguy/blob/main/README.md) as the visual reference. Use `for-the-badge` for standalone identity, status, release, action and external-link rows; use `flat-square` for the blue same-page section index, inline links and file inventories. Group adjacent badges side-by-side, use the profile's semantic brand colors and dark label backgrounds, and reserve the custom module SVGs for canonical module catalogs. Never repeat a folder title as a decorative badge.
- Use `Suite Home`, `Parent: <actual directory name>` and `Release Assets` / `Parent Releases` only when appropriate. A release alias (such as `AD-SSO-Integrations` or `GPO-Templates`) identifies a distribution, not a directory name.
- Keep script/file references and operational details in the document body. Use the exact filename or directory name as the clickable badge in inventories; do not pair the same name with a redundant `View` or `README` badge, or repeat the same destination in two catalog columns. Centralize community/sponsorship and repeated contribution guidance in the suite README; retain concise contribution, issue, security, license and citation links.
- Preserve Markdown anchors, code blocks, technical instructions, legal text and automated template/CHANGELOG structure. Recalculate the WKS SHA-256 manifest for any changed packaged document.

Managed CHANGELOG sections must retain:

```markdown
## Component-Name

### Added

### Changed

### Security
```

When adding or renaming a managed component, update all applicable governance surfaces: README files, `CHANGELOG.md`, GitHub Actions release/CHANGELOG workflows, and package metadata.

### 6. Testing

Depending on the component, test:

- Script parsing and execution
- Windows PowerShell 5.1 compatibility
- Dry-run / WhatIf / confirmation behavior
- State-changing execution where applicable
- Repeated execution/idempotency
- Error handling
- Logging and report output
- GUI behavior where applicable
- Relevant AD, PKI, GPO, WSUS, or infrastructure prerequisites

Do not test destructive operations against production systems without authorization, change control, backup/recovery readiness, and operational safeguards.

---

## Pull Request Checklist

- [ ] The change is focused and belongs in the selected module or repository area.
- [ ] Windows PowerShell 5.1 compatibility was preserved where required.
- [ ] Local testing was completed.
- [ ] Potentially disruptive behavior includes appropriate safeguards.
- [ ] Error handling and operational logging were reviewed.
- [ ] No secrets, credentials, private keys, or sensitive production data were committed.
- [ ] PSScriptAnalyzer and applicable formatting checks were reviewed.
- [ ] Relevant documentation was updated.
- [ ] `CHANGELOG.md` was updated when release-relevant.
- [ ] Canonical module and distribution names remain synchronized.
- [ ] No unrelated files were modified.
- [ ] Applicable CI checks pass; report-only findings, skipped checks, and the boundary between syntax validation and runtime testing are disclosed.

---

## Automation and Distribution Safety

| Control             | Contributor expectation                                                                                                                                                                                                       |
| ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| CI reporting        | Preserve report-only defaults; distinguish completed analyses, findings and tool failures.                                                                                                                                    |
| Workflow inputs     | Pass untrusted context through environment variables; validate values and quote arguments.                                                                                                                                    |
| Release maintenance | Scheduled and PR runs build candidates only. Explicit successful publication of all 12 packages replaces superseded related release objects/assets only after verifying all 24 new assets. Preserve Git tags, drafts, the v1.8.8 citation and unrelated releases. Do not publish or prune releases to test a PR.                               |
| Package publication | Validate staging against the nuspec. Manual NuGet dispatch builds artifacts by default; publication requires `publish_package: true` on main, and stable publication additionally requires documented operational acceptance. |
| Dependency updates  | Review Dependabot PRs against the relevant manifest and runtime compatibility baseline. Pin GitHub Actions to verified full commit SHAs with the version tag documented in a comment.                                         |
| Evidence and logs   | Review artifacts for sensitive data; never publish raw production credentials or case evidence.                                                                                                                               |

## Licensing and Reuse

Contributions are accepted under the repository-wide [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=flat-square&logo=open-source-initiative&logoColor=white)](../LICENSE.txt).

By submitting a contribution, you represent that you have the right to submit it under terms compatible with the repository's MIT License.

Copies or substantial portions of the Software must retain the applicable copyright and MIT permission notices.

Academic or institutional citation through the repository DOI and `CITATION.cff` is encouraged but is separate from the MIT License requirements.

---

## Communication and Conduct

Keep discussions technical, respectful, and constructive. Read [![CODE_OF_CONDUCT.md](https://img.shields.io/badge/CODE__OF__CONDUCT.md-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](CODE_OF_CONDUCT.md) before contributing.

---

## Useful Links

- [![Main repository](https://img.shields.io/badge/Main%20repository-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite)
- [![Code of Conduct](https://img.shields.io/badge/Code%20of%20Conduct-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CODE_OF_CONDUCT.md)
- [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md)
- [![MIT License](https://img.shields.io/badge/MIT%20License-3DA639?style=flat-square&logo=open-source-initiative&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)
- [![Citation metadata](https://img.shields.io/badge/Citation%20metadata-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff)
- [![CHANGELOG](https://img.shields.io/badge/CHANGELOG-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CHANGELOG.md)
