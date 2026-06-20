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
 * Complaint.
 * Pharmacovigilance cornerstone: adverse events, product defects, packaging failures.
 * EudraVigilance, FDA MedWatch require complaint reporting and traceability.
 * Complaint clustering drives recalls and root-cause investigations.
 *
 * Future-ready for:
 * - EudraVigilance: adverse event reports
 * - FDA MedWatch: complaint notifications
 * - Signal detection and trend analysis
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "complaint", indexes = {
        @Index(name = "idx_cmpln_product", columnList = "medicinal_product_id"),
        @Index(name = "idx_cmpln_number", columnList = "complaint_number", unique = true),
        @Index(name = "idx_cmpln_date", columnList = "complaint_date")
})
public class Complaint extends BaseEntity {

    @Column(name = "complaint_number", length = 100, nullable = false)
    @NotBlank(message = "Complaint number is required")
    @Size(min = 1, max = 100, message = "Number must be 1-100 characters")
    private String complaintNumber;

    @Column(name = "complaint_date", nullable = false)
    @NotNull(message = "Complaint date is required")
    private LocalDate complaintDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "complaint_category_id")
    private ReferenceData complaintCategory;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "complaint_status_id")
    private ReferenceData complaintStatus;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "country_id")
    private ReferenceData country;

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

