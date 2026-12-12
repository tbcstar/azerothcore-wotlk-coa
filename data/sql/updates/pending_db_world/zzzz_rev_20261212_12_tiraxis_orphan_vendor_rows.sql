-- =====================================================================
-- Rev_20261212_12: 删除 Tiraxis 骑术典籍的三条幽灵 vendor 行
--
-- 为什么写它:
--   rev_20261204_00_riding_tomes_level_and_price.sql 把 1179243（非凡骑术典籍）
--   与 3211010（工匠骑术典籍）改到 ExtendedCost 10359（3000 代币），把
--   3211009（专家骑术典籍）改到 10344（1500 代币）。随后
--   zzzz_rev_20261209_07_rexxar_vendors.sql 按 #9188 重新定价时，DELETE 清单
--   只覆盖了 #9188 时的旧 EC 和它自己将要插入的新 EC，漏掉了 rev_20261204_00
--   设置的这三个 EC。npc_vendor 主键是 (entry, item, ExtendedCost)，同 item
--   不同 EC 可以并存，于是商店里同一个物品出现两行：旧的 3000/1500 一行、
--   新的 7500/5000/2000 一行。用户定：三条幽灵行一起删，只留新价那一行。
--
-- 执行顺序（必须遵守）:
--   文件名前缀 zzzz_ 是必需的：它保证本文件在
--   rev_20261204_00_riding_tomes_level_and_price.sql 与
--   zzzz_rev_20261209_07_rexxar_vendors.sql 之后执行。若改成 rev_ 前缀，
--   本文件会先于两者执行，删不到后来的行，补丁失效。
--
-- 重跑注意:
--   全新库上若再次执行 rev_20261204_00，它会重新把这三行改回 10359/10344，
--   从而再次生成幽灵行；之后必须重新执行本文件。本文件自身可重复执行，
--   DELETE 命中 0 行不报错。
--
-- 衣柜表:
--   coa_client_vanity_collection 没有 3000/1500 的对应行，本文件不需要改动
--   衣柜表；7500/5000/2000 的衣柜行保持原样。
-- =====================================================================

START TRANSACTION;

-- 1) 1179243 非凡骑术典籍的幽灵行（3000，来自 rev_20261204_00 第 8 行）
DELETE FROM `npc_vendor` WHERE `entry` = 900008 AND `item` = 1179243 AND `ExtendedCost` = 10359;
SELECT
    ROW_COUNT() INTO @del_1179243_10359;

-- 2) 3211010 工匠骑术典籍的幽灵行（3000，来自 rev_20261204_00 第 7 行）
DELETE FROM `npc_vendor` WHERE `entry` = 900008 AND `item` = 3211010 AND `ExtendedCost` = 10359;
SELECT
    ROW_COUNT() INTO @del_3211010_10359;

-- 3) 3211009 专家骑术典籍的幽灵行（1500，来自 rev_20261204_00 第 6 行）
DELETE FROM `npc_vendor` WHERE `entry` = 900008 AND `item` = 3211009 AND `ExtendedCost` = 10344;
SELECT
    ROW_COUNT() INTO @del_3211009_10344;

-- 汇总：三条 DELETE 各应 1 行，合计 3 行
SELECT @del_1179243_10359 AS `删除_1179243_10359`, @del_3211010_10359 AS `删除_3211010_10359`, @del_3211009_10344 AS `删除_3211009_10344`;

-- 核验一：这三对 (item, ExtendedCost) 应查不到任何行（预期 0 行）
SELECT `entry`, `slot`, `item`, `ExtendedCost`
FROM `npc_vendor`
WHERE (`entry` = 900008 AND `item` = 1179243 AND `ExtendedCost` = 10359)
   OR (`entry` = 900008 AND `item` = 3211010 AND `ExtendedCost` = 10359)
   OR (`entry` = 900008 AND `item` = 3211009 AND `ExtendedCost` = 10344);

-- 核验二：正式行仍在，应各 1 行共 3 行（10404 / 10379 / 10349）
SELECT `entry`, `slot`, `item`, `ExtendedCost`
FROM `npc_vendor`
WHERE (`entry` = 900008 AND `item` = 1179243 AND `ExtendedCost` = 10404)
   OR (`entry` = 900008 AND `item` = 3211010 AND `ExtendedCost` = 10379)
   OR (`entry` = 900008 AND `item` = 3211009 AND `ExtendedCost` = 10349);

COMMIT;

-- 回滚方式（把三条幽灵行原样插回；slot 与其余列取自
-- zzzz_rev_20261209_07_rexxar_vendors.sql 同 item 的正式行）:
--   INSERT INTO `npc_vendor`
--       (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`)
--   VALUES
--       (900008, 29, 1179243, 0, 0, 10359, NULL),
--       (900008, 28, 3211010, 0, 0, 10359, NULL),
--       (900008, 27, 3211009, 0, 0, 10344, NULL);
--   注意：幽灵行本身没有可靠备份，回滚语句按正式行的 slot 重建；
--   若需要逐列精确还原，回滚前从执行本文件之前的备份取原行。
