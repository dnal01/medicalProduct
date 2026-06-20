# Pharmaceutical PIM Platform — Design Document (Iteration 1)

## Executive Summary

This document captures the domain model and architectural decisions for **Iteration 1** of a pharmaceutical Product Information Management (PIM) platform. The design prioritizes regulatory correctness, auditability, and future evolution toward full RIM/QMS/Pharmacovigilance/Supply Chain compliance while remaining pragmatic enough to build and run today.

---

## I. Regulatory & Quality Context

All design decisions are informed by these frameworks (even where Iteration 1 doesn't fully implement them):

- **ISO IDMP** (Identification of Medicinal Products) — entity identification, product structure
- **EMA SPOR** (Substance and Product organisational Reference) — organization roles, audit relationships
- **Swissmedic expectations** — Swiss regulatory alignment for pilot deployment
- **GMP/GDP** (Good Manufacturing Practice / Good Distribution Practice) — organization qualification
- **ICH Q7, Q8, Q9, Q10, Q12** — process validation, design, risk management
- **ALCOA+** — data integrity: Attributable, Legible, Contemporaneous, Original, Accurate + Auditable, Compliant, Complete, Consistent, Enduring, Equipment suitable
- **GxP / Annex 11** — computerized system compliance
- **Data Integrity principles** — soft delete, audit trails, immutable sequences

---

## II. Aggregate Justification & Future Mapping

### 1. BaseEntity (Foundation)

**Why it exists:**
- ALCOA+ requires *Attributable* (who, when) and *Auditable* (timestamps, versions) data.
- Soft delete enables regulatory audit trail retention.
- Optimistic locking prevents concurrent modification during asynchronous external systems (e.g., batch release, complaint escalation).

**Fields:**
- `id` (ULID) — globally unique, sortable, comparable to UUID but deterministic on creation time
- `createdAt`, `createdBy` — contemporaneous, attributable
- `updatedAt`, `updatedBy` — tracks last known good state
- `version` (JPA @Version) — optimistic locking for concurrent updates
- `deletedAt` (nullable) — soft delete marker; never set to null once deleted

**Future Mappings:**
- SPOR: baseline for all RMS objects
- IDMP: inherited by all MPD/SMS domain objects
- Annex 11: audit-trail foundation

**Deferred:**
- Cryptographic signing, formal change control workflow (future QMS phase)
- Encrypted sensitive fields (future security hardening)

---

### 2. ReferenceDataCategory & ReferenceData

**Why it exists:**
- Pharmaceutical workflows use hundreds of controlled vocabularies (dosage forms, routes, status values, audit outcomes).
- Hard-coding enums breaks auditability and forbids runtime evolution (e.g., new routes approved by EMA).
- IDMP/SPOR mandate codelists; reference data is the backbone of terminology mapping.

**ReferenceDataCategory:**
- `code` (unique, e.g., "DOSAGE_FORM", "COMPLAINT_STATUS")
- `label` (e.g., "Dosage Form")
- `description`

**ReferenceData:**
- `category` (FK to ReferenceDataCategory)
- `code` (unique per category, e.g., "TAB", "INJ")
- `label` (display text, e.g., "Tablet", "Injection")
- `sortOrder` (for UI rendering)
- Inherits BaseEntity (soft delete, audit trail)

**API Contract:**
- `GET /api/reference-data/{categoryCode}` → sorted list of active ReferenceData entities

**Future Mappings:**
- SPOR: codelist ingestion/egress
- IDMP: ISO 11238 / ISO 14379 terminology
- EudraVigilance: complaint/deviation codelists

**Deferred:**
- Multi-language labels (future internationalization)
- Source attribution / external codelist versioning (future compliance tracking)

---

### 3. Organization

**Why it exists:**
- Pharmaceutical supply chains involve dozens of role types: MAH (Marketing Authorization Holder), API manufacturers, finished product manufacturers, packaging sites, testing labs, distributors, transport, suppliers.
- SPOR OMS (Organization Master System) and EMA EU PMS architectures demand granular organization role tracking.
- GMP/GDP compliance is per-site and per-role; organizations must be queryable and auditable independently.

**Fields:**
- `organizationCode` (unique, e.g., "ORG-00001") — for regulatory submissions
- `legalName` — official registered name
- `shortName` — internal label
- `country` (ReferenceData FK) — regulatory jurisdiction
- `organizationType` (ReferenceData FK, e.g., MAH, API Mfg, Packaging, LAB, Transport, Distributor)
- `gmpStatus` (ReferenceData FK, e.g., Certified, Pending, Suspended, Revoked) — denormalized current state-at-a-glance
- `gdpStatus` (ReferenceData FK, e.g., Certified, Pending, Suspended) — denormalized current state-at-a-glance
- `address` — full address block
- `contactEmail`, `contactPhone`

**Relationships:**
- One-to-many with `OrganizationAudit` — immutable compliance history
- Parent organization (self-reference, nullable) — for subcontractors/subsidiaries
- Contractor relationships (future: many-to-many through a junction table)

**Denormalization Note:**
`gmpStatus` and `gdpStatus` are **not** the source of truth. The source is the most recent `OrganizationAudit` record with a `certificateExpiryDate` that hasn't passed. This denormalization is for UI performance and reporting; any query requiring regulatory truth must inspect OrganizationAudit directly.

**Future Mappings:**
- SPOR OMS: organization master, role coding
- EMA XEVMPD: organization identifiers, contact details
- IDMP: organization qualifications in the MPD submission

**Deferred:**
- Contractor/subcontractor relationship management (modeled as future many-to-many)
- Organization site hierarchies (multi-site enterprises)
- GXP facility classification (e.g., FDA Annex J risk zones)

---

### 4. OrganizationAudit

**Why it exists:**
- GMP/GDP compliance must never be overwritten; it is the immutable audit trail.
- Regulatory agencies (EMA, Swissmedic, FDA) require traceable evidence of qualification.
- ALCOA+ mandates: each audit event is contemporaneous, attributed, and immutable.
- Supply chain resilience requires visible audit schedules (e.g., "audits due within 30 days").

**Fields:**
- `organization` (FK, not null)
- `auditType` (ReferenceData FK, e.g., GMP Self-Inspection, GMP Authority Inspection, GDP Audit, Vendor Qualification Audit, Supplier Audit)
- `auditDate` (when the audit occurred)
- `auditorName` (who performed it)
- `auditingBody` (free text for Iteration 1, e.g., "QA Team", "Swissmedic Inspector #2045") — future-ready to become an Organization FK
- `outcome` (ReferenceData FK, e.g., Compliant, Compliant with Observations, Non-Compliant, Critical Findings)
- `findingsSummary` (rich text / markdown for critical observations)
- `certificateNumber` (e.g., "GMP-2025-1234567") — external reference, nullable for self-inspections
- `certificateIssueDate`, `certificateExpiryDate` — validity window
- `nextAuditDueDate` (calculated field for UI reporting, indexed)
- `status` (ReferenceData FK, e.g., Scheduled, Completed, Overdue) — derived from dates vs. today
- Inherits BaseEntity (immutability guaranteed via optimistic locking + no updates permitted in application logic)

**Indexes:**
- `organization_id, nextAuditDueDate` — enable "audits due soon" queries
- `organization_id, auditDate DESC` — enable chronological audit trail display

**Application Rule:**
- No update operations on `OrganizationAudit` in Iteration 1 — only insert and soft-delete (for correcting erroneous entries before regulatory review).

**Future Mappings:**
- SPOR OMS: audit/certification events
- EMA DMC (Document Management Centre): audit record archival
- Annex 11: audit event immutability

**Deferred:**
- Attachment/document storage (evidence files)
- CAPA linkage (future QMS)
- Multi-inspector workflows

---

### 5. Medicinal Product

**Why it exists:**
- The centerpiece of the PIM; represents a regulatory product identity.
- IDMP mandates a Medicinal Product Dossier (MPD) structure: each product has an identity (name, code), a composition (substances), one or more packagings, specifications, and manufacturing/distribution history.
- Enables linking of all downstream entities: compositions, packagings, batches, complaints, deviations.

**Fields:**
- `productCode` (unique, e.g., "PROD-00001") — for internal/regulatory tracking
- `medicinalProductName` — official INN-based name per EMA guidelines
- `inventedName` — brand/trade name
- `description` — therapeutic indication (free text for Iteration 1; future: link to SNOMED CT codes)
- `dosageForm` (ReferenceData FK, e.g., Tablet, Capsule, Injection, Cream)
- `routeOfAdministration` (ReferenceData FK, e.g., Oral, Intravenous, Transdermal)
- `strengthPresentation` (e.g., "500 mg") — human-readable strength; future: structured Quantity
- `pharmaceuticalForm` (e.g., "Film-coated tablet") — more specific than dosageForm
- `legalStatus` (ReferenceData FK, e.g., Authorized, Suspended, Withdrawn, Investigational)
- `productStatus` (ReferenceData FK, e.g., Draft, Active, Suspended, Retired) — product lifecycle
- `countryOfCompliance` (ReferenceData FK) — jurisdiction where it was licensed
- `storageCondition` (ReferenceData FK, e.g., Room Temperature, Refrigerated, Frozen)
- `transportTemperatureRequirement` (ReferenceData FK, e.g., Ambient, Controlled 15-25°C, 2-8°C)
- `dataOrigin` (ReferenceData FK, e.g., External Data, Proprietary, Published Literature) — lineage
- `governanceFramework` (ReferenceData FK, e.g., EMA, Swissmedic, FDA, Proprietary) — regulatory frame

**Relationships:**
- MAH organization (FK, not null)
- Manufacturing organizations (one-to-many, future: through junction table for flexible scaling)
- API manufacturers (one-to-many)
- Packaging organizations (one-to-many)
- One-to-many with Composition, Packaging, ProductSpecification, Batch, Complaint, Deviation

**Future Mappings:**
- IDMP MPD: core product master
- SPOR PMS (Packaging Master System): packagings, market authorizations
- SPOR RMS (Regulatory Master System): authorization events
- ISO 14379: INN coding
- SNOMED CT: therapeutic indication, dosage form, route

**Deferred:**
- Substance master data (future iteration, linked from Composition)
- Dosage form/route canonicalization (currently free text)
- Marketing authorization history (future: separate AuthorizationEvent aggregate)
- Child product relationships (e.g., generic variants)

---

### 6. Product Composition

**Why it exists:**
- IDMP SMS (Substance Master System) mandates explicit substance/excipient declaration for every product.
- GMP/Q7 require transparent formulation for batch release and stability monitoring.
- Enables change-impact analysis (e.g., "if this API supplier qualifies, which products are affected?").

**Fields:**
- `medicinalProduct` (FK, not null)
- `substanceName` (text, e.g., "Paracetamol") — no Substance master in Iteration 1; placeholder for future SMS linkage
- `substanceRole` (ReferenceData FK: Active Pharmaceutical Ingredient / Excipient)
- `quantity` (decimal, e.g., 500.0)
- `unit` (ReferenceData FK, e.g., mg, g, mL, % w/w)
- `strengthExpression` (free text, e.g., "500 mg per tablet") — human label; future: structured per EU guidance

**Relationships:**
- Medicinal Product (FK, not null)

**Future Mappings:**
- IDMP SMS: substance identification, role, quantity
- ISO 11238: Global Substance Registration System (GSRS) mapping
- EU XEVMPD: composition declaration

**Deferred:**
- Substance master entity (future)
- Batch-specific composition tracking (e.g., if a component varies batch-to-batch)
- Molecular weight / chemical abstract service (CAS) registry
- IMPURITY substance list

---

### 7. Packaging

**Why it exists:**
- IDMP PMS represents the marketable unit; each packaging is distinct (different pack sizes, materials, markets).
- GMP/Q9 require explicit packaging specification per market and shelf-life variant.
- Supply chain traceability depends on unique packaging identifiers.

**Fields:**
- `medicinalProduct` (FK, not null)
- `packagingCode` (unique per product, e.g., "PKG-001") — internal identifier
- `packagingVersion` (e.g., v1, v2) — for tracking specification updates
- `packagingDescription` (e.g., "Blister pack of 10 tablets in secondary carton")
- `packSize` (decimal, e.g., 10.0 for 10 tablets)
- `packUnit` (ReferenceData FK, e.g., Tablet, Capsule, mL)
- `marketCountry` (ReferenceData FK) — which country this packaging is for (market-specific labeling)
- `shelfLifeMonths` (integer, e.g., 36 — storage at labeled condition)

**Relationships:**
- Medicinal Product (FK, not null)

**Future Mappings:**
- IDMP PMS: Packaged Medicinal Product master
- EU XEVMPD: packaging information, EAN/barcode
- GS1: package identifiers, serialization

**Deferred:**
- Packaging material composition (future Packaging Master detail)
- Child packaging relationships (e.g., inner/outer carton hierarchy)
- Barcode / serialization tracking (future supply chain phase)
- Track-and-trace (future serialization/anti-counterfeiting)

---

### 8. Product Specification

**Why it exists:**
- GMP/Q6 (specification development) mandates formal specifications for product, packaging, release, transport.
- Audit trail and version control of specifications are essential for regulatory submissions.
- Enables traceability of which specification version governed a given batch release.

**Fields:**
- `medicinalProduct` (FK, not null)
- `specificationType` (ReferenceData FK, e.g., Product Specification, Packaging Specification, Transport Specification, Release Specification, Stability Test Specification)
- `specificationNumber` (unique, e.g., "SPEC-00001-A")
- `specificationVersion` (e.g., "1.0", "1.1", "2.0")
- `effectiveDate` (when this version becomes operative)
- `description` (free text / markdown; future: structured test method repository)

**Relationships:**
- Medicinal Product (FK, not null)

**Future Mappings:**
- IDMP MPD: Product Specification, Packaging Specification components
- ICH Q6: CTS (Common Technical Specification) adoption
- EU guideline: specification harmonization across markets

**Deferred:**
- Specification test methods (future: repository of test procedures, acceptance criteria)
- Specification version comparison / diff view
- Revision history and supersession tracking (within the `description` for Iteration 1)

---

### 9. Batch

**Why it exists:**
- Cornerstone of pharmaceutical manufacturing: every batch is traceable, QA-approved, with expiry/release dates.
- Batch-level failures (e.g., stability failure, complaint cluster) drive recall/quarantine workflows downstream.
- Future batch genealogy (parent/child batch traceability) for root-cause analysis.

**Fields:**
- `medicinalProduct` (FK, not null)
- `batchNumber` (unique per product, e.g., "B-2025-001") — internal lot identifier
- `manufacturingDate` (when production started)
- `releaseDate` (when QA approved for distribution)
- `expiryDate` (shelf-life endpoint at labeled storage)
- `quantityProduced` (total units manufactured)
- `quantityReleased` (approved for sale; ≤ quantityProduced if hold/quarantine in place)
- `batchStatus` (ReferenceData FK, e.g., In Production, Released, On Hold, Recalled, Expired)
- `manufacturingSite` (Organization FK) — where it was made
- `releaseSite` (Organization FK) — where QA approval occurred (may differ from manufacturing)

**Relationships:**
- Medicinal Product (FK, not null)
- Manufacturing Site (Organization FK)
- Release Site (Organization FK)
- One-to-many with Complaint, Deviation (batch-level severity tracking)

**Future Mappings:**
- IDMP: batch identity, release criteria
- EudraVigilance: pharmacovigilance batch linkage
- Batch genealogy (parent batch, child batches for repacking)

**Deferred:**
- Parent batch / child batch (repacking scenarios; modeled as future self-reference)
- Test/stability data (future QMS phase)
- Facility/equipment linkage (future GMP tracking)

---

### 10. Complaint

**Why it exists:**
- Pharmacovigilance cornerstone: adverse events, product defects, packaging failures.
- EudraVigilance, FDA MedWatch require complaint reporting and traceability.
- Complaint clustering (same product, same defect) drives recalls and root-cause investigations.

**Fields:**
- `complaintNumber` (unique, e.g., "CMPLN-2025-001") — external reference for regulatory submissions
- `complaintDate` (when received/reported)
- `complaintCategory` (ReferenceData FK, e.g., Adverse Event, Product Defect, Packaging Defect, Documentation Error, Counterfeit Suspicion, Temperature Excursion)
- `complaintStatus` (ReferenceData FK, e.g., Received, Under Investigation, Closed, Escalated to Authorities)
- `country` (ReferenceData FK) — where complaint originated
- `description` (free text: symptom/defect details, patient demographics if known)

**Relationships:**
- Medicinal Product (FK, not null)
- Batch (FK, nullable) — if traceable to a specific batch

**Future Mappings:**
- EudraVigilance: adverse event reports (EudraVigilance gateway ingestion)
- FDA MedWatch: complaint notifications
- ICH ICSR: signal detection

**Deferred:**
- Outcome/resolution details (future QMS CAPA linkage)
- Attack vector / severity scoring
- Trend analysis and signal detection (future analytics layer)

---

### 11. Deviation

**Why it exists:**
- Internal (or quasi-internal) quality events: out-of-specification results, deviations from GMP SOP, environmental excursions.
- Audit trail of internal deviations is key to demonstrating continuous improvement (Annex 11, Q10).
- Severity-driven escalation (minor vs. critical) enables risk-based prioritization.

**Fields:**
- `deviationNumber` (unique, e.g., "DEV-2025-001") — internal tracking
- `deviationDate` (when detected)
- `deviationCategory` (ReferenceData FK, e.g., OOS (Out of Specification), Environmental Excursion, SOP Deviation, Equipment Failure, Labeling Error, Temperature Excursion, Documentation Error)
- `deviationStatus` (ReferenceData FK, e.g., Reported, Under Investigation, Resolved, Closed, Escalated)
- `severity` (ReferenceData FK, e.g., Minor, Major, Critical) — risk-based
- `description` (free text: root cause, impact, corrective actions)

**Relationships:**
- Medicinal Product (FK, not null)
- Batch (FK, nullable) — if tied to a specific batch

**Future Mappings:**
- QMS CAPA: deviation → CAPA linkage
- SME (Serious Manufacturing Event) reporting

**Deferred:**
- Corrective action (CAPA) tracking (future QMS)
- Root cause analysis narrative (RCA) template
- Trend analysis and effectiveness review

---

## III. Architecture & Constraints

### Layered Structure

```
api/                          → REST controllers, OpenAPI
application/                  → DTOs, mappers, application services
domain/                       → entities, repositories, interfaces
infrastructure/               → JPA repositories, Flyway
  └─ config/                  → Spring configuration, exception handlers
```

### Technical Constraints

1. **No business enums** — all codelists are `ReferenceData`
2. **No hard deletes** — soft delete via `BaseEntity.deletedAt`
3. **Every aggregate extends `BaseEntity`** — ULID, audit fields, version, soft delete
4. **Optimistic locking** — `@Version` field prevents concurrent modification; application re-fetches and informs user of conflict
5. **SPOR/IDMP ready** — every FK and codelist can be mapped to SPOR/IDMP in future
6. **Immutability of audit trails** — `OrganizationAudit`, once created, is never updated (only soft-deleted if erroneous)

### Justified Denormalizations

- `Organization.gmpStatus`, `Organization.gdpStatus` — for fast UI display and filtering; source of truth remains `OrganizationAudit`

---

## IV. Tradeoffs & Deferred Features

### Iteration 1 — Built

- Foundational audit trail (`BaseEntity`, `OrganizationAudit`)
- Organization role-based management (MAH, manufacturers, sites)
- Medicinal product master data with composition, packaging, specifications
- Batch lifecycle tracking
- Complaint/deviation logging
- Reference data management
- REST CRUD + OpenAPI
- Seed data (10+ realistic products, audit history)
- TanStack frontend with dropdown/autocomplete selectors
- Docker Compose for PostgreSQL

### Iteration 1 — Explicitly Deferred (with rationale)

| Feature | Rationale | Future Iteration |
|---------|-----------|------------------|
| Substance Master Data | Will be large; SMS is separate domain; substanceName as text suffices | Iteration 2: SMS/IDMP |
| Marketing Authorization History | Requires separate Dossier aggregate; scope creep | Iteration 2: RIM/SPOR RMS |
| Batch Genealogy (parent/child batches) | Repacking scenarios; rare in Iteration 1 workload | Iteration 2: Supply Chain |
| CAPA Linkage | Requires dedicated QMS aggregate; deviations log facts | Iteration 2: QMS |
| Cryptographic Audit Signatures | Security hardening; out of scope for MVP | Iteration 3+: Security |
| Facility GxP Classification | Detailed facility master; not needed yet | Iteration 2: Facility Master |
| Equipment Master | Future batch genealogy depends on equipment tracking | Iteration 2: GMP Equipment |
| Test Method Repository | Specifications reference tests; inline text suffices | Iteration 2: QMS Test Methods |
| Signal Detection / EudraVigilance Ingestion | Analytics layer; complaint logging sufficient | Iteration 3: Pharmacovigilance Analytics |
| Global Search | Cross-entity search requires full-text indexing | Iteration 2: Search/Analytics |
| Multi-language Labels | Iteration 1 is English-only; reference data can add later | Iteration 2: i18n |

### Pragmatic Simplifications

1. **Contractor Relationships** — Modeled as future many-to-many; not exposed yet. Simple parent/child hierarchy suffices for Iteration 1.
2. **Denormalized Statuses** — Organization's `gmpStatus` is recalculated when `OrganizationAudit` is appended; acceptable for read-heavy UI.
3. **Substance Storage** — Text field; Substance master comes later.
4. **Specification Details** — Free text / markdown; future iterations will structure test methods, acceptance criteria.

---

## V. Data Integrity & Compliance

### ALCOA+ Alignment

| Pillar | Implementation |
|--------|-----------------|
| **Attributable** | `BaseEntity.createdBy`, `updatedBy` + Spring Security context injection |
| **Legible** | RESTful JSON; UUIDs/ULIDs; reference codes (not bare IDs in UI) |
| **Contemporaneous** | `createdAt`/`updatedAt` set at database layer (JPA @CreationTimestamp/@UpdateTimestamp) |
| **Original** | `deletedAt` soft-delete flag; never overwrite; append-only for audits |
| **Accurate** | Bean Validation constraints; OpenAPI schema; optimistic locking conflict detection |
| **Auditable** | Inheritance of `BaseEntity` on all aggregates; organization audit trail; immutable OrganizationAudit |
| **Compliant** | Reference data codelists; regulatory status fields; traceability to organization/batch |
| **Complete** | Soft delete preserves orphaned records; queries filter `deletedAt IS NULL` |
| **Consistent** | Transactional JPA + Postgres MVCC; idempotent seed data |
| **Enduring** | PostgreSQL persistence; Flyway versioned migrations; no schema surprises |
| **Equipment** | Spring Boot + PostgreSQL meet Annex 11 expectations; OpenAPI for vendor audit |

### Soft Delete Strategy

- Every entity has `deletedAt` (nullable timestamp).
- Queries filter `deletedAt IS NULL` by default, enforced in repositories.
- API does not expose soft-delete, only regular CRUD; soft delete is operational maintenance.
- Why: regulatory agencies may request evidence of deletion; soft delete preserves it.

### Optimistic Locking

- Every entity has `@Version` field (Long, not null).
- Concurrent update attempts catch `OptimisticLockException`, return HTTP 409 Conflict + reason to client.
- Frontend re-fetches and informs user.
- Why: distributed pharmaceuticals require atomic updates without long-held locks.

---

## VI. Future Evolution Pathways

### Iteration 2: Regulatory Management (RIM)

- Marketing Authorization Dossier aggregate
- SPOR RMS (Regulatory Master System) sync
- Regulatory change history and impact analysis

### Iteration 2: Quality Management System (QMS)

- CAPA (Corrective & Preventive Action) linking to Deviations
- Test Methods repository
- Stability protocol and results
- Change control workflows

### Iteration 2: Facility & Equipment Masters

- Facility classification (GxP zones, Annex J)
- Equipment master with calibration history
- Batch genealogy (parent/child/repack batches)

### Iteration 3: Pharmacovigilance

- Signal detection and trend analysis
- EudraVigilance/MedWatch ingestion
- Aggregate reporting

### Iteration 3: Supply Chain Compliance

- Track-and-trace (GS1 serialization)
- Transport condition monitoring
- Distributor qualification
- Cold-chain compliance checking

### Iteration 4: Internationalization & Security

- Multi-language reference data and UI
- Cryptographic audit signatures (XMLDSIG)
- Role-based access control per organization

---

## VII. Open Questions & Assumptions

1. **Spring Boot 4.x vs. 3.x**: Prompt specifies 4.x; assuming Java 25 LTS. Confirm with tech lead if 3.x is acceptable fallback.
2. **PostgreSQL version**: Assuming 15+ (JSON, BRIN indexes, generated columns available); adapt if older version in production.
3. **Frontend deployment**: TanStack Start as monorepo alongside backend, or separate deployment? Assuming monorepo for simplicity.
4. **User authentication**: Iteration 1 assumes Spring Security defaults (no OAuth/OIDC yet); future iteration for enterprise SSO.
5. **Multi-tenancy**: Not addressed; single-tenant per deployment assumed. Future iteration for SaaS.

---

## VIII. Deliverable Checklist

- [x] DESIGN.md (this file)
- [ ] Phase 1: Foundation Layer + verification
- [ ] Phase 2: Domain Aggregates + migrations + verification
- [ ] Phase 3: Application & REST + integration tests + verification
- [ ] Phase 4: Seed Data + verification
- [ ] Phase 5: Frontend + verification
- [ ] Phase 6: Docker Compose + README

---

**Version:** 1.0  
**Date:** 2026-06-19  
**Status:** Design Complete; Ready for Phase 1 Implementation

