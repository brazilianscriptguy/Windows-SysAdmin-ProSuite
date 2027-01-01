const fs = require("node:fs");
const net = require("node:net");
const defaults = require("./ldap.config.json");

function loadConfig(env = process.env) {
  const host = env.LDAP_HOST ?? defaults.host;
  const port = Number(env.LDAP_PORT ?? defaults.port);
  const timeout = Number(env.LDAP_TIMEOUT ?? defaults.timeout);
  const bindDn = env.LDAP_BIND_DN ?? "";
  const password = env.LDAP_PASSWORD ?? "";
  if (!/^[a-z0-9](?:[a-z0-9-]*[a-z0-9])?(?:\.[a-z0-9](?:[a-z0-9-]*[a-z0-9])?)+$/i.test(host) || net.isIP(host)) {
    throw new Error("LDAP_HOST must be a GC DNS FQDN");
  }
  if (![3268, 3269].includes(port) || !Number.isInteger(timeout) || timeout < 1 || timeout > 30) {
    throw new Error("Invalid GC port or timeout");
  }
  if (!bindDn.trim() || !password.trim() || password.includes("\0")) throw new Error("Missing service credentials");
  const tlsOptions = { rejectUnauthorized: true, minVersion: "TLSv1.2", servername: host };
  if (env.LDAP_CA_FILE) tlsOptions.ca = fs.readFileSync(env.LDAP_CA_FILE);
  return { host, port, timeout, bindDn, password, tlsOptions, baseDn: env.LDAP_BASE_DN ?? defaults.baseDn,
    url: (port === 3269 ? "ldaps://" : "ldap://") + host + ":" + port };
}
module.exports = { loadConfig };
