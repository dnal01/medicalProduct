package org.example.medicalproduct.application.mapper;

import org.example.medicalproduct.application.dto.ReferenceDataDto;
import org.example.medicalproduct.domain.refdata.ReferenceData;
import org.springframework.stereotype.Component;

@Component
public class ReferenceDataMapper {
    public ReferenceDataDto toDto(ReferenceData entity) {
        if (entity == null) {
            return null;
        }
        return ReferenceDataDto.builder()
                .id(entity.getId())
                .code(entity.getCode())
                .label(entity.getLabel())
                .sortOrder(entity.getSortOrder())
                .colorHint(entity.getColorHint())
                .build();
    }
}

