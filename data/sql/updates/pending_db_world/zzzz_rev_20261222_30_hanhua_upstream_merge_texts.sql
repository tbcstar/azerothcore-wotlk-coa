-- Hanhua (zhCN): player-visible text brought in by the 2026-12-22 upstream merge
-- (Conquest-of-AzerothCore upstream/main cabc9f30f1). The new prestige quest texts (80954-80956),
-- the corrected weapon/spell tooltips (17153, 21948, 27675), the new Fire Elemental template (304210)
-- and the two spell-focus gameobjects (2399520, 2399521) arrived in English only. Every statement guards
-- on the English value it replaces, so a row that already carries Chinese is left untouched.

START TRANSACTION;

-- 80954-80956: Prestige: Battlegrounds, Dungeons and Open World.
UPDATE `quest_offer_reward` SET `RewardText` = '你做到了，$N！再次达到满级，还完成了五场战场。你的符文和代币就在这里。只要你准备好再来一次，尽管开口。' WHERE `ID` = 80954 AND `RewardText` = 'You did it, $N! Max level again, and five battlegrounds behind you. I have your runes and tokens right here. Whenever you''re ready to do it all over again, just ask.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 80954 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (80954, 'zhCN', '你做到了，$N！再次达到满级，还完成了五场战场。你的符文和代币就在这里。只要你准备好再来一次，尽管开口。');
UPDATE `quest_offer_reward` SET `RewardText` = '欢迎回来，$N！你再次达到了满级，并在途中通关了五个地下城。这些符文和代币归你了。如果想再来一轮，就来找我吧。' WHERE `ID` = 80955 AND `RewardText` = 'Welcome back, $N! You made it to max level again and cleared five dungeons on the way. These runes and tokens are yours. Come and see me if you''d like another go.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 80955 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (80955, 'zhCN', '欢迎回来，$N！你再次达到了满级，并在途中通关了五个地下城。这些符文和代币归你了。如果想再来一轮，就来找我吧。');
UPDATE `quest_offer_reward` SET `RewardText` = '你来了，$N！重回满级，还一路完成了 25 个世界任务。这是你的符文和代币。如果你还想重新开始，知道去哪里找我。' WHERE `ID` = 80956 AND `RewardText` = 'There you are, $N! Back at max level, with 25 world quests done along the way. Here are your runes and tokens. If you ever want to start over again, you know where to find me.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 80956 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (80956, 'zhCN', '你来了，$N！重回满级，还一路完成了 25 个世界任务。这是你的符文和代币。如果你还想重新开始，知道去哪里找我。');

UPDATE `quest_request_items` SET `CompletionText` = '升级还顺利吗，$N？达到满级并完成五场战场后，再来找我。' WHERE `ID` = 80954 AND `CompletionText` = 'How is the leveling going, $N? Come back once you''ve reached max level and finished five battlegrounds.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 80954 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (80954, 'zhCN', '升级还顺利吗，$N？达到满级并完成五场战场后，再来找我。');
UPDATE `quest_request_items` SET `CompletionText` = '升级还顺利吗，$N？达到满级并完成五个地下城后，再来找我。' WHERE `ID` = 80955 AND `CompletionText` = 'How is the leveling going, $N? Come back once you''ve reached max level and finished five dungeons.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 80955 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (80955, 'zhCN', '升级还顺利吗，$N？达到满级并完成五个地下城后，再来找我。');
UPDATE `quest_request_items` SET `CompletionText` = '升级还顺利吗，$N？达到满级并完成 25 个世界任务后，再来找我。' WHERE `ID` = 80956 AND `CompletionText` = 'How is the leveling going, $N? Come back once you''ve reached max level and finished 25 world quests.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 80956 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (80956, 'zhCN', '升级还顺利吗，$N？达到满级并完成 25 个世界任务后，再来找我。');

-- 17153 Gatorbite Axe bleed and 21948 Kang the Decapitator bleed.
UPDATE `coa_client_spell_description` SET `Description` = '使目标流血，在 $d 内造成 ${($m1+$ppl1)*10} 点伤害。' WHERE `ID` = 17153 AND `Description` = 'Wounds the target causing them to bleed for ${($m1+$ppl1)*10} damage over $d.' AND `ToolTip` = '';
UPDATE `coa_client_spell_description` SET `Description` = '使目标流血，在 $d 内造成 ${($m1+$ppl1)*10} 点伤害。', `ToolTip` = '每 $t1 秒造成 $s1 点流血伤害。' WHERE `ID` = 21948 AND `Description` = 'Wounds the target causing them to bleed for ${($m1+$ppl1)*10} damage over $d.' AND `ToolTip` = 'Bleeding for $s1 damage every $t1 sec.';

-- 27675 Draconic Infused Emblem: Chromatic Infusion.
UPDATE `coa_client_spell_description` SET `Description` = '在 $d 内使你的法术强度提高 ${$m1+$ppl1} 点。' WHERE `ID` = 27675 AND `Description` = 'Increases your spell power by ${$m1+$ppl1} for $d.' AND `ToolTip` = '';

-- 304210: Scorching Lodepebble guardian, a new creature template.
UPDATE `creature_template` SET `name` = '火元素' WHERE `entry` = 304210 AND `name` = 'Fire Elemental';
DELETE FROM `creature_template_locale` WHERE `entry` = 304210 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) SELECT `entry`, 'zhCN', `name` FROM `creature_template` WHERE `entry` = 304210 AND `name` = '火元素';

-- 2399520, 2399521: server-only spell-focus templates spawned at the Sepulcher and Tarren Mill.
UPDATE `gameobject_template` SET `name` = '铁砧法术焦点' WHERE `entry` = 2399520 AND `name` = 'Anvil Spell Focus';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2399520 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) SELECT `entry`, 'zhCN', `name` FROM `gameobject_template` WHERE `entry` = 2399520 AND `name` = '铁砧法术焦点';
UPDATE `gameobject_template` SET `name` = '大锅烹饪法术焦点' WHERE `entry` = 2399521 AND `name` = 'Cauldron Cooking Spell Focus';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2399521 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) SELECT `entry`, 'zhCN', `name` FROM `gameobject_template` WHERE `entry` = 2399521 AND `name` = '大锅烹饪法术焦点';

COMMIT;
