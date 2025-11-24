package com.tivoli.reservas.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.tivoli.reservas.model.User;

import java.util.Optional;

public interface UserRepository extends JpaRepository<User,Long> {
    Optional<User> findByEmail(String email);
}
