package org.example.medicalproduct.api;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.media.Content;
import io.swagger.v3.oas.annotations.media.Schema;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.responses.ApiResponses;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.example.medicalproduct.application.dto.ReferenceDataDto;
import org.example.medicalproduct.application.mapper.ReferenceDataMapper;
import org.example.medicalproduct.domain.refdata.ReferenceData;
import org.example.medicalproduct.domain.refdata.ReferenceDataCategory;
import org.example.medicalproduct.infrastructure.repository.ReferenceDataCategoryRepository;
import org.example.medicalproduct.infrastructure.repository.ReferenceDataRepository;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * Reference Data REST Controller.
 * Provides lookup endpoints for all reference data (controlled vocabularies).
 * No create/update/delete in this controller — seed data handles population.
 */
@RestController
@RequestMapping("/api/reference-data")
@RequiredArgsConstructor
@Tag(name = "Reference Data", description = "Lookup endpoints for controlled vocabularies")
public class ReferenceDataController {

    private final ReferenceDataCategoryRepository categoryRepository;
    private final ReferenceDataRepository referenceDataRepository;
    private final ReferenceDataMapper mapper;

    /**
     * Get all reference data values for a given category code.
     *
     * @param categoryCode e.g., "DOSAGE_FORM", "COMPLAINT_STATUS", "ORGANIZATION_TYPE"
     * @return list of ReferenceDataDto sorted by sortOrder
     */
    @GetMapping("/{categoryCode}")
    @Operation(
            summary = "Get reference data by category",
            description = "Returns all active reference data entries for a given category code, sorted by sort order"
    )
    @ApiResponses(value = {
            @ApiResponse(responseCode = "200", description = "Successfully retrieved reference data",
                    content = @Content(mediaType = "application/json", schema = @Schema(implementation = ReferenceDataDto.class))),
            @ApiResponse(responseCode = "404", description = "Category not found")
    })
    public ResponseEntity<List<ReferenceDataDto>> getReferenceDataByCategory(
            @PathVariable
            @Parameter(description = "Reference data category code", example = "DOSAGE_FORM")
            String categoryCode) {

        ReferenceDataCategory category = categoryRepository.findByCodeAndDeletedAtIsNull(categoryCode)
                .orElse(null);

        if (category == null) {
            return ResponseEntity.notFound().build();
        }

        List<ReferenceData> data = referenceDataRepository.findByCategoryAndDeletedAtIsNullOrderBySortOrderAsc(category);
        List<ReferenceDataDto> dtos = data.stream()
                .map(mapper::toDto)
                .toList();

        return ResponseEntity.ok(dtos);
    }

    /**
     * Health check endpoint for the API.
     */
    @GetMapping("/health")
    @Operation(summary = "Health check")
    public ResponseEntity<String> health() {
        return ResponseEntity.ok("OK");
    }
}

