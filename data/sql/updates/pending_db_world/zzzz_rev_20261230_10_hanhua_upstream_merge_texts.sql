-- Simplified Chinese for the player-visible text added by the 2026-12-30 upstream merge (73df32e3e4).
-- The English sources are the new pending_db_world files added by that merge:
-- z_rev_20261227_10/11/12, z_rev_20261228_01/02/03/04/05,
-- z_rev_20261229_01/02, zzzz_rev_20261228_10/20 and zzzz_rev_20261229_15.
-- The upstream files stay untouched so the next pull merges cleanly. Every statement guards on
-- the English source it replaces (or, for rows an older Chinese migration overwrote on a fresh database,
-- that older Chinese value too), so reruns are no-ops and later upstream rewording is preserved.
-- Placeholders ($d, $s1, $/10;..., $<scalingbp>, |cff...|r, @s:500523:0@, \r\n) stay verbatim.
-- Terminology follows the existing Reaper localization: 灵魂突刺, 收割之魂, 灵魂灌注,
-- 受难灵魂, 恐惧之潮, 幽魂之力, 幽灵守卫, 强化形态, 夺魂者, 精华缚者, 折磨者.

START TRANSACTION;

-- Reaper client tooltips (coa_client_spell_description).
UPDATE `coa_client_spell_description`
SET `Description` = '|cFF66DDFF等级 10 被动|r\r\n消耗|cFFFFFFFF灵魂灌注|r现在会使|cFFFFFFFF受难灵魂|r的冷却时间缩短 $/1000;504558s1 秒。\r\n\r\n在拥有 3 层|cff5ee2ff收割之魂|r时使用|cFFFFFFFF受难灵魂|r，会额外获得 1 层充能。'
WHERE `ID` = 92147
    AND `Description` IN ('|cFF66DDFFLevel 10 Passive|r\r\nConsuming |cFFFFFFFFSoul Infusion|r now reduces the cooldown of |cFFFFFFFFTormented Souls|r by $/1000;504558s1 sec.\r\n\r\nUsing |cFFFFFFFFTormented Souls|r with 3 |cff5ee2ffReaped Souls|r provides an additional charge.', '等级 10 被动：消耗灵魂灌注现在使受难灵魂的冷却时间缩短 3 秒。');

UPDATE `coa_client_spell_description`
SET `Description` = '|cff5ee2ff生成 1 层收割之魂|r\r\n挥舞你的镰刀横扫一圈，对 $a1 码内至多 $i 名敌人造成等同于|cffffffff灵魂突刺|r全部伤害的暗影伤害。\r\n\r\n为你恢复等同于一次|cffffffff灵魂突刺|r治疗量的生命值，每命中一名敌人还会额外恢复该次治疗量的 10%。\r\n\r\n每命中一名敌人，生成 1 个|cFFFFFFFF灵魂碎片|r和 $/10;359019s1 点符文能量。'
WHERE `ID` = 500523
    AND `Description` = '|cff5ee2ffGenerates 1 Reaped Soul|r\r\nUnleash your scythe in a full circle, striking up to $i enemies within $a1 yds for the full damage of |cffffffffSoul Strike|r as Shadow damage.\r\n\r\nHeals you for the same amount as a |cffffffffSoul Strike|r, and an additional 10% of your |cffffffffSoul Strike|r''s heal for each enemy hit.\r\n\r\nGenerates 1 |cFFFFFFFFSoul Fragment|r and $/10;359019s1 Runic Power per enemy hit.';

UPDATE `coa_client_spell_description`
SET `Description` = '将|cff5ee2ff收割之魂|r储存在武器中，并将其能量转化为|cFFFFFFFF灵魂箭|r。\r\n\r\n在 6 秒内，你每次使用近战技能都会向命中的敌人及其前方 15 码内的所有敌人发射一枚|cFFFFFFFF灵魂箭|r，每 0.5 秒至多触发一次，造成 ${$500627m1*$<scalingbp>+$AP*.4} 点暗影冰霜伤害。未使用的|cFFFFFFFF灵魂箭|r会在时间结束前自动发射。\r\n\r\n消耗|cff5ee2ff收割之魂|r与|cff5ee2ff灵魂灌注|r。'
WHERE `ID` = 500631
    AND `Description` IN ('Store |cff5ee2ffReaped Souls|r in your weapon and transform their energy into |cFFFFFFFFSoul Bolts|r.\r\n\r\nFor 6 sec, each melee ability you use launches one |cFFFFFFFFSoul Bolt|r at the enemy struck and all enemies in front of you within 15 yards, up to once every 0.5 sec, dealing ${$500627m1*$<scalingbp>+$AP*.4} Shadowfrost Damage. Unused |cFFFFFFFFSoul Bolts|r launch on their own before the time ends.\r\n\r\nConsumes |cff5ee2ffReaped Souls|r and |cff5ee2ffSoul Infusion|r.', '将收割之魂储存在武器中，并将其能量转化为灵魂箭。灵魂箭在 5 秒内向前射出，每发对直线上的敌人造成 650 × 等级系数 + 40% 攻击强度的暗影冰霜伤害。消耗收割之魂与灵魂灌注。冷却时间：20 秒。');

UPDATE `coa_client_spell_description`
SET `Description` = '|cffffffff灵魂突刺|r 现在会盗取目标的部分力量，持续 $800436d，并以更高的数值转化为你的收益。\r\n\r\n在相同持续时间内，你的生命值上限提高 3%，目标的攻击强度降低 10%。'
WHERE `ID` = 560919
    AND `Description` IN ('|cffffffffSoul Strike|r now steals some of the target''s Strength for $800436d, granting it to you at increased value.\r\n\r\nFor the same duration, your maximum health is increased by 3% and the target''s Attack Power is reduced by 10%.', '|cffffffff灵魂突刺|r 现在会盗取目标的部分力量，持续 $800436d，并以更高的数值转化为你的收益。');

UPDATE `coa_client_spell_description`
SET `ToolTip` = '$u 层时，使灵魂突刺转化为歼灭。'
WHERE `ID` = 573289
    AND `ToolTip` = 'At $u stacks, transforms Soul Strike into Decimate.';

UPDATE `coa_client_spell_description`
SET `Description` = '进入强化形态，持续 $d，生成 $/10;359505s1 点符文能量，使受到的所有伤害降低 25%，并使你的招架几率提高 25%。',
    `ToolTip` = '受到的所有伤害降低 25%。招架几率提高 25%。'
WHERE `ID` = 680337
    AND `Description` IN ('Assume a bolstered form for $d, generating $/10;359505s1 Runic Power, reducing all damage taken by 25% and increasing your parry chance by 25%.', '进入强化形态，持续 15 秒，生成 30 点符文能量，并使你的护甲与招架几率提高 30%。')
    AND `ToolTip` = 'Damage taken reduced by 25%. Parry chance increased by 25%.';

UPDATE `coa_client_spell_description`
SET `Description` = '|cFF66DDFF等级 50 被动|r\r\n每第 6 次施放|cffffffff灵魂突刺|r，会使你的下一次|cffffffff灵魂突刺|r转化为|cffffffff歼灭|r，持续 15 秒。@s:500523:0@',
    `ToolTip` = '每第 6 次施放 |cffffffff灵魂突刺|r 会使你的下一次 |cffffffff灵魂突刺|r 转化为 |cffffffff歼灭|r，持续 15 秒。@s:500523:0@'
WHERE `ID` = 704193
    AND `Description` IN ('|cFF66DDFFLevel 50 Passive|r\r\nEvery 6th cast of |cffffffffSoul Strike|r transforms your next |cffffffffSoul Strike|r into |cffffffffDecimate|r for 15 sec.@s:500523:0@', '等级 50 被动：每第 6 次施放收割，会使下一次收割变为毁灭横扫，持续 15 秒。')
    AND `ToolTip` = 'Every 6th |cffffffffSoul Strike|r transforms your next |cffffffffSoul Strike|r into |cffffffffDecimate|r for 15 sec.@s:500523:0@';

UPDATE `coa_client_spell_description`
SET `Description` = '|cffffffff恐惧之潮|r造成的伤害现在会使|cFFFFFFFF受难灵魂|r的冷却时间缩短 $/1000;582751s1 秒。|cffffffff收割|r现在会使敌人的攻击有 1% 的几率未命中你，持续 8 秒，最多叠加 9 次。'
WHERE `ID` = 704356
    AND `Description` IN ('Damage dealt with |cffffffffDreadwake|r now reduces the cooldown of |cFFFFFFFFTormented Souls|r by $/1000;582751s1 sec. |cffffffffReap|r now causes enemy attacks to miss you by 1% for 8 seconds, stacking up to 9 times.', '恐惧之潮造成的伤害现在使受难灵魂的冷却时间缩短 1 秒。');

UPDATE `coa_client_spell_description`
SET `Description` = '|cFF66DDFF等级 40 被动|r\r\n使你的耐力提高，数值等同于你的护甲穿透等级，但不计入|cffffffff幽魂之力|r提供的加成。\r\n\r\n|cffffffff活魂之甲|r\r\n你的过量治疗会把游离的灵魂碎片束缚在你的躯体上，使每一次攻击都令你的生命之血愈发厚重。\r\n\r\n你自身收割者技能以及|cffffffff幽灵守卫|r产生的过量治疗，有 25% 会添加到你的生命值上限中，持续 25 秒。每次获取的持续时间独立计算。\r\n\r\n该额外生命值的上限为你最大生命值乘以护甲穿透百分比，并且不会提高基于生命值上限或已损失生命值的治疗量。'
WHERE `ID` = 706784
    AND `Description` IN ('|cFF66DDFFLevel 40 Passive|r\r\nIncreases your Stamina equal to your Armor penetration rating, excluding the bonus from |cffffffffSpectre Strength|r.\r\n\r\n|cffffffffArmor of Living Souls|r\r\nYour overheals bind stray soul-fragments to your frame, thickening your lifeblood with every strike.\r\n\r\n25% of the overhealing from your own Reaper abilities and your |cffffffffSpectral Warden|r is added to your maximum health for 25 sec. Each gain has its own duration.\r\n\r\nThis bonus health cannot exceed your Armor penetration percentage of your maximum health, and does not increase healing based on maximum or missing health.', '等级 40 被动：使你的耐力等同于你的护甲穿透等级。');

UPDATE `coa_client_spell_description`
SET `ToolTip` = '攻击强度降低 10%。'
WHERE `ID` = 800437
    AND `ToolTip` = 'Attack Power reduced by 10%.';

UPDATE `coa_client_spell_description`
SET `Description` = '使你的总力量提高 $s1%，并使你的总护甲穿透提高其数值的 $s2%。'
WHERE `ID` = 804671
    AND `Description` IN ('Increases your total Strength by $s1% and your total Armor penetration by $s2% of its value.', '使你的力量与护甲穿透提高 5%。');

UPDATE `coa_client_spell_description`
SET `Description` = '使你的总力量提高 $s1%，并使你的总护甲穿透提高其数值的 $s2%。'
WHERE `ID` = 807886
    AND `Description` = 'Increases your total Strength by $s1% and your total Armor penetration by $s2% of its value.';

-- Reaper buffs and dungeon spell rows (spell_dbc locale columns live on the same table).
UPDATE `spell_dbc`
SET `Name_Lang_zhCN` = '活魂之甲',
    `Name_Lang_Mask` = `Name_Lang_Mask` | 16,
    `AuraDescription_Lang_zhCN` = '生命值已满时，治疗会提高你的生命值上限。',
    `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16
WHERE `ID` = 707099
    AND `Name_Lang_enUS` = 'Armor of Living Souls';

UPDATE `spell_dbc`
SET `Name_Lang_zhCN` = '夺魂者',
    `Name_Lang_Mask` = `Name_Lang_Mask` | 16,
    `AuraDescription_Lang_zhCN` = '灵魂被收割的感觉使敌人的攻击有几率未命中。',
    `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16
WHERE `ID` = 707135
    AND `Name_Lang_enUS` = 'Soultaker';

UPDATE `spell_dbc`
SET `Name_Lang_zhCN` = '喷出臌胀物',
    `Name_Lang_Mask` = `Name_Lang_Mask` | 16,
    `Description_Lang_zhCN` = '标记喷出臌胀物的区域。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 9985463
    AND `Name_Lang_enUS` = 'Expel Bloat';

UPDATE `spell_dbc`
SET `Name_Lang_zhCN` = '虚空链接',
    `Name_Lang_Mask` = `Name_Lang_Mask` | 16,
    `Description_Lang_zhCN` = '将大法师阿鲁高与一名随机敌人链接 5 秒。被链接的敌人将承受阿鲁高所受全部伤害的 30%。',
    `Description_Lang_Mask` = `Description_Lang_Mask` | 16,
    `AuraDescription_Lang_zhCN` = '与大法师阿鲁高链接。你承受他受到伤害的 30%。',
    `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16
WHERE `ID` = 9985462
    AND `Name_Lang_enUS` = 'Void Link';

-- The Wrath of Arkkoroc decorative water spray (9560100): main row plus zhCN locale.
UPDATE `creature_template` SET `name` = '水花' WHERE `entry` = 9560100 AND `name` = 'Water Spray';
DELETE FROM `creature_template_locale` WHERE `entry` = 9560100 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `name`) VALUES (9560100, 'zhCN', '水花');

COMMIT;
