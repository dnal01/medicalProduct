package org.example.medicalproduct.domain.refdata;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.example.medicalproduct.domain.BaseEntity;

import java.util.Objects;
import java.util.UUID;

/**
 * Reference Data Category.
 * Groups reference data into logical categories (e.g., DOSAGE_FORM, COMPLAINT_STATUS).
 * Enables runtime evolution of codelists without code changes.
 *
 * Future-ready for SPOR/IDMP codelist management.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(name = "reference_data_category", indexes = {
        @Index(name = "idx_rdc_code", columnList = "code", unique = true)
})
public class ReferenceDataCategory extends BaseEntity {

    @Column(name = "code", length = 100, nullable = false, updatable = false)
    @NotBlank(message = "Category code is required")
    @Size(min = 1, max = 100, message = "Category code must be 1-100 characters")
    private String code;

    @Column(name = "label", length = 255, nullable = false)
    @NotBlank(message = "Category label is required")
    @Size(min = 1, max = 255, message = "Category label must be 1-255 characters")
    private String label;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        ReferenceDataCategory that = (ReferenceDataCategory) o;
        return Objects.equals(code, that.code);
    }

    @Override
    public int hashCode() {
        return Objects.hash(code);
    }
}

