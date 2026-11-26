-- ============================================================================
-- sports_meta_sample_data.sql
-- Predefined sports metadata extracted from production dump
-- ============================================================================
INSERT INTO sports_meta (id, name, icon, format, active, created_at, updated_at) VALUES
(1, 'Cricket', 'ðŸ��', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 'Football', 'âš½', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 'Badminton', 'ðŸ�¸', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(4, 'Basketball', 'ðŸ�€', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(5, 'Beach Volleyball', 'ðŸ��', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(6, 'Billiards', 'ðŸŽ±', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(7, 'Bowling', 'ðŸŽ³', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(8, 'Carrom', 'ðŸ”´', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(9, 'Chess', 'â™Ÿï¸�', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(10, 'Cricket (Tennis Ball)', 'ðŸ��', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 'Cycling', 'ðŸš´', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(12, 'Dart', 'ðŸŽ¯', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 'Foosball', 'âš½', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(14, 'Grass Volleyball', 'ðŸ��', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(15, 'Kabaddi', 'ðŸ¤¼', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(16, 'Pickleball', 'ðŸ�“', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(17, 'Pool', 'ðŸŽ±', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, 'Running (100M)', 'ðŸ�ƒ', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(19, 'Running (1500M)', 'ðŸ�ƒ', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(20, 'Running (200M)', 'ðŸ�ƒ', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(21, 'Running (400M)', 'ðŸ�ƒ', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(22, 'Running (800M)', 'ðŸ�ƒ', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(23, 'Running (Others)', 'ðŸ�ƒ', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(24, 'Snooker', 'ðŸŽ±', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(25, 'Soccer', 'âš½', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(26, 'Squash', 'ðŸŽ¾', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(27, 'Swimming Race', 'ðŸ�Š', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(28, 'Table Tennis', 'ðŸ�“', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(29, 'Tennis', 'ðŸŽ¾', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(30, 'Throwball', 'ðŸ¤¾', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(31, 'Tug of War', 'ðŸª¢', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(32, 'Volleyball', 'ðŸ��', 'TEAM', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(33, 'Skating', 'ðŸ�†', 'SINGLES', true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(37, 'ska', 'ðŸ�†', 'SINGLES', false, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT (id) DO UPDATE SET
  name = EXCLUDED.name,
  icon = EXCLUDED.icon,
  format = EXCLUDED.format,
  active = EXCLUDED.active,
  updated_at = CURRENT_TIMESTAMP;

SELECT setval('sports_meta_id_seq', (SELECT COALESCE(MAX(id), 0) + 1 FROM sports_meta), false);
