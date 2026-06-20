package org.example.medicalproduct.infrastructure.repository;

import org.example.medicalproduct.domain.refdata.ReferenceData;
import org.example.medicalproduct.domain.refdata.ReferenceDataCategory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface ReferenceDataRepository extends JpaRepository<ReferenceData, UUID> {
    List<ReferenceData> findByCategoryAndDeletedAtIsNullOrderBySortOrderAsc(ReferenceDataCategory category);

    Optional<ReferenceData> findByCategoryAndCodeAndDeletedAtIsNull(ReferenceDataCategory category, String code);
}

