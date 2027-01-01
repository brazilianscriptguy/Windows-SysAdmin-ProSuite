package com.example.springbootsso.controllers;

import com.example.springbootsso.models.UserModel;
import com.example.springbootsso.services.LdapService;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    private final LdapService ldap;
    public AuthController(LdapService ldap) { this.ldap = ldap; }
    public record LoginRequest(String username, String password) {}
    @ModelAttribute
    public void noCache(jakarta.servlet.http.HttpServletResponse response) {
        response.setHeader("Cache-Control", "no-store");
    }
    @PostMapping("/login")
    public ResponseEntity<?> authenticate(@RequestBody LoginRequest request) {
        if (!LdapService.validCredentials(request.username(), request.password()))
            return ResponseEntity.badRequest().body(Map.of("error", "Invalid or missing credentials"));
        try {
            UserModel profile = ldap.authenticate(request.username(), request.password());
            if (profile == null) return ResponseEntity.status(401).body(Map.of("error", "Authentication failed"));
            return ResponseEntity.ok(Map.of("message", "Authentication successful", "user", profile));
        } catch (LdapService.DirectoryUnavailable exception) {
            return ResponseEntity.status(503).body(Map.of("error", "Directory unavailable"));
        }
    }
}
