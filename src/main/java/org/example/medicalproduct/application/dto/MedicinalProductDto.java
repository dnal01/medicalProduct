package org.example.medicalproduct.application.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

/**
 * DTO for Medicinal Product
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class MedicinalProductDto extends BaseDto {
    @JsonProperty("productCode")
    private String productCode;

    @JsonProperty("medicinalProductName")
    private String medicinalProductName;

    @JsonProperty("inventedName")
    private String inventedName;

    @JsonProperty("description")
    private String description;

    @JsonProperty("dosageFormId")
    private UUID dosageFormId;

    @JsonProperty("routeOfAdministrationId")
    private UUID routeOfAdministrationId;

    @JsonProperty("strengthPresentation")
    private String strengthPresentation;

    @JsonProperty("pharmaceuticalForm")
    private String pharmaceuticalForm;

    @JsonProperty("legalStatusId")
    private UUID legalStatusId;

    @JsonProperty("productStatusId")
    private UUID productStatusId;

    @JsonProperty("countryOfComplianceId")
    private UUID countryOfComplianceId;

    @JsonProperty("storageConditionId")
    private UUID storageConditionId;

    @JsonProperty("transportTemperatureId")
    private UUID transportTemperatureId;

    @JsonProperty("dataOriginId")
    private UUID dataOriginId;

    @JsonProperty("governanceFrameworkId")
    private UUID governanceFrameworkId;

    @JsonProperty("mahOrganizationId")
    private UUID mahOrganizationId;
}

