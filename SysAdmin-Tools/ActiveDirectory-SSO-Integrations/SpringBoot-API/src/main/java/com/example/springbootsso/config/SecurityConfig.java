package com.example.springbootsso.config;

import com.example.springbootsso.middleware.LdapAuthMiddleware;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class SecurityConfig implements WebMvcConfigurer {
    private final LdapAuthMiddleware middleware;
    public SecurityConfig(LdapAuthMiddleware middleware) { this.middleware = middleware; }
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(middleware).addPathPatterns("/api/user/**", "/api/users/**");
    }
}
