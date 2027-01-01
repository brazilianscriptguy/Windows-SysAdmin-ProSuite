<div align="center">

# PHP-API

### PHP-API: Active Directory SSO Integration with LdapRecord

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/PHP-API) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Configuration (.env)](https://img.shields.io/badge/Configuration%20(.env)-3978AD?style=flat-square)](#configuration-env)
[![Installation & Quick Start](https://img.shields.io/badge/Installation%20%26%20Quick%20Start-3978AD?style=flat-square)](#installation-quick-start)
[![Authentication Flow](https://img.shields.io/badge/Authentication%20Flow-3978AD?style=flat-square)](#authentication-flow)
[![Important Security Notes](https://img.shields.io/badge/Important%20Security%20Notes-3978AD?style=flat-square)](#important-security-notes)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Use only in an isolated test environment until TLS, certificate validation, input escaping, authentication/authorization, secret injection, supported dependencies and operational error handling have been reviewed. Do not expose the example API or send production credentials over plaintext LDAP/HTTP.

> [!WARNING]
> **Implementation status:** The checked-in `.env.example` defaults to plain LDAP on 3268. Configure validated LDAPS on 3269 with SSL enabled and a trusted server certificate; review credential and session handling before production. Reverse-proxy SSO must accept `REMOTE_USER` only from a trusted authentication boundary.

> Hostnames, DNs and secret placeholders in configuration examples are illustrative; replace them with approved values and verify encrypted transport before connecting to any directory.

<a name="overview"></a>

## 📝 Overview

Lightweight, secure and enterprise-grade **LDAP Single Sign-On (SSO)** module for **Active Directory** multi-domain forests using **LdapRecord** and **Global Catalog**.

Supports:
- Transparent SSO via `REMOTE_USER` (Kerberos/NTLM/reverse-proxy)
- Credential-based fallback (login form)

Follows institutional Windows/PHP security & maintainability patterns.

<a name="key-features"></a>

## ✅ Key Features

- Forest-wide authentication via Global Catalog
- Dual mode: SSO + manual login fallback
- Read-only service account (least privilege)
- No credentials stored in source code
- Optional rejection of non-user objects (e.g. `inetOrgPerson`)
- LDAPS configuration support; validate server certificate trust and transport
- Centralized connection logic
- PHP 8.1+ compatible (legacy & modern stacks)

<a name="folder-structure"></a>

## 📁 Folder Structure

```text
ActiveDirectory-SSO-Integrations/
└── PHP-API/
    ├── public/
    │   ├── index.php       # SSO entry point / router
    │   ├── login.php       # Manual login form + CSRF
    │   ├── dashboard.php   # Protected page example
    │   └── logout.php      # Secure session termination
    │
    ├── src/
    │   └── Auth/
    │       └── LdapService.php     # Connection + auth logic
    │
    ├── .env.example
    ├── .env                    # gitignore
    ├── composer.json
    └── README.md
```

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- PHP ≥ 8.1
- Apache or Nginx + PHP-FPM
- Active Directory forest with Global Catalog enabled
- Read-only service account
- Composer

<a name="configuration-env"></a>

## ⚙️ Configuration (.env)

Create `.env` from `.env.example`:

```env
LDAP_HOST=dc-gc01.example.corp
LDAP_PORT=3269
LDAP_USE_SSL=true
LDAP_BASE_DN=dc=example,dc=corp
LDAP_USERNAME=svc-sso-readonly@example.corp
LDAP_PASSWORD=<inject-through-approved-secret-handling>
LDAP_TIMEOUT=5
```

> **Security rule**  
> Never commit `.env`. Use vault / secrets manager in production.

<a name="installation-quick-start"></a>

## 🚀 Installation & Quick Start

```bash
cd SysAdmin-Tools/ActiveDirectory-SSO-Integrations/PHP-API
cp .env.example .env           # edit with real values
composer install --no-dev
php -S localhost:8000 -t public
```

Open: `http://localhost:8000`

<a name="authentication-flow"></a>

## 🔐 Authentication Flow

1. `index.php` → detects `REMOTE_USER` (SSO) or redirects to `login.php`
2. Form submit → `login.php` attempts LDAP bind
3. Success → session created → `dashboard.php`
4. `logout.php` → secure session destroy

**Central auth logic** (`src/Auth/LdapService.php`):

---

<a name="important-security-notes"></a>

## 🔒 Important Security Notes

- Prefer **LDAPS (3269)** over plaintext (3268) – migrate ASAP
- Use **UPN** format for bind credentials
- Enforce **LDAP Signing** + **Channel Binding** on DCs
- Account policies (lockout, expiry) handled by AD – not PHP
- Never log passwords or sensitive bind data
- Rotate service account password regularly
- Consider IP restrictions / mTLS for stronger control

---

<a name="contributing-reuse"></a>

## 🤝 Contributing & Reuse

| Area | Guidance | Resource |
| --- | --- | --- |
| Contribution | Submit focused fixes with validation and rationale. | [![Contributing](https://img.shields.io/badge/Contributing-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/CONTRIBUTING.md) |
| Issue reporting | Include affected tool, runtime, reproduction steps and sanitized logs. | [![Issues](https://img.shields.io/badge/Issues-8957E5?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/issues) |
| Security | Report suspected vulnerabilities privately; never publish secrets or production data. | [![Security Policy](https://img.shields.io/badge/Security%20Policy-B45C26?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/.github/SECURITY.md) |
| Reuse & citation | Comply with the MIT license and use the project citation metadata for scholarly or institutional reuse. | [![MIT](https://img.shields.io/badge/MIT-238636?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt) [![CITATION.cff](https://img.shields.io/badge/CITATION.cff-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/CITATION.cff) |

© 2027 Luiz Hamilton Silva · MIT License · Windows-SysAdmin-ProSuite
