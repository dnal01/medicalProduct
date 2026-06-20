package org.example.medicalproduct.domain;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.annotations.CreationTimestamp;
import org.hibernate.annotations.UpdateTimestamp;

import java.time.Instant;
import java.util.UUID;

/**
 * Base entity for all domain aggregates.
 * Provides:
 * - UUID identifier (globally unique)
 * - Audit fields (createdAt, createdBy, updatedAt, updatedBy)
 * - Optimistic locking (version)
 * - Soft delete (deletedAt)
 *
 * ALCOA+ compliant: Attributable, Legible, Contemporaneous, Original, Accurate.
 * Future-ready for SPOR/IDMP.
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@MappedSuperclass
public abstract class BaseEntity {

    @Id
    @Column(name = "id", columnDefinition = "uuid", nullable = false, updatable = false)
    private UUID id;

    @CreationTimestamp
    @Column(name = "created_at", nullable = false, updatable = false)
    private Instant createdAt;

    @Column(name = "created_by", length = 255, updatable = false)
    private String createdBy;

    @UpdateTimestamp
    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    @Column(name = "updated_by", length = 255)
    private String updatedBy;

    @Version
    @Column(name = "version", nullable = false)
    private Long version;

    @Column(name = "deleted_at")
    private Instant deletedAt;

    /**
     * Generate a UUID on new entity creation.
     */
    @PrePersist
    protected void generateId() {
        if (this.id == null) {
            this.id = UUID.randomUUID();
        }
        if (this.version == null) {
            this.version = 0L;
        }
    }

    /**
     * Check if entity is soft-deleted.
     */
    public boolean isDeleted() {
        return this.deletedAt != null;
    }
}

