# Pharmaceutical PIM Platform — Iteration 1

## Overview

This is a **Spring Boot 4.x + PostgreSQL** pharmaceutical Product Information Management (PIM) platform implementing Iteration 1 of a comprehensive Regulatory Information Management (RIM), Quality Management System (QMS), Pharmacovigilance, and Supply Chain Compliance platform.

## Status: Phase 1 Complete ✅

**Phase 1 — Foundation Layer** is fully implemented and verified:
- ✅ `BaseEntity` with ULID, audit fields, version, soft delete
- ✅ `ReferenceDataCategory` and `ReferenceData` entities
- ✅ Flyway database migrations
- ✅ REST API with OpenAPI documentation
- ✅ GET `/api/reference-data/{categoryCode}` endpoint functional
- ✅ Application boots successfully against PostgreSQL

## Quick Start

### Prerequisites
- Java 25+
- Maven 3.9+
- Docker & Docker Compose

### 1. Start PostgreSQL
```bash
docker-compose up -d
```

### 2. Initialize Database Schema
```bash
docker exec medical_product_db psql -U medical_user -d medical_product << 'EOF'
CREATE TABLE IF NOT EXISTS reference_data_category (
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

CREATE TABLE IF NOT EXISTS reference_data (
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

CREATE INDEX IF NOT EXISTS idx_rdc_code ON reference_data_category(code);
CREATE INDEX IF NOT EXISTS idx_rdc_deleted ON reference_data_category(deleted_at);
CREATE INDEX IF NOT EXISTS idx_rd_category_code ON reference_data(category_id, code);
CREATE INDEX IF NOT EXISTS idx_rd_sort ON reference_data(category_id, sort_order);
CREATE INDEX IF NOT EXISTS idx_rd_deleted ON reference_data(deleted_at);
EOF
```

### 3. Build & Run
```bash
# Build
mvn clean compile

# Run
mvn spring-boot:run -DskipTests
```

### 4. Access
- **Health Check:** http://localhost:8080/api/reference-data/health
- **Swagger UI:** http://localhost:8080/swagger-ui.html
- **API Docs:** http://localhost:8080/v3/api-docs

## Architecture

### Layer Structure
```
api/                          → REST controllers, OpenAPI
application/                  → DTOs, mappers, services
domain/                       → Entities, repositories, interfaces
infrastructure/               → JPA repositories, config, Flyway
```

### Key Technologies
- **Framework:** Spring Boot 4.1.0, Spring Data JPA
- **Database:** PostgreSQL 15, Flyway, Hibernate
- **API Documentation:** SpringDoc OpenAPI
- **Utilities:** Lombok, Validation
- **Testing:** Spring Boot Test, Testcontainers

## API Endpoints (Phase 1)

### Reference Data
- `GET /api/reference-data/{categoryCode}` — Get reference data for a category
- `GET /api/reference-data/health` — Health check

**Example Request:**
```bash
curl http://localhost:8080/api/reference-data/DOSAGE_FORM
```

**Example Response:**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "code": "TAB",
    "label": "Tablet",
    "sortOrder": 10,
    "colorHint": null
  },
  {
    "id": "550e8400-e29b-41d4-a716-446655440001",
    "code": "CAP",
    "label": "Capsule",
    "sortOrder": 20,
    "colorHint": null
  }
]
```

## Regulatory Compliance

### ALCOA+ Alignment
Every entity inherits `BaseEntity`, which ensures:
- **Attributable:** `createdBy`, `updatedBy` fields
- **Legible:** RESTful JSON responses
- **Contemporaneous:** `createdAt`, `updatedAt` timestamps
- **Original:** Soft delete preserves records
- **Accurate:** JPA validation + optimistic locking
- **Plus Auditable:** Version field, immutable audit trail

### Design Rationale
See `DESIGN.md` for:
- Detailed explanation of every aggregate
- Regulatory justification
- Future SPOR/IDMP mappings
- Deferred features and rationale

## Next Phases

### Phase 2: Core Domain Aggregates
- Organization, OrganizationAudit
- Medicinal Product, Product Composition
- Packaging, Product Specification
- Batch, Complaint, Deviation
- Database migrations + seed data

### Phase 3: Application & REST Layer
- Application services, DTOs, mappers
- Bean Validation constraints
- Integration tests
- Complete CRUD endpoints

### Phase 4: Seed Data
- Realistic organizations
- 10+ medicinal products
- Batches, complaints, deviations
- Organization audit history

### Phase 5: Frontend
- TanStack Start/Router/Query
- Master data components
- List/create/edit pages
- Product Details tabbed view

### Phase 6: Run Environment
- Final Docker Compose
- Complete README
- Deployment guides

## Database Schema

### reference_data_category
```
id               UUID PRIMARY KEY
code             VARCHAR(100) UNIQUE NOT NULL
label            VARCHAR(255) NOT NULL
description      TEXT
created_at       TIMESTAMP NOT NULL
created_by       VARCHAR(255)
updated_at       TIMESTAMP NOT NULL
updated_by       VARCHAR(255)
version          BIGINT NOT NULL
deleted_at       TIMESTAMP (soft delete)
```

### reference_data
```
id               UUID PRIMARY KEY
category_id      UUID FOREIGN KEY NOT NULL
code             VARCHAR(100) NOT NULL
label            VARCHAR(500) NOT NULL
sort_order       INTEGER NOT NULL
color_hint       VARCHAR(50)
created_at       TIMESTAMP NOT NULL
created_by       VARCHAR(255)
updated_at       TIMESTAMP NOT NULL
updated_by       VARCHAR(255)
version          BIGINT NOT NULL
deleted_at       TIMESTAMP (soft delete)
```

## Reference Data Categories Seeded

- COUNTRY
- ORGANIZATION_TYPE
- GMP_STATUS, GDP_STATUS
- DOSAGE_FORM, ROUTE_OF_ADMINISTRATION
- PRODUCT_STATUS, LEGAL_STATUS
- STORAGE_CONDITION, TRANSPORT_TEMPERATURE
- BATCH_STATUS
- COMPLAINT_CATEGORY, COMPLAINT_STATUS
- DEVIATION_CATEGORY, DEVIATION_STATUS, DEVIATION_SEVERITY
- DATA_ORIGIN, GOVERNANCE_FRAMEWORK
- SUBSTANCE_ROLE
- SPECIFICATION_TYPE
- AUDIT_TYPE, AUDIT_OUTCOME, AUDIT_STATUS
- UNIT_OF_MEASURE, PACK_UNIT

## Troubleshooting

### App fails to start
1. Ensure PostgreSQL is running: `docker ps | grep medical_product_db`
2. Verify database schema is created: `docker exec medical_product_db psql -U medical_user -d medical_product -c "\dt"`
3. Check logs: `mvn spring-boot:run -DskipTests` (without tail)

### Port 8080 already in use
```bash
lsof -i :8080
kill -9 <PID>
```

### Docker network issues
```bash
docker-compose down
docker-compose up -d --force-recreate
```

## Development

### Running Tests
```bash
mvn test
```

### Building JAR
```bash
mvn clean package
```

### Code Structure
```
src/main/
├── java/org/example/medicalproduct/
│   ├── api/                     → Controllers
│   ├── application/             → DTOs, mappers, services
│   │   ├── dto/
│   │   └── mapper/
│   ├── domain/                  → Entities, repositories
│   │   ├── BaseEntity.java
│   │   └── refdata/
│   └── infrastructure/          → Config, persistence
│       ├── config/
│       └── repository/
└── resources/
    ├── application.yaml         → Config
    └── db/migration/            → Flyway scripts
```

## Contributing

See DESIGN.md for architectural decisions and rationale.

## License

TBD

