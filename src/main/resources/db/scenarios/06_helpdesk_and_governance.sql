-- =============================================================================
-- Scenario 06: Helpdesk (Categories, SLA Rules, Tickets) & Governance (Meetings, Proposals, Resolutions)
-- Idempotent: safe to run multiple times against mana_test.
-- =============================================================================

DO $$
DECLARE
    v_comm_id  BIGINT;
    v_admin_id BIGINT;
    v_r1 BIGINT; v_r2 BIGINT; v_r3 BIGINT;
    v_next_id  BIGINT;
BEGIN
    SELECT id INTO v_comm_id FROM manacommunity.community WHERE invite_code = 'LE-MY-HYD' LIMIT 1;
    SELECT id INTO v_admin_id FROM manacommunity.app_user WHERE email = 'admin@manacommunity.com' LIMIT 1;
    SELECT id INTO v_r1 FROM manacommunity.app_user WHERE email = 'sandeep60.kamarapu@gmail.com' LIMIT 1;
    SELECT id INTO v_r2 FROM manacommunity.app_user WHERE email = 'rahul.sharma@gmail.com' LIMIT 1;
    SELECT id INTO v_r3 FROM manacommunity.app_user WHERE email = 'priya.patel@gmail.com' LIMIT 1;
    IF v_comm_id IS NULL OR v_admin_id IS NULL OR v_r1 IS NULL THEN
        RAISE EXCEPTION 'Prerequisite missing: seed community and users first.';
    END IF;

    -- 1. Helpdesk Categories
    INSERT INTO manacommunity.helpdesk_category (community_id, name, base_category, department, active) VALUES
        (v_comm_id, 'Plumbing & Water',     'PLUMBING',    'Maintenance', true),
        (v_comm_id, 'Electrical & Power',   'ELECTRICAL',  'Maintenance', true),
        (v_comm_id, 'Lift & Elevator',      'ELEVATOR',    'Technical',   true),
        (v_comm_id, 'Gate & Security',      'SECURITY',    'Security',    true),
        (v_comm_id, 'Housekeeping & Waste', 'CLEANLINESS', 'Housekeeping',true)
    ON CONFLICT (community_id, name) DO NOTHING;

    -- 2. Helpdesk SLA Rules
    IF NOT EXISTS (SELECT 1 FROM manacommunity.helpdesk_sla_rule WHERE community_id = v_comm_id) THEN
        SELECT COALESCE(MAX(id), 0) + 1 INTO v_next_id FROM manacommunity.helpdesk_sla_rule;
        INSERT INTO manacommunity.helpdesk_sla_rule (
            id, community_id, category, priority, resolution_time_hours, escalation_level1_hours, escalation_level2_hours, is_active, created_at, updated_at
        ) VALUES
            (v_next_id,     v_comm_id, 'ELECTRICAL', 'CRITICAL',  4,  2,  3, true, NOW(), NOW()),
            (v_next_id + 1, v_comm_id, 'PLUMBING',   'HIGH',     12,  6, 10, true, NOW(), NOW()),
            (v_next_id + 2, v_comm_id, 'ELEVATOR',   'CRITICAL',  2,  1,  2, true, NOW(), NOW()),
            (v_next_id + 3, v_comm_id, 'CLEANLINESS','MEDIUM',   24, 12, 20, true, NOW(), NOW());
    END IF;

    -- 3. Helpdesk Tickets (5 tickets across lifecycle states)
    INSERT INTO manacommunity.helpdesk_ticket (
        id, ticket_number, community_id, raised_by, assigned_to, category, priority, status,
        subject, description, sla_status, is_escalated, escalation_level, resident_signoff,
        reopen_count, urgency_score, location_area, department, created_at, updated_at, created_by, updated_by
    )
    SELECT
        (SELECT COALESCE(MAX(id), 0) FROM manacommunity.helpdesk_ticket) + row_number() OVER (),
        t.num, v_comm_id, t.raised, v_admin_id, t.cat, t.prio, t.st,
        t.subj, t.descr, t.sla, false, 0, (t.st = 'CLOSED'),
        0, t.urg, t.loc, t.dept, NOW() - t.age, NOW(), t.raised, v_admin_id
    FROM (VALUES
        ('TKT-SEED-001', v_r1, 'PLUMBING',    'HIGH',     'OPEN',        'Water seepage in Block B corridor', 'Minor seepage observed near lift lobby 8th floor.', 'ON_TRACK', 75, 'Block B 8F', 'Maintenance', INTERVAL '4 hours'),
        ('TKT-SEED-002', v_r2, 'ELECTRICAL',  'CRITICAL', 'IN_PROGRESS', 'Parking level B1 lights flickering', 'Three LED tube fixtures blinking near slot B1-14.', 'AT_RISK', 90, 'Basement 1', 'Maintenance', INTERVAL '1 day'),
        ('TKT-SEED-003', v_r3, 'CLEANLINESS', 'LOW',      'RESOLVED',    'Missed wet waste pickup',            'Morning garbage pickup skipped Flat A-102.',         'ON_TRACK', 30, 'Block A 1F', 'Housekeeping', INTERVAL '2 days'),
        ('TKT-SEED-004', v_r1, 'ELEVATOR',    'HIGH',     'CLOSED',      'Lift 2 door sensor delay',           'Door takes extra 8 seconds to close smoothly.',      'ON_TRACK', 70, 'Block B L2', 'Technical',    INTERVAL '5 days'),
        ('TKT-SEED-005', v_r2, 'PARKING',     'MEDIUM',   'OPEN',        'Unauthorized vehicle in visitor bay','Sedan parked overnight without visitor pass.',       'ON_TRACK', 50, 'Main Gate',  'Security',     INTERVAL '6 hours')
    ) AS t(num, raised, cat, prio, st, subj, descr, sla, urg, loc, dept, age)
    WHERE NOT EXISTS (SELECT 1 FROM manacommunity.helpdesk_ticket ht WHERE ht.ticket_number = t.num);

    -- 4. Governance Meetings
    IF NOT EXISTS (SELECT 1 FROM manacommunity.community_meeting WHERE community_id = v_comm_id AND title = 'Seed: Q4 2026 General Body Meeting') THEN
        INSERT INTO manacommunity.community_meeting (community_id, type, title, description, meeting_date, meeting_time, location, status, quorum_required, created_by, updated_by) VALUES
            (v_comm_id, 'GBM', 'Seed: Q4 2026 General Body Meeting', 'Review solar rooftop proposal, FY2026-27 budget, and sports fest report.', CURRENT_DATE + 14, TIME '10:30', 'Clubhouse Banquet Hall', 'UPCOMING', 60, v_admin_id, v_admin_id),
            (v_comm_id, 'MC',  'Seed: December MC Review Meeting',   'Monthly vendor SLA review and EV charger rollout update.', CURRENT_DATE - 10, TIME '19:00', 'Conference Room 1', 'COMPLETED', 10, v_admin_id, v_admin_id);
    END IF;

    -- 5. Governance Proposals
    IF NOT EXISTS (SELECT 1 FROM manacommunity.community_proposal WHERE community_id = v_comm_id AND title = 'Seed: Rooftop Solar Phase-2 Installation') THEN
        INSERT INTO manacommunity.community_proposal (community_id, submitted_by_user_id, title, description, category, type, estimated_cost, support_threshold, status, created_by, updated_by) VALUES
            (v_comm_id, v_r1, 'Seed: Rooftop Solar Phase-2 Installation', 'Add 120 kW solar array on Towers C & D to reduce common area electricity bills by 35%.', 'INFRASTRUCTURE', 'PROPOSAL', 'Rs 48,00,000', 50, 'VOTING_OPEN', v_r1, v_admin_id),
            (v_comm_id, v_r2, 'Seed: Dedicated EV Fast-Charging Bays',    'Install 6 shared 7.4kW EV chargers in Basement 1 visitor zone.', 'AMENITIES', 'PROPOSAL', 'Rs 6,50,000', 40, 'SUBMITTED', v_r2, v_admin_id),
            (v_comm_id, v_r3, 'Seed: Children Play Area Soft Turf Upgrade','Replace aging rubber mats with shock-absorbing synthetic turf.', 'AMENITIES', 'PROPOSAL', 'Rs 4,20,000', 30, 'APPROVED', v_r3, v_admin_id);
    END IF;

    -- 6. Governance Resolutions
    IF NOT EXISTS (SELECT 1 FROM manacommunity.community_resolution WHERE community_id = v_comm_id AND resolution_number = 'RES-SEED-2026-01') THEN
        INSERT INTO manacommunity.community_resolution (
            community_id, resolution_number, title, meeting_reference, passed_date, category, approved_budget,
            status, for_votes, against_votes, abstained_votes, presiding_officer, created_by, updated_by
        ) VALUES
            (v_comm_id, 'RES-SEED-2026-01', 'Adoption of Digital Visitor Gate Pass Mandate', 'GBM-2026-Q3', CURRENT_DATE - 60, 'SECURITY', 'Rs 1,20,000', 'PASSED', 142, 12, 8, 'Sunil Kanthala', v_admin_id, v_admin_id),
            (v_comm_id, 'RES-SEED-2026-02', 'Approval of Sports Fest 2K26 Sponsorship Policy', 'MC-2026-10',  CURRENT_DATE - 30, 'EVENTS',   'Rs 3,50,000', 'PASSED', 9, 0, 1, 'Ramesh Korlakunta', v_admin_id, v_admin_id);
    END IF;
END $$;
