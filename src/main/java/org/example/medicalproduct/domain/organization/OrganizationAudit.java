package org.example.medicalproduct.domain.organization;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.refdata.ReferenceData;

import java.time.LocalDate;

/**
 * Organization Audit aggregate.
 * Captures GMP/GDP audit and qualification history. One-to-many from Organization — never overwrite, always append.
 * Immutable audit trail for regulatory compliance.
 *
 * Source of truth for organization compliance status. Organization.gmpStatus/gdpStatus are denormalized.
 *
 * Future-ready for:
 * - SPOR OMS audit event records
 * - EMA DMC (Document Management Centre) archival
 * - Annex 11: audit event immutability
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "organization_audit", indexes = {
        @Index(name = "idx_audit_org_id", columnList = "organization_id"),
        @Index(name = "idx_audit_next_due", columnList = "organization_id, next_audit_due_date")
})
public class OrganizationAudit extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "organization_id", nullable = false, updatable = false)
    @NotNull(message = "Organization is required")
    private Organization organization;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "audit_type_id", nullable = false, updatable = false)
    @NotNull(message = "Audit type is required")
    private ReferenceData auditType;

    @Column(name = "audit_date", nullable = false, updatable = false)
    @NotNull(message = "Audit date is required")
    private LocalDate auditDate;

    @Column(name = "auditor_name", length = 255, updatable = false)
    private String auditorName;

    @Column(name = "auditing_body", length = 500, updatable = false)
    private String auditingBody;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "outcome_id", updatable = false)
    private ReferenceData outcome;

    @Column(name = "findings_summary", columnDefinition = "TEXT", updatable = false)
    private String findingsSummary;

    @Column(name = "certificate_number", length = 100, updatable = false)
    private String certificateNumber;

    @Column(name = "certificate_issue_date", updatable = false)
    private LocalDate certificateIssueDate;

    @Column(name = "certificate_expiry_date", updatable = false)
    private LocalDate certificateExpiryDate;

    @Column(name = "next_audit_due_date", updatable = false)
    private LocalDate nextAuditDueDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "status_id", updatable = false)
    private ReferenceData status;

    @Version
    @Column(name = "version", nullable = false)
    private Long version;
}

