<div align="center">

# NodeJS-API

### NodeJS-API — Active Directory SSO Integration

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/NodeJS-API) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![LDAP Configuration](https://img.shields.io/badge/LDAP%20Configuration-3978AD?style=flat-square)](#ldap-configuration)
[![Running the API](https://img.shields.io/badge/Running%20the%20API-3978AD?style=flat-square)](#running-the-api)
[![API Endpoints](https://img.shields.io/badge/API%20Endpoints-3978AD?style=flat-square)](#api-endpoints)
[![Security Notes](https://img.shields.io/badge/Security%20Notes-3978AD?style=flat-square)](#security-notes)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Use only in an isolated test environment until TLS, certificate validation, input escaping, authentication/authorization, secret injection, supported dependencies and operational error handling have been reviewed. Do not expose the example API or send production credentials over plaintext LDAP/HTTP.

> [!WARNING]
> **Implementation status:** `app.js` passes the JSON configuration directly to Passport; setting `LDAP_PASSWORD` alone does not resolve the literal `${LDAP_PASSWORD}` in `config/ldap.config.json`. Implement and verify secure environment-variable injection before authenticating. The current user route is mounted under `/api/users`.

> Hostnames, DNs and secret placeholders in configuration examples are illustrative; replace them with approved values and verify encrypted transport before connecting to any directory.

<a name="overview"></a>

## 📝 Overview

The **NodeJS-API** module provides a **Node.js + Express–based REST API** that implements **LDAP-based Single Sign-On (SSO)** authentication against **Microsoft Active Directory** using the `passport-ldapauth` strategy.

This module follows the same **security, configuration, and architectural standards** defined across the **ActiveDirectory-SSO-Integrations** suite, enabling **consistent, auditable, and reusable SSO integrations** across heterogeneous application stacks.

Primary objectives:

- Centralized authentication via Active Directory  
- Secure LDAP bind using **least-privilege service accounts (InetOrgPerson)**  
- Middleware-enforced authentication flow  
- Token-ready API design for enterprise applications  

---

<a name="folder-structure"></a>

## 📁 Folder Structure

```
ActiveDirectory-SSO-Integrations/
└── NodeJS-API/
    ├── package.json
    ├── app.js
    ├── config/
    │   └── ldap.config.json
    ├── controllers/
    │   ├── authController.js
    │   └── userController.js
    ├── middleware/
    │   └── ldapAuthMiddleware.js
    ├── routes/
    │   ├── authRoutes.js
    │   └── userRoutes.js
    ├── utils/
    │   └── logger.js
    └── README.md
```

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- Node.js **16+** and npm  
- Active Directory domain with LDAP enabled  
- Dedicated LDAP bind account (InetOrgPerson, least privilege)  
- Postman or curl for API testing  

---

<a name="ldap-configuration"></a>

## ⚙️ LDAP Configuration

Edit `config/ldap.config.json` and configure LDAP parameters:

```json
{
  "server": {
    "url": "ldaps://gc01.ad.brazilianscriptguy.com:3269",
    "bindDn": "cn=ad-sso-authentication,ou=ServiceAccounts,dc=ad,dc=brazilianscriptguy,dc=com",
    "bindCredentials": "${LDAP_PASSWORD}",
    "searchBase": "dc=ad,dc=brazilianscriptguy,dc=com",
    "searchFilter": "(sAMAccountName={{username}})"
  }
}
```

> 🔐 **Security note:** never store credentials in source code. Inject `LDAP_PASSWORD` via environment variables or a secure secrets manager.

---

<a name="running-the-api"></a>

## 🚀 Running the API

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
cd Windows-SysAdmin-ProSuite/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/NodeJS-API
```

```bash
export LDAP_PASSWORD="<test-secret-placeholder>"
npm install
npm start
```

The example defaults to port 3000. Verify credential injection and bind/listen settings before any authenticated use.

---

<a name="api-endpoints"></a>

## 🔄 API Endpoints

### Authenticate User
`POST /api/auth/login`

### Retrieve User Details
`GET /api/users/:username`

Example:
```bash
curl -X GET http://localhost:3000/api/users/john.doe
```

---

<a name="security-notes"></a>

## 🔐 Security Notes

- LDAP bind uses **least-privilege service account**
- Interactive logon disabled for bind account
- Authentication enforced via middleware
- Designed for on‑premises, hybrid, or containerized deployments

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
