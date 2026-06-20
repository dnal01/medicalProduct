package org.example.medicalproduct.domain.refdata;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.example.medicalproduct.domain.BaseEntity;

import java.util.Objects;
import java.util.UUID;

/**
 * Reference Data Entry.
 * Represents a controlled vocabulary value within a category.
 * Examples:
 * - Category: DOSAGE_FORM, Value: TAB (Tablet), INJ (Injection)
 * - Category: COMPLAINT_STATUS, Value: RECEIVED, UNDER_INVESTIGATION, CLOSED, ESCALATED
 * - Category: ORGANIZATION_TYPE, Value: MAH, API_MFG, PACKAGING_SITE
 *
 * No business enums; all codelists are reference data.
 * Soft-delete capable for audit trail.
 * Future-ready for SPOR/IDMP codelists.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(name = "reference_data", indexes = {
        @Index(name = "idx_rd_category_code", columnList = "category_id,code", unique = true),
        @Index(name = "idx_rd_sort", columnList = "category_id,sort_order")
})
public class ReferenceData extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "category_id", nullable = false, updatable = false)
    @NotNull(message = "Category is required")
    private ReferenceDataCategory category;

    @Column(name = "code", length = 100, nullable = false, updatable = false)
    @NotBlank(message = "Code is required")
    @Size(min = 1, max = 100, message = "Code must be 1-100 characters")
    private String code;

    @Column(name = "label", length = 500, nullable = false)
    @NotBlank(message = "Label is required")
    @Size(min = 1, max = 500, message = "Label must be 1-500 characters")
    private String label;

    @Column(name = "sort_order", nullable = false)
    @NotNull(message = "Sort order is required")
    private Integer sortOrder;

    @Column(name = "color_hint", length = 50)
    private String colorHint; // Optional hint for UI: e.g., "success", "warning", "error" for status coloring

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        ReferenceData that = (ReferenceData) o;
        return Objects.equals(category, that.category) && Objects.equals(code, that.code);
    }

    @Override
    public int hashCode() {
        return Objects.hash(category, code);
    }
}

