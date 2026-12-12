-- 来源: ItemTranslator 词库（仅术语冲突；2026-12-12 用户裁决）
-- 批次: B2b（仅术语归一）；共 5 条；单事务；base+locale(zhCN) 双写
START TRANSACTION;
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 34482,'zhCN','兴奋的巨魔灵魂' FROM `creature_template` WHERE `entry` = 34482 AND `Name` IN ('欢快的巨魔灵魂','兴奋的巨魔灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '兴奋的巨魔灵魂' WHERE `entry` = 34482 AND `Name` = '欢快的巨魔灵魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1099,'zhCN','地精获胜!' FROM `quest_template` WHERE `ID` = 1099 AND `LogTitle` IN ('地精获胜！','地精获胜!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '地精获胜!' WHERE `ID` = 1099 AND `LogTitle` = '地精获胜！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12846,'zhCN','一个地精都不能少' FROM `quest_template` WHERE `ID` = 12846 AND `LogTitle` IN ('一个地精也不能少','一个地精都不能少')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一个地精都不能少' WHERE `ID` = 12846 AND `LogTitle` = '一个地精也不能少';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12861,'zhCN','巨魔发疯啦!' FROM `quest_template` WHERE `ID` = 12861 AND `LogTitle` IN ('巨魔疯啦！','巨魔发疯啦!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巨魔发疯啦!' WHERE `ID` = 12861 AND `LogTitle` = '巨魔疯啦！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12969,'zhCN','那是你的地精吗?' FROM `quest_template` WHERE `ID` = 12969 AND `LogTitle` IN ('这是你的地精吗？','那是你的地精吗?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '那是你的地精吗?' WHERE `ID` = 12969 AND `LogTitle` = '这是你的地精吗？';
COMMIT;
