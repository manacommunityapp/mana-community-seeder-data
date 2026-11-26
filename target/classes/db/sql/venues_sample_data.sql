-- ============================================================================
-- venues_sample_data.sql
-- Sports venues extracted from production dump for Lakshmi's Emperia
-- ============================================================================
DO $$
DECLARE
    le_comm_id INT;
BEGIN
    SELECT id INTO le_comm_id FROM community WHERE invite_code = 'LE-MY-HYD';
    IF le_comm_id IS NULL THEN
        SELECT id INTO le_comm_id FROM community WHERE id = 2;
    END IF;
    IF le_comm_id IS NOT NULL THEN
        IF NOT EXISTS (SELECT 1 FROM sports_venue WHERE id = 1 OR name = 'LE Badminton Court') THEN
            INSERT INTO sports_venue (id, name, opening_time, closing_time, contact_name, contact_number, contact_email, venue_category, venue_type, community_id)
            VALUES (1, 'LE Badminton Court', '08:00 AM', '08:00 PM', 'sunil', '9876543210', 'test@test.com', 'APARTMENT', 'COMMUNITY', le_comm_id);
        ELSE
            UPDATE sports_venue SET opening_time = '08:00 AM', closing_time = '08:00 PM', contact_name = 'sunil', contact_number = '9876543210', contact_email = 'test@test.com', venue_category = 'APARTMENT', venue_type = 'COMMUNITY', community_id = le_comm_id WHERE id = 1 OR name = 'LE Badminton Court';
        END IF;
        IF NOT EXISTS (SELECT 1 FROM sports_venue WHERE id = 2 OR name = 'LE Table Tennis - 01') THEN
            INSERT INTO sports_venue (id, name, opening_time, closing_time, contact_name, contact_number, contact_email, venue_category, venue_type, community_id)
            VALUES (2, 'LE Table Tennis - 01', '08:00 AM', '22:00', 'K Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', 'APARTMENT', 'COMMUNITY', le_comm_id);
        ELSE
            UPDATE sports_venue SET opening_time = '08:00 AM', closing_time = '22:00', contact_name = 'K Sunil Kumar Reddy', contact_number = '8801357225', contact_email = 'kskreddy1989@gmail.com', venue_category = 'APARTMENT', venue_type = 'COMMUNITY', community_id = le_comm_id WHERE id = 2 OR name = 'LE Table Tennis - 01';
        END IF;
        IF NOT EXISTS (SELECT 1 FROM sports_venue WHERE id = 3 OR name = 'LE Table Tennis - 02') THEN
            INSERT INTO sports_venue (id, name, opening_time, closing_time, contact_name, contact_number, contact_email, venue_category, venue_type, community_id)
            VALUES (3, 'LE Table Tennis - 02', '08:00 AM', '22:00', 'K Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', 'APARTMENT', 'COMMUNITY', le_comm_id);
        ELSE
            UPDATE sports_venue SET opening_time = '08:00 AM', closing_time = '22:00', contact_name = 'K Sunil Kumar Reddy', contact_number = '8801357225', contact_email = 'kskreddy1989@gmail.com', venue_category = 'APARTMENT', venue_type = 'COMMUNITY', community_id = le_comm_id WHERE id = 3 OR name = 'LE Table Tennis - 02';
        END IF;
        IF NOT EXISTS (SELECT 1 FROM sports_venue WHERE id = 4 OR name = 'Function Hall') THEN
            INSERT INTO sports_venue (id, name, opening_time, closing_time, contact_name, contact_number, contact_email, venue_category, venue_type, community_id)
            VALUES (4, 'Function Hall', '08:00 AM', '22:00', 'Sunil Kumar Reddy K', '8801357225', 'kskreddy1989@gmail.com', 'APARTMENT', 'COMMUNITY', le_comm_id);
        ELSE
            UPDATE sports_venue SET opening_time = '08:00 AM', closing_time = '22:00', contact_name = 'Sunil Kumar Reddy K', contact_number = '8801357225', contact_email = 'kskreddy1989@gmail.com', venue_category = 'APARTMENT', venue_type = 'COMMUNITY', community_id = le_comm_id WHERE id = 4 OR name = 'Function Hall';
        END IF;
        IF NOT EXISTS (SELECT 1 FROM sports_venue WHERE id = 5 OR name = 'Games Room') THEN
            INSERT INTO sports_venue (id, name, opening_time, closing_time, contact_name, contact_number, contact_email, venue_category, venue_type, community_id)
            VALUES (5, 'Games Room', '08:00 AM', '22:00', 'Sunil Kumar Reddy K', '8801357225', 'kskreddy1989@gmail.com', 'APARTMENT', 'COMMUNITY', le_comm_id);
        ELSE
            UPDATE sports_venue SET opening_time = '08:00 AM', closing_time = '22:00', contact_name = 'Sunil Kumar Reddy K', contact_number = '8801357225', contact_email = 'kskreddy1989@gmail.com', venue_category = 'APARTMENT', venue_type = 'COMMUNITY', community_id = le_comm_id WHERE id = 5 OR name = 'Games Room';
        END IF;
        IF NOT EXISTS (SELECT 1 FROM sports_venue WHERE id = 6 OR name = 'AG Sports Volley Ball Court') THEN
            INSERT INTO sports_venue (id, name, opening_time, closing_time, contact_name, contact_number, contact_email, venue_category, venue_type, community_id)
            VALUES (6, 'AG Sports Volley Ball Court', '08:00 AM', '22:00', 'Sunil Kumar Reddy K', '8801357225', 'kskreddy1989@gmail.com', 'APARTMENT', 'OUTSIDE', le_comm_id);
        ELSE
            UPDATE sports_venue SET opening_time = '08:00 AM', closing_time = '22:00', contact_name = 'Sunil Kumar Reddy K', contact_number = '8801357225', contact_email = 'kskreddy1989@gmail.com', venue_category = 'APARTMENT', venue_type = 'OUTSIDE', community_id = le_comm_id WHERE id = 6 OR name = 'AG Sports Volley Ball Court';
        END IF;
        PERFORM setval('sports_venue_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_venue), false);
    END IF;
END $$;
