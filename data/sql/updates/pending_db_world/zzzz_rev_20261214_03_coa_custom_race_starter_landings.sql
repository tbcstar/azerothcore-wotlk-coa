-- Converge the stale starter landings that the early race ports left behind.
--
-- The author's porting scripts give every race one start.  `12_race_starts_1.8.2.sql` copies the
-- start of a template race per class:
--     UPDATE playercreateinfo p
--       JOIN coa_race_start r ON r.race = p.race
--       JOIN playercreateinfo t ON t.race = r.template AND t.class = p.class AND t.map <> 609
--       SET p.map = t.map, p.zone = t.zone, p.position_x = t.position_x, ... ;
-- and the older bootstrap files (`3_races_1.5.sql`, `20_allraces_v12.sql`) copy a whole template
-- race with `INSERT ... SELECT ... FROM playercreateinfo WHERE race = <template>`.  No author file
-- gives one class a different spawn point than its race mates.
--
-- The ported races still carry the residue of that copy: where the template race did not have the
-- class at copy time, the `t.class = p.class` join matched nothing and the older value survived -
-- the Human start for the Night Elf and Dwarf templates, the Orc start for the Tauren ones.  Race
-- 14 is the proof: the three classes Night Elf was missing until rev_20261214_01 (2, 7, 9) are
-- exactly the three race 14 still spawned at the Human start.
--
-- This file only rewrites existing (race, class) rows onto the start their own race already uses.
-- It never inserts, never deletes, never touches map 609 (Death Knight rows), and re-running it
-- changes nothing.
--
-- Verified on the 253 test world: 14 rows changed, every affected race ends with a single start
-- (map <> 609), the row count is unchanged and the Death Knight rows are untouched; the table was
-- restored afterwards.

START TRANSACTION;

-- Night Elf template (race 14 copies race 4): classes 2, 7, 9 still sat on the Human start
UPDATE `playercreateinfo`
SET `map` = 1, `zone` = 141, `position_x` = 10311.3, `position_y` = 832.463, `position_z` = 1326.41, `orientation` = 5.69632
WHERE `race` = 14 AND `class` IN (2, 7, 9) AND `map` <> 609;

-- Dwarf template (race 48 copies race 3): classes 7, 8 still sat on the Human start
UPDATE `playercreateinfo`
SET `map` = 0, `zone` = 1, `position_x` = -6240.32, `position_y` = 331.033, `position_z` = 382.758, `orientation` = 6.17716
WHERE `race` = 48 AND `class` IN (7, 8) AND `map` <> 609;

-- Night Elf template (race 59 copies race 4): class 8 still sat on the Human start
UPDATE `playercreateinfo`
SET `map` = 1, `zone` = 141, `position_x` = 10311.3, `position_y` = 832.463, `position_z` = 1326.41, `orientation` = 5.69632
WHERE `race` = 59 AND `class` = 8 AND `map` <> 609;

-- Tauren template (race 66 copies race 6): class 2 still sat on the Orc start
UPDATE `playercreateinfo`
SET `map` = 1, `zone` = 215, `position_x` = -2917.58, `position_y` = -257.98, `position_z` = 52.9968, `orientation` = 0
WHERE `race` = 66 AND `class` = 2 AND `map` <> 609;

-- Dwarf template (race 67 copies race 3): classes 7, 8 still sat on the Human start
UPDATE `playercreateinfo`
SET `map` = 0, `zone` = 1, `position_x` = -6240.32, `position_y` = 331.033, `position_z` = 382.758, `orientation` = 6.17716
WHERE `race` = 67 AND `class` IN (7, 8) AND `map` <> 609;

-- Dwarf template (race 68 copies race 3): classes 7, 8 still sat on the Human start
UPDATE `playercreateinfo`
SET `map` = 0, `zone` = 1, `position_x` = -6240.32, `position_y` = 331.033, `position_z` = 382.758, `orientation` = 6.17716
WHERE `race` = 68 AND `class` IN (7, 8) AND `map` <> 609;

-- Tauren template (race 69 copies race 6): class 2 still sat on the Orc start
UPDATE `playercreateinfo`
SET `map` = 1, `zone` = 215, `position_x` = -2917.58, `position_y` = -257.98, `position_z` = 52.9968, `orientation` = 0
WHERE `race` = 69 AND `class` = 2 AND `map` <> 609;

-- Tauren template (race 70 copies race 6): class 2 still sat on the Orc start
UPDATE `playercreateinfo`
SET `map` = 1, `zone` = 215, `position_x` = -2917.58, `position_y` = -257.98, `position_z` = 52.9968, `orientation` = 0
WHERE `race` = 70 AND `class` = 2 AND `map` <> 609;

-- Night Elf template (race 71 copies race 4): class 8 still sat on the Human start
UPDATE `playercreateinfo`
SET `map` = 1, `zone` = 141, `position_x` = 10311.3, `position_y` = 832.463, `position_z` = 1326.41, `orientation` = 5.69632
WHERE `race` = 71 AND `class` = 8 AND `map` <> 609;

COMMIT;
