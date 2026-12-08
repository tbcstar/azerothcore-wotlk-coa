-- 修复：熊猫人(20/29)出生地与阵营归属反了
--
-- 根因：服务端 ChrRaces 中熊猫人的阵营位写反了，而 playercreateinfo 起坐标是对的，
--       两者不一致导致「联盟熊猫人出生在部落新手区、部落熊猫人出生在联盟新手区」。
--
--   实测部署态 ChrRaces.dbc（nrec=80）：
--     ID 20 熊猫人 → FactionID=2 / TeamID=1 / alliance=1  （部落）  ← 应为联盟
--     ID 29 熊猫人 → FactionID=1 / TeamID=7 / alliance=0  （联盟）  ← 应为部落
--   对照 stock：ID 1 人类 = 1/7/0(联盟)、ID 2 兽人 = 2/1/1(部落)。
--
--   playercreateinfo 起坐标正确：20 → map 0 / zone 12（艾尔文森林，联盟）、
--   29 → map 1 / zone 14（杜隆塔尔，部落）。故只需把 ChrRaces 阵营位改对，出生地随之归位。
--
-- 修复：通过 chrraces_dbc 热修表覆盖 20/29 的阵营字段（只改阵营，模型 977437/977438、
--       名字 'Pandaren' 等其余字段保持原值）。
--       正确口径：20=联盟(FactionID=1/TeamID=7/alliance=0)、29=部落(FactionID=2/TeamID=1/alliance=1)。
--
-- 注意：热修表第 7 列 DB 名为 `BaseLanguage`，但 ChrRaces 加载器按列位置把它当作
--       TeamID 使用（7=联盟、1=部落），此处必须写 TeamID 值而非语言值。

DELETE FROM `chrraces_dbc` WHERE `ID` IN (20, 29);

INSERT INTO `chrraces_dbc`
    (`ID`, `Flags`, `FactionID`, `MaleDisplayId`, `FemaleDisplayId`, `BaseLanguage`, `CinematicSequenceID`, `Alliance`, `Required_Expansion`)
VALUES
    (20, 12, 1, 977437, 977438, 7, 0, 0, 0),
    (29, 12, 2, 977437, 977438, 1, 0, 1, 0);
