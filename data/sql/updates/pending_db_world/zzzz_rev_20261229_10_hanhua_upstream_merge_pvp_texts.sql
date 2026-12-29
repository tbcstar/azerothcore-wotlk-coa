-- Hanhua (zhCN): player-visible text brought in by the 2026-12-28 PvP vendor update
-- (honor quartermasters Thorne and Korgash, Vik's arena categories, and the Zul'Farrak
-- Heroic/Mythic creature copies that carry no locale rows of their own).
-- Every UPDATE guards on the English value it replaces, and each zhCN locale row is
-- replaced for the same key. Icon prefixes inside gossip option texts are kept as they are.

START TRANSACTION;

-- Honor quartermasters created by rev_20261228_70.
UPDATE `creature_template` SET `name` = '索恩中尉', `subname` = '荣誉军需官' WHERE `entry` = 9948054 AND `name` = 'Lieutenant Thorne';
DELETE FROM `creature_template_locale` WHERE `entry` = 9948054 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (9948054, 'zhCN', '索恩中尉', '荣誉军需官');
UPDATE `creature_template` SET `name` = '科加什队长', `subname` = '荣誉军需官' WHERE `entry` = 9949054 AND `name` = 'Captain Korgash';
DELETE FROM `creature_template_locale` WHERE `entry` = 9949054 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (9949054, 'zhCN', '科加什队长', '荣誉军需官');

-- Vendor phases 3 to 5: game_event has no locale table, the description is the only text.
UPDATE `game_event` SET `description` = '征服艾泽拉斯 - PvP 第 1 赛季第 3 阶段商人' WHERE `eventEntry` = 199 AND `description` = 'Conquest of Azeroth - PvP Season 1 Phase 3 Vendors';
UPDATE `game_event` SET `description` = '征服艾泽拉斯 - PvP 第 1 赛季第 4 阶段商人' WHERE `eventEntry` = 200 AND `description` = 'Conquest of Azeroth - PvP Season 1 Phase 4 Vendors';
UPDATE `game_event` SET `description` = '征服艾泽拉斯 - PvP 第 1 赛季第 5 阶段商人' WHERE `eventEntry` = 221 AND `description` = 'Conquest of Azeroth - PvP Season 1 Phase 5 Vendors';

-- Gossip categories: the final state after rev_20261228_70/71/72 (72 drops Vik's OptionID 2 and 3).
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_bannerpvp_02:40:40:-22:0|tPvP 奖励' WHERE `MenuID` = 9948054 AND `OptionID` = 0 AND `OptionText` = '|TInterface/ICONS/inv_bannerpvp_02:40:40:-22:0|tPvP Rewards';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 0, 'zhCN', '|TInterface/ICONS/inv_bannerpvp_02:40:40:-22:0|tPvP 奖励');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_legionpvp7tier1:40:40:-22:0|t预备阶 - 下士 PvP 装备' WHERE `MenuID` = 9948054 AND `OptionID` = 1 AND `OptionText` = '|TInterface/ICONS/achievement_legionpvp7tier1:40:40:-22:0|tPre-Tier - Corporal''s PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 1 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 1, 'zhCN', '|TInterface/ICONS/achievement_legionpvp7tier1:40:40:-22:0|t预备阶 - 下士 PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|t第 1 阶 - PvP 饰品' WHERE `MenuID` = 9948054 AND `OptionID` = 2 AND `OptionText` = '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|tTier 1 - PvP Accessories';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 2 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 2, 'zhCN', '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|t第 1 阶 - PvP 饰品');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|t第 2 阶 - PvP 装备' WHERE `MenuID` = 9948054 AND `OptionID` = 3 AND `OptionText` = '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|tTier 2 - PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 3 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 3, 'zhCN', '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|t第 2 阶 - PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|t第 2 阶 - PvP 饰品' WHERE `MenuID` = 9948054 AND `OptionID` = 4 AND `OptionText` = '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|tTier 2 - PvP Accessories';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 4 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 4, 'zhCN', '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|t第 2 阶 - PvP 饰品');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|t传承 PvP 护甲' WHERE `MenuID` = 9948054 AND `OptionID` = 5 AND `OptionText` = '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|tLegacy PvP Armor';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 5 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 5, 'zhCN', '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|t传承 PvP 护甲');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_sword_11:40:40:-22:0|t传承 PvP 武器' WHERE `MenuID` = 9948054 AND `OptionID` = 6 AND `OptionText` = '|TInterface/ICONS/inv_sword_11:40:40:-22:0|tLegacy PvP Weapons';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 6 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 6, 'zhCN', '|TInterface/ICONS/inv_sword_11:40:40:-22:0|t传承 PvP 武器');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_jewelry_trinketpvp_01:40:40:-22:0|t传承 PvP 饰品' WHERE `MenuID` = 9948054 AND `OptionID` = 7 AND `OptionText` = '|TInterface/ICONS/inv_jewelry_trinketpvp_01:40:40:-22:0|tLegacy PvP Accessories';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948054 AND `OptionID` = 7 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948054, 7, 'zhCN', '|TInterface/ICONS/inv_jewelry_trinketpvp_01:40:40:-22:0|t传承 PvP 饰品');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_bannerpvp_01:40:40:-22:0|tPvP 奖励' WHERE `MenuID` = 9949054 AND `OptionID` = 0 AND `OptionText` = '|TInterface/ICONS/inv_bannerpvp_01:40:40:-22:0|tPvP Rewards';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 0, 'zhCN', '|TInterface/ICONS/inv_bannerpvp_01:40:40:-22:0|tPvP 奖励');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/Achievement_LegionPvP6Tier1:40:40:-22:0|t预备阶 - 步兵 PvP 装备' WHERE `MenuID` = 9949054 AND `OptionID` = 1 AND `OptionText` = '|TInterface/ICONS/Achievement_LegionPvP6Tier1:40:40:-22:0|tPre-Tier - Grunt''s PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 1 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 1, 'zhCN', '|TInterface/ICONS/Achievement_LegionPvP6Tier1:40:40:-22:0|t预备阶 - 步兵 PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|t第 1 阶 - PvP 饰品' WHERE `MenuID` = 9949054 AND `OptionID` = 2 AND `OptionText` = '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|tTier 1 - PvP Accessories';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 2 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 2, 'zhCN', '|TInterface/ICONS/inv_jewelry_ring_149:40:40:-22:0|t第 1 阶 - PvP 饰品');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|t第 2 阶 - PvP 装备' WHERE `MenuID` = 9949054 AND `OptionID` = 3 AND `OptionText` = '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|tTier 2 - PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 3 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 3, 'zhCN', '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|t第 2 阶 - PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|t第 2 阶 - PvP 饰品' WHERE `MenuID` = 9949054 AND `OptionID` = 4 AND `OptionText` = '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|tTier 2 - PvP Accessories';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 4 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 4, 'zhCN', '|TInterface/ICONS/inv_misc_necklace_6_0_021:40:40:-22:0|t第 2 阶 - PvP 饰品');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|t传承 PvP 护甲' WHERE `MenuID` = 9949054 AND `OptionID` = 5 AND `OptionText` = '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|tLegacy PvP Armor';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 5 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 5, 'zhCN', '|TInterface/ICONS/inv_helmet_05:40:40:-22:0|t传承 PvP 护甲');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_sword_11:40:40:-22:0|t传承 PvP 武器' WHERE `MenuID` = 9949054 AND `OptionID` = 6 AND `OptionText` = '|TInterface/ICONS/inv_sword_11:40:40:-22:0|tLegacy PvP Weapons';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 6 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 6, 'zhCN', '|TInterface/ICONS/inv_sword_11:40:40:-22:0|t传承 PvP 武器');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/inv_jewelry_trinketpvp_02:40:40:-22:0|t传承 PvP 饰品' WHERE `MenuID` = 9949054 AND `OptionID` = 7 AND `OptionText` = '|TInterface/ICONS/inv_jewelry_trinketpvp_02:40:40:-22:0|tLegacy PvP Accessories';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949054 AND `OptionID` = 7 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949054, 7, 'zhCN', '|TInterface/ICONS/inv_jewelry_trinketpvp_02:40:40:-22:0|t传承 PvP 饰品');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP 奖励' WHERE `MenuID` = 9948066 AND `OptionID` = 0 AND `OptionText` = '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP Rewards';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948066 AND `OptionID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948066, 0, 'zhCN', '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP 奖励');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_pvp_a_01:40:40:-22:0|t第 1 阶 - 中士 PvP 装备' WHERE `MenuID` = 9948066 AND `OptionID` = 1 AND `OptionText` = '|TInterface/ICONS/achievement_pvp_a_01:40:40:-22:0|tTier 1 - Sergeant''s PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948066 AND `OptionID` = 1 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948066, 1, 'zhCN', '|TInterface/ICONS/achievement_pvp_a_01:40:40:-22:0|t第 1 阶 - 中士 PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|t第 2 阶 - 队长 PvP 装备' WHERE `MenuID` = 9948066 AND `OptionID` = 2 AND `OptionText` = '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|tTier 2 - Captain''s PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9948066 AND `OptionID` = 2 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9948066, 2, 'zhCN', '|TInterface/ICONS/achievement_pvp_a_02:40:40:-22:0|t第 2 阶 - 队长 PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP 奖励' WHERE `MenuID` = 9949066 AND `OptionID` = 0 AND `OptionText` = '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP Rewards';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949066 AND `OptionID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949066, 0, 'zhCN', '|TInterface/ICONS/achievement_arena_2v2_7:40:40:-22:0|tPvP 奖励');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_pvp_h_01:40:40:-22:0|t第 1 阶 - 队长 PvP 装备' WHERE `MenuID` = 9949066 AND `OptionID` = 1 AND `OptionText` = '|TInterface/ICONS/achievement_pvp_h_01:40:40:-22:0|tTier 1 - Captain''s PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949066 AND `OptionID` = 1 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949066, 1, 'zhCN', '|TInterface/ICONS/achievement_pvp_h_01:40:40:-22:0|t第 1 阶 - 队长 PvP 装备');
UPDATE `gossip_menu_option` SET `OptionText` = '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|t第 2 阶 - 百夫长 PvP 装备' WHERE `MenuID` = 9949066 AND `OptionID` = 2 AND `OptionText` = '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|tTier 2 - Centurion''s PvP Gear';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9949066 AND `OptionID` = 2 AND `Locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `Locale`, `OptionText`) VALUES (9949066, 2, 'zhCN', '|TInterface/ICONS/achievement_pvp_h_02:40:40:-22:0|t第 2 阶 - 百夫长 PvP 装备');

-- The Heroic / Mythic creature copies built with SELECT * at entry + 100000 / + 200000 by
-- zzzz_rev_20261225_02 (6231 尖端机器人, 7732 复制虫) and zzzz_rev_20261228_10 (7789 沙怒智障者,
-- 8156 安图苏尔的仆从) inherit the Chinese name of their source row in creature_template,
-- so they need no locale row here.

COMMIT;
