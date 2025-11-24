package com.tivoli.reservas.model;


import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "users")
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank(message = "El nombre completo es obligatorio")
    @Size(min = 3, max = 100, message = "El nombre debe tener entre 3 y 100 caracteres")
    @Column(nullable = false, length = 100)
    private String fullName;

    @NotBlank(message = "El email es obligatorio")
    @Email(message = "Email inválido")
    @Column(nullable = false, unique = true, length = 120)
    private String email;

    @NotBlank(message = "La contraseña es obligatoria")
    @Column(nullable = false)
    @ToString.Exclude  // ✅ No mostrar password en logs
    private String password;

    @Pattern(regexp = "^$|^\\+?[0-9]{10,15}$", message = "Teléfono inválido")
    @Column(length = 20, nullable = true)
    private String phone;

    @NotBlank(message = "El apartamento es obligatorio")
    @Column(length = 20)
    private String apartment;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "role_id", nullable = false)
    @ToString.Exclude  // ✅ Evitar referencia circular
    private Role role;

    @CreationTimestamp
    @Column(nullable = false, updatable = false)
    private LocalDateTime createdAt;

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    @ToString.Exclude  // ✅ Evitar StackOverflow
    @Builder.Default  // ✅ Inicializar lista vacía
    private List<Booking> bookings = new ArrayList<>();

    @Column(nullable = false)
    @Builder.Default
    private Boolean active = true;  // ✅ Para soft delete
}
