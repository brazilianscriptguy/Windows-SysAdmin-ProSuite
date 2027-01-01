# Validation Plan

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

Run against corporate GPO, AD and PKI in an isolated pilot before production. The standalone support tools are outside this acceptance scope.
