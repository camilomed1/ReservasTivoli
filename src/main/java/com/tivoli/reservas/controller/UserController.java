package com.tivoli.reservas.controller;


import com.tivoli.reservas.model.User;
import com.tivoli.reservas.services.BookingService;
import com.tivoli.reservas.services.SpaceService;
import com.tivoli.reservas.services.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.time.LocalTime;

@Controller
@RequestMapping("/user")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;
    private final SpaceService spaceService;
    private final BookingService bookingService;

    @GetMapping("/dashboard")
    public String dashboard(Model model, Authentication auth) {
        User user = userService.findByEmail(auth.getName())
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        model.addAttribute("user", user);
        model.addAttribute("upcomingBookings", bookingService.findUpcomingBookingsByUser(user.getId()));
        return "user/dashboard";
    }

    // ========== VER ESPACIOS DISPONIBLES ==========
    @GetMapping("/spaces")
    public String listSpaces(Model model) {
        model.addAttribute("spaces", spaceService.findAvailableSpaces());
        return "user/spaces/list";
    }

    @GetMapping("/spaces/{id}")
    public String spaceDetail(@PathVariable Long id, Model model) {
        model.addAttribute("space", spaceService.findById(id));
        return "user/spaces/details";
    }

    // ========== CREAR RESERVA ==========
    @GetMapping("/spaces/{id}/book")
    public String bookingForm(@PathVariable Long id, Model model) {
        model.addAttribute("space", spaceService.findById(id));
        return "user/bookings/form";
    }

    @PostMapping("/bookings/create")
    public String createBooking(
            @RequestParam Long spaceId,
            @RequestParam String date,
            @RequestParam String startTime,
            @RequestParam String endTime,
            @RequestParam(required = false) String notes,
            Authentication auth,
            Model model
    ) {
        try {
            User user = userService.findByEmail(auth.getName())
                    .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

            bookingService.createBooking(
                    user.getId(),
                    spaceId,
                    LocalDate.parse(date),
                    LocalTime.parse(startTime),
                    LocalTime.parse(endTime),
                    notes
            );

            return "redirect:/user/bookings?success=true";
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
            model.addAttribute("space", spaceService.findById(spaceId));
            return "user/bookings/form";
        }
    }

    // ========== MIS RESERVAS ==========
    @GetMapping("/bookings")
    public String myBookings(Model model, Authentication auth) {
        User user = userService.findByEmail(auth.getName())
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        model.addAttribute("bookings", bookingService.findByUserId(user.getId()));
        return "user/bookings/list";
    }

    @PostMapping("/bookings/{id}/cancel")
    public String cancelBooking(@PathVariable Long id, Authentication auth) {
        User user = userService.findByEmail(auth.getName())
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        bookingService.cancelBooking(id, user.getId(), false);  // isAdmin = false
        return "redirect:/user/bookings";
    }
}
