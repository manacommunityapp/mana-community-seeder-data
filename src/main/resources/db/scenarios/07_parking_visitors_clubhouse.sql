-- =============================================================================
-- Scenario 07: Parking Slots, Visitor Passes & Clubhouse POS / Tabs / Holidays
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_r1 BIGINT; v_r2 BIGINT; v_r3 BIGINT; v_r4 BIGINT;
    v_flat1 BIGINT; v_flat2 BIGINT; v_flat3 BIGINT; v_flat4 BIGINT;
    v_next_id  BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_r1 FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id INTO v_r2 FROM manacommunity.app_user WHERE email = 'kskreddy1989@gmail.com' LIMIT 1;
    SELECT id INTO v_r3 FROM manacommunity.app_user WHERE email = 'rahul.sharma@gmail.com' LIMIT 1;
    SELECT id INTO v_r4 FROM manacommunity.app_user WHERE email = 'priya.patel@gmail.com' LIMIT 1;
    SELECT id INTO v_flat1 FROM manacommunity.community_flat WHERE community_id = v_comm_id AND tower_block = 'B' AND flat_number = '806' LIMIT 1;
    SELECT id INTO v_flat2 FROM manacommunity.community_flat WHERE community_id = v_comm_id AND tower_block = 'C' AND flat_number = '212' LIMIT 1;
    SELECT id INTO v_flat3 FROM manacommunity.community_flat WHERE community_id = v_comm_id AND tower_block = 'A' AND flat_number = '101' LIMIT 1;
    SELECT id INTO v_flat4 FROM manacommunity.community_flat WHERE community_id = v_comm_id AND tower_block = 'A' AND flat_number = '102' LIMIT 1;
    IF v_comm_id IS NULL OR v_r1 IS NULL OR v_flat1 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: run 01_household_flats.sql first.';
    END IF;

    -- 1. Parking Slots
    IF NOT EXISTS (SELECT 1 FROM manacommunity.parking_slot WHERE community_id = v_comm_id AND slot_number = 'B1-A101') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.parking_slot;
        INSERT INTO manacommunity.parking_slot (id, community_id, slot_number, slot_type, status, floor, zone, assigned_to_id, created_at, updated_at) VALUES
            (v_next_id,     v_comm_id, 'B1-A101', 'BASEMENT', 'OCCUPIED',    'B1', 'Tower A', v_r3, NOW(), NOW()),
            (v_next_id + 1, v_comm_id, 'B1-A102', 'BASEMENT', 'OCCUPIED',    'B1', 'Tower A', v_r4, NOW(), NOW()),
            (v_next_id + 2, v_comm_id, 'B1-B806', 'COVERED',  'OCCUPIED',    'B1', 'Tower B', v_r1, NOW(), NOW()),
            (v_next_id + 3, v_comm_id, 'B1-C212', 'COVERED',  'OCCUPIED',    'B1', 'Tower C', v_r2, NOW(), NOW()),
            (v_next_id + 4, v_comm_id, 'ST-V001', 'STILT',    'AVAILABLE',   'G',  'Visitor', NULL, NOW(), NOW()),
            (v_next_id + 5, v_comm_id, 'ST-V002', 'STILT',    'RESERVED',    'G',  'EV Bay',  NULL, NOW(), NOW()),
            (v_next_id + 6, v_comm_id, 'OP-G001', 'OPEN',     'AVAILABLE',   'G',  'Clubhouse', NULL, NOW(), NOW()),
            (v_next_id + 7, v_comm_id, 'OP-G002', 'OPEN',     'MAINTENANCE', 'G',  'Clubhouse', NULL, NOW(), NOW());
    END IF;

    -- 2. Visitor Passes
    INSERT INTO manacommunity.visitor_pass (
        id, pass_code, community_id, resident_id, visitor_name, visitor_phone, pass_type, status,
        flat_number, vehicle_number, purpose, gate_in, otp_attempts, version, expected_at, created_at, updated_at
    )
    SELECT
        (SELECT COALESCE(MAX(id), 0) FROM manacommunity.visitor_pass) + row_number() OVER (),
        vp.code, v_comm_id, vp.res_id, vp.vname, vp.vphone, vp.ptype, vp.st,
        vp.flatno, vp.veh, vp.purp, vp.gate, 0, 0, NOW() + vp.off, NOW(), NOW()
    FROM (VALUES
        ('VP-SEED-001', v_r1, 'Arjun Rao',       '9848011122', 'GUEST',        'APPROVED',     'B-806', 'TS09EF1234', 'Personal visit',   'Gate 1', INTERVAL '2 hours'),
        ('VP-SEED-002', v_r2, 'Swiggy Courier',  '9848022233', 'DELIVERY',     'CHECKED_IN',   'C-212', 'TS09GH5678', 'Food delivery',    'Gate 2', INTERVAL '-15 minutes'),
        ('VP-SEED-003', v_r3, 'UrbanPlumber',    '9848033344', 'VENDOR',       'CHECKED_OUT',  'A-101', NULL,         'Tap repair',       'Gate 1', INTERVAL '-3 hours'),
        ('VP-SEED-004', v_r4, 'Meena Devi',      '9848044455', 'PRE_APPROVED', 'APPROVED',     'A-102', NULL,         'Daily house help', 'Gate 2', INTERVAL '1 hour'),
        ('VP-SEED-005', v_r1, 'Kiran Reddy',     '9848055566', 'FAMILY',       'PENDING',      'B-806', 'AP28CD9900', 'Weekend stay',     'Gate 1', INTERVAL '1 day')
    ) AS vp(code, res_id, vname, vphone, ptype, st, flatno, veh, purp, gate, off)
    WHERE NOT EXISTS (SELECT 1 FROM manacommunity.visitor_pass p WHERE p.pass_code = vp.code);

    -- 3. Clubhouse Flat Tab Accounts
    INSERT INTO clubhouse.flat_tab_accounts (
        account_id, society_id, flat_id, unit_code, credit_limit_paise, unbilled_tab_paise, active_holds_paise
    ) VALUES
        ('b1111111-1111-1111-1111-111111111101'::uuid, v_comm_id, v_flat1, 'B-806', 1000000, 85000, 0),
        ('b1111111-1111-1111-1111-111111111102'::uuid, v_comm_id, v_flat2, 'C-212', 1000000, 42000, 0),
        ('b1111111-1111-1111-1111-111111111103'::uuid, v_comm_id, v_flat3, 'A-101',  750000,     0, 0),
        ('b1111111-1111-1111-1111-111111111104'::uuid, v_comm_id, v_flat4, 'A-102',  750000, 18000, 0)
    ON CONFLICT DO NOTHING;

    -- 4. Clubhouse Guest Pass Pricing Rules
    INSERT INTO clubhouse.guest_pass_pricing_rules (
        rule_id, society_id, facility_code, day_category, unit_price_paise, gst_bps, effective_from
    ) VALUES
        ('b2222222-2222-2222-2222-222222222201'::uuid, v_comm_id, 'SWIMMING_POOL', 'WEEKDAY', 15000, 1800, DATE '2026-04-01'),
        ('b2222222-2222-2222-2222-222222222202'::uuid, v_comm_id, 'SWIMMING_POOL', 'WEEKEND', 25000, 1800, DATE '2026-04-01')
    ON CONFLICT DO NOTHING;

    -- 5. Clubhouse Society Holidays
    INSERT INTO clubhouse.society_holidays (society_id, holiday_date, holiday_name) VALUES
        (v_comm_id, DATE '2026-01-26', 'Republic Day'),
        (v_comm_id, DATE '2026-08-15', 'Independence Day'),
        (v_comm_id, DATE '2026-10-02', 'Gandhi Jayanti')
    ON CONFLICT DO NOTHING;

    -- 6. Clubhouse POS Orders
    INSERT INTO clubhouse.pos_orders (
        order_id, society_id, flat_id, unit_code, terminal_id, outlet_name, client_tx_uuid,
        items_summary, subtotal_paise, gst_paise, total_paise, settlement_mode, auth_method,
        status, prev_order_hash, hash_chain_digest, ordered_at
    ) VALUES
        ('b3333333-3333-3333-3333-333333333301'::uuid, v_comm_id, v_flat1, 'B-806', 'POS-CAFE-01', 'Clubhouse Cafe', 'tx-seed-0001',
         '2x Masala Chai, 1x Veg Sandwich', 35000, 1750, 36750, 'FLAT_TAB', 'PIN', 'CAPTURED', 'GENESIS', 'seed-hash-0001', NOW() - INTERVAL '1 day'),
        ('b3333333-3333-3333-3333-333333333302'::uuid, v_comm_id, v_flat2, 'C-212', 'POS-CAFE-01', 'Clubhouse Cafe', 'tx-seed-0002',
         '1x Cold Coffee, 1x Paneer Roll', 40000, 2000, 42000, 'WALLET', 'QR', 'CAPTURED', 'seed-hash-0001', 'seed-hash-0002', NOW() - INTERVAL '4 hours')
    ON CONFLICT DO NOTHING;
END $$;
