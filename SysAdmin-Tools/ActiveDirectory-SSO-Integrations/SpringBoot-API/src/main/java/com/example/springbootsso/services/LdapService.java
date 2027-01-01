package com.example.springbootsso.services;

import com.example.springbootsso.config.LdapConfig;
import com.example.springbootsso.models.UserModel;
import com.unboundid.ldap.sdk.*;
import com.unboundid.ldap.sdk.extensions.StartTLSExtendedRequest;
import com.unboundid.util.ssl.HostNameSSLSocketVerifier;
import com.unboundid.util.ssl.JVMDefaultTrustManager;
import com.unboundid.util.ssl.SSLUtil;
import java.security.GeneralSecurityException;
import javax.net.ssl.SSLSocketFactory;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Service;

@Service
public class LdapService {
    private final Environment environment;
    public LdapService(Environment environment) { this.environment = environment; }
    public static class DirectoryUnavailable extends RuntimeException {
        public DirectoryUnavailable(Throwable cause) { super("Directory unavailable", cause); }
    }
    public static boolean validCredentials(String username, String password) {
        return username != null && !username.isEmpty() && username.length() <= 254
                && username.equals(username.strip()) && username.chars().noneMatch(Character::isISOControl)
                && username.indexOf('\\') < 0 && (!username.contains("@") || username.matches("[^@]+@[^@]+"))
                && password != null && !password.isEmpty() && password.length() <= 1024 && password.indexOf(0) < 0;
    }
    public static Filter userFilter(String username) {
        return Filter.createANDFilter(Filter.createEqualityFilter("objectCategory", "person"),
                Filter.createEqualityFilter("objectClass", "user"),
                Filter.createEqualityFilter(username.contains("@") ? "userPrincipalName" : "sAMAccountName", username));
    }
    private LDAPConnection open(LdapConfig config) throws GeneralSecurityException, LDAPException {
        SSLSocketFactory factory = new SSLUtil(JVMDefaultTrustManager.getInstance()).createSSLSocketFactory();
        LDAPConnectionOptions options = new LDAPConnectionOptions();
        options.setConnectTimeoutMillis(config.timeout() * 1000);
        options.setResponseTimeoutMillis(config.timeout() * 1000L);
        options.setAutoReconnect(false);
        options.setFollowReferrals(false);
        options.setBindWithDNRequiresPassword(true);
        options.setSSLSocketVerifier(new HostNameSSLSocketVerifier(true));
        LDAPConnection connection = config.port() == 3269
                ? new LDAPConnection(factory, options) : new LDAPConnection(options);
        try {
            connection.connect(config.host(), config.port());
            if (config.port() == 3268) {
                ExtendedResult result = connection.processExtendedOperation(new StartTLSExtendedRequest(factory));
                if (!ResultCode.SUCCESS.equals(result.getResultCode())) {
                    throw new LDAPException(result.getResultCode(), "TLS negotiation failed");
                }
            }
            return connection;
        } catch (LDAPException | RuntimeException exception) {
            connection.close();
            throw exception;
        }
    }
    private static String field(SearchResultEntry entry, String attribute) {
        String value = entry.getAttributeValue(attribute);
        return value == null ? "" : value;
    }
    public UserModel authenticate(String username, String password) {
        if (!validCredentials(username, password)) return null;
        try {
            LdapConfig config = LdapConfig.load(environment);
            String dn;
            UserModel profile;
            try (LDAPConnection lookup = open(config)) {
                lookup.bind(config.bindDn(), config.password());
                SearchRequest request = new SearchRequest(config.baseDn(), SearchScope.SUB,
                        userFilter(username), "sAMAccountName", "userPrincipalName", "displayName", "mail");
                request.setDerefPolicy(DereferencePolicy.NEVER);
                request.setSizeLimit(2);
                request.setTimeLimitSeconds(config.timeout());
                SearchResult result = lookup.search(request);
                if (result.getEntryCount() != 1 || result.getReferenceCount() != 0) return null;
                SearchResultEntry entry = result.getSearchEntries().get(0);
                dn = entry.getDN();
                profile = new UserModel(field(entry, "sAMAccountName"), field(entry, "userPrincipalName"),
                        field(entry, "displayName"), field(entry, "mail"));
                if (dn.isEmpty() || profile.username().isEmpty()) return null;
            }
            try (LDAPConnection user = open(config)) {
                try { user.bind(dn, password); return profile; }
                catch (LDAPException exception) {
                    if (ResultCode.INVALID_CREDENTIALS.equals(exception.getResultCode())) return null;
                    throw exception;
                }
            }
        } catch (LDAPException exception) {
            if (ResultCode.SIZE_LIMIT_EXCEEDED.equals(exception.getResultCode())) return null;
            throw new DirectoryUnavailable(exception);
        } catch (GeneralSecurityException | IllegalArgumentException exception) {
            throw new DirectoryUnavailable(exception);
        }
    }
}
