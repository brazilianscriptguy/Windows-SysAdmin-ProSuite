<div align="center">

# DotNet-API

### DotNet-API — Active Directory SSO Integration

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/DotNet-API) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Intended LDAP Configuration](https://img.shields.io/badge/Intended%20LDAP%20Configuration-3978AD?style=flat-square)](#intended-ldap-configuration)
[![Running the API](https://img.shields.io/badge/Running%20the%20API-3978AD?style=flat-square)](#running-the-api)
[![API Endpoints](https://img.shields.io/badge/API%20Endpoints-3978AD?style=flat-square)](#api-endpoints)
[![Security Notes](https://img.shields.io/badge/Security%20Notes-3978AD?style=flat-square)](#security-notes)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Use only in an isolated test environment until TLS, certificate validation, input escaping, authentication/authorization, secret injection, supported dependencies and operational error handling have been reviewed. Do not expose the example API or send production credentials over plaintext LDAP/HTTP.

> [!WARNING]
> **Implementation status:** The checked-in solution references `DotNetSSO.API/DotNetSSO.API.csproj`, which is missing. `LdapService.cs` still contains a literal configuration placeholder and does not load `LDAP_PASSWORD`. This is a reference scaffold; restore the project file and implement/validate secure configuration and LDAP transport before any build or deployment.

> Hostnames, DNs and secret placeholders in configuration examples are illustrative; replace them with approved values and verify encrypted transport before connecting to any directory.

<a name="overview"></a>

## 📝 Overview

The **DotNet-API** module is an **ASP.NET Core–based REST API** that implements **LDAP-based Single Sign-On (SSO)** authentication against **Microsoft Active Directory**.

This integration follows the same **security, configuration, and architectural standards** defined in the **ActiveDirectory-SSO-Integrations** suite, enabling **consistent, auditable, and reusable SSO patterns** across enterprise environments.

Key objectives:

- Centralized authentication via Active Directory  
- Secure LDAP bind using **service accounts (InetOrgPerson)**  
- Clean separation between authentication logic, middleware, and API endpoints  
- Ready for enterprise deployment and extension  

<a name="folder-structure"></a>

## 📁 Folder Structure

```
ActiveDirectory-SSO-Integrations/
└── DotNet-API/
    ├── DotNetSSO.sln
    ├── README.md
    └── DotNetSSO.API/
        ├── Program.cs
        ├── Startup.cs
        ├── appsettings.json
        ├── appsettings.Development.json
        ├── ldapsettings.json
        ├── Controllers/
        │   ├── AuthController.cs
        │   └── UserController.cs
        ├── Services/
        │   └── LdapService.cs
        ├── Middleware/
        │   └── AuthenticationMiddleware.cs
        └── Models/
            └── UserModel.cs
```

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- .NET 6.0 or later  
- Active Directory domain with LDAP enabled  
- Dedicated LDAP bind account (InetOrgPerson, least privilege)  
- Visual Studio or VS Code  
- Postman or curl for API testing  

<a name="intended-ldap-configuration"></a>

## ⚙️ Intended LDAP Configuration

The following is the documented configuration shape, not configuration currently consumed by the LDAP service. Do not embed a real bind secret.

```json
{
  "LdapSettings": {
    "LdapServer": "ldaps://gc01.ad.brazilianscriptguy.com:3269",
    "BaseDn": "dc=ad,dc=brazilianscriptguy,dc=com",
    "BindDn": "cn=ad-sso-authentication,ou=ServiceAccounts,dc=ad,dc=brazilianscriptguy,dc=com",
    "BindPassword": "${LDAP_PASSWORD}",
    "UserFilter": "(sAMAccountName={0})"
  }
}
```

<a name="running-the-api"></a>

## 🚀 Running the API

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
cd Windows-SysAdmin-ProSuite/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/DotNet-API
```

The solution currently lacks its referenced `.csproj`; do not treat `dotnet run` as a working command until the project and secure LDAP configuration are completed.

<a name="api-endpoints"></a>

## 🔄 API Endpoints

| Method | Intended endpoint |
| --- | --- |
| POST | `/api/auth/login` |
| GET | `/api/user/{username}` |

<a name="security-notes"></a>

## 🔐 Security Notes

- LDAP bind with least privilege  
- No interactive logon  
- Middleware-enforced authentication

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
