-- =============================================================================
-- Scenario 11: Personal Finance (Budgets, Goals & Transactions)
-- Uses categories from reference table manacommunity.personal_finance_categories.
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_u1      BIGINT;
    v_cat_id  VARCHAR;
    v_cat_nm  VARCHAR;
BEGIN
    SELECT id INTO v_u1 FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id, name INTO v_cat_id, v_cat_nm FROM manacommunity.personal_finance_categories LIMIT 1;
    IF v_u1 IS NULL OR v_cat_id IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: load 01_reference_data.sql and base users first.';
    END IF;

    INSERT INTO manacommunity.personal_finance_budgets (
        id, user_id, category_id, month, period, limit_amount, alert_threshold, created_at, updated_at
    ) VALUES
        ('pf-bud-seed-001', v_u1, v_cat_id, TO_CHAR(CURRENT_DATE, 'YYYY-MM'), 'MONTHLY', 15000.00, 80, NOW(), NOW()),
        ('pf-bud-seed-002', v_u1, v_cat_id, TO_CHAR(CURRENT_DATE - INTERVAL '1 month', 'YYYY-MM'), 'MONTHLY', 14000.00, 80, NOW(), NOW())
    ON CONFLICT (id) DO NOTHING;

    INSERT INTO manacommunity.personal_finance_goals (
        id, user_id, category_id, name, target_amount, current_amount, target_date, color, icon, is_completed, created_at, updated_at
    ) VALUES
        ('pf-goal-seed-001', v_u1, v_cat_id, 'Emergency Reserve Fund', 300000.00, 125000.00, CURRENT_DATE + 365, '#16a34a', 'Shield', false, NOW(), NOW()),
        ('pf-goal-seed-002', v_u1, v_cat_id, 'Family Holiday 2027',     120000.00,  45000.00, CURRENT_DATE + 240, '#2563eb', 'Plane',  false, NOW(), NOW())
    ON CONFLICT (id) DO NOTHING;

    INSERT INTO manacommunity.personal_finance_transactions (
        id, user_id, account_id, account_name, amount, currency, description,
        category_id, category_name, type, transaction_date, is_mana_projection, created_at, updated_at
    ) VALUES
        ('pf-tx-seed-001', v_u1, 'acc-seed-hdfc', 'HDFC Savings', 4720.00, 'INR', 'Monthly Society Maintenance', v_cat_id, v_cat_nm, 'EXPENSE', CURRENT_DATE - 3, false, NOW(), NOW()),
        ('pf-tx-seed-002', v_u1, 'acc-seed-hdfc', 'HDFC Savings', 1650.00, 'INR', 'Mana Fresh Weekly Basket',    v_cat_id, v_cat_nm, 'EXPENSE', CURRENT_DATE - 2, false, NOW(), NOW()),
        ('pf-tx-seed-003', v_u1, 'acc-seed-hdfc', 'HDFC Savings', 150000.00, 'INR', 'Monthly Salary Credit',     v_cat_id, v_cat_nm, 'INCOME',  CURRENT_DATE - 10, false, NOW(), NOW())
    ON CONFLICT (id) DO NOTHING;
END $$;
