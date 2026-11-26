# mana-community-seeder-data

A standalone Spring Boot microservice/tool for seeding, re-seeding, and testing sample data for the **Mana Community** platform.

---

## Purpose

This project extracts all seeder logic from mana-community-service into a self-contained runnable tool.
It is **not** deployed to production — it is used by developers and QA to populate databases with realistic sample data.

---

## Profiles

| Profile | Datasource | Seeding |
|---------|-----------|---------|
| local | PostgreSQL (localhost) | Full seeding via SampleDataService |
| 	est  | H2 in-memory | Unit / integration tests only |

---

## How to Run (Local Seeding)

### 1. Prerequisites
- PostgreSQL running locally (localhost:5432)
- DB manacommunity schema created by Flyway migrations in mana-community-service

### 2. Set environment variables (optional overrides)
`ash
set DB_HOST=localhost
set DB_PORT=5432
set DB_NAME=manacommunity
set DB_USERNAME=postgres
set DB_PASSWORD=postgres
`

### 3. Run
`ash
./mvnw.cmd spring-boot:run -Dspring-boot.run.profiles=local
`

The application starts on port **8095** and automatically seeds all data on startup when pp.insert-sample-data=true.

---

## Seed Endpoints (HTTP API)

Trigger individual seeders via REST after the app is running:

| Method | Endpoint | Description |
|--------|---------|-------------|
| POST | /api/admin/seed/all | Run full data seed |
| POST | /api/admin/seed/sports | Seed sports events & tournaments |
| POST | /api/admin/seed/lifecycle | Seed tournament lifecycle only |
| POST | /api/admin/seed/sql | Execute SQL seed fixtures |
| DELETE | /api/admin/seed/wipe | Wipe all sample data (never runs in prod) |

---

## Included Seeders

### Core Seeders (service/sample/data/)
- CommunitySeeder — Seeds GENERAL and Lakshmi\u2019s Emperia communities
- UserSeeder — Seeds SuperAdmin, block residents (50+ users)
- RolePermissionSeeder — Seeds all roles & permissions
- InventorySeeder — Seeds warehouse and inventory items
- CommunityLeaderSeeder — Seeds community committee leaders

### Sports Seeders (sports/sample/data/)
- SportsMetaSeeder — Cricket, Badminton, Carrom sports
- SportsVenueSeeder — LE Box Cricket venue
- SportsEventSeeder — Active events per sport
- SportsTournamentSeeder — Base tournament data
- SportsTournamentLifecycleSeeder — Full lifecycle: groups → matches → scoring → standings → playoffs → winner
- SportsAuctionSeeder — IPL-style player auction

---

## Running Tests

`ash
./mvnw.cmd test
`

Tests run against an **H2 in-memory** database using the 	est profile.

| Test Class | Description |
|-----------|-------------|
| SportsTournamentLifecycleSeederLocalTest | End-to-end seeding of full tournament lifecycle |
| ModuleAdminAndUserRoleSeederTest | Unit test for role seeder logic |
| SportsSeederSafetyGuardTest | Verifies safety guards prevent seeding in prod/with live data |

---

## Safety Guards

All seeders include safety guards that **prevent execution** if:
- Active profile is prod
- Real user registrations exist in the database

This ensures the seeder can never accidentally wipe production data.

---

## Project Structure

`
mana-community-seeder-data/
├── src/
│   ├── main/
│   │   ├── java/com/manacommunity/api/
│   │   │   ├── controller/SampleDataController.java
│   │   │   ├── service/sample/
│   │   │   │   ├── SampleDataService.java
│   │   │   │   └── data/   (8 core seeders)
│   │   │   └── sports/sample/data/  (11 sports seeders)
│   │   └── resources/
│   │       ├── application.yaml
│   │       ├── application-local.yaml
│   │       └── db/sql/     (15 SQL fixture files)
│   └── test/
│       ├── java/  (3 test classes)
│       └── resources/application-test.yaml
└── pom.xml
`
