<div align="center">

# ActiveDirectory-SSO-Integrations

### Global Catalog Authentication · Active Directory · PKI-Validated TLS

[![ActiveDirectory-SSO-Integrations](https://raw.githubusercontent.com/brazilianscriptguy/brazilianscriptguy/cefd76b9d7592af4a4e3943195bebc559675c65c/assets/module-badges/ActiveDirectory-SSO-Integrations.svg)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations)

[![Suite Home](https://img.shields.io/badge/Suite%20Home-24292F?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite) [![Parent Module](https://img.shields.io/badge/Parent%20Module-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/SysAdmin-Tools/README.md) [![Source](https://img.shields.io/badge/Source-3978AD?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/tree/main/SysAdmin-Tools/ActiveDirectory-SSO-Integrations) [![Releases](https://img.shields.io/badge/Releases-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/releases?q=AD-SSO-Integrations) [![MIT License](https://img.shields.io/badge/MIT%20License-238636?style=for-the-badge&logo=github&logoColor=white)](https://github.com/brazilianscriptguy/Windows-SysAdmin-ProSuite/blob/main/LICENSE.txt)

</div>

**Explore this documentation:**

[![Global Catalog](https://img.shields.io/badge/Global%20Catalog-3978AD?style=flat-square)](#global-catalog)
[![Module Catalog](https://img.shields.io/badge/Module%20Catalog-3978AD?style=flat-square)](#module-catalog)
[![Configuration](https://img.shields.io/badge/Configuration-3978AD?style=flat-square)](#configuration)
[![Authentication](https://img.shields.io/badge/Authentication-3978AD?style=flat-square)](#authentication)
[![Engineering Controls](https://img.shields.io/badge/Engineering%20Controls-3978AD?style=flat-square)](#engineering-controls)
[![Validation Checklist](https://img.shields.io/badge/Validation%20Checklist-3978AD?style=flat-square)](#validation-checklist)
[![Contributing & Reuse](https://img.shields.io/badge/Contributing%20%26%20Reuse-3978AD?style=flat-square)](#contributing-reuse)

---

Five Active Directory reference integrations for forest-aware GC lookup and LDAP password verification. PHP additionally supports browser sessions and an explicitly trusted server-side IWA identity path.

> [!IMPORTANT]
> These are not certified production deployments or a federation platform. Test each runtime against your forest and PKI before use.

<a name="global-catalog"></a>

## 🌐 Global Catalog & Enterprise PKI

| Mode | TCP | TLS |
| --- | --- | --- |
| **GC (default)** | **3268** | `ldap://` with mandatory StartTLS before either password bind. |
| **Secure GC** | **3269** | `ldaps://` with TLS established before either password bind. |

Both modes require server name and trusted CA chain validation. There is no cleartext bind, certificate bypass, referral chasing, or automatic downgrade. Use a GC server certificate with Server Authentication EKU, matching DNS SAN, private key on the DC, and a valid trusted chain. Configure TLS 1.2+ in the runtime/OS policy. Do not export the DC private key to an application.

Microsoft supports StartTLS on GC port 3268 and implicit LDAPS on 3269. The GC is a read-only partial view across the forest, including multiple domain trees.

[![Microsoft GC Ports](https://img.shields.io/badge/Microsoft-GC%20Ports-0078D6?style=flat-square)](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-adts/1010e59a-cf64-410c-a05c-a3a6c715261a) [![Microsoft StartTLS](https://img.shields.io/badge/Microsoft-StartTLS-0078D6?style=flat-square)](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-adts/8e73932f-70cf-46d6-88b1-8d9f86235e81) [![Microsoft AD CS](https://img.shields.io/badge/Microsoft-LDAPS%20Certificates-0078D6?style=flat-square)](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/configure-ldap-signing-certificates)

---

<a name="module-catalog"></a>

## 📦 Module Catalog

| Module | Runtime & integration | Documentation |
| --- | --- | --- |
| [![DotNet-API](https://img.shields.io/badge/DotNet--API-3978AD?style=for-the-badge&logo=github&logoColor=white)](DotNet-API/README.md) | .NET 10 SDK on Windows; System.DirectoryServices.Protocols 10.0.16. | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](DotNet-API/README.md) |
| [![Flask-API](https://img.shields.io/badge/Flask--API-3978AD?style=for-the-badge&logo=github&logoColor=white)](Flask-API/README.md) | Python 3.11–3.12; Flask 3.1.3, ldap3 2.9.1. | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](Flask-API/README.md) |
| [![NodeJS-API](https://img.shields.io/badge/NodeJS--API-3978AD?style=for-the-badge&logo=github&logoColor=white)](NodeJS-API/README.md) | Node.js 24 LTS; Express 5.3.0, ldapts 9.3.11. | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](NodeJS-API/README.md) |
| [![PHP-API](https://img.shields.io/badge/PHP--API-3978AD?style=for-the-badge&logo=github&logoColor=white)](PHP-API/README.md) | PHP 8.3+ with ext-ldap linked to OpenLDAP, Composer and phpdotenv. | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](PHP-API/README.md) |
| [![SpringBoot-API](https://img.shields.io/badge/SpringBoot--API-3978AD?style=for-the-badge&logo=github&logoColor=white)](SpringBoot-API/README.md) | Java 21 LTS; Maven, Spring Boot 4.1.4, UnboundID LDAP SDK 7.0.7. | [![README](https://img.shields.io/badge/README-3978AD?style=flat-square&logo=github&logoColor=white)](SpringBoot-API/README.md) |

---

<a name="configuration"></a>

## ⚙️ Common Environment Contract

| Variable | Default / required | Purpose |
| --- | --- | --- |
| `LDAP_HOST` | `gc01.ad.brazilianscriptguy.com` | Replace the illustrative FQDN with your actual GC hostname matching the certificate. |
| `LDAP_PORT` | `3268` | 3268 StartTLS or 3269 LDAPS; other ports rejected. |
| `LDAP_BASE_DN` | Empty | Forest-wide GC subtree search; optionally restrict to a naming context. |
| `LDAP_BIND_DN` | Required | Dedicated read-only service account DN or UPN. |
| `LDAP_PASSWORD` | Required | Inject via approved secret store or deployment environment. |
| `LDAP_TIMEOUT` | `5` | LDAP connect/operation timeout seconds (1–30). |
| `LDAP_CA_FILE` | Optional | PEM CA bundle for Flask, Node and PHP; .NET uses Windows trust and Spring Boot JVM trust. |

Use a dedicated least-privilege read-only AD service user (or appropriately configured InetOrgPerson), deny interactive sign-in, rotate credentials, and restrict network access. No domain administrator privileges are required.

[![Environment Template](https://img.shields.io/badge/Environment%20Template-3978AD?style=flat-square&logo=github&logoColor=white)](LDAP.env.example)

---

<a name="authentication"></a>

## 🔐 Authentication Flow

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

PHP uses a browser session instead; consult its README.

---

<a name="engineering-controls"></a>

## 🛡️ Engineering Controls

| Control | Operational requirement |
| --- | --- |
| HTTP | Loopback development listener only; deploy behind HTTPS with trusted reverse proxy, request size/time limits, rate limiting, and bounded concurrency. |
| Identity | LDAP credential validation is not Kerberos SSO, SAML, OIDC, or token issuance. Use a separately reviewed IdP for federation. |
| Credentials | Least-privilege read-only service account; deny interactive logon, rotate secrets, no passwords or LDAP responses in logs. |
| PKI | Verify root/intermediate CA fingerprints and trust, DNS SAN, expiration, revocation policy and TLS 1.2+ support. Never disable validation. |
| Reliability | Do not retry failed binds blindly or expose raw directory errors; test disabled/locked accounts and lockout policy. |
| Readiness | Build/test dependencies and validate both ports with a non-production multi-domain GC before production approval. |

---

<a name="validation-checklist"></a>

## 🧪 Validation Checklist

Validate from the application host first, using the actual GC DNS FQDN and verified CA bundle.

```bash
openssl s_client -starttls ldap -connect gc01.ad.brazilianscriptguy.com:3268 -servername gc01.ad.brazilianscriptguy.com -verify_hostname gc01.ad.brazilianscriptguy.com -verify_return_error -CAfile /path/to/enterprise-ca-chain.pem
openssl s_client -connect gc01.ad.brazilianscriptguy.com:3269 -servername gc01.ad.brazilianscriptguy.com -verify_hostname gc01.ad.brazilianscriptguy.com -verify_return_error -CAfile /path/to/enterprise-ca-chain.pem
```

| Scenario | Expected |
| --- | --- |
| Valid root and child-domain UPN | Correct identity authenticated on both modes. |
| Duplicate sAMAccountName | Rejected; no guessed DN or user bind. |
| Wrong/empty password or disabled/locked account | No authenticated identity or session. |
| LDAP metacharacters | Literal escaped value, never altered filter structure. |
| Untrusted/expired certificate or hostname mismatch | TLS fails before password bind; no downgrade. |
| StartTLS unavailable | Fail closed; explicitly select validated 3269. |
| Service account failure, timeout, outage | Generic failure, no raw LDAP error. |
| Unauthenticated or unrelated user lookup | 401 or 403. |
| Forged REMOTE_USER, invalid CSRF, logout | No header-based authentication, invalid CSRF rejected, session invalidated. |

Mock tests do not prove live TLS interoperability. Document non-production integration results and runtime trust/revocation policy before deploying.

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
