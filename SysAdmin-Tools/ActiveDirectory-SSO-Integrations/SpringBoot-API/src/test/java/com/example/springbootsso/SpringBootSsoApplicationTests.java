package com.example.springbootsso;

import com.example.springbootsso.services.LdapService;
import com.example.springbootsso.config.LdapConfig;
import org.junit.jupiter.api.Test;
import org.springframework.mock.env.MockEnvironment;
import org.springframework.boot.test.context.SpringBootTest;
import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
class SpringBootSsoApplicationTests {
    @Test void contextLoads() {}
    @Test void credentialValidation() {
        assertFalse(LdapService.validCredentials("alice", ""));
        assertFalse(LdapService.validCredentials("DOMAIN\\alice", "fixture"));
        assertTrue(LdapService.validCredentials("alice@example.test", "fixture"));
        assertTrue(LdapService.userFilter("a*)(x=*").toString().contains("\\2a"));
    }
    @Test void globalCatalogPorts() {
        MockEnvironment environment = new MockEnvironment()
                .withProperty("LDAP_BIND_DN", "fixture")
                .withProperty("LDAP_PASSWORD", "fixture");
        assertEquals(3268, LdapConfig.load(environment).port());
        environment.setProperty("LDAP_PORT", "3269");
        assertEquals(3269, LdapConfig.load(environment).port());
        environment.setProperty("LDAP_PORT", "389");
        assertThrows(IllegalArgumentException.class, () -> LdapConfig.load(environment));
    }
}
