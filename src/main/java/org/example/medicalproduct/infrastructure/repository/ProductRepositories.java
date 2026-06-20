package org.example.medicalproduct.infrastructure.repository;

import org.example.medicalproduct.domain.product.*;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;


@Repository
interface ProductCompositionRepository extends JpaRepository<ProductComposition, UUID> {
}

@Repository
interface PackagingRepository extends JpaRepository<Packaging, UUID> {
}

@Repository
interface ProductSpecificationRepository extends JpaRepository<ProductSpecification, UUID> {
}

@Repository
interface BatchRepository extends JpaRepository<Batch, UUID> {
    Optional<Batch> findByBatchNumberAndDeletedAtIsNull(String number);
}

@Repository
interface ComplaintRepository extends JpaRepository<Complaint, UUID> {
    Optional<Complaint> findByComplaintNumberAndDeletedAtIsNull(String number);
}

@Repository
interface DeviationRepository extends JpaRepository<Deviation, UUID> {
    Optional<Deviation> findByDeviationNumberAndDeletedAtIsNull(String number);
}


