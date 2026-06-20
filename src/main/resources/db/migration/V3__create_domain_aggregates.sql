-- V3__create_domain_aggregates.sql
-- Creates all core domain entities: Organization, MedicinalProduct, Packaging, Batch, Complaint, Deviation

-- Organization table
CREATE TABLE IF NOT EXISTS organization (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    organization_code VARCHAR(50) NOT NULL UNIQUE,
    legal_name VARCHAR(500) NOT NULL,
    short_name VARCHAR(255),
    country_id UUID,
    organization_type_id UUID NOT NULL,
    gmp_status_id UUID,
    gdp_status_id UUID,
    address TEXT,
    contact_email VARCHAR(255),
    contact_phone VARCHAR(20),
    parent_organization_id UUID,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (country_id) REFERENCES reference_data(id),
    FOREIGN KEY (organization_type_id) REFERENCES reference_data(id),
    FOREIGN KEY (gmp_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (gdp_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (parent_organization_id) REFERENCES organization(id)
);

CREATE INDEX IF NOT EXISTS idx_org_code ON organization(organization_code);
CREATE INDEX IF NOT EXISTS idx_org_country ON organization(country_id);
CREATE INDEX IF NOT EXISTS idx_org_type ON organization(organization_type_id);
CREATE INDEX IF NOT EXISTS idx_org_deleted ON organization(deleted_at);

-- OrganizationAudit table (immutable audit trail)
CREATE TABLE IF NOT EXISTS organization_audit (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    organization_id UUID NOT NULL,
    audit_type_id UUID NOT NULL,
    audit_date DATE NOT NULL,
    auditor_name VARCHAR(255),
    auditing_body VARCHAR(500),
    outcome_id UUID,
    findings_summary TEXT,
    certificate_number VARCHAR(100),
    certificate_issue_date DATE,
    certificate_expiry_date DATE,
    next_audit_due_date DATE,
    status_id UUID,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (organization_id) REFERENCES organization(id),
    FOREIGN KEY (audit_type_id) REFERENCES reference_data(id),
    FOREIGN KEY (outcome_id) REFERENCES reference_data(id),
    FOREIGN KEY (status_id) REFERENCES reference_data(id)
);

CREATE INDEX IF NOT EXISTS idx_audit_org_id ON organization_audit(organization_id);
CREATE INDEX IF NOT EXISTS idx_audit_next_due ON organization_audit(organization_id, next_audit_due_date);
CREATE INDEX IF NOT EXISTS idx_audit_deleted ON organization_audit(deleted_at);

-- Medicinal Product table
CREATE TABLE IF NOT EXISTS medicinal_product (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    product_code VARCHAR(50) NOT NULL UNIQUE,
    medicinal_product_name VARCHAR(1000) NOT NULL,
    invented_name VARCHAR(500),
    description TEXT,
    dosage_form_id UUID,
    route_of_administration_id UUID,
    strength_presentation VARCHAR(255),
    pharmaceutical_form VARCHAR(500),
    legal_status_id UUID,
    product_status_id UUID,
    country_of_compliance_id UUID,
    storage_condition_id UUID,
    transport_temperature_id UUID,
    data_origin_id UUID,
    governance_framework_id UUID,
    mah_organization_id UUID NOT NULL,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (dosage_form_id) REFERENCES reference_data(id),
    FOREIGN KEY (route_of_administration_id) REFERENCES reference_data(id),
    FOREIGN KEY (legal_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (product_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (country_of_compliance_id) REFERENCES reference_data(id),
    FOREIGN KEY (storage_condition_id) REFERENCES reference_data(id),
    FOREIGN KEY (transport_temperature_id) REFERENCES reference_data(id),
    FOREIGN KEY (data_origin_id) REFERENCES reference_data(id),
    FOREIGN KEY (governance_framework_id) REFERENCES reference_data(id),
    FOREIGN KEY (mah_organization_id) REFERENCES organization(id)
);

CREATE INDEX IF NOT EXISTS idx_mp_code ON medicinal_product(product_code);
CREATE INDEX IF NOT EXISTS idx_mp_mah ON medicinal_product(mah_organization_id);
CREATE INDEX IF NOT EXISTS idx_mp_status ON medicinal_product(product_status_id);
CREATE INDEX IF NOT EXISTS idx_mp_deleted ON medicinal_product(deleted_at);

-- Product Composition table
CREATE TABLE IF NOT EXISTS product_composition (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    medicinal_product_id UUID NOT NULL,
    substance_name VARCHAR(500) NOT NULL,
    substance_role_id UUID,
    quantity DECIMAL(18, 6),
    unit_id UUID,
    strength_expression VARCHAR(500),
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (medicinal_product_id) REFERENCES medicinal_product(id),
    FOREIGN KEY (substance_role_id) REFERENCES reference_data(id),
    FOREIGN KEY (unit_id) REFERENCES reference_data(id)
);

CREATE INDEX IF NOT EXISTS idx_pc_product ON product_composition(medicinal_product_id);
CREATE INDEX IF NOT EXISTS idx_pc_deleted ON product_composition(deleted_at);

-- Packaging table
CREATE TABLE IF NOT EXISTS packaging (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    medicinal_product_id UUID NOT NULL,
    packaging_code VARCHAR(50) NOT NULL UNIQUE,
    packaging_version VARCHAR(50),
    packaging_description TEXT,
    pack_size DECIMAL(10, 2),
    pack_unit_id UUID,
    market_country_id UUID,
    shelf_life_months INTEGER,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (medicinal_product_id) REFERENCES medicinal_product(id),
    FOREIGN KEY (pack_unit_id) REFERENCES reference_data(id),
    FOREIGN KEY (market_country_id) REFERENCES reference_data(id)
);

CREATE INDEX IF NOT EXISTS idx_pkg_product ON packaging(medicinal_product_id);
CREATE INDEX IF NOT EXISTS idx_pkg_code ON packaging(packaging_code);
CREATE INDEX IF NOT EXISTS idx_pkg_deleted ON packaging(deleted_at);

-- Product Specification table
CREATE TABLE IF NOT EXISTS product_specification (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    medicinal_product_id UUID NOT NULL,
    specification_type_id UUID,
    specification_number VARCHAR(100) NOT NULL UNIQUE,
    specification_version VARCHAR(50),
    effective_date DATE,
    description TEXT,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (medicinal_product_id) REFERENCES medicinal_product(id),
    FOREIGN KEY (specification_type_id) REFERENCES reference_data(id)
);

CREATE INDEX IF NOT EXISTS idx_ps_product ON product_specification(medicinal_product_id);
CREATE INDEX IF NOT EXISTS idx_ps_number ON product_specification(specification_number);
CREATE INDEX IF NOT EXISTS idx_ps_deleted ON product_specification(deleted_at);

-- Batch table
CREATE TABLE IF NOT EXISTS batch (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    medicinal_product_id UUID NOT NULL,
    batch_number VARCHAR(50) NOT NULL UNIQUE,
    manufacturing_date DATE,
    release_date DATE,
    expiry_date DATE,
    quantity_produced DECIMAL(18, 2),
    quantity_released DECIMAL(18, 2),
    batch_status_id UUID,
    manufacturing_site_id UUID,
    release_site_id UUID,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (medicinal_product_id) REFERENCES medicinal_product(id),
    FOREIGN KEY (batch_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (manufacturing_site_id) REFERENCES organization(id),
    FOREIGN KEY (release_site_id) REFERENCES organization(id)
);

CREATE INDEX IF NOT EXISTS idx_batch_product ON batch(medicinal_product_id);
CREATE INDEX IF NOT EXISTS idx_batch_number ON batch(batch_number);
CREATE INDEX IF NOT EXISTS idx_batch_expiry ON batch(expiry_date);
CREATE INDEX IF NOT EXISTS idx_batch_deleted ON batch(deleted_at);

-- Complaint table
CREATE TABLE IF NOT EXISTS complaint (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    complaint_number VARCHAR(100) NOT NULL UNIQUE,
    complaint_date DATE NOT NULL,
    complaint_category_id UUID,
    complaint_status_id UUID,
    country_id UUID,
    description TEXT,
    medicinal_product_id UUID NOT NULL,
    batch_id UUID,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (complaint_category_id) REFERENCES reference_data(id),
    FOREIGN KEY (complaint_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (country_id) REFERENCES reference_data(id),
    FOREIGN KEY (medicinal_product_id) REFERENCES medicinal_product(id),
    FOREIGN KEY (batch_id) REFERENCES batch(id)
);

CREATE INDEX IF NOT EXISTS idx_cmpln_product ON complaint(medicinal_product_id);
CREATE INDEX IF NOT EXISTS idx_cmpln_number ON complaint(complaint_number);
CREATE INDEX IF NOT EXISTS idx_cmpln_date ON complaint(complaint_date);
CREATE INDEX IF NOT EXISTS idx_cmpln_deleted ON complaint(deleted_at);

-- Deviation table
CREATE TABLE IF NOT EXISTS deviation (
    id UUID PRIMARY KEY NOT NULL DEFAULT gen_random_uuid(),
    deviation_number VARCHAR(100) NOT NULL UNIQUE,
    deviation_date DATE NOT NULL,
    deviation_category_id UUID,
    deviation_status_id UUID,
    severity_id UUID,
    description TEXT,
    medicinal_product_id UUID NOT NULL,
    batch_id UUID,
    created_at TIMESTAMP NOT NULL,
    created_by VARCHAR(255),
    updated_at TIMESTAMP NOT NULL,
    updated_by VARCHAR(255),
    version BIGINT NOT NULL,
    deleted_at TIMESTAMP,
    FOREIGN KEY (deviation_category_id) REFERENCES reference_data(id),
    FOREIGN KEY (deviation_status_id) REFERENCES reference_data(id),
    FOREIGN KEY (severity_id) REFERENCES reference_data(id),
    FOREIGN KEY (medicinal_product_id) REFERENCES medicinal_product(id),
    FOREIGN KEY (batch_id) REFERENCES batch(id)
);

CREATE INDEX IF NOT EXISTS idx_dev_product ON deviation(medicinal_product_id);
CREATE INDEX IF NOT EXISTS idx_dev_number ON deviation(deviation_number);
CREATE INDEX IF NOT EXISTS idx_dev_date ON deviation(deviation_date);
CREATE INDEX IF NOT EXISTS idx_dev_deleted ON deviation(deleted_at);

