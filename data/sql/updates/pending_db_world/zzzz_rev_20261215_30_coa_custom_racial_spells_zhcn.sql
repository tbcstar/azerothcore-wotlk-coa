-- Hanhua (zhCN) overlay for the custom racial spells defined by src/server/shared/CoaCustomRacials.h.
-- Scope: the 85 spell_dbc rows (of the 280 custom racial spell ids) that exist in
-- acore_test_world.spell_dbc; the other 195 ids have no spell_dbc row to translate.
-- Translations are the curated wording in .tmp-racial-client/zh_racial.py (74 rows),
-- .tmp-racial-desc/racial105_goblin_zh.md (race 105 Goblin, 6 rows) and the race 55
-- Eredar names from .tmp-hanhua/client_race/race_zh_data.py (5 rows). Placeholders
-- ($s1, $d, $a1, $820589d) are kept verbatim.
--
-- Each write is an UPDATE guarded by the row's current Name_Lang_enUS value and only
-- touches the zhCN slot (and sets bit 16 in that slot's mask). Re-running is a no-op once
-- the value is in place; a row whose source name changed is left alone. The 253 rows of the
-- ported races carry only the enUS name/subtext, so the zhCN description/aura wording comes
-- from the curated translation files (the English guide wording there matches the spell).
-- Rows 100702 / 14000571-14000574 carry damaged numeric string-table offsets in the
-- 253 enUS columns (copied verbatim by data/sql/custom/coa_custom_races/p7_105_goblin_racial.sql);
-- their guard uses those current values, and their zhCN text comes from the finalized guide.

START TRANSACTION;

-- spell_dbc 100702 (racial105_goblin_zh.md): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '召唤哥伯', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 100702 AND `Name_Lang_enUS` = '3965811';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 100702 AND `Name_Lang_enUS` = '3965811';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '召唤个人银行台座供你使用，持续 10 分钟；技能冷却 10 分钟。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 100702 AND `Name_Lang_enUS` = '3965811';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '召唤个人银行台座供你使用，持续 10 分钟；技能冷却 10 分钟。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 100702 AND `Name_Lang_enUS` = '3965811';

-- spell_dbc 110040 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '猩红之渴', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110040 AND `Name_Lang_enUS` = 'Crimson Thirst';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110040 AND `Name_Lang_enUS` = 'Crimson Thirst';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '唤醒你暗堕者的饥饿，持续 $d。你的伤害性攻击和法术有几率恢复 $110041s1% 最大生命值，但每 2 秒最多触发一次。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110040 AND `Name_Lang_enUS` = 'Crimson Thirst';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '你的饥饿已苏醒；你造成的伤害可能恢复生命值。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110040 AND `Name_Lang_enUS` = 'Crimson Thirst';

-- spell_dbc 110041 (zh_racial.py): Name
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '猩红之渴', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110041 AND `Name_Lang_enUS` = 'Crimson Thirst';

-- spell_dbc 110042 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '暗夜之子', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110042 AND `Name_Lang_enUS` = 'Children of the Night';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110042 AND `Name_Lang_enUS` = 'Children of the Night';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '略微提高你的潜行侦测能力，并使你在潜行时更难被发现。潜行时移动速度提高 10%，死亡时移动速度提高 40%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110042 AND `Name_Lang_enUS` = 'Children of the Night';

-- spell_dbc 110102 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '共感活力', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110102 AND `Name_Lang_enUS` = 'Sympathetic Vigor';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110102 AND `Name_Lang_enUS` = 'Sympathetic Vigor';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你与德拉诺荒野的羁绊使你的宠物最大生命值提高 $s1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110102 AND `Name_Lang_enUS` = 'Sympathetic Vigor';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '宠物最大生命值提高 $s1%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110102 AND `Name_Lang_enUS` = 'Sympathetic Vigor';

-- spell_dbc 110103 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '坚定意志', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110103 AND `Name_Lang_enUS` = 'Unwavering Will';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110103 AND `Name_Lang_enUS` = 'Unwavering Will';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你不屈的意志使昏迷效果的持续时间额外缩短 $s1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110103 AND `Name_Lang_enUS` = 'Unwavering Will';

-- spell_dbc 110500 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '奥术脉冲', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110500 AND `Name_Lang_enUS` = 'Arcane Pulse';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110500 AND `Name_Lang_enUS` = 'Arcane Pulse';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '对 8 码内的敌人造成奥术伤害，并使其移动速度降低 80%，持续 8 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110500 AND `Name_Lang_enUS` = 'Arcane Pulse';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '移动速度降低 80%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110500 AND `Name_Lang_enUS` = 'Arcane Pulse';

-- spell_dbc 110501 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '魔法亲和', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110501 AND `Name_Lang_enUS` = 'Magical Affinity';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110501 AND `Name_Lang_enUS` = 'Magical Affinity';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '造成的魔法伤害提高 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110501 AND `Name_Lang_enUS` = 'Magical Affinity';

-- spell_dbc 110502 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '奥术抗性', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110502 AND `Name_Lang_enUS` = 'Arcane Resistance';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110502 AND `Name_Lang_enUS` = 'Arcane Resistance';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到的奥术伤害降低 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110502 AND `Name_Lang_enUS` = 'Arcane Resistance';

-- spell_dbc 110503 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '悠久历史', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110503 AND `Name_Lang_enUS` = 'Ancient History';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110503 AND `Name_Lang_enUS` = 'Ancient History';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '铭文技能提高 5。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110503 AND `Name_Lang_enUS` = 'Ancient History';

-- spell_dbc 110504 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '戏法', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110504 AND `Name_Lang_enUS` = 'Cantrips';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110504 AND `Name_Lang_enUS` = 'Cantrips';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '变出一个邮箱，让你在 1.5 分钟内使用邮件。（其他玩家也可以使用。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110504 AND `Name_Lang_enUS` = 'Cantrips';

-- spell_dbc 110520 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '熵能之拥', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110520 AND `Name_Lang_enUS` = 'Entropic Embrace';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110520 AND `Name_Lang_enUS` = 'Entropic Embrace';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你的伤害和治疗法术有几率使造成的伤害和治疗效果提高 5%，持续 12 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110520 AND `Name_Lang_enUS` = 'Entropic Embrace';

-- spell_dbc 110522 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '超凡平静', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110522 AND `Name_Lang_enUS` = 'Preternatural Calm';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110522 AND `Name_Lang_enUS` = 'Preternatural Calm';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到伤害不再延迟施法。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110522 AND `Name_Lang_enUS` = 'Preternatural Calm';

-- spell_dbc 110523 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '暗夜之寒', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110523 AND `Name_Lang_enUS` = 'Chill of Night';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110523 AND `Name_Lang_enUS` = 'Chill of Night';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到的暗影伤害降低 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110523 AND `Name_Lang_enUS` = 'Chill of Night';

-- spell_dbc 110524 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '空间裂隙', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110524 AND `Name_Lang_enUS` = 'Spatial Rift';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110524 AND `Name_Lang_enUS` = 'Spatial Rift';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '在前方最多 35 码处撕开一道空间裂隙。8 秒内再次激活可穿过裂隙传送。（3 分钟充能；该裂隙在巫妖王之怒中没有视觉效果。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110524 AND `Name_Lang_enUS` = 'Spatial Rift';

-- spell_dbc 110525 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '虚灵连结', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110525 AND `Name_Lang_enUS` = 'Ethereal Connection';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110525 AND `Name_Lang_enUS` = 'Ethereal Connection';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '幻化费用降低 50%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110525 AND `Name_Lang_enUS` = 'Ethereal Connection';

-- spell_dbc 110540 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '圣光裁决', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110540 AND `Name_Lang_enUS` = 'Light\'s Judgment';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110540 AND `Name_Lang_enUS` = 'Light\'s Judgment';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '3 秒后向目标降下圣光能量，对 10 码内的敌人造成伤害。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110540 AND `Name_Lang_enUS` = 'Light\'s Judgment';

-- spell_dbc 110542 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '圣光清算', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110542 AND `Name_Lang_enUS` = 'Light\'s Reckoning';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110542 AND `Name_Lang_enUS` = 'Light\'s Reckoning';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '死亡时爆发圣光，对 15 码内的敌人造成伤害并治疗友方。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110542 AND `Name_Lang_enUS` = 'Light\'s Reckoning';

-- spell_dbc 110544 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '神圣眷顾', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110544 AND `Name_Lang_enUS` = 'Holy Providence';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110544 AND `Name_Lang_enUS` = 'Holy Providence';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到的神圣伤害降低 1%，造成的治疗效果提高 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110544 AND `Name_Lang_enUS` = 'Holy Providence';

-- spell_dbc 110545 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '恶魔克星', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110545 AND `Name_Lang_enUS` = 'Demonbane';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110545 AND `Name_Lang_enUS` = 'Demonbane';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '击杀恶魔获得的经验提高 20%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110545 AND `Name_Lang_enUS` = 'Demonbane';

-- spell_dbc 110547 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '光铸熔炉', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110547 AND `Name_Lang_enUS` = 'Forge of Light';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110547 AND `Name_Lang_enUS` = 'Forge of Light';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '召唤一座光铸熔炉，持续 2 分钟，可用于锻造和工程，并使你的锻造技能提高 5。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110547 AND `Name_Lang_enUS` = 'Forge of Light';

-- spell_dbc 110560 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '再生', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110560 AND `Name_Lang_enUS` = 'Regeneratin\'';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110560 AND `Name_Lang_enUS` = 'Regeneratin\'';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '引导 6 秒，恢复 50% 最大生命值。直接伤害会打断引导；持续伤害不会。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110560 AND `Name_Lang_enUS` = 'Regeneratin\'';

-- spell_dbc 110561 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '黄金之城', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110561 AND `Name_Lang_enUS` = 'City of Gold';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110561 AND `Name_Lang_enUS` = 'City of Gold';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '从生物身上获得的金钱提高 2%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110561 AND `Name_Lang_enUS` = 'City of Gold';

-- spell_dbc 110562 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '翼龙俯冲', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110562 AND `Name_Lang_enUS` = 'Pterrordax Swoop';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110562 AND `Name_Lang_enUS` = 'Pterrordax Swoop';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '展开双臂滑翔，减缓坠落速度，持续 20 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110562 AND `Name_Lang_enUS` = 'Pterrordax Swoop';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '缓慢下落。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110562 AND `Name_Lang_enUS` = 'Pterrordax Swoop';

-- spell_dbc 110563 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '洛阿之拥', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110563 AND `Name_Lang_enUS` = 'Embrace of the Loa';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110563 AND `Name_Lang_enUS` = 'Embrace of the Loa';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '选择你所拥抱的洛阿，获得其祝福。每 5 天可以更换一次洛阿。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110563 AND `Name_Lang_enUS` = 'Embrace of the Loa';

-- spell_dbc 110580 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '烈焰之血', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110580 AND `Name_Lang_enUS` = 'Fireblood';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110580 AND `Name_Lang_enUS` = 'Fireblood';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '移除所有中毒、疾病、诅咒、魔法和流血效果，并使你的主要属性提高 2%，持续 8 秒；每移除一个效果额外提高 1%（最多 5 个）。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110580 AND `Name_Lang_enUS` = 'Fireblood';

-- spell_dbc 110582 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '烈焰铸就', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110582 AND `Name_Lang_enUS` = 'Forged in Flames';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110582 AND `Name_Lang_enUS` = 'Forged in Flames';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到的物理伤害降低 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110582 AND `Name_Lang_enUS` = 'Forged in Flames';

-- spell_dbc 110583 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '量产', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110583 AND `Name_Lang_enUS` = 'Mass Production';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110583 AND `Name_Lang_enUS` = 'Mass Production';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '锻造技能提高 5。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110583 AND `Name_Lang_enUS` = 'Mass Production';

-- spell_dbc 110584 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '钻探机', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110584 AND `Name_Lang_enUS` = 'Mole Machine';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110584 AND `Name_Lang_enUS` = 'Mole Machine';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '钻进钻探机，挖掘前往你选择的目的地。（只传送你自己；可在战斗外和副本外使用。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110584 AND `Name_Lang_enUS` = 'Mole Machine';

-- spell_dbc 110585 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '地城探索者', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110585 AND `Name_Lang_enUS` = 'Dungeon Delver';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110585 AND `Name_Lang_enUS` = 'Dungeon Delver';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '在室内时移动速度提高 4%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110585 AND `Name_Lang_enUS` = 'Dungeon Delver';

-- spell_dbc 110600 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '蛮牛冲撞', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110600 AND `Name_Lang_enUS` = 'Bull Rush';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110600 AND `Name_Lang_enUS` = 'Bull Rush';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '向前冲锋 1 秒，击倒路径上的敌人，持续 1.5 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110600 AND `Name_Lang_enUS` = 'Bull Rush';

-- spell_dbc 110602 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '登山者', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110602 AND `Name_Lang_enUS` = 'Mountaineer';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110602 AND `Name_Lang_enUS` = 'Mountaineer';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '造成的伤害和治疗提高 1%，受到的伤害降低 1%（巫妖王之怒没有全能属性）。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110602 AND `Name_Lang_enUS` = 'Mountaineer';

-- spell_dbc 110603 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '粗犷坚韧', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110603 AND `Name_Lang_enUS` = 'Rugged Tenacity';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110603 AND `Name_Lang_enUS` = 'Rugged Tenacity';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '每次受到的攻击降低一定数值，该数值随你的耐力提高。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110603 AND `Name_Lang_enUS` = 'Rugged Tenacity';

-- spell_dbc 110604 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '铁角之傲', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110604 AND `Name_Lang_enUS` = 'Pride of Ironhorn';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110604 AND `Name_Lang_enUS` = 'Pride of Ironhorn';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '采矿技能提高 5。（正式服的灵巧采矿速度加成未实现。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110604 AND `Name_Lang_enUS` = 'Pride of Ironhorn';

-- spell_dbc 110605 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '物尽其用', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110605 AND `Name_Lang_enUS` = 'Waste Not, Want Not';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110605 AND `Name_Lang_enUS` = 'Waste Not, Want Not';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你有几率从尸体上额外拾取肉类和鱼类。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110605 AND `Name_Lang_enUS` = 'Waste Not, Want Not';

-- spell_dbc 110620 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '战斗分析', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110620 AND `Name_Lang_enUS` = 'Combat Analysis';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110620 AND `Name_Lang_enUS` = 'Combat Analysis';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '战斗中每 5 秒获得 1% 全属性，最多叠加 10 层。战斗结束后层数很快消失。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110620 AND `Name_Lang_enUS` = 'Combat Analysis';

-- spell_dbc 110622 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '紧急保险装置', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110622 AND `Name_Lang_enUS` = 'Emergency Failsafe';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110622 AND `Name_Lang_enUS` = 'Emergency Failsafe';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '生命值低于 20% 时恢复 15% 最大生命值。每 2.5 分钟触发一次。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110622 AND `Name_Lang_enUS` = 'Emergency Failsafe';

-- spell_dbc 110623 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '骷髅小指', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110623 AND `Name_Lang_enUS` = 'Skeleton Pinkie';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110623 AND `Name_Lang_enUS` = 'Skeleton Pinkie';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你可以开锁。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110623 AND `Name_Lang_enUS` = 'Skeleton Pinkie';

-- spell_dbc 110624 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '大师工艺', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110624 AND `Name_Lang_enUS` = 'Mastercraft';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110624 AND `Name_Lang_enUS` = 'Mastercraft';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你本身可充当锻造砧、烹饪火堆和熔矿炉。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110624 AND `Name_Lang_enUS` = 'Mastercraft';

-- spell_dbc 110625 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '超有机光启器', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110625 AND `Name_Lang_enUS` = 'Hyper Organic Light Originator';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110625 AND `Name_Lang_enUS` = 'Hyper Organic Light Originator';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '召唤有机光分身迷惑敌人，持续 15 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110625 AND `Name_Lang_enUS` = 'Hyper Organic Light Originator';

-- spell_dbc 110640 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '百宝袋', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110640 AND `Name_Lang_enUS` = 'Bag of Tricks';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110640 AND `Name_Lang_enUS` = 'Bag of Tricks';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '从百宝袋中抽出一招。对敌人：造成伤害并使其减速 80%，持续 4 秒。对友方：治疗并使其移动速度提高 20%，持续 4 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110640 AND `Name_Lang_enUS` = 'Bag of Tricks';

-- spell_dbc 110645 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '嗅探危险', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110645 AND `Name_Lang_enUS` = 'Nose for Trouble';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110645 AND `Name_Lang_enUS` = 'Nose for Trouble';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到敌人的第一次攻击降低，降低量相当于你最大生命值的 5%。30 秒后重新生效。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110645 AND `Name_Lang_enUS` = 'Nose for Trouble';

-- spell_dbc 110646 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '火焰抗性', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110646 AND `Name_Lang_enUS` = 'Fire Resistance';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110646 AND `Name_Lang_enUS` = 'Fire Resistance';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到的火焰伤害降低 2%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110646 AND `Name_Lang_enUS` = 'Fire Resistance';

-- spell_dbc 110647 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '扎营', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110647 AND `Name_Lang_enUS` = 'Make Camp';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110647 AND `Name_Lang_enUS` = 'Make Camp';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '在此处扎营。只能在户外使用。营地持续 1 小时。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110647 AND `Name_Lang_enUS` = 'Make Camp';

-- spell_dbc 110648 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '返回营地', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110648 AND `Name_Lang_enUS` = 'Return to Camp';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110648 AND `Name_Lang_enUS` = 'Return to Camp';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '返回你的营地。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110648 AND `Name_Lang_enUS` = 'Return to Camp';

-- spell_dbc 110649 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '翻找背包', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110649 AND `Name_Lang_enUS` = 'Rummage Your Bag';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110649 AND `Name_Lang_enUS` = 'Rummage Your Bag';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '更换百宝袋的内容（物理、火焰或冰霜）。我到底把它放哪儿了……？', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110649 AND `Name_Lang_enUS` = 'Rummage Your Bag';

-- spell_dbc 110650 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '羊驼鞍囊', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110650 AND `Name_Lang_enUS` = 'Alpaca Saddlebags';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110650 AND `Name_Lang_enUS` = 'Alpaca Saddlebags';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '一次性获得一个 8 格羊毛袋。（巫妖王之怒无法将背包扩充 8 格。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110650 AND `Name_Lang_enUS` = 'Alpaca Saddlebags';

-- spell_dbc 110660 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '震荡掌', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110660 AND `Name_Lang_enUS` = 'Quaking Palm';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110660 AND `Name_Lang_enUS` = 'Quaking Palm';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使一名敌人瘫痪 4 秒。伤害可能打破该效果。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110660 AND `Name_Lang_enUS` = 'Quaking Palm';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '瘫痪。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110660 AND `Name_Lang_enUS` = 'Quaking Palm';

-- spell_dbc 110661 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '美食家', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110661 AND `Name_Lang_enUS` = 'Epicurean';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110661 AND `Name_Lang_enUS` = 'Epicurean';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '充分进食的属性加成翻倍。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110661 AND `Name_Lang_enUS` = 'Epicurean';

-- spell_dbc 110662 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '老饕', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110662 AND `Name_Lang_enUS` = 'Gourmand';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110662 AND `Name_Lang_enUS` = 'Gourmand';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '烹饪技能提高 5。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110662 AND `Name_Lang_enUS` = 'Gourmand';

-- spell_dbc 110664 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '蹦蹦跳跳', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110664 AND `Name_Lang_enUS` = 'Bouncy';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110664 AND `Name_Lang_enUS` = 'Bouncy';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '坠落伤害降低约一半。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110664 AND `Name_Lang_enUS` = 'Bouncy';

-- spell_dbc 110665 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '内心平静', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110665 AND `Name_Lang_enUS` = 'Inner Peace';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110665 AND `Name_Lang_enUS` = 'Inner Peace';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '获得的休息经验翻倍。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110665 AND `Name_Lang_enUS` = 'Inner Peace';

-- spell_dbc 110690 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '双形态', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110690 AND `Name_Lang_enUS` = 'Two Forms';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110690 AND `Name_Lang_enUS` = 'Two Forms';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '在人类与狼人形态之间切换。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110690 AND `Name_Lang_enUS` = 'Two Forms';

-- spell_dbc 110700 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '艾泽里特涌动', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110700 AND `Name_Lang_enUS` = 'Azerite Surge';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110700 AND `Name_Lang_enUS` = 'Azerite Surge';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '2.5 秒后，对 15 码内的敌人释放艾泽里特火焰冲击。40 级时还会治疗友方，70 级时额外打击生命值最高的敌人。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110700 AND `Name_Lang_enUS` = 'Azerite Surge';

-- spell_dbc 110704 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '泰坦铸就之躯', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110704 AND `Name_Lang_enUS` = 'Titan-Wrought Frame';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110704 AND `Name_Lang_enUS` = 'Titan-Wrought Frame';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '装备提供的护甲提高 10%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110704 AND `Name_Lang_enUS` = 'Titan-Wrought Frame';

-- spell_dbc 110705 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '大开眼界', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110705 AND `Name_Lang_enUS` = 'Wide-Eyed Wonder';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110705 AND `Name_Lang_enUS` = 'Wide-Eyed Wonder';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '探索获得的经验提高 200%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110705 AND `Name_Lang_enUS` = 'Wide-Eyed Wonder';

-- spell_dbc 110706 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '高效生产', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110706 AND `Name_Lang_enUS` = 'Hyper Productive';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110706 AND `Name_Lang_enUS` = 'Hyper Productive';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '草药、采矿和剥皮技能提高 3。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110706 AND `Name_Lang_enUS` = 'Hyper Productive';

-- spell_dbc 110707 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '摄取矿物', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110707 AND `Name_Lang_enUS` = 'Ingest Minerals';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110707 AND `Name_Lang_enUS` = 'Ingest Minerals';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '吞食一颗宝石，获得持续 1 小时的艾泽里特「充分进食」效果：红宝石（红/橙）暴击，蓝宝石（蓝）伤害与治疗，琥珀（黄）耐力，翡翠（绿）急速，玛瑙（紫/棱彩）攻击与法术强度。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110707 AND `Name_Lang_enUS` = 'Ingest Minerals';

-- spell_dbc 110708 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '静心沉思', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110708 AND `Name_Lang_enUS` = 'Quiet Contemplation';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110708 AND `Name_Lang_enUS` = 'Quiet Contemplation';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '汲取内在能量，在 20 秒内恢复 35% 的生命值和法力值。你必须保持坐下。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110708 AND `Name_Lang_enUS` = 'Quiet Contemplation';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '正在恢复生命值和法力值。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110708 AND `Name_Lang_enUS` = 'Quiet Contemplation';

-- spell_dbc 110720 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '荆棘绽放', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110720 AND `Name_Lang_enUS` = 'Thorn Bloom';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110720 AND `Name_Lang_enUS` = 'Thorn Bloom';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '目标周围迸发荆棘，对 8 码内最多 8 名敌人造成伤害并治疗最多 8 名友方，4 秒内脉冲 3 次。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110720 AND `Name_Lang_enUS` = 'Thorn Bloom';

-- spell_dbc 110723 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '猛烈鞭笞', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110723 AND `Name_Lang_enUS` = 'Lash Out';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110723 AND `Name_Lang_enUS` = 'Lash Out';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '暴击伤害和治疗提高 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110723 AND `Name_Lang_enUS` = 'Lash Out';

-- spell_dbc 110724 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '地底掠食者', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110724 AND `Name_Lang_enUS` = 'Subterranean Predator';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110724 AND `Name_Lang_enUS` = 'Subterranean Predator';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '击杀野兽和元素获得的经验提高 10%，对它们造成的伤害提高 1%。（巫妖王之怒没有畸变类型。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110724 AND `Name_Lang_enUS` = 'Subterranean Predator';

-- spell_dbc 110725 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '自然合一', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110725 AND `Name_Lang_enUS` = 'One with Nature';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110725 AND `Name_Lang_enUS` = 'One with Nature';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '草药技能提高 5。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110725 AND `Name_Lang_enUS` = 'One with Nature';

-- spell_dbc 110726 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '根须行走', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110726 AND `Name_Lang_enUS` = 'Rootwalking';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110726 AND `Name_Lang_enUS` = 'Rootwalking';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '跳起仪式之舞，穿过根须前往世界之树。（正式服会前往哈拉达尔的摇篮，且没有冷却时间。）', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110726 AND `Name_Lang_enUS` = 'Rootwalking';

-- spell_dbc 110740 (race_zh_data.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '魔血涌动', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110740 AND `Name_Lang_enUS` = 'Felblood Surge';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110740 AND `Name_Lang_enUS` = 'Felblood Surge';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使急速提高 10%，持续 10 秒。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110740 AND `Name_Lang_enUS` = 'Felblood Surge';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '急速提高 10%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 110740 AND `Name_Lang_enUS` = 'Felblood Surge';

-- spell_dbc 110741 (race_zh_data.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '曼阿瑞之血', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110741 AND `Name_Lang_enUS` = 'Man\'ari Blood';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110741 AND `Name_Lang_enUS` = 'Man\'ari Blood';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '造成的暗影和火焰伤害提高 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110741 AND `Name_Lang_enUS` = 'Man\'ari Blood';

-- spell_dbc 110742 (race_zh_data.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '恶魔韧性', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110742 AND `Name_Lang_enUS` = 'Demonic Resilience';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110742 AND `Name_Lang_enUS` = 'Demonic Resilience';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '受到的暗影和火焰伤害降低 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110742 AND `Name_Lang_enUS` = 'Demonic Resilience';

-- spell_dbc 110743 (race_zh_data.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '不屈意志', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110743 AND `Name_Lang_enUS` = 'Unbroken Will';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110743 AND `Name_Lang_enUS` = 'Unbroken Will';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你受到的恐惧效果持续时间缩短 10%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110743 AND `Name_Lang_enUS` = 'Unbroken Will';

-- spell_dbc 110744 (race_zh_data.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '禁忌知识', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 110744 AND `Name_Lang_enUS` = 'Forbidden Knowledge';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 110744 AND `Name_Lang_enUS` = 'Forbidden Knowledge';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '附魔技能提高 5 点。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 110744 AND `Name_Lang_enUS` = 'Forbidden Knowledge';

-- spell_dbc 111985 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '奎尔多雷冥想', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111985 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111985 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '静心冥想，在 $d 内根据你的主要资源恢复 10% 最大法力值、20 点怒气或 50 点能量。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111985 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '正在冥想，恢复法力值、怒气或能量。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 111985 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';

-- spell_dbc 111986 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '游侠之速', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111986 AND `Name_Lang_enUS` = 'Swiftness of the Rangers';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111986 AND `Name_Lang_enUS` = 'Swiftness of the Rangers';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '敏捷提高 $s1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111986 AND `Name_Lang_enUS` = 'Swiftness of the Rangers';

-- spell_dbc 111987 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '奎尔多雷冥想', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111987 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111987 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '静心冥想，在 $d 内产生 20 点符文能量。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111987 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '正在冥想，产生符文能量。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 111987 AND `Name_Lang_enUS` = 'Quel’dorei Meditation';

-- spell_dbc 111988 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '弓类专精', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111988 AND `Name_Lang_enUS` = 'Bow Specialization';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111988 AND `Name_Lang_enUS` = 'Bow Specialization';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使用弓时的暴击几率提高 $s1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111988 AND `Name_Lang_enUS` = 'Bow Specialization';

-- spell_dbc 111989 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '附魔专精', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111989 AND `Name_Lang_enUS` = 'Enchanting Specialization';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111989 AND `Name_Lang_enUS` = 'Enchanting Specialization';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '附魔技能提高 $s1。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111989 AND `Name_Lang_enUS` = 'Enchanting Specialization';

-- spell_dbc 111990 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '先祖召唤', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111990 AND `Name_Lang_enUS` = 'Ancestral Call';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111990 AND `Name_Lang_enUS` = 'Ancestral Call';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '呼唤你未受腐化的先祖之力，使你的攻击强度提高 $s1，法术伤害提高 $s2，持续 $d。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111990 AND `Name_Lang_enUS` = 'Ancestral Call';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '攻击强度与法术伤害提高。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 111990 AND `Name_Lang_enUS` = 'Ancestral Call';

-- spell_dbc 111991 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '野蛮之血', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 111991 AND `Name_Lang_enUS` = 'Savage Blood';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 111991 AND `Name_Lang_enUS` = 'Savage Blood';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '你未受污染的血液使你有 $s1% 的几率抵抗诅咒、疾病和中毒效果。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 111991 AND `Name_Lang_enUS` = 'Savage Blood';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '有几率抵抗诅咒、疾病和中毒。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 111991 AND `Name_Lang_enUS` = 'Savage Blood';

-- spell_dbc 536213 (racial105_goblin_zh.md): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '炼金大师', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 536213 AND `Name_Lang_enUS` = '天生炼金师';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 536213 AND `Name_Lang_enUS` = '天生炼金师';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使你的炼金技能提高 15 点。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 536213 AND `Name_Lang_enUS` = '天生炼金师';

-- spell_dbc 14000131 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '黑暗疾行', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000131 AND `Name_Lang_enUS` = 'Darkflight';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000131 AND `Name_Lang_enUS` = 'Darkflight';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '狼人诅咒解放了那些拥抱野兽之人，游侠与收割者深知此道。\n\n解除任何定身或移动速度降低效果，并在 $820589d 内免疫这些效果。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000131 AND `Name_Lang_enUS` = 'Darkflight';

-- spell_dbc 14000132 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '双形态', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000132 AND `Name_Lang_enUS` = 'Two Forms';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000132 AND `Name_Lang_enUS` = 'Two Forms';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '在人与野兽之间，恐惧无处容身。\n\n移除任何魅惑、恐惧和睡眠效果。\n\n与 PvP 饰品共享 30 秒冷却时间。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000132 AND `Name_Lang_enUS` = 'Two Forms';

-- spell_dbc 14000133 (zh_racial.py): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '凶残', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000133 AND `Name_Lang_enUS` = 'Viciousness';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000133 AND `Name_Lang_enUS` = 'Viciousness';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '吉尔尼斯人以狼的本能狩猎。\n\n使你和 $a1 码内所有小队成员的命中几率提高 $s1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000133 AND `Name_Lang_enUS` = 'Viciousness';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '命中几率提高 $s1%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 14000133 AND `Name_Lang_enUS` = 'Viciousness';

-- spell_dbc 14000134 (zh_racial.py): Name, NameSubtext, Description
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '畸变', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000134 AND `Name_Lang_enUS` = 'Aberration';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000134 AND `Name_Lang_enUS` = 'Aberration';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '诅咒使身躯与血液硬化。\n\n受到的自然伤害降低 $s1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000134 AND `Name_Lang_enUS` = 'Aberration';

-- spell_dbc 14000571 (racial105_goblin_zh.md): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '火箭跳', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000571 AND `Name_Lang_enUS` = '13414236';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000571 AND `Name_Lang_enUS` = '13414236';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '用火箭腰带向前跃进约 10 码，并解除自身所有定身与减速，3 秒内免疫定身与减速。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000571 AND `Name_Lang_enUS` = '13414236';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '免疫定身与减速。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 14000571 AND `Name_Lang_enUS` = '13414236';

-- spell_dbc 14000572 (racial105_goblin_zh.md): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '火箭弹幕', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000572 AND `Name_Lang_enUS` = '13414433';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族天赋', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000572 AND `Name_Lang_enUS` = '13414433';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使你的攻击速度与施法速度提高 20%，持续 10 秒，不可叠加。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000572 AND `Name_Lang_enUS` = '13414433';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '攻击速度与施法速度提高 20%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 14000572 AND `Name_Lang_enUS` = '13414433';

-- spell_dbc 14000573 (racial105_goblin_zh.md): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '时间就是金钱', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000573 AND `Name_Lang_enUS` = '13414602';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000573 AND `Name_Lang_enUS` = '13414602';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使你和队伍成员的法术命中与攻击命中各提高 1%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000573 AND `Name_Lang_enUS` = '13414602';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '法术命中与攻击命中提高 1%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 14000573 AND `Name_Lang_enUS` = '13414602';

-- spell_dbc 14000574 (racial105_goblin_zh.md): Name, NameSubtext, Description, AuraDescription
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '最优报价', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 14000574 AND `Name_Lang_enUS` = '13414756';
UPDATE `spell_dbc` SET `NameSubtext_Lang_zhCN` = '种族被动', `NameSubtext_Lang_Mask` = `NameSubtext_Lang_Mask` | 16 WHERE `ID` = 14000574 AND `Name_Lang_enUS` = '13414756';
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '使你获得的声望提高 10%。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 14000574 AND `Name_Lang_enUS` = '13414756';
UPDATE `spell_dbc` SET `AuraDescription_Lang_zhCN` = '声望获取提高 10%。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 14000574 AND `Name_Lang_enUS` = '13414756';

COMMIT;
