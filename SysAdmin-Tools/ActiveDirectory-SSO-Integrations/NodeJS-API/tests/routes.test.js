const test = require("node:test");
const assert = require("node:assert/strict");
const app = require("../app");

test("HTTP routes reject missing and malformed credentials", async () => {
  const server = app.listen(0, "127.0.0.1");
  await new Promise((resolve, reject) => {
    if (server.listening) resolve();
    else { server.once("listening", resolve); server.once("error", reject); }
  });
  try {
    const base = "http://127.0.0.1:" + server.address().port;
    const login = await fetch(base + "/api/auth/login", {
      method: "POST", headers: { "Content-Type": "application/json" }, body: "{}"
    });
    assert.equal(login.status, 400);
    assert.equal(login.headers.get("Cache-Control"), "no-store");
    const unauthorized = await fetch(base + "/api/users/alice");
    assert.equal(unauthorized.status, 401);
    assert.match(unauthorized.headers.get("WWW-Authenticate"), /^Basic/);
  } finally {
    server.closeAllConnections();
    await new Promise((resolve) => server.close(resolve));
  }
});
