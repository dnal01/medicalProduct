package org.example.medicalproduct.domain.product;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.organization.Organization;
import org.example.medicalproduct.domain.refdata.ReferenceData;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * Batch.
 * Cornerstone of pharmaceutical manufacturing: every batch is traceable, QA-approved, with expiry/release dates.
 * Batch-level failures drive recall/quarantine workflows downstream.
 *
 * Future-ready for:
 * - IDMP: batch identity, release criteria
 * - Batch genealogy (parent batch, child batches for repacking)
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "batch", indexes = {
        @Index(name = "idx_batch_product", columnList = "medicinal_product_id"),
        @Index(name = "idx_batch_number", columnList = "batch_number", unique = true),
        @Index(name = "idx_batch_expiry", columnList = "expiry_date")
})
public class Batch extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "medicinal_product_id", nullable = false)
    @NotNull(message = "Medicinal product is required")
    private MedicinalProduct medicinalProduct;

    @Column(name = "batch_number", length = 50, nullable = false)
    @NotBlank(message = "Batch number is required")
    @Size(min = 1, max = 50, message = "Number must be 1-50 characters")
    private String batchNumber;

    @Column(name = "manufacturing_date")
    private LocalDate manufacturingDate;

    @Column(name = "release_date")
    private LocalDate releaseDate;

    @Column(name = "expiry_date")
    private LocalDate expiryDate;

    @Column(name = "quantity_produced", precision = 18, scale = 2)
    private BigDecimal quantityProduced;

    @Column(name = "quantity_released", precision = 18, scale = 2)
    private BigDecimal quantityReleased;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "batch_status_id")
    private ReferenceData batchStatus;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "manufacturing_site_id")
    private Organization manufacturingSite;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "release_site_id")
    private Organization releaseSite;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "batch", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<Complaint> complaints;

    @EqualsAndHashCode.Exclude
    @ToString.Exclude
    @OneToMany(mappedBy = "batch", fetch = FetchType.LAZY, cascade = CascadeType.REMOVE)
    private java.util.List<Deviation> deviations;
}

