package org.example.medicalproduct.application.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.UUID;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class BatchDto extends BaseDto {
    @JsonProperty("medicinalProductId")
    private UUID medicinalProductId;

    @JsonProperty("batchNumber")
    private String batchNumber;

    @JsonProperty("manufacturingDate")
    private LocalDate manufacturingDate;

    @JsonProperty("releaseDate")
    private LocalDate releaseDate;

    @JsonProperty("expiryDate")
    private LocalDate expiryDate;

    @JsonProperty("quantityProduced")
    private BigDecimal quantityProduced;

    @JsonProperty("quantityReleased")
    private BigDecimal quantityReleased;

    @JsonProperty("batchStatusId")
    private UUID batchStatusId;

    @JsonProperty("manufacturingSiteId")
    private UUID manufacturingSiteId;

    @JsonProperty("releaseSiteId")
    private UUID releaseSiteId;
}

