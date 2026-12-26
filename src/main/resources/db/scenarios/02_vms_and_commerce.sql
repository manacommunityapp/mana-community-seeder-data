-- =============================================================================
-- Scenario 02: VMS Vendors, Fresh Capabilities, Products, POs, Marketplace & Orders
-- Reuses concepts from FreshPilotDataSeeder & CommerceDataInitializer.
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id    BIGINT;
    v_admin_id   BIGINT;
    v_buyer_id   BIGINT;
    v_seller_id  BIGINT;
    v_vendor_id  BIGINT;
    v_batters_id BIGINT;
    v_dairy_id   BIGINT;
    v_maint_id   BIGINT;
    v_prod_id    BIGINT;
    v_next_id    BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    SELECT id INTO v_buyer_id FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id INTO v_seller_id FROM manacommunity.app_user WHERE email = 'rahul.sharma@gmail.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL OR v_buyer_id IS NULL OR v_seller_id IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and users first.';
    END IF;

    -- 1. VMS Vendors (4 approved vendors)
    FOR v_vendor_id IN 1..4 LOOP NULL; END LOOP;

    IF NOT EXISTS (SELECT 1 FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'farmfresh-produce') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vms_vendors;
        INSERT INTO manacommunity.vms_vendors (
            id, community_id, user_id, business_name, slug, business_type, status,
            description, verified, featured, emergency_available, vacation_mode,
            average_rating, total_ratings, total_jobs_completed, years_of_experience,
            commission_rate, gst_number, pan, approved_by, approved_at, created_at, updated_at, created_by, updated_by
        ) VALUES (
            v_next_id, v_comm_id, v_seller_id, 'FarmFresh Organics & Produce', 'farmfresh-produce', 'PROPRIETORSHIP', 'APPROVED',
            'Daily farm-direct fruits, vegetables, and organic staples for gated communities.', true, true, false, false,
            4.8, 42, 185, 6, 8.00, '36AABCF1234A1Z5', 'AABCF1234A', v_admin_id, NOW(), NOW(), NOW(), v_admin_id, v_admin_id
        );
    END IF;
    SELECT id INTO v_vendor_id FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'farmfresh-produce' LIMIT 1;

    IF NOT EXISTS (SELECT 1 FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'annapoorna-batters') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vms_vendors;
        INSERT INTO manacommunity.vms_vendors (
            id, community_id, user_id, business_name, slug, business_type, status,
            description, verified, featured, emergency_available, vacation_mode,
            average_rating, total_ratings, total_jobs_completed, years_of_experience,
            commission_rate, approved_by, approved_at, created_at, updated_at, created_by, updated_by
        ) VALUES (
            v_next_id, v_comm_id, v_seller_id, 'Annapoorna Traditional Batters', 'annapoorna-batters', 'COMPANY', 'APPROVED',
            'Stone-ground idly, dosa, and millet batters delivered chilled every morning.', true, true, false, false,
            4.9, 68, 340, 9, 10.00, v_admin_id, NOW(), NOW(), NOW(), v_admin_id, v_admin_id
        );
    END IF;
    SELECT id INTO v_batters_id FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'annapoorna-batters' LIMIT 1;

    IF NOT EXISTS (SELECT 1 FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'coastal-dairy-farms') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vms_vendors;
        INSERT INTO manacommunity.vms_vendors (
            id, community_id, user_id, business_name, slug, business_type, status,
            description, verified, featured, emergency_available, vacation_mode,
            average_rating, total_ratings, total_jobs_completed, years_of_experience,
            commission_rate, approved_by, approved_at, created_at, updated_at, created_by, updated_by
        ) VALUES (
            v_next_id, v_comm_id, v_seller_id, 'Coastal Catch Dairy & Farm', 'coastal-dairy-farms', 'COMPANY', 'APPROVED',
            'A2 milk, curd, paneer, and ghee with cold-chain morning drop.', true, false, false, false,
            4.7, 31, 210, 5, 7.50, v_admin_id, NOW(), NOW(), NOW(), v_admin_id, v_admin_id
        );
    END IF;
    SELECT id INTO v_dairy_id FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'coastal-dairy-farms' LIMIT 1;

    IF NOT EXISTS (SELECT 1 FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'deccan-facility-services') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vms_vendors;
        INSERT INTO manacommunity.vms_vendors (
            id, community_id, user_id, business_name, slug, business_type, status,
            description, verified, featured, emergency_available, vacation_mode,
            average_rating, total_ratings, total_jobs_completed, years_of_experience,
            commission_rate, approved_by, approved_at, created_at, updated_at, created_by, updated_by
        ) VALUES (
            v_next_id, v_comm_id, v_seller_id, 'Deccan Facility Services', 'deccan-facility-services', 'PARTNERSHIP', 'APPROVED',
            'AMC maintenance partner for electrical, plumbing, lifts, and STP upkeep.', true, false, true, false,
            4.6, 19, 96, 11, 5.00, v_admin_id, NOW(), NOW(), NOW(), v_admin_id, v_admin_id
        );
    END IF;
    SELECT id INTO v_maint_id FROM manacommunity.vms_vendors WHERE community_id = v_comm_id AND slug = 'deccan-facility-services' LIMIT 1;

    -- 2. Fresh Vendor Capabilities
    INSERT INTO manacommunity.fresh_vendor_capability (
        vms_vendor_id, capability_type, status, approved_by_user_id, approved_at,
        fssai_license_number, fssai_valid_until, cold_storage_available, daily_capacity_units, created_by, updated_by
    ) VALUES
        (v_vendor_id,  'VEGETABLE_SUPPLIER',  'APPROVED', v_admin_id, NOW(), 'FSSAI-11223344556671', CURRENT_DATE + 365, false, 500, v_admin_id, v_admin_id),
        (v_batters_id, 'BATTER_MANUFACTURER', 'APPROVED', v_admin_id, NOW(), 'FSSAI-11223344556672', CURRENT_DATE + 365, true,  300, v_admin_id, v_admin_id),
        (v_dairy_id,   'DAIRY_VENDOR',        'APPROVED', v_admin_id, NOW(), 'FSSAI-11223344556675', CURRENT_DATE + 365, true,  400, v_admin_id, v_admin_id)
    ON CONFLICT (vms_vendor_id, capability_type) DO NOTHING;

    -- 3. Vendor Products & Variants
    IF NOT EXISTS (SELECT 1 FROM manacommunity.vendor_product WHERE product_code = 'BAT-IDL-1KG') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vendor_product;
        INSERT INTO manacommunity.vendor_product (
            id, created_at, created_by, updated_at, updated_by, brand, category, description,
            gst_rate, name, status, community_id, vendor_user_id, vms_vendor_id, product_type, community_only, weight_grams, product_code
        ) VALUES (
            v_next_id, NOW(), v_admin_id, NOW(), v_admin_id, 'Annapoorna', 'Batters', 'Traditional stone-ground fermented idly batter.',
            0.00, 'Traditional Stone-Ground Idly Batter 1kg', 'ACTIVE', v_comm_id, v_seller_id, v_batters_id, 'FOOD', false, 1000, 'BAT-IDL-1KG'
        );
    END IF;
    SELECT id INTO v_prod_id FROM manacommunity.vendor_product WHERE product_code = 'BAT-IDL-1KG' LIMIT 1;
    IF NOT EXISTS (SELECT 1 FROM manacommunity.vendor_product_variant WHERE sku = 'SKU-SEED-IDL-1K') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vendor_product_variant;
        INSERT INTO manacommunity.vendor_product_variant (
            id, created_at, created_by, updated_at, updated_by, default_community_price, is_active,
            mrp, pack_size, sku, variant_name, vendor_cost, product_id, member_price, bulk_min_qty, bulk_price, unit_of_measure
        ) VALUES (
            v_next_id, NOW(), v_admin_id, NOW(), v_admin_id, 70.00, true,
            85.00, '1kg', 'SKU-SEED-IDL-1K', '1kg Pouch', 50.00, v_prod_id, 68.00, 5, 62.00, 'kg'
        );
    END IF;

    IF NOT EXISTS (SELECT 1 FROM manacommunity.vendor_product WHERE product_code = 'BAT-MLT-1KG') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vendor_product;
        INSERT INTO manacommunity.vendor_product (
            id, created_at, created_by, updated_at, updated_by, brand, category, description,
            gst_rate, name, status, community_id, vendor_user_id, vms_vendor_id, product_type, community_only, weight_grams, product_code
        ) VALUES (
            v_next_id, NOW(), v_admin_id, NOW(), v_admin_id, 'Annapoorna', 'Batters', 'Multi-millet fermented dosa batter.',
            0.00, 'Multi-Millet Fermented Dosa Batter 1kg', 'ACTIVE', v_comm_id, v_seller_id, v_batters_id, 'FOOD', false, 1000, 'BAT-MLT-1KG'
        );
    END IF;
    SELECT id INTO v_prod_id FROM manacommunity.vendor_product WHERE product_code = 'BAT-MLT-1KG' LIMIT 1;
    IF NOT EXISTS (SELECT 1 FROM manacommunity.vendor_product_variant WHERE sku = 'SKU-SEED-MLT-1K') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vendor_product_variant;
        INSERT INTO manacommunity.vendor_product_variant (
            id, created_at, created_by, updated_at, updated_by, default_community_price, is_active,
            mrp, pack_size, sku, variant_name, vendor_cost, product_id, member_price, bulk_min_qty, bulk_price, unit_of_measure
        ) VALUES (
            v_next_id, NOW(), v_admin_id, NOW(), v_admin_id, 95.00, true,
            110.00, '1kg', 'SKU-SEED-MLT-1K', '1kg Pouch', 65.00, v_prod_id, 90.00, 5, 85.00, 'kg'
        );
    END IF;

    IF NOT EXISTS (SELECT 1 FROM manacommunity.vendor_product WHERE product_code = 'DRY-A2-1L') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vendor_product;
        INSERT INTO manacommunity.vendor_product (
            id, created_at, created_by, updated_at, updated_by, brand, category, description,
            gst_rate, name, status, community_id, vendor_user_id, vms_vendor_id, product_type, community_only, weight_grams, product_code
        ) VALUES (
            v_next_id, NOW(), v_admin_id, NOW(), v_admin_id, 'Coastal Dairy', 'Dairy', 'Fresh A2 cow milk in glass bottle.',
            0.00, 'Farm Fresh A2 Milk 1L', 'ACTIVE', v_comm_id, v_seller_id, v_dairy_id, 'FOOD', false, 1000, 'DRY-A2-1L'
        );
    END IF;
    SELECT id INTO v_prod_id FROM manacommunity.vendor_product WHERE product_code = 'DRY-A2-1L' LIMIT 1;
    IF NOT EXISTS (SELECT 1 FROM manacommunity.vendor_product_variant WHERE sku = 'SKU-SEED-A2-1L') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vendor_product_variant;
        INSERT INTO manacommunity.vendor_product_variant (
            id, created_at, created_by, updated_at, updated_by, default_community_price, is_active,
            mrp, pack_size, sku, variant_name, vendor_cost, product_id, member_price, bulk_min_qty, bulk_price, unit_of_measure
        ) VALUES (
            v_next_id, NOW(), v_admin_id, NOW(), v_admin_id, 90.00, true,
            95.00, '1L', 'SKU-SEED-A2-1L', '1L Glass Bottle', 72.00, v_prod_id, 88.00, 6, 84.00, 'L'
        );
    END IF;

    -- 4. VMS Purchase Orders
    IF NOT EXISTS (SELECT 1 FROM manacommunity.vms_purchase_orders WHERE po_number = 'PO-SEED-2026-001') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vms_purchase_orders;
        INSERT INTO manacommunity.vms_purchase_orders (
            id, community_id, vendor_id, po_number, status, total_amount, discount_amount, tax_amount, grand_total,
            delivery_date, delivery_address, payment_terms, approved_by, approved_at, created_by, updated_by, created_at, updated_at
        ) VALUES (
            v_next_id, v_comm_id, v_maint_id, 'PO-SEED-2026-001', 'APPROVED', 45000.00, 0.00, 8100.00, 53100.00,
            CURRENT_DATE + 7, 'Clubhouse Store Room, Lakshmi''s Emperia', 'Net 15', v_admin_id, NOW(), v_admin_id, v_admin_id, NOW(), NOW()
        );
    END IF;
    IF NOT EXISTS (SELECT 1 FROM manacommunity.vms_purchase_orders WHERE po_number = 'PO-SEED-2026-002') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.vms_purchase_orders;
        INSERT INTO manacommunity.vms_purchase_orders (
            id, community_id, vendor_id, po_number, status, total_amount, discount_amount, tax_amount, grand_total,
            delivery_date, delivery_address, payment_terms, created_by, updated_by, created_at, updated_at
        ) VALUES (
            v_next_id, v_comm_id, v_vendor_id, 'PO-SEED-2026-002', 'DRAFT', 12000.00, 500.00, 0.00, 11500.00,
            CURRENT_DATE + 3, 'Main Gate Receiving Bay, Lakshmi''s Emperia', 'Net 7', v_admin_id, v_admin_id, NOW(), NOW()
        );
    END IF;

    -- 5. Marketplace Listings (4 resident items)
    IF NOT EXISTS (SELECT 1 FROM manacommunity.marketplace_listings WHERE title = 'Seed: Ergonomic Mesh Office Chair' AND community_id = v_comm_id) THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.marketplace_listings;
        INSERT INTO manacommunity.marketplace_listings (
            id, category, condition, created_at, description, location, price, price_unit,
            status, title, transaction_mode, updated_at, visibility, available_quantity, community_id, seller_id, created_by, updated_by
        ) VALUES
            (v_next_id,     'Furniture',   'LIKE_NEW', NOW(), 'Barely used WFH ergonomic chair with lumbar support.', 'Block A - 101', 6500.00, 'INR', 'ACTIVE', 'Seed: Ergonomic Mesh Office Chair', 'CHAT_CALL', NOW(), 'COMMUNITY', 1, v_comm_id, v_seller_id, v_seller_id, v_seller_id),
            (v_next_id + 1, 'Sports Gear', 'GOOD',     NOW(), '21-speed hybrid bicycle, serviced last month.',         'Block B - 806', 8200.00, 'INR', 'ACTIVE', 'Seed: Hybrid Bicycle 21-Speed',     'IN_APP_PAYMENT', NOW(), 'COMMUNITY', 1, v_comm_id, v_buyer_id, v_buyer_id, v_buyer_id),
            (v_next_id + 2, 'Kids',        'NEW',      NOW(), 'Unopened LEGO STEM robotics starter box.',            'Block A - 101', 2800.00, 'INR', 'ACTIVE', 'Seed: Kids Robotics Starter Kit',   'CHAT_ONLY', NOW(), 'COMMUNITY', 1, v_comm_id, v_seller_id, v_seller_id, v_seller_id),
            (v_next_id + 3, 'Books',       'GOOD',     NOW(), 'Bundle of 10 JEE/CBSE reference books, free giveaway.', 'Block B - 806', 0.00,  'INR', 'ACTIVE', 'Seed: CBSE Reference Books Bundle', 'FREE', NOW(), 'COMMUNITY', 1, v_comm_id, v_buyer_id, v_buyer_id, v_buyer_id);
    END IF;

    -- 6. Commerce Orders (2 orders)
    IF NOT EXISTS (SELECT 1 FROM manacommunity.commerce_order WHERE order_number = 'ORD-SEED-2026-0001') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.commerce_order;
        INSERT INTO manacommunity.commerce_order (
            id, created_at, created_by, updated_at, updated_by, channel, delivery_address,
            delivery_fee, discount_amount, fulfillment_type, order_number, payment_method, payment_status,
            status, subtotal_amount, tax_amount, total_amount, vendor_name, buyer_id, seller_id, community_id, estimated_delivery_date
        ) VALUES
            (v_next_id,     NOW() - INTERVAL '2 days', v_buyer_id, NOW(), v_buyer_id, 'FOOD_DELIVERY', 'Block B, Flat 806', 0.00, 10.00, 'DOOR_DELIVERY', 'ORD-SEED-2026-0001', 'UPI', 'PAID', 'DELIVERED', 165.00, 0.00, 155.00, 'Annapoorna Traditional Batters', v_buyer_id, v_seller_id, v_comm_id, CURRENT_DATE - 1),
            (v_next_id + 1, NOW(),                     v_buyer_id, NOW(), v_buyer_id, 'MARKETPLACE',   'Block B, Flat 806', 0.00, 0.00,  'SELF_PICKUP',   'ORD-SEED-2026-0002', 'UPI', 'PENDING', 'CONFIRMED', 6500.00, 0.00, 6500.00, 'Resident Marketplace', v_buyer_id, v_seller_id, v_comm_id, CURRENT_DATE + 2);
    END IF;

    -- 7. Coupons
    IF NOT EXISTS (SELECT 1 FROM manacommunity.coupon WHERE code = 'SEEDWELCOME10') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.coupon;
        INSERT INTO manacommunity.coupon (
            id, code, description, discount_type, discount_value, max_discount_amount, min_booking_amount,
            max_uses, current_uses, is_active, community_id, valid_from, valid_to, created_at, updated_at
        ) VALUES
            (v_next_id,     'SEEDWELCOME10', '10% off first community order (test coupon)', 'PERCENTAGE', 10.00, 200.00, 500.00, 100, 3, true, v_comm_id, NOW() - INTERVAL '10 days', NOW() + INTERVAL '90 days', NOW(), NOW()),
            (v_next_id + 1, 'SEEDFLAT50',    'Flat Rs 50 off Fresh morning basket',         'FIXED',      50.00,  50.00, 300.00, 200, 8, true, v_comm_id, NOW() - INTERVAL '5 days',  NOW() + INTERVAL '60 days', NOW(), NOW());
    END IF;
END $$;
