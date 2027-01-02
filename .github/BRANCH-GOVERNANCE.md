# Main Branch Governance

The default branch is the maintained integration branch. Source changes are reviewed through pull requests; generated outputs must not bypass branch governance.

## Active ruleset configuration

The [![Protect main ruleset](https://img.shields.io/badge/Protect%20main%20ruleset-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/rules/21242517) was activated and its saved configuration verified on January 1, 2027.

| Setting                                | Configured value                                                        |
| -------------------------------------- | ----------------------------------------------------------------------- |
| Target                                 | Default branch only                                                     |
| Block deletion                         | Enabled                                                                 |
| Block non-fast-forward updates         | Enabled                                                                 |
| Require pull request                   | Enabled                                                                 |
| Required approval count                | 0 for a sole maintainer; reconsider when a second reviewer is available |
| Require review conversation resolution | Enabled                                                                 |
| Required status checks                 | Repository Governance Gate and Gitleaks Secret Gate (GitHub Actions)    |
| Bypass                                 | None; no administrator or bot bypass configured                         |

Do not require a path-filtered workflow as an unconditional check. The Governance Gate runs on every PR into main and explicitly validates the governance-file inventory, license parity, npm lockfile declarations and the ITSM deployment manifest. See the [![governance index](https://img.shields.io/badge/governance%20index-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](GOVERNANCE-INDEX.md) for workflow scope and validation boundaries. The other domain-specific workflows remain independently reviewable; additional required security checks must be introduced only after their job names and trigger behavior are verified.

Do not activate mandatory independent or CODEOWNERS approvals until an eligible second reviewer is available. Keep CODEOWNERS as ownership metadata and review guidance.

## CHANGELOG workflow

The automatic generator continues to derive component release notes and validates the release parser headings. It produces a downloadable CHANGELOG and patch artifact rather than committing directly to main. Review the patch against the current base, apply the relevant entries on a branch, and submit a normal PR. Do not apply a stale preview blindly or publish release notes without checking the corresponding source revision.

## Owner-only controls

Changes to the ruleset require repository administration permissions. Verify the setting and test a normal PR before declaring enforcement active; a configured but disabled ruleset provides no enforcement. Do not use direct pushes or broad bot bypasses to work around protection.
