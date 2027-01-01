package com.example.springbootsso.config;

import org.springframework.core.env.Environment;

public record LdapConfig(String host, int port, String baseDn, String bindDn, String password, int timeout) {
    @Override public String toString() { return "LdapConfig[redacted]"; }

    public static LdapConfig load(Environment env) {
        String host = env.getProperty("LDAP_HOST", "gc01.ad.brazilianscriptguy.com");
        int port = Integer.parseInt(env.getProperty("LDAP_PORT", "3268"));
        int timeout = Integer.parseInt(env.getProperty("LDAP_TIMEOUT", "5"));
        String base = env.getProperty("LDAP_BASE_DN", "");
        String bindDn = env.getProperty("LDAP_BIND_DN", "");
        String password = env.getProperty("LDAP_PASSWORD", "");
        if (!host.matches("[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?(?:\\.[A-Za-z0-9](?:[A-Za-z0-9-]*[A-Za-z0-9])?)+")
                || host.replace(".", "").matches("[0-9]+")) {
            throw new IllegalArgumentException("LDAP_HOST must be a GC DNS FQDN");
        }
        if ((port != 3268 && port != 3269) || timeout < 1 || timeout > 30
                || bindDn.isBlank() || password.isBlank() || password.indexOf(0) >= 0) {
            throw new IllegalArgumentException("Invalid GC configuration");
        }
        return new LdapConfig(host, port, base, bindDn, password, timeout);
    }
}
