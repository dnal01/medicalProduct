package org.example.medicalproduct.domain.product;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.refdata.ReferenceData;

import java.math.BigDecimal;

/**
 * Product Composition.
 * Represents active ingredients and excipients in the medicinal product.
 *
 * Future-ready for:
 * - IDMP SMS (Substance Master System): substance identification, role, quantity
 * - ISO 11238: GSRS mapping
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "product_composition", indexes = {
        @Index(name = "idx_pc_product", columnList = "medicinal_product_id")
})
public class ProductComposition extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "medicinal_product_id", nullable = false)
    @NotNull(message = "Medicinal product is required")
    private MedicinalProduct medicinalProduct;

    @Column(name = "substance_name", length = 500, nullable = false)
    @NotBlank(message = "Substance name is required")
    private String substanceName;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "substance_role_id")
    private ReferenceData substanceRole;

    @Column(name = "quantity", precision = 18, scale = 6)
    private BigDecimal quantity;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "unit_id")
    private ReferenceData unit;

    @Column(name = "strength_expression", length = 500)
    private String strengthExpression;
}

