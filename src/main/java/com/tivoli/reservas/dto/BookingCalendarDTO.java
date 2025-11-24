package com.tivoli.reservas.dto;


import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class BookingCalendarDTO {

    private Long id;
    private String title;           // Ej: "Cancha - Juan Pérez" o "Piscina"
    private LocalDateTime start;    // Fecha y hora de inicio
    private LocalDateTime end;      // Fecha y hora de fin
    private String color;           // Color del evento en el calendario
    private String spaceName;       // Nombre del espacio
    private String userName;        // Nombre del usuario (para admin)
    private String apartment;       // Apartamento del usuario
    private boolean editable;
}
