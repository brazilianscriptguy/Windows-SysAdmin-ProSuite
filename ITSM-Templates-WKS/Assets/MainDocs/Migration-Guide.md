# Migration Guide — Public US-English Edition

## Design source and boundary

The new architecture follows the November 2026 GSTi workstation package: one WinForms entry point, staged pre-domain and post-domain gates, componentized scripts, separate assets, a preparation guide, and a package manifest. The implementation is a public-edition port, not a byte-for-byte translation.

| Older architecture | Public modernized equivalent |
| --- | --- |
| Two HTA entry points | One PowerShell console and five phase controllers |
| VBScript registry, copy and network actions | PowerShell components, explicit baseline imports, and audit-only network checks |
| Static CA, DNS, hosts and WSUS assumptions | External profile, optional local CA pin, optional managed hosts and HTTPS WSUS |
| Copy legacy Start/desktop/theme artifacts | Generic assets, add-only Default User shortcut payload and supported layout staging |
| Hardcoded application ACL | Optional application path and approved group SID with Modify |
| Blanket security overrides | UAC/firewall enabled, NLA and scoped RDP opt-in, no disabling Defender, no broad policy deletion |

Source-specific certificate, internal networking, official documents, organization images, proprietary shortcuts, and original theme pack are excluded. Neutral public images are generated locally from inspectable code when branding is explicitly enabled; no new image binary is distributed. A dedicated Windows build script generates eight neutral assets and a native theme cabinet for pilot validation. The old distributable theme pack and custom visual-style binary remain in Git history and are not used; the native Windows visual-style engine remains. The release offers an explicit optional lock-screen policy; it does not force a lock-screen policy by default or apply Start/Taskbar pins to all profiles; use supported edition-specific GPO/MDM and verify results.

Existing support utilities are retained separately except the two deprecated bypass/security-reducing scripts, which remain accessible via Git history. The 2027.02 edition supersedes the earlier operational guide with a section-by-section reconciliation of the November 2026 model. The January 2027 filename is used consistently. Use the [![publication PDF](https://img.shields.io/badge/publication%20PDF-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../../JANUARY-01-2027-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.pdf), the [![editable DOCX](https://img.shields.io/badge/editable%20DOCX-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](CheckListOrigin/JANUARY-01-2027-ITSM-Templates%20Application%20Guide%20for%20Windows%2010%20and%2011.docx), or the [![GitHub-readable guide](https://img.shields.io/badge/GitHub--readable%20guide-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](CheckListOrigin/ITSM-Templates-WKS-Application-Guide.md). The publication PDF in the module root and its copy in CheckListOrigin are byte-identical. The separate operational checklist and expanded L1 HTML guide remain available. Live pilot validation is still required. See the [![129-file reconciliation](https://img.shields.io/badge/129--file%20reconciliation-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](File-Migration-Reconciliation.csv) and [![71-directive registry reconciliation](https://img.shields.io/badge/71--directive%20registry%20reconciliation-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](Registry-Policy-Reconciliation.csv). Source record identifiers are category ordinals; private targets and original institutional filenames are deliberately omitted.

## Safe staging and recovery

1. Use a trusted local copy of the module. Review signatures and provenance; do not change global execution policy or blindly remove Mark-of-the-Web.
2. Verify all managed hashes, then create an external profile from the example. Keep profile and optional private materials outside source control.
3. Take a VM snapshot or approved endpoint backup and capture effective policies before applying. Maintain local-console access; the pipeline does not provide transactional rollback across all OS settings.
4. Apply on a standalone pilot. Validate and restart only after saving work.
5. Join separately using delegated access; check the expected forest, secure channel and GPO.
6. If a step fails, review its transcript. Restore from the approved backup or snapshot rather than rerunning blindly. The hosts and application ACL components also produce local backups.

Never execute the optional legacy utilities as a phase step. Verify endpoint security tooling, application access and data retention independently.

## 2027.03 operational changes

Read the [![remediation addendum](https://img.shields.io/badge/remediation%20addendum-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](2027-03-Remediation-Addendum.md). The old loopback blocklist and bundled vendor EXE are not shipped. Reference artwork remains, normalized and integrity-checked. The standalone tools are audit-first CLI utilities.
