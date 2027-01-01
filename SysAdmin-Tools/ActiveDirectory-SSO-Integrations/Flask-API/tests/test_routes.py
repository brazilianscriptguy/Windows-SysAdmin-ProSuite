import base64
import unittest
from unittest.mock import patch
from app import app
from middleware.ldap_auth_middleware import DirectoryUnavailable

PROFILE = {"username": "alice", "upn": "alice@example.test", "displayName": "Alice", "email": ""}
HEADER = {"Authorization": "Basic " + base64.b64encode(b"alice:fixture").decode()}

class RouteTests(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()

    def test_malformed_login_and_missing_authentication(self):
        self.assertEqual(self.client.post("/api/auth/login", json={}).status_code, 400)
        self.assertEqual(self.client.get("/api/user/alice").status_code, 401)

    @patch("controllers.user_controller.authenticate_user", return_value=PROFILE)
    def test_self_only(self, mock_auth):
        self.assertEqual(self.client.get("/api/users/alice", headers=HEADER).status_code, 200)
        self.assertEqual(self.client.get("/api/user/other", headers=HEADER).status_code, 403)

    @patch("controllers.auth_controller.authenticate_user", side_effect=DirectoryUnavailable())
    def test_outage_is_generic(self, mock_auth):
        response = self.client.post("/api/auth/login", json={"username": "alice", "password": "fixture"})
        self.assertEqual(response.status_code, 503)
        self.assertEqual(response.json, {"error": "Directory unavailable"})
        self.assertEqual(response.headers["Cache-Control"], "no-store")
