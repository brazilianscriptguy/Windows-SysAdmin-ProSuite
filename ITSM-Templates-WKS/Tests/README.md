# Tests

**Validation Plan**



[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Docs: ITSM-Templates-WKS](https://img.shields.io/badge/Docs%3A%20ITSM--Templates--WKS-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/ITSM-Templates-WKS/README.md)

The static checks are designed for a Windows PowerShell 5.1 operator or CI runner. They parse scripts without executing provisioning and validate the managed manifest.

```powershell
.\Tests\Test-StaticPackage.ps1
```

## Runtime acceptance matrix (not yet performed)

| Scenario | Expected |
| --- | --- |
| Fresh supported Windows client, example profile | Preflight succeeds; optional CA, WSUS, RDP and branding are unchanged |
| Incorrect profile or non-admin | Fail before endpoint policy application |
| Domain member attempting pre-domain apply | Refuse |
| Standalone workstation attempting post-domain apply | Refuse |
| DNS/secure channel/forest mismatch | Post-domain action fails |
| Invalid/pending hostname | Reject invalid input; require explicit controlled restart for pending name |
| RDP enabled | Require NLA and scoped management addresses; local console recovery available |
| CA mismatch | Refuse trust import |
| WSUS configured | Verify HTTPS policy, optional one-time identity and bounded detection |
| Hosts configured | Preserve unmanaged entries, reject conflicts, keep backup |
| Branding configured | Validate local image staging, current/new user wallpaper and supported layout deployment |
| Profile registry policies | Validate enabled homepage/OEM/WSUS/lock screen options and preservation of unmanaged policy |
| Desktop payload | Check public links, user guidance, optional target generation and conflict refusal |
| Appearance builder | Generate all eight expected image files, verify image decoding and CAB header, validate import on a pilot |
| Second execution | Confirm idempotency of baseline and managed asset copies |
| Unavailable components or partial failure | Return nonzero with transcript; no forced reboot |

Run against corporate GPO, AD and PKI in an isolated pilot before production. Standalone tools are included in AST parsing and file integrity verification, but require separate runtime acceptance. Run the cross-platform package validator from the repository root: `python3 ITSM-Templates-WKS/Tests/verify_package.py`. See the [![2027.03 operational addendum](https://img.shields.io/badge/2027.03%20operational%20addendum-3978AD?style=flat-square&logo=github&logoColor=white&labelColor=161B22)](../Assets/MainDocs/2027-03-Remediation-Addendum.md).
