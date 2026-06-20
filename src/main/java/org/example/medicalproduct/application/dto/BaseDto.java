package org.example.medicalproduct.application.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.Instant;
import java.util.UUID;

/**
 * Base DTO with audit fields for all entities
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class BaseDto {
    @JsonProperty("id")
    private UUID id;

    @JsonProperty("createdAt")
    private Instant createdAt;

    @JsonProperty("createdBy")
    private String createdBy;

    @JsonProperty("updatedAt")
    private Instant updatedAt;

    @JsonProperty("updatedBy")
    private String updatedBy;

    @JsonProperty("version")
    private Long version;
}

