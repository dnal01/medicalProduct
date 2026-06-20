package org.example.medicalproduct.infrastructure.repository;

import org.example.medicalproduct.domain.refdata.ReferenceDataCategory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface ReferenceDataCategoryRepository extends JpaRepository<ReferenceDataCategory, UUID> {
    Optional<ReferenceDataCategory> findByCodeAndDeletedAtIsNull(String code);
}

