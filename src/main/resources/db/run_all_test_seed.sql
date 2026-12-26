-- =============================================================================
-- Master SQL Runner for mana_test (after Java base seeders have created
-- community LE-MY-HYD and app_user accounts)
-- Usage:
--   psql -h localhost -p 5432 -U postgres -d mana_test -v ON_ERROR_STOP=1 \
--        -f src/main/resources/db/run_all_test_seed.sql
-- =============================================================================
\echo '>>> Loading reference/master data (40 tables)...'
\i src/main/resources/db/reference/01_reference_data.sql

\echo '>>> Loading domain test scenarios (01..12)...'
\i src/main/resources/db/scenarios/01_household_flats.sql
\i src/main/resources/db/scenarios/02_vms_and_commerce.sql
\i src/main/resources/db/scenarios/03_hr_workforce.sql
\i src/main/resources/db/scenarios/04_education.sql
\i src/main/resources/db/scenarios/05_finance_and_accounting.sql
\i src/main/resources/db/scenarios/06_helpdesk_and_governance.sql
\i src/main/resources/db/scenarios/07_parking_visitors_clubhouse.sql
\i src/main/resources/db/scenarios/08_academy_comm_adtech.sql
\i src/main/resources/db/scenarios/09_food_fresh_operations.sql
\i src/main/resources/db/scenarios/10_events_and_social.sql
\i src/main/resources/db/scenarios/11_personal_finance.sql
\i src/main/resources/db/scenarios/12_finops_forensics_recovery_localization.sql

\echo '>>> Synchronizing sequences across all 8 schemas...'
\i src/main/resources/db/sync_sequences.sql

\echo '>>> All reference data, domain scenarios, and sequences synced successfully!'
