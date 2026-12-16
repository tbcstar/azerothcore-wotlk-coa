-- Simplified Chinese for the player-visible text the 2026-12-16 upstream merge brought in
-- (Conquest-of-AzerothCore upstream/Conquest-of-AzerothCore 6b7002d00a). The English source of every statement is one
-- of the files that merge added: rev_20261214_00_greench_blizzard (9426016), rev_20261214_12939_coa_empowered_boon_buff_texts
-- (523524, 523523), rev_20261214_13229_coa_terrasmash_proc_chance (706220), rev_20261214_14822_coa_resources_of_the_earth_typo
-- (560548), rev_20261214_15104_coa_therazanes_rage_periods_text (503736, 503735),
-- rev_20261214_15279_coa_hand_of_a_god_seismic_wave_text (561208) and rev_20261215_01_cultist_summoning_obelisk_completion
-- (gameobject 194113).
-- Every statement guards on the English value it replaces, so a database that already carries Chinese, or one where a
-- later upstream change rewrote the text, is left untouched, and the file can be applied again without changing rows.
-- Terminology follows the existing translations in this directory: 野爪 (Wildclaw), 双头飞龙之咬 (Rylak's Bite),
-- 大地母亲之手 (Hand of the Earthmother), 地震波 (Seismic Wave), 晶核 (Geode), 回能 (Replenishment), 诡秘 (Eldritch).
-- 503735's Description is empty in the upstream file and stays empty; only its ToolTip is translated.

START TRANSACTION;

-- 9426016 Greench Blizzard: the area damage text replaced "Snow pelts everyone below the sleigh".
UPDATE `coa_client_spell_description`
SET `Description` = '寒冰从天而降，对 8 码范围内的敌人每 $t1 秒造成相当于其最大生命值 $s1% 的冰霜伤害。',
    `ToolTip` = '每 $t1 秒受到相当于最大生命值 $s1% 的冰霜伤害。'
WHERE `ID` = 9426016
    AND `Description` = 'Ice falls from the sky over the area, dealing $s1% of maximum health as Frost damage every $t1 sec to enemies within 8 yards.'
    AND `ToolTip` = 'Taking $s1% of maximum health as Frost damage every $t1 sec.';

-- 9426016 also carries the streamed Spell.dbc text, which this fork keeps equal to the client text. The guard accepts
-- either the English source or the synced Chinese row that zzzz_rev_20261216_10_hanhua_upstream_enus_sync left behind.
UPDATE `spell_dbc`
SET `Description_Lang_enUS` = '寒冰从天而降，对 8 码范围内的敌人每 $t1 秒造成相当于其最大生命值 $s1% 的冰霜伤害。',
    `Description_Lang_zhCN` = '寒冰从天而降，对 8 码范围内的敌人每 $t1 秒造成相当于其最大生命值 $s1% 的冰霜伤害。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 9426016
    AND `Description_Lang_enUS` IN ('Snow pelts everyone below the sleigh.', '飞雪倾泻在雪橇下方的每个人身上。');

-- 523524 Empowered Boon of the Bear: Wildclaw and Rylak's Bite damage for $d.
UPDATE `coa_client_spell_description`
SET `Description` = '野爪和双头飞龙之咬的伤害提高 $s1%，持续 $d。',
    `ToolTip` = '野爪和双头飞龙之咬的伤害提高 ${$w1}%，持续 $d。'
WHERE `ID` = 523524
    AND `Description` = 'Increases the damage of |cffffffffWildclaw|r and |cffffffffRylak''s Bite|r by $s1% for $d.'
    AND `ToolTip` = 'Increases the damage of |cffffffffWildclaw|r and |cffffffffRylak''s Bite|r by ${$w1}% for $d.';

-- 523523 Empowered Boon of the Turtle: damage taken for $d.
UPDATE `coa_client_spell_description`
SET `Description` = '受到的伤害降低 $s1%，持续 $d。',
    `ToolTip` = '受到的伤害降低 ${$w1}%。'
WHERE `ID` = 523523
    AND `Description` = 'Reduces damage taken by $s1% for $d.'
    AND `ToolTip` = 'Damage taken reduced by ${$w1}%.';

-- 706220 Terrasmash: the off hand launches a Geode at the literal 60%.
UPDATE `coa_client_spell_description`
SET `Description` = '你的副手武器造成的伤害现在有60%的几率向敌人发射一枚晶核。@s:804002:0@'
WHERE `ID` = 706220
    AND `Description` = 'Damage dealt by your off hand weapon now has a 60% chance to launch a |cffffffffGeode|r at the enemy.@s:804002:0@';

-- 560548 Resources of the Earth: critical strike chance and Replenishment for allies.
UPDATE `coa_client_spell_description`
SET `Description` = '使你的暴击几率提高 $s2%，且你的暴击现在会为盟友提供回能。@s:1257670:0@'
WHERE `ID` = 560548
    AND `Description` = 'Increases your critical strike chance by $s2% and your critical strikes now grant allies |cffffffffReplenishment|r.@s:1257670:0@';

-- 503736 Therazane's Rage: Rage every 503735t1 sec and mana every 503735t3 sec for 503735d.
UPDATE `coa_client_spell_description`
SET `Description` = '产生 $s3% 的最大法力值和 $/10;s1 点怒气，并在 $503735d 秒内每 $503735t1 秒额外产生 $/10;503735s1 点怒气、每 $503735t3 秒产生 ${$503735m3+$503735ppl3} 点法力值。'
WHERE `ID` = 503736
    AND `Description` = 'Generates $s3% maximum mana and $/10;s1 Rage, plus an additional $/10;503735s1 Rage every $503735t1 sec and ${$503735m3+$503735ppl3} mana every $503735t3 sec for $503735d.';

-- 503735 Therazane's Rage buff: the ToolTip's mana comes every $t3 sec.
UPDATE `coa_client_spell_description`
SET `ToolTip` = '每秒产生 $/10;s1 点怒气，每 $t3 秒产生 ${$w3} 点法力值。'
WHERE `ID` = 503735
    AND `Description` = ''
    AND `ToolTip` = 'Generating $/10;s1 Rage per second and ${$w3} mana every $t3 sec.';

-- 561208 Hand of a God: the DBC mask lowers the Rage cost of both spells.
UPDATE `coa_client_spell_description`
SET `Description` = '大地母亲之手和地震波的怒气消耗减少 $/10;s1。'
WHERE `ID` = 561208
    AND `Description` = 'Reduces the Rage cost of |cffffffffHand of the Earthmother|R and |cffffffffSeismic Wave|R by $/10;s1.';

-- 194113 Eldritch Obelisk: the reusable obelisk the cultist ritual completion places.
UPDATE `gameobject_template`
SET `name` = '诡秘方尖碑'
WHERE `entry` = 194113
    AND `name` = 'Eldritch Obelisk';

DELETE FROM `gameobject_template_locale` WHERE `entry` = 194113 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES
(194113, 'zhCN', '诡秘方尖碑');

COMMIT;
