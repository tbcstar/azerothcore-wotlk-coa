-- =====================================================================
-- Rev_20261213_10: 让 Wildcard skill card 的 5 条 spell_proc 真正生效
--
-- 为什么写它:
--   rev_20261027_02_wildcard_skillcard_batch003.sql 用正 id 写入
--   12857 / 13048 / 16580 / 17933 / 35102 的 spell_proc 行; 但这 5 个 id 所在的
--   法术链, 已被 rev_20261022_70 / rev_20261023_96 / rev_20261022_80 /
--   rev_20261023_98 的负首档行 (-12317 / -12318 / -17931 / -16578 / -35100)
--   覆盖。SpellMgr::LoadSpellProcs 读负行时按 GetNextRankSpell 把配置展开到整条
--   链的每个 rank(src/server/game/Spells/SpellMgr.cpp:2427-2432、2548-2549);
--   随后读正行时, 该 rank 已在 mSpellProcMap 里, 命中 2470-2473 的重复检查并
--   break, 整条正行被丢弃, 每次启动刷 5 条 "duplicate entry" 报错。
--   也就是说 batch003 的这 5 行从未真正生效。
--
-- 为什么不是简单把 INSERT 改成 REPLACE:
--   REPLACE 只会删掉 SpellId=12857 这一行再插回; 真正占住 map 的是另一行
--   SpellId=-12318(展开覆盖 12857), REPLACE 动不到它, 冲突不变。要生效必须先
--   移除负首档行, 再把正行放进去。
--
-- 语义判断(为什么让 Wildcard 正行赢):
--   * 16580 / 17933 / 35102 在 src/server/coa/AscensionSkillcardProcRules.h:11-18
--     的 ImplementedSpells 名单里(第 16 行), 且 101-105 行有这三个 id 的专用规则,
--     batch003 同时给它们挂了 aura_wildcard_skillcard_proc —— 它们是 skill card
--     的跨职业通用实现, 必须用 family 0 的通用 proc 行, 不能留在职业负行下。
--   * 12857 / 13048 是 Hero Warrior 的 rank(batch003 也把 aura_hero_warrior_*
--     脚本重新挂到这两个正 id 上), 且 batch003 的提交 PR #9812 晚于 Freepick 的
--     #9001 —— 后写文件按自身取值接管这两个 rank 的 proc 配置。
--
-- 本文件做什么:
--   1) 删掉 5 条 Freepick 负首档行(带旧值守卫, 旧值取自 20261022/20261023 文件);
--   2) 用 Freepick 的取值补回各自首档正行(12317/12318/16578/17931/35100), 保证
--      rank 1 仍按职业 tooltip 生效;
--   3) 删掉 batch003 在 12857/13048 重复追加的 Hero 脚本 —— -12317/-12318 的同一
--      脚本已按全 rank 提供, 重复追加会让同一个 rank 挂两份 handler;
--   4) batch003 的 5 条正行与 16580/17933/35102 的 skillcard 脚本保持不动, 删掉
--      负行后它们在下一次启动时正常载入。
--
-- 已知限制(需要玩法确认, 不在本文件处理):
--   法术链中间档(如 Enrage rank 2-4、Lightning Mastery rank 2、Improved
--   Shadowburn rank 2 等)原先靠负行继承配置, 负行删除后回落到 Spell.dbc 默认;
--   若要逐档保留, 需要先确认每一档的 id 再补正行。
-- =====================================================================

START TRANSACTION;

-- 1) 删除 5 条 Freepick 负首档行(ProcFlags 守卫取自对应 Freepick 文件)
DELETE FROM `spell_proc` WHERE `SpellId` = -12317 AND `ProcFlags` = 140968;
SELECT
    ROW_COUNT() INTO @del_m12317;

DELETE FROM `spell_proc` WHERE `SpellId` = -12318 AND `ProcFlags` = 17408;
SELECT
    ROW_COUNT() INTO @del_m12318;

DELETE FROM `spell_proc` WHERE `SpellId` = -16578 AND `ProcFlags` = 65536;
SELECT
    ROW_COUNT() INTO @del_m16578;

DELETE FROM `spell_proc` WHERE `SpellId` = -17931 AND `ProcFlags` = 65552;
SELECT
    ROW_COUNT() INTO @del_m17931;

DELETE FROM `spell_proc` WHERE `SpellId` = -35100 AND `ProcFlags` = 256;
SELECT
    ROW_COUNT() INTO @del_m35100;

-- 2) 补回 rank 1 的职业配置(取值与 Freepick 负行完全一致)
--    注意: 每对 DELETE/INSERT 之间不能夹其他语句(静态检查按上一条语句判定配对)
DELETE FROM `spell_proc` WHERE `SpellId` = 12317;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(12317, 0, 0, 0, 0, 0, 140968, 0, 2, 0, 0, 0, 0, 0, 0, 0);
SELECT
    ROW_COUNT() INTO @ins_12317;

DELETE FROM `spell_proc` WHERE `SpellId` = 12318;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(12318, 0, 4, 65536, 128, 0, 17408, 0, 2, 0, 0, 0, 0, 0, 0, 0);
SELECT
    ROW_COUNT() INTO @ins_12318;

DELETE FROM `spell_proc` WHERE `SpellId` = 16578;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(16578, 0, 11, 3, 8192, 0, 65536, 1, 2, 2, 0, 0, 0, 0, 0, 0);
SELECT
    ROW_COUNT() INTO @ins_16578;

DELETE FROM `spell_proc` WHERE `SpellId` = 17931;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(17931, 32, 0, 0, 0, 0, 65552, 1, 2, 0, 0, 0, 0, 0, 0, 0);
SELECT
    ROW_COUNT() INTO @ins_17931;

DELETE FROM `spell_proc` WHERE `SpellId` = 35100;
INSERT INTO `spell_proc` (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`, `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`) VALUES
(35100, 0, 9, 4096, 0, 1, 256, 1, 2, 0, 0, 0, 0, 0, 0, 0);
SELECT
    ROW_COUNT() INTO @ins_35100;

-- 3) 去掉 batch003 在 12857/13048 重复追加的 Hero 脚本(全 rank 版本仍由 -12317/-12318 提供)
DELETE FROM `spell_script_names` WHERE `spell_id` = 12857 AND `ScriptName` = 'aura_hero_warrior_commanding_presence';
SELECT
    ROW_COUNT() INTO @del_script_12857;

DELETE FROM `spell_script_names` WHERE `spell_id` = 13048 AND `ScriptName` = 'aura_hero_warrior_enrage';
SELECT
    ROW_COUNT() INTO @del_script_13048;

-- 汇总: 负行各应 1(catch: 若为 0 说明旧值已被改动, 见核验一); 补回行各应 1
SELECT @del_m12317 AS `删_-12317`, @del_m12318 AS `删_-12318`, @del_m16578 AS `删_-16578`, @del_m17931 AS `删_-17931`, @del_m35100 AS `删_-35100`;
SELECT @ins_12317 AS `插_12317`, @ins_12318 AS `插_12318`, @ins_16578 AS `插_16578`, @ins_17931 AS `插_17931`, @ins_35100 AS `插_35100`;
SELECT @del_script_12857 AS `删_脚本_12857`, @del_script_13048 AS `删_脚本_13048`;

-- 核验一: 5 条负首档行应已不存在(预期 0 行)
SELECT `SpellId`, `ProcFlags` FROM `spell_proc`
WHERE `SpellId` IN (-12317, -12318, -16578, -17931, -35100);

-- 核验二: batch003 的 5 条正行应存在(预期 5 行, ProcFlags 均为 332116, 12857 除外)
SELECT `SpellId`, `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `Chance` FROM `spell_proc`
WHERE `SpellId` IN (12857, 13048, 16580, 17933, 35102);

-- 核验三: 补回的 rank 1 行应存在(预期 5 行)
SELECT `SpellId`, `SchoolMask`, `SpellFamilyName`, `ProcFlags` FROM `spell_proc`
WHERE `SpellId` IN (12317, 12318, 16578, 17931, 35100);

-- 核验四: 12857/13048 不应再有 Hero 脚本正行(预期 0 行), 负行脚本仍在(预期 2 行)
SELECT `spell_id`, `ScriptName` FROM `spell_script_names`
WHERE `spell_id` IN (12857, 13048) AND `ScriptName` IN ('aura_hero_warrior_commanding_presence', 'aura_hero_warrior_enrage');
SELECT `spell_id`, `ScriptName` FROM `spell_script_names`
WHERE `spell_id` IN (-12317, -12318) AND `ScriptName` IN ('aura_hero_warrior_commanding_presence', 'aura_hero_warrior_enrage');

COMMIT;

-- 回滚方式(恢复被删的 Freepick 负行, 撤销补回的 rank 1 行与脚本删除):
--   DELETE FROM `spell_proc` WHERE `SpellId` IN (12317, 12318, 16578, 17931, 35100);
--   INSERT INTO `spell_proc`
--       (`SpellId`, `SchoolMask`, `SpellFamilyName`, `SpellFamilyMask0`, `SpellFamilyMask1`, `SpellFamilyMask2`,
--        `ProcFlags`, `SpellTypeMask`, `SpellPhaseMask`, `HitMask`, `AttributesMask`, `DisableEffectsMask`,
--        `ProcsPerMinute`, `Chance`, `Cooldown`, `Charges`)
--   VALUES
--       (-12317, 0, 0, 0, 0, 0, 140968, 0, 2, 0, 0, 0, 0, 0, 0, 0),
--       (-12318, 0, 4, 65536, 128, 0, 17408, 0, 2, 0, 0, 0, 0, 0, 0, 0),
--       (-16578, 0, 11, 3, 8192, 0, 65536, 1, 2, 2, 0, 0, 0, 0, 0, 0),
--       (-17931, 32, 0, 0, 0, 0, 65552, 1, 2, 0, 0, 0, 0, 0, 0, 0),
--       (-35100, 0, 9, 4096, 0, 1, 256, 1, 2, 0, 0, 0, 0, 0, 0, 0);
--   INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
--       (12857, 'aura_hero_warrior_commanding_presence'),
--       (13048, 'aura_hero_warrior_enrage');
