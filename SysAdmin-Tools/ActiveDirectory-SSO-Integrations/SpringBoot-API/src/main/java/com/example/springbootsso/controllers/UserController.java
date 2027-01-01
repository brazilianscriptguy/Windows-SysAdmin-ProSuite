package com.example.springbootsso.controllers;

import com.example.springbootsso.models.UserModel;
import jakarta.servlet.http.HttpServletRequest;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping({"/api/user", "/api/users"})
public class UserController {
    @GetMapping("/{username}")
    public ResponseEntity<?> getUser(@PathVariable String username, HttpServletRequest request) {
        if (!(request.getAttribute("ldapUser") instanceof UserModel profile)
                || !(request.getAttribute("ldapLogin") instanceof String login)) {
            return ResponseEntity.status(401).body(Map.of("error", "Authentication required"));
        }
        if (!username.equalsIgnoreCase(login) && !username.equalsIgnoreCase(profile.upn())) {
            return ResponseEntity.status(403).body(Map.of("error", "Forbidden"));
        }
        return ResponseEntity.ok(Map.of("user", profile));
    }
}
