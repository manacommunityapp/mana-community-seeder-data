-- =============================================================================
-- Scenario 01: Household, Flats, Memberships & Family Members (Lakshmi's Emperia)
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_admin_id BIGINT;
    v_flat_rec RECORD;
    v_user_rec RECORD;
    v_flat_id  BIGINT;
    v_next_id  BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: run base Java seeders (community LE-MY-HYD and admin@manacommunity.com) first.';
    END IF;

    -- 1. Flats across Blocks A, B, C, D matching seeded residents
    FOR v_flat_rec IN
        SELECT * FROM (VALUES
            ('A', '101', 1, 1450.00), ('A', '102', 1, 1450.00), ('A', '103', 1, 1650.00), ('A', '104', 1, 1650.00),
            ('B', '209', 2, 1500.00), ('B', '504', 5, 1850.00), ('B', '806', 8, 1850.00), ('B', '907', 9, 2100.00),
            ('C', '101', 1, 1400.00), ('C', '102', 1, 1400.00), ('C', '212', 2, 1800.00), ('C', '301', 3, 1800.00),
            ('D', '101', 1, 1600.00), ('D', '102', 1, 1600.00), ('D', '107', 1, 1750.00), ('D', '201', 2, 1950.00)
        ) AS t(tower, flat_no, floor_no, uds)
    LOOP
        IF NOT EXISTS (
            SELECT 1 FROM manacommunity.community_flat
            WHERE community_id = v_comm_id AND tower_block = v_flat_rec.tower AND flat_number = v_flat_rec.flat_no
        ) THEN
            SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.community_flat;
            INSERT INTO manacommunity.community_flat (
                id, created_at, created_by, updated_at, updated_by,
                flat_number, floor_number, tower_block, verification_status, verified_at, verified_by,
                community_id, uds_sqft, share_units
            ) VALUES (
                v_next_id, NOW(), v_admin_id, NOW(), v_admin_id,
                v_flat_rec.flat_no, v_flat_rec.floor_no, v_flat_rec.tower, 'VERIFIED', NOW(), v_admin_id,
                v_comm_id, v_flat_rec.uds, 1
            );
        END IF;
    END LOOP;

    -- 2. Flat memberships for matching LE residents
    FOR v_user_rec IN
        SELECT u.id AS user_id, u.phone, f.id AS flat_id
        FROM manacommunity.app_user u
        JOIN manacommunity.community_flat f
          ON f.community_id = u.community_id
         AND f.tower_block = u.block
         AND f.flat_number = u.flat_no
        WHERE u.community_id = v_comm_id
    LOOP
        IF NOT EXISTS (
            SELECT 1 FROM manacommunity.flat_membership
            WHERE user_id = v_user_rec.user_id AND flat_id = v_user_rec.flat_id
        ) THEN
            SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.flat_membership;
            INSERT INTO manacommunity.flat_membership (
                id, created_at, created_by, updated_at, updated_by,
                app_access_status, invite_phone, invited_by, is_primary_resident,
                relationship_to_flat, resident_type, flat_id, user_id
            ) VALUES (
                v_next_id, NOW(), v_admin_id, NOW(), v_admin_id,
                'ACTIVE', v_user_rec.phone, v_admin_id, true,
                'OWNER', 'OWNER', v_user_rec.flat_id, v_user_rec.user_id
            );
        END IF;
    END LOOP;

    -- 3. Sample family members for key residents
    FOR v_user_rec IN
        SELECT * FROM (VALUES
            ('sandeep60.kamarapu@gmail.com', 'Ananya Kamarapu', 'SPOUSE', 'FEMALE', 32, 'O+'),
            ('sandeep60.kamarapu@gmail.com', 'Aarav Kamarapu', 'CHILD', 'MALE', 8, 'O+'),
            ('kskreddy1989@gmail.com', 'Lakshmi Reddy', 'SPOUSE', 'FEMALE', 34, 'B+'),
            ('kskreddy1989@gmail.com', 'Riya Reddy', 'CHILD', 'FEMALE', 10, 'B+'),
            ('ramesh@gmail.com', 'Kavya Korlakunta', 'SPOUSE', 'FEMALE', 33, 'A+'),
            ('rahul.sharma@gmail.com', 'Neha Sharma', 'SPOUSE', 'FEMALE', 35, 'AB+')
        ) AS fm(email, name, rel, gender, age, blood)
    LOOP
        SELECT id INTO v_flat_id FROM manacommunity.app_user WHERE email = v_user_rec.email LIMIT 1;
        IF v_flat_id IS NOT NULL AND NOT EXISTS (
            SELECT 1 FROM manacommunity.family_members WHERE user_id = v_flat_id AND name = v_user_rec.name
        ) THEN
            SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.family_members;
            INSERT INTO manacommunity.family_members (
                id, age, blood_group, created_at, emergency_contact, gender, is_devotee,
                name, relation, status, updated_at, community_id, user_id, created_by, updated_by
            ) VALUES (
                v_next_id, v_user_rec.age, v_user_rec.blood, NOW(), (v_user_rec.rel = 'SPOUSE'),
                v_user_rec.gender, false, v_user_rec.name, v_user_rec.rel, 'ACTIVE', NOW(),
                v_comm_id, v_flat_id, v_admin_id, v_admin_id
            );
        END IF;
    END LOOP;

    -- Sync sequences if present
    PERFORM setval(pg_get_serial_sequence('manacommunity.community_flat', 'id'), GREATEST((SELECT COALESCE(MAX(id), 0) + 1 FROM manacommunity.community_flat), 1), false);
    PERFORM setval(pg_get_serial_sequence('manacommunity.flat_membership', 'id'), GREATEST((SELECT COALESCE(MAX(id), 0) + 1 FROM manacommunity.flat_membership), 1), false);
    PERFORM setval(pg_get_serial_sequence('manacommunity.family_members', 'id'), GREATEST((SELECT COALESCE(MAX(id), 0) + 1 FROM manacommunity.family_members), 1), false);
END $$;
