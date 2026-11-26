-- ============================================================================
-- sports_events_sample_data.sql
-- 45 discrete sports sub-events from production dump with formats & categories
-- ============================================================================
DO $$
DECLARE
    le_comm_id INT;
    tourn_id INT;
    sunil_user_id INT;
    cur_event_id INT;
BEGIN
    SELECT id INTO le_comm_id FROM community WHERE invite_code = 'LE-MY-HYD';
    IF le_comm_id IS NULL THEN le_comm_id := 2; END IF;
    SELECT id INTO tourn_id FROM sports_tournament WHERE name = 'LE Emperians Sports fest 2K26';
    IF tourn_id IS NULL THEN tourn_id := 6; END IF;
    SELECT id INTO sunil_user_id FROM app_user WHERE email = 'kskreddy1989@gmail.com';

    -- Event #2: Badminton â€” U12 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 2) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (2, '2ec51dee-fbea-48c1-8f6d-a38a7b74e95f'::uuid, 'Badminton â€” U12 - Boys', 3, 1, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-25', 'ALL', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U12 - Boys', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'ALL', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 2;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 2;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 2);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 2, c.id FROM sports_player_category c WHERE c.name = 'Kid''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #3: Badminton â€” U12 - Girls-Singles
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 3) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (3, 'e21debb0-3edc-489a-b3d9-4bda6b752d04'::uuid, 'Badminton â€” U12 - Girls-Singles', 3, 1, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U12 - Girls-Singles', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 3;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 3;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 3);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 3, c.id FROM sports_player_category c WHERE c.name = 'Girl''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #6: Badminton â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 6) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (6, 'b8ffa7d9-3737-4817-8b94-708f20ac95ec'::uuid, 'Badminton â€” Mens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 19, 39, NULL, NULL, '1987-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Mens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 19, max_age = 39, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 6;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 6;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 6);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 6, c.id FROM sports_player_category c WHERE c.name = 'Men''s Above 19-39'
    ON CONFLICT DO NOTHING;
    -- Event #7: Badminton â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 7) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (7, 'f9f5c990-33cf-4aac-8e0a-8bb9b6c2d822'::uuid, 'Badminton â€” Womens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 20, 39, NULL, NULL, '1987-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Womens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 20, max_age = 39, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 7;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 7;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 7);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 7, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 19-40'
    ON CONFLICT DO NOTHING;
    -- Event #8: Badminton â€” Senior Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 8) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (8, '1b1ee86a-a146-4617-ae49-740213bd2860'::uuid, 'Badminton â€” Senior Mens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 40, 50, NULL, NULL, '1976-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Senior Mens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 40, max_age = 50, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 8;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 8;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 8);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 8, c.id FROM sports_player_category c WHERE c.name = 'Men''s Above 39'
    ON CONFLICT DO NOTHING;
    -- Event #9: Badminton â€” Senior Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 9) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (9, 'f5427420-fd95-4e96-8218-aaeafe0b0916'::uuid, 'Badminton â€” Senior Womens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 40, 60, NULL, NULL, '1966-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Senior Womens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 40, max_age = 60, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 9;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 9;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 9);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 9, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 40'
    ON CONFLICT DO NOTHING;
    -- Event #12: Badminton â€” U19 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 12) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (12, '7d888f84-1fa4-43a9-a136-56100933df0e'::uuid, 'Badminton â€” U19 - Boys', 3, 1, le_comm_id, tourn_id, sunil_user_id, 12, 18, NULL, NULL, '2008-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U19 - Boys', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 18, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 12;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 12;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 12);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 12, c.id FROM sports_player_category c WHERE c.name = 'Boy''s Under 19'
    ON CONFLICT DO NOTHING;
    -- Event #13: Badminton â€” U19 - Girls-Doubles
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 13) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (13, 'f3ef497a-f580-4f29-b306-5356178464db'::uuid, 'Badminton â€” U19 - Girls-Doubles', 3, 1, le_comm_id, tourn_id, sunil_user_id, 12, 19, NULL, NULL, '2007-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U19 - Girls-Doubles', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 19, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 13;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 13;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 13);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 13, c.id FROM sports_player_category c WHERE c.name = 'Girl''s 12-19'
    ON CONFLICT DO NOTHING;
    -- Event #15: Badminton â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 15) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (15, '49ff6d2c-755b-43dd-98fc-dca293d7107f'::uuid, 'Badminton â€” Womens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 20, 39, NULL, NULL, '1987-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Womens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 20, max_age = 39, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 15;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 15;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 15);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 15, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 19-40'
    ON CONFLICT DO NOTHING;
    -- Event #17: Table Tennis â€” U12 -  Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 17) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (17, '08bc9ca3-5adf-491f-9eab-2a2988de5510'::uuid, 'Table Tennis â€” U12 -  Girls', 28, 2, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-25', 'ALL', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U12 -  Girls', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'ALL', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 17;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 17;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 17);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 17, c.id FROM sports_player_category c WHERE c.name = 'Kid''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #18: Table Tennis â€” U19 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 18) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (18, 'cfb65b7a-1e41-412b-a210-17ce8b04e498'::uuid, 'Table Tennis â€” U19 - Boys', 28, 2, le_comm_id, tourn_id, sunil_user_id, 12, 18, NULL, NULL, '2008-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U19 - Boys', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 18, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 18;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 18;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 18);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 18, c.id FROM sports_player_category c WHERE c.name = 'Boy''s Under 19'
    ON CONFLICT DO NOTHING;
    -- Event #19: Table Tennis â€” U19 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 19) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (19, 'f511fcb2-f689-4f57-8f50-5deff74dad4e'::uuid, 'Table Tennis â€” U19 - Girls', 28, 2, le_comm_id, tourn_id, sunil_user_id, 12, 18, NULL, NULL, '2008-01-25', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U19 - Girls', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 18, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 19;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 19;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 19);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 19, c.id FROM sports_player_category c WHERE c.name = 'Girl''s Under 19'
    ON CONFLICT DO NOTHING;
    -- Event #20: Table Tennis â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 20) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (20, '5d7e6191-34c3-418e-b99c-dd87e5239795'::uuid, 'Table Tennis â€” Mens', 28, 2, le_comm_id, tourn_id, sunil_user_id, 19, 100, NULL, NULL, '1926-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” Mens', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 19, max_age = 100, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 20;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 20;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 20);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 20, c.id FROM sports_player_category c WHERE c.name = 'Men''s 19+'
    ON CONFLICT DO NOTHING;
    -- Event #21: Table Tennis â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 21) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (21, '95c49793-b6d1-44b3-8881-2f2f7654f1f3'::uuid, 'Table Tennis â€” Womens', 28, 2, le_comm_id, tourn_id, sunil_user_id, 19, 50, NULL, NULL, '1976-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” Womens', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 19, max_age = 50, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 21;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 21;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 21);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 21, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 19'
    ON CONFLICT DO NOTHING;
    -- Event #22: Table Tennis â€” U12 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 22) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (22, '9c53ba29-c484-4846-8fb7-4e717dfbac29'::uuid, 'Table Tennis â€” U12 - Boys', 28, 2, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U12 - Boys', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 22;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 22;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 22);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 22, c.id FROM sports_player_category c WHERE c.name = 'Kid''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #23: Table Tennis â€” U12 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 23) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (23, '932a3a20-6dd7-4260-9d0f-ba6a585470e8'::uuid, 'Table Tennis â€” U12 - Girls', 28, 2, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-25', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U12 - Girls', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 23;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 23;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 23);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 23, c.id FROM sports_player_category c WHERE c.name = 'Kid''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #25: Table Tennis â€” U19 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 25) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (25, 'b7e67955-59e8-4107-b6f3-f334564a28ac'::uuid, 'Table Tennis â€” U19 - Girls', 28, 2, le_comm_id, tourn_id, sunil_user_id, 12, 18, NULL, NULL, '2008-01-25', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U19 - Girls', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 18, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 25;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 25;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 25);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 25, c.id FROM sports_player_category c WHERE c.name = 'Girl''s Under 19'
    ON CONFLICT DO NOTHING;
    -- Event #26: Table Tennis â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 26) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (26, '42e74111-16b9-4d67-b228-c1d35751a17e'::uuid, 'Table Tennis â€” Mens', 28, 2, le_comm_id, tourn_id, sunil_user_id, 19, 60, NULL, NULL, '1966-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” Mens', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 19, max_age = 60, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 26;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 26;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 26);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 26, c.id FROM sports_player_category c WHERE c.name = 'Mens Above 19 - 60'
    ON CONFLICT DO NOTHING;
    -- Event #27: Table Tennis â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 27) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (27, '77d15ce3-ab0b-4247-a9fa-968a2d19cf48'::uuid, 'Table Tennis â€” Womens', 28, 2, le_comm_id, tourn_id, sunil_user_id, 19, 50, NULL, NULL, '1976-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” Womens', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 19, max_age = 50, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 27;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 27;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 27);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 27, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 19'
    ON CONFLICT DO NOTHING;
    -- Event #28: Chess â€” U15 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 28) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (28, '15661e9b-09fe-48aa-a41d-e9c701123102'::uuid, 'Chess â€” U15 - Boys', 9, 4, le_comm_id, tourn_id, sunil_user_id, 5, 14, NULL, NULL, '2012-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Chess â€” U15 - Boys', sport_id = 9, venue_id = 4, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 14, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 28;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 28;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 28);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 28, c.id FROM sports_player_category c WHERE c.name = 'Boys 5-15'
    ON CONFLICT DO NOTHING;
    -- Event #29: Chess â€” U15 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 29) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (29, '020bdf53-4780-4695-b539-14c26ffbcd5c'::uuid, 'Chess â€” U15 - Girls', 9, 4, le_comm_id, tourn_id, sunil_user_id, 5, 15, NULL, NULL, '2011-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Chess â€” U15 - Girls', sport_id = 9, venue_id = 4, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 15, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 29;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 29;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 29);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 29, c.id FROM sports_player_category c WHERE c.name = 'Girls 5-15'
    ON CONFLICT DO NOTHING;
    -- Event #31: Chess â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 31) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (31, 'e7713c64-e544-40fa-9203-f06d4409c5b1'::uuid, 'Chess â€” Womens', 9, 4, le_comm_id, tourn_id, sunil_user_id, 15, 60, NULL, NULL, '1966-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Chess â€” Womens', sport_id = 9, venue_id = 4, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 60, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 31;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 31;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 31);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 31, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #32: Carrom â€” U15 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 32) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (32, '576eaade-41af-45c9-8006-c1fd22636ad8'::uuid, 'Carrom â€” U15 - Boys', 8, 5, le_comm_id, tourn_id, sunil_user_id, 5, 14, NULL, NULL, '2012-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” U15 - Boys', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 14, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 32;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 32;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 32);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 32, c.id FROM sports_player_category c WHERE c.name = 'Boys 5-15'
    ON CONFLICT DO NOTHING;
    -- Event #33: Carrom â€” U15 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 33) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (33, '808aa0db-c5f4-49ad-b311-72f81e9e33ca'::uuid, 'Carrom â€” U15 - Girls', 8, 5, le_comm_id, tourn_id, sunil_user_id, 5, 15, NULL, NULL, '2011-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” U15 - Girls', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 15, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 33;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 33;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 33);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 33, c.id FROM sports_player_category c WHERE c.name = 'Girls 5-15'
    ON CONFLICT DO NOTHING;
    -- Event #34: Carrom â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 34) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (34, 'c0feea81-6da0-4341-96ad-9e8b6fd8fb23'::uuid, 'Carrom â€” Mens', 8, 5, le_comm_id, tourn_id, sunil_user_id, 15, 80, NULL, NULL, '1946-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” Mens', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 80, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 34;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 34;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 34);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 34, c.id FROM sports_player_category c WHERE c.name = 'Mens Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #35: Carrom â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 35) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (35, '1738c9af-7375-40c6-9e6b-02b1c350e3d8'::uuid, 'Carrom â€” Womens', 8, 5, le_comm_id, tourn_id, sunil_user_id, 15, 60, NULL, NULL, '1966-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” Womens', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 60, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 35;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 35;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 35);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 35, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #36: Carrom â€” U15 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 36) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (36, '64f315c2-24fc-464e-93aa-6075c03d3560'::uuid, 'Carrom â€” U15 - Boys', 8, 5, le_comm_id, tourn_id, sunil_user_id, 5, 14, NULL, NULL, '2012-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” U15 - Boys', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 14, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 36;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 36;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 36);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 36, c.id FROM sports_player_category c WHERE c.name = 'Boys 5-15'
    ON CONFLICT DO NOTHING;
    -- Event #37: Carrom â€” U15 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 37) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (37, '058239c4-5b09-478d-b0f2-d787cb91aca6'::uuid, 'Carrom â€” U15 - Girls', 8, 5, le_comm_id, tourn_id, sunil_user_id, 5, 15, NULL, NULL, '2011-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” U15 - Girls', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 15, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 37;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 37;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 37);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 37, c.id FROM sports_player_category c WHERE c.name = 'Girls 5-15'
    ON CONFLICT DO NOTHING;
    -- Event #38: Carrom â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 38) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (38, 'b527cf63-4d12-4fc5-9ba0-bd7ce0a07f24'::uuid, 'Carrom â€” Mens', 8, 5, le_comm_id, tourn_id, sunil_user_id, 15, 80, NULL, NULL, '1946-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” Mens', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 80, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 38;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 38;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 38);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 38, c.id FROM sports_player_category c WHERE c.name = 'Mens Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #39: Carrom â€” Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 39) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (39, 'b8ae44b8-279f-43f5-860b-6980686399e9'::uuid, 'Carrom â€” Womens', 8, 5, le_comm_id, tourn_id, sunil_user_id, 15, 60, NULL, NULL, '1966-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Carrom â€” Womens', sport_id = 8, venue_id = 5, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 60, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 39;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 39;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 39);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 39, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #40: Volleyball â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 40) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (40, 'e534e03f-99be-43fd-903c-83f4db68767b'::uuid, 'Volleyball â€” Mens', 32, NULL, le_comm_id, tourn_id, sunil_user_id, 15, 80, 6, 10, '1946-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Volleyball â€” Mens', sport_id = 32, venue_id = NULL, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 80, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 40;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 40;
    INSERT INTO sports_event_format (format, event_id) VALUES ('TEAM', 40);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 40, c.id FROM sports_player_category c WHERE c.name = 'Mens Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #41: Badminton â€” U19 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 41) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (41, '3fc170ec-dcb0-4814-bae4-f1bf4b7da96e'::uuid, 'Badminton â€” U19 - Boys', 3, 1, le_comm_id, tourn_id, sunil_user_id, 12, 18, NULL, NULL, '2008-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U19 - Boys', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 18, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 41;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 41;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 41);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 41, c.id FROM sports_player_category c WHERE c.name = 'Boy''s Under 19'
    ON CONFLICT DO NOTHING;
    -- Event #42: Badminton â€” U19 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 42) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (42, 'f46da852-5772-4fd0-95d0-db417758d46b'::uuid, 'Badminton â€” U19 - Girls', 3, NULL, le_comm_id, tourn_id, sunil_user_id, 12, 19, NULL, NULL, '2007-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U19 - Girls', sport_id = 3, venue_id = NULL, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 19, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 42;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 42;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 42);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 42, c.id FROM sports_player_category c WHERE c.name = 'Girl''s 12-19'
    ON CONFLICT DO NOTHING;
    -- Event #43: Badminton â€” U12 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 43) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (43, 'a54f5c92-2a10-40be-8923-c29201b5d354'::uuid, 'Badminton â€” U12 - Boys', 3, 1, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U12 - Boys', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 43;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 43;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 43);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 43, c.id FROM sports_player_category c WHERE c.name = 'Kid''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #44: Badminton â€” U12 - Girls
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 44) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (44, '50aeb187-c75a-4300-989b-ac0222859730'::uuid, 'Badminton â€” U12 - Girls', 3, NULL, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” U12 - Girls', sport_id = 3, venue_id = NULL, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 44;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 44;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 44);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 44, c.id FROM sports_player_category c WHERE c.name = 'Girl''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #45: Badminton â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 45) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (45, 'f5bdc4bb-8215-418d-92a0-60e1e4a3716b'::uuid, 'Badminton â€” Mens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 19, 39, NULL, NULL, '1987-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Mens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 19, max_age = 39, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 45;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 45;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 45);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 45, c.id FROM sports_player_category c WHERE c.name = 'Men''s Above 19-39'
    ON CONFLICT DO NOTHING;
    -- Event #46: Badminton â€” Senior Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 46) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (46, 'd9c9c621-5180-48e6-9a13-aa499a7445a6'::uuid, 'Badminton â€” Senior Mens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 40, 50, NULL, NULL, '1976-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Senior Mens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 40, max_age = 50, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 46;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 46;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 46);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 46, c.id FROM sports_player_category c WHERE c.name = 'Men''s Above 39'
    ON CONFLICT DO NOTHING;
    -- Event #47: Badminton â€” Senior Womens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 47) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (47, '55758c2a-3474-488e-b2a6-ca6f51293fc7'::uuid, 'Badminton â€” Senior Womens', 3, 1, le_comm_id, tourn_id, sunil_user_id, 40, 60, NULL, NULL, '1966-01-01', 'FEMALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Badminton â€” Senior Womens', sport_id = 3, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 40, max_age = 60, gender = 'FEMALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 47;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 47;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 47);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 47, c.id FROM sports_player_category c WHERE c.name = 'Women''s Above 40'
    ON CONFLICT DO NOTHING;
    -- Event #48: Table Tennis â€” U12 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 48) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (48, 'b186c6a6-bd8c-4039-95c4-de0c2b7df922'::uuid, 'Table Tennis â€” U12 - Boys', 28, 2, le_comm_id, tourn_id, sunil_user_id, 5, 11, NULL, NULL, '2015-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_DOUBLE', 'Standard', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U12 - Boys', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 11, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_DOUBLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 48;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 48;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 48);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 48, c.id FROM sports_player_category c WHERE c.name = 'Kid''s Under 12'
    ON CONFLICT DO NOTHING;
    -- Event #49: Table Tennis â€” U19 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 49) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (49, '9a5e4a07-c150-4995-b0a8-d16ccb6062ee'::uuid, 'Table Tennis â€” U19 - Boys', 28, 2, le_comm_id, tourn_id, sunil_user_id, 12, 18, NULL, NULL, '2008-01-25', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Table Tennis â€” U19 - Boys', sport_id = 28, venue_id = 2, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 12, max_age = 18, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 49;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 49;
    INSERT INTO sports_event_format (format, event_id) VALUES ('DOUBLES', 49);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 49, c.id FROM sports_player_category c WHERE c.name = 'Boy''s Under 19'
    ON CONFLICT DO NOTHING;
    -- Event #50: Chess â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 50) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (50, '49b0d562-4917-49ca-92ff-f8ead8f9f759'::uuid, 'Chess â€” Mens', 9, 4, le_comm_id, tourn_id, sunil_user_id, 15, 80, NULL, NULL, '1946-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Chess â€” Mens', sport_id = 9, venue_id = 4, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 15, max_age = 80, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 50;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 50;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 50);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 50, c.id FROM sports_player_category c WHERE c.name = 'Mens Above 15'
    ON CONFLICT DO NOTHING;
    -- Event #51: Cricket (Tennis Ball) â€” U18 - Boys
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 51) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (51, 'f6018e49-b41b-4649-abd7-72d6eb9eef7c'::uuid, 'Cricket (Tennis Ball) â€” U18 - Boys', 10, NULL, le_comm_id, tourn_id, sunil_user_id, 10, 18, 5, 10, '2008-01-01', 'MALE', 'REGISTRATION_CLOSED', 'ROUND_ROBIN', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Cricket (Tennis Ball) â€” U18 - Boys', sport_id = 10, venue_id = NULL, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 10, max_age = 18, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'ROUND_ROBIN',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 51;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 51;
    INSERT INTO sports_event_format (format, event_id) VALUES ('TEAM', 51);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 51, c.id FROM sports_player_category c WHERE c.name = 'Boys 10-18'
    ON CONFLICT DO NOTHING;
    -- Event #52: Cricket (Tennis Ball) â€” Mens
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 52) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (52, '63e8570b-9b00-477b-957a-a939ce846b14'::uuid, 'Cricket (Tennis Ball) â€” Mens', 10, NULL, le_comm_id, tourn_id, sunil_user_id, 18, 60, 5, 15, '1966-01-01', 'MALE', 'REGISTRATION_CLOSED', 'ROUND_ROBIN', '\N', true, true, true, false, true, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Cricket (Tennis Ball) â€” Mens', sport_id = 10, venue_id = NULL, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 18, max_age = 60, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'ROUND_ROBIN',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = true, updated_at = CURRENT_TIMESTAMP
        WHERE id = 52;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 52;
    INSERT INTO sports_event_format (format, event_id) VALUES ('TEAM', 52);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 52, c.id FROM sports_player_category c WHERE c.name = 'Mens Above 18'
    ON CONFLICT DO NOTHING;
    -- Event #53: Basketball â€” Kids
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 53) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (53, '96e5041d-8ac2-48ba-b0e6-17af3c63eb62'::uuid, 'Basketball â€” Kids', 4, NULL, le_comm_id, tourn_id, sunil_user_id, 6, 18, 5, 9, '2008-01-01', 'MALE', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 1000, '09:00', '22:00', 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Basketball â€” Kids', sport_id = 4, venue_id = NULL, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 6, max_age = 18, gender = 'MALE', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 53;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 53;
    INSERT INTO sports_event_format (format, event_id) VALUES ('TEAM', 53);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 53, c.id FROM sports_player_category c WHERE c.name = 'Boys 6-18'
    ON CONFLICT DO NOTHING;
    -- Event #54: Skating â€” Under 18
    IF NOT EXISTS (SELECT 1 FROM sports_event WHERE id = 54) THEN
        INSERT INTO sports_event (id, uuid, name, sport_id, venue_id, community_id, tournament_id, created_by, min_age, max_age, min_players, max_players, players_born, gender, status, tournament_type, tournament_level, mandatory_mixed_doubles, allow_higher_age_category, allow_multiple_categories, captain_nomination_open, auction_enabled, max_participants, start_time, due_time, contact_name, contact_number, contact_email, event_date_start, event_date_end, registration_date_start, registration_date_end, active, created_at, updated_at)
        VALUES (54, '6bc39289-2482-4cae-88f1-31ccff6cafe4'::uuid, 'Skating â€” Under 18', 33, 1, le_comm_id, tourn_id, sunil_user_id, 5, 19, NULL, NULL, '2007-01-01', 'ALL', 'REGISTRATION_CLOSED', 'KNOCKOUT_SINGLE', '\N', true, true, true, false, false, 64, '09:00', '22:00', 'Sunil Kumar Reddy K', '8801357225', 'kskreddy1989@gmail.com', '2026-11-14', '2027-01-24', '\N', '\N', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_event SET
            name = 'Skating â€” Under 18', sport_id = 33, venue_id = 1, community_id = le_comm_id, tournament_id = tourn_id,
            min_age = 5, max_age = 19, gender = 'ALL', status = 'REGISTRATION_CLOSED', tournament_type = 'KNOCKOUT_SINGLE',
            mandatory_mixed_doubles = true, allow_higher_age_category = true, allow_multiple_categories = true,
            captain_nomination_open = false, auction_enabled = false, updated_at = CURRENT_TIMESTAMP
        WHERE id = 54;
    END IF;

    -- Format
    DELETE FROM sports_event_format WHERE event_id = 54;
    INSERT INTO sports_event_format (format, event_id) VALUES ('SINGLES', 54);

    INSERT INTO sports_event_category (event_id, category_id)
    SELECT 54, c.id FROM sports_player_category c WHERE c.name = 'Under 19'
    ON CONFLICT DO NOTHING;

    PERFORM setval('sports_event_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_event), false);
    PERFORM setval('sports_event_format_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_event_format), false);
END $$;
