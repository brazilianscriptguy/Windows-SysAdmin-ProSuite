# 2027.03 remediation candidate — operational addendum

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Module Docs](https://img.shields.io/badge/Module%20Docs-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS) [![Security](https://img.shields.io/badge/Security-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md)

The approved January 2027 PDF/DOCX remain unchanged and are the technical source guide. This addendum takes precedence for the current candidate until the Windows pilot validates runtime changes.

| Topic | Current candidate contract |
| --- | --- |
| Package | All shipped module files except the manifest itself are enumerated and checked. Keep production profiles, logs, certificates and payloads outside the checkout. Verify release provenance independently; hashes do not authenticate a publisher. |
| External profile | Example is audit-only. Create an approved external local JSON; add `HostsSourceSha256` (empty unless managed hosts enabled). Require administrator/SYSTEM-owned input and parent, no untrusted write ACL or redirected path; stage with protected permissions. Explicit `-ProfilePath` or ITSM_WKS_PROFILE is required to enable mutations. A protected, SHA-256-pinned snapshot is used by children. |
| Gates | Apply and mutating helpers check phase, manifest and approved profile before writes. Direct post-domain changes validate first. Gate 3 compares scoped RDP addresses and managed hosts content. Review other effective firewall rules and local recovery in pilot. |
| Hosts | Inert minimal example. A supplied external payload must match the approved SHA-256. Refuse duplicate names and localhost; preserve unrelated entries. Former blocklist not distributed. |
| Branding | Eight format-correct GSTi reference artwork files; runtime neutral image generation unchanged. Actual native theme import and effective policy require validation. |
| Legacy support | Independent audit-first CLI contracts replace high-risk GUIs; no automatic deletion or restart. Review the support README before use. Unjoin requires separately verified local recovery and backup; profile cleanup is inventory-only. |
| PKI/WSUS | Independent CA file hash and trusted path, machine forest validation, HTTPS WSUS. Test certificate chain, scoped policy, vendor and clone identity behavior in pilot. |
| Release | Static Windows PowerShell parser, cross-platform distribution checker, then isolated Windows 10/11 pilot. No production execution or certification claimed. |

Protected paths must be owned by Administrators, SYSTEM or TrustedInstaller. Use locally approved administrator-only access rules rather than changing system ACLs broadly. Existing custom profile copies need the new field before use. Keep the original operational guide procedures for approved manual operations, but never use its earlier descriptions to bypass new checks. The previous unsafe implementations remain in Git history.

Manual pilot: fresh supported Windows 10/11 VM, existing workstation, invalid/changed profile, unapproved input ACL, malformed/changed hosts, wrong phase, altered manifest, optional RDP/CA/WSUS/desktop/branding enabled and disabled, actual DNS/GPO/secure-channel results, profile snapshot behavior, controlled name reboot, repeated application, recovery and native theme import. Review effective firewall rules and GPO, including additional RDP allow rules, before enterprise release.
