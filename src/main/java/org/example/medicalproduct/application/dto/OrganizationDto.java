package org.example.medicalproduct.application.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

/**
 * DTO for Organization
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class OrganizationDto extends BaseDto {
    @JsonProperty("organizationCode")
    private String organizationCode;

    @JsonProperty("legalName")
    private String legalName;

    @JsonProperty("shortName")
    private String shortName;

    @JsonProperty("countryId")
    private UUID countryId;

    @JsonProperty("organizationTypeId")
    private UUID organizationTypeId;

    @JsonProperty("gmpStatusId")
    private UUID gmpStatusId;

    @JsonProperty("gdpStatusId")
    private UUID gdpStatusId;

    @JsonProperty("address")
    private String address;

    @JsonProperty("contactEmail")
    private String contactEmail;

    @JsonProperty("contactPhone")
    private String contactPhone;

    @JsonProperty("parentOrganizationId")
    private UUID parentOrganizationId;
}

