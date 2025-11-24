package com.tivoli.reservas.controller;


import com.tivoli.reservas.dto.BookingCalendarDTO;
import com.tivoli.reservas.model.User;
import com.tivoli.reservas.services.BookingService;
import com.tivoli.reservas.services.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.ArrayList;
import java.util.List;

@Controller
@RequiredArgsConstructor
public class CalendarController {

    private final BookingService bookingService;
    private final UserService userService;

    // ============ VISTAS JSP ============

    @GetMapping("/admin/calendar")
    public String adminCalendar(Model model) {
        model.addAttribute("isAdmin", true);
        return "calendar"; // /WEB-INF/views/calendar.jsp
    }

    @GetMapping("/user/calendar")
    public String userCalendar(Model model) {
        model.addAttribute("isAdmin", false);
        return "calendar"; // /WEB-INF/views/calendar.jsp
    }

    // ============ ENDPOINTS REST PARA OBTENER DATOS ============

    @GetMapping("/admin/api/bookings")
    @ResponseBody
    public ResponseEntity<List<BookingCalendarDTO>> getAdminBookings() {
        List<BookingCalendarDTO> bookings = bookingService.getAllBookingsForCalendar();
        return ResponseEntity.ok(bookings);
    }

    @GetMapping("/user/api/bookings")
    @ResponseBody
    public ResponseEntity<List<BookingCalendarDTO>> getUserBookings(Authentication authentication) {
        String email = authentication.getName();
        User user = userService.findByEmail(email)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        // Obtener las reservas propias del usuario
        List<BookingCalendarDTO> myBookings = bookingService.getUserBookingsForCalendar(user.getId());

        // Obtener las reservas de otros (anónimas, solo para ver espacios ocupados)
        List<BookingCalendarDTO> otherBookings = bookingService.getAllBookingsAnonymousForCalendar();

        // Filtrar las reservas propias de las anónimas
        List<BookingCalendarDTO> filteredOtherBookings = otherBookings.stream()
                .filter(booking -> myBookings.stream().noneMatch(my -> my.getId().equals(booking.getId())))
                .toList();

        // Combinar ambas listas
        List<BookingCalendarDTO> allBookings = new ArrayList<>();
        allBookings.addAll(myBookings);
        allBookings.addAll(filteredOtherBookings);

        return ResponseEntity.ok(allBookings);
    }
}
