package com.tivoli.reservas.services;

import com.tivoli.reservas.dto.BookingCalendarDTO;
import com.tivoli.reservas.model.*;
import com.tivoli.reservas.repository.BookingRepository;
import com.tivoli.reservas.repository.SpaceRepository;
import com.tivoli.reservas.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class BookingService {

    private final BookingRepository bookingRepository;
    private final SpaceRepository spaceRepository;
    private final UserRepository userRepository;

    public List<Booking> findAll() {
        return bookingRepository.findAll();
    }

    public Booking findById(Long id) {
        return bookingRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Reserva no encontrada"));
    }

    public List<Booking> findByUserId(Long userId) {
        return bookingRepository.findByUserIdOrderByBookingDateDesc(userId);
    }

    public List<Booking> findBySpaceId(Long spaceId) {
        return bookingRepository.findBySpaceIdOrderByBookingDateDesc(spaceId);
    }

    public List<Booking> findUpcomingBookingsByUser(Long userId) {
        return bookingRepository.findUpcomingBookingsByUser(userId, LocalDate.now());
    }

    @Transactional
    public Booking createBooking(Long userId, Long spaceId, LocalDate date,
                                 LocalTime startTime, LocalTime endTime, String notes) {

        // Validaciones
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("Usuario no encontrado"));

        Space space = spaceRepository.findById(spaceId)
                .orElseThrow(() -> new RuntimeException("Espacio no encontrado"));

        if (!space.getAvailable()) {
            throw new RuntimeException("El espacio no está disponible");
        }

        if (date.isBefore(LocalDate.now())) {
            throw new RuntimeException("No puedes reservar en fechas pasadas");
        }

        if (startTime.isAfter(endTime) || startTime.equals(endTime)) {
            throw new RuntimeException("La hora de inicio debe ser antes que la hora de fin");
        }

        // Verificar conflictos
        List<Booking> conflicts = bookingRepository.findConflictingBookings(
                spaceId, date, startTime, endTime
        );

        if (!conflicts.isEmpty()) {
            throw new RuntimeException("Ya existe una reserva en ese horario");
        }

        // Validar minutos permitidos
        if ((startTime.getMinute() != 0 && startTime.getMinute() != 30) ||
                (endTime.getMinute() != 0 && endTime.getMinute() != 30)) {
            throw new RuntimeException("Solo se permiten horas en punto o y media.");
        }

        // Validar rango permitido (07:00 a 22:00)
        LocalTime min = LocalTime.of(7, 0);
        LocalTime max = LocalTime.of(22, 0);

        if (startTime.isBefore(min) || startTime.isAfter(max)) {
            throw new RuntimeException("La hora de inicio debe estar entre 07:00 y 22:00.");
        }

        if (endTime.isBefore(min) || endTime.isAfter(max)) {
            throw new RuntimeException("La hora de fin debe estar entre 07:00 y 22:00.");
        }

        // Crear reserva
        Booking booking = Booking.builder()
                .user(user)
                .space(space)
                .bookingDate(date)
                .startTime(startTime)
                .endTime(endTime)
                .status(BookingStatus.CONFIRMED)
                .notes(notes)
                .build();

        return bookingRepository.save(booking);
    }

    @Transactional
    public void cancelBooking(Long bookingId, Long userId, boolean isAdmin) {
        Booking booking = findById(bookingId);

        // Verificar permisos
        if (!isAdmin && !booking.getUser().getId().equals(userId)) {
            throw new RuntimeException("No tienes permiso para cancelar esta reserva");
        }

        if (booking.getStatus() == BookingStatus.CANCELLED) {
            throw new RuntimeException("La reserva ya está cancelada");
        }

        booking.setStatus(BookingStatus.CANCELLED);
        bookingRepository.save(booking);
    }

    // Obtener disponibilidad de un espacio en un día
    public List<Booking> getSpaceBookingsForDate(Long spaceId, LocalDate date) {
        LocalDate nextDay = date.plusDays(1);
        return bookingRepository.findBySpaceIdAndBookingDateBetween(spaceId, date, nextDay);
    }

    // ============ MÉTODOS PARA EL CALENDARIO ============

    /**
     * Obtener todas las reservas en formato para calendario (ADMIN)
     */
    public List<BookingCalendarDTO> getAllBookingsForCalendar() {
        List<Booking> bookings = bookingRepository.findAll();
        return bookings.stream()
                .filter(booking -> booking.getStatus() != BookingStatus.CANCELLED) // No mostrar canceladas
                .map(this::convertToCalendarDTO)
                .collect(Collectors.toList());
    }

    /**
     * Obtener reservas de un usuario específico para calendario (RESIDENT)
     */
    public List<BookingCalendarDTO> getUserBookingsForCalendar(Long userId) {
        List<Booking> bookings = bookingRepository.findByUserIdOrderByBookingDateDesc(userId);
        return bookings.stream()
                .filter(booking -> booking.getStatus() != BookingStatus.CANCELLED)
                .map(booking -> convertToCalendarDTO(booking, true))
                .collect(Collectors.toList());
    }

    /**
     * Obtener todas las reservas pero anónimas (para que residents vean espacios ocupados)
     */
    public List<BookingCalendarDTO> getAllBookingsAnonymousForCalendar() {
        List<Booking> bookings = bookingRepository.findAll();
        return bookings.stream()
                .filter(booking -> booking.getStatus() != BookingStatus.CANCELLED)
                .map(this::convertToAnonymousCalendarDTO)
                .collect(Collectors.toList());
    }

    /**
     * Convertir Booking a DTO para calendario (Admin - con todos los datos)
     */
    private BookingCalendarDTO convertToCalendarDTO(Booking booking) {
        return BookingCalendarDTO.builder()
                .id(booking.getId())
                .title(booking.getSpace().getName() + " - " + booking.getUser().getFullName())
                .start(LocalDateTime.of(booking.getBookingDate(), booking.getStartTime()))
                .end(LocalDateTime.of(booking.getBookingDate(), booking.getEndTime()))
                .color(getColorBySpace(booking.getSpace())) // ✅ Pasar el objeto Space
                .spaceName(booking.getSpace().getName())
                .userName(booking.getUser().getFullName())
                .apartment(booking.getUser().getApartment())
                .editable(true)
                .build();
    }

    /**
     * Convertir Booking a DTO para calendario (Resident - sus propias reservas)
     */
    private BookingCalendarDTO convertToCalendarDTO(Booking booking, boolean isOwner) {
        return BookingCalendarDTO.builder()
                .id(booking.getId())
                .title("🎯 " + booking.getSpace().getName())
                .start(LocalDateTime.of(booking.getBookingDate(), booking.getStartTime()))
                .end(LocalDateTime.of(booking.getBookingDate(), booking.getEndTime()))
                .color(getColorBySpace(booking.getSpace())) // ✅ Pasar el objeto Space
                .spaceName(booking.getSpace().getName())
                .userName(booking.getUser().getFullName())
                .apartment(booking.getUser().getApartment())
                .editable(isOwner)
                .build();
    }

    /**
     * Convertir Booking a DTO anónimo (para que residents vean espacios ocupados sin info personal)
     */
    private BookingCalendarDTO convertToAnonymousCalendarDTO(Booking booking) {
        return BookingCalendarDTO.builder()
                .id(booking.getId())
                .title(booking.getSpace().getName() + " - Ocupado")
                .start(LocalDateTime.of(booking.getBookingDate(), booking.getStartTime()))
                .end(LocalDateTime.of(booking.getBookingDate(), booking.getEndTime()))
                .color("#95a5a6") // Gris para reservas de otros
                .spaceName(booking.getSpace().getName())
                .editable(false)
                .build();
    }

    /**
     * Obtener color según el tipo de espacio
     */
    private String getColorBySpace(Space space) {
        if (space == null || space.getType() == null) {
            return "#2ecc71"; // Verde por defecto
        }

        switch (space.getType()) {
            case CANCHA:
                return "#3498db"; // Azul
            case PISCINA:
                return "#1abc9c"; // Turquesa
            case BBQ:
                return "#e74c3c"; // Rojo
            case SALON_SOCIAL:
                return "#9b59b6"; // Morado
            case GIMNASIO:
                return "#f39c12"; // Naranja
            case PARQUE_INFANTIL:
                return "#e67e22"; // Naranja oscuro
            case COWORKING:
                return "#16a085"; // Verde azulado
            case OTRO:
            default:
                return "#2ecc71"; // Verde
        }
    }

}
