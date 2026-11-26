-- ============================================================================
-- auction_config_sample_data.sql
-- Cricket Tennis Ball auction configuration for Event #52
-- ============================================================================
DO $$
DECLARE
    le_comm_id INT;
    sunil_user_id INT;
    cfg_id INT;
BEGIN
    SELECT id INTO le_comm_id FROM community WHERE invite_code = 'LE-MY-HYD';
    IF le_comm_id IS NULL THEN le_comm_id := 2; END IF;
    SELECT id INTO sunil_user_id FROM app_user WHERE email = 'kskreddy1989@gmail.com';

    IF NOT EXISTS (SELECT 1 FROM sports_auction_config WHERE event_id = 52) THEN
        INSERT INTO sports_auction_config (id, season_name, auction_format, base_price, bid_increment_default, bid_increment_threshold, bid_increment_above, bid_timer_seconds, budget_per_team, total_teams, total_players, unsold_rule, status, rtm_enabled, sport_id, event_id, community_id, created_by, version, created_at, updated_at)
        VALUES (1, 'Cricket (Tennis Ball) — Mens (Event #52)', 'OPEN_AUCTION', 1000, 500, 10000, 1000, 30, 100000, 8, 80, 'ROTATION_AUCTION', 'DRAFT', false, 1, 52, le_comm_id, sunil_user_id, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
    END IF;

    SELECT id INTO cfg_id FROM sports_auction_config WHERE event_id = 52;
    IF cfg_id IS NOT NULL THEN
        -- Categories
        INSERT INTO sports_auction_config_category (category_name, config_id) VALUES
            ('Batsmen', cfg_id),
            ('Bowler', cfg_id),
            ('All-rounder', cfg_id)
        ON CONFLICT DO NOTHING;

        -- Teams (Team 1 to Team 8)
        IF NOT EXISTS (SELECT 1 FROM sports_auction_team WHERE config_id = cfg_id AND team_name = 'Team 1') THEN
            INSERT INTO sports_auction_team (team_name, owner_name, total_budget, remaining_budget, spent, captain_nomination, config_id, event_id, community_id, captain_user_id, owner_user_id, version, created_at)
            VALUES ('Team 1', 'Sunil Kumar Reddy K', 100000, 100000, 0, true, cfg_id, 52, le_comm_id, sunil_user_id, sunil_user_id, 0, CURRENT_TIMESTAMP);
        END IF;
    END IF;

    PERFORM setval('sports_auction_config_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_auction_config), false);
    PERFORM setval('sports_auction_team_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_auction_team), false);
    PERFORM setval('sports_auction_config_category_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_auction_config_category), false);
END $$;
