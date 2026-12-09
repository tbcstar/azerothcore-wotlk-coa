-- Mastercraft 的隐形施法焦点（Esteria 种族）。
-- src/server/coa/EsteriaRacials/race_racials.cpp 的 RefreshMastercraft() 每 4 秒召唤一次焦点 GO，
-- 三个 entry 定义在 src/server/shared/race_racials_generated.h 的 RACIAL_GO_INVISIBLE_* 里：
--   9100101 铁砧、9100102 熔炉、9100103 营火。它们在本仓库任何 SQL 中都不存在，
-- 线上 world 库缺 9100103，导致每个 tick 刷一条 "GameObject (Entry: 9100103) not found"
-- （Errors.log 共 29423 次、占 57%），另外两个 entry 也一并补齐以免换种族后再犯。
-- 派生自原版焦点模板：displayId=0 保持隐形；Data0 为焦点类型（1 铁砧 / 3 熔炉 / 4 营火）；
-- ScriptName 不复制，留空以避开 go_flames 等脚本行为。
-- 用 INSERT IGNORE 而不是 DELETE+INSERT：9100101/9100102 线上可能已有行，只补缺不覆盖。

INSERT IGNORE INTO `gameobject_template`
    (`entry`, `type`, `displayId`, `name`, `size`, `Data0`, `Data1`, `ScriptName`)
SELECT 9100101, `type`, 0, '隐形铁砧', `size`, 1, `Data1`, ''
  FROM `gameobject_template` WHERE `entry` = 1744;

INSERT IGNORE INTO `gameobject_template`
    (`entry`, `type`, `displayId`, `name`, `size`, `Data0`, `Data1`, `ScriptName`)
SELECT 9100102, `type`, 0, '隐形熔炉', `size`, 3, `Data1`, ''
  FROM `gameobject_template` WHERE `entry` = 1685;

INSERT IGNORE INTO `gameobject_template`
    (`entry`, `type`, `displayId`, `name`, `size`, `Data0`, `Data1`, `ScriptName`)
SELECT 9100103, `type`, 0, '隐形营火', `size`, 4, `Data1`, ''
  FROM `gameobject_template` WHERE `entry` = 1798;
