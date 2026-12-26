-- =============================================================================
-- Scenario 10: Community Events & Social Feed (Posts + Comments)
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_admin_id BIGINT;
    v_u1 BIGINT; v_u2 BIGINT; v_u3 BIGINT;
    v_post_id  BIGINT;
    v_next_id  BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    SELECT id INTO v_u1 FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id INTO v_u2 FROM manacommunity.app_user WHERE email = 'priya.patel@gmail.com' LIMIT 1;
    SELECT id INTO v_u3 FROM manacommunity.app_user WHERE email = 'ramesh@gmail.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL OR v_u1 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and users first.';
    END IF;

    -- 1. Community Events
    IF NOT EXISTS (SELECT 1 FROM manacommunity.community_event WHERE community_id = v_comm_id AND title = 'Seed: New Year Eve Cultural Gala 2027') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.community_event;
        INSERT INTO manacommunity.community_event (
            id, community_id, title, description, type, status, location_type, venue, city,
            price_type, price, capacity, max_attendees, start_date, end_date, start_time, end_time,
            organizer_name, organizer_contact, created_by, created_at, updated_at
        ) VALUES
            (v_next_id,     v_comm_id, 'Seed: New Year Eve Cultural Gala 2027', 'Live music, kids talent show, and community dinner at the central lawn.', 'CULTURAL', 'PUBLISHED', 'IN_PERSON', 'Central Lawn', 'Hyderabad', 'PAID', 500.00, 300, 300, CURRENT_DATE + 5, CURRENT_DATE + 5, TIME '19:00', TIME '23:30', 'Cultural Committee', '8801357225', v_admin_id, NOW(), NOW()),
            (v_next_id + 1, v_comm_id, 'Seed: Sunday Community Clean-Up Drive', 'Eco-club plantation and dry-waste awareness walk across Blocks A-D.', 'FUNDRAISER', 'PUBLISHED', 'IN_PERSON', 'Main Gate Plaza', 'Hyderabad', 'FREE', 0.00, 100, 100, CURRENT_DATE + 9, CURRENT_DATE + 9, TIME '07:00', TIME '09:30', 'Eco Club', '8801357225', v_admin_id, NOW(), NOW()),
            (v_next_id + 2, v_comm_id, 'Seed: Solar & EV Charging Townhall', 'Online Q&A with vendor engineers on rooftop solar phase-2.', 'MEETING', 'PUBLISHED', 'ONLINE', 'Google Meet', 'Hyderabad', 'FREE', 0.00, 200, 200, CURRENT_DATE + 12, CURRENT_DATE + 12, TIME '18:00', TIME '19:30', 'MC Committee', '8801357225', v_admin_id, NOW(), NOW());
    END IF;

    -- 2. Social Feed Posts
    IF NOT EXISTS (SELECT 1 FROM manacommunity.post WHERE community_id = v_comm_id AND title = 'Seed: Water Tank Cleaning Schedule') THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.post;
        INSERT INTO manacommunity.post (
            id, community_id, user_id, post_type, priority, visibility, title, content,
            is_official, is_pinned, is_deleted, likes_count, comments_count, shares_count, bookmarks_count, views_count,
            created_at, updated_at
        ) VALUES
            (v_next_id,     v_comm_id, v_admin_id, 'ANNOUNCEMENT', 'HIGH',   'COMMUNITY', 'Seed: Water Tank Cleaning Schedule', 'Overhead tanks for Blocks A & B will be cleaned this Sunday 10 AM - 2 PM. Please store water in advance.', true,  true,  false, 24, 2, 5, 3, 180, NOW() - INTERVAL '2 days', NOW()),
            (v_next_id + 1, v_comm_id, v_u1,       'POLL',         'NORMAL', 'COMMUNITY', 'Seed: Preferred Timing for Yoga Batch', 'What morning slot works best for the terrace yoga batch?', false, false, false, 15, 0, 1, 0, 95, NOW() - INTERVAL '1 day', NOW()),
            (v_next_id + 2, v_comm_id, v_u2,       'APPRECIATION', 'LOW',    'COMMUNITY', 'Seed: Thanks to Security Team!', 'Appreciate the night shift guards for helping recover a misplaced parcel promptly.', false, false, false, 31, 0, 2, 1, 140, NOW() - INTERVAL '6 hours', NOW());

        v_post_id := v_next_id;
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.post_comment;
        INSERT INTO manacommunity.post_comment (
            id, post_id, user_id, content, is_accepted_answer, is_deleted, is_pinned, likes_count, replies_count, created_at, updated_at
        ) VALUES
            (v_next_id,     v_post_id, v_u1, 'Thanks for the early heads-up!', false, false, false, 4, 0, NOW() - INTERVAL '1 day', NOW()),
            (v_next_id + 1, v_post_id, v_u3, 'Noted, will inform Block B group.', false, false, false, 2, 0, NOW() - INTERVAL '20 hours', NOW());
    END IF;
END $$;
