package com.tivoli.reservas.repository;

import com.tivoli.reservas.model.Space;
import com.tivoli.reservas.model.SpaceType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface SpaceRepository extends JpaRepository<Space,Long> {

    List<Space> findByAvailableTrue();

    List<Space> findByType(SpaceType type);

    List<Space> findByAvailableTrueAndType(SpaceType type);
}
