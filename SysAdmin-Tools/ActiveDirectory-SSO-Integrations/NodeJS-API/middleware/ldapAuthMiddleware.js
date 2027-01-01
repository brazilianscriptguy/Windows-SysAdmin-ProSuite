const { Client, InvalidCredentialsError, SizeLimitExceededError } = require("ldapts");
const { loadConfig } = require("../config/ldap.config");

function validCredentials(username, password) {
  return typeof username === "string" && typeof password === "string" &&
    username.length > 0 && username.length <= 254 && username.trim() === username &&
    !/[\x00-\x1f\x7f\\]/.test(username) &&
    (!username.includes("@") || /^[^@]+@[^@]+$/.test(username)) &&
    password.length > 0 && password.length <= 1024 && !password.includes("\0");
}
function userFilter(username) {
  const escaped = username.replace(/[\\*()\x00]/g, (c) => "\\" + c.charCodeAt(0).toString(16).padStart(2, "0"));
  const attr = username.includes("@") ? "userPrincipalName" : "sAMAccountName";
  return "(&(objectCategory=person)(objectClass=user)(" + attr + "=" + escaped + "))";
}
async function withBound(config, identity, password, operation, ClientType) {
  const client = new ClientType({
    url: config.url, timeout: config.timeout * 1000, connectTimeout: config.timeout * 1000,
    autoRebind: false,
    // ldapts treats tlsOptions on ldap:// as implicit TLS; pass them only for LDAPS.
    ...(config.port === 3269 ? { tlsOptions: config.tlsOptions } : {}),
  });
  try {
    if (config.port === 3268) await client.startTLS(config.tlsOptions);
    await client.bind(identity, password);
    return await operation(client);
  } finally { await client.unbind().catch(() => {}); }
}
async function authenticateUser(username, password, config = undefined, ClientType = Client) {
  if (!validCredentials(username, password)) return null;
  config ??= loadConfig();
  let result;
  try {
    result = await withBound(config, config.bindDn, config.password, (client) =>
      client.search(config.baseDn, {
        scope: "sub", filter: userFilter(username), sizeLimit: 2, timeLimit: config.timeout,
        derefAliases: "never", attributes: ["sAMAccountName", "userPrincipalName", "displayName", "mail"],
      }), ClientType);
  } catch (err) {
    if (err instanceof SizeLimitExceededError) return null;
    throw err;
  }
  const { searchEntries, searchReferences } = result;
  if (searchReferences?.length || searchEntries.length !== 1) return null;
  const entry = searchEntries[0];
  const value = (key) => {
    const actual = Object.keys(entry).find((k) => k.toLowerCase() === key.toLowerCase());
    const v = entry[actual];
    return typeof v === "string" ? v : Array.isArray(v) && typeof v[0] === "string" ? v[0] : "";
  };
  const profile = { username: value("sAMAccountName"), upn: value("userPrincipalName"),
    displayName: value("displayName"), email: value("mail") };
  if (!entry.dn || !profile.username) return null;
  try { return await withBound(config, entry.dn, password, async () => profile, ClientType); }
  catch (err) { if (err instanceof InvalidCredentialsError) return null; throw err; }
}
function basicCredentials(header) {
  if (typeof header !== "string" || header.length > 4096) return null;
  const match = /^Basic ([A-Za-z0-9+/]+={0,2})$/i.exec(header);
  if (!match) return null;
  try {
    const decoded = new TextDecoder("utf-8", { fatal: true }).decode(Buffer.from(match[1], "base64"));
    const colon = decoded.indexOf(":");
    if (colon < 1) return null;
    return { username: decoded.slice(0, colon), password: decoded.slice(colon + 1) };
  } catch { return null; }
}
async function authenticate(req, res, next) {
  const login = req.method === "POST";
  const credentials = login ? req.body : basicCredentials(req.get("Authorization"));
  if (!credentials || !validCredentials(credentials.username, credentials.password)) {
    if (!login) res.set("WWW-Authenticate", 'Basic realm="Active Directory", charset="UTF-8"');
    return res.status(login ? 400 : 401).json({ error: "Invalid or missing credentials" });
  }
  try {
    const profile = await authenticateUser(credentials.username, credentials.password);
    if (!profile) return res.status(401).json({ error: "Authentication failed" });
    req.user = profile;
    req.loginName = credentials.username;
    return next();
  } catch { return res.status(503).json({ error: "Directory unavailable" }); }
}
module.exports = authenticate;
module.exports.authenticateUser = authenticateUser;
module.exports.validCredentials = validCredentials;
module.exports.userFilter = userFilter;
module.exports.basicCredentials = basicCredentials;
