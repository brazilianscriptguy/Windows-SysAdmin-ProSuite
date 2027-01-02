# GitHub Repository Governance Index

Windows-SysAdmin-ProSuite is maintained by Luiz Hamilton Roberto da Silva ([@brazilianscriptguy](https://github.com/brazilianscriptguy)), Principal Identity Architect. This directory is the repository control plane, not an operational deployment package.

## Governance and community

| File or directory                                                       | Responsibility                                                       |
| ----------------------------------------------------------------------- | -------------------------------------------------------------------- |
| [BRANCH-GOVERNANCE.md](BRANCH-GOVERNANCE.md)                            | Protected main branch, required checks and maintainer review         |
| [CODEOWNERS](CODEOWNERS)                                                | Ownership routing; does not itself require independent approval      |
| [SECURITY.md](SECURITY.md)                                              | Private security reporting, remediation and controls                 |
| [CONTRIBUTING.md](CONTRIBUTING.md)                                      | Engineering, validation and contributor expectations                 |
| [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)                                | Community conduct and private reporting                              |
| [RELEASE-READINESS.md](RELEASE-READINESS.md)                            | Candidate versus production distribution acceptance                  |
| [PULL_REQUEST_TEMPLATE.md](PULL_REQUEST_TEMPLATE.md)                    | Focused PR scope, evidence, risk and release impact                  |
| [ISSUE_TEMPLATE](ISSUE_TEMPLATE)                                        | Bug, feature and general intake; private security reporting redirect |
| [FUNDING.yml](FUNDING.yml)                                              | Maintainer-selected funding links                                    |
| [LICENSE.txt](LICENSE.txt)                                              | Exact copy of the repository-wide [MIT license](../LICENSE.txt)      |
| [dependabot.yml](dependabot.yml)                                        | Reviewed dependency updates for six verified ecosystems              |
| [copilot-instructions.md](copilot-instructions.md) and [agents](agents) | Repository-facing AI engineering and authority boundaries            |

GitHub's native CodeQL default setup, secret scanning, push protection, vulnerability reporting and Dependabot alert settings are service-side controls, not workflow files. Verify their live configuration independently before asserting enforcement. CodeQL does not analyze PowerShell or VBScript natively; complementary report-only analyzers remain necessary.

## Active workflows

| Workflow                                                                             | Trigger/purpose                                 | Publication or enforcement                                                           |
| ------------------------------------------------------------------------------------ | ----------------------------------------------- | ------------------------------------------------------------------------------------ |
| [repository-governance-gate.yml](workflows/repository-governance-gate.yml)           | Every PR into main and main pushes              | Required governance and deployment-package integrity gate                            |
| [secret-scan-gitleaks.yml](workflows/secret-scan-gitleaks.yml)                       | PR, main push, manual                           | Required PR-range secret gate; full history report-only; sanitized reports           |
| [psscriptanalyzer-sarif-reports.yml](workflows/psscriptanalyzer-sarif-reports.yml)   | PowerShell changes, manual                      | Parser and scaffold guards must pass; analyzer emits report-only findings            |
| [vbscript-syntax-validation.yml](workflows/vbscript-syntax-validation.yml)           | VBScript/HTA changes, weekly, manual            | Report-only by default; explicit manual enforcement available                        |
| [editorconfig-check.yml](workflows/editorconfig-check.yml)                           | Relevant text/configuration changes, manual     | Reports first; tool failures fail                                                    |
| [prettier-code-format-check.yml](workflows/prettier-code-format-check.yml)           | Relevant text/configuration changes, manual     | Formatting validation; integrity-managed WKS files excluded                          |
| [ad-sso-ci.yml](workflows/ad-sso-ci.yml)                                             | SSO or dependency configuration changes, manual | Five integration stacks built/tested without publishing                              |
| [itsm-wks-validation.yml](workflows/itsm-wks-validation.yml)                         | WKS, Hub manifest or nuspec changes, manual     | Package integrity and Windows static validation; no production pilot                 |
| [update-changelog.yml](workflows/update-changelog.yml)                               | Main push, manual                               | Read-only CHANGELOG preview/patch artifacts; never commits to main                   |
| [make-update-github-releases.yml](workflows/make-update-github-releases.yml)         | Weekly, applicable PR, manual                   | Twelve candidate archives; optional explicit main prerelease publication; no pruning |
| [publish-nuget-package-to-github.yml](workflows/publish-nuget-package-to-github.yml) | Applicable PR, manual main dispatch             | Read-only build; separate opt-in package-write job; stable acceptance required       |
| [search-specific-words.yml](workflows/search-specific-words.yml)                     | Manual                                          | Literal search of tracked files; never submit secrets as search inputs               |

Required checks are the Repository Governance Gate and Gitleaks Secret Gate. Other workflow gates and findings must be reviewed when relevant; path-filtered workflows are not unconditional required checks. A successful reporting workflow does not establish zero findings or operational readiness.

## Historical and binary material

- `workflows/backup/*.bak`: 13 historical snapshots, not active workflows. They preserve earlier implementations, including retired direct-write or release-pruning behavior. Never rename or promote a backup without a new security and governance review. Git history remains the source of truth for revisions.
- `tools/nuget.exe`: retained legacy binary; no active workflow executes it. Its reviewed provenance is not established by the repository alone. The active NuGet workflow downloads an explicit vendor version and verifies its pinned SHA-256 before execution instead. Do not execute the legacy file; removal or replacement should be a separate reviewed decision.
- EditorConfig Checker and NuGet release artifacts are version- and digest-pinned; these digests identify the binaries retrieved from their official distribution URLs. Gitleaks retains its existing upstream digest verification. Revalidate both the source and digest on any version update.

## Change discipline

Use a reviewed, focused pull request; preserve protected branch rules, least-privilege tokens, existing package identifiers, and release artifacts. When changing governance, validate YAML and referenced paths, inspect workflow triggers and privileges, execute applicable CI checks, and disclose skipped/incomplete/report-only checks and outstanding isolated Windows runtime acceptance. Do not dispatch publication or production operations as validation.
