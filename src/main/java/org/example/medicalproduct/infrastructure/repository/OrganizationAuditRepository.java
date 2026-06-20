package org.example.medicalproduct.infrastructure.repository;

import org.example.medicalproduct.domain.organization.OrganizationAudit;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.UUID;

@Repository
public interface OrganizationAuditRepository extends JpaRepository<OrganizationAudit, UUID> {
}

