# mana-community-seeder-data

A standalone Spring Boot microservice/tool for seeding, re-seeding, and testing sample data for the **Mana Community** platform.

---

## Purpose

This project extracts all seeder logic into a self-contained runnable tool.
It is **not** deployed to production — it is used by developers and QA to populate local/test databases with realistic sample data.

---

## Profiles

| Profile | Datasource | `ddl-auto` | Auto-Seeding Default | Guard Bypass Default |
|---|---|---|---|---|
| `test-seed` | PostgreSQL (`localhost:5432/mana_test`) | `none` | `false` (opt-in via env var or HTTP) | `false` |
| `local` | PostgreSQL (`localhost:5432/postgres`) | `none` | `false` (opt-in via env var or HTTP) | `false` |
| `test` | H2 in-memory | `create-drop` | `false` | `false` |

> **Important:** The local `postgres` database is Flyway-managed (1,940 tables across 8 schemas, with active sports registrations). Keep `ddl-auto: none` and `ignore-registration-guard: false` so Flyway schemas and existing registrations are never modified or wiped unintentionally.

---

## How to Run (Safe Testing Against `mana_test`)

### 1. Create a Clean Schema-Only Test Database (one-time)

```powershell
$pgbin = "C:\Program Files\PostgreSQL\17\bin"
$env:PGPASSWORD = "postgres"
& "$pgbin\pg_dump.exe" -h localhost -p 5432 -U postgres -d postgres --schema-only --no-owner --no-privileges -f mana_schema_only.sql
& "$pgbin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "CREATE DATABASE mana_test;"
& "$pgbin\psql.exe" -h localhost -p 5432 -U postgres -d mana_test -f mana_schema_only.sql
```

### 2. Environment Variables (Optional Overrides)

```powershell
$env:DB_HOST = "localhost"
$env:DB_PORT = "5432"
$env:DB_NAME = "mana_test"
$env:DB_USERNAME = "postgres"
$env:DB_PASSWORD = "postgres"
$env:INSERT_SAMPLE_DATA = "true"          # opt-in startup seeding
$env:INSERT_SPORTS_SAMPLE_DATA = "true"   # optional sports lifecycle seeding
```

### 3. Run

```powershell
./mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=test-seed
```

The application starts on port **8111** (override with `SERVER_PORT`).

---

## Seed Endpoints (HTTP API)

All endpoints are protected by **HTTP Basic authentication** and require `ROLE_SUPER_ADMIN` (seeded default accounts use password `password123`, e.g., `admin@manacommunity.com`).

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/api/admin/seed/default` | Seed baseline data (communities, roles, permissions, admin users, sports meta, player categories, email templates) |
| `POST` | `/api/admin/seed/all` | Seed full sample data (users, permissions, venues, **inventory**, community leaders, sports events, tournaments, auction, courts, tournament lifecycle) |
| `POST` | `/api/admin/seed/sports-data?includeSampleRegistrations=false` | Seed `LE Emperians Sports fest 2K26` tournament, 45 sub-events, venues, categories, auction config, and lifecycle |
| `POST` | `/api/admin/seed/sports-registrations` | Seed sample registrations (currently disabled/no-op in `SportsEventRegistrationDataSeeder`) |
| `POST` | `/api/admin/seed/sports-lifecycle` | Seed sports tournament lifecycle only (fixtures, standings, playoffs, final, closure) |
| `POST` | `/api/admin/seed/auction` | Legacy alias for `/api/admin/seed/all` |
| `POST` | `/api/admin/seed/reference` | Load the 40 idempotent reference/master tables from `db/reference/01_reference_data.sql` |
| `POST` | `/api/admin/seed/scenarios` | Load all 12 domain scenario SQL fixtures (`db/scenarios/01..12_*.sql`) across all 8 schemas |
| `POST` | `/api/admin/seed/scenarios/{name}` | Load a single scenario script by filename (e.g. `03_hr_workforce`) |

`SampleDataController` is active under `@Profile("!prod & !dev & !uat & !test")`.

---

## Included Seeders

### Core Seeders (`service/sample/data/`)
- `CommunitySeeder` — Seeds `GENERAL` and `Lakshmi's Emperia` communities
- `UserSeeder` — Seeds SuperAdmin, admins, and 50+ block residents
- `RolePermissionSeeder` / `RolePermissionDataSeeder` — Seeds global & per-user roles and permissions
- `InventorySeeder` — Seeds main warehouse, locations, categories, sequences, and picking types
- `CommunityLeaderSeeder` — Seeds committee groups and community leaders
- `DefaultCommunityModuleDataService` — Enables default modules per community
- `EmailTemplateFeeder` — Seeds baseline email templates

### Sports Seeders (`sports/sample/data/`)
- `SportsMetaSeeder` — Cricket, Badminton, Table Tennis, Chess, Carrom, Volleyball, Basketball, Skating
- `SportsPlayerCategorySeeder` — Age/gender player categories
- `SportsVenueSeeder` / `SportsVenueDataSeeder` / `SportsCourtDataSeeder` — Venues and courts
- `SportsEventSeeder` — 45 sub-events for `LE Emperians Sports fest 2K26`
- `SportsTournamentSeeder` / `SportsTournamentDataSeeder` — Parent tournament linking
- `SportsTournamentLifecycleSeeder` — Complete lifecycle: groups → matches → scoring → standings → playoffs → winner
- `SportsAuctionSeeder` — IPL-style player auction setup

---

## Running Tests

```powershell
./mvnw.cmd test
```

Tests run against an **H2 in-memory** database using the `test` profile.

| Test Class | Description |
|---|---|
| `SportsTournamentLifecycleSeederLocalTest` | End-to-end seeding of full tournament lifecycle (H2) |
| `ModuleAdminAndUserRoleSeederTest` | Unit test for role seeder logic |
| `SportsSeederSafetyGuardTest` | Verifies safety guards prevent seeding in `prod` or when user registrations exist |

---

## Reference Data & Multi-Domain SQL Scenarios (`mana_test`)

After the Java base seeders have populated `community` (`LE-MY-HYD`) and `app_user` rows in `mana_test`, load the 40 Flyway reference tables and all 12 idempotent multi-domain scenario fixtures (covering **all 8 schemas**: `manacommunity`, `accounting`, `adtech`, `clubhouse`, `finops`, `forensics`, `recovery`, `localization`):

```powershell
$env:PGPASSWORD = "postgres"
& "C:\Program Files\PostgreSQL\17\bin\psql.exe" -h localhost -p 5432 -U postgres -d mana_test -v ON_ERROR_STOP=1 -f src/main/resources/db/run_all_test_seed.sql
```

- `src/main/resources/db/reference/01_reference_data.sql` — 40 reference/master tables exported with `--column-inserts --on-conflict-do-nothing` (`service_domain`, `service_category`, `personal_finance_categories`, `exercise_catalog`, `hr_income_tax_*`, `hr_professional_tax_slabs`, `email_template`, `workflow_*`, `food_catalog`, `fresh_*`, `vehicle_*`, `karate_belt`, `adtech.ad_placements`, etc.).
- `src/main/resources/db/scenarios/01..12_*.sql` — idempotent domain fixtures using relative dates and dynamic lookups by `invite_code` / `email` (Household/Flats, VMS/Fresh/Commerce, HR, Education, Finance/Accounting, Helpdesk/Governance, Parking/Visitors/Clubhouse, Academy/Comm/AdTech, Fresh Operations, Events/Social, Personal Finance, FinOps/Forensics/Recovery/Localization).

---

## Safety Guards

All seeders include safety guards that **prevent execution** if:
- Active profile is `prod`
- Auto-seed profile is not `local` or `test-seed`
- User registrations already exist in `sports_event_registration` (unless `IGNORE_REGISTRATION_GUARD=true` is explicitly passed)
