import os
import re
from dataclasses import dataclass, field
from pathlib import Path

@dataclass(frozen=True)
class LdapConfig:
    host: str
    port: int
    base_dn: str
    bind_dn: str
    password: str = field(repr=False)
    timeout: int
    ca_file: str | None

    @classmethod
    def from_env(cls):
        host = os.getenv("LDAP_HOST", "gc01.ad.brazilianscriptguy.com")
        port = int(os.getenv("LDAP_PORT", "3268"))
        base = os.getenv("LDAP_BASE_DN", "")
        bind_dn = os.getenv("LDAP_BIND_DN", "")
        password = os.getenv("LDAP_PASSWORD", "")
        timeout = int(os.getenv("LDAP_TIMEOUT", "5"))
        ca_file = os.getenv("LDAP_CA_FILE") or None
        if not re.fullmatch(r"[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?)+", host) or host.replace(".", "").isdigit():
            raise ValueError("LDAP_HOST must be a GC DNS FQDN")
        if port not in (3268, 3269) or not 1 <= timeout <= 30:
            raise ValueError("Invalid GC port or timeout")
        if not bind_dn.strip() or not password.strip() or "\x00" in password:
            raise ValueError("Missing service credentials")
        if ca_file and not Path(ca_file).is_file():
            raise ValueError("Invalid PEM CA bundle")
        return cls(host, port, base, bind_dn, password, timeout, ca_file)
