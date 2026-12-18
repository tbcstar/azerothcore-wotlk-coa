-- Hanhua (zhCN) overlay for English player-visible text pulled from upstream on 2026-12-18.
-- Covers the High-Risk refineries batch (Starving Cultist, Fashionable Necromancer, Goblin Tanner,
-- Vile Butcher, Highborne Tailor, Hell-Touched Warlock yells), the Shadowglen Challenge NPC
-- Challenger Ildrailya and the Kaldros raid map recreation.
-- The upstream files are left untouched, so the next pull merges them cleanly.
-- Base rows are updated only while they still carry the English value; locale rows use DELETE + INSERT.
-- Intentionally left alone: AIName, attributes, loot, spawn coordinates, map_dbc 884's MapName (the
-- client renders instance names from its own DBC patch, so server rows are not player visible), and
-- the mythic spell text already handled by zzzz_rev_20261217_10_hanhua_mythic_extra_ability_spells.sql.

START TRANSACTION;

-- High-Risk refineries: creature names and titles.
UPDATE `creature_template` SET `name` = '饥饿的教徒' WHERE `entry` = 911881 AND `name` = 'Starving Cultist';
UPDATE `creature_template` SET `subname` = '暮光之锤' WHERE `entry` = 911881 AND `subname` = 'Twilight''s Hammer';
DELETE FROM `creature_template_locale` WHERE `entry` = 911881 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (911881, 'zhCN', '饥饿的教徒', '暮光之锤');

UPDATE `creature_template` SET `name` = '时尚的死灵法师' WHERE `entry` = 110941 AND `name` = 'Fashionable Necromancer';
DELETE FROM `creature_template_locale` WHERE `entry` = 110941 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (110941, 'zhCN', '时尚的死灵法师');

-- Shadowglen Challenge NPC 10157256, matching Challenger Vilria 10157358.
UPDATE `creature_template` SET `name` = '挑战者伊尔德拉莉娅' WHERE `entry` = 10157256 AND `name` = 'Challenger Ildrailya';
UPDATE `creature_template` SET `subname` = '升级挑战与试炼' WHERE `entry` = 10157256 AND `subname` = 'Leveling Challenges and Trials';
DELETE FROM `creature_template_locale` WHERE `entry` = 10157256 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (10157256, 'zhCN', '挑战者伊尔德拉莉娅', '升级挑战与试炼');

-- High-Risk refineries: yells.
UPDATE `creature_text` SET `Text` = '记下来……引信得再短一点……' WHERE `CreatureID` = 918647 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Note to self... smaller fuse...';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 918647 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (918647, 0, 0, 'zhCN', '记下来……引信得再短一点……');

UPDATE `creature_text` SET `Text` = '完美！我的原型机终于有个活靶子了！' WHERE `CreatureID` = 918647 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'Perfect! A live target for my prototype!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 918647 AND `GroupID` = 1 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (918647, 1, 0, 'zhCN', '完美！我的原型机终于有个活靶子了！');

UPDATE `creature_text` SET `Text` = '连……都没来得及尝你一口……' WHERE `CreatureID` = 918555 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Didn''t even... get to taste ya...';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 918555 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (918555, 0, 0, 'zhCN', '连……都没来得及尝你一口……');

UPDATE `creature_text` SET `Text` = '不……我的作品……' WHERE `CreatureID` = 918588 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'No... my work...';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 918588 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (918588, 0, 0, 'zhCN', '不……我的作品……');

UPDATE `creature_text` SET `Text` = '不！没有凡人能击败我……！' WHERE `CreatureID` = 911882 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'No! No mortal can best me...!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 911882 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (911882, 0, 0, 'zhCN', '不！没有凡人能击败我……！');

UPDATE `creature_text` SET `Text` = '饥饿……永不……终结！' WHERE `CreatureID` = 911881 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'The hunger... Never... Ends!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 911881 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (911881, 0, 0, 'zhCN', '饥饿……永不……终结！');

UPDATE `creature_text` SET `Text` = '织机……从我手中滑走了。' WHERE `CreatureID` = 110941 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'The loom... slips from my grasp.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 110941 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (110941, 0, 0, 'zhCN', '织机……从我手中滑走了。');

COMMIT;
