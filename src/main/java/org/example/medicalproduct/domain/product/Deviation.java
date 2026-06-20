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
 * Deviation.
 * Internal (or quasi-internal) quality events: out-of-specification results, deviations from GMP SOP, environmental excursions.
 * Audit trail of internal deviations demonstrates continuous improvement (Annex 11, Q10).
 * Severity-driven escalation enables risk-based prioritization.
 *
 * Future-ready for:
 * - QMS CAPA: deviation → CAPA linkage
 * - SME (Serious Manufacturing Event) reporting
 * - Trend analysis and effectiveness review
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "deviation", indexes = {
        @Index(name = "idx_dev_product", columnList = "medicinal_product_id"),
        @Index(name = "idx_dev_number", columnList = "deviation_number", unique = true),
        @Index(name = "idx_dev_date", columnList = "deviation_date")
})
public class Deviation extends BaseEntity {

    @Column(name = "deviation_number", length = 100, nullable = false)
    @NotBlank(message = "Deviation number is required")
    @Size(min = 1, max = 100, message = "Number must be 1-100 characters")
    private String deviationNumber;

    @Column(name = "deviation_date", nullable = false)
    @NotNull(message = "Deviation date is required")
    private LocalDate deviationDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "deviation_category_id")
    private ReferenceData deviationCategory;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "deviation_status_id")
    private ReferenceData deviationStatus;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "severity_id")
    private ReferenceData severity;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "medicinal_product_id", nullable = false)
    @NotNull(message = "Medicinal product is required")
    private MedicinalProduct medicinalProduct;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "batch_id")
    private Batch batch;
}

