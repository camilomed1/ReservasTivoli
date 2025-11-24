package com.tivoli.reservas.services;


import com.tivoli.reservas.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import com.tivoli.reservas.model.User;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class UserService {

    private final UserRepository userRepository;

    public List<User> findAll() {
        return userRepository.findAll();
    }

    public Optional<User> findByEmail(String email) {
        return userRepository.findByEmail(email);
    }

    public Optional<User> findById(Long id) {
        return userRepository.findById(id);
    }

    public User save(User user) {
        return userRepository.save(user);
    }

    // ✅ Agregar este método
    public void deleteById(Long id) {
        userRepository.deleteById(id);
    }
}
