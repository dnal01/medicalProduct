package org.example.medicalproduct.domain.product;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.refdata.ReferenceData;

import java.time.LocalDate;

/**
 * Product Specification.
 * GMP/Q6 mandates formal specifications for product, packaging, release, transport.
 * Audit trail and version control of specifications are essential for regulatory submissions.
 *
 * Future-ready for:
 * - IDMP MPD: Product Specification, Packaging Specification components
 * - ICH Q6: CTS adoption
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "product_specification", indexes = {
        @Index(name = "idx_ps_product", columnList = "medicinal_product_id"),
        @Index(name = "idx_ps_number", columnList = "specification_number", unique = true)
})
public class ProductSpecification extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "medicinal_product_id", nullable = false)
    @NotNull(message = "Medicinal product is required")
    private MedicinalProduct medicinalProduct;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "specification_type_id")
    private ReferenceData specificationType;

    @Column(name = "specification_number", length = 100, nullable = false)
    @NotBlank(message = "Specification number is required")
    @Size(min = 1, max = 100, message = "Number must be 1-100 characters")
    private String specificationNumber;

    @Column(name = "specification_version", length = 50)
    private String specificationVersion;

    @Column(name = "effective_date")
    private LocalDate effectiveDate;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;
}

