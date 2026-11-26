-- ============================================================================
-- seed_tournament_registrations.sql
-- Seeds comprehensive registrations for all events in 'LE Emperians Sports fest 2K26'
-- Includes:
--   - Self registrations (direct community residents)
--   - Family members (Spouse, Sons, Daughters across age brackets)
--   - Singles format (match_type = 'SINGLES')
--   - Doubles format (match_type = 'DOUBLES') with confirmed partner linkages
--   - Team format (match_type = 'TEAM') for Cricket, Volleyball, Basketball
--   - At least 26-28 members for EVERY sports event (satisfying >= 25 members)
-- ============================================================================

DO $$
DECLARE
    tourn_id BIGINT;
    usr RECORD;
    ev RECORD;
    fmt RECORD;
    cat_id BIGINT;
    i INT := 1;
    reg_count INT;
    
    son_names TEXT[] := ARRAY['Aarav','Vihaan','Ishaan','Reyansh','Advik','Kabir','Dhruv','Pranav','Sai','Arjun','Anirudh','Karthik','Rohan','Teja','Nikhil','Manish','Karan','Deepak','Varun','Harsh','Tarun','Siddharth','Gourav','Abhishek','Vishal'];
    dau_names TEXT[] := ARRAY['Ananya','Diya','Saanvi','Kiara','Aditi','Kavya','Riya','Tanvi','Sneha','Isha','Meera','Anvi','Suhani','Harini','Shruti','Pooja','Neha','Kriti','Shreya','Radhika','Divya','Swati','Pallavi','Monica','Simran'];
    sp_names TEXT[] := ARRAY['Priya','Swati','Radhika','Sunita','Laxmi','Madhavi','Anuradha','Deepa','Geetha','Pavani','Sarala','Rekha','Padma','Bhavani','Sirisha','Aarti','Shweta','Kavita','Rashmi','Nidhi'];
    h_names TEXT[] := ARRAY['Srinivas','Rao','Prasad','Venkatesh','Mahesh','Naresh','Satish','Rajesh','Gopal','Subba Rao','Chandrasekhar','Ramana','Murthy','Babu','Sekhar','Suresh','Rajat','Bhupal','Nitin','Prashant'];
    roles_cricket TEXT[] := ARRAY['Top-order Batsman','Opening Bowler','Wicket-keeper Batsman','Middle-order Batsman','Spin All-Rounder','Fast All-Rounder','Finisher'];
    roles_volley TEXT[] := ARRAY['Outside Hitter / Spiker','Setter','Middle Blocker','Libero','Opposite Hitter','Universal'];
    roles_basket TEXT[] := ARRAY['Point Guard','Shooting Guard','Small Forward','Power Forward','Center'];
    team_names TEXT[] := ARRAY['Emperia Blasters','Emperia Strikers','Emperia Royals','Emperia Titans','Emperia Warriors','Emperia Challengers'];
BEGIN
    SELECT id INTO tourn_id FROM manacommunity.sports_tournament WHERE name = 'LE Emperians Sports fest 2K26';
    IF tourn_id IS NULL THEN
        RAISE EXCEPTION 'Tournament LE Emperians Sports fest 2K26 not found!';
    END IF;

    RAISE NOTICE 'Seeding registrations for tournament id: % (LE Emperians Sports fest 2K26)', tourn_id;

    -- ------------------------------------------------------------------------
    -- STEP 1: Ensure abundant family members exist in manacommunity.family_members
    -- ------------------------------------------------------------------------
    FOR usr IN (SELECT id, full_name, email, phone, block, flat_no, gender FROM manacommunity.app_user WHERE community_id = 2 AND id > 5 ORDER BY id LIMIT 100) LOOP
        -- Spouse
        IF NOT EXISTS (SELECT 1 FROM manacommunity.family_members WHERE user_id = usr.id AND relation = 'Spouse') THEN
            IF usr.gender = 'FEMALE' THEN
                INSERT INTO manacommunity.family_members (user_id, community_id, name, relation, age, gender, status, created_at, updated_at)
                VALUES (usr.id, 2, h_names[(i % array_length(h_names, 1)) + 1] || ' ' || split_part(usr.full_name, ' ', 2), 'Spouse', 35 + (i % 15), 'MALE', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
            ELSE
                INSERT INTO manacommunity.family_members (user_id, community_id, name, relation, age, gender, status, created_at, updated_at)
                VALUES (usr.id, 2, sp_names[(i % array_length(sp_names, 1)) + 1] || ' ' || split_part(usr.full_name, ' ', 2), 'Spouse', 32 + (i % 12), 'FEMALE', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
            END IF;
        END IF;

        -- Son (Kid/Youth: age 7-18)
        IF NOT EXISTS (SELECT 1 FROM manacommunity.family_members WHERE user_id = usr.id AND relation = 'Son') THEN
            INSERT INTO manacommunity.family_members (user_id, community_id, name, relation, age, gender, status, created_at, updated_at)
            VALUES (usr.id, 2, son_names[(i % array_length(son_names, 1)) + 1] || ' ' || split_part(usr.full_name, ' ', 2), 'Son', 7 + (i % 12), 'MALE', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
        END IF;

        -- Daughter (Kid/Youth: age 6-18)
        IF NOT EXISTS (SELECT 1 FROM manacommunity.family_members WHERE user_id = usr.id AND relation = 'Daughter') THEN
            INSERT INTO manacommunity.family_members (user_id, community_id, name, relation, age, gender, status, created_at, updated_at)
            VALUES (usr.id, 2, dau_names[(i % array_length(dau_names, 1)) + 1] || ' ' || split_part(usr.full_name, ' ', 2), 'Daughter', 6 + ((i * 3) % 13), 'FEMALE', 'ACTIVE', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
        END IF;

        i := i + 1;
    END LOOP;

    PERFORM setval('manacommunity.family_members_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM manacommunity.family_members), false);
    RAISE NOTICE 'Family members pool verified/seeded.';

    -- ------------------------------------------------------------------------
    -- STEP 2: Clear existing registrations for this tournament's events
    -- ------------------------------------------------------------------------
    DELETE FROM manacommunity.sports_event_registration 
    WHERE event_id IN (SELECT id FROM manacommunity.sports_event WHERE tournament_id = tourn_id);

    RAISE NOTICE 'Cleaned existing registrations for tournament % events.', tourn_id;

    -- ------------------------------------------------------------------------
    -- STEP 3: Iterate through every event and register at least 26-28 players
    -- ------------------------------------------------------------------------
    FOR ev IN (
        SELECT e.id, e.name, e.gender, e.min_age, e.max_age, e.sport_id,
               BOOL_OR(f.format = 'SINGLES') AS has_singles,
               BOOL_OR(f.format = 'DOUBLES') AS has_doubles,
               BOOL_OR(f.format = 'TEAM') AS has_team
        FROM manacommunity.sports_event e
        LEFT JOIN manacommunity.sports_event_format f ON e.id = f.event_id
        WHERE e.tournament_id = tourn_id
        GROUP BY e.id, e.name, e.gender, e.min_age, e.max_age, e.sport_id
        ORDER BY e.id
    ) LOOP
        -- Primary category
        SELECT category_id INTO cat_id FROM manacommunity.sports_event_category WHERE event_id = ev.id LIMIT 1;
        IF cat_id IS NULL THEN
            SELECT id INTO cat_id FROM manacommunity.sports_player_category LIMIT 1;
        END IF;

        reg_count := 0;

        -- Create a temporary table of eligible candidate pool for this event
        DROP TABLE IF EXISTS _candidates;
        CREATE TEMP TABLE _candidates (
            seq INT,
            user_id BIGINT,
            player_name VARCHAR(150),
            email VARCHAR(150),
            phone VARCHAR(50),
            flat_no VARCHAR(30),
            relation VARCHAR(50),
            family_member_id BIGINT,
            gender VARCHAR(20),
            age INT
        ) ON COMMIT DROP;

        -- Check if event is for kids/youth
        IF ev.name ILIKE '%U12%' OR ev.name ILIKE '%Under 12%' OR ev.name ILIKE '%Under 10%' OR ev.name ILIKE '%Kids%'
           OR ev.name ILIKE '%U15%' OR ev.name ILIKE '%U18%' OR ev.name ILIKE '%U19%' OR ev.name ILIKE '%12-19%' OR ev.name ILIKE '%Youth%' THEN
            -- Candidate pool from family_members (Sons & Daughters)
            INSERT INTO _candidates (seq, user_id, player_name, email, phone, flat_no, relation, family_member_id, gender, age)
            SELECT ROW_NUMBER() OVER (ORDER BY fm.id) AS seq,
                   u.id AS user_id,
                   fm.name AS player_name,
                   u.email,
                   COALESCE(u.phone, '9991000' || LPAD(u.id::text, 3, '0')) AS phone,
                   u.block || '-' || u.flat_no AS flat_no,
                   fm.relation,
                   fm.id AS family_member_id,
                   fm.gender,
                   COALESCE(fm.age, 12) AS age
            FROM manacommunity.family_members fm
            JOIN manacommunity.app_user u ON fm.user_id = u.id
            WHERE u.community_id = 2
              AND fm.relation IN ('Son', 'Daughter')
              AND (
                  (ev.gender = 'ALL')
                  OR (ev.gender = 'MALE' AND fm.gender = 'MALE')
                  OR (ev.gender = 'FEMALE' AND fm.gender = 'FEMALE')
              )
            LIMIT 40;
        ELSE
            -- Candidate pool for Adults (Mix of Self and Spouse)
            -- First Self:
            INSERT INTO _candidates (seq, user_id, player_name, email, phone, flat_no, relation, family_member_id, gender, age)
            SELECT ROW_NUMBER() OVER (ORDER BY u.id) AS seq,
                   u.id AS user_id,
                   u.full_name AS player_name,
                   u.email,
                   COALESCE(u.phone, '9991000' || LPAD(u.id::text, 3, '0')) AS phone,
                   u.block || '-' || u.flat_no AS flat_no,
                   'SELF' AS relation,
                   NULL::BIGINT AS family_member_id,
                   u.gender,
                   CASE WHEN ev.name ILIKE '%Senior%' OR ev.min_age >= 40 THEN 42 + (u.id % 12)::int ELSE 25 + (u.id % 15)::int END AS age
            FROM manacommunity.app_user u
            WHERE u.community_id = 2
              AND (
                  (ev.gender = 'ALL')
                  OR (ev.gender = 'MALE' AND u.gender = 'MALE')
                  OR (ev.gender = 'FEMALE' AND u.gender = 'FEMALE')
              )
            LIMIT 25;

            -- Then Spouses to fill up to 40 candidates:
            INSERT INTO _candidates (seq, user_id, player_name, email, phone, flat_no, relation, family_member_id, gender, age)
            SELECT (SELECT COALESCE(MAX(seq), 0) FROM _candidates) + ROW_NUMBER() OVER (ORDER BY fm.id) AS seq,
                   u.id AS user_id,
                   fm.name AS player_name,
                   u.email,
                   COALESCE(u.phone, '9991000' || LPAD(u.id::text, 3, '0')) AS phone,
                   u.block || '-' || u.flat_no AS flat_no,
                   'Spouse' AS relation,
                   fm.id AS family_member_id,
                   fm.gender,
                   CASE WHEN ev.name ILIKE '%Senior%' OR ev.min_age >= 40 THEN 41 + (fm.id % 10)::int ELSE 26 + (fm.id % 12)::int END AS age
            FROM manacommunity.family_members fm
            JOIN manacommunity.app_user u ON fm.user_id = u.id
            WHERE u.community_id = 2
              AND fm.relation = 'Spouse'
              AND (
                  (ev.gender = 'ALL')
                  OR (ev.gender = 'MALE' AND fm.gender = 'MALE')
                  OR (ev.gender = 'FEMALE' AND fm.gender = 'FEMALE')
              )
              AND u.id NOT IN (SELECT user_id FROM _candidates WHERE relation = 'SELF')
            LIMIT 15;
        END IF;

        -- CASE A: Event has BOTH SINGLES and DOUBLES
        IF ev.has_singles AND ev.has_doubles THEN
            -- 14 Singles:
            SELECT id INTO fmt FROM manacommunity.sports_event_format WHERE event_id = ev.id AND format = 'SINGLES' LIMIT 1;
            INSERT INTO manacommunity.sports_event_registration (
                event_id, community_id, user_id, category_id, format_id, match_type, player_name,
                email, phone, flat_number, age, relation, family_member_id, status, registration_source,
                is_external_guest, captain_nomination, captain_confirmation, registered_at, updated_at
            )
            SELECT ev.id, 2, c.user_id, cat_id, fmt.id, 'SINGLES', c.player_name,
                   c.email, c.phone, c.flat_no, c.age, c.relation, c.family_member_id,
                   'CONFIRMED', 'MANA_NATIVE', false, false, false,
                   TIMESTAMP '2026-11-03 09:00:00' + (c.seq * INTERVAL '30 minutes'),
                   TIMESTAMP '2026-11-03 09:00:00' + (c.seq * INTERVAL '30 minutes')
            FROM _candidates c
            WHERE c.seq <= 14;

            -- 14 Doubles (7 paired pairs = seq 15..28):
            SELECT id INTO fmt FROM manacommunity.sports_event_format WHERE event_id = ev.id AND format = 'DOUBLES' LIMIT 1;
            -- Pair (15, 16), (17, 18), ..., (27, 28)
            INSERT INTO manacommunity.sports_event_registration (
                event_id, community_id, user_id, category_id, format_id, match_type, player_name,
                email, phone, flat_number, age, relation, family_member_id,
                partner_user_id, partner_family_member_id, partner_confirmation_status, partner_confirmed_at,
                status, registration_source, is_external_guest, captain_nomination, captain_confirmation,
                registered_at, updated_at
            )
            SELECT ev.id, 2, p1.user_id, cat_id, fmt.id, 'DOUBLES', p1.player_name,
                   p1.email, p1.phone, p1.flat_no, p1.age, p1.relation, p1.family_member_id,
                   p2.user_id, p2.family_member_id, 'CONFIRMED', TIMESTAMP '2026-11-04 12:00:00',
                   'CONFIRMED', 'MANA_NATIVE', false, false, false,
                   TIMESTAMP '2026-11-04 10:00:00' + (p1.seq * INTERVAL '20 minutes'),
                   TIMESTAMP '2026-11-04 12:00:00'
            FROM _candidates p1
            JOIN _candidates p2 ON (p1.seq % 2 = 1 AND p2.seq = p1.seq + 1) OR (p1.seq % 2 = 0 AND p2.seq = p1.seq - 1)
            WHERE p1.seq BETWEEN 15 AND 28;

        -- CASE B: Event has DOUBLES ONLY
        ELSIF ev.has_doubles THEN
            SELECT id INTO fmt FROM manacommunity.sports_event_format WHERE event_id = ev.id AND format = 'DOUBLES' LIMIT 1;
            -- 28 Doubles (14 pairs = seq 1..28):
            INSERT INTO manacommunity.sports_event_registration (
                event_id, community_id, user_id, category_id, format_id, match_type, player_name,
                email, phone, flat_number, age, relation, family_member_id,
                partner_user_id, partner_family_member_id, partner_confirmation_status, partner_confirmed_at,
                status, registration_source, is_external_guest, captain_nomination, captain_confirmation,
                registered_at, updated_at
            )
            SELECT ev.id, 2, p1.user_id, cat_id, fmt.id, 'DOUBLES', p1.player_name,
                   p1.email, p1.phone, p1.flat_no, p1.age, p1.relation, p1.family_member_id,
                   p2.user_id, p2.family_member_id, 'CONFIRMED', TIMESTAMP '2026-11-04 12:00:00',
                   'CONFIRMED', 'MANA_NATIVE', false, false, false,
                   TIMESTAMP '2026-11-04 10:00:00' + (p1.seq * INTERVAL '20 minutes'),
                   TIMESTAMP '2026-11-04 12:00:00'
            FROM _candidates p1
            JOIN _candidates p2 ON (p1.seq % 2 = 1 AND p2.seq = p1.seq + 1) OR (p1.seq % 2 = 0 AND p2.seq = p1.seq - 1)
            WHERE p1.seq <= 28;

        -- CASE C: Event has TEAM format (Cricket, Volleyball, Basketball)
        ELSIF ev.has_team THEN
            SELECT id INTO fmt FROM manacommunity.sports_event_format WHERE event_id = ev.id AND format = 'TEAM' LIMIT 1;
            -- 28 Team players
            INSERT INTO manacommunity.sports_event_registration (
                event_id, community_id, user_id, category_id, format_id, match_type, player_name,
                email, phone, flat_number, age, relation, family_member_id,
                proposed_team_name, role, status, registration_source,
                is_external_guest, captain_nomination, captain_confirmation, registered_at, updated_at
            )
            SELECT ev.id, 2, c.user_id, cat_id, fmt.id, 'TEAM', c.player_name,
                   c.email, c.phone, c.flat_no, c.age, c.relation, c.family_member_id,
                   team_names[(c.seq % array_length(team_names, 1)) + 1],
                   CASE 
                       WHEN ev.name ILIKE '%Cricket%' THEN roles_cricket[(c.seq % array_length(roles_cricket, 1)) + 1]
                       WHEN ev.name ILIKE '%Volley%' THEN roles_volley[(c.seq % array_length(roles_volley, 1)) + 1]
                       ELSE roles_basket[(c.seq % array_length(roles_basket, 1)) + 1]
                   END,
                   'CONFIRMED', 'MANA_NATIVE', false,
                   (c.seq % 7 = 1), (c.seq % 7 = 1),
                   TIMESTAMP '2026-11-03 10:00:00' + (c.seq * INTERVAL '30 minutes'),
                   TIMESTAMP '2026-11-03 10:00:00' + (c.seq * INTERVAL '30 minutes')
            FROM _candidates c
            WHERE c.seq <= 28;

        -- CASE D: Event has SINGLES format only (Chess, Skating, etc.)
        ELSE
            SELECT id INTO fmt FROM manacommunity.sports_event_format WHERE event_id = ev.id AND format = 'SINGLES' LIMIT 1;
            -- 28 Singles
            INSERT INTO manacommunity.sports_event_registration (
                event_id, community_id, user_id, category_id, format_id, match_type, player_name,
                email, phone, flat_number, age, relation, family_member_id, status, registration_source,
                is_external_guest, captain_nomination, captain_confirmation, registered_at, updated_at
            )
            SELECT ev.id, 2, c.user_id, cat_id, fmt.id, 'SINGLES', c.player_name,
                   c.email, c.phone, c.flat_no, c.age, c.relation, c.family_member_id,
                   'CONFIRMED', 'MANA_NATIVE', false, false, false,
                   TIMESTAMP '2026-11-03 09:00:00' + (c.seq * INTERVAL '30 minutes'),
                   TIMESTAMP '2026-11-03 09:00:00' + (c.seq * INTERVAL '30 minutes')
            FROM _candidates c
            WHERE c.seq <= 28;
        END IF;

        -- Check total in db for this event
        SELECT COUNT(*) INTO reg_count FROM manacommunity.sports_event_registration WHERE event_id = ev.id;
        RAISE NOTICE 'Event ID % (%) -> % registrations seeded.', ev.id, ev.name, reg_count;

    END LOOP;

    -- Resynchronize registration sequence
    PERFORM setval('manacommunity.sports_event_registration_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM manacommunity.sports_event_registration), false);
    RAISE NOTICE '✓ Sequence manacommunity.sports_event_registration_id_seq synchronized successfully.';
END $$;
