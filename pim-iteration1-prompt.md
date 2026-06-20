# Pharmaceutical PIM Platform — Iteration 1 Build Prompt

## Role

You are a Principal Pharmaceutical Enterprise Architect, IDMP/SPOR specialist, GMP/GDP quality systems expert, and Senior Spring Boot Architect.

## Mission

Design and implement **Iteration 1** of a pharmaceutical Product Information Management (PIM) platform that will eventually evolve into a complete Regulatory Information Management (RIM), Quality Management (QMS), Pharmacovigilance, and Supply Chain Compliance platform.

There is **no existing codebase** — you are building from scratch. That includes the foundational layer (BaseEntity, ReferenceData, audit, soft delete, optimistic locking) as part of this iteration, not as something assumed to already exist.

The implementation must remain simple enough to run today, but the domain model must already reflect pharmaceutical reality rather than generic product management.

## Regulatory & Quality Framework

Design every decision with these in mind, even where Iteration 1 doesn't fully implement them:

- ISO IDMP
- EMA SPOR (RMS, OMS, PMS)
- Swissmedic expectations
- GMP / GDP
- ICH Q7, Q8, Q9, Q10, Q12
- ALCOA+
- GxP / Annex 11
- Data Integrity principles

## Technology Stack

**Backend:** Java 25, Spring Boot 4.x, Maven, PostgreSQL, Flyway, Spring Data JPA, Lombok, OpenAPI

**Frontend:** TanStack Start, TanStack Router, TanStack Query, TanStack Form, Zod, MUI, TypeScript

**Architecture:** Hexagonal-lite — `domain/`, `application/`, `infrastructure/`, `api/`

## Mandatory Architecture Rules

- No business enums — all controlled vocabularies use `ReferenceData`
- No hard deletes — soft delete only
- Every aggregate extends `BaseEntity` (ULID identifier, audit fields, soft delete, optimistic locking)
- Design for future SPOR compatibility
- Design for future IDMP compatibility
- Keep implementation pragmatic; build a fully working vertical slice, not placeholders

---

## EXECUTION MODEL FOR THE CODING AGENT

Do not attempt to generate the entire system in one pass. Work through the phases below in order. **After each phase, verify it actually builds/runs before moving on** (`mvn clean verify`, app boots, migration applies, endpoint responds, frontend builds). Fix failures before proceeding — don't carry broken state into the next phase.

### Phase 0 — Design Document
Produce a `DESIGN.md` file in the repo root (not just chat output) containing:
1. Why each aggregate exists (pharma/regulatory justification)
2. Why each field exists
3. Future mapping for each aggregate to: SPOR RMS, SPOR OMS, SPOR PMS, IDMP MPD, IDMP SMS
4. Tradeoffs made between simplicity and future compliance
5. Data/features explicitly deferred to future iterations, and why

This file is the persistent contract for the rest of the build — refer back to it in later phases instead of re-deriving rationale.

### Phase 1 — Foundation Layer
- `BaseEntity`: ULID id, `createdAt`/`createdBy`, `updatedAt`/`updatedBy`, `version` (optimistic locking), `deletedAt`/soft-delete flag
- `ReferenceDataCategory` + `ReferenceData` entities, repository, and a generic lookup REST endpoint
- Flyway baseline migration + a seed mechanism (idempotent — safe to restart)
- **Gate:** app boots; `GET /api/reference-data/{categoryCode}` returns seeded values.

### Phase 2 — Core Domain Aggregates (Backend)
Entities, JPA mappings, and repositories for: Organization, OrganizationAudit, Medicinal Product, Product Composition, Packaging, Product Specification, Batch, Complaint, Deviation (see Domain Requirements below).
- **Gate:** all Flyway migrations apply cleanly on a fresh DB; context loads with an integration smoke test.

### Phase 3 — Application & REST Layer
Application services, DTOs, mappers, Bean Validation, REST controllers, OpenAPI documentation.
- **Gate:** Swagger UI reachable; every CRUD endpoint exercised at least once (integration test or documented curl examples) against a running Postgres.

### Phase 4 — Seed Data
Realistic organizations, 10+ medicinal products with composition/packaging/batches/complaints/deviations, and organization audit history.
- **Gate:** seed data loads idempotently on startup; re-running doesn't duplicate rows.

### Phase 5 — Frontend
App shell, routing, reference-data hooks, the two shared selection components (see Master Data section), list/create/edit pages, Product Details master-detail page.
- **Gate:** frontend builds; pages render against the running backend; every controlled-vocabulary and relationship field is a dropdown/autocomplete, not free text.

### Phase 6 — Run Environment
`docker-compose.yml` for PostgreSQL (and optionally backend/frontend), README with exact run steps.

---

## DOMAIN REQUIREMENTS

### 1. Organization
Represents: MAH, Manufacturer, API Manufacturer, Contract Manufacturer, Packaging Site, Testing Laboratory, Distributor, Transport Company, Supplier, Subcontractor.

**Fields:** organizationCode, legalName, shortName, country (RefData), organizationType (RefData), gmpStatus (RefData), gdpStatus (RefData), address, contactEmail, contactPhone.

**Relationships:** parent organization, subcontractor relationships, contractor relationships.

`gmpStatus`/`gdpStatus` are denormalized "current state at a glance" fields, recalculated whenever a new `OrganizationAudit` is recorded. They are not the source of truth for compliance history — `OrganizationAudit` is.

Future-ready for OMS/SPOR integration.

### 1b. Organization Audit (NEW)
Captures GMP/GDP audit and qualification history. One-to-many from Organization — never overwrite, always append.

**Fields:**
- organization (FK)
- auditType (RefData: e.g. GMP Self-Inspection, GMP Authority Inspection, GDP Audit, Vendor Qualification Audit, Supplier Audit)
- auditDate
- auditorName
- auditingBody (free text for Iteration 1 — future-ready to become an Organization reference)
- outcome (RefData: Compliant, Compliant with Observations, Non-Compliant, Critical Findings)
- findingsSummary
- certificateNumber
- certificateIssueDate
- certificateExpiryDate
- nextAuditDueDate
- status (RefData: Scheduled, Completed, Overdue)

Index `nextAuditDueDate` to support an "audits due soon / overdue" view later.

### 2. Medicinal Product
**Fields:** productCode, medicinalProductName, inventedName, description, dosageForm (RefData), routeOfAdministration (RefData), strengthPresentation, pharmaceuticalForm, legalStatus (RefData), productStatus (RefData), countryOfCompliance (RefData), storageCondition (RefData), transportTemperatureRequirement (RefData), dataOrigin (RefData), governanceFramework (RefData).

**Relationships:** MAH organization, manufacturing organizations, API manufacturers, packaging organizations.

Future-ready for MPD and PMS.

### 3. Product Composition
**Fields:** medicinalProduct (FK), substanceName (text — no Substance master data yet), substanceRole (RefData: Active/Excipient), quantity, unit (RefData), strengthExpression.

Future-ready for SMS integration.

### 4. Packaging
**Fields:** medicinalProduct (FK), packagingCode, packagingVersion, packagingDescription, packSize, packUnit (RefData), marketCountry (RefData), shelfLifeMonths.

Future-ready for Packaged Medicinal Product.

### 5. Product Specification
**Fields:** medicinalProduct (FK), specificationType (RefData), specificationNumber, specificationVersion, effectiveDate, description.

Examples: Product specification, Packaging specification, Transport specification, Release specification.

### 6. Batch
**Fields:** medicinalProduct (FK), batchNumber, manufacturingDate, releaseDate, expiryDate, quantityProduced, quantityReleased, batchStatus (RefData), manufacturingSite (Organization FK), releaseSite (Organization FK).

Support future batch genealogy (parent/child batch links — not implemented yet, note in DESIGN.md).

### 7. Complaint
**Fields:** complaintNumber, complaintDate, complaintCategory (RefData), complaintStatus (RefData), country (RefData), description.

**Relationships:** medicinal product (FK), optional batch (FK).

### 8. Deviation
**Fields:** deviationNumber, deviationDate, deviationCategory (RefData), deviationStatus (RefData), severity (RefData), description.

**Relationships:** medicinal product (FK), optional batch (FK).

Future-ready for CAPA linkage.

---

## MASTER DATA & REFERENTIAL INTEGRITY (cross-cutting — applies everywhere)

This is a hard requirement, not a suggestion: **no controlled field and no relationship field may be free text or a raw ID input in the UI.**

**Backend contract:**
- `GET /api/reference-data/{categoryCode}` → `[{id, code, label, sortOrder}]` for every RefData category.
- Every aggregate's list endpoint supports `?search=&page=&size=` returning a minimal projection (`{id, code/number, displayLabel}`) suitable for autocomplete — e.g. `GET /api/organizations?search=...`, `GET /api/medicinal-products?search=...`, `GET /api/batches?search=&medicinalProductId=`.

**Frontend contract — two shared components, reused everywhere:**
- `<ReferenceDataSelect categoryCode="..." />` — MUI Autocomplete/Select, backed by a shared `useReferenceData(categoryCode)` TanStack Query hook with a **long `staleTime`** (reference data changes rarely; avoid refetching it per form).
- `<EntityAutocomplete resource="..." labelField="..." filters={...} />` — debounced search-as-you-type against the resource's list endpoint, used for every foreign key (e.g. Batch → Medicinal Product, Complaint → Batch, Batch → manufacturing/release Organization).

Building these two components once in Phase 5 and reusing them across every form is what makes "select complaint category here, reuse it there" actually true — it's a frontend pattern, not just a backend modeling rule.

---

## FRONTEND ARCHITECTURE SUGGESTIONS

- **Type generation from OpenAPI** (e.g. `openapi-typescript` or `orval`) so the frontend client and Zod-compatible types are generated from the backend's live OpenAPI spec — keeps frontend and backend from drifting as the agent iterates.
- **TanStack Query cache strategy:** long `staleTime` for reference data; normal staleTime + mutation-triggered invalidation for transactional entities.
- **TanStack Form + Zod resolvers** mirroring backend Bean Validation constraints, so client and server reject the same invalid input.
- **MUI DataGrid** (server-side pagination/sort/filter) for all list pages — Organizations, Medicinal Products, Batches, Complaints, Deviations.
- **Status/severity as colored MUI Chips.** Add an optional `colorHint` attribute to seeded `ReferenceData` rows (e.g. Deviation Severity, Batch Status) so the UI can color-code without hardcoding logic per value.
- **Product Details as tabbed master-detail**, not one long page: Overview / Composition / Packaging / Specifications / Batches / Complaints / Deviations / Organizations.
- **"Record Information" panel** on every detail/edit view, read-only, sourced from `BaseEntity`: created/updated by + at, version. Cheap, direct ALCOA+ visibility.
- **Organization Detail → Audit History tab**: timeline of `OrganizationAudit` records, with a visual flag (chip/badge) when `nextAuditDueDate` is overdue or due within 30 days.
- Out of scope for Iteration 1, flag for later: global cross-entity search.

---

## REFERENCE DATA TO SEED

Country · Organization Type · Product Status (Draft/Active/Suspended/Retired) · Dosage Form · Route Of Administration · Legal Status · Storage Condition · Transport Temperature · Batch Status · Complaint Category · Complaint Status · Deviation Category · Deviation Status · Deviation Severity · Data Origin · Governance Framework · Substance Role (Active/Excipient) · Specification Type · **Organization Audit Type** · **Organization Audit Outcome** · **Organization Audit Status**

---

## IMPLEMENTATION SCOPE

CRUD APIs for: Organizations, Organization Audits, Medicinal Products, Product Composition, Packaging, Product Specifications, Batches, Complaints, Deviations, Reference Data Lookup.

Frontend pages: Dashboard · Organization List/Create/Edit (+ Audit History tab) · Medicinal Product List/Create/Edit · Product Details (tabbed master-detail) · Batch List/Create/Edit · Complaint List/Create/Edit · Deviation List/Create/Edit · Reference Data Lookup.

---

## SEED DATA

**Organizations:** MAH, API manufacturer, finished product manufacturer, packaging site, transport company — each with at least one `OrganizationAudit` record (mix of compliant/with-observations outcomes, at least one with an upcoming due date).

**Medicinal Products:** at least 10 realistic pharmaceutical products, each with composition, packaging, batch examples, complaints, and deviations.

---

## DELIVERABLES

- `DESIGN.md` (Phase 0 output)
- Complete source code (no placeholders, compiles and runs)
- Package structure
- Flyway scripts
- REST endpoints + OpenAPI spec
- DTOs
- React/TanStack frontend
- `docker-compose.yml` for PostgreSQL
- Seed data

Prioritize pharmaceutical domain correctness over generic CRUD design, while keeping Iteration 1 small enough to actually finish and run.
