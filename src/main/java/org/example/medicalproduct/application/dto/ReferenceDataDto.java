package org.example.medicalproduct.application.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.UUID;

/**
 * DTO for ReferenceData entries.
 * Used in list responses for dropdowns/autocompletes.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ReferenceDataDto {
    @JsonProperty("id")
    private UUID id;

    @JsonProperty("code")
    private String code;

    @JsonProperty("label")
    private String label;

    @JsonProperty("sortOrder")
    private Integer sortOrder;

    @JsonProperty("colorHint")
    private String colorHint;
}

