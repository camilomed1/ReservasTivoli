package com.tivoli.reservas.controller;

import com.tivoli.reservas.model.Role;
import com.tivoli.reservas.model.User;
import com.tivoli.reservas.services.RoleService;
import com.tivoli.reservas.services.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/register")
@RequiredArgsConstructor
public class RegistrationController {

    private final UserService userService;
    private final RoleService roleService;
    private final PasswordEncoder passwordEncoder;

    @GetMapping
    public String showRegistrationForm(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }

    @PostMapping
    public String registerUser(@ModelAttribute User user,
                               @RequestParam String confirmPassword,
                               Model model) {

        // Validar que las contraseñas coincidan
        if (!user.getPassword().equals(confirmPassword)) {
            model.addAttribute("error", "Las contraseñas no coinciden");
            return "register";
        }

        // Validar si el email ya existe
        if (userService.findByEmail(user.getEmail()).isPresent()) {
            model.addAttribute("error", "Este email ya está registrado");
            return "register";
        }

        // Validar longitud de contraseña
        if (user.getPassword().length() < 8) {
            model.addAttribute("error", "La contraseña debe tener al menos 8 caracteres");
            return "register";
        }

        // ✅ AGREGAR: Limpiar teléfono si está vacío
        if (user.getPhone() != null && user.getPhone().trim().isEmpty()) {
            user.setPhone(null);
        }

        // Asignar rol RESIDENT por defecto
        Role residentRole = roleService.findByName("RESIDENT")
                .orElseThrow(() -> new RuntimeException("Rol RESIDENT no encontrado"));

        // Encriptar contraseña
        user.setPassword(passwordEncoder.encode(user.getPassword()));
        user.setRole(residentRole);
        user.setActive(true);

        userService.save(user);

        return "redirect:/login?registered=true";
    }
}
