-- Dungeon Finder: the custom raid and world-boss maps have LFGDungeons.dbc rows but neither a
-- `lfg_dungeon_template` row nor an `areatrigger_teleport` row, so LoadLFGDungeons
-- (src/server/game/DungeonFinding/LFGMgr.cpp:299-346) logs
-- "cant find areatrigger for map <map>" and refuses to queue them.
--
-- `areatrigger_teleport` cannot be filled in for those maps: a row needs an id that exists in
-- AreaTrigger.dbc and no such row exists for them. The start points below therefore go into
-- `lfg_dungeon_template`, which is the table LoadLFGDungeons reads before it falls back to the
-- trigger store.
--
-- Every coordinate is copied from an in-game checked `.teleport` point in
-- rev_20261026_00_coa_ascension_zone_teleports.sql; nothing here is estimated:
--   535 Naxxramas_535  (3216.67, -4283.33, 355.82, 0)
--   881 AzuregosPvE    (2916.67, -4783.33, 243.22, 0)
--   888 LethonPVE      (-10565.7, -448.72, 60.43, 0.2474)
--   890 AtalzulPVE     (3317.79, -4859.58, 167.36, 5.4585)
--   891 KaldrosPVE     (-1787.07, 427.74, -82.3, 3.4754)
--
-- Deliberately not covered here because the repository holds no verified start point:
--   1781 Forgotten Mine (3305) and 1912 TorWatha (400, 1400, 2400): no teleport point and no
--     WorldSafeLocs graveyard for those maps.
--   908 The Frozen Reach (2009, 2010, 2011): the only candidate point was dropped from the
--     teleport list as broken, the remaining points are interior locations, not the entrance.
--   973-976 and 989-997: their maps are missing from Map.dbc, so the LFGDungeons.dbc rows are stale.
--   986, 987, 988: the LFG rows point at arena/battleground maps, not at the boss they name.
DELETE FROM `lfg_dungeon_template` WHERE `dungeonId` IN (597, 598, 599, 600, 888, 890, 911, 10006, 10010, 11006, 11010, 12006, 12010, 13006, 13010);
INSERT INTO `lfg_dungeon_template` (`dungeonId`, `name`, `position_x`, `position_y`, `position_z`, `orientation`, `VerifiedBuild`) VALUES
(597, '纳克萨玛斯', 3216.67, -4283.33, 355.82, 0, 0),
(598, '纳克萨玛斯', 3216.67, -4283.33, 355.82, 0, 0),
(599, '纳克萨玛斯', 3216.67, -4283.33, 355.82, 0, 0),
(600, '纳克萨玛斯', 3216.67, -4283.33, 355.82, 0, 0),
(888, '莱索恩（PvE）', -10565.7, -448.72, 60.43, 0.2474, 0),
(890, '阿塔祖尔', 3317.79, -4859.58, 167.36, 5.4585, 0),
(911, '卡尔德罗斯·深渊（PvE）', -1787.07, 427.74, -82.3, 3.4754, 0),
(10006, '艾索雷葛斯（PvE）', 2916.67, -4783.33, 243.22, 0, 0),
(10010, '阿塔祖尔（PvE）', 3317.79, -4859.58, 167.36, 5.4585, 0),
(11006, '艾索雷葛斯（PvE）', 2916.67, -4783.33, 243.22, 0, 0),
(11010, '阿塔祖尔（PvE）', 3317.79, -4859.58, 167.36, 5.4585, 0),
(12006, '艾索雷葛斯（PvE）', 2916.67, -4783.33, 243.22, 0, 0),
(12010, '阿塔祖尔（PvE）', 3317.79, -4859.58, 167.36, 5.4585, 0),
(13006, '艾索雷葛斯（PvE）', 2916.67, -4783.33, 243.22, 0, 0),
(13010, '阿塔祖尔（PvE）', 3317.79, -4859.58, 167.36, 5.4585, 0);
