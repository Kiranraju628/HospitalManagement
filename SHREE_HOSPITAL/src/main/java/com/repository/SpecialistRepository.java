package com.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.entity.Specalist;

@Repository
public interface SpecialistRepository extends JpaRepository<Specalist, Integer> {
}
