-- ============================================================================
-- sports_tournament_sample_data.sql
-- Parent tournament: LE Emperians Sports fest 2K26
-- ============================================================================
DO $$
DECLARE
    le_comm_id INT;
    sunil_user_id INT;
BEGIN
    SELECT id INTO le_comm_id FROM community WHERE invite_code = 'LE-MY-HYD';
    IF le_comm_id IS NULL THEN le_comm_id := 2; END IF;
    SELECT id INTO sunil_user_id FROM app_user WHERE email = 'kskreddy1989@gmail.com';

    IF NOT EXISTS (SELECT 1 FROM sports_tournament WHERE id = 6 OR name = 'LE Emperians Sports fest 2K26') THEN
        INSERT INTO sports_tournament (id, name, description, event_date_start, event_date_end, registration_date_start, registration_date_end, max_participants, contact_name, contact_number, contact_email, allow_admin_chat, start_time, due_time, other_contacts, banner_image, registration_status, community_id, created_by_user_id, created_at, updated_at)
        VALUES (6, 'LE Emperians Sports fest 2K26', '', '2026-11-14', '2027-01-24', '2026-11-02', '2026-11-08', 1000, 'Sunil Kumar Reddy', '8801357225', 'kskreddy1989@gmail.com', false, '09:00', '22:00', '[{"title":"C Coordinator","name":"Phanindra kumar a","detail":"Flat 706, Block C, Ph: 9490687971"},{"title":"D Coordinator","name":"Anil Kumar ARS","detail":"Flat 904, Block D, Ph: 9248320843"}]', '', 'REGISTRATION_CLOSED', le_comm_id, sunil_user_id, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    ELSE
        UPDATE sports_tournament SET
            name = 'LE Emperians Sports fest 2K26', event_date_start = '2026-11-14', event_date_end = '2027-01-24',
            registration_date_start = '2026-11-02', registration_date_end = '2026-11-08',
            max_participants = 1000, contact_name = 'Sunil Kumar Reddy', contact_number = '8801357225', contact_email = 'kskreddy1989@gmail.com',
            start_time = '09:00', due_time = '22:00', other_contacts = '[{"title":"C Coordinator","name":"Phanindra kumar a","detail":"Flat 706, Block C, Ph: 9490687971"},{"title":"D Coordinator","name":"Anil Kumar ARS","detail":"Flat 904, Block D, Ph: 9248320843"}]',
            registration_status = 'REGISTRATION_CLOSED', community_id = le_comm_id, updated_at = CURRENT_TIMESTAMP
        WHERE id = 6 OR name = 'LE Emperians Sports fest 2K26';
    END IF;

    PERFORM setval('sports_tournament_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_tournament), false);
END $$;
