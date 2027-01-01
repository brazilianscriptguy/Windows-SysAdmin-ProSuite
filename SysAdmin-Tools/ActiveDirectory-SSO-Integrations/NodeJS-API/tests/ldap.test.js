const test = require("node:test");
const assert = require("node:assert/strict");
const { loadConfig } = require("../config/ldap.config");
const { authenticateUser, userFilter, basicCredentials } = require("../middleware/ldapAuthMiddleware");
const { InvalidCredentialsError } = require("ldapts");
const env = { LDAP_BIND_DN: "service@example.test", LDAP_PASSWORD: "fixture-only" };
const entry = { dn: "CN=Alice,DC=example,DC=test", sAMAccountName: "alice", userPrincipalName: "alice@example.test" };
function fakeClient({ entries = [entry], failTLS = false, badPassword = false } = {}) {
  const calls = [];
  class Fake {
    constructor(options) { calls.push(["open", options]); }
    async startTLS(options) { calls.push(["tls", options]); if (failTLS) throw new Error("TLS failed"); }
    async bind(identity) { calls.push(["bind", identity]); if (badPassword && identity === entry.dn) throw new InvalidCredentialsError("fixture"); }
    async search() { calls.push(["search"]); return { searchEntries: entries, searchReferences: [] }; }
    async unbind() { calls.push(["close"]); }
  }
  return { Fake, calls };
}
test("GC defaults and invalid port", () => {
  assert.equal(loadConfig(env).port, 3268);
  assert.equal(loadConfig({ ...env, LDAP_PORT: "3269" }).url, "ldaps://gc01.ad.brazilianscriptguy.com:3269");
  assert.throws(() => loadConfig({ ...env, LDAP_PORT: "389" }));
  assert.throws(() => loadConfig({}));
});
test("filter escaping and UPN", () => {
  assert.match(userFilter("a*)(x=*"), /a\\2a\\29\\28x=\\2a/);
  assert.match(userFilter("alice@example.test"), /userPrincipalName=alice@example.test/);
  assert.equal(basicCredentials("Basic invalid!"), null);
});
test("StartTLS before both binds; exact DN", async () => {
  const { Fake, calls } = fakeClient();
  assert.equal((await authenticateUser("alice", "fixture", loadConfig(env), Fake)).upn, entry.userPrincipalName);
  assert.deepEqual(calls.map((v) => v[0]), ["open","tls","bind","search","close","open","tls","bind","close"]);
  assert.equal(calls[7][1], entry.dn);
  assert.equal(calls[1][1].rejectUnauthorized, true);
  assert.equal(calls[0][1].tlsOptions, undefined);
});
test("3269 implicit TLS", async () => {
  const { Fake, calls } = fakeClient();
  assert.ok(await authenticateUser("alice", "fixture", loadConfig({ ...env, LDAP_PORT: "3269" }), Fake));
  assert.equal(calls.some((v) => v[0] === "tls"), false);
  assert.equal(calls[0][1].tlsOptions.rejectUnauthorized, true);
});
test("TLS failure, ambiguous and empty credentials", async () => {
  const failed = fakeClient({ failTLS: true });
  await assert.rejects(authenticateUser("alice", "fixture", loadConfig(env), failed.Fake));
  assert.equal(failed.calls.some((v) => v[0] === "bind"), false);
  const ambiguous = fakeClient({ entries: [entry, entry] });
  assert.equal(await authenticateUser("alice", "fixture", loadConfig(env), ambiguous.Fake), null);
  assert.equal(ambiguous.calls.filter((v) => v[0] === "bind").length, 1);
  assert.equal(await authenticateUser("alice", "", loadConfig(env), ambiguous.Fake), null);
});
test("wrong password", async () => {
  const { Fake } = fakeClient({ badPassword: true });
  assert.equal(await authenticateUser("alice", "wrong-fixture", loadConfig(env), Fake), null);
});
test("self-profile denies unrelated identifiers", () => {
  const { getUser } = require("../controllers/userController");
  const res = { code: 200, status(code) { this.code = code; return this; }, json(body) { return body; } };
  getUser({ params: { username: "other" }, loginName: "alice", user: { upn: entry.userPrincipalName } }, res);
  assert.equal(res.code, 403);
});
