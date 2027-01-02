# Operational validation and lab acceptance

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](../README.md) [![Validation Issues](https://img.shields.io/badge/Validation%20Issues-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues?q=is%3Aissue+label%3Avalidation) [![Release Readiness](https://img.shields.io/badge/Release%20Readiness-2088FF?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](RELEASE-READINESS.md)

> [!IMPORTANT]
> Use only an authorized disposable lab, synthetic identities, approved test profiles, and non-production evidence. A green parser, mocked test, or package check is not a live Windows/AD operational result. Do not publish secrets, credentials, recovery keys, raw logs, infrastructure identifiers or real directory records.

## Evidence baseline

The following public CI runs establish offline evidence from their tested revisions. Reconfirm the candidate revision before a lab run; a change to a component invalidates unrelated assumptions about its previous result.

| Workstream | Verified offline evidence | Still required |
| --- | --- | --- |
| [![Active Directory inventory](https://img.shields.io/badge/Active%20Directory%20inventory-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../SysAdmin-Tools/ActiveDirectory-Management/README.md) | [Full parser baseline](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53302377244): 175/175 files parsed. The report contract has synthetic coverage, not forest data. | Actual read-only multi-domain comparisons, including failure and partial-result cases. |
| [![Endpoint-Protection](https://img.shields.io/badge/Endpoint--Protection-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../BlueTeam-Tools/Endpoint-Protection/README.md) | [Synthetic Windows PowerShell safety](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53298868666) and [main static scan](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53298977575). The v4.4 source is unchanged from those tests at the review baseline. | Interactive Windows 11 acceptance of the current revision. |
| [![ITSM-Templates-WKS](https://img.shields.io/badge/ITSM--Templates--WKS-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../ITSM-Templates-WKS/README.md) | [Dedicated module CI](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53242060388) parsed 40 scripts and checked 108 manifest entries at its source revision. | Real isolated installation/operation and recovery on supported Windows clients. |
| [![AD-SSO-Integrations](https://img.shields.io/badge/AD--SSO--Integrations-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) | [Five-stack CI](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/actions/runs/53242060450) ran build/local tests. Node and Flask included mocked TLS/bind sequencing; other stacks have more limited offline transport coverage. | Actual Global Catalog, TLS trust and application authentication on both ports for every stack. |

## Workstream acceptance cases

### Active Directory inventory milestone

[![Milestone 1](https://img.shields.io/badge/Milestone%201-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/milestone/1) [![Report contract](https://img.shields.io/badge/Report%20contract-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../SysAdmin-Tools/ActiveDirectory-Management/Tests/REPORT-CONTRACT.md)

| Case / issue | Test in authorized isolated lab | Expected evidence |
| --- | --- | --- |
| AD-01 [#119](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/119) | Two synthetic domains plus unreachable domain. Test forest/current/specific scope, enabled/disabled and OS filters. Reconcile independent read-only computer counts. Include member servers, writable DCs and RODCs. | Unique ObjectGUID and domain provenance; explicit Success/Empty/Partial/Failed outcome and errors; DC exclusion for member-server inventory; counts reconcile or discrepancy is visible. |
| AD-02 [#120](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/120) | Synthetic accounts with equal names in different domains; groups with identical display names in different OUs; recursive direct/nested user memberships; selected-domain attributes, inetOrgPerson applicability and inactive threshold. | Stable object identities and correct group selection; membership provenance and skipped/errors explicitly recorded; replicated LastLogonDate limitations; enabled/disabled labels mean account status. |
| AD-03 [#121](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/121) | Select an authorized lab server and compare RSOP mappings to independently observed effective audit policy. Include no recognized XML nodes, missing/ambiguous GPO mapping, unavailable target and access denied. Validate selected-domain heuristic elevated account categories. | Mapping status distinct from effective SUCCESS/FAILURE configuration, server/time scope, denied collection not mislabeled empty; elevated category heuristics not treated as authoritative privilege membership. |
| AD-04 [#122](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/122) | Run the offline synthetic report contract and reconcile sanitized, explicitly mapped snapshots from AD-01–03. | Deterministic consolidation, duplicate handling, observed counts, independent expected counts, explicit failure/partial semantics and local evidence hashes. Synthetic contract is independent of actual collector lab acceptance. |
| AD-05 [#123](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/123) | Repeat the approved AD-01–04 matrix with an authorized least-privileged account across equivalent lab snapshots. | No directory writes, complete per-domain provenance/count comparison, permission/failure checks, reproducibility, limitations and maintainer decision. |

The current member-server collector uses the recorded AD server OS attribute, not a hardware inventory. Domain-controller exclusion must be confirmed in real lab data. The last-logon report uses replicated approximate timestamps, not authoritative per-DC lastLogon.

### Endpoint-Protection — Windows 11 (#131)

[![Issue 131](https://img.shields.io/badge/Issue%20131-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/131)

| Case | Test | Expected |
| --- | --- | --- |
| EP-01 | Record edition/build, PowerShell 5.1, revision and authorized disposable Windows 11 machine. Run default assessment and compare observed read-only control status. | Secure Boot, TPM, BitLocker, Defender and firewall checks report PASS/WARN/UNKNOWN accurately; report contains no recovery key. |
| EP-02 | Run assessment, lock and shutdown selections with `-WhatIf`; compare local files and security settings. | No reports or system actions in WhatIf; normal assessment writes only intended unique report. |
| EP-03 | Test repeated assessment, inaccessible audit destination and unsupported platform on lab-only fixtures. | Original report preserved; no report-success claim on failures; no fallback action. |
| EP-04 | On a disposable interactive Windows 11 device only, save work first and explicitly test locking and standard graceful shutdown separately. | Observe lock and shutdown results independently; audit records authorized request; no forced or fallback action, no destructive cleanup. |

### ITSM-Templates-WKS — Windows client deployment (#132)

[![Issue 132](https://img.shields.io/badge/Issue%20132-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/132) [![Existing test matrix](https://img.shields.io/badge/WKS%20test%20matrix-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../ITSM-Templates-WKS/Tests/README.md)

| Case | Test | Expected |
| --- | --- | --- |
| WKS-01 | Four clean lab snapshots covering a supported Windows 10 servicing/ESU build and Windows 11, in standalone and delegated domain contexts. Verify source archive and manifest, use approved synthetic external profile. | Exact package/profile digest; test OS/build and prerequisites documented. |
| WKS-02 | Baseline opt-ins disabled, invalid/malformed profile and wrong phase/nonadmin/integrity/ACL refusal. | No unapproved policy or configuration change; permitted local staging/audit writes distinguished from endpoint changes. |
| WKS-03 | Run authorized lab phases; review controlled reboot, hostname, domain connectivity, approved PKI and WSUS, effective RDP/firewall/GPO and minimum permissions. | Match approved expected settings; no broader effects than authorized. |
| WKS-04 | Re-run equivalent phase, simulate failure only in disposable snapshot and review backup/recovery process. | Record changes on second run, log integrity, failure handling and recovery limitations. Follow existing detailed 15-case WKS matrix. |

### AD SSO — live GC TLS and authentication (#133)

[![Issue 133](https://img.shields.io/badge/Issue%20133-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues/133)

Repeat the lab matrix for .NET, Python/Flask, Node.js, PHP and Java/Spring, for both TCP 3268 with mandatory StartTLS and TCP 3269 with implicit LDAPS. Use an authorized synthetic two-domain GC and test identities. Offline tests alone do not establish real app-to-GC binds.

| Case | Test | Expected |
| --- | --- | --- |
| SSO-01 | Record runtime/library, revision, lab GC FQDN and trusted test CA/SAN/hostname configuration. Check both TLS modes using each actual stack. | Trusted certificate and correct FQDN; no plaintext bind before TLS. |
| SSO-02 | Validate rejected certificate/name/trust or StartTLS failure in lab, including unavailable endpoint. | No credential transmission or downgrade; safe error, sanitized logs. |
| SSO-03 | Valid root/child UPN, unique and duplicate sAMAccountName, denied invalid/empty/disabled/locked identities, least-privileged lookup. | Correct unique account, refusal for ambiguous or invalid results, no sensitive output. |
| SSO-04 | Validate actual HTTPS and authorization boundaries; PHP session cookies, CSRF, login/logout and trusted IWA opt-in separately. | Correct self-profile access and denied unauthenticated/unauthorized access; no forged identity trust. |

## Evidence record (copy for each lab case)

| Field | Actual result |
| --- | --- |
| Issue and case ID | |
| Date/time UTC; source commit or artifact SHA-256 | |
| Lab OS/build/runtime/modules; authorized topology and scope (synthetic only) | |
| Test input/profile digest (where applicable) | |
| Expected result | |
| Actual result | |
| Status | NOT RUN / PASS / FAIL / PARTIAL |
| Sanitized evidence reference and local digest | |
| Limitations, recovery and retest requirements | |
| Maintainer acceptance (date and revision) | |

Use **NOT RUN** for all cases without evidence. Keep raw artifacts locally under the authorized evidence-retention policy. Close each operational issue only after its actual test evidence and maintainer acceptance are documented; do not extrapolate results from a different revision or unrelated test.
