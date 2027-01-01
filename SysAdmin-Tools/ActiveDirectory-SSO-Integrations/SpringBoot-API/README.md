<div align="center">

# SpringBoot-API

### SpringBoot-API: Active Directory SSO Integration

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/SpringBoot-API) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Overview](https://img.shields.io/badge/Overview-3978AD?style=flat-square)](#overview)
[![Key Features](https://img.shields.io/badge/Key%20Features-3978AD?style=flat-square)](#key-features)
[![Prerequisites](https://img.shields.io/badge/Prerequisites-3978AD?style=flat-square)](#prerequisites)
[![Project Structure](https://img.shields.io/badge/Project%20Structure-3978AD?style=flat-square)](#project-structure)
[![Configuration](https://img.shields.io/badge/Configuration-3978AD?style=flat-square)](#configuration)
[![Intended Build and Run Workflow](https://img.shields.io/badge/Intended%20Build%20and%20Run%20Workflow-3978AD?style=flat-square)](#intended-build-and-run-workflow)
[![API Endpoints](https://img.shields.io/badge/API%20Endpoints-3978AD?style=flat-square)](#api-endpoints)
[![Security & Best Practices](https://img.shields.io/badge/Security%20%26%20Best%20Practices-3978AD?style=flat-square)](#security-best-practices)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Use only in an isolated test environment until TLS, certificate validation, input escaping, authentication/authorization, secret injection, supported dependencies and operational error handling have been reviewed. Do not expose the example API or send production credentials over plaintext LDAP/HTTP.

> [!WARNING]
> **Implementation status:** The checked-in `pom.xml` has unversioned dependencies and no Spring Boot parent or plugin; the documented build is an intended workflow, not a verified runnable build. The provider also contains a literal LDAP endpoint. Resolve Maven metadata and externalize/validate TLS configuration before deployment.

> Hostnames, DNs and secret placeholders in configuration examples are illustrative; replace them with approved values and verify encrypted transport before connecting to any directory.

<a name="overview"></a>

## 📝 Overview

The **SpringBoot-API** module delivers an **Java REST API reference scaffold** that implements **LDAP-based Single Sign-On (SSO)** authentication against **Microsoft Active Directory**.

It follows the same **architecture, security posture, configuration model, and documentation standards** used across the **ActiveDirectory-SSO-Integrations** suite, ensuring predictable behavior, auditability, and ease of integration in corporate environments.

This implementation is suitable for:
- Enterprise backends
- Microservices
- Internal portals
- Cross-domain / forest-wide authentication via **Global Catalog (GC)**

---

<a name="key-features"></a>

## ✅ Key Features

- 🔐 **LDAP / AD Authentication**
  - Native Spring Security + LDAP integration
  - Forest-wide authentication via the Global Catalog; validated LDAPS is required before production use

- 🧩 **Modular & Profile-Based Configuration**
  - `application.yml`, `application-dev.yml`, `application-prod.yml`
  - Environment-variable driven secrets

- 🏢 **Enterprise Security Design**
  - Least-privilege service account
  - No hardcoded credentials
  - Separation of config, auth, and controllers

- 🔄 **RESTful Endpoints**
  - Authentication
  - User identity lookup
  - Ready for JWT or downstream SSO chaining

---

<a name="prerequisites"></a>

## 🛠️ Prerequisites

### 1️⃣ Java Platform
- **JDK 17+**
- Recommended distributions: Temurin, Oracle JDK, OpenJDK

### 2️⃣ Build Tool
- **Apache Maven 3.9+**

### 3️⃣ Directory Services
- Microsoft **Active Directory**
- **Global Catalog enabled**
- LDAP service account with **read-only permissions**

### 4️⃣ Testing Tools
- Postman or cURL

---

<a name="project-structure"></a>

## 📁 Project Structure

```
SpringBoot-API/
├── pom.xml
├── src/
│   ├── main/
│   │   ├── java/com/example/springbootsso/
│   │   │   ├── SpringBootSsoApplication.java
│   │   │   ├── config/
│   │   │   │   ├── SecurityConfig.java
│   │   │   │   └── LdapConfig.java
│   │   │   ├── controllers/
│   │   │   │   ├── AuthController.java
│   │   │   │   └── UserController.java
│   │   │   ├── services/
│   │   │   │   └── LdapService.java
│   │   │   └── models/
│   │   │       └── UserModel.java
│   │   └── resources/
│   │       ├── application.yml
│   │       ├── application-dev.yml
│   │       └── application-prod.yml
│   └── test/
│       └── SpringBootSsoApplicationTests.java
└── README.md
```

---

<a name="configuration"></a>

## ⚙️ Configuration

Configure LDAP and AD parameters in `application.yml`:

```yaml
spring:
  ldap:
    urls: ldaps://gc01.ad.brazilianscriptguy.com:3269
    base: dc=ad,dc=brazilianscriptguy,dc=com
    username: ad-sso-authentication@headq
    password: ${LDAP_PASSWORD}
    user-search-filter: (sAMAccountName={0})
    group-search-base: dc=ad,dc=brazilianscriptguy,dc=com

server:
  port: 8080
```

> 🔐 **Security note:**  
> Always inject `LDAP_PASSWORD` via environment variables or secret managers.

---

<a name="intended-build-and-run-workflow"></a>

## 🚀 Intended Build and Run Workflow

### 1️⃣ Set Environment Variable

```bash
export LDAP_PASSWORD="<test-secret-placeholder>"
```

### 2️⃣ Build the Project

```bash
mvn clean package
```

### 3️⃣ Start the API

```bash
# After fixing the Maven build and verifying the executable JAR:
# java -jar target/<verified-artifact>.jar
```

The API will be available at:  
`http://localhost:8080`

---

<a name="api-endpoints"></a>

## 🔄 API Endpoints

### 🔑 Authenticate User

**POST** `/api/auth/login`

```json
{
  "username": "john.doe",
  "password": "<test-secret-placeholder>"
}
```

### 👤 Retrieve User Details

**GET** `/api/user/{username}`

```bash
curl http://localhost:8080/api/user/john.doe
```

---

<a name="security-best-practices"></a>

## 🔒 Security & Best Practices

- Use **dedicated LDAP service accounts**
- Never grant Domain Admin privileges
- Prefer **Global Catalog** for multi-domain forests
- Externalize secrets (Vault, Azure Key Vault, Kubernetes Secrets)
- Add TLS (`ldaps://`) in production environments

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
