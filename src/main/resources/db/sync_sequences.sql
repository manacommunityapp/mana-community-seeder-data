-- =============================================================================
-- Universal Sequence Synchronization Script
-- Synchronizes every owned table sequence across all 8 application schemas
-- so subsequent JPA/SQL INSERTs never collide with seeded explicit IDs.
-- Idempotent & read-safe on empty tables.
-- =============================================================================

DO $$
DECLARE
    rec       RECORD;
    v_max     BIGINT;
    v_synced  INT := 0;
BEGIN
    FOR rec IN
        SELECT
            sn.nspname AS seq_schema,
            sc.relname AS seq_name,
            tn.nspname AS tbl_schema,
            tc.relname AS tbl_name,
            a.attname  AS col_name
        FROM pg_class sc
        JOIN pg_namespace sn ON sn.oid = sc.relnamespace
        JOIN pg_depend d     ON d.objid = sc.oid AND d.deptype IN ('a', 'i')
        JOIN pg_class tc     ON tc.oid = d.refobjid
        JOIN pg_namespace tn ON tn.oid = tc.relnamespace
        JOIN pg_attribute a  ON a.attrelid = tc.oid AND a.attnum = d.refobjsubid
        WHERE sc.relkind = 'S'
          AND tn.nspname IN (
              'manacommunity', 'accounting', 'adtech', 'clubhouse',
              'finops', 'forensics', 'localization', 'recovery'
          )
        ORDER BY tn.nspname, tc.relname, a.attname
    LOOP
        EXECUTE format('SELECT COALESCE(MAX(%I), 0) FROM %I.%I', rec.col_name, rec.tbl_schema, rec.tbl_name)
            INTO v_max;
        IF v_max > 0 THEN
            EXECUTE format('SELECT setval(%L, %s, true)', format('%I.%I', rec.seq_schema, rec.seq_name), v_max);
            v_synced := v_synced + 1;
        END IF;
    END LOOP;
    RAISE NOTICE 'Synchronized % populated table sequences across all 8 schemas.', v_synced;
END $$;
