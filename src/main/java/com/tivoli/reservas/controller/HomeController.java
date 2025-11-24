package com.tivoli.reservas.controller;

import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/home")
public class HomeController {

    @GetMapping
    public String home(Authentication authentication) {
        System.out.println("✅ HomeController - Usuario: " + authentication.getName());
        System.out.println("✅ HomeController - Roles: " + authentication.getAuthorities());

        // Redirigir según el rol
        if (authentication.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_ADMIN"))) {
            return "redirect:/admin/dashboard";
        } else if (authentication.getAuthorities().stream()
                .anyMatch(a -> a.getAuthority().equals("ROLE_RESIDENT"))) {
            return "redirect:/user/dashboard";
        }
        return "redirect:/login";
    }
}
