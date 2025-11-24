package com.tivoli.reservas.services;

import com.tivoli.reservas.model.Space;
import com.tivoli.reservas.repository.SpaceRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
public class SpaceService {

    private final SpaceRepository spaceRepository;

    public List<Space> findAll() {
        return spaceRepository.findAll();
    }

    public Space findById(Long id) {
        return spaceRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Espacio no encontrado"));
    }

    public List<Space> findAvailableSpaces() {
        return spaceRepository.findByAvailableTrue();
    }

    public Space save(Space space) {
        return spaceRepository.save(space);
    }

    public void deleteById(Long id) {
        spaceRepository.deleteById(id);
    }
}
