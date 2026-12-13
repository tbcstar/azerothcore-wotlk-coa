-- 传家宝武器商城价回到抬价前（28 件）
-- 为什么回滚：PR #9188 把传家宝武器从 900/1000/1800 抬到 1800/3600/2000，
--             用户要求衣柜/商城与 npc_vendor 一起回到抬价前价格。
--             商人侧（npc_vendor 900011）已由 zzzz_rev_20261212_11_price_revert_extra.sql 覆盖，
--             本文件只补 coa_client_vanity_collection.BazaarTokenCost，不碰 item_extended_cost。
-- 回滚方式：把三条 SET 换成 1800/3600/2000，并把 WHERE 里的现值改回 900/1800/1000。

START TRANSACTION;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 900
WHERE `ItemID` IN (1518202, 1518203, 1642944, 1642945, 1642948, 1644091, 1644094, 1644096, 1648716, 3140350, 3148335)
  AND `BazaarTokenCost` = 1800;

SELECT
    ROW_COUNT() INTO @vanity_one_hand;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 1800
WHERE `ItemID` IN (1642943, 1642947, 1644092, 1644095, 1648718, 3142943)
  AND `BazaarTokenCost` = 3600;

SELECT
    ROW_COUNT() INTO @vanity_two_hand;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 1000
WHERE `ItemID` IN (1642846, 1642896, 1642897, 1642898, 1642899, 1642900, 1642901, 1642902, 1642946, 1642999, 1644093)
  AND `BazaarTokenCost` = 2000;

SELECT
    ROW_COUNT() INTO @vanity_ranged;

SELECT
    @vanity_one_hand + @vanity_two_hand + @vanity_ranged AS `rows_restored`,
    @vanity_one_hand AS `one_hand`,
    @vanity_two_hand AS `two_hand`,
    @vanity_ranged AS `ranged`;

-- 核验：应返回 0 行；仍有高价说明对应分组没回退成功。
SELECT
    `ItemID`, `BazaarTokenCost`
FROM `coa_client_vanity_collection`
WHERE (`ItemID` IN (1518202, 1518203, 1642944, 1642945, 1642948, 1644091, 1644094, 1644096, 1648716, 3140350, 3148335) AND `BazaarTokenCost` = 1800)
   OR (`ItemID` IN (1642943, 1642947, 1644092, 1644095, 1648718, 3142943) AND `BazaarTokenCost` = 3600)
   OR (`ItemID` IN (1642846, 1642896, 1642897, 1642898, 1642899, 1642900, 1642901, 1642902, 1642946, 1642999, 1644093) AND `BazaarTokenCost` = 2000);

COMMIT;
