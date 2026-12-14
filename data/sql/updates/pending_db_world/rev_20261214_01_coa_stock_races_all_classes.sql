-- Fill the remaining race-class start gaps of the vanilla races against the client CharBaseInfo.
--
-- The CoA client's CharBaseInfo.dbc (patch-ZZZZZZZZZF.MPQ) offers every vanilla race
-- (1, 2, 3, 4, 5, 6, 7, 8, 10, 11) all 32 class ids. Twenty-six of those pairs had no
-- `playercreateinfo` row at all, so ObjectMgr::LoadPlayerInfo never published them and
-- Player::Create refused the race/class pair with CHAR_CREATE_ERROR:
--   Human 7, 11 | Orc 2, 5, 11 | Dwarf 9, 11 | Night Elf 2, 7, 9 | Undead 7, 11
--   Tauren 4, 5, 8, 9 | Gnome 2, 3, 7, 11 | Troll 2 | Blood Elf 7, 11 | Draenei 4, 9, 11
--
-- Positions come from the live table: every row below copies, byte for byte, the start its
-- race already uses (Blood Elf and Draenei share the Undead and Night Elf starts, Gnome the
-- precise Dun Morogh one). Death Knight rows stay on map 609 and are not touched.
--
-- The three legacy Gnome rows (classes 4, 8, 9) carried an integer-truncated position
-- (-6240, 331, 383); they are rewritten onto the race's precise start so that a race no
-- longer has two spawn points, which also makes the audit query in the task report return
-- no rows.
--
-- Skill and racial coverage needs no extra rows here: `playercreateinfo_skills` carries the
-- racial and language lines with `classMask` = 0, and CoaRacialSync reconciles racial spells
-- from SkillLineAbility at login.
--
-- Not covered on purpose: races 9, 19 and 55 have no `player_race_stats`, no
-- `playercreateinfo` and no racial or language skill rows, so they are not enabled in this
-- world database; opening class pairs for them would create characters with no stat
-- modifiers and no racials.
--
-- Verified on the 253 test world: 935 -> 961 rows, every stock race now 32/32, one start per
-- race, the audit query returns no stock-race row; the table was restored afterwards.

START TRANSACTION;

-- Human (race 1): 2 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 1 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(1,7,0,12,-8949.95,-132.493,83.5312,0),
(1,11,0,12,-8949.95,-132.493,83.5312,0);

-- Orc (race 2): 3 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 5;
DELETE FROM `playercreateinfo` WHERE `race` = 2 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(2,2,1,14,-618.518,-4251.67,38.718,0),
(2,5,1,14,-618.518,-4251.67,38.718,0),
(2,11,1,14,-618.518,-4251.67,38.718,0);

-- Dwarf (race 3): 2 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 9;
DELETE FROM `playercreateinfo` WHERE `race` = 3 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(3,9,0,1,-6240.32,331.033,382.758,6.17716),
(3,11,0,1,-6240.32,331.033,382.758,6.17716);

-- NightElf (race 4): 3 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 4 AND `class` = 9;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(4,2,1,141,10311.3,832.463,1326.41,5.69632),
(4,7,1,141,10311.3,832.463,1326.41,5.69632),
(4,9,1,141,10311.3,832.463,1326.41,5.69632);

-- Undead (race 5): 2 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 5 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(5,7,0,85,1676.71,1678.31,121.67,2.70526),
(5,11,0,85,1676.71,1678.31,121.67,2.70526);

-- Tauren (race 6): 4 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 4;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 5;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 8;
DELETE FROM `playercreateinfo` WHERE `race` = 6 AND `class` = 9;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(6,4,1,215,-2917.58,-257.98,52.9968,0),
(6,5,1,215,-2917.58,-257.98,52.9968,0),
(6,8,1,215,-2917.58,-257.98,52.9968,0),
(6,9,1,215,-2917.58,-257.98,52.9968,0);

-- Gnome (race 7): 4 new start(s); classes 4, 8, 9 moved from the legacy integer position
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 2;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 3;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 11;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 4;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 8;
DELETE FROM `playercreateinfo` WHERE `race` = 7 AND `class` = 9;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(7,2,0,1,-6240.32,331.033,382.758,0),
(7,3,0,1,-6240.32,331.033,382.758,0),
(7,7,0,1,-6240.32,331.033,382.758,0),
(7,11,0,1,-6240.32,331.033,382.758,0),
(7,4,0,1,-6240.32,331.033,382.758,0),
(7,8,0,1,-6240.32,331.033,382.758,0),
(7,9,0,1,-6240.32,331.033,382.758,0);

-- Troll (race 8): 1 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 8 AND `class` = 2;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(8,2,1,14,-618.518,-4251.67,38.718,0);

-- BloodElf (race 10): 2 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 7;
DELETE FROM `playercreateinfo` WHERE `race` = 10 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(10,7,0,85,1676.71,1678.31,121.67,2.70526),
(10,11,0,85,1676.71,1678.31,121.67,2.70526);

-- Draenei (race 11): 3 new start(s)
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 4;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 9;
DELETE FROM `playercreateinfo` WHERE `race` = 11 AND `class` = 11;
INSERT INTO `playercreateinfo` (`race`, `class`, `map`, `zone`, `position_x`, `position_y`, `position_z`, `orientation`) VALUES
(11,4,1,141,10311.3,832.463,1326.41,5.69632),
(11,9,1,141,10311.3,832.463,1326.41,5.69632),
(11,11,1,141,10311.3,832.463,1326.41,5.69632);

COMMIT;
