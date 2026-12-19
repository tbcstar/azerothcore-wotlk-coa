-- Simplified Chinese for the player-visible spell text the 2026-12-19 upstream merge brought in
-- (Conquest-of-AzerothCore upstream/Conquest-of-AzerothCore 84bfd1f99f). The English source of every statement is one
-- of the files that merge added: rev_20261218_01_stormbringer_conductive_aura_visibility (coa_client_spell_description
-- 567573, 92098, 567560) and rev_20261218_40_mythic_dm_north_ironaya_damage_tooltips (spell_dbc 9985002, 9985003,
-- 9985314, 9985317, 9985319, 9985320, 9985329, 9985350, 9985353, 9985356).
-- Every statement guards on the English value it replaces, so a database that already carries Chinese, or one where a
-- later upstream change rewrote the text, is left untouched, and the file can be applied again without changing rows.
-- Terminology follows the existing translations in this directory: 导电 (Conductive), 传导 (Conduction), 洪水 (Deluge),
-- 盐水 (Brine), 电击 (Shock), 电刑 (Electrocute), 湍流之怒 (Torrential Wrath). The ten spell_dbc rows are also written
-- to *_Lang_enUS because this fork keeps that slot in sync with the Chinese text the client shows, and their damage
-- numbers follow the new upstream values (12306 -> 8302, 7617 -> 5332, 983 -> 737, 2437 -> 2071, 12187 -> 10359,
-- 7812 -> 6640).

START TRANSACTION;

-- 567573 Conductive: the buff tooltip now names Conduction, Deluge and Electrocute.
UPDATE `coa_client_spell_description`
SET `ToolTip` = '使传导和洪水的伤害提高 ${$w1}%$?s300619[，并使电刑每层提高 $300619s1%][]$?s706661[（洪水每层额外提高 $706661s1%）][]。\r\n\r\n由洪水和湍流之怒消耗。'
WHERE `ID` = 567573
    AND `Description` = ''
    AND `ToolTip` = 'Increases the damage of Conduction and Deluge by ${$w1}%$?s300619[, and Electrocute by $300619s1% per stack][]$?s706661[ (plus $706661s1% per stack for Deluge)][].\r\n\r\nConsumed by Deluge and Torrential Wrath.';

-- 92098 Conductive: Brine and Shock now grant Conductive; Torrential Wrath and Deluge trigger Conduction.
UPDATE `coa_client_spell_description`
SET `Description` = '10级被动\n\n$?s560020[盐水][电击]现在使你获得导电，持续 $567573d，最多叠加 $567573u 次，并使传导和洪水的伤害每层提高 $567573s1%。\n\n湍流之怒和洪水会触发传导，并消耗全部导电的伤害层数。\n@s:567560:0@'
WHERE `ID` = 92098
    AND `Description` = '|cFF66DDFFLevel 10 Passive|r\r\n$?s560020[|cFFFFFFFFBrine|r][|cffffffffShock|r] now grants |cff4fd1c5Conductive|r for $567573d, stacking up to $567573u times and increasing |cff4fd1c5Conduction|r and |cffffffffDeluge|r damage by $567573s1% per stack.\r\n\r\n|cffffffffTorrential Wrath|r and |cffffffffDeluge|r trigger |cff4fd1c5Conduction|r and consume all |cff4fd1c5Conductive|r damage stacks.\r\n@s:567560:0@'
    AND `ToolTip` IS NULL;

-- 567560 Conduction: each Conductive stack raises the damage and is consumed by the cast.
UPDATE `coa_client_spell_description`
SET `Description` = '造成 ${$cond($gt($spfr, $spn), $567560m1*$<scalingbp>+$spfr*.585, $567560m1*$<scalingbp>+$spn*.35)} 点冰霜伤害，每层导电使其伤害提高 $567573s1%（消耗所有层数）。',
    `ToolTip` = '造成 ${$567560m1*$<scalingbp>+$SP*.35} 点冰霜伤害，每层导电使其伤害提高 $567573s1%（消耗所有层数）。'
WHERE `ID` = 567560
    AND `Description` = 'Deals ${$cond($gt($spfr, $spn), $567560m1*$<scalingbp>+$spfr*.585, $567560m1*$<scalingbp>+$spn*.35)} Frost Damage, increased by $567573s1% for each stack of |cff4fd1c5Conductive|r (consuming all stacks).'
    AND `ToolTip` = 'Deals ${$567560m1*$<scalingbp>+$SP*.35} Frost Damage, increased by $567573s1% for each stack of |cff4fd1c5Conductive|r (consuming all stacks).';

-- The ten mythic extra-ability tooltips rev_20261218_40_mythic_dm_north_ironaya_damage_tooltips updates: Titan
-- Overload, Arcane Detonation, Arcane Overload, Book of Flames, Groundbreaker, Ogre Toss and Execute Order. Each
-- row keeps its existing Chinese name and aura text; only the description numbers change.
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '泰坦过载', `Name_Lang_zhCN` = '泰坦过载', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '用泰坦能量充能目标。4 秒后引爆，对 6 码内的所有敌人造成 8302 点奥术伤害，由所有敌人分摊。', `Description_Lang_zhCN` = '用泰坦能量充能目标。4 秒后引爆，对 6 码内的所有敌人造成 8302 点奥术伤害，由所有敌人分摊。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16, `AuraDescription_Lang_enUS` = '4 秒后引爆。伤害由 6 码内的所有敌人分摊。', `AuraDescription_Lang_zhCN` = '4 秒后引爆。伤害由 6 码内的所有敌人分摊。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 9985002 AND `Description_Lang_enUS` = 'Charges the target with titan energy. After 4 sec it detonates for 8302 Arcane damage, split between all enemies within 6 yards.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '奥术引爆', `Name_Lang_zhCN` = '奥术引爆', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '造成 8302 点奥术伤害，由 6 码内的所有敌人分摊。', `Description_Lang_zhCN` = '造成 8302 点奥术伤害，由 6 码内的所有敌人分摊。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985003 AND `Description_Lang_enUS` = '8302 Arcane damage, split between all enemies within 6 yards.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '奥术过载', `Name_Lang_zhCN` = '奥术过载', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '伊莫尔萨引导 15 秒，随后他的护盾爆炸，对整支队伍造成 5332 点暗影伤害。奥术球可降低伤害。', `Description_Lang_zhCN` = '伊莫尔萨引导 15 秒，随后他的护盾爆炸，对整支队伍造成 5332 点暗影伤害。奥术球可降低伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985314 AND `Description_Lang_enUS` = 'Immol''thar channels for 15 sec, then his shield explodes for 5332 Shadow damage to the whole party. Arcane orbs reduce the damage.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '奥术过载', `Name_Lang_zhCN` = '奥术过载', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '伊莫尔萨的护盾爆炸，对整支队伍造成 5332 点暗影伤害。', `Description_Lang_zhCN` = '伊莫尔萨的护盾爆炸，对整支队伍造成 5332 点暗影伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985317 AND `Description_Lang_enUS` = 'Immol''thar''s shield explodes for 5332 Shadow damage to the whole party.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '火焰之书', `Name_Lang_zhCN` = '火焰之书', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '每秒对整支队伍造成 737 点火焰伤害。', `Description_Lang_zhCN` = '每秒对整支队伍造成 737 点火焰伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985319 AND `Description_Lang_enUS` = 'Inflicts 737 Fire damage to the whole party every second.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '火焰之书', `Name_Lang_zhCN` = '火焰之书', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '737 点火焰伤害。', `Description_Lang_zhCN` = '737 点火焰伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985320 AND `Description_Lang_enUS` = '737 Fire damage.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '碎地', `Name_Lang_zhCN` = '碎地', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '莫尔达朝两名玩家砸向地面。冲击波沿每条线路行进，对击中的所有人造成 2071 点物理伤害。', `Description_Lang_zhCN` = '莫尔达朝两名玩家砸向地面。冲击波沿每条线路行进，对击中的所有人造成 2071 点物理伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985329 AND `Description_Lang_enUS` = 'Mol''dar smashes the ground towards two players. A shockwave travels along each line, inflicting 2071 Physical damage to everyone it hits.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '抛掷食人魔', `Name_Lang_zhCN` = '抛掷食人魔', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '芬古斯抓住一名玩家并将其掷向另一名玩家。落地造成 10359 点伤害，由 5 码内所有玩家分摊。', `Description_Lang_zhCN` = '芬古斯抓住一名玩家并将其掷向另一名玩家。落地造成 10359 点伤害，由 5 码内所有玩家分摊。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985350 AND `Description_Lang_enUS` = 'Fengus grabs a player and hurls them at another player. The landing inflicts 10359 damage, split between everyone within 5 yards.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '抛掷食人魔', `Name_Lang_zhCN` = '抛掷食人魔', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '10359 点伤害由 5 码内所有玩家分摊。', `Description_Lang_zhCN` = '10359 点伤害由 5 码内所有玩家分摊。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985353 AND `Description_Lang_enUS` = '10359 damage split between everyone within 5 yards.';
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '处决命令', `Name_Lang_zhCN` = '处决命令', `Name_Lang_Mask` = `Name_Lang_Mask` | 16, `Description_Lang_enUS` = '行刑者践踏该玩家，造成 6640 点物理伤害。', `Description_Lang_zhCN` = '行刑者践踏该玩家，造成 6640 点物理伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 9985356 AND `Description_Lang_enUS` = 'The executioner tramples the player for 6640 Physical damage.';
COMMIT;
