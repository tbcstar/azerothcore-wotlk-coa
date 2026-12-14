-- Starting action bars for the stock (race, class) pairs added by
-- rev_20261214_01_coa_stock_races_all_classes.sql.
--
-- Those 26 pairs had a playercreateinfo row but no playercreateinfo_action row, so a
-- character of such a pair entered the world with an empty action bar.
--
-- Values are copied from the pairs that already have bars (all 1116 stock rows are
-- type 0 = spell); nothing here is invented:
--   * the class keys are the skeleton every donor of that class agrees on, taken from
--     the donor named in each block (1/2 = Human paladin, 2/3 = Orc hunter, ...);
--   * the racial key is the one the target race already uses in its own rows;
--   * button = next free slot after the class keys, which is where every existing racial row
--     sits except the Human rows (9, or 10 when the class has four keys) and the Dwarf
--     Find Treasure companion slot (one past Stoneform). The new pairs follow both.
--
-- Client evidence checked before writing (Spell.dbc + SkillLineAbility.dbc of the 3.3.5
-- client) - the author's own rows are NOT consistent here, so this file deviates on purpose:
--   * 33697 and 33702 are both "Blood Fury" (orcs). 33697 has SkillLineAbility skillLine 125,
--     raceMask 0x2 = Orc only; 33702 has no SkillLineAbility row at all. The author puts
--     33697 on 19 races' shaman rows, i.e. also on non-orc shamans which can never use it.
--     The new shaman pairs here therefore get the race's own racial instead of 33697:
--     1/7 59752 (human), 4/7 58984 (night elf), 5/7 20577 (undead), 7/7 20589 (gnome),
--     10/7 28730 (blood elf). The orc 2/7 keeps 33697, and the pre-existing non-orc shaman
--     rows are left untouched (out of scope for this file).
--   * the other racials used here do match their race's SkillLineAbility row: 59752 human 0x1,
--     20594 + 2481 dwarf 0x4, 58984 night elf 0x8, 20577 undead 0x10, 20549 tauren 0x20,
--     20589 gnome 0x40, 26297 troll 0x80, 59542 draenei 0x400 (28730 blood elf has raceMask 0).
--   * Gift of the Naaru exists as per-class variants: 59542 generic (paladin row),
--     59543 hunter, 59544 priest, 59545 death knight, 59547 shaman, 59548 mage, 28880 warrior.
--     There is no paladin/rogue/warlock/druid-specific variant in the client, so 11/4 (rogue),
--     11/9 (warlock) and 11/11 (druid) reuse the generic 59542.
--
-- Each `-- $B$` block is one pair; the block header names the donor it was copied from.
-- Every pair is deleted first, so re-running the file is a no-op in effect.

START TRANSACTION;

-- $B$ 1/7 Human shaman: 4 row(s), class keys from 2/7
-- racial 59752 - race 1 rows put its racial on 9/10 (1/5, 1/8, 1/9)
DELETE FROM `playercreateinfo_action` WHERE `race` = 1 AND `class` = 7;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(1, 7, 0, 6603, 0),
(1, 7, 1, 403, 0),
(1, 7, 2, 331, 0),
(1, 7, 9, 59752, 0);

-- $B$ 1/11 Human druid: 3 row(s), class keys from 4/11
-- racial 59752 - race 1 rows put its racial on 9/10 (1/5, 1/8, 1/9)
DELETE FROM `playercreateinfo_action` WHERE `race` = 1 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(1, 11, 0, 5176, 0),
(1, 11, 1, 5185, 0),
(1, 11, 9, 59752, 0);

-- $B$ 2/2 Orc paladin: 4 row(s), class keys from 1/2
-- racial 20572 - race 2 uses 20572 on 2/1, 2/3, 2/4, 2/6
DELETE FROM `playercreateinfo_action` WHERE `race` = 2 AND `class` = 2;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(2, 2, 0, 6603, 0),
(2, 2, 1, 21084, 0),
(2, 2, 2, 635, 0),
(2, 2, 3, 20572, 0);

-- $B$ 2/5 Orc priest: 3 row(s), class keys from 1/5
-- racial 20572 - race 2 uses 20572 on 2/1, 2/3, 2/4, 2/6
DELETE FROM `playercreateinfo_action` WHERE `race` = 2 AND `class` = 5;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(2, 5, 0, 585, 0),
(2, 5, 1, 2050, 0),
(2, 5, 2, 20572, 0);

-- $B$ 2/11 Orc druid: 3 row(s), class keys from 4/11
-- racial 20572 - race 2 uses 20572 on 2/1, 2/3, 2/4, 2/6
DELETE FROM `playercreateinfo_action` WHERE `race` = 2 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(2, 11, 0, 5176, 0),
(2, 11, 1, 5185, 0),
(2, 11, 2, 20572, 0);

-- $B$ 3/9 Dwarf warlock: 4 row(s), class keys from 1/9
-- racial 20594, 2481 - race 3 always pairs 20594 with 2481 (3/2, 3/3, 3/4, 3/5)
DELETE FROM `playercreateinfo_action` WHERE `race` = 3 AND `class` = 9;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(3, 9, 0, 686, 0),
(3, 9, 1, 687, 0),
(3, 9, 2, 20594, 0),
(3, 9, 3, 2481, 0);

-- $B$ 3/11 Dwarf druid: 4 row(s), class keys from 4/11
-- racial 20594, 2481 - race 3 always pairs 20594 with 2481 (3/2, 3/3, 3/4, 3/5)
DELETE FROM `playercreateinfo_action` WHERE `race` = 3 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(3, 11, 0, 5176, 0),
(3, 11, 1, 5185, 0),
(3, 11, 2, 20594, 0),
(3, 11, 3, 2481, 0);

-- $B$ 4/2 NightElf paladin: 4 row(s), class keys from 1/2
-- racial 58984 - race 4 uses 58984 on 4/3, 4/4, 4/5, 4/11
DELETE FROM `playercreateinfo_action` WHERE `race` = 4 AND `class` = 2;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(4, 2, 0, 6603, 0),
(4, 2, 1, 21084, 0),
(4, 2, 2, 635, 0),
(4, 2, 3, 58984, 0);

-- $B$ 4/7 NightElf shaman: 4 row(s), class keys from 2/7
-- racial 58984 - race 4 uses 58984 on 4/3, 4/4, 4/5, 4/11 (not 33697 - orc only)
DELETE FROM `playercreateinfo_action` WHERE `race` = 4 AND `class` = 7;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(4, 7, 0, 6603, 0),
(4, 7, 1, 403, 0),
(4, 7, 2, 331, 0),
(4, 7, 3, 58984, 0);

-- $B$ 4/9 NightElf warlock: 3 row(s), class keys from 1/9
-- racial 58984 - race 4 uses 58984 on 4/3, 4/4, 4/5, 4/11
DELETE FROM `playercreateinfo_action` WHERE `race` = 4 AND `class` = 9;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(4, 9, 0, 686, 0),
(4, 9, 1, 687, 0),
(4, 9, 2, 58984, 0);

-- $B$ 5/7 Undead shaman: 4 row(s), class keys from 2/7
-- racial 20577 - race 5 uses 20577 on 5/4, 5/8, 5/9 (not 33697 - orc only)
DELETE FROM `playercreateinfo_action` WHERE `race` = 5 AND `class` = 7;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(5, 7, 0, 6603, 0),
(5, 7, 1, 403, 0),
(5, 7, 2, 331, 0),
(5, 7, 3, 20577, 0);

-- $B$ 5/11 Undead druid: 3 row(s), class keys from 4/11
-- racial 20577 - race 5 uses 20577 on 5/4, 5/8, 5/9
DELETE FROM `playercreateinfo_action` WHERE `race` = 5 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(5, 11, 0, 5176, 0),
(5, 11, 1, 5185, 0),
(5, 11, 2, 20577, 0);

-- $B$ 6/4 Tauren rogue: 5 row(s), class keys from 1/4
-- racial 20549 - race 6 uses 20549 on 6/3, 6/7, 6/11
DELETE FROM `playercreateinfo_action` WHERE `race` = 6 AND `class` = 4;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(6, 4, 0, 6603, 0),
(6, 4, 1, 1752, 0),
(6, 4, 2, 2098, 0),
(6, 4, 3, 2764, 0),
(6, 4, 4, 20549, 0);

-- $B$ 6/5 Tauren priest: 3 row(s), class keys from 1/5
-- racial 20549 - race 6 uses 20549 on 6/3, 6/7, 6/11
DELETE FROM `playercreateinfo_action` WHERE `race` = 6 AND `class` = 5;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(6, 5, 0, 585, 0),
(6, 5, 1, 2050, 0),
(6, 5, 2, 20549, 0);

-- $B$ 6/8 Tauren mage: 3 row(s), class keys from 1/8
-- racial 20549 - race 6 uses 20549 on 6/3, 6/7, 6/11
DELETE FROM `playercreateinfo_action` WHERE `race` = 6 AND `class` = 8;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(6, 8, 0, 133, 0),
(6, 8, 1, 168, 0),
(6, 8, 2, 20549, 0);

-- $B$ 6/9 Tauren warlock: 3 row(s), class keys from 1/9
-- racial 20549 - race 6 uses 20549 on 6/3, 6/7, 6/11
DELETE FROM `playercreateinfo_action` WHERE `race` = 6 AND `class` = 9;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(6, 9, 0, 686, 0),
(6, 9, 1, 687, 0),
(6, 9, 2, 20549, 0);

-- $B$ 7/2 Gnome paladin: 4 row(s), class keys from 1/2
-- racial 20589 - race 7 carries 20589 on 7/6 at button 10
DELETE FROM `playercreateinfo_action` WHERE `race` = 7 AND `class` = 2;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(7, 2, 0, 6603, 0),
(7, 2, 1, 21084, 0),
(7, 2, 2, 635, 0),
(7, 2, 3, 20589, 0);

-- $B$ 7/3 Gnome hunter: 4 row(s), class keys from 2/3
-- racial 20589 - race 7 carries 20589 on 7/6 at button 10
DELETE FROM `playercreateinfo_action` WHERE `race` = 7 AND `class` = 3;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(7, 3, 0, 6603, 0),
(7, 3, 1, 2973, 0),
(7, 3, 2, 75, 0),
(7, 3, 3, 20589, 0);

-- $B$ 7/7 Gnome shaman: 4 row(s), class keys from 2/7
-- racial 20589 - race 7 carries 20589 on 7/6 at button 10 (not 33697 - orc only)
DELETE FROM `playercreateinfo_action` WHERE `race` = 7 AND `class` = 7;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(7, 7, 0, 6603, 0),
(7, 7, 1, 403, 0),
(7, 7, 2, 331, 0),
(7, 7, 3, 20589, 0);

-- $B$ 7/11 Gnome druid: 3 row(s), class keys from 4/11
-- racial 20589 - race 7 carries 20589 on 7/6 at button 10
DELETE FROM `playercreateinfo_action` WHERE `race` = 7 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(7, 11, 0, 5176, 0),
(7, 11, 1, 5185, 0),
(7, 11, 2, 20589, 0);

-- $B$ 8/2 Troll paladin: 4 row(s), class keys from 1/2
-- racial 26297 - race 8 uses 26297 on 8/3, 8/4, 8/5, 8/7, 8/8
DELETE FROM `playercreateinfo_action` WHERE `race` = 8 AND `class` = 2;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(8, 2, 0, 6603, 0),
(8, 2, 1, 21084, 0),
(8, 2, 2, 635, 0),
(8, 2, 3, 26297, 0);

-- $B$ 10/7 BloodElf shaman: 4 row(s), class keys from 2/7
-- racial 28730 - race 10 uses 28730 on 10/2, 10/3, 10/5, 10/8, 10/9 (not 33697 - orc only)
DELETE FROM `playercreateinfo_action` WHERE `race` = 10 AND `class` = 7;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(10, 7, 0, 6603, 0),
(10, 7, 1, 403, 0),
(10, 7, 2, 331, 0),
(10, 7, 3, 28730, 0);

-- $B$ 10/11 BloodElf druid: 3 row(s), class keys from 4/11
-- racial 28730 - race 10 uses 28730 on 10/2, 10/3, 10/5, 10/8, 10/9
DELETE FROM `playercreateinfo_action` WHERE `race` = 10 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(10, 11, 0, 5176, 0),
(10, 11, 1, 5185, 0),
(10, 11, 2, 28730, 0);

-- $B$ 11/4 Draenei rogue: 5 row(s), class keys from 1/4
-- racial 59542 - no rogue Gift variant exists; generic 59542 (paladin row) is reused
DELETE FROM `playercreateinfo_action` WHERE `race` = 11 AND `class` = 4;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(11, 4, 0, 6603, 0),
(11, 4, 1, 1752, 0),
(11, 4, 2, 2098, 0),
(11, 4, 3, 2764, 0),
(11, 4, 4, 59542, 0);

-- $B$ 11/9 Draenei warlock: 3 row(s), class keys from 1/9
-- racial 59542 - no warlock Gift variant exists; generic 59542 (paladin row) is reused
DELETE FROM `playercreateinfo_action` WHERE `race` = 11 AND `class` = 9;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(11, 9, 0, 686, 0),
(11, 9, 1, 687, 0),
(11, 9, 2, 59542, 0);

-- $B$ 11/11 Draenei druid: 3 row(s), class keys from 4/11
-- racial 59542 - no druid Gift variant exists; generic 59542 (paladin row) is reused
DELETE FROM `playercreateinfo_action` WHERE `race` = 11 AND `class` = 11;
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(11, 11, 0, 5176, 0),
(11, 11, 1, 5185, 0),
(11, 11, 2, 59542, 0);

COMMIT;
