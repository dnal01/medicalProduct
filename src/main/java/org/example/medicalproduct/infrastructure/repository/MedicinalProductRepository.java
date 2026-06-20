package org.example.medicalproduct.infrastructure.repository;

import org.example.medicalproduct.domain.product.MedicinalProduct;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface MedicinalProductRepository extends JpaRepository<MedicinalProduct, UUID> {
    Optional<MedicinalProduct> findByProductCodeAndDeletedAtIsNull(String code);
}

