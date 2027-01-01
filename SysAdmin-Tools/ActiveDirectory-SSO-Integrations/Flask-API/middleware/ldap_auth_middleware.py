import ssl
from contextlib import contextmanager
from ldap3 import Server, Connection, Tls, NONE, SUBTREE, SIMPLE, SYNC, DEREF_NEVER
from ldap3.core.exceptions import LDAPException, LDAPInvalidCredentialsResult, LDAPSizeLimitExceededResult
from ldap3.utils.conv import escape_filter_chars
from config import LdapConfig

ATTRIBUTES = ["sAMAccountName", "userPrincipalName", "displayName", "mail"]

class DirectoryUnavailable(Exception):
    pass

def valid_credentials(username, password):
    return (isinstance(username, str) and isinstance(password, str)
            and 0 < len(username) <= 254 and 0 < len(password) <= 1024
            and username == username.strip() and "\\" not in username
            and not any(ord(c) < 32 or ord(c) == 127 for c in username)
            and "\x00" not in password
            and ("@" not in username or (username.count("@") == 1 and all(username.split("@")))))

def user_filter(username):
    attribute = "userPrincipalName" if "@" in username else "sAMAccountName"
    return f"(&(objectCategory=person)(objectClass=user)({attribute}={escape_filter_chars(username)}))"

@contextmanager
def bound_connection(config, identity, password):
    tls = Tls(validate=ssl.CERT_REQUIRED, version=ssl.PROTOCOL_TLS_CLIENT,
              ca_certs_file=config.ca_file, sni=config.host)
    server = Server(config.host, port=config.port, use_ssl=config.port == 3269,
                    tls=tls, get_info=NONE, connect_timeout=config.timeout)
    conn = Connection(server, user=identity, password=password, authentication=SIMPLE,
                      auto_referrals=False, raise_exceptions=True, auto_bind=False,
                      client_strategy=SYNC, auto_range=False, receive_timeout=config.timeout)
    try:
        conn.open(read_server_info=False)
        if config.port == 3268 and not conn.start_tls(read_server_info=False):
            raise DirectoryUnavailable("TLS negotiation failed")
        if conn.closed or not isinstance(conn.socket, ssl.SSLSocket):
            raise DirectoryUnavailable("TLS connection is not open")
        if not conn.bind(read_server_info=False):
            raise DirectoryUnavailable("LDAP bind failed")
        yield conn
    finally:
        try:
            conn.unbind()
        except LDAPException:
            pass

def authenticate_user(username, password):
    if not valid_credentials(username, password):
        return None
    try:
        config = LdapConfig.from_env()
        with bound_connection(config, config.bind_dn, config.password) as conn:
            conn.search(config.base_dn, user_filter(username), search_scope=SUBTREE,
                        attributes=ATTRIBUTES, size_limit=2, time_limit=config.timeout,
                        dereference_aliases=DEREF_NEVER)
            entries = [e for e in conn.response if e.get("type") == "searchResEntry"]
            if conn.result["result"] != 0 or len(entries) != 1 or any(
                e.get("type") == "searchResRef" for e in conn.response
            ):
                return None
            entry = entries[0]
            dn = entry["dn"]
            attributes = {k.lower(): v for k, v in entry["attributes"].items()}
            def field(name):
                values = attributes.get(name.lower()) or []
                return str(values[0] if isinstance(values, list) else values) if values else ""
            profile = {"username": field("sAMAccountName"), "upn": field("userPrincipalName"),
                       "displayName": field("displayName"), "email": field("mail")}
            if not dn or not profile["username"]:
                return None
        try:
            with bound_connection(config, dn, password):
                return profile
        except LDAPInvalidCredentialsResult:
            return None
    except LDAPSizeLimitExceededResult:
        return None
    except (LDAPException, OSError, ValueError, DirectoryUnavailable) as exc:
        raise DirectoryUnavailable("Directory unavailable") from exc
