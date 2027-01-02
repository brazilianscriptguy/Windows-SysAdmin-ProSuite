<div align="center">

# SpringBoot-API

### SpringBoot-API: Active Directory SSO Integration

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](../README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations/SpringBoot-API) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Global Catalog](https://img.shields.io/badge/Global%20Catalog-3978AD?style=flat-square)](#global-catalog)
[![Configuration](https://img.shields.io/badge/Configuration-3978AD?style=flat-square)](#configuration)
[![Source Files](https://img.shields.io/badge/Source%20Files-3978AD?style=flat-square)](#source-files)
[![Build & Test](https://img.shields.io/badge/Build%20%26%20Test-3978AD?style=flat-square)](#build-test)
[![Authentication](https://img.shields.io/badge/Authentication-3978AD?style=flat-square)](#authentication)
[![Security](https://img.shields.io/badge/Security-3978AD?style=flat-square)](#security)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

> [!IMPORTANT]
> Revised reference implementation; production approval requires dependency builds, security review, and a non-production AD/PKI integration test.

<a name="global-catalog"></a>

## 🌐 Global Catalog Transport

| Mode | TCP | TLS |
| --- | --- | --- |
| **GC (default)** | **3268** | `ldap://` with mandatory StartTLS before either password bind. |
| **Secure GC** | **3269** | `ldaps://` with TLS established before either password bind. |

Both modes require server name and trusted CA chain validation. There is no cleartext bind, certificate bypass, referral chasing, or automatic downgrade. Use a GC server certificate with Server Authentication EKU, matching DNS SAN, private key on the DC, and a valid trusted chain. Configure TLS 1.2+ in the runtime/OS policy. Do not export the DC private key to an application.

---

<a name="configuration"></a>

## ⚙️ Configuration & CA Trust

| Variable | Default / required | Purpose |
| --- | --- | --- |
| `LDAP_HOST` | `gc01.ad.brazilianscriptguy.com` | Replace the illustrative FQDN with your actual GC hostname matching the certificate. |
| `LDAP_PORT` | `3268` | 3268 StartTLS or 3269 LDAPS; other ports rejected. |
| `LDAP_BASE_DN` | Empty | Forest-wide GC subtree search; optionally restrict to a naming context. |
| `LDAP_BIND_DN` | Required | Dedicated read-only service account DN or UPN. |
| `LDAP_PASSWORD` | Required | Inject via approved secret store or deployment environment. |
| `LDAP_TIMEOUT` | `5` | LDAP connect/operation timeout seconds (1–30). |

JVM default trust manager and explicit hostname verifier. Provision trusted CA roots/intermediates in JVM trust store or a dedicated PKCS12 trust store via javax.net.ssl.trustStore and secure deployment configuration. Configure JVM TLS 1.2+ policy.

---

<a name="source-files"></a>

## 📁 Source Files

| Resource | Repository file |
| --- | --- |
| pom.xml | [![pom.xml](https://img.shields.io/badge/pom.xml-3978AD?style=flat-square&logo=github&logoColor=white)](pom.xml) |
| LdapConfig.java | [![LdapConfig.java](https://img.shields.io/badge/LdapConfig.java-3978AD?style=flat-square&logo=github&logoColor=white)](src/main/java/com/example/springbootsso/config/LdapConfig.java) |
| LdapService.java | [![LdapService.java](https://img.shields.io/badge/LdapService.java-3978AD?style=flat-square&logo=github&logoColor=white)](src/main/java/com/example/springbootsso/services/LdapService.java) |
| SecurityConfig.java | [![SecurityConfig.java](https://img.shields.io/badge/SecurityConfig.java-3978AD?style=flat-square&logo=github&logoColor=white)](src/main/java/com/example/springbootsso/config/SecurityConfig.java) |
| application.yml | [![application.yml](https://img.shields.io/badge/application.yml-3978AD?style=flat-square&logo=github&logoColor=white)](src/main/resources/application.yml) |
| SpringBootSsoApplicationTests.java | [![SpringBootSsoApplicationTests.java](https://img.shields.io/badge/SpringBootSsoApplicationTests.java-3978AD?style=flat-square&logo=github&logoColor=white)](src/test/java/com/example/springbootsso/SpringBootSsoApplicationTests.java) |

---

<a name="build-test"></a>

## 🚀 Build & Test

Java 21 LTS; Maven, Spring Boot 4.2.1, UnboundID LDAP SDK 7.0.7.

```bash
mvn test
mvn package
mvn spring-boot:run
```

Default development backend: `127.0.0.1:8080`. Use an HTTPS gateway; do not expose plaintext HTTP or production passwords.

---

<a name="authentication"></a>

## 🔐 Authentication & Endpoints

| Phase | Behavior |
| --- | --- |
| Input | Reject empty passwords, malformed names and NetBIOS-qualified names. Prefer full UPN; exact sAMAccountName accepted only if unique. |
| Lookup | Establish TLS, bind read-only service identity, perform escaped, bounded person/user search. |
| Verification | Close lookup connection; bind the exact matched DN with user password over a new validated TLS connection. |
| Profile | Return minimal username, UPN, display name, email; no raw LDAP errors, DN, or credentials. |

The GC contains a partial attribute set, so some attributes may be missing. GC group membership is not comprehensive authorization evidence. Query the owning domain with a separately validated design for full attribute/authorization requirements.

| Method & route | Authentication | Result |
| --- | --- | --- |
| `POST /api/auth/login` | JSON username/password | 200 verified profile, 400 invalid input, 401 invalid or ambiguous identity, 503 directory unavailable. |
| `GET /api/user/{username}` or `/api/users/{username}` | HTTP Basic over HTTPS, validated on each request | Self-profile for the login identity or returned UPN only; 401, 403, or 503 on failure. |

The response is not a session token. Do not pass credentials in URLs or command-line arguments.

---

<a name="security"></a>

## 🛡️ Security & Validation

| Control | Operational requirement |
| --- | --- |
| HTTP | Loopback development listener only; deploy behind HTTPS with trusted reverse proxy, request size/time limits, rate limiting, and bounded concurrency. |
| Identity | LDAP credential validation is not Kerberos SSO, SAML, OIDC, or token issuance. Use a separately reviewed IdP for federation. |
| Credentials | Least-privilege read-only service account; deny interactive logon, rotate secrets, no passwords or LDAP responses in logs. |
| PKI | Verify root/intermediate CA fingerprints and trust, DNS SAN, expiration, revocation policy and TLS 1.2+ support. Never disable validation. |
| Reliability | Do not retry failed binds blindly or expose raw directory errors; test disabled/locked accounts and lockout policy. |
| Readiness | Build/test dependencies and validate both ports with a non-production multi-domain GC before production approval. |

[![GC Validation Checklist](https://img.shields.io/badge/GC%20Validation%20Checklist-3978AD?style=flat-square&logo=github&logoColor=white)](../README.md#validation-checklist)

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
