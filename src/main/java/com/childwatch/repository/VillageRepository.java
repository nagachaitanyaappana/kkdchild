package com.childwatch.repository;

import com.childwatch.model.Village;
import com.childwatch.model.Mandal;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
import java.util.List;

public interface VillageRepository extends JpaRepository<Village, Long> {
    Optional<Village> findByName(String name);
    List<Village> findByMandal(Mandal mandal);
}
