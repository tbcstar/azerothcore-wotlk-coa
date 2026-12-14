-- Complete race-class start coverage for the vanilla races against the client CharBaseInfo.
--
-- The CoA client's CharBaseInfo.dbc (patch-ZZZZZZZZZF.MPQ) offers every vanilla race
-- (1, 2, 3, 4, 5, 6, 7, 8, 10, 11) all 32 class ids, but `playercreateinfo` only carried
-- 14 to 20 of them per race, so ObjectMgr::LoadPlayerInfo never published the rest and
-- Player::Create refused those race/class pairs with CHAR_CREATE_ERROR.
--
-- Each row reuses the race's own unambiguous existing start: every vanilla race has exactly
-- one non-Death-Knight start (map != 609), so the new classes land where the race already
-- spawns. Skill and racial coverage needs no extra rows here: `playercreateinfo_skills`
-- carries the racial and language lines with `classMask` = 0, and CoaRacialSync reconciles
-- racial spells from SkillLineAbility at login.
--
-- Not covered on purpose (see the task report): races 9, 19 and 55 have no
-- `player_race_stats`, no `playercreateinfo` and no racial or language skill rows, so they
-- are not enabled in this world database; opening class pairs for them would create
-- characters with no stat modifiers and no racials.

START TRANSACTION;

-- Human (race 1): 18 start(s), from its existing map 0 zone 12 position.
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 12;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 13;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 15;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 19;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 20;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 22;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 27;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 30;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(1,7,0,12,-8949.95,-132.493,83.5312,0),
(1,11,0,12,-8949.95,-132.493,83.5312,0),
(1,12,0,12,-8949.95,-132.493,83.5312,0),
(1,13,0,12,-8949.95,-132.493,83.5312,0),
(1,15,0,12,-8949.95,-132.493,83.5312,0),
(1,16,0,12,-8949.95,-132.493,83.5312,0),
(1,18,0,12,-8949.95,-132.493,83.5312,0),
(1,19,0,12,-8949.95,-132.493,83.5312,0),
(1,20,0,12,-8949.95,-132.493,83.5312,0),
(1,21,0,12,-8949.95,-132.493,83.5312,0),
(1,22,0,12,-8949.95,-132.493,83.5312,0),
(1,23,0,12,-8949.95,-132.493,83.5312,0),
(1,24,0,12,-8949.95,-132.493,83.5312,0),
(1,25,0,12,-8949.95,-132.493,83.5312,0),
(1,27,0,12,-8949.95,-132.493,83.5312,0),
(1,28,0,12,-8949.95,-132.493,83.5312,0),
(1,30,0,12,-8949.95,-132.493,83.5312,0),
(1,32,0,12,-8949.95,-132.493,83.5312,0);

-- Orc (race 2): 16 start(s), from its existing map 1 zone 14 position.
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 5;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 12;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 13;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 14;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 17;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 31;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(2,2,1,14,-618.518,-4251.67,38.718,0),
(2,5,1,14,-618.518,-4251.67,38.718,0),
(2,11,1,14,-618.518,-4251.67,38.718,0),
(2,12,1,14,-618.518,-4251.67,38.718,0),
(2,13,1,14,-618.518,-4251.67,38.718,0),
(2,14,1,14,-618.518,-4251.67,38.718,0),
(2,16,1,14,-618.518,-4251.67,38.718,0),
(2,17,1,14,-618.518,-4251.67,38.718,0),
(2,18,1,14,-618.518,-4251.67,38.718,0),
(2,21,1,14,-618.518,-4251.67,38.718,0),
(2,23,1,14,-618.518,-4251.67,38.718,0),
(2,24,1,14,-618.518,-4251.67,38.718,0),
(2,25,1,14,-618.518,-4251.67,38.718,0),
(2,28,1,14,-618.518,-4251.67,38.718,0),
(2,31,1,14,-618.518,-4251.67,38.718,0),
(2,32,1,14,-618.518,-4251.67,38.718,0);

-- Dwarf (race 3): 13 start(s), from its existing map 0 zone 1 position.
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 9;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 12;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 19;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 27;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 31;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(3,9,0,1,-6240.32,331.033,382.758,6.17716),
(3,11,0,1,-6240.32,331.033,382.758,6.17716),
(3,12,0,1,-6240.32,331.033,382.758,6.17716),
(3,16,0,1,-6240.32,331.033,382.758,6.17716),
(3,18,0,1,-6240.32,331.033,382.758,6.17716),
(3,19,0,1,-6240.32,331.033,382.758,6.17716),
(3,21,0,1,-6240.32,331.033,382.758,6.17716),
(3,24,0,1,-6240.32,331.033,382.758,6.17716),
(3,25,0,1,-6240.32,331.033,382.758,6.17716),
(3,27,0,1,-6240.32,331.033,382.758,6.17716),
(3,28,0,1,-6240.32,331.033,382.758,6.17716),
(3,31,0,1,-6240.32,331.033,382.758,6.17716),
(3,32,0,1,-6240.32,331.033,382.758,6.17716);

-- NightElf (race 4): 14 start(s), from its existing map 1 zone 141 position.
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 9;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 14;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 15;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 20;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 26;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 29;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 31;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(4,2,1,141,10311.3,832.463,1326.41,5.69632),
(4,7,1,141,10311.3,832.463,1326.41,5.69632),
(4,9,1,141,10311.3,832.463,1326.41,5.69632),
(4,14,1,141,10311.3,832.463,1326.41,5.69632),
(4,15,1,141,10311.3,832.463,1326.41,5.69632),
(4,18,1,141,10311.3,832.463,1326.41,5.69632),
(4,20,1,141,10311.3,832.463,1326.41,5.69632),
(4,21,1,141,10311.3,832.463,1326.41,5.69632),
(4,24,1,141,10311.3,832.463,1326.41,5.69632),
(4,25,1,141,10311.3,832.463,1326.41,5.69632),
(4,26,1,141,10311.3,832.463,1326.41,5.69632),
(4,29,1,141,10311.3,832.463,1326.41,5.69632),
(4,31,1,141,10311.3,832.463,1326.41,5.69632),
(4,32,1,141,10311.3,832.463,1326.41,5.69632);

-- Undead (race 5): 16 start(s), from its existing map 0 zone 85 position.
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 12;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 15;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 19;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 20;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 29;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 30;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(5,7,0,85,1676.71,1678.31,121.67,2.70526),
(5,11,0,85,1676.71,1678.31,121.67,2.70526),
(5,12,0,85,1676.71,1678.31,121.67,2.70526),
(5,15,0,85,1676.71,1678.31,121.67,2.70526),
(5,16,0,85,1676.71,1678.31,121.67,2.70526),
(5,18,0,85,1676.71,1678.31,121.67,2.70526),
(5,19,0,85,1676.71,1678.31,121.67,2.70526),
(5,20,0,85,1676.71,1678.31,121.67,2.70526),
(5,21,0,85,1676.71,1678.31,121.67,2.70526),
(5,23,0,85,1676.71,1678.31,121.67,2.70526),
(5,24,0,85,1676.71,1678.31,121.67,2.70526),
(5,25,0,85,1676.71,1678.31,121.67,2.70526),
(5,28,0,85,1676.71,1678.31,121.67,2.70526),
(5,29,0,85,1676.71,1678.31,121.67,2.70526),
(5,30,0,85,1676.71,1678.31,121.67,2.70526),
(5,32,0,85,1676.71,1678.31,121.67,2.70526);

-- Tauren (race 6): 13 start(s), from its existing map 1 zone 215 position.
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 4;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 5;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 8;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 9;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 12;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 26;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 27;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 31;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(6,4,1,215,-2917.58,-257.98,52.9968,0),
(6,5,1,215,-2917.58,-257.98,52.9968,0),
(6,8,1,215,-2917.58,-257.98,52.9968,0),
(6,9,1,215,-2917.58,-257.98,52.9968,0),
(6,12,1,215,-2917.58,-257.98,52.9968,0),
(6,16,1,215,-2917.58,-257.98,52.9968,0),
(6,18,1,215,-2917.58,-257.98,52.9968,0),
(6,24,1,215,-2917.58,-257.98,52.9968,0),
(6,25,1,215,-2917.58,-257.98,52.9968,0),
(6,26,1,215,-2917.58,-257.98,52.9968,0),
(6,27,1,215,-2917.58,-257.98,52.9968,0),
(6,31,1,215,-2917.58,-257.98,52.9968,0),
(6,32,1,215,-2917.58,-257.98,52.9968,0);

-- Gnome (race 7): 12 start(s), from its existing map 0 zone 1 position.
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 3;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 22;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(7,2,0,1,-6240.32,331.033,382.758,0),
(7,3,0,1,-6240.32,331.033,382.758,0),
(7,7,0,1,-6240.32,331.033,382.758,0),
(7,11,0,1,-6240.32,331.033,382.758,0),
(7,16,0,1,-6240.32,331.033,382.758,0),
(7,21,0,1,-6240.32,331.033,382.758,0),
(7,22,0,1,-6240.32,331.033,382.758,0),
(7,23,0,1,-6240.32,331.033,382.758,0),
(7,24,0,1,-6240.32,331.033,382.758,0),
(7,25,0,1,-6240.32,331.033,382.758,0),
(7,28,0,1,-6240.32,331.033,382.758,0),
(7,32,0,1,-6240.32,331.033,382.758,0);

-- Troll (race 8): 13 start(s), from its existing map 1 zone 14 position.
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 12;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 13;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 20;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 29;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 30;
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 31;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(8,2,1,14,-618.518,-4251.67,38.718,0),
(8,12,1,14,-618.518,-4251.67,38.718,0),
(8,13,1,14,-618.518,-4251.67,38.718,0),
(8,16,1,14,-618.518,-4251.67,38.718,0),
(8,18,1,14,-618.518,-4251.67,38.718,0),
(8,20,1,14,-618.518,-4251.67,38.718,0),
(8,21,1,14,-618.518,-4251.67,38.718,0),
(8,23,1,14,-618.518,-4251.67,38.718,0),
(8,24,1,14,-618.518,-4251.67,38.718,0),
(8,25,1,14,-618.518,-4251.67,38.718,0),
(8,29,1,14,-618.518,-4251.67,38.718,0),
(8,30,1,14,-618.518,-4251.67,38.718,0),
(8,31,1,14,-618.518,-4251.67,38.718,0);

-- BloodElf (race 10): 18 start(s), from its existing map 530 zone 3431 position.
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 14;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 17;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 19;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 20;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 21;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 22;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 26;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 27;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 30;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(10,7,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,11,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,14,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,16,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,17,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,18,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,19,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,20,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,21,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,22,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,23,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,24,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,25,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,26,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,27,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,28,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,30,530,3431,10349.6,-6357.29,33.4026,5.31605),
(10,32,530,3431,10349.6,-6357.29,33.4026,5.31605);

-- Draenei (race 11): 17 start(s), from its existing map 530 zone 3526 position.
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 4;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 9;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 14;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 16;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 17;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 18;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 19;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 22;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 23;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 24;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 25;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 26;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 28;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 30;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 31;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 32;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(11,4,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,9,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,11,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,14,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,16,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,17,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,18,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,19,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,22,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,23,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,24,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,25,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,26,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,28,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,30,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,31,530,3526,-3961.64,-13931.2,100.615,2.08364),
(11,32,530,3526,-3961.64,-13931.2,100.615,2.08364);

COMMIT;
