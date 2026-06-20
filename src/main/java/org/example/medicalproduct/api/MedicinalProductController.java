package org.example.medicalproduct.api;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.example.medicalproduct.application.dto.MedicinalProductDto;
import org.example.medicalproduct.application.mapper.DomainMapper;
import org.example.medicalproduct.domain.product.MedicinalProduct;
import org.example.medicalproduct.infrastructure.repository.MedicinalProductRepository;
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
@RequestMapping("/api/medicinal-products")
@RequiredArgsConstructor
@Tag(name = "Medicinal Products", description = "Medicinal product master data")
public class MedicinalProductController {

    private final MedicinalProductRepository medicinalProductRepository;
    private final DomainMapper mapper;

    @GetMapping
    @Operation(summary = "List all medicinal products")
    public ResponseEntity<Page<MedicinalProductDto>> listAll(Pageable pageable) {
        Page<MedicinalProduct> page = medicinalProductRepository.findAll(pageable);
        List<MedicinalProductDto> dtos = page.getContent().stream()
                .filter(p -> p.getDeletedAt() == null)
                .map(mapper::toDto)
                .toList();
        return ResponseEntity.ok(new PageImpl<>(dtos, pageable, dtos.size()));
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get medicinal product by ID")
    public ResponseEntity<MedicinalProductDto> getById(
            @PathVariable @Parameter(description = "Product ID") UUID id) {
        return medicinalProductRepository.findById(id)
                .filter(p -> p.getDeletedAt() == null)
                .map(mapper::toDto)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    @Operation(summary = "Create medicinal product")
    public ResponseEntity<MedicinalProductDto> create(@RequestBody MedicinalProductDto dto) {
        MedicinalProduct product = MedicinalProduct.builder()
                .productCode(dto.getProductCode())
                .medicinalProductName(dto.getMedicinalProductName())
                .inventedName(dto.getInventedName())
                .description(dto.getDescription())
                .strengthPresentation(dto.getStrengthPresentation())
                .pharmaceuticalForm(dto.getPharmaceuticalForm())
                .createdBy("SYSTEM")
                .updatedBy("SYSTEM")
                .build();
        MedicinalProduct saved = medicinalProductRepository.save(product);
        return ResponseEntity.status(HttpStatus.CREATED).body(mapper.toDto(saved));
    }

    @PutMapping("/{id}")
    @Operation(summary = "Update medicinal product")
    public ResponseEntity<MedicinalProductDto> update(
            @PathVariable UUID id,
            @RequestBody MedicinalProductDto dto) {
        return medicinalProductRepository.findById(id)
                .filter(p -> p.getDeletedAt() == null)
                .map(product -> {
                    product.setMedicinalProductName(dto.getMedicinalProductName());
                    product.setInventedName(dto.getInventedName());
                    product.setDescription(dto.getDescription());
                    product.setStrengthPresentation(dto.getStrengthPresentation());
                    product.setPharmaceuticalForm(dto.getPharmaceuticalForm());
                    product.setUpdatedBy("SYSTEM");
                    product.setUpdatedAt(Instant.now());
                    MedicinalProduct saved = medicinalProductRepository.save(product);
                    return ResponseEntity.ok(mapper.toDto(saved));
                })
                .orElse(ResponseEntity.notFound().build());
    }

    @DeleteMapping("/{id}")
    @Operation(summary = "Soft delete medicinal product")
    public ResponseEntity<Void> delete(@PathVariable UUID id) {
        return medicinalProductRepository.findById(id)
                .filter(p -> p.getDeletedAt() == null)
                .map(product -> {
                    product.setDeletedAt(Instant.now());
                    medicinalProductRepository.save(product);
                    return ResponseEntity.noContent().<Void>build();
                })
                .orElse(ResponseEntity.notFound().build());
    }
}

