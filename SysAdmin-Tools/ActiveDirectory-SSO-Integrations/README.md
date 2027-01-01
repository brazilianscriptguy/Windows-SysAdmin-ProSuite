<div align="center">

# ActiveDirectory-SSO-Integrations

### LDAP Authentication · Cross-Platform SSO · Identity Federation

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Module Catalog](https://img.shields.io/badge/Module%20Catalog-3978AD?style=flat-square)](#module-catalog)
[![Usage Instructions](https://img.shields.io/badge/Usage%20Instructions-3978AD?style=flat-square)](#usage-instructions)
[![Best Practices — InetOrgPerson SSO Account](https://img.shields.io/badge/Best%20Practices%20%E2%80%94%20InetOrgPerson%20SSO%20Account-3978AD?style=flat-square)](#best-practices-inetorgperson-sso-account)
[![Complementary Files](https://img.shields.io/badge/Complementary%20Files-3978AD?style=flat-square)](#complementary-files)
[![Optimization Tips](https://img.shields.io/badge/Optimization%20Tips-3978AD?style=flat-square)](#optimization-tips)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> These are reference implementations, not a blanket production certification. Validate encrypted LDAP transport, trust, authentication and authorization, credential injection, input escaping, session handling and dependency support per stack before use.

<a name="overview"></a>

## 🧭 Overview

The **ActiveDirectory-SSO-Integrations** suite provides **cross-platform reference implementations** for enabling **Single Sign-On (SSO)** against **Microsoft Active Directory** using the **LDAP protocol**.

Each module follows a **standardized configuration model** to ensure:

- Predictable authentication flows  
- Secure credential handling  
- Consistent behavior across technology stacks  
- Easy portability between environments  

The documented service-account pattern uses `InetOrgPerson` where appropriate; actual supported user-object and authentication behavior depends on each implementation.

---

<a name="key-features"></a>

## 🌟 Key Features

| Capability | Purpose |
| --- | --- |
| **Cross-Technology Compatibility** | .NET, Flask, Node.js, PHP, and Spring Boot |
| **Secure Bind Credentials** | Environment variables or secret stores (no hard-coded passwords) |
| **Modular Architecture** | Isolated configs and logic per stack |
| **Standard LDAP Flow** | Unified filters and attribute usage via `InetOrgPerson` |

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

- **🔐 LDAP Bind Account (`InetOrgPerson`)**  
  Delegated service account with **read-only permissions** (never use domain admins)

- **💻 Language Runtimes**
  - **.NET SDK** — `DotNet-API`  
  - **Python 3.x + ldap3** — `Flask-API`  
  - **Node.js + passport-ldapauth** — `NodeJS-API`  
  - **PHP 8.1+** with LDAP extension — `PHP-API`  
  - **JDK 17+** — Spring Boot + Spring Security LDAP  

- **🔑 Secure Credentials**  
  Environment variable `LDAP_PASSWORD` must be securely defined

- **📂 Configuration Files**
  - `appsettings.json` — .NET  
  - `config.py` — Flask  
  - `config/ldap.config.json` — Node.js  
  - `.env` — PHP  
  - `application.yml` — Spring Boot  

---

<a name="module-catalog"></a>

## 📁 Module Catalog

| Folder | Description | Documentation |
|------|-------------| --- |
| `DotNet-API` | ASP.NET Core API with custom LDAP middleware and JSON-based configuration | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/DotNet-API/README.md) |
| `Flask-API` | Python Flask REST API using `ldap3` and centralized environment variables | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/Flask-API/README.md) |
| `NodeJS-API` | Express.js integration using `passport-ldapauth` | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/NodeJS-API/README.md) |
| `PHP-API` | Native PHP LDAP authentication with fallback logic | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/PHP-API/README.md) |
| `SpringBoot-API` | Spring Security LDAP integration with YAML profiles | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/SpringBoot-API/README.md) |

---

<a name="usage-instructions"></a>

## 🚀 Usage Instructions

> The commands are reference workflows, not production-ready deployment instructions. Consult each stack's implementation-status notice and resolve its prerequisites first.

1. **Set Environment Variables**  
   Define `LDAP_PASSWORD` securely in the OS or deployment platform

2. **Adjust Configuration Files**  
   Update LDAP host, port, base DN, bind DN, and filters

3. **Run the Application** (per module)

### ▶️ Execution Commands

**DotNet-API** — reference scaffold; restore the missing project file and validate secure configuration before attempting a build.

**Flask-API**
```bash
pip install -r requirements.txt
python app.py
```

**NodeJS-API** — resolve the credential-injection gap described in its README before authenticated use.
```bash
npm install
npm start
```

**PHP-API**
```bash
composer install
php -S localhost:8000 -t public
```

**SpringBoot-API** — prospective command after Maven metadata is repaired and validated.
```bash
mvn spring-boot:run
```

---

<a name="best-practices-inetorgperson-sso-account"></a>

## 🔐 Best Practices — InetOrgPerson SSO Account

Use a **dedicated service account** based on `InetOrgPerson` with **least-privilege delegation**.

### 🛡️ Recommended Controls

- Read-only access to required attributes only  
- Restricted search scopes (Base / OneLevel / Subtree)  
- Disable interactive logon  
- Enable password expiration and rotation  
- Prevent delegation and lateral movement  

### 📌 Example Service Account

- **Account**: `HEADQ\ad-sso-authentication`  
- **DN**: `CN=ad-sso-authentication,OU=ServiceAccounts,DC=headq,DC=scriptguy`  
- **Type**: `InetOrgPerson` (service account)

---

<a name="complementary-files"></a>

## 📄 Complementary Files

- `PHP-API/.env.example` — Sample environment configuration for PHP; Flask reads LDAP_PASSWORD via its Python configuration  
- `ldap.config.json` — Node.js LDAP configuration  
- `application.yml` — Spring Boot LDAP profile  

---

<a name="optimization-tips"></a>

## 💡 Optimization Tips

- Apply **least-privilege** consistently  
- Use **Docker / CI pipelines** with injected secrets  
- Centralize credentials using **Azure Key Vault**, **HashiCorp Vault**, or equivalent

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
