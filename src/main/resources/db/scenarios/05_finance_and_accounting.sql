-- =============================================================================
-- Scenario 05: Finance (Expenses & Invoices) and Accounting (Tax Profile & Rules)
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_admin_id BIGINT;
    v_r1 BIGINT; v_r2 BIGINT; v_r3 BIGINT; v_r4 BIGINT;
    v_next_id  BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    SELECT id INTO v_r1 FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id INTO v_r2 FROM manacommunity.app_user WHERE email = 'kskreddy1989@gmail.com' LIMIT 1;
    SELECT id INTO v_r3 FROM manacommunity.app_user WHERE email = 'rahul.sharma@gmail.com' LIMIT 1;
    SELECT id INTO v_r4 FROM manacommunity.app_user WHERE email = 'priya.patel@gmail.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL OR v_r1 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and users first.';
    END IF;

    -- 1. Community Expenses
    IF NOT EXISTS (SELECT 1 FROM manacommunity.expense WHERE community_id = v_comm_id AND title = 'Seed: Monthly DG Diesel Refill') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.expense;
        INSERT INTO manacommunity.expense (id, community_id, title, category, amount, status, description, created_by, created_at, updated_at) VALUES
            (v_next_id,     v_comm_id, 'Seed: Monthly DG Diesel Refill',   'UTILITIES',   32500.00, 'APPROVED', 'Backup generator diesel procurement for Blocks A-D', v_admin_id, NOW() - INTERVAL '15 days', NOW()),
            (v_next_id + 1, v_comm_id, 'Seed: Lift Quarterly AMC Payment', 'MAINTENANCE', 48000.00, 'APPROVED', 'Preventive maintenance service for 8 passenger lifts', v_admin_id, NOW() - INTERVAL '10 days', NOW()),
            (v_next_id + 2, v_comm_id, 'Seed: Clubhouse Pool Chemicals',   'AMENITIES',   11200.00, 'PENDING',  'Chlorine and pH balancing chemicals batch', v_admin_id, NOW() - INTERVAL '3 days', NOW()),
            (v_next_id + 3, v_comm_id, 'Seed: Garden Landscaping Trim',    'LANDSCAPING',  8500.00, 'APPROVED', 'Seasonal hedge trimming and manure application', v_admin_id, NOW() - INTERVAL '7 days', NOW());
    END IF;

    -- 2. Resident Maintenance Invoices
    INSERT INTO manacommunity.invoice (
        id, invoice_number, community_id, resident_id, taxable_amount, cgst, sgst, total_amount,
        due_date, status, generated_at, paid_at
    )
    SELECT
        (SELECT COALESCE(MAX(id), 0) FROM manacommunity.invoice) + row_number() OVER (),
        inv.inv_no, v_comm_id, inv.res_id, inv.taxable, inv.cgst, inv.sgst, inv.total,
        inv.due_dt, inv.st, NOW() - INTERVAL '5 days', inv.paid_ts
    FROM (VALUES
        ('INV-SEED-2026-001', v_r1, 4000.00, 360.00, 360.00, 4720.00, CURRENT_DATE + 10, 'PAID',    NOW() - INTERVAL '1 day'),
        ('INV-SEED-2026-002', v_r2, 4000.00, 360.00, 360.00, 4720.00, CURRENT_DATE + 10, 'PENDING', NULL::timestamp),
        ('INV-SEED-2026-003', v_r3, 3500.00, 315.00, 315.00, 4130.00, CURRENT_DATE - 5,  'OVERDUE', NULL::timestamp),
        ('INV-SEED-2026-004', v_r4, 3500.00, 315.00, 315.00, 4130.00, CURRENT_DATE + 10, 'PAID',    NOW() - INTERVAL '2 days')
    ) AS inv(inv_no, res_id, taxable, cgst, sgst, total, due_dt, st, paid_ts)
    WHERE NOT EXISTS (SELECT 1 FROM manacommunity.invoice i WHERE i.invoice_number = inv.inv_no);

    -- 3. Accounting Schema: Society Tax Profile
    INSERT INTO accounting.society_tax_profiles (
        society_id, fy_code, gstin, gst_registered, aggregate_turnover_paise, effective_from
    ) VALUES (
        v_comm_id, 'FY2026-27', '36AABCL9876K1Z2', true, 1250000000, DATE '2026-04-01'
    ) ON CONFLICT (society_id, fy_code, effective_from) DO NOTHING;

    -- 4. Accounting Schema: Tax Rule Version
    INSERT INTO accounting.tax_rule_versions (
        rule_version_id, rule_family, fy_code, version_no, effective_from, gazette_ref, rule_spec, spec_sha256
    ) VALUES (
        'a1111111-1111-1111-1111-111111111101'::uuid,
        'RWA_GST_MAINTENANCE',
        'FY2026-27',
        1,
        DATE '2026-04-01',
        'CBIC-Circular-109/28/2019-GST',
        '{"monthly_exemption_paise": 750000, "gst_bps": 1800, "turnover_threshold_paise": 200000000}'::jsonb,
        '0000000000000000000000000000000000000000000000000000000000000001'
    ) ON CONFLICT (rule_family, fy_code, version_no) DO NOTHING;
END $$;
