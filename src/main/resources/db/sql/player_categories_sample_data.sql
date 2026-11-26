-- ============================================================================
-- player_categories_sample_data.sql
-- Player categories extracted from production dump
-- ============================================================================
DO $$
DECLARE
    le_comm_id INT;
    gen_comm_id INT;
BEGIN
    SELECT id INTO le_comm_id FROM community WHERE invite_code = 'LE-MY-HYD';
    IF le_comm_id IS NULL THEN le_comm_id := 2; END IF;
    SELECT id INTO gen_comm_id FROM community WHERE invite_code = 'GENERAL';
    IF gen_comm_id IS NULL THEN gen_comm_id := 1; END IF;

    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 2 OR (name = 'Men''s Above 19' AND community_id = gen_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (2, 'Men''s Above 19', 'MENS', 'MALE', 19, 45, 'DEFAULT', 'Sample Men''s Above 19 category', gen_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Men''s Above 19', category_type = 'MENS', gender = 'MALE', min_age = 19, max_age = 45, type = 'DEFAULT', description = 'Sample Men''s Above 19 category' WHERE id = 2;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 4 OR (name = 'Girl''s Under 19' AND community_id = gen_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (4, 'Girl''s Under 19', 'GIRLS', 'FEMALE', 0, 19, 'DEFAULT', 'Sample Girl''s Under 19 category', gen_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Girl''s Under 19', category_type = 'GIRLS', gender = 'FEMALE', min_age = 0, max_age = 19, type = 'DEFAULT', description = 'Sample Girl''s Under 19 category' WHERE id = 4;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 5 OR (name = 'Kid''s Under 12' AND community_id = gen_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (5, 'Kid''s Under 12', 'KIDS', 'ALL', 5, 12, 'DEFAULT', 'Sample Kid''s Under 12 category', gen_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Kid''s Under 12', category_type = 'KIDS', gender = 'ALL', min_age = 5, max_age = 12, type = 'DEFAULT', description = 'Sample Kid''s Under 12 category' WHERE id = 5;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 6 OR (name = 'Senior''s Above 45' AND community_id = gen_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (6, 'Senior''s Above 45', 'SENIORS', 'ALL', 45, 55, 'DEFAULT', 'Sample Senior''s Above 45 category', gen_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Senior''s Above 45', category_type = 'SENIORS', gender = 'ALL', min_age = 45, max_age = 55, type = 'DEFAULT', description = 'Sample Senior''s Above 45 category' WHERE id = 6;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 7 OR (name = 'All Gender Kids' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (7, 'All Gender Kids', 'KIDS', 'ALL', 5, 18, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'All Gender Kids', category_type = 'KIDS', gender = 'ALL', min_age = 5, max_age = 18, type = 'ADMIN', description = '' WHERE id = 7;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 8 OR (name = 'Under 19' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (8, 'Under 19', 'MIXED', 'ALL', 5, 19, 'ADMIN', 'Under 19', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Under 19', category_type = 'MIXED', gender = 'ALL', min_age = 5, max_age = 19, type = 'ADMIN', description = 'Under 19' WHERE id = 8;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 9 OR (name = 'Men''s 19+' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (9, 'Men''s 19+', 'MENS', 'MALE', 19, 100, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Men''s 19+', category_type = 'MENS', gender = 'MALE', min_age = 19, max_age = 100, type = 'ADMIN', description = '' WHERE id = 9;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 10 OR (name = 'Mens Above 19 - 60' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (10, 'Mens Above 19 - 60', 'MENS', 'MALE', 19, 60, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Mens Above 19 - 60', category_type = 'MENS', gender = 'MALE', min_age = 19, max_age = 60, type = 'ADMIN', description = '' WHERE id = 10;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 1 OR (name = 'Boy''s Under 19' AND community_id = gen_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (1, 'Boy''s Under 19', 'BOYS', 'MALE', 12, 19, 'DEFAULT', 'Sample Boy''s Under 19 category', gen_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Boy''s Under 19', category_type = 'BOYS', gender = 'MALE', min_age = 12, max_age = 19, type = 'DEFAULT', description = 'Sample Boy''s Under 19 category' WHERE id = 1;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 11 OR (name = 'Boys Under 15' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (11, 'Boys Under 15', 'BOYS', 'MALE', 12, 15, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Boys Under 15', category_type = 'BOYS', gender = 'MALE', min_age = 12, max_age = 15, type = 'ADMIN', description = '' WHERE id = 11;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 12 OR (name = 'Boys 5-15' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (12, 'Boys 5-15', 'BOYS', 'MALE', 5, 14, 'ADMIN', 'Boys 12 -15', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Boys 5-15', category_type = 'BOYS', gender = 'MALE', min_age = 5, max_age = 14, type = 'ADMIN', description = 'Boys 12 -15' WHERE id = 12;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 13 OR (name = 'Mens Above 15' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (13, 'Mens Above 15', 'MENS', 'MALE', 15, 80, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Mens Above 15', category_type = 'MENS', gender = 'MALE', min_age = 15, max_age = 80, type = 'ADMIN', description = '' WHERE id = 13;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 14 OR (name = 'Girls 5-15' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (14, 'Girls 5-15', 'GIRLS', 'FEMALE', 5, 15, 'ADMIN', 'Girls 5-15', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Girls 5-15', category_type = 'GIRLS', gender = 'FEMALE', min_age = 5, max_age = 15, type = 'ADMIN', description = 'Girls 5-15' WHERE id = 14;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 15 OR (name = 'Women''s Above 15' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (15, 'Women''s Above 15', 'WOMENS', 'FEMALE', 15, 60, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Women''s Above 15', category_type = 'WOMENS', gender = 'FEMALE', min_age = 15, max_age = 60, type = 'ADMIN', description = '' WHERE id = 15;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 16 OR (name = 'Boys 10-18' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (16, 'Boys 10-18', 'BOYS', 'MALE', 10, 18, 'ADMIN', 'Boys 10-18', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Boys 10-18', category_type = 'BOYS', gender = 'MALE', min_age = 10, max_age = 18, type = 'ADMIN', description = 'Boys 10-18' WHERE id = 16;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 17 OR (name = 'Mens Above 18' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (17, 'Mens Above 18', 'MENS', 'MALE', 18, 60, 'ADMIN', 'Mens Above 18', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Mens Above 18', category_type = 'MENS', gender = 'MALE', min_age = 18, max_age = 60, type = 'ADMIN', description = 'Mens Above 18' WHERE id = 17;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 18 OR (name = 'Boys 6-18' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (18, 'Boys 6-18', 'BOYS', 'MALE', 6, 18, 'ADMIN', 'Boys 6-18', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Boys 6-18', category_type = 'BOYS', gender = 'MALE', min_age = 6, max_age = 18, type = 'ADMIN', description = 'Boys 6-18' WHERE id = 18;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 19 OR (name = 'Men''s Above 19-39' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (19, 'Men''s Above 19-39', 'MENS', 'MALE', 19, 39, 'ADMIN', 'Men''s Above 19-39', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Men''s Above 19-39', category_type = 'MENS', gender = 'MALE', min_age = 19, max_age = 39, type = 'ADMIN', description = 'Men''s Above 19-39' WHERE id = 19;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 21 OR (name = 'Girl''s 12-19' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (21, 'Girl''s 12-19', 'GIRLS', 'FEMALE', 12, 19, 'ADMIN', 'Girl''s 12-19', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Girl''s 12-19', category_type = 'GIRLS', gender = 'FEMALE', min_age = 12, max_age = 19, type = 'ADMIN', description = 'Girl''s 12-19' WHERE id = 21;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 22 OR (name = 'Girl''s Under 12' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (22, 'Girl''s Under 12', 'GIRLS', 'FEMALE', 5, 11, 'ADMIN', 'Girl''s Under 12', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Girl''s Under 12', category_type = 'GIRLS', gender = 'FEMALE', min_age = 5, max_age = 11, type = 'ADMIN', description = 'Girl''s Under 12' WHERE id = 22;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 24 OR (name = 'Women''s Above 19-40' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (24, 'Women''s Above 19-40', 'WOMENS', 'FEMALE', 20, 39, 'ADMIN', '', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Women''s Above 19-40', category_type = 'WOMENS', gender = 'FEMALE', min_age = 20, max_age = 39, type = 'ADMIN', description = '' WHERE id = 24;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 3 OR (name = 'Women''s Above 19' AND community_id = gen_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (3, 'Women''s Above 19', 'WOMENS', 'FEMALE', 19, 50, 'DEFAULT', 'Sample Women''s Above 19 category', gen_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Women''s Above 19', category_type = 'WOMENS', gender = 'FEMALE', min_age = 19, max_age = 50, type = 'DEFAULT', description = 'Sample Women''s Above 19 category' WHERE id = 3;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 23 OR (name = 'Women''s Above 40' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (23, 'Women''s Above 40', 'WOMENS', 'FEMALE', 40, 60, 'ADMIN', 'Senior''s Above 40', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Women''s Above 40', category_type = 'WOMENS', gender = 'FEMALE', min_age = 40, max_age = 60, type = 'ADMIN', description = 'Senior''s Above 40' WHERE id = 23;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM sports_player_category WHERE id = 20 OR (name = 'Men''s Above 39' AND community_id = le_comm_id)) THEN
        INSERT INTO sports_player_category (id, name, category_type, gender, min_age, max_age, type, description, community_id)
        VALUES (20, 'Men''s Above 39', 'MENS', 'MALE', 40, 60, 'ADMIN', 'Senior''s Above 39', le_comm_id);
    ELSE
        UPDATE sports_player_category SET name = 'Men''s Above 39', category_type = 'MENS', gender = 'MALE', min_age = 40, max_age = 60, type = 'ADMIN', description = 'Senior''s Above 39' WHERE id = 20;
    END IF;
    PERFORM setval('sports_player_category_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_player_category), false);
END $$;
