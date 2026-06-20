package org.example.medicalproduct.domain.product;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.*;
import org.example.medicalproduct.domain.BaseEntity;
import org.example.medicalproduct.domain.refdata.ReferenceData;

import java.math.BigDecimal;

/**
 * Packaging.
 * Represents the marketable unit; each packaging is distinct (different pack sizes, materials, markets).
 *
 * Future-ready for:
 * - IDMP PMS: Packaged Medicinal Product master
 * - EU XEVMPD: packaging information, EAN/barcode
 * - GS1: package identifiers, serialization
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder(toBuilder = true)
@Entity
@Table(name = "packaging", indexes = {
        @Index(name = "idx_pkg_product", columnList = "medicinal_product_id"),
        @Index(name = "idx_pkg_code", columnList = "packaging_code", unique = true)
})
public class Packaging extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "medicinal_product_id", nullable = false)
    @NotNull(message = "Medicinal product is required")
    private MedicinalProduct medicinalProduct;

    @Column(name = "packaging_code", length = 50, nullable = false)
    @NotBlank(message = "Packaging code is required")
    @Size(min = 1, max = 50, message = "Code must be 1-50 characters")
    private String packagingCode;

    @Column(name = "packaging_version", length = 50)
    private String packagingVersion;

    @Column(name = "packaging_description", columnDefinition = "TEXT")
    private String packagingDescription;

    @Column(name = "pack_size", precision = 10, scale = 2)
    private BigDecimal packSize;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "pack_unit_id")
    private ReferenceData packUnit;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "market_country_id")
    private ReferenceData marketCountry;

    @Column(name = "shelf_life_months")
    private Integer shelfLifeMonths;
}

