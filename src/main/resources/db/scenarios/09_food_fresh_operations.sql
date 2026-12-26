-- =============================================================================
-- Scenario 09: Mana Fresh Processing Recipes & Batches
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id    BIGINT;
    v_batters_id BIGINT;
    v_prod_idly  BIGINT;
    v_prod_mlt   BIGINT;
    v_rec_idly   BIGINT;
    v_rec_mlt    BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_batters_id FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'annapoorna-batters' LIMIT 1;
    SELECT id INTO v_prod_idly FROM manacommunity.vendor_product WHERE product_code = 'BAT-IDL-1KG' LIMIT 1;
    SELECT id INTO v_prod_mlt FROM manacommunity.vendor_product WHERE product_code = 'BAT-MLT-1KG' LIMIT 1;
    IF v_batters_id IS NULL OR v_prod_idly IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: run 02_vms_and_commerce.sql first.';
    END IF;

    INSERT INTO manacommunity.fresh_processing_recipe (
        vms_vendor_id, recipe_code, recipe_name, output_product_id, target_output_unit,
        expected_yield_percent, storage_temp_min_celsius, storage_temp_max_celsius, shelf_life_hours, instructions
    ) VALUES
        (v_batters_id, 'REC-SEED-IDL', 'Stone-Ground Idly Batter', v_prod_idly, 'kg', 145.00, 2.0, 4.0, 48, 'Soak rice & urad dal 6h, stone-grind, ferment 12h.'),
        (v_batters_id, 'REC-SEED-MLT', 'Multi-Millet Dosa Batter', v_prod_mlt,  'kg', 140.00, 2.0, 4.0, 48, 'Blend ragi, foxtail millet, and urad dal; ferment 10h.')
    ON CONFLICT (recipe_code) DO NOTHING;

    SELECT id INTO v_rec_idly FROM manacommunity.fresh_processing_recipe WHERE recipe_code = 'REC-SEED-IDL';
    SELECT id INTO v_rec_mlt  FROM manacommunity.fresh_processing_recipe WHERE recipe_code = 'REC-SEED-MLT';

    INSERT INTO manacommunity.fresh_processing_batch (
        batch_number, recipe_id, vms_vendor_id, vendor_product_id, production_date,
        raw_material_input_qty, actual_output_qty, actual_yield_percent, wastage_qty,
        status, storage_temp_celsius, expiry_timestamp, notes
    ) VALUES
        ('BATCH-SEED-IDL-001', v_rec_idly, v_batters_id, v_prod_idly, CURRENT_DATE, 20.00, 28.80, 144.00, 0.20, 'IN_PRODUCTION', 3.2, NOW() + INTERVAL '48 hours', 'Morning stone-ground batch'),
        ('BATCH-SEED-MLT-001', v_rec_mlt,  v_batters_id, v_prod_mlt,  CURRENT_DATE, 15.00, 20.70, 138.00, 0.30, 'IN_PRODUCTION', 3.4, NOW() + INTERVAL '48 hours', 'Multi-millet morning batch')
    ON CONFLICT (batch_number) DO NOTHING;
END $$;
