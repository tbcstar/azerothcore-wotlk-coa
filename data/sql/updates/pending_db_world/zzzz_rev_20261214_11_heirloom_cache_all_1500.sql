-- 全部 14 件传家宝藏匣价格统一 1500（经验版 1339051-57 + 普通版 1339058-64）
-- 为什么回滚：左列经验藏匣被抬到 4500（EC 10374），右列普通藏匣一直是 1500（EC 10344）；
--             用户确认两列同价 1500，故把 14 件统一到 EC 10344 / BazaarTokenCost 1500。
--             14_10 只覆盖前 7 件，本文件覆盖全部 14 件、以后者为准（10 可保留，两者幂等不冲突）。
-- 说明：25_95 注释记载藏匣在 VanityCollection 里没有对应行，衣柜那条在干净库上影响 0 行，
--       仅作兜底；两表都带现值守卫，重复执行命中 0 行。
-- 回滚方式：把 EC 改回 10374、BazaarTokenCost 改回 4500，并把 WHERE 的 10344/1500 改回 10374/4500。

START TRANSACTION;

UPDATE `npc_vendor` SET `ExtendedCost` = 10344
WHERE `entry` IN (900007, 900008, 900011)
  AND `item` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057,
                 1339058, 1339059, 1339060, 1339061, 1339062, 1339063, 1339064)
  AND `ExtendedCost` = 10374
  AND NOT EXISTS (
      SELECT 1
      FROM (SELECT `entry`, `item` FROM `npc_vendor` WHERE `ExtendedCost` = 10344) AS `already`
      WHERE `already`.`entry` = `npc_vendor`.`entry`
        AND `already`.`item` = `npc_vendor`.`item`
  );

SELECT
    ROW_COUNT() INTO @cache_vendor_rows;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 1500
WHERE `ItemID` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057,
                   1339058, 1339059, 1339060, 1339061, 1339062, 1339063, 1339064)
  AND `BazaarTokenCost` <> 1500;

SELECT
    ROW_COUNT() INTO @cache_vanity_rows;

SELECT
    @cache_vendor_rows AS `vendor_rows_restored`,
    @cache_vanity_rows AS `vanity_rows_restored`;

-- 核验一：应返回 14 行——900011 上 14 件都已在 EC 10344。
SELECT
    `item`, `ExtendedCost`
FROM `npc_vendor`
WHERE `entry` IN (900007, 900008, 900011)
  AND `item` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057,
                 1339058, 1339059, 1339060, 1339061, 1339062, 1339063, 1339064)
  AND `ExtendedCost` = 10344;

-- 核验二：应返回 0 行——14 件不得再有 10374 残留。
SELECT
    `entry`, `item`, `ExtendedCost`
FROM `npc_vendor`
WHERE `entry` IN (900007, 900008, 900011)
  AND `item` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057,
                 1339058, 1339059, 1339060, 1339061, 1339062, 1339063, 1339064)
  AND `ExtendedCost` <> 10344;

-- 核验三：应返回 0 行——衣柜里若存在这 14 件，价格必须是 1500（干净库上本就 0 行）。
SELECT
    `ItemID`, `BazaarTokenCost`
FROM `coa_client_vanity_collection`
WHERE `ItemID` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057,
                   1339058, 1339059, 1339060, 1339061, 1339062, 1339063, 1339064)
  AND `BazaarTokenCost` <> 1500;

COMMIT;
