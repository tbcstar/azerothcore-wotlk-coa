-- 20261204_00 骑术典籍：专家骑术 / 工匠骑术 / 非凡骑术 —— 学习使用等级改为 60，市集代币价改为 1500 / 3000 / 3000。
-- 等级取 item_template.RequiredLevel（conditions 里没有这三件物品的等级条件，故不存在 CONDITION_LEVEL 拦截）。
-- 价格只由 Tiraxis(900008) 的 npc_vendor.ExtendedCost 决定：ItemExtendedCost 13010=475、10344=1500、10359=3000 枚市集代币(975001)。
-- 这三件物品 FlagsExtra=0，走 ExtendedCost 购买时不再额外扣金币（VendorItem::IsGoldRequired），所以 item_template.BuyPrice 保持不动。
UPDATE `item_template` SET `RequiredLevel` = 60 WHERE `entry` IN (3211009, 3211010, 1179243); -- 骑术典籍：专家骑术 / 工匠骑术 / 非凡骑术
UPDATE `npc_vendor` SET `ExtendedCost` = 10344 WHERE `entry` = 900008 AND `item` = 3211009; -- 专家骑术 475 -> 1500 市集代币
UPDATE `npc_vendor` SET `ExtendedCost` = 10359 WHERE `entry` = 900008 AND `item` = 3211010; -- 工匠骑术 1500 -> 3000 市集代币
UPDATE `npc_vendor` SET `ExtendedCost` = 10359 WHERE `entry` = 900008 AND `item` = 1179243; -- 非凡骑术 1500 -> 3000 市集代币
