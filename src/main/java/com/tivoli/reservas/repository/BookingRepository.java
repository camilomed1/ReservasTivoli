package com.tivoli.reservas.repository;

import com.tivoli.reservas.model.Booking;
import com.tivoli.reservas.model.BookingStatus;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

@Repository
public interface BookingRepository extends JpaRepository<Booking,Long> {

    // ============ BÚSQUEDAS BÁSICAS ============

    /**
     * Buscar reservas de un usuario ordenadas por fecha descendente
     */
    List<Booking> findByUserIdOrderByBookingDateDesc(Long userId);

    /**
     * Buscar reservas de un espacio ordenadas por fecha descendente
     */
    List<Booking> findBySpaceIdOrderByBookingDateDesc(Long spaceId);

    /**
     * Buscar reservas por estado
     */
    List<Booking> findByStatus(BookingStatus status);

    /**
     * Buscar reservas de un usuario con un estado específico
     */
    List<Booking> findByUserIdAndStatus(Long userId, BookingStatus status);

    // ============ VALIDACIONES DE DISPONIBILIDAD ============

    /**
     * ✅ CRUCIAL: Verificar conflictos de horario en un espacio
     * Busca reservas que se solapen con el horario solicitado
     */
    @Query("SELECT b FROM Booking b WHERE b.space.id = :spaceId " +
            "AND b.bookingDate = :date " +
            "AND b.status IN ('PENDING', 'CONFIRMED') " +
            "AND ((b.startTime < :endTime AND b.endTime > :startTime))")
    List<Booking> findConflictingBookings(
            @Param("spaceId") Long spaceId,
            @Param("date") LocalDate date,
            @Param("startTime") LocalTime startTime,
            @Param("endTime") LocalTime endTime
    );

    /**
     * Verificar conflictos excluyendo una reserva específica (útil para ediciones)
     */
    @Query("SELECT b FROM Booking b WHERE b.space.id = :spaceId " +
            "AND b.bookingDate = :date " +
            "AND b.id != :excludeBookingId " +
            "AND b.status IN ('PENDING', 'CONFIRMED') " +
            "AND ((b.startTime < :endTime AND b.endTime > :startTime))")
    List<Booking> findConflictingBookingsExcluding(
            @Param("spaceId") Long spaceId,
            @Param("date") LocalDate date,
            @Param("startTime") LocalTime startTime,
            @Param("endTime") LocalTime endTime,
            @Param("excludeBookingId") Long excludeBookingId
    );

    // ============ CONSULTAS TEMPORALES ============

    /**
     * Reservas futuras de un usuario (solo confirmadas y pendientes)
     */
    @Query("SELECT b FROM Booking b WHERE b.user.id = :userId " +
            "AND b.bookingDate >= :today " +
            "AND b.status IN ('PENDING', 'CONFIRMED') " +
            "ORDER BY b.bookingDate ASC, b.startTime ASC")
    List<Booking> findUpcomingBookingsByUser(
            @Param("userId") Long userId,
            @Param("today") LocalDate today
    );

    /**
     * Todas las reservas futuras (útil para admin)
     */
    @Query("SELECT b FROM Booking b WHERE b.bookingDate >= :today " +
            "AND b.status IN ('PENDING', 'CONFIRMED') " +
            "ORDER BY b.bookingDate ASC, b.startTime ASC")
    List<Booking> findUpcomingBookings(@Param("today") LocalDate today);

    /**
     * Reservas de un espacio en un rango de fechas
     */
    List<Booking> findBySpaceIdAndBookingDateBetween(
            Long spaceId,
            LocalDate startDate,
            LocalDate endDate
    );

    /**
     * Reservas activas de un espacio en una fecha específica
     */
    @Query("SELECT b FROM Booking b WHERE b.space.id = :spaceId " +
            "AND b.bookingDate = :date " +
            "AND b.status IN ('PENDING', 'CONFIRMED') " +
            "ORDER BY b.startTime ASC")
    List<Booking> findActiveBookingsBySpaceAndDate(
            @Param("spaceId") Long spaceId,
            @Param("date") LocalDate date
    );

    // ============ ESTADÍSTICAS Y REPORTES ============

    /**
     * Contar reservas activas de un usuario
     */
    @Query("SELECT COUNT(b) FROM Booking b WHERE b.user.id = :userId " +
            "AND b.status IN ('PENDING', 'CONFIRMED')")
    Long countActiveBookingsByUser(@Param("userId") Long userId);

    /**
     * Contar reservas de un espacio en un rango de fechas
     */
    @Query("SELECT COUNT(b) FROM Booking b WHERE b.space.id = :spaceId " +
            "AND b.bookingDate BETWEEN :startDate AND :endDate " +
            "AND b.status IN ('PENDING', 'CONFIRMED')")
    Long countBookingsBySpaceAndDateRange(
            @Param("spaceId") Long spaceId,
            @Param("startDate") LocalDate startDate,
            @Param("endDate") LocalDate endDate
    );
}
