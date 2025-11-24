package com.tivoli.reservas.controller;

import com.tivoli.reservas.model.Role;
import com.tivoli.reservas.model.Space;
import com.tivoli.reservas.model.SpaceType;
import com.tivoli.reservas.model.User;
import com.tivoli.reservas.services.BookingService;
import com.tivoli.reservas.services.RoleService;
import com.tivoli.reservas.services.SpaceService;
import com.tivoli.reservas.services.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/admin")
@RequiredArgsConstructor
public class AdminController {

    private final UserService userService;
    private final SpaceService spaceService;
    private final BookingService bookingService;
    private final RoleService roleService;
    private final PasswordEncoder passwordEncoder;

    // ========== DASHBOARD ==========
    @GetMapping("/dashboard")
    public String dashboard(Model model, Authentication auth) {
        model.addAttribute("user", auth.getName());
        model.addAttribute("totalUsers", userService.findAll().size());
        model.addAttribute("totalSpaces", spaceService.findAll().size());
        model.addAttribute("totalBookings", bookingService.findAll().size());
        return "admin/dashboard";
    }

    // ========== GESTIÓN DE USUARIOS ==========
    @GetMapping("/users")
    public String listUsers(Model model) {
        model.addAttribute("users", userService.findAll());
        return "admin/users/list";
    }

    @GetMapping("/users/new")
    public String newUser(Model model) {
        model.addAttribute("user", new User());
        model.addAttribute("roles", roleService.findAll());
        return "admin/users/form";
    }

    @GetMapping("/users/edit/{id}")
    public String editUser(@PathVariable Long id, Model model) {
        model.addAttribute("user", userService.findById(id).orElseThrow());
        model.addAttribute("roles", roleService.findAll());
        return "admin/users/form";
    }

    @PostMapping("/users/save")
    public String saveUser(@ModelAttribute User user,
                           @RequestParam(required = false) String password,
                           @RequestParam Long roleId) {
        // Si es edición y no se envió password, mantener el actual
        if (user.getId() != null && (password == null || password.isEmpty())) {
            User existing = userService.findById(user.getId()).orElseThrow();
            user.setPassword(existing.getPassword());
        } else if (password != null && !password.isEmpty()) {
            // Encriptar nueva contraseña
            user.setPassword(passwordEncoder.encode(password));
        }

        // Asignar rol
        Role role = roleService.findById(roleId).orElseThrow();
        user.setRole(role);

        userService.save(user);
        return "redirect:/admin/users?success=true";
    }

    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable Long id) {
        userService.deleteById(id);
        return "redirect:/admin/users?deleted=true";
    }

    // ========== GESTIÓN DE ESPACIOS ==========
    @GetMapping("/spaces")
    public String listSpaces(Model model) {
        model.addAttribute("spaces", spaceService.findAll());
        return "admin/spaces/list";
    }

    @GetMapping("/spaces/new")
    public String newSpace(Model model) {
        model.addAttribute("space", new Space());
        model.addAttribute("spaceTypes", SpaceType.values());
        return "admin/spaces/form";
    }

    @GetMapping("/spaces/edit/{id}")
    public String editSpace(@PathVariable Long id, Model model) {
        model.addAttribute("space", spaceService.findById(id));
        model.addAttribute("spaceTypes", SpaceType.values());
        return "admin/spaces/form";
    }

    @PostMapping("/spaces/save")
    public String saveSpace(@ModelAttribute Space space) {
        spaceService.save(space);
        return "redirect:/admin/spaces?success=true";
    }

    @GetMapping("/spaces/delete/{id}")
    public String deleteSpace(@PathVariable Long id) {
        spaceService.deleteById(id);
        return "redirect:/admin/spaces?deleted=true";
    }

    // ========== GESTIÓN DE RESERVAS ==========
    @GetMapping("/bookings")
    public String listBookings(Model model) {
        model.addAttribute("bookings", bookingService.findAll());
        return "admin/bookings/list";
    }

    @PostMapping("/bookings/{id}/cancel")
    public String cancelBooking(@PathVariable Long id) {
        bookingService.cancelBooking(id, null, true);  // isAdmin = true
        return "redirect:/admin/bookings";
    }
}
