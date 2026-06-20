-- V1__create_base_entities.sql
-- Creates BaseEntity foundation tables: reference_data_category and reference_data

CREATE TABLE reference_data_category (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    code VARCHAR(100) NOT NULL UNIQUE,
    label VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP
);

CREATE INDEX idx_rdc_code ON reference_data_category(code);
CREATE INDEX idx_rdc_deleted ON reference_data_category(deleted_at);

CREATE TABLE reference_data (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    category_id UUID NOT NULL,
    code VARCHAR(100) NOT NULL,
    label VARCHAR(500) NOT NULL,
    sort_order INTEGER NOT NULL,
    color_hint VARCHAR(50),
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES reference_data_category(id),
    UNIQUE (category_id, code)
);

CREATE INDEX idx_rd_category_code ON reference_data(category_id, code);
CREATE INDEX idx_rd_sort ON reference_data(category_id, sort_order);
CREATE INDEX idx_rd_deleted ON reference_data(deleted_at);

