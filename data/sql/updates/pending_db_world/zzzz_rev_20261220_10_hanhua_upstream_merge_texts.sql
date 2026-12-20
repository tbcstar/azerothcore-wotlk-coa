-- Simplified Chinese for the player-visible text the 2026-12-20 upstream merge brought in
-- (Conquest-of-AzerothCore upstream/main 803d0d6d64). Every English guard below is the value one of the files that
-- merge added writes: rev_20261217_00_greench_blizzard_ring_and_damage (creature 9426017, spells 9426017, 9426007),
-- rev_20261218_02_witch_doctor_godslayer_single_target_tooltip (806289, 680906, 562715-562719) and
-- rev_20261219_00_witch_doctor_shadowhunting_parity (801607, 811111-811115, 811117, 681222).
-- Every statement guards on the English value it replaces, so a database that already carries Chinese, or one where a
-- later upstream change rewrote the text, is left untouched, and the file can be applied again without changing rows.
-- Terminology follows the existing translations in this directory: 毒蛇结界 (Serpent Ward), 暗影抗性 (Shadow Resistance),
-- 幽灵 (Spirit), 日蚀 (Eclipse).

START TRANSACTION;

-- 9426017 Blizzard Ring: a new creature copied from the Present Bomb Ring template.
UPDATE `creature_template` SET `name` = '暴风雪之环' WHERE `entry` = 9426017 AND `name` = 'Blizzard Ring';
DELETE FROM `creature_template_locale` WHERE `entry` = 9426017 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9426017, 'zhCN', '暴风雪之环');

-- 9426017 Greench Blizzard: the same area text 9426016 already carries in Chinese.
UPDATE `coa_client_spell_description` SET `Description` = '寒冰从天而降，覆盖整片区域。'
WHERE `ID` = 9426017 AND `Description` = 'Ice falls from the sky over the area.' AND `ToolTip` IS NULL;

-- 9426017 also carries the streamed Spell.dbc text, which this fork keeps equal to the client text. The row is copied
-- from 9426012, so it is English only when that spell was never synced.
UPDATE `spell_dbc` SET `Name_Lang_enUS` = '暴风雪', `Name_Lang_zhCN` = '暴风雪', `Name_Lang_Mask` = `Name_Lang_Mask` | 16
WHERE `ID` = 9426017 AND `Name_Lang_enUS` = 'Blizzard';
UPDATE `spell_dbc` SET `Description_Lang_enUS` = '飞雪倾泻在雪橇下方的每个人身上。', `Description_Lang_zhCN` = '飞雪倾泻在雪橇下方的每个人身上。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16
WHERE `ID` = 9426017 AND `Description_Lang_enUS` = 'Snow pelts everyone below the sleigh.';

-- 9426007 Greench Coal Dust stun: the aura tooltip replaced the older wording.
UPDATE `coa_client_spell_description` SET `ToolTip` = '被昏迷，且每 $t2 秒受到相当于最大生命值 $s2% 的伤害。'
WHERE `ID` = 9426007 AND `ToolTip` = 'Stunned and taking $s2% of maximum health as damage every $t2 sec.';

-- 806289, 562715-562719, 680906: Witch Doctor Godslayer spectral glaives, now single target.
UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 806289
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 562715
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 562716
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 562717
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 562718
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 562719
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

UPDATE `coa_client_spell_description`
SET `Description` = '掷出幽灵战刃，对穿过的敌人造成 ${$m1+0+$RAP*.5+$sps*.5} 点暗影伤害，并使其暗影抗性降低 ${1*$PL+1}，持续 $d。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} 点暗影伤害。][]\r\n\r\n可在移动时使用。施法时间受敏捷影响。', `ToolTip` = '暗影抗性降低。$?s802714[ \r\n\r\n持续时间结束时，对敌人造成 ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} 点暗影伤害。][]'
WHERE `ID` = 680906
    AND `Description` = 'Toss spectral glaives that strikes enemies it passes through, dealing ${$m1+0+$RAP*.5+$sps*.5} Shadow damage, and reducing their Shadow Resistance by ${1*$PL+1} for $d.$?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$sps*0.75} Shadow damage to the enemy.][]\r\n\r\nUsable while moving. Cast time scales with your Agility.'
    AND `ToolTip` = 'Shadow Resistance reduced. $?s802714[ \r\n\r\nAt the end of the duration, deal ${$806616m1+$806616ppl1+$RAP*0.35+$SP*0.75} Shadow damage to the enemy.][]';

-- 801607, 811111-811117: Shadowhunting Spirit Eclipse glaives.
UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 801607
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 811111
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 811112
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 811113
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 811114
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 811115
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

UPDATE `coa_client_spell_description`
SET `Description` = '向一名敌人释放你的 |cffffffff幽灵|r，每激活一个 |cffffffff幽灵|r 就每 $t1 秒造成 ${$m1+0+$RAP*.07+$sps*.15} 点暗影伤害。\r\n\r\n每个 |cffffffff幽灵|r 在命中时爆炸，对目标及 $802712a1 码内的附近敌人造成 ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} 点暗影伤害。', `ToolTip` = '正受到灵魂日蚀的轰击。'
WHERE `ID` = 811117
    AND `Description` = 'Unleash your |cffffffffSpirits|r on an enemy, dealing ${$m1+0+$RAP*.07+$sps*.15} Shadow damage every $t1 sec for each active |cffffffffSpirit|r.\r\n\r\nEach |cffffffffSpirit|r explodes on impact, dealing ${$802712m1*$<scalingbp>+$sps*.15+$RAP*.15} Shadow damage to the target and nearby enemies within $802712a1 yds.'
    AND `ToolTip` = 'Bombarded by spirit eclipse.';

-- 681222 Serpent Wards: duration and modifier wording.
UPDATE `coa_client_spell_description`
SET `Description` = '在你附近召唤 5 个 |cFFFFFFFF毒蛇结界|r，持续 $572899d。\r\n\r\n随 |cffffffff毒蛇结界|r 的加成而提升。'
WHERE `ID` = 681222
    AND `Description` = 'Summon 5 |cFFFFFFFFSerpent Wards|r near you for $572899d.\r\n\r\nScales with modifiers to |cffffffffSerpent Ward|r.'
    AND `ToolTip` = '';

COMMIT;
