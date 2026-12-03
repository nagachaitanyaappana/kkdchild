package com.childwatch.repository;

import com.childwatch.model.User;
import com.childwatch.model.Village;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Long> {
    Optional<User> findByUsername(String username);
    Optional<User> findByEmail(String email);
    Optional<User> findByResetToken(String resetToken);
    long countByVillage(Village village);
    boolean existsByVillage(Village village);
    java.util.List<User> findByRole(String role);
    boolean existsByIsDemo(boolean isDemo);
}
