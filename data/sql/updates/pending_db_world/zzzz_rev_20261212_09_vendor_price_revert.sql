-- Revert the two Bazaar Token price increases to the prices they replaced (#9188, #9777).
-- #9777 made the Experience Heirloom Caches cost 5500 tokens instead of the 4500 every other heirloom cache
-- costs; #9188 doubled the Tomes of Specialization II-VII on Tiraxis' list and in the Vanity Store. Both were
-- data-only changes (rev_20261025_95, rev_20261029_10, re-applied by zzzz_rev_20261209_01 and
-- zzzz_rev_20261209_07), so the published prices come back without touching any other item.
--
-- Apply order: this file depends on zzzz_rev_20261209_01 (Vanity Store) and zzzz_rev_20261209_07 (both vendors)
-- having run first; they rewrite the increased prices and sort after every rev_ file. The zzzz_ prefix keeps this
-- revert as the last writer for these rows - under a rev_ name it would be overwritten and the item would end up
-- listed at two prices. Keep the prefix when this file is renamed or regenerated.
--
-- Where the prices live:
--   * npc_vendor.ExtendedCost is an ItemExtendedCost record id, not a token count. 10384 charges 5500 Bazaar
--     Tokens where 10374 charges 4500; the tomes use 3016/10335/10337/10339/10343/10359 (500-3000) instead of
--     2990/3014/10221/3016/10336/10344 (250-1500). Those records are client DBC rows (itemextendedcost_dbc
--     ships empty), so they stay untouched and only these vendor rows change.
--   * coa_client_vanity_collection.BazaarTokenCost is the Vanity Store price and overrides the client's own
--     VanityCollection price (AscensionCompat.cpp, LoadVanityPrices). The tomes are sold there as well; the
--     heirloom caches have no row in it.
--   * ethereal_bazaar_pool lists neither item, so the rotating Bazaar stock is unaffected.
--
-- 回滚方式 (put the increased prices back):
--   caches 1339051-1339057: UPDATE `npc_vendor` SET `ExtendedCost` = 10384
--     WHERE `entry` = 900011 AND `item` BETWEEN 1339051 AND 1339057 AND `ExtendedCost` = 10374;
--   tomes 106955-106960 on vendor 900008: the reverse CASE, targeting
--     3016/10335/10337/10339/10343/10359 and guarded by 2990/3014/10221/3016/10336/10344;
--   tomes in the Vanity Store: UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = `BazaarTokenCost` * 2
--     WHERE `ItemID` BETWEEN 106955 AND 106960 AND `BazaarTokenCost` IN (250, 300, 400, 500, 700, 1500);
--
-- Every statement matches only rows that still carry the increased value, so running this file twice changes no
-- row and reports 0 everywhere. If a hand-edited database still holds both 10374 and 10384 for the same cache item,
-- the first statement fails with duplicate key 1062; switch that one statement to DELETE + INSERT only then.

START TRANSACTION;

-- The seven Experience Heirloom Caches go back to 4500, the price of the caches without the experience bonus.
UPDATE `npc_vendor`
SET `ExtendedCost` = 10374
WHERE `entry` = 900011
  AND `item` BETWEEN 1339051 AND 1339057
  AND `ExtendedCost` = 10384;

SELECT
    ROW_COUNT() INTO @experience_heirloom_caches_reverted;

-- The six Tomes of Specialization go back to 250/300/400/500/700/1500 on Tiraxis' list (entry 900008) ...
UPDATE `npc_vendor`
SET `ExtendedCost` = CASE `item`
    WHEN 106955 THEN 2990
    WHEN 106956 THEN 3014
    WHEN 106957 THEN 10221
    WHEN 106958 THEN 3016
    WHEN 106959 THEN 10336
    WHEN 106960 THEN 10344
    ELSE `ExtendedCost`
  END
WHERE `entry` = 900008
  AND (`item`, `ExtendedCost`) IN (
    (106955, 3016), (106956, 10335), (106957, 10337),
    (106958, 10339), (106959, 10343), (106960, 10359)
  );

SELECT
    ROW_COUNT() INTO @specialization_tomes_vendor_reverted;

-- ... and in the Vanity Store, whose BazaarTokenCost is the price the player actually pays there.
UPDATE `coa_client_vanity_collection`
SET `BazaarTokenCost` = CASE `ItemID`
    WHEN 106955 THEN 250
    WHEN 106956 THEN 300
    WHEN 106957 THEN 400
    WHEN 106958 THEN 500
    WHEN 106959 THEN 700
    WHEN 106960 THEN 1500
    ELSE `BazaarTokenCost`
  END
WHERE (`ItemID`, `BazaarTokenCost`) IN (
    (106955, 500), (106956, 600), (106957, 800),
    (106958, 1000), (106959, 1400), (106960, 3000)
  );

SELECT
    ROW_COUNT() INTO @specialization_tomes_vanity_store_reverted;

COMMIT;

SELECT
    @experience_heirloom_caches_reverted AS `experience_heirloom_caches_reverted`,
    @specialization_tomes_vendor_reverted AS `specialization_tomes_vendor_reverted`,
    @specialization_tomes_vanity_store_reverted AS `specialization_tomes_vanity_store_reverted`;
