-- 来源: Worldforged-data-CN 词库（WF 为主，2026-12-12 用户裁决：仅覆盖会影响 B1 的条目）
-- 批次: WF-1；共 13 条；单事务；base+locale(zhCN) 双写
-- 依赖: 必须在 rev_20261212_01 之后执行（守卫值 = B1 译文）；WF 全量覆盖 10,938 条未采纳（会推翻已复核 B1 与 IT 口径）
START TRANSACTION;
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 100369,'zhCN','世界铸造卷轴：烈焰爆发' FROM `item_template` WHERE `entry` = 100369 AND `name` = '世界锻造卷轴：烈焰爆'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：烈焰爆发' WHERE `entry` = 100369 AND `name` = '世界锻造卷轴：烈焰爆';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 131059,'zhCN','世界铸造卷轴：精灵闪现' FROM `item_template` WHERE `entry` = 131059 AND `name` = '天铸卷轴：精灵闪现'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：精灵闪现' WHERE `entry` = 131059 AND `name` = '天铸卷轴：精灵闪现';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132418,'zhCN','世界铸造卷轴：军刀猛刺' FROM `item_template` WHERE `entry` = 132418 AND `name` = '创世卷轴：军刀斩击'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：军刀猛刺' WHERE `entry` = 132418 AND `name` = '创世卷轴：军刀斩击';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132426,'zhCN','世界铸造卷轴：往日尖啸' FROM `item_template` WHERE `entry` = 132426 AND `name` = '创世卷轴：往昔尖啸'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：往日尖啸' WHERE `entry` = 132426 AND `name` = '创世卷轴：往昔尖啸';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132599,'zhCN','世界铸造卷轴：地噬酸液' FROM `item_template` WHERE `entry` = 132599 AND `name` = '世界锻造卷轴：掘地者酸液'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：地噬酸液' WHERE `entry` = 132599 AND `name` = '世界锻造卷轴：掘地者酸液';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132626,'zhCN','世界铸造卷轴：巨魔之汗' FROM `item_template` WHERE `entry` = 132626 AND `name` = '世界锻造卷轴：巨魔汗液'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：巨魔之汗' WHERE `entry` = 132626 AND `name` = '世界锻造卷轴：巨魔汗液';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132636,'zhCN','世界铸造卷轴：喷泉' FROM `item_template` WHERE `entry` = 132636 AND `name` = '世界锻造卷轴：喷泉'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：喷泉' WHERE `entry` = 132636 AND `name` = '世界锻造卷轴：喷泉';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132637,'zhCN','世界铸造卷轴：阿鲁高的信徒' FROM `item_template` WHERE `entry` = 132637 AND `name` = '世界锻造卷轴：阿鲁高之信徒'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：阿鲁高的信徒' WHERE `entry` = 132637 AND `name` = '世界锻造卷轴：阿鲁高之信徒';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132690,'zhCN','世界铸造卷轴：暗影帷幕' FROM `item_template` WHERE `entry` = 132690 AND `name` = '世界锻造卷轴：暗影帷幕'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：暗影帷幕' WHERE `entry` = 132690 AND `name` = '世界锻造卷轴：暗影帷幕';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132693,'zhCN','世界铸造卷轴：火焰星落' FROM `item_template` WHERE `entry` = 132693 AND `name` = '世界锻造卷轴：火陨'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：火焰星落' WHERE `entry` = 132693 AND `name` = '世界锻造卷轴：火陨';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132698,'zhCN','世界铸造卷轴：蛆虫陷阱' FROM `item_template` WHERE `entry` = 132698 AND `name` = '世界锻造卷轴：蛆虫陷阱'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：蛆虫陷阱' WHERE `entry` = 132698 AND `name` = '世界锻造卷轴：蛆虫陷阱';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 132704,'zhCN','世界铸造卷轴：图书馆肃静' FROM `item_template` WHERE `entry` = 132704 AND `name` = '创世卷轴：图书馆的寂静'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：图书馆肃静' WHERE `entry` = 132704 AND `name` = '创世卷轴：图书馆的寂静';
DELETE FROM `item_template_locale` WHERE 1 = 0;
INSERT INTO `item_template_locale` (`ID`,`locale`,`Name`) SELECT 134869,'zhCN','世界铸造卷轴：源生之潮' FROM `item_template` WHERE `entry` = 134869 AND `name` = '世界锻造卷轴：原始潮汐'
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `item_template` SET `name` = '世界铸造卷轴：源生之潮' WHERE `entry` = 134869 AND `name` = '世界锻造卷轴：原始潮汐';
COMMIT;
