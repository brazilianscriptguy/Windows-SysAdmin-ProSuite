<div align="center">

# Flask-API

### Flask-API — Active Directory SSO Integration

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/Flask-API) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Folder Structure](https://img.shields.io/badge/Folder%20Structure-3978AD?style=flat-square)](#folder-structure)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![LDAP Configuration](https://img.shields.io/badge/LDAP%20Configuration-3978AD?style=flat-square)](#ldap-configuration)
[![Isolated Development Workflow](https://img.shields.io/badge/Isolated%20Development%20Workflow-3978AD?style=flat-square)](#isolated-development-workflow)
[![API Endpoints](https://img.shields.io/badge/API%20Endpoints-3978AD?style=flat-square)](#api-endpoints)
[![Security Notes](https://img.shields.io/badge/Security%20Notes-3978AD?style=flat-square)](#security-notes)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Use only in an isolated test environment until TLS, certificate validation, input escaping, authentication/authorization, secret injection, supported dependencies and operational error handling have been reviewed. Do not expose the example API or send production credentials over plaintext LDAP/HTTP.

> [!WARNING]
> **Implementation status:** `app.py` currently enables Flask debug mode and binds to all interfaces; the example config uses an unencrypted LDAP endpoint. Do not expose it to a network or production directory; restrict to isolated testing until debug, transport and API authorization are hardened. The current configuration reads the password from `LDAP_PASSWORD`.

> Hostnames, DNs and secret placeholders in configuration examples are illustrative; replace them with approved values and verify encrypted transport before connecting to any directory.

<a name="overview"></a>

## 📝 Overview

The **Flask-API** module is a **Python-based REST API** built with **Flask** that provides **LDAP-based Single Sign-On (SSO)** authentication against **Microsoft Active Directory**, using the `ldap3` library.

This integration follows the same **security, configuration, and architectural standards** defined across the **ActiveDirectory-SSO-Integrations** suite, ensuring **consistent, auditable, and reusable SSO patterns** for enterprise environments.

Primary goals:

- Centralized authentication via Active Directory  
- Secure LDAP bind using **service accounts (InetOrgPerson)**  
- Middleware-enforced authentication flow  
- Lightweight, extensible REST interface  

---

<a name="folder-structure"></a>

## 📁 Folder Structure

```
ActiveDirectory-SSO-Integrations/
└── Flask-API/
    ├── requirements.txt
    ├── app.py
    ├── config.py
    ├── controllers/
    │   ├── auth_controller.py
    │   └── user_controller.py
    ├── middleware/
    │   └── ldap_auth_middleware.py
    ├── utils/
    │   └── logger.py
    └── README.md
```

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- Python **3.8+**  
- Active Directory domain with LDAP enabled  
- Dedicated LDAP bind account (InetOrgPerson, least privilege)  
- pip / virtualenv  
- Postman or curl for API testing  

---

<a name="ldap-configuration"></a>

## ⚙️ LDAP Configuration

Edit `config.py` and configure LDAP parameters:

```python
LDAP_CONFIG = {
    "LDAP_SERVER": "ldaps://gc01.ad.brazilianscriptguy.com:3269",
    "BASE_DN": "dc=ad,dc=brazilianscriptguy,dc=com",
    "BIND_DN": "cn=ad-sso-authentication,ou=ServiceAccounts,dc=ad,dc=brazilianscriptguy,dc=com",
    "BIND_PASSWORD": os.getenv("LDAP_PASSWORD"),
    "USER_SEARCH_FILTER": "(sAMAccountName={username})"
}
```

> 🔐 **Security note:** never hardcode credentials. Always inject `LDAP_PASSWORD` via environment variables or a secure secret store.

---

<a name="isolated-development-workflow"></a>

## 🚀 Isolated Development Workflow

```bash
git clone https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite.git
cd Windows-SysAdmin-ProSuite/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/Flask-API
```

```bash
export LDAP_PASSWORD="<test-secret-placeholder>"
pip install -r requirements.txt
python app.py
```

---

<a name="api-endpoints"></a>

## 🔄 API Endpoints

### Authenticate User
`POST /api/auth/login`

### Retrieve User Details
`GET /api/user/{username}`

Example:
```bash
curl -X GET http://localhost:5000/api/user/john.doe
```

---

<a name="security-notes"></a>

## 🔐 Security Notes

- LDAP bind uses **least-privilege service account**
- Interactive logon disabled for bind account
- Authentication enforced via middleware
- Suitable for containerized and on-prem deployments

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
