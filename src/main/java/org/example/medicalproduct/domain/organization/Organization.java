package org.example.medicalproduct.domain.organization;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.refdata.ReferenceData;

/**
 * Organization aggregate root.
 * Represents: MAH, Manufacturer, API Manufacturer, Packaging Site, Lab, Distributor, Transport, Supplier, Contract Manufacturer, Subcontractor.
 *
 * gmpStatus and gdpStatus are denormalized "current state" fields, recalculated when OrganizationAudit is recorded.
 * Source of truth for compliance history is OrganizationAudit table.
 *
 * Future-ready for SPOR OMS (Organization Master System) integration.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "organization", indexes = {
        @Index(name = "idx_org_code", columnList = "organization_code", unique = true),
        @Index(name = "idx_org_country", columnList = "country_id"),
        @Index(name = "idx_org_type", columnList = "organization_type_id")
})
public class Organization extends BaseEntity {

    @Column(name = "organization_code", length = 50, nullable = false, updatable = false)
    @NotBlank(message = "Organization code is required")
    @Size(min = 1, max = 50, message = "Code must be 1-50 characters")
    private String organizationCode;

    @Column(name = "legal_name", length = 500, nullable = false)
    @NotBlank(message = "Legal name is required")
    @Size(min = 1, max = 500, message = "Legal name must be 1-500 characters")
    private String legalName;

    @Column(name = "short_name", length = 255)
    private String shortName;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "country_id")
    private ReferenceData country;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "organization_type_id", nullable = false)
    private ReferenceData organizationType;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gmp_status_id")
    private ReferenceData gmpStatus;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "gdp_status_id")
    private ReferenceData gdpStatus;

    @Column(name = "address", columnDefinition = "TEXT")
    private String address;

    @Column(name = "contact_email", length = 255)
    @Email(message = "Email must be valid")
    private String contactEmail;

    @Column(name = "contact_phone", length = 20)
    private String contactPhone;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "parent_organization_id")
    private Organization parentOrganization;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "organization", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<OrganizationAudit> audits;
}

