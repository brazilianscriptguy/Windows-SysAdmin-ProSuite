# Registry Policy Reconciliation

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Module Docs](https://img.shields.io/badge/Module%20Docs-3978AD?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/ITSM-Templates-WKS) [![Security](https://img.shields.io/badge/Security-B45C26?style=for-the-badge&logo=github&logoColor=white&labelColor=161B22)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md)

The companion CSV accounts for all 71 source value directives (including case variants). The three static baseline REG files remain the only unconditional imports. Five REG example files document portable policy structure; never import them directly. The profile policy controller is authoritative for active settings.

| Policy | Public edition |
| --- | --- |
| Domain ingress | Obsolete compatibility flags removed; existing UNC hardening preserved |
| UAC, SMB | EnableLUA and RestrictNullSessAccess; optional administrative-share restoration with backup |
| Browser, OEM | Explicit homepage, owner, organization, description, logo, support URL |
| WSUS | HTTPS endpoint, optional target group and scheduling, independent reset/detection opt-ins |
| Lock screen | Optional ADMX policy; verify Windows edition and effective policy |
| Legacy overrides | Audit only; do not delete unrelated or domain-owned policy values |

The original WSUS procedure removed many reboot/deadline/deferral settings. They are accounted for but intentionally not blindly removed. Disable the profile schedule unless the organization has approved it. A registry value is not proof the current Windows build honors it. Review the CSV, convergence and effective policy in the pilot.
