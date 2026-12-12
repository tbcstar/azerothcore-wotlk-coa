-- 来源: ItemTranslator 词库（仅术语冲突；2026-12-12 用户裁决）
-- 批次: B3b（仅术语归一）；共 2 条；单事务；base+locale(zhCN) 双写
START TRANSACTION;
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1434,'zhCN','杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃覆命。' FROM `quest_template` WHERE `ID` = 1434 AND `LogDescription` IN ('杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃复命。','杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃覆命。')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogDescription` = '杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃覆命。' WHERE `ID` = 1434 AND `LogDescription` = '杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃复命。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 4421,'zhCN','杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处覆命。' FROM `quest_template` WHERE `ID` = 4421 AND `LogDescription` IN ('杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处复命。','杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处覆命。')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogDescription` = '杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处覆命。' WHERE `ID` = 4421 AND `LogDescription` = '杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处复命。';
COMMIT;
