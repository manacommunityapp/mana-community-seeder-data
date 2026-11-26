-- ============================================================================
-- reset_and_seed_live_match_3.sql
-- Sets up proper team details, complete 11-player rosters for Breeze Blasters
-- and Imperial Strikers, sets captains, and resets LEAGUE_MATCH #3 (match_id=327)
-- from scratch to clean 0/0 (0.0 ov) LIVE state ready for live scoring.
-- ============================================================================

DO $$
DECLARE
    m_id BIGINT := 327;
    cfg_id BIGINT := 48;
    auc_cfg_id BIGINT := 85;
    t_blasters_id BIGINT := 368;
    t_strikers_id BIGINT := 367;
    comm_id BIGINT := 2;
    
    vikram_id BIGINT;
    ramesh_id BIGINT;
    sandeep_id BIGINT;
    sunil_id BIGINT;
    
    q_ord INT := 1;
BEGIN
    -- 1. Resolve captain / key user IDs
    SELECT id INTO vikram_id FROM manacommunity.app_user WHERE email = 'vikram.singh@gmail.com' LIMIT 1;
    IF vikram_id IS NULL THEN
        SELECT id INTO vikram_id FROM manacommunity.app_user WHERE full_name = 'Vikram Singh' LIMIT 1;
    END IF;

    SELECT id INTO ramesh_id FROM manacommunity.app_user WHERE email = 'ramesh@gmail.com' LIMIT 1;
    IF ramesh_id IS NULL THEN
        SELECT id INTO ramesh_id FROM manacommunity.app_user WHERE full_name = 'Ramesh Korlakunta' LIMIT 1;
    END IF;

    SELECT id INTO sandeep_id FROM manacommunity.app_user WHERE email = 'sandeep@gmail.com' LIMIT 1;
    SELECT id INTO sunil_id FROM manacommunity.app_user WHERE email = 'sunil@gmail.com' LIMIT 1;

    -- 2. Update Team Details & assign Captains
    UPDATE manacommunity.sports_auction_team
    SET captain_user_id = vikram_id,
        captain_nomination = true,
        captain_confirmation = true,
        owner_name = 'Vikram Singh',
        color_hex = '#d97706',
        remaining_budget = 8000,
        spent = 92000
    WHERE id = t_blasters_id;

    UPDATE manacommunity.sports_auction_team
    SET captain_user_id = ramesh_id,
        captain_nomination = true,
        captain_confirmation = true,
        owner_name = 'Ramesh Korlakunta',
        color_hex = '#16a34a',
        remaining_budget = 11000,
        spent = 89000
    WHERE id = t_strikers_id;

    UPDATE manacommunity.sports_auction_team
    SET captain_user_id = sandeep_id,
        captain_nomination = true,
        captain_confirmation = true
    WHERE id = 365; -- Emperia Royals

    UPDATE manacommunity.sports_auction_team
    SET captain_user_id = sunil_id,
        captain_nomination = true,
        captain_confirmation = true
    WHERE id = 366; -- Lakshmi Titans

    RAISE NOTICE 'Teams updated with captain designations.';

    -- 3. Clear existing auction players for auction config 85 to rebuild clean rosters
    DELETE FROM manacommunity.sports_auction_player WHERE config_id = auc_cfg_id;

    -- 4. Seed Roster for Breeze Blasters (11 players)
    -- Captain & Top Order: Vikram Singh (C), Rohan Sharma, Kabir Verma, Teja Varma (WK)
    -- All-Rounders: Arjun Rao, Advik Reddy
    -- Bowlers: Vihaan Patel, Ishaan Gupta, Karthik N, Reyansh K, Sai Kumar
    INSERT INTO manacommunity.sports_auction_player (
        config_id, community_id, assigned_team_id, player_name, category, player_role,
        base_price, sold_price, status, queue_order, rtm_used, age, rating, user_id, uploaded_at, sold_at
    ) VALUES
    (auc_cfg_id, comm_id, t_blasters_id, 'Vikram Singh', 'Batsmen', 'Top-order Batsman (C)', 1000, 18000, 'SOLD', 1, false, 32, 88, vikram_id, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Rohan Sharma', 'Batsmen', 'Opening Batsman', 1000, 12000, 'SOLD', 2, false, 28, 82, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Kabir Verma', 'Batsmen', 'Top-order Batsman', 1000, 9500, 'SOLD', 3, false, 26, 79, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Teja Varma', 'WicketKeepers', 'Wicket-keeper Batsman', 1000, 8500, 'SOLD', 4, false, 25, 80, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Arjun Rao', 'AllRounders', 'Batting All-Rounder', 1000, 11000, 'SOLD', 5, false, 30, 85, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Advik Reddy', 'AllRounders', 'Spin All-Rounder', 1000, 7500, 'SOLD', 6, false, 24, 76, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Vihaan Patel', 'Bowlers', 'Fast Bowler', 1000, 8000, 'SOLD', 7, false, 27, 81, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Ishaan Gupta', 'Bowlers', 'Right-arm Fast Medium', 1000, 6500, 'SOLD', 8, false, 29, 78, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Karthik N', 'Bowlers', 'Off-Spinner', 1000, 4500, 'SOLD', 9, false, 31, 75, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Reyansh K', 'Bowlers', 'Leg-Spinner', 1000, 4000, 'SOLD', 10, false, 22, 74, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_blasters_id, 'Sai Kumar', 'Bowlers', 'Left-arm Fast', 1000, 2500, 'SOLD', 11, false, 23, 72, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

    RAISE NOTICE 'Breeze Blasters 11-player squad inserted.';

    -- 5. Seed Roster for Imperial Strikers (11 players)
    -- Captain & Top Order: Ramesh Korlakunta (C), Chethan Reddy, Nikhil Reddy, Mady (WK)
    -- All-Rounders: Bhupal Rao, Pranav Joshi
    -- Bowlers: Manish K, Karan Sethi, Deepak V, Varun T, Harsh Vardhan
    INSERT INTO manacommunity.sports_auction_player (
        config_id, community_id, assigned_team_id, player_name, category, player_role,
        base_price, sold_price, status, queue_order, rtm_used, age, rating, user_id, uploaded_at, sold_at
    ) VALUES
    (auc_cfg_id, comm_id, t_strikers_id, 'Ramesh Korlakunta', 'AllRounders', 'Spin All-Rounder (C)', 1000, 16000, 'SOLD', 12, false, 35, 87, ramesh_id, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Chethan Reddy', 'Batsmen', 'Opening Batsman', 1000, 14000, 'SOLD', 13, false, 31, 84, 5, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Nikhil Reddy', 'Batsmen', 'Top-order Batsman', 1000, 9000, 'SOLD', 14, false, 27, 80, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Mady', 'WicketKeepers', 'Wicket-keeper Batsman', 1000, 8000, 'SOLD', 15, false, 28, 79, 7, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Bhupal Rao', 'AllRounders', 'Fast All-Rounder', 1000, 10500, 'SOLD', 16, false, 33, 83, 10, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Pranav Joshi', 'AllRounders', 'Batting All-Rounder', 1000, 7000, 'SOLD', 17, false, 25, 77, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Manish K', 'Bowlers', 'Opening Bowler (Fast)', 1000, 8500, 'SOLD', 18, false, 26, 82, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Karan Sethi', 'Bowlers', 'Right-arm Fast Medium', 1000, 6000, 'SOLD', 19, false, 29, 78, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Deepak V', 'Bowlers', 'Left-arm Orthodox Spin', 1000, 4500, 'SOLD', 20, false, 30, 76, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Varun T', 'Bowlers', 'Off-Spinner', 1000, 3500, 'SOLD', 21, false, 23, 73, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, t_strikers_id, 'Harsh Vardhan', 'Bowlers', 'Right-arm Medium', 1000, 2000, 'SOLD', 22, false, 24, 71, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

    RAISE NOTICE 'Imperial Strikers 11-player squad inserted.';

    -- 6. Also insert rosters for Emperia Royals (team 365) and Lakshmi Titans (team 366) so the entire tournament auction pool is complete
    INSERT INTO manacommunity.sports_auction_player (
        config_id, community_id, assigned_team_id, player_name, category, player_role,
        base_price, sold_price, status, queue_order, rtm_used, age, rating, user_id, uploaded_at, sold_at
    ) VALUES
    (auc_cfg_id, comm_id, 365, 'Sandeep Kamarapu', 'AllRounders', 'Captain & Fast All-Rounder', 1000, 20000, 'SOLD', 23, false, 33, 92, sandeep_id, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, 365, 'Aarav Patel', 'Batsmen', 'Opening Batsman', 1000, 11000, 'SOLD', 24, false, 27, 81, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, 365, 'Dhruv Sharma', 'Bowlers', 'Opening Bowler', 1000, 9000, 'SOLD', 25, false, 26, 80, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, 366, 'Sunil Kanthala', 'Batsmen', 'Captain & Top-order Batsman', 1000, 19000, 'SOLD', 26, false, 34, 90, sunil_id, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, 366, 'Anirudh Rao', 'AllRounders', 'Spin All-Rounder', 1000, 12000, 'SOLD', 27, false, 29, 83, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
    (auc_cfg_id, comm_id, 366, 'Tarun Teja', 'Bowlers', 'Fast Bowler', 1000, 8500, 'SOLD', 28, false, 25, 78, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

    -- 7. Reset ball events, innings, and match results for Match 327
    DELETE FROM manacommunity.sports_match_ball_event WHERE match_id = m_id;
    DELETE FROM manacommunity.sports_player_match_stats WHERE match_id = m_id;
    DELETE FROM manacommunity.sports_match_event WHERE match_id = m_id;
    DELETE FROM manacommunity.sports_match_innings WHERE match_result_id IN (SELECT id FROM manacommunity.sports_match_result WHERE match_id = m_id);
    DELETE FROM manacommunity.sports_match_result WHERE match_id = m_id;

    -- 8. Reset LEAGUE_MATCH #3 to clean fresh LIVE state (0/0 in 0.0 overs)
    UPDATE manacommunity.sports_tournament_match
    SET status = 'LIVE',
        scheduled_at = CURRENT_TIMESTAMP,
        started_at = CURRENT_TIMESTAMP,
        completed_at = NULL,
        score_teama = '0/0 (0.0 ov)',
        score_teamb = 'Pending',
        winner_team_id = NULL,
        winner_name = NULL,
        winner_side = NULL,
        result_type = NULL,
        win_margin = NULL,
        toss_winner_team_id = t_blasters_id,
        toss_decision = 'BAT',
        match_summary = 'Breeze Blasters won the toss and elected to bat first against Imperial Strikers.',
        man_of_match_id = NULL
    WHERE id = m_id;

    -- Resynchronize sequence
    PERFORM setval('manacommunity.sports_auction_player_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM manacommunity.sports_auction_player), false);

    RAISE NOTICE '✓ Match % (LEAGUE_MATCH #3) reset from scratch to fresh LIVE state with full squads.', m_id;
END $$;
