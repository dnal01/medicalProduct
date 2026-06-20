-- V2__seed_reference_data.sql
-- Idempotent seed data for all reference data categories and values

-- INSERT COUNTRY category and values
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'COUNTRY', 'Country', 'ISO 3166-1 alpha-2 country codes', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('CH', 'Switzerland', 10, NULL),
        ('DE', 'Germany', 20, NULL),
        ('FR', 'France', 30, NULL),
        ('IT', 'Italy', 40, NULL),
        ('GB', 'United Kingdom', 50, NULL),
        ('NL', 'Netherlands', 60, NULL),
        ('BE', 'Belgium', 70, NULL),
        ('AT', 'Austria', 80, NULL),
        ('SE', 'Sweden', 90, NULL),
        ('NO', 'Norway', 100, NULL),
        ('US', 'United States', 110, NULL),
        ('CA', 'Canada', 120, NULL),
        ('AU', 'Australia', 130, NULL),
        ('JP', 'Japan', 140, NULL),
        ('CN', 'China', 150, NULL)
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'COUNTRY'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- INSERT ORGANIZATION_TYPE
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'ORGANIZATION_TYPE', 'Organization Type', 'Types of pharmaceutical organizations', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('MAH', 'Marketing Authorization Holder', 10),
        ('API_MFG', 'API Manufacturer', 20),
        ('FPP_MFG', 'Finished Product Manufacturer', 30),
        ('PACKAGING_SITE', 'Packaging Site', 40),
        ('LAB', 'Testing Laboratory', 50),
        ('DISTRIBUTOR', 'Distributor', 60),
        ('TRANSPORT', 'Transport Company', 70),
        ('SUPPLIER', 'Supplier', 80),
        ('CONTRACT_MFG', 'Contract Manufacturer', 90),
        ('SUBCONTRACTOR', 'Subcontractor', 100)
) AS data(code, label, sort_order)
WHERE rdc.code = 'ORGANIZATION_TYPE'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- GMP_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'GMP_STATUS', 'GMP Status', 'Good Manufacturing Practice compliance status', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('CERTIFIED', 'Certified', 10, 'success'),
        ('PENDING', 'Pending', 20, 'warning'),
        ('SUSPENDED', 'Suspended', 30, 'error'),
        ('REVOKED', 'Revoked', 40, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'GMP_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- GDP_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'GDP_STATUS', 'GDP Status', 'Good Distribution Practice compliance status', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('CERTIFIED', 'Certified', 10, 'success'),
        ('PENDING', 'Pending', 20, 'warning'),
        ('SUSPENDED', 'Suspended', 30, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'GDP_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- DOSAGE_FORM
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'DOSAGE_FORM', 'Dosage Form', 'Pharmaceutical dosage forms', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('TAB', 'Tablet', 10),
        ('CAP', 'Capsule', 20),
        ('INJ', 'Injection', 30),
        ('CREAM', 'Cream', 40),
        ('OINT', 'Ointment', 50),
        ('SUSP', 'Suspension', 60),
        ('SOL', 'Solution', 70),
        ('AERO', 'Aerosol', 80),
        ('PATCH', 'Transdermal Patch', 90),
        ('POWDER', 'Powder', 100)
) AS data(code, label, sort_order)
WHERE rdc.code = 'DOSAGE_FORM'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- ROUTE_OF_ADMINISTRATION
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'ROUTE_OF_ADMINISTRATION', 'Route of Administration', 'Routes for drug administration', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('ORAL', 'Oral', 10),
        ('IV', 'Intravenous', 20),
        ('IM', 'Intramuscular', 30),
        ('SC', 'Subcutaneous', 40),
        ('TRANSDERMAL', 'Transdermal', 50),
        ('INHAL', 'Inhalation', 60),
        ('TOPICAL', 'Topical', 70),
        ('RECTAL', 'Rectal', 80),
        ('VAGINAL', 'Vaginal', 90),
        ('OCULAR', 'Ocular', 100)
) AS data(code, label, sort_order)
WHERE rdc.code = 'ROUTE_OF_ADMINISTRATION'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- PRODUCT_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'PRODUCT_STATUS', 'Product Status', 'Medicinal product lifecycle status', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('DRAFT', 'Draft', 10, 'default'),
        ('ACTIVE', 'Active', 20, 'success'),
        ('SUSPENDED', 'Suspended', 30, 'warning'),
        ('RETIRED', 'Retired', 40, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'PRODUCT_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- LEGAL_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'LEGAL_STATUS', 'Legal Status', 'Authorization/legal status of products', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('AUTHORIZED', 'Authorized', 10, 'success'),
        ('SUSPENDED', 'Suspended', 20, 'warning'),
        ('WITHDRAWN', 'Withdrawn', 30, 'error'),
        ('INVESTIGATIONAL', 'Investigational', 40, 'default')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'LEGAL_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- STORAGE_CONDITION
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'STORAGE_CONDITION', 'Storage Condition', 'Storage temperature and condition requirements', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('ROOM_TEMP', 'Room Temperature', 10),
        ('COOL_PLACE', 'Cool Place (8-15°C)', 20),
        ('REFRIGERATED', 'Refrigerated (2-8°C)', 30),
        ('FROZEN', 'Frozen (-20°C)', 40),
        ('PROTECTED_FROM_LIGHT', 'Protected from Light', 50)
) AS data(code, label, sort_order)
WHERE rdc.code = 'STORAGE_CONDITION'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- TRANSPORT_TEMPERATURE
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'TRANSPORT_TEMPERATURE', 'Transport Temperature', 'Temperature requirements during transport', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('AMBIENT', 'Ambient (15-25°C)', 10),
        ('CONTROLLED', 'Controlled (15-25°C)', 20),
        ('COLD_CHAIN', 'Cold Chain (2-8°C)', 30),
        ('DEEP_FREEZE', 'Deep Freeze (-20°C)', 40)
) AS data(code, label, sort_order)
WHERE rdc.code = 'TRANSPORT_TEMPERATURE'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- BATCH_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'BATCH_STATUS', 'Batch Status', 'Status of manufacturing batches', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('IN_PRODUCTION', 'In Production', 10, 'default'),
        ('RELEASED', 'Released', 20, 'success'),
        ('ON_HOLD', 'On Hold', 30, 'warning'),
        ('RECALLED', 'Recalled', 40, 'error'),
        ('EXPIRED', 'Expired', 50, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'BATCH_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- COMPLAINT_CATEGORY
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'COMPLAINT_CATEGORY', 'Complaint Category', 'Types of product complaints', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('ADVERSE_EVENT', 'Adverse Event', 10),
        ('PRODUCT_DEFECT', 'Product Defect', 20),
        ('PACKAGING_DEFECT', 'Packaging Defect', 30),
        ('DOCUMENTATION_ERROR', 'Documentation Error', 40),
        ('COUNTERFEIT_SUSPICION', 'Counterfeit Suspicion', 50),
        ('TEMPERATURE_EXCURSION', 'Temperature Excursion', 60)
) AS data(code, label, sort_order)
WHERE rdc.code = 'COMPLAINT_CATEGORY'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- COMPLAINT_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'COMPLAINT_STATUS', 'Complaint Status', 'Status of complaint handling', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('RECEIVED', 'Received', 10, 'default'),
        ('UNDER_INVESTIGATION', 'Under Investigation', 20, 'warning'),
        ('CLOSED', 'Closed', 30, 'success'),
        ('ESCALATED', 'Escalated to Authorities', 40, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'COMPLAINT_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- DEVIATION_CATEGORY
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'DEVIATION_CATEGORY', 'Deviation Category', 'Types of quality deviations', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('OOS', 'Out of Specification', 10),
        ('ENVIRONMENTAL_EXCURSION', 'Environmental Excursion', 20),
        ('SOP_DEVIATION', 'SOP Deviation', 30),
        ('EQUIPMENT_FAILURE', 'Equipment Failure', 40),
        ('LABELING_ERROR', 'Labeling Error', 50),
        ('DOCUMENTATION_ERROR', 'Documentation Error', 60),
        ('TEMPERATURE_EXCURSION', 'Temperature Excursion', 70)
) AS data(code, label, sort_order)
WHERE rdc.code = 'DEVIATION_CATEGORY'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- DEVIATION_SEVERITY
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'DEVIATION_SEVERITY', 'Deviation Severity', 'Severity levels for deviations', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('MINOR', 'Minor', 10, 'default'),
        ('MAJOR', 'Major', 20, 'warning'),
        ('CRITICAL', 'Critical', 30, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'DEVIATION_SEVERITY'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- DEVIATION_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'DEVIATION_STATUS', 'Deviation Status', 'Status of deviation handling', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('REPORTED', 'Reported', 10, 'default'),
        ('UNDER_INVESTIGATION', 'Under Investigation', 20, 'warning'),
        ('RESOLVED', 'Resolved', 30, 'success'),
        ('CLOSED', 'Closed', 40, 'success'),
        ('ESCALATED', 'Escalated', 50, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'DEVIATION_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- DATA_ORIGIN
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'DATA_ORIGIN', 'Data Origin', 'Source of product data', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('EXTERNAL_DATA', 'External Data', 10),
        ('PROPRIETARY', 'Proprietary', 20),
        ('PUBLISHED_LITERATURE', 'Published Literature', 30)
) AS data(code, label, sort_order)
WHERE rdc.code = 'DATA_ORIGIN'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- GOVERNANCE_FRAMEWORK
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'GOVERNANCE_FRAMEWORK', 'Governance Framework', 'Regulatory governance framework', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('EMA', 'European Medicines Agency (EMA)', 10),
        ('SWISSMEDIC', 'Swiss Medicines Authority (Swissmedic)', 20),
        ('FDA', 'US Food and Drug Administration (FDA)', 30),
        ('TGA', 'Therapeutic Goods Administration (TGA)', 40),
        ('PMDA', 'Pharmaceuticals and Medical Devices Agency (PMDA)', 50),
        ('PROPRIETARY', 'Proprietary / Internal', 60)
) AS data(code, label, sort_order)
WHERE rdc.code = 'GOVERNANCE_FRAMEWORK'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- SUBSTANCE_ROLE
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'SUBSTANCE_ROLE', 'Substance Role', 'Role of substance in composition', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('ACTIVE', 'Active Pharmaceutical Ingredient', 10),
        ('EXCIPIENT', 'Excipient', 20)
) AS data(code, label, sort_order)
WHERE rdc.code = 'SUBSTANCE_ROLE'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- SPECIFICATION_TYPE
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'SPECIFICATION_TYPE', 'Specification Type', 'Types of product specifications', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('PRODUCT_SPEC', 'Product Specification', 10),
        ('PACKAGING_SPEC', 'Packaging Specification', 20),
        ('TRANSPORT_SPEC', 'Transport Specification', 30),
        ('RELEASE_SPEC', 'Release Specification', 40),
        ('STABILITY_SPEC', 'Stability Test Specification', 50)
) AS data(code, label, sort_order)
WHERE rdc.code = 'SPECIFICATION_TYPE'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- AUDIT_TYPE
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'AUDIT_TYPE', 'Audit Type', 'Types of GMP/GDP audits', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('GMP_SELF_INSPECTION', 'GMP Self-Inspection', 10),
        ('GMP_AUTHORITY_INSPECTION', 'GMP Authority Inspection', 20),
        ('GDP_AUDIT', 'GDP Audit', 30),
        ('VENDOR_QUALIFICATION', 'Vendor Qualification Audit', 40),
        ('SUPPLIER_AUDIT', 'Supplier Audit', 50)
) AS data(code, label, sort_order)
WHERE rdc.code = 'AUDIT_TYPE'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- AUDIT_OUTCOME
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'AUDIT_OUTCOME', 'Audit Outcome', 'Outcomes of GMP/GDP audits', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('COMPLIANT', 'Compliant', 10, 'success'),
        ('COMPLIANT_WITH_OBSERVATIONS', 'Compliant with Observations', 20, 'warning'),
        ('NON_COMPLIANT', 'Non-Compliant', 30, 'error'),
        ('CRITICAL_FINDINGS', 'Critical Findings', 40, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'AUDIT_OUTCOME'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- AUDIT_STATUS
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'AUDIT_STATUS', 'Audit Status', 'Status of scheduled/completed audits', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, data.color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('SCHEDULED', 'Scheduled', 10, 'default'),
        ('COMPLETED', 'Completed', 20, 'success'),
        ('OVERDUE', 'Overdue', 30, 'error')
) AS data(code, label, sort_order, color_hint)
WHERE rdc.code = 'AUDIT_STATUS'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- UNIT_OF_MEASURE
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'UNIT_OF_MEASURE', 'Unit of Measure', 'Units for substance quantities', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('MG', 'Milligram', 10),
        ('G', 'Gram', 20),
        ('ML', 'Milliliter', 30),
        ('L', 'Liter', 40),
        ('MCG', 'Microgram', 50),
        ('PERCENT', 'Percent', 60),
        ('IU', 'International Unit', 70),
        ('MEQ', 'Milliequivalent', 80)
) AS data(code, label, sort_order)
WHERE rdc.code = 'UNIT_OF_MEASURE'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);

-- PACK_UNIT
INSERT INTO reference_data_category (id, code, label, description, created_at, created_by, updated_at, updated_by, version, deleted_at)
VALUES (gen_random_uuid(), 'PACK_UNIT', 'Pack Unit', 'Units for packaging', NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL)
ON CONFLICT (code) DO NOTHING;

INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid(), rdc.id, data.code, data.label, data.sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM reference_data_category rdc,
LATERAL (
    VALUES
        ('TABLET', 'Tablet', 10),
        ('CAPSULE', 'Capsule', 20),
        ('ML', 'Milliliter', 30),
        ('VIAL', 'Vial', 40),
        ('SYRINGE', 'Syringe', 50),
        ('TUBE', 'Tube', 60),
        ('JAR', 'Jar', 70),
        ('PATCH', 'Patch', 80),
        ('BLISTER', 'Blister Pack', 90)
) AS data(code, label, sort_order)
WHERE rdc.code = 'PACK_UNIT'
AND NOT EXISTS (
    SELECT 1 FROM reference_data rd WHERE rd.category_id = rdc.id AND rd.code = data.code
);


-- COUNTRY codes (ISO 3166-1 alpha-2 selection)
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'CH', 'Switzerland', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'DE', 'Germany', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'FR', 'France', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'IT', 'Italy', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'GB', 'United Kingdom', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'NL', 'Netherlands', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'BE', 'Belgium', 70),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'AT', 'Austria', 80),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'SE', 'Sweden', 90),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'NO', 'Norway', 100),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'US', 'United States', 110),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'CA', 'Canada', 120),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'AU', 'Australia', 130),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'JP', 'Japan', 140),
        ('01ARZ3NDEKTSV4RRFFQ69G5FAV', 'CN', 'China', 150)
) AS countries(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'COUNTRY' AND rd.code = countries.code
);

-- ORGANIZATION_TYPE codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'MAH', 'Marketing Authorization Holder', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'API_MFG', 'API Manufacturer', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'FPP_MFG', 'Finished Product Manufacturer', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'PACKAGING_SITE', 'Packaging Site', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'LAB', 'Testing Laboratory', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'DISTRIBUTOR', 'Distributor', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'TRANSPORT', 'Transport Company', 70),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'SUPPLIER', 'Supplier', 80),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'CONTRACT_MFG', 'Contract Manufacturer', 90),
        ('01ARZ3NDEKTSV4RRFFQ69G5FBV', 'SUBCONTRACTOR', 'Subcontractor', 100)
) AS org_types(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'ORGANIZATION_TYPE' AND rd.code = org_types.code
);

-- GMP_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FCV', 'CERTIFIED', 'Certified', 10, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FCV', 'PENDING', 'Pending', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FCV', 'SUSPENDED', 'Suspended', 30, 'error'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FCV', 'REVOKED', 'Revoked', 40, 'error')
) AS gmp_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'GMP_STATUS' AND rd.code = gmp_status.code
);

-- GDP_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FDV', 'CERTIFIED', 'Certified', 10, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FDV', 'PENDING', 'Pending', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FDV', 'SUSPENDED', 'Suspended', 30, 'error')
) AS gdp_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'GDP_STATUS' AND rd.code = gdp_status.code
);

-- DOSAGE_FORM codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'TAB', 'Tablet', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'CAP', 'Capsule', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'INJ', 'Injection', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'CREAM', 'Cream', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'OINT', 'Ointment', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'SUSP', 'Suspension', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'SOL', 'Solution', 70),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'AERO', 'Aerosol', 80),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'PATCH', 'Transdermal Patch', 90),
        ('01ARZ3NDEKTSV4RRFFQ69G5FEV', 'POWDER', 'Powder', 100)
) AS dosage_forms(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'DOSAGE_FORM' AND rd.code = dosage_forms.code
);

-- ROUTE_OF_ADMINISTRATION codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'ORAL', 'Oral', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'IV', 'Intravenous', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'IM', 'Intramuscular', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'SC', 'Subcutaneous', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'TRANSDERMAL', 'Transdermal', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'INHAL', 'Inhalation', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'TOPICAL', 'Topical', 70),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'RECTAL', 'Rectal', 80),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'VAGINAL', 'Vaginal', 90),
        ('01ARZ3NDEKTSV4RRFFQ69G5FFV', 'OCULAR', 'Ocular', 100)
) AS routes(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'ROUTE_OF_ADMINISTRATION' AND rd.code = routes.code
);

-- PRODUCT_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FGV', 'DRAFT', 'Draft', 10, 'default'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FGV', 'ACTIVE', 'Active', 20, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FGV', 'SUSPENDED', 'Suspended', 30, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FGV', 'RETIRED', 'Retired', 40, 'error')
) AS prod_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'PRODUCT_STATUS' AND rd.code = prod_status.code
);

-- LEGAL_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FHV', 'AUTHORIZED', 'Authorized', 10, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FHV', 'SUSPENDED', 'Suspended', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FHV', 'WITHDRAWN', 'Withdrawn', 30, 'error'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FHV', 'INVESTIGATIONAL', 'Investigational', 40, 'default')
) AS legal_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'LEGAL_STATUS' AND rd.code = legal_status.code
);

-- STORAGE_CONDITION codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FIV', 'ROOM_TEMP', 'Room Temperature', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FIV', 'COOL_PLACE', 'Cool Place (8-15°C)', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FIV', 'REFRIGERATED', 'Refrigerated (2-8°C)', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FIV', 'FROZEN', 'Frozen (-20°C)', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FIV', 'PROTECTED_FROM_LIGHT', 'Protected from Light', 50)
) AS storage(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'STORAGE_CONDITION' AND rd.code = storage.code
);

-- TRANSPORT_TEMPERATURE codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FJV', 'AMBIENT', 'Ambient (15-25°C)', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FJV', 'CONTROLLED', 'Controlled (15-25°C)', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FJV', 'COLD_CHAIN', 'Cold Chain (2-8°C)', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FJV', 'DEEP_FREEZE', 'Deep Freeze (-20°C)', 40)
) AS transport_temp(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'TRANSPORT_TEMPERATURE' AND rd.code = transport_temp.code
);

-- BATCH_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FKV', 'IN_PRODUCTION', 'In Production', 10, 'default'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FKV', 'RELEASED', 'Released', 20, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FKV', 'ON_HOLD', 'On Hold', 30, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FKV', 'RECALLED', 'Recalled', 40, 'error'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FKV', 'EXPIRED', 'Expired', 50, 'error')
) AS batch_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'BATCH_STATUS' AND rd.code = batch_status.code
);

-- COMPLAINT_CATEGORY codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FLV', 'ADVERSE_EVENT', 'Adverse Event', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FLV', 'PRODUCT_DEFECT', 'Product Defect', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FLV', 'PACKAGING_DEFECT', 'Packaging Defect', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FLV', 'DOCUMENTATION_ERROR', 'Documentation Error', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FLV', 'COUNTERFEIT_SUSPICION', 'Counterfeit Suspicion', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FLV', 'TEMPERATURE_EXCURSION', 'Temperature Excursion', 60)
) AS complaint_cat(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'COMPLAINT_CATEGORY' AND rd.code = complaint_cat.code
);

-- COMPLAINT_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FMV', 'RECEIVED', 'Received', 10, 'default'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FMV', 'UNDER_INVESTIGATION', 'Under Investigation', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FMV', 'CLOSED', 'Closed', 30, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FMV', 'ESCALATED', 'Escalated to Authorities', 40, 'error')
) AS complaint_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'COMPLAINT_STATUS' AND rd.code = complaint_status.code
);

-- DEVIATION_CATEGORY codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'OOS', 'Out of Specification', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'ENVIRONMENTAL_EXCURSION', 'Environmental Excursion', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'SOP_DEVIATION', 'SOP Deviation', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'EQUIPMENT_FAILURE', 'Equipment Failure', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'LABELING_ERROR', 'Labeling Error', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'DOCUMENTATION_ERROR', 'Documentation Error', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FNV', 'TEMPERATURE_EXCURSION', 'Temperature Excursion', 70)
) AS deviation_cat(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'DEVIATION_CATEGORY' AND rd.code = deviation_cat.code
);

-- DEVIATION_SEVERITY codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FOV', 'MINOR', 'Minor', 10, 'default'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FOV', 'MAJOR', 'Major', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FOV', 'CRITICAL', 'Critical', 30, 'error')
) AS deviation_severity(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'DEVIATION_SEVERITY' AND rd.code = deviation_severity.code
);

-- DEVIATION_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FPV', 'REPORTED', 'Reported', 10, 'default'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FPV', 'UNDER_INVESTIGATION', 'Under Investigation', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FPV', 'RESOLVED', 'Resolved', 30, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FPV', 'CLOSED', 'Closed', 40, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FPV', 'ESCALATED', 'Escalated', 50, 'error')
) AS deviation_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'DEVIATION_STATUS' AND rd.code = deviation_status.code
);

-- DATA_ORIGIN codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FQV', 'EXTERNAL_DATA', 'External Data', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FQV', 'PROPRIETARY', 'Proprietary', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FQV', 'PUBLISHED_LITERATURE', 'Published Literature', 30)
) AS data_origin(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'DATA_ORIGIN' AND rd.code = data_origin.code
);

-- GOVERNANCE_FRAMEWORK codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FRV', 'EMA', 'European Medicines Agency (EMA)', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FRV', 'SWISSMEDIC', 'Swiss Medicines Authority (Swissmedic)', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FRV', 'FDA', 'US Food and Drug Administration (FDA)', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FRV', 'TGA', 'Therapeutic Goods Administration (TGA)', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FRV', 'PMDA', 'Pharmaceuticals and Medical Devices Agency (PMDA)', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FRV', 'PROPRIETARY', 'Proprietary / Internal', 60)
) AS governance(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'GOVERNANCE_FRAMEWORK' AND rd.code = governance.code
);

-- SUBSTANCE_ROLE codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FSV', 'ACTIVE', 'Active Pharmaceutical Ingredient', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FSV', 'EXCIPIENT', 'Excipient', 20)
) AS substance_role(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'SUBSTANCE_ROLE' AND rd.code = substance_role.code
);

-- SPECIFICATION_TYPE codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FTV', 'PRODUCT_SPEC', 'Product Specification', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FTV', 'PACKAGING_SPEC', 'Packaging Specification', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FTV', 'TRANSPORT_SPEC', 'Transport Specification', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FTV', 'RELEASE_SPEC', 'Release Specification', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FTV', 'STABILITY_SPEC', 'Stability Test Specification', 50)
) AS specification_type(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'SPECIFICATION_TYPE' AND rd.code = specification_type.code
);

-- AUDIT_TYPE codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FUV', 'GMP_SELF_INSPECTION', 'GMP Self-Inspection', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FUV', 'GMP_AUTHORITY_INSPECTION', 'GMP Authority Inspection', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FUV', 'GDP_AUDIT', 'GDP Audit', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FUV', 'VENDOR_QUALIFICATION', 'Vendor Qualification Audit', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FUV', 'SUPPLIER_AUDIT', 'Supplier Audit', 50)
) AS audit_type(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'AUDIT_TYPE' AND rd.code = audit_type.code
);

-- AUDIT_OUTCOME codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FVV', 'COMPLIANT', 'Compliant', 10, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FVV', 'COMPLIANT_WITH_OBSERVATIONS', 'Compliant with Observations', 20, 'warning'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FVV', 'NON_COMPLIANT', 'Non-Compliant', 30, 'error'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FVV', 'CRITICAL_FINDINGS', 'Critical Findings', 40, 'error')
) AS audit_outcome(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'AUDIT_OUTCOME' AND rd.code = audit_outcome.code
);

-- AUDIT_STATUS codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, color_hint, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FWV', 'SCHEDULED', 'Scheduled', 10, 'default'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FWV', 'COMPLETED', 'Completed', 20, 'success'),
        ('01ARZ3NDEKTSV4RRFFQ69G5FWV', 'OVERDUE', 'Overdue', 30, 'error')
) AS audit_status(cat_id, code, label, sort_order, color_hint)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'AUDIT_STATUS' AND rd.code = audit_status.code
);

-- UNIT_OF_MEASURE codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'MG', 'Milligram', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'G', 'Gram', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'ML', 'Milliliter', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'L', 'Liter', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'MCG', 'Microgram', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'PERCENT', 'Percent', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'IU', 'International Unit', 70),
        ('01ARZ3NDEKTSV4RRFFQ69G5FXV', 'MEQ', 'Milliequivalent', 80)
) AS unit_uom(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'UNIT_OF_MEASURE' AND rd.code = unit_uom.code
);

-- PACK_UNIT codes
INSERT INTO reference_data (id, category_id, code, label, sort_order, color_hint, created_at, created_by, updated_at, updated_by, version, deleted_at)
SELECT gen_random_uuid()::varchar, id, code, label, sort_order, NULL, NOW(), 'SYSTEM', NOW(), 'SYSTEM', 0, NULL
FROM (
    VALUES
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'TABLET', 'Tablet', 10),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'CAPSULE', 'Capsule', 20),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'ML', 'Milliliter', 30),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'VIAL', 'Vial', 40),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'SYRINGE', 'Syringe', 50),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'TUBE', 'Tube', 60),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'JAR', 'Jar', 70),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'PATCH', 'Patch', 80),
        ('01ARZ3NDEKTSV4RRFFQ69G5FYV', 'BLISTER', 'Blister Pack', 90)
) AS pack_unit(cat_id, code, label, sort_order)
WHERE NOT EXISTS (
    SELECT 1 FROM reference_data rd
    JOIN reference_data_category rdc ON rd.category_id = rdc.id
    WHERE rdc.code = 'PACK_UNIT' AND rd.code = pack_unit.code
);

