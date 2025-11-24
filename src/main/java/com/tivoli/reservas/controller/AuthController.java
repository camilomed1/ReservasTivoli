package com.tivoli.reservas.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class AuthController {


    @GetMapping("/")
    public String home() {
        return "home";  // ✅ Redirige a home.jsp
    }


//    @GetMapping("/")
//    public String index() {
//        return "redirect:/login";
//    }

    @GetMapping("/login")
    public String login() {
        return "login";  // /WEB-INF/views/login.jsp
    }

    @GetMapping("/access-denied")
    public String accessDenied(Model model) {
        model.addAttribute("message", "No tienes permisos para acceder a esta página");
        return "access-denied";
    }
}
