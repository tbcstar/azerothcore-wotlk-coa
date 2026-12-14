-- 经验传家宝藏匣 1339051-1339057：价格 4500 → 1500（EC 10374 → 10344）
-- 为什么回滚：用户要求经验藏匣与无经验藏匣（1339058-1339064，EC 10344/1500）同价；
--             4500 是 #9188 抬高后的价位（早期 rev_20261023_02 为 1800，无经验匣一直是 1500），
--             目标 1500 对应 ItemExtendedCost 10344（见 rev_20261013_10_tiraxis_lists.sql:23 注释
--             "1500 tokens" 与 rev_20261023_02_tiraxis_heirloom_prices.sql:5）。
-- 说明：25_95 注释记载藏匣在 VanityCollection 里没有对应行，故衣柜那条在干净库上影响 0 行，
--       仅作为对手工加过该行的库的兜底；两表都带现值守卫，重复执行命中 0 行。
-- 回滚方式：把 EC 改回 10374、BazaarTokenCost 改回 4500，并把 WHERE 的 10344/1500 改回 10374/4500。

START TRANSACTION;

UPDATE `npc_vendor` SET `ExtendedCost` = 10344
WHERE `entry` IN (900007, 900008, 900011)
  AND `item` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057)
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
WHERE `ItemID` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057)
  AND `BazaarTokenCost` = 4500;

SELECT
    ROW_COUNT() INTO @cache_vanity_rows;

SELECT
    @cache_vendor_rows AS `vendor_rows_restored`,
    @cache_vanity_rows AS `vanity_rows_restored`;

-- 核验一：应返回 0 行——商人表里这 7 件不得再有非 10344 的 EC。
SELECT
    `entry`, `item`, `ExtendedCost`
FROM `npc_vendor`
WHERE `entry` IN (900007, 900008, 900011)
  AND `item` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057)
  AND `ExtendedCost` <> 10344;

-- 核验二：应返回 0 行——商人表里 7 件都已在 10344。
SELECT
    `entry`, `item`, `ExtendedCost`
FROM `npc_vendor`
WHERE `entry` IN (900007, 900008, 900011)
  AND `item` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057)
  AND `ExtendedCost` = 10344;

-- 核验三：应返回 0 行——衣柜里若存在这 7 件，价格必须是 1500（干净库上本就 0 行）。
SELECT
    `ItemID`, `BazaarTokenCost`
FROM `coa_client_vanity_collection`
WHERE `ItemID` IN (1339051, 1339052, 1339053, 1339054, 1339055, 1339056, 1339057)
  AND `BazaarTokenCost` <> 1500;

COMMIT;
