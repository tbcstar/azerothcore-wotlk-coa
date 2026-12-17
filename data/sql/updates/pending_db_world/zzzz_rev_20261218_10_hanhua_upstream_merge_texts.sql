-- Simplified Chinese for the player-visible text the 2026-12-18 upstream merge (e49fef4279) brought in.
-- The English source of every statement is one of the files that merge added to pending_db_world:
-- rev_20261215_524_coa_cultist_insanity_herald_text (coa_client_spell_description 500706),
-- rev_20261216_4476_coa_owner_approved_world_batch4 (gameobject_template 2201001-2201003),
-- rev_20261217_10_coa_cuckoo_cosmetic_spell (spell_dbc 84387) and
-- rev_20261217_14803_coa_creatures_objects_batch2 (spell_dbc 1004200-1004250 and their client rows).
-- Those upstream files are left untouched, so the next pull merges them cleanly.
-- Every statement guards on the English value it replaces: a row that already carries Chinese, or one a later
-- upstream change rewrote, is left alone, and the file can be applied again without changing anything.
-- Placeholders ($t1, $s1, $500727t1, $500728q1, $?s805120|s92131|s680750, |cffcfa6ff...|r, @s:803061:0@, \r\n)
-- are kept verbatim. Terminology: Insanity 疯狂, Total Madness 彻底疯狂, Portable Runeforge 便携符文熔炉.

START TRANSACTION;

-- Insanity 500706: the Herald branch keeps both tooltip halves, with the resource names localised.
UPDATE `coa_client_spell_description`
SET `Description` = '$?s805120|s92131|s680750[你在内心的躁动中觅得安宁。][达到 100 点|cffcfa6ff疯狂|r将使你进入|cffffffff彻底疯狂|r！ \r\n\r\n你的自主意识会本能地抵抗上古之神的侵蚀，处于非战斗状态时，每 $500727t1 秒使你损失 $500728q1 点|cffcfa6ff疯狂|r。 @s:803061:0@]'
WHERE `ID` = 500706
    AND `Description` = '$?s805120|s92131|s680750[You find peace in your inner turmoil.][Reaching 100 |cffcfa6ffInsanity|r will cause you to enter |cffffffffTotal Madness|r! \r\n\r\nYour sentience naturally fights against the Old God''s influence, causing you to lose $500728q1 |cffcfa6ffInsanity|r every $500727t1 sec while not in combat. @s:803061:0@]';

-- Portable Runeforge gameobjects 2201001-2201003 (display 128175-128177, SpellFocus 1552).
UPDATE `gameobject_template` SET `name` = '便携符文熔炉' WHERE `entry` = 2201001 AND `name` = 'Portable Runeforge';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2201001 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2201001, 'zhCN', '便携符文熔炉');

UPDATE `gameobject_template` SET `name` = '便携符文熔炉' WHERE `entry` = 2201002 AND `name` = 'Portable Runeforge';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2201002 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2201002, 'zhCN', '便携符文熔炉');

UPDATE `gameobject_template` SET `name` = '便携符文熔炉' WHERE `entry` = 2201003 AND `name` = 'Portable Runeforge';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2201003 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2201003, 'zhCN', '便携符文熔炉');

-- Cuckoo spell 84387 (item 262673 appearance): the name is the only text the record carries.
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '杜鹃', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 84387 AND `Name_Lang_enUS` = 'Cuckoo';

-- Vaelthara's 7 custom Apex spells 1004200-1004250: the upstream file rewrote the English copy only.
UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉从她命中的每一次攻击中汲取养分。与她接触会提升她的饥饿，避开接触则会使饥饿下降。',
    `AuraDescription_Lang_zhCN` = '薇尔萨拉命中目标时饥饿提升，被避开接触时饥饿下降。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16,
    `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16
WHERE `ID` = 1004200 AND `Description_Lang_enUS` = 'Vaelthara feeds on every blow she lands. Contact raises her Hunger; denying her contact drains it.';

UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉撕扯她的目标，造成 400 点物理伤害。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 1004210 AND `Description_Lang_enUS` = 'Vaelthara rakes her target for 400 physical damage.';

UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉朝她的猎物猛扑过去。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 1004220 AND `Description_Lang_enUS` = 'Vaelthara lunges at her prey.';

UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉扑到猎物身上，造成 600 点物理伤害。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 1004221 AND `Description_Lang_enUS` = 'Vaelthara lands on her prey for 600 physical damage.';

UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉正在猎杀你。',
    `AuraDescription_Lang_zhCN` = '薇尔萨拉正在猎杀你。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16,
    `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16
WHERE `ID` = 1004230 AND `Description_Lang_enUS` = 'Vaelthara is hunting you.';

UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉横扫周身的地面，将一切都击退。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 1004240 AND `Description_Lang_enUS` = 'Vaelthara sweeps the ground around her, knocking everything back.';

UPDATE `spell_dbc`
SET `Description_Lang_zhCN` = '薇尔萨拉被逼入绝境，战斗得更加凶猛。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 1004250 AND `Description_Lang_enUS` = 'Vaelthara is cornered and fights harder.';

-- Client tooltips for the same 7 spells (empty ToolTip stays empty in the upstream file).
UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉从她命中的每一次攻击中汲取养分。与她接触会提升她的饥饿，避开接触则会使饥饿下降。',
    `ToolTip` = '薇尔萨拉命中目标时饥饿提升，被避开接触时饥饿下降。'
WHERE `ID` = 1004200
    AND `Description` = 'Vaelthara feeds on every blow she lands. Contact raises her Hunger; denying her contact drains it.';

UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉撕扯她的目标，造成 400 点物理伤害。'
WHERE `ID` = 1004210
    AND `Description` = 'Vaelthara rakes her target for 400 physical damage.';

UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉朝她的猎物猛扑过去。'
WHERE `ID` = 1004220
    AND `Description` = 'Vaelthara lunges at her prey.';

UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉扑到猎物身上，造成 600 点物理伤害。'
WHERE `ID` = 1004221
    AND `Description` = 'Vaelthara lands on her prey for 600 physical damage.';

UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉正在猎杀你。',
    `ToolTip` = '薇尔萨拉正在猎杀你。'
WHERE `ID` = 1004230
    AND `Description` = 'Vaelthara is hunting you.';

UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉横扫周身的地面，将一切都击退。'
WHERE `ID` = 1004240
    AND `Description` = 'Vaelthara sweeps the ground around her, knocking everything back.';

UPDATE `coa_client_spell_description`
SET `Description` = '薇尔萨拉被逼入绝境，战斗得更加凶猛。',
    `ToolTip` = '伤害、攻击速度和移动速度提高。'
WHERE `ID` = 1004250
    AND `Description` = 'Vaelthara is cornered and fights harder.';

COMMIT;
