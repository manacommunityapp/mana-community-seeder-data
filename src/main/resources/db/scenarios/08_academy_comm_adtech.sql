-- =============================================================================
-- Scenario 08: Academy Instructors/Programs, Partitioned Comm Chat & AdTech Campaigns
-- Reuses concepts from AcademyDataInitializer & adtech.ad_placements reference data.
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_admin_id BIGINT;
    v_u1 BIGINT; v_u2 BIGINT; v_u3 BIGINT;
    v_inst1 BIGINT; v_inst2 BIGINT;
    v_conv1 UUID := 'c1111111-1111-1111-1111-111111111101'::uuid;
    v_conv2 UUID := 'c1111111-1111-1111-1111-111111111102'::uuid;
    v_adv1  UUID := 'd1111111-1111-1111-1111-111111111101'::uuid;
    v_adv2  UUID := 'd1111111-1111-1111-1111-111111111102'::uuid;
    v_placement VARCHAR;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    SELECT id INTO v_u1 FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id INTO v_u2 FROM manacommunity.app_user WHERE email = 'priya.patel@gmail.com' LIMIT 1;
    SELECT id INTO v_u3 FROM manacommunity.app_user WHERE email = 'ramesh@gmail.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL OR v_u1 IS NULL OR v_u2 IS NULL OR v_u3 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and users first.';
    END IF;

    -- 1. Academy Instructors
    INSERT INTO manacommunity.academy_instructor (
        community_id, user_id, full_name, email, profession, bio, tower, flat_number,
        skills, experience_years, status, total_sessions, total_learners, average_rating, review_count, approved_by, approved_at
    ) VALUES
        (v_comm_id, v_u1, 'Sandeep Kamarapu', 'sandeep60.kamarapu@gmail.com', 'Principal Software Engineer',
         '12+ years building distributed cloud microservices.', 'Block B', '806', 'Java, Spring Boot, AWS, Kubernetes', 12, 'APPROVED', 14, 112, 4.90, 48, v_admin_id, NOW() - INTERVAL '90 days'),
        (v_comm_id, v_u2, 'Priya Patel', 'priya.patel@gmail.com', 'Certified Yoga Instructor (RYS 500)',
         'Morning Hatha & Vinyasa yoga sessions for residents.', 'Block A', '102', 'Hatha Yoga, Pranayama, Meditation', 8, 'APPROVED', 28, 240, 5.00, 92, v_admin_id, NOW() - INTERVAL '120 days')
    ON CONFLICT (community_id, user_id) DO NOTHING;

    SELECT id INTO v_inst1 FROM manacommunity.academy_instructor WHERE community_id = v_comm_id AND user_id = v_u1;
    SELECT id INTO v_inst2 FROM manacommunity.academy_instructor WHERE community_id = v_comm_id AND user_id = v_u2;

    -- 2. Academy Programs
    IF NOT EXISTS (SELECT 1 FROM manacommunity.academy_program WHERE community_id = v_comm_id AND title = 'Weekend Spring Boot & Microservices Lab') THEN
        INSERT INTO manacommunity.academy_program (
            community_id, title, description, category, status, instructor_id, instructor_name,
            max_seats, enrolled_count, fee, start_date, end_date, schedule_text, learning_type, level, mode, location, certificate_enabled
        ) VALUES
            (v_comm_id, 'Weekend Spring Boot & Microservices Lab', 'Hands-on backend workshop covering REST, JPA, and Docker.', 'TECH', 'OPEN', v_inst1, 'Sandeep Kamarapu', 25, 12, 499.00, CURRENT_DATE + 7, CURRENT_DATE + 28, 'Sat 10:00 AM', 'WORKSHOP', 'INTERMEDIATE', 'IN_PERSON', 'Clubhouse Study Room', true),
            (v_comm_id, 'Morning Hatha & Pranayama Batch', 'Guided 60-minute daily wellness practice.', 'FITNESS', 'OPEN', v_inst2, 'Priya Patel', 30, 22, 0.00, CURRENT_DATE, CURRENT_DATE + 60, 'Mon-Fri 06:30 AM', 'COURSE', 'ALL_LEVELS', 'IN_PERSON', 'Terrace Yoga Deck', false);
    END IF;

    -- 3. Communications: Conversations, Members & Partitioned Messages (2026_12)
    INSERT INTO manacommunity.comm_conversation (
        id, community_id, scope, type, title, description, created_by, last_message_seq, last_message_preview, last_message_at
    ) VALUES
        (v_conv1, v_comm_id, 'SINGLE_COMMUNITY', 'GROUP', 'Seed: Executive Committee', 'Core committee coordination channel', v_admin_id, 2, 'Agenda finalized for Q4 GBM.', NOW()),
        (v_conv2, v_comm_id, 'SINGLE_COMMUNITY', 'DIRECT', NULL, NULL, v_u1, 2, 'See you at the badminton court at 7!', NOW())
    ON CONFLICT (id) DO NOTHING;

    INSERT INTO manacommunity.comm_conversation_member (id, conversation_id, user_id, role, last_delivered_seq, last_read_seq) VALUES
        ('c2222222-2222-2222-2222-222222222201'::uuid, v_conv1, v_admin_id, 'ADMIN',  2, 2),
        ('c2222222-2222-2222-2222-222222222202'::uuid, v_conv1, v_u1,       'MEMBER', 2, 1),
        ('c2222222-2222-2222-2222-222222222203'::uuid, v_conv2, v_u1,       'MEMBER', 2, 2),
        ('c2222222-2222-2222-2222-222222222204'::uuid, v_conv2, v_u3,       'MEMBER', 2, 2)
    ON CONFLICT (conversation_id, user_id) DO NOTHING;

    INSERT INTO manacommunity.comm_message_2026_12 (id, created_at, conversation_id, seq_no, sender_id, message_type, content) VALUES
        ('c3333333-3333-3333-3333-333333333301'::uuid, TIMESTAMP '2026-12-26 09:00:00', v_conv1, 1, v_admin_id, 'TEXT', 'Welcome everyone to the Q4 committee sync.'),
        ('c3333333-3333-3333-3333-333333333302'::uuid, TIMESTAMP '2026-12-26 09:05:00', v_conv1, 2, v_u1,       'TEXT', 'Agenda finalized for Q4 GBM.'),
        ('c3333333-3333-3333-3333-333333333303'::uuid, TIMESTAMP '2026-12-26 10:00:00', v_conv2, 1, v_u1,       'TEXT', 'Up for a doubles match this evening?'),
        ('c3333333-3333-3333-3333-333333333304'::uuid, TIMESTAMP '2026-12-26 10:02:00', v_conv2, 2, v_u3,       'TEXT', 'See you at the badminton court at 7!')
    ON CONFLICT DO NOTHING;

    -- 4. AdTech Advertisers, Campaigns & Community Inventory
    IF NOT EXISTS (SELECT 1 FROM adtech.ad_advertisers WHERE advertiser_id = v_adv1) THEN
        INSERT INTO adtech.ad_advertisers (advertiser_id, company_name, brand_name, contact_name, contact_email, contact_phone, business_category, status) VALUES
            (v_adv1, 'Deccan Fresh Foods Pvt Ltd', 'Deccan Fresh', 'Anil Kumar', 'ads@deccanfresh.example', '9848099111', 'GROCERY', 'APPROVED'),
            (v_adv2, 'Glow Dental Care LLP',       'Glow Dental',  'Dr. Sneha',  'marketing@glowdental.example', '9848099222', 'HEALTHCARE', 'PROSPECT');
    END IF;

    IF NOT EXISTS (SELECT 1 FROM adtech.ad_campaigns WHERE campaign_id = 'd2222222-2222-2222-2222-222222222201'::uuid) THEN
        INSERT INTO adtech.ad_campaigns (
            campaign_id, tenant_id, brand_id, brand_name, name, total_budget_paise, cpm_paise,
            status, start_at, end_at, advertiser_id, objective
        ) VALUES
            ('d2222222-2222-2222-2222-222222222201'::uuid, v_comm_id, 'BR-DECCAN', 'Deccan Fresh', 'Winter Organic Basket Launch', 5000000, 15000, 'ACTIVE', NOW() - INTERVAL '2 days', NOW() + INTERVAL '28 days', v_adv1, 'CONVERSIONS'),
            ('d2222222-2222-2222-2222-222222222202'::uuid, v_comm_id, 'BR-GLOW',   'Glow Dental',  'Family Dental Checkup Camp',   2500000, 12000, 'DRAFT',  NOW() + INTERVAL '5 days', NOW() + INTERVAL '35 days', v_adv2, 'AWARENESS');
    END IF;

    SELECT placement_id INTO v_placement FROM adtech.ad_placements LIMIT 1;
    IF v_placement IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM adtech.ad_community_inventory WHERE community_id = v_comm_id AND placement_id = v_placement
    ) THEN
        INSERT INTO adtech.ad_community_inventory (community_id, placement_id, participation_status, minimum_cpm_paise, available_from, available_until) VALUES
            (v_comm_id, v_placement, 'OPTED_IN', 10000, NOW() - INTERVAL '5 days', NOW() + INTERVAL '90 days');
    END IF;
END $$;
