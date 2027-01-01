package com.example.springbootsso.middleware;

import com.example.springbootsso.services.LdapService;
import com.example.springbootsso.models.UserModel;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.nio.ByteBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;
import java.util.Base64;
import org.springframework.stereotype.Component;
import org.springframework.web.servlet.HandlerInterceptor;

@Component
public class LdapAuthMiddleware implements HandlerInterceptor {
    private final LdapService ldap;
    public LdapAuthMiddleware(LdapService ldap) { this.ldap = ldap; }
    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) {
        response.setHeader("Cache-Control", "no-store");
        String header = request.getHeader("Authorization");
        String username = null, password = null;
        try {
            if (header != null && header.length() <= 4096 && header.regionMatches(true, 0, "Basic ", 0, 6)) {
                String credentials = StandardCharsets.UTF_8.newDecoder()
                        .decode(ByteBuffer.wrap(Base64.getDecoder().decode(header.substring(6)))).toString();
                int separator = credentials.indexOf(':');
                if (separator > 0) {
                    username = credentials.substring(0, separator);
                    password = credentials.substring(separator + 1);
                }
            }
        } catch (IllegalArgumentException | CharacterCodingException exception) { }
        if (!LdapService.validCredentials(username, password)) {
            response.setHeader("WWW-Authenticate", "Basic realm=\"Active Directory\", charset=\"UTF-8\"");
            response.setStatus(401);
            return false;
        }
        try {
            UserModel profile = ldap.authenticate(username, password);
            if (profile == null) { response.setStatus(401); return false; }
            request.setAttribute("ldapUser", profile);
            request.setAttribute("ldapLogin", username);
            return true;
        } catch (LdapService.DirectoryUnavailable exception) {
            response.setStatus(503);
            return false;
        }
    }
}
