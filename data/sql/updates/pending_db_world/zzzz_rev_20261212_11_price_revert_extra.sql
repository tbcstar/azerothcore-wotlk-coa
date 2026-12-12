-- 撤回 #9188 与 #9777 对提拉希斯（Tiraxis）便利铺与传家宝铺的涨价：经验加速三件、传家宝三类
-- 恢复成 #7636 首次上架时的价格。戒指/吊坠按用户决议保持 1500（EC 10344）不动，Stick on a Carrot
-- 保持 2000（EC 10349）不动。
-- 价格载体：npc_vendor.ExtendedCost 指向 ItemExtendedCost.dbc；vanity 侧是
-- coa_client_vanity_collection.BazaarTokenCost（AscensionCompat.cpp:628 流式读取）。
--
-- EC 复用风险（改前已核对）：10347/10365 当前只有 900011 的 11/6 行在用，但 10349 还被
-- 900008 的 Travel Guide(97318)、Master's Tome(97332)、Expert Riding(3211009) 共用；10344 被
-- 戒指吊坠 8 行与 Journeyman/Artisan/Extraordinary 共用；3016 被 10 件便利品共用；3014 被
-- Tome III(106956) 共用；2990 被 Race Change Potion(200001) 与 Tome II(106955) 共用。因此本
-- 文件一律按 item（逐个 id）改 EC，并对新旧 EC 都加守卫，不做整组 EC 替换。
--
-- 回滚方式：把每条语句的 FROM 值改回 TO 值再执行即可（41021->3014、2990->10339、
-- 3016->10344、10338->10347、10347->10365、10339->10349；vanity 35/250/500 -> 300/1000/1500）。

START TRANSACTION;

UPDATE `npc_vendor` SET `ExtendedCost` = 41021
WHERE `entry` = 900008 AND `item` = 818046 AND `ExtendedCost` = 3014;

SELECT
ROW_COUNT() INTO @reverted_900008_potion;

UPDATE `npc_vendor` SET `ExtendedCost` = 2990
WHERE `entry` = 900008 AND `item` = 818059 AND `ExtendedCost` = 10339;

SELECT
ROW_COUNT() INTO @reverted_900008_aura;

UPDATE `npc_vendor` SET `ExtendedCost` = 3016
WHERE `entry` = 900008 AND `item` = 818061 AND `ExtendedCost` = 10344;

SELECT
ROW_COUNT() INTO @reverted_900008_repaura;

UPDATE `npc_vendor` SET `ExtendedCost` = 41021
WHERE `entry` = 990782 AND `item` = 818046 AND `ExtendedCost` = 3014;

SELECT
ROW_COUNT() INTO @reverted_990782_potion;

UPDATE `npc_vendor` SET `ExtendedCost` = 2990
WHERE `entry` = 990782 AND `item` = 818059 AND `ExtendedCost` = 10339;

SELECT
ROW_COUNT() INTO @reverted_990782_aura;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 35
WHERE `ItemID` = 818046 AND `BazaarTokenCost` = 300;

SELECT
ROW_COUNT() INTO @reverted_vanity_potion;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 250
WHERE `ItemID` = 818059 AND `BazaarTokenCost` = 1000;

SELECT
ROW_COUNT() INTO @reverted_vanity_aura;

UPDATE `coa_client_vanity_collection` SET `BazaarTokenCost` = 500
WHERE `ItemID` = 818061 AND `BazaarTokenCost` = 1500;

SELECT
ROW_COUNT() INTO @reverted_vanity_repaura;

UPDATE `npc_vendor` SET `ExtendedCost` = 10338
WHERE `entry` = 900011 AND `ExtendedCost` = 10347
AND `item` IN (1518202, 1518203, 1642944, 1642945, 1642948, 1644091, 1644094, 1644096, 1648716, 3140350, 3148335);

SELECT
ROW_COUNT() INTO @reverted_one_hand;

UPDATE `npc_vendor` SET `ExtendedCost` = 10347
WHERE `entry` = 900011 AND `ExtendedCost` = 10365
AND `item` IN (1642943, 1642947, 1644092, 1644095, 1648718, 3142943);

SELECT
ROW_COUNT() INTO @reverted_two_hand;

UPDATE `npc_vendor` SET `ExtendedCost` = 10339
WHERE `entry` = 900011 AND `ExtendedCost` = 10349
AND `item` IN (1642846, 1642896, 1642897, 1642898, 1642899, 1642900, 1642901, 1642902, 1642946, 1642999, 1644093);

SELECT
ROW_COUNT() INTO @reverted_ranged;

-- 戒指/吊坠（1339076-1339083，EC 10344/1500）与 339075 Stick on a Carrot（EC 10349/2000）
-- 按决议保持不动，本文件不涉及。

SELECT
    @reverted_900008_potion + @reverted_900008_aura + @reverted_900008_repaura
    + @reverted_990782_potion + @reverted_990782_aura
    + @reverted_vanity_potion + @reverted_vanity_aura + @reverted_vanity_repaura
    + @reverted_one_hand + @reverted_two_hand + @reverted_ranged AS `rows_reverted`,
    @reverted_one_hand + @reverted_two_hand + @reverted_ranged AS `rows_reverted_heirlooms`;

COMMIT;
