-- 修复：熊猫人(20/29)阵营归属与出生地错位
--
-- 客户端 ChrRaces.dbc 的事实口径（2026-12-14 复核，overlay 与 stock 一致）：
--   ID 20 熊猫人 → FactionID=2 / TeamID=1 / alliance=1（部落），模型 977437/977438
--   ID 29 熊猫人 → FactionID=1 / TeamID=7 / alliance=0（联盟），模型 977437/977438
--   对照 stock：ID 1 人类 = 1/7/0（联盟）、ID 2 兽人 = 2/1/1（部落）。
--
-- 本文件旧版本的结论写反了（曾按「20=联盟、29=部落」写值），现已按客户端改正：
--   20 = 部落（FactionID=2 / TeamID=1 / alliance=1）
--   29 = 联盟（FactionID=1 / TeamID=7 / alliance=0）
-- 出生点随之归位到对应阵营新手村：20 → 杜隆塔尔 1/14，29 → 艾尔文森林 0/12，由
--   zzzz_rev_20261214_01_coa_races_9_19_55_and_pandaren_team_fix.sql 一并修正。
--
-- 修复方式：覆盖 chrraces_dbc 的 20/29 两行，只改阵营字段；模型 977437/977438、名字 'Pandaren'
--       等其余字段保持原值。热修表第 7 列 DB 名为 `BaseLanguage`，但 ChrRaces 加载器按列位置
--       把它当 TeamID 用（7=联盟、1=部落），此处必须写 TeamID 值而不是语言值。

DELETE FROM `chrraces_dbc` WHERE `ID` IN (20, 29);

INSERT INTO `chrraces_dbc`
    (`ID`, `Flags`, `FactionID`, `MaleDisplayId`, `FemaleDisplayId`, `BaseLanguage`, `CinematicSequenceID`, `Alliance`, `Required_Expansion`)
VALUES
    (20, 12, 2, 977437, 977438, 1, 0, 1, 0),
    (29, 12, 1, 977437, 977438, 7, 0, 0, 0);
