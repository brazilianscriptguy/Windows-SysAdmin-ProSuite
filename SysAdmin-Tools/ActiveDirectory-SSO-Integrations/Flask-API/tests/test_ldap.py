import ssl
import unittest
from unittest.mock import MagicMock, patch
from ldap3.core.exceptions import LDAPInvalidCredentialsResult
from config import LdapConfig
from middleware.ldap_auth_middleware import authenticate_user, user_filter, valid_credentials, DirectoryUnavailable

ENV = {"LDAP_BIND_DN": "service@example.test", "LDAP_PASSWORD": "fixture-only"}
ENTRY = {"type": "searchResEntry", "dn": "CN=Alice,DC=example,DC=test",
         "attributes": {"sAMAccountName": ["alice"], "userPrincipalName": ["alice@example.test"]}}

def fake_connection(entries=None, tls=True):
    conn = MagicMock()
    conn.closed = False
    conn.socket = MagicMock(spec=ssl.SSLSocket)
    conn.start_tls.return_value = tls
    conn.bind.return_value = True
    conn.result = {"result": 0}
    conn.response = [ENTRY] if entries is None else entries
    return conn

class LdapTests(unittest.TestCase):
    @patch.dict("os.environ", ENV, clear=True)
    def test_defaults_and_filter(self):
        self.assertEqual(LdapConfig.from_env().port, 3268)
        self.assertIn(r"a\2a\29\28x=\2a", user_filter("a*)(x=*"))
        self.assertIn("userPrincipalName=alice@example.test", user_filter("alice@example.test"))
        self.assertFalse(valid_credentials("alice", ""))

    @patch.dict("os.environ", {**ENV, "LDAP_PORT": "389"}, clear=True)
    def test_invalid_port(self):
        with self.assertRaises(ValueError):
            LdapConfig.from_env()

    @patch.dict("os.environ", ENV, clear=True)
    @patch("middleware.ldap_auth_middleware.Connection")
    def test_starttls_before_both_binds(self, connection):
        lookup, user = fake_connection(), fake_connection()
        connection.side_effect = [lookup, user]
        self.assertEqual(authenticate_user("alice", "fixture")["username"], "alice")
        for conn in (lookup, user):
            calls = [c[0] for c in conn.method_calls]
            self.assertLess(calls.index("start_tls"), calls.index("bind"))
            conn.unbind.assert_called_once()
        self.assertEqual(connection.call_args_list[1].kwargs["user"], ENTRY["dn"])

    @patch.dict("os.environ", {**ENV, "LDAP_PORT": "3269"}, clear=True)
    @patch("middleware.ldap_auth_middleware.Connection")
    def test_implicit_tls(self, connection):
        lookup, user = fake_connection(), fake_connection()
        connection.side_effect = [lookup, user]
        self.assertIsNotNone(authenticate_user("alice", "fixture"))
        lookup.start_tls.assert_not_called()
        user.start_tls.assert_not_called()
        self.assertTrue(connection.call_args_list[0].args[0].ssl)

    @patch.dict("os.environ", ENV, clear=True)
    @patch("middleware.ldap_auth_middleware.Connection")
    def test_tls_failure_and_ambiguity(self, connection):
        failed = fake_connection(tls=False)
        connection.return_value = failed
        with self.assertRaises(DirectoryUnavailable):
            authenticate_user("alice", "fixture")
        failed.bind.assert_not_called()
        connection.reset_mock()
        connection.return_value = fake_connection([ENTRY, ENTRY])
        self.assertIsNone(authenticate_user("alice", "fixture"))
        self.assertEqual(connection.call_count, 1)

    @patch.dict("os.environ", ENV, clear=True)
    @patch("middleware.ldap_auth_middleware.Connection")
    def test_invalid_credentials(self, connection):
        lookup, user = fake_connection(), fake_connection()
        user.bind.side_effect = LDAPInvalidCredentialsResult(49)
        connection.side_effect = [lookup, user]
        self.assertIsNone(authenticate_user("alice", "fixture"))

if __name__ == "__main__":
    unittest.main()
