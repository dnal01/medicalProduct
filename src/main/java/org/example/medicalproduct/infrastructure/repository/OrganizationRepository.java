package org.example.medicalproduct.infrastructure.repository;

import org.example.medicalproduct.domain.organization.Organization;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;
import java.util.UUID;

@Repository
public interface OrganizationRepository extends JpaRepository<Organization, UUID> {
    Optional<Organization> findByOrganizationCodeAndDeletedAtIsNull(String code);
}

