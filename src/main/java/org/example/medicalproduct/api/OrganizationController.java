package org.example.medicalproduct.api;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.example.medicalproduct.application.dto.OrganizationDto;
import org.example.medicalproduct.application.mapper.DomainMapper;
import org.example.medicalproduct.domain.organization.Organization;
import org.example.medicalproduct.infrastructure.repository.OrganizationRepository;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageImpl;
import org.springframework.data.domain.Pageable;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/organizations")
@RequiredArgsConstructor
@Tag(name = "Organizations", description = "Organization management (MAH, manufacturers, labs, etc.)")
public class OrganizationController {

    private final OrganizationRepository organizationRepository;
    private final DomainMapper mapper;

    @GetMapping
    @Operation(summary = "List all organizations")
    public ResponseEntity<Page<OrganizationDto>> listAll(Pageable pageable) {
        Page<Organization> page = organizationRepository.findAll(pageable);
        List<OrganizationDto> dtos = page.getContent().stream()
                .filter(o -> o.getDeletedAt() == null)
                .map(mapper::toDto)
                .toList();
        return ResponseEntity.ok(new PageImpl<>(dtos, pageable, dtos.size()));
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get organization by ID")
    public ResponseEntity<OrganizationDto> getById(
            @PathVariable @Parameter(description = "Organization ID") UUID id) {
        return organizationRepository.findById(id)
                .filter(o -> o.getDeletedAt() == null)
                .map(mapper::toDto)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    @Operation(summary = "Create organization")
    public ResponseEntity<OrganizationDto> create(@RequestBody OrganizationDto dto) {
        Organization org = Organization.builder()
                .organizationCode(dto.getOrganizationCode())
                .legalName(dto.getLegalName())
                .shortName(dto.getShortName())
                .address(dto.getAddress())
                .contactEmail(dto.getContactEmail())
                .contactPhone(dto.getContactPhone())
                .createdBy("SYSTEM")
                .updatedBy("SYSTEM")
                .build();
        Organization saved = organizationRepository.save(org);
        return ResponseEntity.status(HttpStatus.CREATED).body(mapper.toDto(saved));
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update organization")
    public ResponseEntity<OrganizationDto> update(
            @PathVariable UUID id,
            @RequestBody OrganizationDto dto) {
        return organizationRepository.findById(id)
                .filter(o -> o.getDeletedAt() == null)
                .map(org -> {
                    org.setLegalName(dto.getLegalName());
                    org.setShortName(dto.getShortName());
                    org.setAddress(dto.getAddress());
                    org.setContactEmail(dto.getContactEmail());
                    org.setContactPhone(dto.getContactPhone());
                    org.setUpdatedBy("SYSTEM");
                    org.setUpdatedAt(Instant.now());
                    Organization saved = organizationRepository.save(org);
                    return ResponseEntity.ok(mapper.toDto(saved));
                })
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "Soft delete organization")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        return organizationRepository.findById(id)
                .filter(o -> o.getDeletedAt() == null)
                .map(org -> {
                    org.setDeletedAt(Instant.now());
                    organizationRepository.save(org);
                    return ResponseEntity.noContent().<Void>build();
                })
                .orElse(ResponseEntity.notFound().build());
    }
}

