package com.tivoli.reservas.model;


import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;

import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "spaces")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class Space {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "El nombre es obligatorio")
    @Size(min = 3, max = 100)
    @Column(nullable = false, length = 100)
    private String name;

    @Column(columnDefinition = "TEXT")
    private String description;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private SpaceType type;

    @Min(value = 1, message = "La capacidad debe ser al menos 1")
    @Column(nullable = false)
    private Integer capacity;

    @Column(nullable = false)
    @Builder.Default  // ✅ Ahora tiene valor de inicialización
    private Boolean available = true;

    @OneToMany(mappedBy = "space", cascade = CascadeType.ALL)
    @ToString.Exclude
    @Builder.Default  // ✅ Ahora tiene valor de inicialización
    private List<Booking> bookings = new ArrayList<>();

    @Column(length = 500)
    private String imageUrl;

    @Column(columnDefinition = "TEXT")
    private String rules;
}
