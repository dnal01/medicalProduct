package org.example.medicalproduct.application.mapper;

import org.example.medicalproduct.application.dto.*;
import org.example.medicalproduct.domain.organization.Organization;
import org.example.medicalproduct.domain.product.*;
import org.springframework.stereotype.Component;

@Component
public class DomainMapper {
    public OrganizationDto toDto(Organization entity) {
        if (entity == null) return null;
        return OrganizationDto.builder()
                .id(entity.getId())
                .createdAt(entity.getCreatedAt())
                .createdBy(entity.getCreatedBy())
                .updatedAt(entity.getUpdatedAt())
                .updatedBy(entity.getUpdatedBy())
                .version(entity.getVersion())
                .organizationCode(entity.getOrganizationCode())
                .legalName(entity.getLegalName())
                .shortName(entity.getShortName())
                .countryId(entity.getCountry() != null ? entity.getCountry().getId() : null)
                .organizationTypeId(entity.getOrganizationType() != null ? entity.getOrganizationType().getId() : null)
                .gmpStatusId(entity.getGmpStatus() != null ? entity.getGmpStatus().getId() : null)
                .gdpStatusId(entity.getGdpStatus() != null ? entity.getGdpStatus().getId() : null)
                .address(entity.getAddress())
                .contactEmail(entity.getContactEmail())
                .contactPhone(entity.getContactPhone())
                .parentOrganizationId(entity.getParentOrganization() != null ? entity.getParentOrganization().getId() : null)
                .build();
    }

    public MedicinalProductDto toDto(MedicinalProduct entity) {
        if (entity == null) return null;
        return MedicinalProductDto.builder()
                .id(entity.getId())
                .createdAt(entity.getCreatedAt())
                .createdBy(entity.getCreatedBy())
                .updatedAt(entity.getUpdatedAt())
                .updatedBy(entity.getUpdatedBy())
                .version(entity.getVersion())
                .productCode(entity.getProductCode())
                .medicinalProductName(entity.getMedicinalProductName())
                .inventedName(entity.getInventedName())
                .description(entity.getDescription())
                .dosageFormId(entity.getDosageForm() != null ? entity.getDosageForm().getId() : null)
                .routeOfAdministrationId(entity.getRouteOfAdministration() != null ? entity.getRouteOfAdministration().getId() : null)
                .strengthPresentation(entity.getStrengthPresentation())
                .pharmaceuticalForm(entity.getPharmaceuticalForm())
                .legalStatusId(entity.getLegalStatus() != null ? entity.getLegalStatus().getId() : null)
                .productStatusId(entity.getProductStatus() != null ? entity.getProductStatus().getId() : null)
                .countryOfComplianceId(entity.getCountryOfCompliance() != null ? entity.getCountryOfCompliance().getId() : null)
                .storageConditionId(entity.getStorageCondition() != null ? entity.getStorageCondition().getId() : null)
                .transportTemperatureId(entity.getTransportTemperatureRequirement() != null ? entity.getTransportTemperatureRequirement().getId() : null)
                .dataOriginId(entity.getDataOrigin() != null ? entity.getDataOrigin().getId() : null)
                .governanceFrameworkId(entity.getGovernanceFramework() != null ? entity.getGovernanceFramework().getId() : null)
                .mahOrganizationId(entity.getMahOrganization() != null ? entity.getMahOrganization().getId() : null)
                .build();
    }

    public BatchDto toDto(Batch entity) {
        if (entity == null) return null;
        return BatchDto.builder()
                .id(entity.getId())
                .createdAt(entity.getCreatedAt())
                .createdBy(entity.getCreatedBy())
                .updatedAt(entity.getUpdatedAt())
                .updatedBy(entity.getUpdatedBy())
                .version(entity.getVersion())
                .medicinalProductId(entity.getMedicinalProduct() != null ? entity.getMedicinalProduct().getId() : null)
                .batchNumber(entity.getBatchNumber())
                .manufacturingDate(entity.getManufacturingDate())
                .releaseDate(entity.getReleaseDate())
                .expiryDate(entity.getExpiryDate())
                .quantityProduced(entity.getQuantityProduced())
                .quantityReleased(entity.getQuantityReleased())
                .batchStatusId(entity.getBatchStatus() != null ? entity.getBatchStatus().getId() : null)
                .manufacturingSiteId(null)
                .releaseSiteId(null)
                .build();
    }
}


