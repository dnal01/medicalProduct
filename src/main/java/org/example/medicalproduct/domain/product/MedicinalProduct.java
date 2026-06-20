package org.example.medicalproduct.domain.product;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.organization.Organization;
import org.example.medicalproduct.domain.refdata.ReferenceData;

/**
 * Medicinal Product aggregate root.
 * The centerpiece of the PIM; represents a regulatory product identity.
 *
 * IDMP mandates: Medicinal Product Dossier (MPD) structure with identity, composition, packagings, specifications, manufacturing/distribution history.
 *
 * Future-ready for:
 * - IDMP MPD: core product master
 * - SPOR PMS: packagings, market authorizations
 * - SPOR RMS: authorization events
 * - ISO 14379: INN coding
 * - SNOMED CT: therapeutic indication, dosage form, route
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "medicinal_product", indexes = {
        @Index(name = "idx_mp_code", columnList = "product_code", unique = true),
        @Index(name = "idx_mp_mah", columnList = "mah_organization_id"),
        @Index(name = "idx_mp_status", columnList = "product_status_id")
})
public class MedicinalProduct extends BaseEntity {

    @Column(name = "product_code", length = 50, nullable = false, updatable = false)
    @NotBlank(message = "Product code is required")
    @Size(min = 1, max = 50, message = "Code must be 1-50 characters")
    private String productCode;

    @Column(name = "medicinal_product_name", length = 1000, nullable = false)
    @NotBlank(message = "Medicinal product name is required")
    @Size(min = 1, max = 1000, message = "Name must be 1-1000 characters")
    private String medicinalProductName;

    @Column(name = "invented_name", length = 500)
    private String inventedName;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "dosage_form_id")
    private ReferenceData dosageForm;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "route_of_administration_id")
    private ReferenceData routeOfAdministration;

    @Column(name = "strength_presentation", length = 255)
    private String strengthPresentation;

    @Column(name = "pharmaceutical_form", length = 500)
    private String pharmaceuticalForm;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "legal_status_id")
    private ReferenceData legalStatus;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "product_status_id")
    private ReferenceData productStatus;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "country_of_compliance_id")
    private ReferenceData countryOfCompliance;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "storage_condition_id")
    private ReferenceData storageCondition;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "transport_temperature_id")
    private ReferenceData transportTemperatureRequirement;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "data_origin_id")
    private ReferenceData dataOrigin;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "governance_framework_id")
    private ReferenceData governanceFramework;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "mah_organization_id", nullable = false)
    @NotNull(message = "MAH organization is required")
    private Organization mahOrganization;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "medicinalProduct", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<ProductComposition> compositions;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "medicinalProduct", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<Packaging> packagings;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "medicinalProduct", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<ProductSpecification> specifications;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "medicinalProduct", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<Batch> batches;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "medicinalProduct", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<Complaint> complaints;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "medicinalProduct", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<Deviation> deviations;
}

