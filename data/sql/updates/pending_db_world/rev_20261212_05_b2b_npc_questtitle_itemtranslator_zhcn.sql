-- 来源: ItemTranslator 词库（扩大采纳授权，2026-12-12 用户裁决）
-- 批次: B2b；共 2018 条；单事务；base+locale(zhCN) 双写
START TRANSACTION;
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 261,'zhCN','卫兵拖马斯' FROM `creature_template` WHERE `entry` = 261 AND `Name` IN ('卫兵托马斯','卫兵拖马斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '卫兵拖马斯' WHERE `entry` = 261 AND `Name` = '卫兵托马斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 334,'zhCN','加兹罗格' FROM `creature_template` WHERE `entry` = 334 AND `Name` IN ('加塞尔佐格','加兹罗格')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '加兹罗格' WHERE `entry` = 334 AND `Name` = '加塞尔佐格';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 604,'zhCN','瘟疫食尸鬼' FROM `creature_template` WHERE `entry` = 604 AND `Name` IN ('天灾食尸鬼','瘟疫食尸鬼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫食尸鬼' WHERE `entry` = 604 AND `Name` = '天灾食尸鬼';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 1720,'zhCN','布鲁格·艾伦诺克*' FROM `creature_template` WHERE `entry` = 1720 AND `Name` IN ('布鲁高·铁拳','布鲁格·艾伦诺克*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '布鲁格·艾伦诺克*' WHERE `entry` = 1720 AND `Name` = '布鲁高·铁拳';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 1748,'zhCN','大领主伯瓦尔·弗塔根' FROM `creature_template` WHERE `entry` = 1748 AND `Name` IN ('伯瓦尔·弗塔根公爵','大领主伯瓦尔·弗塔根')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '大领主伯瓦尔·弗塔根' WHERE `entry` = 1748 AND `Name` = '伯瓦尔·弗塔根公爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 1940,'zhCN','腐皮瘟疫传播者' FROM `creature_template` WHERE `entry` = 1940 AND `Name` IN ('腐皮天灾传播者','腐皮瘟疫传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '腐皮瘟疫传播者' WHERE `entry` = 1940 AND `Name` = '腐皮天灾传播者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 2106,'zhCN','药剂师博拉尔德' FROM `creature_template` WHERE `entry` = 2106 AND `Name` IN ('药剂师伯纳德','药剂师博拉尔德')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '药剂师博拉尔德' WHERE `entry` = 2106 AND `Name` = '药剂师伯纳德';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 2306,'zhCN','巴隆·瓦杜斯' FROM `creature_template` WHERE `entry` = 2306 AND `Name` IN ('瓦杜斯男爵','巴隆·瓦杜斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '巴隆·瓦杜斯' WHERE `entry` = 2306 AND `Name` = '瓦杜斯男爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 2543,'zhCN','大法师安斯雷姆·鲁因维沃尔' FROM `creature_template` WHERE `entry` = 2543 AND `Name` IN ('大法师安斯雷姆·鲁因','大法师安斯雷姆·鲁因维沃尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '大法师安斯雷姆·鲁因维沃尔' WHERE `entry` = 2543 AND `Name` = '大法师安斯雷姆·鲁因';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 2590,'zhCN','辛迪咒术师' FROM `creature_template` WHERE `entry` = 2590 AND `Name` IN ('辛迪加咒术师','辛迪咒术师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '辛迪咒术师' WHERE `entry` = 2590 AND `Name` = '辛迪加咒术师';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 2931,'zhCN','札里科特' FROM `creature_template` WHERE `entry` = 2931 AND `Name` IN ('扎里科特','札里科特')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '札里科特' WHERE `entry` = 2931 AND `Name` = '扎里科特';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 2979,'zhCN','风险投资公司主官' FROM `creature_template` WHERE `entry` = 2979 AND `Name` IN ('风险投资公司主管','风险投资公司主官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '风险投资公司主官' WHERE `entry` = 2979 AND `Name` = '风险投资公司主管';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 3897,'zhCN','克罗格' FROM `creature_template` WHERE `entry` = 3897 AND `Name` IN ('克罗尔格','克罗格')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '克罗格' WHERE `entry` = 3897 AND `Name` = '克罗尔格';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 4078,'zhCN','科林·马伦' FROM `creature_template` WHERE `entry` = 4078 AND `Name` IN ('科林·玛伦','科林·马伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '科林·马伦' WHERE `entry` = 4078 AND `Name` = '科林·玛伦';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 4377,'zhCN','暗雾潜伏者' FROM `creature_template` WHERE `entry` = 4377 AND `Name` IN ('暗雾幼蛛','暗雾潜伏者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '暗雾潜伏者' WHERE `entry` = 4377 AND `Name` = '暗雾幼蛛';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 5086,'zhCN','警戒哨岗上尉' FROM `creature_template` WHERE `entry` = 5086 AND `Name` IN ('维摩尔上尉','警戒哨岗上尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '警戒哨岗上尉' WHERE `entry` = 5086 AND `Name` = '维摩尔上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6142,'zhCN','铁匠玛希尔' FROM `creature_template` WHERE `entry` = 6142 AND `Name` IN ('玛希尔','铁匠玛希尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '铁匠玛希尔' WHERE `entry` = 6142 AND `Name` = '玛希尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6228,'zhCN','黑铁大师' FROM `creature_template` WHERE `entry` = 6228 AND `Name` IN ('黑铁大使','黑铁大师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '黑铁大师' WHERE `entry` = 6228 AND `Name` = '黑铁大使';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6347,'zhCN','幼年碎浪多头蛇' FROM `creature_template` WHERE `entry` = 6347 AND `Name` IN ('幼年碎浪多头怪','幼年碎浪多头蛇')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '幼年碎浪多头蛇' WHERE `entry` = 6347 AND `Name` = '幼年碎浪多头怪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6348,'zhCN','碎浪多头蛇' FROM `creature_template` WHERE `entry` = 6348 AND `Name` IN ('碎浪多头怪','碎浪多头蛇')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '碎浪多头蛇' WHERE `entry` = 6348 AND `Name` = '碎浪多头怪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6379,'zhCN','雷首角鹰族王' FROM `creature_template` WHERE `entry` = 6379 AND `Name` IN ('雷首角鹰雄兽','雷首角鹰族王')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '雷首角鹰族王' WHERE `entry` = 6379 AND `Name` = '雷首角鹰雄兽';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6380,'zhCN','雷首角鹰之后' FROM `creature_template` WHERE `entry` = 6380 AND `Name` IN ('雷首角鹰雌兽','雷首角鹰之后')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '雷首角鹰之后' WHERE `entry` = 6380 AND `Name` = '雷首角鹰雌兽';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8504,'zhCN','黑铁哨兵' FROM `creature_template` WHERE `entry` = 8504 AND `Name` IN ('黑铁斥候','黑铁哨兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '黑铁哨兵' WHERE `entry` = 8504 AND `Name` = '黑铁斥候';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8596,'zhCN','瘟疫幼犬' FROM `creature_template` WHERE `entry` = 8596 AND `Name` IN ('天灾幼犬','瘟疫幼犬')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫幼犬' WHERE `entry` = 8596 AND `Name` = '天灾幼犬';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8597,'zhCN','瘟疫犬' FROM `creature_template` WHERE `entry` = 8597 AND `Name` IN ('天灾犬','瘟疫犬')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫犬' WHERE `entry` = 8597 AND `Name` = '天灾犬';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8598,'zhCN','狂怒的瘟疫犬' FROM `creature_template` WHERE `entry` = 8598 AND `Name` IN ('狂怒的天灾犬','狂怒的瘟疫犬')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '狂怒的瘟疫犬' WHERE `entry` = 8598 AND `Name` = '狂怒的天灾犬';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8600,'zhCN','瘟疫蝙蝠' FROM `creature_template` WHERE `entry` = 8600 AND `Name` IN ('天灾蝙蝠','瘟疫蝙蝠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫蝙蝠' WHERE `entry` = 8600 AND `Name` = '天灾蝙蝠';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8601,'zhCN','毒性瘟疫蝙蝠' FROM `creature_template` WHERE `entry` = 8601 AND `Name` IN ('毒性天灾蝙蝠','毒性瘟疫蝙蝠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '毒性瘟疫蝙蝠' WHERE `entry` = 8601 AND `Name` = '毒性天灾蝙蝠';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 8602,'zhCN','巨型瘟疫蝙蝠' FROM `creature_template` WHERE `entry` = 8602 AND `Name` IN ('巨型天灾蝙蝠','巨型瘟疫蝙蝠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '巨型瘟疫蝙蝠' WHERE `entry` = 8602 AND `Name` = '巨型天灾蝙蝠';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 9445,'zhCN','黑暗守卫' FROM `creature_template` WHERE `entry` = 9445 AND `Name` IN ('黑暗卫兵','黑暗守卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '黑暗守卫' WHERE `entry` = 9445 AND `Name` = '黑暗卫兵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 10781,'zhCN','皇家管理人巴赫乌斯' FROM `creature_template` WHERE `entry` = 10781 AND `Name` IN ('皇家管理人巴哈乌斯','皇家管理人巴赫乌斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '皇家管理人巴赫乌斯' WHERE `entry` = 10781 AND `Name` = '皇家管理人巴哈乌斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11389,'zhCN','血顶演讲者' FROM `creature_template` WHERE `entry` = 11389 AND `Name` IN ('血顶部族演讲者','血顶演讲者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '血顶演讲者' WHERE `entry` = 11389 AND `Name` = '血顶部族演讲者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11390,'zhCN','劈颅演讲者' FROM `creature_template` WHERE `entry` = 11390 AND `Name` IN ('碎颅部族演讲者','劈颅演讲者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '劈颅演讲者' WHERE `entry` = 11390 AND `Name` = '碎颅部族演讲者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11659,'zhCN','岩浆破坏者' FROM `creature_template` WHERE `entry` = 11659 AND `Name` IN ('熔核摧毁者','岩浆破坏者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '岩浆破坏者' WHERE `entry` = 11659 AND `Name` = '熔核摧毁者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11663,'zhCN','烈焰行者医师' FROM `creature_template` WHERE `entry` = 11663 AND `Name` IN ('唤焰者侍僧','烈焰行者医师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '烈焰行者医师' WHERE `entry` = 11663 AND `Name` = '唤焰者侍僧';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11667,'zhCN','火焰护卫' FROM `creature_template` WHERE `entry` = 11667 AND `Name` IN ('烈焰守卫','火焰护卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '火焰护卫' WHERE `entry` = 11667 AND `Name` = '烈焰守卫';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11671,'zhCN','熔岩犬' FROM `creature_template` WHERE `entry` = 11671 AND `Name` IN ('熔火恶犬','熔岩犬')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '熔岩犬' WHERE `entry` = 11671 AND `Name` = '熔火恶犬';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11947,'zhCN','加尔凡加上尉' FROM `creature_template` WHERE `entry` = 11947 AND `Name` IN ('加尔范上尉','加尔凡加上尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '加尔凡加上尉' WHERE `entry` = 11947 AND `Name` = '加尔范上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11949,'zhCN','巴琳达·石炉上尉' FROM `creature_template` WHERE `entry` = 11949 AND `Name` IN ('巴琳达·斯通赫尔斯','巴琳达·石炉上尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '巴琳达·石炉上尉' WHERE `entry` = 11949 AND `Name` = '巴琳达·斯通赫尔斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 12100,'zhCN','熔岩掠夺者·Lava Reaver' FROM `creature_template` WHERE `entry` = 12100 AND `Name` IN ('熔岩掠夺者','熔岩掠夺者·Lava Reaver')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '熔岩掠夺者·Lava Reaver' WHERE `entry` = 12100 AND `Name` = '熔岩掠夺者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 12119,'zhCN','烈焰行者精英保护者·Flamewaker Protector' FROM `creature_template` WHERE `entry` = 12119 AND `Name` IN ('烈焰行者护卫','烈焰行者精英保护者·Flamewaker Protector')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '烈焰行者精英保护者·Flamewaker Protector' WHERE `entry` = 12119 AND `Name` = '烈焰行者护卫';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 13334,'zhCN','老练的军团士兵' FROM `creature_template` WHERE `entry` = 13334 AND `Name` IN ('精练的守卫者','老练的军团士兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '老练的军团士兵' WHERE `entry` = 13334 AND `Name` = '精练的守卫者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 13431,'zhCN','乌尔维特·考伯宾奇' FROM `creature_template` WHERE `entry` = 13431 AND `Name` IN ('乌尔维特','乌尔维特·考伯宾奇')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '乌尔维特·考伯宾奇' WHERE `entry` = 13431 AND `Name` = '乌尔维特';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 13433,'zhCN','乌尔莫特' FROM `creature_template` WHERE `entry` = 13433 AND `Name` IN ('乌莫尔特','乌尔莫特')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '乌尔莫特' WHERE `entry` = 13433 AND `Name` = '乌莫尔特';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 13446,'zhCN','战场元帅特拉瓦雷' FROM `creature_template` WHERE `entry` = 13446 AND `Name` IN ('特拉瓦雷元帅','战场元帅特拉瓦雷')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '战场元帅特拉瓦雷' WHERE `entry` = 13446 AND `Name` = '特拉瓦雷元帅';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 13530,'zhCN','精练的抢夺者' FROM `creature_template` WHERE `entry` = 13530 AND `Name` IN ('精练的抢劫者','精练的抢夺者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '精练的抢夺者' WHERE `entry` = 13530 AND `Name` = '精练的抢劫者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 13602,'zhCN','可恶的格林奇' FROM `creature_template` WHERE `entry` = 13602 AND `Name` IN ('格林奇','可恶的格林奇')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '可恶的格林奇' WHERE `entry` = 13602 AND `Name` = '格林奇';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14510,'zhCN','高阶祭司玛厉' FROM `creature_template` WHERE `entry` = 14510 AND `Name` IN ('高阶祭司玛尔里','高阶祭司玛厉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '高阶祭司玛厉' WHERE `entry` = 14510 AND `Name` = '高阶祭司玛尔里';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14515,'zhCN','高阶祭司阿洛克' FROM `creature_template` WHERE `entry` = 14515 AND `Name` IN ('高阶祭司娅尔罗','高阶祭司阿洛克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '高阶祭司阿洛克' WHERE `entry` = 14515 AND `Name` = '高阶祭司娅尔罗';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14530,'zhCN','『杀戮者』索伦诺尔' FROM `creature_template` WHERE `entry` = 14530 AND `Name` IN ('屠杀者索伦诺尔','『杀戮者』索伦诺尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '『杀戮者』索伦诺尔' WHERE `entry` = 14530 AND `Name` = '屠杀者索伦诺尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14753,'zhCN','银翼补给员艾蒂尔·月火' FROM `creature_template` WHERE `entry` = 14753 AND `Name` IN ('艾蒂尔·月火','银翼补给员艾蒂尔·月火')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '银翼补给员艾蒂尔·月火' WHERE `entry` = 14753 AND `Name` = '艾蒂尔·月火';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14754,'zhCN','战歌补给员哈古斯' FROM `creature_template` WHERE `entry` = 14754 AND `Name` IN ('凯尔姆·哈古斯','战歌补给员哈古斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '战歌补给员哈古斯' WHERE `entry` = 14754 AND `Name` = '凯尔姆·哈古斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14903,'zhCN','奥泰彼姆*' FROM `creature_template` WHERE `entry` = 14903 AND `Name` IN ('全知者阿塔比姆','奥泰彼姆*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '奥泰彼姆*' WHERE `entry` = 14903 AND `Name` = '全知者阿塔比姆';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15202,'zhCN','卑鄙的维拉尔' FROM `creature_template` WHERE `entry` = 15202 AND `Name` IN ('邪恶的维拉尔','卑鄙的维拉尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '卑鄙的维拉尔' WHERE `entry` = 15202 AND `Name` = '邪恶的维拉尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15206,'zhCN','辛德尔公爵' FROM `creature_template` WHERE `entry` = 15206 AND `Name` IN ('灰烬公爵','辛德尔公爵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '辛德尔公爵' WHERE `entry` = 15206 AND `Name` = '灰烬公爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15207,'zhCN','法索姆斯公爵' FROM `creature_template` WHERE `entry` = 15207 AND `Name` IN ('深渊公爵','法索姆斯公爵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '法索姆斯公爵' WHERE `entry` = 15207 AND `Name` = '深渊公爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15208,'zhCN','沙尔兹公爵' FROM `creature_template` WHERE `entry` = 15208 AND `Name` IN ('碎石公爵','沙尔兹公爵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '沙尔兹公爵' WHERE `entry` = 15208 AND `Name` = '碎石公爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15305,'zhCN','斯古恩领主' FROM `creature_template` WHERE `entry` = 15305 AND `Name` IN ('斯古恩男爵','斯古恩领主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '斯古恩领主' WHERE `entry` = 15305 AND `Name` = '斯古恩男爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15362,'zhCN','玛法里恩·怒风' FROM `creature_template` WHERE `entry` = 15362 AND `Name` IN ('玛法里奥·怒风','玛法里恩·怒风')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '玛法里恩·怒风' WHERE `entry` = 15362 AND `Name` = '玛法里奥·怒风';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15510,'zhCN','不屈的范克里斯' FROM `creature_template` WHERE `entry` = 15510 AND `Name` IN ('顽强的范克瑞斯','不屈的范克里斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '不屈的范克里斯' WHERE `entry` = 15510 AND `Name` = '顽强的范克瑞斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15511,'zhCN','克里领主' FROM `creature_template` WHERE `entry` = 15511 AND `Name` IN ('克里勋爵','克里领主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '克里领主' WHERE `entry` = 15511 AND `Name` = '克里勋爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15654,'zhCN','瘟疫骨骸' FROM `creature_template` WHERE `entry` = 15654 AND `Name` IN ('天灾骨骸','瘟疫骨骸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫骨骸' WHERE `entry` = 15654 AND `Name` = '天灾骨骸';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15664,'zhCN','麋鹿梅特森' FROM `creature_template` WHERE `entry` = 15664 AND `Name` IN ('驯鹿梅森','麋鹿梅特森')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '麋鹿梅特森' WHERE `entry` = 15664 AND `Name` = '驯鹿梅森';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15797,'zhCN','巨像研究员索菲亚' FROM `creature_template` WHERE `entry` = 15797 AND `Name` IN ('巨甲虫研究员索菲亚','巨像研究员索菲亚')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '巨像研究员索菲亚' WHERE `entry` = 15797 AND `Name` = '巨甲虫研究员索菲亚';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15799,'zhCN','巨像研究员伊泽尔' FROM `creature_template` WHERE `entry` = 15799 AND `Name` IN ('巨甲虫研究员伊泽尔','巨像研究员伊泽尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '巨像研究员伊泽尔' WHERE `entry` = 15799 AND `Name` = '巨甲虫研究员伊泽尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15891,'zhCN','新年使者' FROM `creature_template` WHERE `entry` = 15891 AND `Name` IN ('春节使者','新年使者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '新年使者' WHERE `entry` = 15891 AND `Name` = '春节使者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15892,'zhCN','新年特使' FROM `creature_template` WHERE `entry` = 15892 AND `Name` IN ('春节特使','新年特使')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '新年特使' WHERE `entry` = 15892 AND `Name` = '春节特使';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15895,'zhCN','新年预告者' FROM `creature_template` WHERE `entry` = 15895 AND `Name` IN ('春节预告者','新年预告者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '新年预告者' WHERE `entry` = 15895 AND `Name` = '春节预告者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16042,'zhCN','瓦萨拉克领主' FROM `creature_template` WHERE `entry` = 16042 AND `Name` IN ('瓦塔拉克公爵','瓦萨拉克领主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瓦萨拉克领主' WHERE `entry` = 16042 AND `Name` = '瓦塔拉克公爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16097,'zhCN','伊萨莉恩' FROM `creature_template` WHERE `entry` = 16097 AND `Name` IN ('伊萨利恩','伊萨莉恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '伊萨莉恩' WHERE `entry` = 16097 AND `Name` = '伊萨利恩';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16143,'zhCN','末日阴影' FROM `creature_template` WHERE `entry` = 16143 AND `Name` IN ('末日之影','末日阴影')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '末日阴影' WHERE `entry` = 16143 AND `Name` = '末日之影';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16226,'zhCN','守卫迪笛儿' FROM `creature_template` WHERE `entry` = 16226 AND `Name` IN ('卫兵迪迪尔','守卫迪笛儿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '守卫迪笛儿' WHERE `entry` = 16226 AND `Name` = '卫兵迪迪尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16479,'zhCN','变形复制' FROM `creature_template` WHERE `entry` = 16479 AND `Name` IN ('变形克隆','变形复制')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '变形复制' WHERE `entry` = 16479 AND `Name` = '变形克隆';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16817,'zhCN','节庆博学大师' FROM `creature_template` WHERE `entry` = 16817 AND `Name` IN ('节日博学者','节庆博学大师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '节庆博学大师' WHERE `entry` = 16817 AND `Name` = '节日博学者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16818,'zhCN','节庆故事使者' FROM `creature_template` WHERE `entry` = 16818 AND `Name` IN ('节日诗人','节庆故事使者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '节庆故事使者' WHERE `entry` = 16818 AND `Name` = '节日诗人';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17103,'zhCN','大使·塔鲁恩' FROM `creature_template` WHERE `entry` = 17103 AND `Name` IN ('塔卢恩大使','大使·塔鲁恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '大使·塔鲁恩' WHERE `entry` = 17103 AND `Name` = '塔卢恩大使';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17106,'zhCN','复仇者帕拉那尔' FROM `creature_template` WHERE `entry` = 17106 AND `Name` IN ('守备官帕兰纳尔','复仇者帕拉那尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '复仇者帕拉那尔' WHERE `entry` = 17106 AND `Name` = '守备官帕兰纳尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17225,'zhCN','夜祸' FROM `creature_template` WHERE `entry` = 17225 AND `Name` IN ('夜之魇','夜祸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '夜祸' WHERE `entry` = 17225 AND `Name` = '夜之魇';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17288,'zhCN','蓝迪·威索洛克' FROM `creature_template` WHERE `entry` = 17288 AND `Name` IN ('兰迪·维兹普罗克','蓝迪·威索洛克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '蓝迪·威索洛克' WHERE `entry` = 17288 AND `Name` = '兰迪·维兹普罗克';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17290,'zhCN','队长阿莲娜' FROM `creature_template` WHERE `entry` = 17290 AND `Name` IN ('奥琳娜上尉','队长阿莲娜')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '队长阿莲娜' WHERE `entry` = 17290 AND `Name` = '奥琳娜上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17294,'zhCN','崔赛拉' FROM `creature_template` WHERE `entry` = 17294 AND `Name` IN ('德雷希拉','崔赛拉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '崔赛拉' WHERE `entry` = 17294 AND `Name` = '德雷希拉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17296,'zhCN','队长碎骨' FROM `creature_template` WHERE `entry` = 17296 AND `Name` IN ('沙塔·碎骨上尉','队长碎骨')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '队长碎骨' WHERE `entry` = 17296 AND `Name` = '沙塔·碎骨上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17301,'zhCN','破碎之手刽子手' FROM `creature_template` WHERE `entry` = 17301 AND `Name` IN ('碎手斩杀者','破碎之手刽子手')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '破碎之手刽子手' WHERE `entry` = 17301 AND `Name` = '碎手斩杀者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17359,'zhCN','渎神者泰阿希恩' FROM `creature_template` WHERE `entry` = 17359 AND `Name` IN ('污染者塔希恩','渎神者泰阿希恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '渎神者泰阿希恩' WHERE `entry` = 17359 AND `Name` = '污染者塔希恩';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17431,'zhCN','维拉达' FROM `creature_template` WHERE `entry` = 17431 AND `Name` IN ('维兰达','维拉达')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '维拉达' WHERE `entry` = 17431 AND `Name` = '维兰达';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17435,'zhCN','苏瑟拉斯' FROM `creature_template` WHERE `entry` = 17435 AND `Name` IN ('苏苏鲁斯','苏瑟拉斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '苏瑟拉斯' WHERE `entry` = 17435 AND `Name` = '苏苏鲁斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17468,'zhCN','预言者费伦' FROM `creature_template` WHERE `entry` = 17468 AND `Name` IN ('先知维伦','预言者费伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '预言者费伦' WHERE `entry` = 17468 AND `Name` = '先知维伦';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17508,'zhCN','高拉恩的尸体' FROM `creature_template` WHERE `entry` = 17508 AND `Name` IN ('加莱恩的尸体','高拉恩的尸体')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '高拉恩的尸体' WHERE `entry` = 17508 AND `Name` = '加莱恩的尸体';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17528,'zhCN','泰斯拉克' FROM `creature_template` WHERE `entry` = 17528 AND `Name` IN ('瑟拉克','泰斯拉克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '泰斯拉克' WHERE `entry` = 17528 AND `Name` = '瑟拉克';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17606,'zhCN','太阳之鹰回收者' FROM `creature_template` WHERE `entry` = 17606 AND `Name` IN ('炎鹰回收者','太阳之鹰回收者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '太阳之鹰回收者' WHERE `entry` = 17606 AND `Name` = '炎鹰回收者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17610,'zhCN','太阳之鹰密探' FROM `creature_template` WHERE `entry` = 17610 AND `Name` IN ('炎鹰侦察兵','太阳之鹰密探')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '太阳之鹰密探' WHERE `entry` = 17610 AND `Name` = '炎鹰侦察兵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17612,'zhCN','奎尔德尼·法怒' FROM `creature_template` WHERE `entry` = 17612 AND `Name` IN ('奎尔多雷法师怨灵','奎尔德尼·法怒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '奎尔德尼·法怒' WHERE `entry` = 17612 AND `Name` = '奎尔多雷法师怨灵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17674,'zhCN','王子吐洛斯' FROM `creature_template` WHERE `entry` = 17674 AND `Name` IN ('托雷斯王子','王子吐洛斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '王子吐洛斯' WHERE `entry` = 17674 AND `Name` = '托雷斯王子';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17682,'zhCN','静松公主' FROM `creature_template` WHERE `entry` = 17682 AND `Name` IN ('止松公主','静松公主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '静松公主' WHERE `entry` = 17682 AND `Name` = '止松公主';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17715,'zhCN','血咒阿托夫' FROM `creature_template` WHERE `entry` = 17715 AND `Name` IN ('血咒者埃托弗','血咒阿托夫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '血咒阿托夫' WHERE `entry` = 17715 AND `Name` = '血咒者埃托弗';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17767,'zhCN','瑞齐·凜冬' FROM `creature_template` WHERE `entry` = 17767 AND `Name` IN ('雷基·冬寒','瑞齐·凜冬')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瑞齐·凜冬' WHERE `entry` = 17767 AND `Name` = '雷基·冬寒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17807,'zhCN','大师克莱伦·布劳德摩尔' FROM `creature_template` WHERE `entry` = 17807 AND `Name` IN ('克雷伦·血伤','大师克莱伦·布劳德摩尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '大师克莱伦·布劳德摩尔' WHERE `entry` = 17807 AND `Name` = '克雷伦·血伤';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17887,'zhCN','虚无异常者' FROM `creature_template` WHERE `entry` = 17887 AND `Name` IN ('虚空幼体','虚无异常者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '虚无异常者' WHERE `entry` = 17887 AND `Name` = '虚空幼体';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17894,'zhCN','唤风者卡劳' FROM `creature_template` WHERE `entry` = 17894 AND `Name` IN ('唤风者克劳恩','唤风者卡劳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '唤风者卡劳' WHERE `entry` = 17894 AND `Name` = '唤风者克劳恩';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 18226,'zhCN','塔巴克元老' FROM `creature_template` WHERE `entry` = 18226 AND `Name` IN ('塔布头羊','塔巴克元老')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '塔巴克元老' WHERE `entry` = 18226 AND `Name` = '塔布头羊';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 18408,'zhCN','监护者埃欧罗' FROM `creature_template` WHERE `entry` = 18408 AND `Name` IN ('监护者莫布吉尔','监护者埃欧罗')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '监护者埃欧罗' WHERE `entry` = 18408 AND `Name` = '监护者莫布吉尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 18697,'zhCN','首席工程师罗桑德' FROM `creature_template` WHERE `entry` = 18697 AND `Name` IN ('主工程师洛杉德尔','首席工程师罗桑德')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '首席工程师罗桑德' WHERE `entry` = 18697 AND `Name` = '主工程师洛杉德尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 19044,'zhCN','弒龙者戈鲁尔' FROM `creature_template` WHERE `entry` = 19044 AND `Name` IN ('屠龙者格鲁尔','弒龙者戈鲁尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '弒龙者戈鲁尔' WHERE `entry` = 19044 AND `Name` = '屠龙者格鲁尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 19284,'zhCN','入侵的恶魔守卫' FROM `creature_template` WHERE `entry` = 19284 AND `Name` IN ('入侵的恶魔卫士','入侵的恶魔守卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '入侵的恶魔守卫' WHERE `entry` = 19284 AND `Name` = '入侵的恶魔卫士';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 20480,'zhCN','肯瑞瓦鬼魂' FROM `creature_template` WHERE `entry` = 20480 AND `Name` IN ('肯瑞瓦幽灵','肯瑞瓦鬼魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '肯瑞瓦鬼魂' WHERE `entry` = 20480 AND `Name` = '肯瑞瓦幽灵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 20496,'zhCN','肯瑞瓦幽灵' FROM `creature_template` WHERE `entry` = 20496 AND `Name` IN ('肯瑞瓦鬼魂','肯瑞瓦幽灵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '肯瑞瓦幽灵' WHERE `entry` = 20496 AND `Name` = '肯瑞瓦鬼魂';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 20787,'zhCN','泰拉里斯上尉' FROM `creature_template` WHERE `entry` = 20787 AND `Name` IN ('泰拉留斯上尉','泰拉里斯上尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '泰拉里斯上尉' WHERE `entry` = 20787 AND `Name` = '泰拉留斯上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 21212,'zhCN','瓦许女士' FROM `creature_template` WHERE `entry` = 21212 AND `Name` IN ('瓦丝琪','瓦许女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瓦许女士' WHERE `entry` = 21212 AND `Name` = '瓦丝琪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 21820,'zhCN','成熟的虚空龙' FROM `creature_template` WHERE `entry` = 21820 AND `Name` IN ('成熟的虚空幼龙','成熟的虚空龙')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '成熟的虚空龙' WHERE `entry` = 21820 AND `Name` = '成熟的虚空幼龙';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 21821,'zhCN','原始虚空龙' FROM `creature_template` WHERE `entry` = 21821 AND `Name` IN ('始祖虚空幼龙','原始虚空龙')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '原始虚空龙' WHERE `entry` = 21821 AND `Name` = '始祖虚空幼龙';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 21937,'zhCN','大地治癒者索菲鲁斯' FROM `creature_template` WHERE `entry` = 21937 AND `Name` IN ('大地治愈者索弗鲁斯','大地治癒者索菲鲁斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '大地治癒者索菲鲁斯' WHERE `entry` = 21937 AND `Name` = '大地治愈者索弗鲁斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 22841,'zhCN',' 阿卡玛的黑暗面' FROM `creature_template` WHERE `entry` = 22841 AND `Name` IN ('阿卡玛之影',' 阿卡玛的黑暗面')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = ' 阿卡玛的黑暗面' WHERE `entry` = 22841 AND `Name` = '阿卡玛之影';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23290,'zhCN','德拉诺恐惧血怪' FROM `creature_template` WHERE `entry` = 23290 AND `Name` IN ('德拉诺血淤怪','德拉诺恐惧血怪')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '德拉诺恐惧血怪' WHERE `entry` = 23290 AND `Name` = '德拉诺血淤怪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23463,'zhCN','奥尼克松' FROM `creature_template` WHERE `entry` = 23463 AND `Name` IN ('奥尼克森','奥尼克松')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '奥尼克松' WHERE `entry` = 23463 AND `Name` = '奥尼克森';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23558,'zhCN','奈尔·拉姆斯登' FROM `creature_template` WHERE `entry` = 23558 AND `Name` IN ('尼尔·拉姆斯登','奈尔·拉姆斯登')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '奈尔·拉姆斯登' WHERE `entry` = 23558 AND `Name` = '尼尔·拉姆斯登';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23627,'zhCN','毕肯·麦酒' FROM `creature_template` WHERE `entry` = 23627 AND `Name` IN ('贝坎·麦酒','毕肯·麦酒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '毕肯·麦酒' WHERE `entry` = 23627 AND `Name` = '贝坎·麦酒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23628,'zhCN','达然·雷酒' FROM `creature_template` WHERE `entry` = 23628 AND `Name` IN ('达兰·雷酒','达然·雷酒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '达然·雷酒' WHERE `entry` = 23628 AND `Name` = '达兰·雷酒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23710,'zhCN','贝尔碧·迅移' FROM `creature_template` WHERE `entry` = 23710 AND `Name` IN ('贝尔比','贝尔碧·迅移')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '贝尔碧·迅移' WHERE `entry` = 23710 AND `Name` = '贝尔比';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23973,'zhCN','戴面具的孤儿监护员' FROM `creature_template` WHERE `entry` = 23973 AND `Name` IN ('戴面具的孤儿院长','戴面具的孤儿监护员')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '戴面具的孤儿监护员' WHERE `entry` = 23973 AND `Name` = '戴面具的孤儿院长';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24157,'zhCN','瘟疫使者提灵哈斯特' FROM `creature_template` WHERE `entry` = 24157 AND `Name` IN ('药剂师提灵哈斯特','瘟疫使者提灵哈斯特')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫使者提灵哈斯特' WHERE `entry` = 24157 AND `Name` = '药剂师提灵哈斯特';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24160,'zhCN','感染瘟疫的始祖雏龙' FROM `creature_template` WHERE `entry` = 24160 AND `Name` IN ('被感染的始祖雏龙','感染瘟疫的始祖雏龙')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '感染瘟疫的始祖雏龙' WHERE `entry` = 24160 AND `Name` = '被感染的始祖雏龙';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24239,'zhCN','妖术领主玛拉克雷斯' FROM `creature_template` WHERE `entry` = 24239 AND `Name` IN ('妖术领主玛拉卡斯','妖术领主玛拉克雷斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '妖术领主玛拉克雷斯' WHERE `entry` = 24239 AND `Name` = '妖术领主玛拉卡斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24251,'zhCN','首席瘟疫使者哈瑞斯' FROM `creature_template` WHERE `entry` = 24251 AND `Name` IN ('首席药剂师哈瑞斯','首席瘟疫使者哈瑞斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '首席瘟疫使者哈瑞斯' WHERE `entry` = 24251 AND `Name` = '首席药剂师哈瑞斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24468,'zhCN','保尔·安伯斯堤尔' FROM `creature_template` WHERE `entry` = 24468 AND `Name` IN ('波尔·冻石','保尔·安伯斯堤尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '保尔·安伯斯堤尔' WHERE `entry` = 24468 AND `Name` = '波尔·冻石';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24495,'zhCN','布力克斯·修械' FROM `creature_template` WHERE `entry` = 24495 AND `Name` IN ('布利克斯·菲克维特','布力克斯·修械')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '布力克斯·修械' WHERE `entry` = 24495 AND `Name` = '布利克斯·菲克维特';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24497,'zhCN','山羊管理员雷' FROM `creature_template` WHERE `entry` = 24497 AND `Name` IN ('赛羊管理员雷恩','山羊管理员雷')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '山羊管理员雷' WHERE `entry` = 24497 AND `Name` = '赛羊管理员雷恩';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24498,'zhCN','寇特·高斯坦' FROM `creature_template` WHERE `entry` = 24498 AND `Name` IN ('考尔特·高斯登','寇特·高斯坦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '寇特·高斯坦' WHERE `entry` = 24498 AND `Name` = '考尔特·高斯登';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24499,'zhCN','贾隆' FROM `creature_template` WHERE `entry` = 24499 AND `Name` IN ('亚隆','贾隆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '贾隆' WHERE `entry` = 24499 AND `Name` = '亚隆';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24510,'zhCN','德瑞兹·迅跌' FROM `creature_template` WHERE `entry` = 24510 AND `Name` IN ('德利兹·塔波奎克','德瑞兹·迅跌')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '德瑞兹·迅跌' WHERE `entry` = 24510 AND `Name` = '德利兹·塔波奎克';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24519,'zhCN','变装的孤儿监护员' FROM `creature_template` WHERE `entry` = 24519 AND `Name` IN ('穿戏服的孤儿院长','变装的孤儿监护员')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '变装的孤儿监护员' WHERE `entry` = 24519 AND `Name` = '穿戏服的孤儿院长';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24676,'zhCN','疯狂的北海奴隶主' FROM `creature_template` WHERE `entry` = 24676 AND `Name` IN ('疯狂的北海奴隶贩子','疯狂的北海奴隶主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '疯狂的北海奴隶主' WHERE `entry` = 24676 AND `Name` = '疯狂的北海奴隶贩子';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24710,'zhCN','易菲克佛·铁桶' FROM `creature_template` WHERE `entry` = 24710 AND `Name` IN ('埃菲库格·铁桶','易菲克佛·铁桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '易菲克佛·铁桶' WHERE `entry` = 24710 AND `Name` = '埃菲库格·铁桶';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25026,'zhCN','叛变的海狗' FROM `creature_template` WHERE `entry` = 25026 AND `Name` IN ('叛变的水兵','叛变的海狗')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '叛变的海狗' WHERE `entry` = 25026 AND `Name` = '叛变的水兵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25452,'zhCN','瘟疫猛犸' FROM `creature_template` WHERE `entry` = 25452 AND `Name` IN ('天灾猛犸','瘟疫猛犸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫猛犸' WHERE `entry` = 25452 AND `Name` = '天灾猛犸';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25497,'zhCN','『舵手』欧拉布斯(新)' FROM `creature_template` WHERE `entry` = 25497 AND `Name` IN ('舵手奥拉布斯','『舵手』欧拉布斯(新)')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '『舵手』欧拉布斯(新)' WHERE `entry` = 25497 AND `Name` = '舵手奥拉布斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25615,'zhCN','瘟疫猛犸人' FROM `creature_template` WHERE `entry` = 25615 AND `Name` IN ('天灾猛犸人','瘟疫猛犸人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫猛犸人' WHERE `entry` = 25615 AND `Name` = '天灾猛犸人';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25618,'zhCN','剥皮者瓦雷杜斯' FROM `creature_template` WHERE `entry` = 25618 AND `Name` IN ('残忍的瓦雷杜斯','剥皮者瓦雷杜斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '剥皮者瓦雷杜斯' WHERE `entry` = 25618 AND `Name` = '残忍的瓦雷杜斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25650,'zhCN','瘟疫食腐者' FROM `creature_template` WHERE `entry` = 25650 AND `Name` IN ('天灾食腐者','瘟疫食腐者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫食腐者' WHERE `entry` = 25650 AND `Name` = '天灾食腐者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25697,'zhCN','鲁玛·天空之母' FROM `creature_template` WHERE `entry` = 25697 AND `Name` IN ('鲁玛·天母','鲁玛·天空之母')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '鲁玛·天空之母' WHERE `entry` = 25697 AND `Name` = '鲁玛·天母';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25710,'zhCN','纽玛·云女' FROM `creature_template` WHERE `entry` = 25710 AND `Name` IN ('努玛·云女','纽玛·云女')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '纽玛·云女' WHERE `entry` = 25710 AND `Name` = '努玛·云女';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25866,'zhCN','暮光烈焰守卫' FROM `creature_template` WHERE `entry` = 25866 AND `Name` IN ('暮光烈焰卫士','暮光烈焰守卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '暮光烈焰守卫' WHERE `entry` = 25866 AND `Name` = '暮光烈焰卫士';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25889,'zhCN','剑刃山脉火焰看守者' FROM `creature_template` WHERE `entry` = 25889 AND `Name` IN ('刀锋山护火者','剑刃山脉火焰看守者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '剑刃山脉火焰看守者' WHERE `entry` = 25889 AND `Name` = '刀锋山护火者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25919,'zhCN','希利苏斯火焰守护者' FROM `creature_template` WHERE `entry` = 25919 AND `Name` IN ('希利苏斯护焰者','希利苏斯火焰守护者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '希利苏斯火焰守护者' WHERE `entry` = 25919 AND `Name` = '希利苏斯护焰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25921,'zhCN','塔纳利斯火焰守护者' FROM `creature_template` WHERE `entry` = 25921 AND `Name` IN ('塔纳利斯护焰者','塔纳利斯火焰守护者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '塔纳利斯火焰守护者' WHERE `entry` = 25921 AND `Name` = '塔纳利斯护焰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25924,'zhCN','暮光演讲者维多' FROM `creature_template` WHERE `entry` = 25924 AND `Name` IN ('暮光演说者维克托尔','暮光演讲者维多')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '暮光演讲者维多' WHERE `entry` = 25924 AND `Name` = '暮光演说者维克托尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25926,'zhCN','剑刃山脉火焰守护者' FROM `creature_template` WHERE `entry` = 25926 AND `Name` IN ('刀锋山护焰者','剑刃山脉火焰守护者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '剑刃山脉火焰守护者' WHERE `entry` = 25926 AND `Name` = '刀锋山护焰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25937,'zhCN','纳葛兰火焰守护者' FROM `creature_template` WHERE `entry` = 25937 AND `Name` IN ('纳格兰护焰者','纳葛兰火焰守护者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '纳葛兰火焰守护者' WHERE `entry` = 25937 AND `Name` = '纳格兰护焰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25940,'zhCN','石爪山脉火焰守护者' FROM `creature_template` WHERE `entry` = 25940 AND `Name` IN ('石爪山护焰者','石爪山脉火焰守护者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '石爪山脉火焰守护者' WHERE `entry` = 25940 AND `Name` = '石爪山护焰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25975,'zhCN','吞火者大师' FROM `creature_template` WHERE `entry` = 25975 AND `Name` IN ('吞火大师','吞火者大师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '吞火者大师' WHERE `entry` = 25975 AND `Name` = '吞火大师';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25981,'zhCN','感染天灾瘟疫的步兵' FROM `creature_template` WHERE `entry` = 25981 AND `Name` IN ('受天灾疾病影响的步兵','感染天灾瘟疫的步兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '感染天灾瘟疫的步兵' WHERE `entry` = 25981 AND `Name` = '受天灾疾病影响的步兵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25994,'zhCN','吞焰者' FROM `creature_template` WHERE `entry` = 25994 AND `Name` IN ('食焰者','吞焰者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '吞焰者' WHERE `entry` = 25994 AND `Name` = '食焰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26116,'zhCN','霜浪副官' FROM `creature_template` WHERE `entry` = 26116 AND `Name` IN ('冰浪上尉','霜浪副官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '霜浪副官' WHERE `entry` = 26116 AND `Name` = '冰浪上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26178,'zhCN','冰雹副官' FROM `creature_template` WHERE `entry` = 26178 AND `Name` IN ('冰雹上尉','冰雹副官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '冰雹副官' WHERE `entry` = 26178 AND `Name` = '冰雹上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26204,'zhCN','冰风副官' FROM `creature_template` WHERE `entry` = 26204 AND `Name` IN ('寒风上尉','冰风副官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '冰风副官' WHERE `entry` = 26204 AND `Name` = '寒风上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26214,'zhCN','严寒副官' FROM `creature_template` WHERE `entry` = 26214 AND `Name` IN ('严寒上尉','严寒副官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '严寒副官' WHERE `entry` = 26214 AND `Name` = '严寒上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26215,'zhCN','冰川副官' FROM `creature_template` WHERE `entry` = 26215 AND `Name` IN ('冰川上尉','冰川副官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '冰川副官' WHERE `entry` = 26215 AND `Name` = '冰川上尉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26221,'zhCN','陶土议会长者' FROM `creature_template` WHERE `entry` = 26221 AND `Name` IN ('大地之环长者','陶土议会长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '陶土议会长者' WHERE `entry` = 26221 AND `Name` = '大地之环长者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26401,'zhCN','夏日小焦焰' FROM `creature_template` WHERE `entry` = 26401 AND `Name` IN ('夏季火元素','夏日小焦焰')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '夏日小焦焰' WHERE `entry` = 26401 AND `Name` = '夏季火元素';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26616,'zhCN','瘟疫麋鹿' FROM `creature_template` WHERE `entry` = 26616 AND `Name` IN ('天灾麋鹿','瘟疫麋鹿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫麋鹿' WHERE `entry` = 26616 AND `Name` = '天灾麋鹿';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26719,'zhCN','啤酒节间谍' FROM `creature_template` WHERE `entry` = 26719 AND `Name` IN ('美酒节间谍','啤酒节间谍')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '啤酒节间谍' WHERE `entry` = 26719 AND `Name` = '美酒节间谍';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 27172,'zhCN','首席瘟疫使者米德尔顿' FROM `creature_template` WHERE `entry` = 27172 AND `Name` IN ('首席药剂师米德尔顿','首席瘟疫使者米德尔顿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '首席瘟疫使者米德尔顿' WHERE `entry` = 27172 AND `Name` = '首席药剂师米德尔顿';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 27584,'zhCN','达尔娜·蜜啤' FROM `creature_template` WHERE `entry` = 27584 AND `Name` IN ('达尔娜·蜜酒','达尔娜·蜜啤')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '达尔娜·蜜啤' WHERE `entry` = 27584 AND `Name` = '达尔娜·蜜酒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 27606,'zhCN','石头守卫诺卡·怒火图腾' FROM `creature_template` WHERE `entry` = 27606 AND `Name` IN ('石头守卫诺卡·暴怒图腾','石头守卫诺卡·怒火图腾')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '石头守卫诺卡·怒火图腾' WHERE `entry` = 27606 AND `Name` = '石头守卫诺卡·暴怒图腾';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28101,'zhCN','损毁的尸体' FROM `creature_template` WHERE `entry` = 28101 AND `Name` IN ('损毁的天灾怪','损毁的尸体')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '损毁的尸体' WHERE `entry` = 28101 AND `Name` = '损毁的天灾怪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28268,'zhCN','感染天灾瘟疫的银色步兵' FROM `creature_template` WHERE `entry` = 28268 AND `Name` IN ('受天灾疾病影响的银色步兵','感染天灾瘟疫的银色步兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '感染天灾瘟疫的银色步兵' WHERE `entry` = 28268 AND `Name` = '受天灾疾病影响的银色步兵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28597,'zhCN','希姆鲁克卫士' FROM `creature_template` WHERE `entry` = 28597 AND `Name` IN ('希姆鲁克守卫者','希姆鲁克卫士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '希姆鲁克卫士' WHERE `entry` = 28597 AND `Name` = '希姆鲁克守卫者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28784,'zhCN','祭坛看守者' FROM `creature_template` WHERE `entry` = 28784 AND `Name` IN ('祭坛典狱官','祭坛看守者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '祭坛看守者' WHERE `entry` = 28784 AND `Name` = '祭坛典狱官';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28845,'zhCN','血色食尸鬼' FROM `creature_template` WHERE `entry` = 28845 AND `Name` IN ('被控制的血色矿工','血色食尸鬼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '血色食尸鬼' WHERE `entry` = 28845 AND `Name` = '被控制的血色矿工';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28846,'zhCN','血色幽灵' FROM `creature_template` WHERE `entry` = 28846 AND `Name` IN ('愤怒的血色矿工','血色幽灵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '血色幽灵' WHERE `entry` = 28846 AND `Name` = '愤怒的血色矿工';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28882,'zhCN','魔化蛮荒战士' FROM `creature_template` WHERE `entry` = 28882 AND `Name` IN ('魔化蒂基面具战士','魔化蛮荒战士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '魔化蛮荒战士' WHERE `entry` = 28882 AND `Name` = '魔化蒂基面具战士';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28919,'zhCN','瘟疫使者诺斯' FROM `creature_template` WHERE `entry` = 28919 AND `Name` IN ('药剂师诺斯','瘟疫使者诺斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫使者诺斯' WHERE `entry` = 28919 AND `Name` = '药剂师诺斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 28945,'zhCN','奎比市长' FROM `creature_template` WHERE `entry` = 28945 AND `Name` IN ('奎比镇长','奎比市长')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '奎比市长' WHERE `entry` = 28945 AND `Name` = '奎比镇长';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 30162,'zhCN','丁克·火笛' FROM `creature_template` WHERE `entry` = 30162 AND `Name` IN ('丁奇·火哨','丁克·火笛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '丁克·火笛' WHERE `entry` = 30162 AND `Name` = '丁奇·火哨';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 31139,'zhCN','起脓的血肉巨人' FROM `creature_template` WHERE `entry` = 31139 AND `Name` IN ('血肉巨人','起脓的血肉巨人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '起脓的血肉巨人' WHERE `entry` = 31139 AND `Name` = '血肉巨人';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 31262,'zhCN','瘟疫驯鹰者' FROM `creature_template` WHERE `entry` = 31262 AND `Name` IN ('天灾驯鹰者','瘟疫驯鹰者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瘟疫驯鹰者' WHERE `entry` = 31262 AND `Name` = '天灾驯鹰者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 32363,'zhCN','索尔' FROM `creature_template` WHERE `entry` = 32363 AND `Name` IN ('萨尔','索尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '索尔' WHERE `entry` = 32363 AND `Name` = '萨尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 32376,'zhCN','布罗尔·熊鬃' FROM `creature_template` WHERE `entry` = 32376 AND `Name` IN ('布罗尔·熊皮','布罗尔·熊鬃')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '布罗尔·熊鬃' WHERE `entry` = 32376 AND `Name` = '布罗尔·熊皮';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33025,'zhCN','哈瓦那' FROM `creature_template` WHERE `entry` = 33025 AND `Name` IN ('哈瓦纳','哈瓦那')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '哈瓦那' WHERE `entry` = 33025 AND `Name` = '哈瓦纳';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33222,'zhCN','马库斯·巴罗威爵士' FROM `creature_template` WHERE `entry` = 33222 AND `Name` IN ('马库斯·巴洛爵士','马库斯·巴罗威爵士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '马库斯·巴罗威爵士' WHERE `entry` = 33222 AND `Name` = '马库斯·巴洛爵士';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33225,'zhCN','杰科布·亚雷瑞斯元帅' FROM `creature_template` WHERE `entry` = 33225 AND `Name` IN ('雅克布·奥勒留斯元帅','杰科布·亚雷瑞斯元帅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '杰科布·亚雷瑞斯元帅' WHERE `entry` = 33225 AND `Name` = '雅克布·奥勒留斯元帅';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33309,'zhCN','卡拉菈·跌酒' FROM `creature_template` WHERE `entry` = 33309 AND `Name` IN ('克拉拉·沸酒','卡拉菈·跌酒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '卡拉菈·跌酒' WHERE `entry` = 33309 AND `Name` = '克拉拉·沸酒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33312,'zhCN','菈娜·顽锤' FROM `creature_template` WHERE `entry` = 33312 AND `Name` IN ('拉娜·硬锤','菈娜·顽锤')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '菈娜·顽锤' WHERE `entry` = 33312 AND `Name` = '拉娜·硬锤';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33315,'zhCN','罗洛·稳击' FROM `creature_template` WHERE `entry` = 33315 AND `Name` IN ('鲁洛·强击','罗洛·稳击')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '罗洛·稳击' WHERE `entry` = 33315 AND `Name` = '鲁洛·强击';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33335,'zhCN','安布罗斯·拴炫' FROM `creature_template` WHERE `entry` = 33335 AND `Name` IN ('安布罗斯·雷钉','安布罗斯·拴炫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '安布罗斯·拴炫' WHERE `entry` = 33335 AND `Name` = '安布罗斯·雷钉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33372,'zhCN','祖尔拓' FROM `creature_template` WHERE `entry` = 33372 AND `Name` IN ('祖尔托','祖尔拓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '祖尔拓' WHERE `entry` = 33372 AND `Name` = '祖尔托';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33373,'zhCN','亡灵哨兵威瑟瑞' FROM `creature_template` WHERE `entry` = 33373 AND `Name` IN ('死亡猎手维赛里','亡灵哨兵威瑟瑞')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '亡灵哨兵威瑟瑞' WHERE `entry` = 33373 AND `Name` = '死亡猎手维赛里';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33405,'zhCN','阿奇诺斯' FROM `creature_template` WHERE `entry` = 33405 AND `Name` IN ('埃基诺斯','阿奇诺斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '阿奇诺斯' WHERE `entry` = 33405 AND `Name` = '埃基诺斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33417,'zhCN','十字军莱达菈' FROM `creature_template` WHERE `entry` = 33417 AND `Name` IN ('北伐军战士莱达拉','十字军莱达菈')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '十字军莱达菈' WHERE `entry` = 33417 AND `Name` = '北伐军战士莱达拉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33422,'zhCN','无缚的先知' FROM `creature_template` WHERE `entry` = 33422 AND `Name` IN ('自由的先知','无缚的先知')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '无缚的先知' WHERE `entry` = 33422 AND `Name` = '自由的先知';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33429,'zhCN','骨卫中尉' FROM `creature_template` WHERE `entry` = 33429 AND `Name` IN ('白骨卫士军官','骨卫中尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '骨卫中尉' WHERE `entry` = 33429 AND `Name` = '白骨卫士军官';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33434,'zhCN','贝索·爆栓' FROM `creature_template` WHERE `entry` = 33434 AND `Name` IN ('贝兹尔·布拉斯波','贝索·爆栓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '贝索·爆栓' WHERE `entry` = 33434 AND `Name` = '贝兹尔·布拉斯波';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33435,'zhCN','波索·爆栓' FROM `creature_template` WHERE `entry` = 33435 AND `Name` IN ('波兹尔·布拉斯波','波索·爆栓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '波索·爆栓' WHERE `entry` = 33435 AND `Name` = '波兹尔·布拉斯波';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33438,'zhCN','骨卫步卒' FROM `creature_template` WHERE `entry` = 33438 AND `Name` IN ('白骨卫士步兵','骨卫步卒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '骨卫步卒' WHERE `entry` = 33438 AND `Name` = '白骨卫士步兵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33538,'zhCN','凯希尔·日枪' FROM `creature_template` WHERE `entry` = 33538 AND `Name` IN ('克希尔·炎枪','凯希尔·日枪')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '凯希尔·日枪' WHERE `entry` = 33538 AND `Name` = '克希尔·炎枪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33539,'zhCN','德恩·狂暴图腾' FROM `creature_template` WHERE `entry` = 33539 AND `Name` IN ('德恩·暴怒图腾','德恩·狂暴图腾')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '德恩·狂暴图腾' WHERE `entry` = 33539 AND `Name` = '德恩·暴怒图腾';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33540,'zhCN','暗影猎手梅齐克里' FROM `creature_template` WHERE `entry` = 33540 AND `Name` IN ('暗影猎手梅兹克雷','暗影猎手梅齐克里')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '暗影猎手梅齐克里' WHERE `entry` = 33540 AND `Name` = '暗影猎手梅兹克雷';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33541,'zhCN','萨拉·乔克' FROM `creature_template` WHERE `entry` = 33541 AND `Name` IN ('莎拉·查尔克','萨拉·乔克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '萨拉·乔克' WHERE `entry` = 33541 AND `Name` = '莎拉·查尔克';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33542,'zhCN','博学者艾狄恩·日谷' FROM `creature_template` WHERE `entry` = 33542 AND `Name` IN ('魔导师埃迪恩·炎谷','博学者艾狄恩·日谷')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '博学者艾狄恩·日谷' WHERE `entry` = 33542 AND `Name` = '魔导师埃迪恩·炎谷';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33544,'zhCN','莫菈·座狼姊妹' FROM `creature_template` WHERE `entry` = 33544 AND `Name` IN ('茉拉·狼女','莫菈·座狼姊妹')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '莫菈·座狼姊妹' WHERE `entry` = 33544 AND `Name` = '茉拉·狼女';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33547,'zhCN','管理者德瑞齐' FROM `creature_template` WHERE `entry` = 33547 AND `Name` IN ('马夫德雷奇','管理者德瑞齐')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '管理者德瑞齐' WHERE `entry` = 33547 AND `Name` = '马夫德雷奇';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33548,'zhCN','安妮拉·修伦' FROM `creature_template` WHERE `entry` = 33548 AND `Name` IN ('安妮拉·索隆','安妮拉·修伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '安妮拉·修伦' WHERE `entry` = 33548 AND `Name` = '安妮拉·索隆';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33550,'zhCN','骨卫斥候' FROM `creature_template` WHERE `entry` = 33550 AND `Name` IN ('白骨卫士斥候','骨卫斥候')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '骨卫斥候' WHERE `entry` = 33550 AND `Name` = '白骨卫士斥候';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33592,'zhCN','洁琳·晚歌' FROM `creature_template` WHERE `entry` = 33592 AND `Name` IN ('娅琳·永歌','洁琳·晚歌')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '洁琳·晚歌' WHERE `entry` = 33592 AND `Name` = '娅琳·永歌';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33625,'zhCN','秘法师泰利斯' FROM `creature_template` WHERE `entry` = 33625 AND `Name` IN ('奥术师泰利斯','秘法师泰利斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '秘法师泰利斯' WHERE `entry` = 33625 AND `Name` = '奥术师泰利斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33646,'zhCN','阿凡瑞斯·迅击' FROM `creature_template` WHERE `entry` = 33646 AND `Name` IN ('阿瓦雷斯·迅击','阿凡瑞斯·迅击')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '阿凡瑞斯·迅击' WHERE `entry` = 33646 AND `Name` = '阿瓦雷斯·迅击';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33647,'zhCN','斥候夏琳卓雅' FROM `creature_template` WHERE `entry` = 33647 AND `Name` IN ('斥候沙琳蒂亚','斥候夏琳卓雅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '斥候夏琳卓雅' WHERE `entry` = 33647 AND `Name` = '斥候沙琳蒂亚';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33648,'zhCN','提金·轮扳' FROM `creature_template` WHERE `entry` = 33648 AND `Name` IN ('提克·扳钳','提金·轮扳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '提金·轮扳' WHERE `entry` = 33648 AND `Name` = '提克·扳钳';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33649,'zhCN','佛立金·轮扳' FROM `creature_template` WHERE `entry` = 33649 AND `Name` IN ('弗林克·扳钳','佛立金·轮扳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '佛立金·轮扳' WHERE `entry` = 33649 AND `Name` = '弗林克·扳钳';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33652,'zhCN','依蕾丝崔亚·刃咏' FROM `creature_template` WHERE `entry` = 33652 AND `Name` IN ('伊蕾丝蒂亚·刃歌','依蕾丝崔亚·刃咏')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '依蕾丝崔亚·刃咏' WHERE `entry` = 33652 AND `Name` = '伊蕾丝蒂亚·刃歌';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33654,'zhCN','爱芮·星寻者' FROM `creature_template` WHERE `entry` = 33654 AND `Name` IN ('艾莱·觅星','爱芮·星寻者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '爱芮·星寻者' WHERE `entry` = 33654 AND `Name` = '艾莱·觅星';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33658,'zhCN','艾玛瑞尔·日誓' FROM `creature_template` WHERE `entry` = 33658 AND `Name` IN ('阿玛里尔·火盟','艾玛瑞尔·日誓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '艾玛瑞尔·日誓' WHERE `entry` = 33658 AND `Name` = '阿玛里尔·火盟';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33659,'zhCN','加拉西雅·明曦' FROM `creature_template` WHERE `entry` = 33659 AND `Name` IN ('加拉希亚·晨光','加拉西雅·明曦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '加拉西雅·明曦' WHERE `entry` = 33659 AND `Name` = '加拉希亚·晨光';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33687,'zhCN','寒冽之喉' FROM `creature_template` WHERE `entry` = 33687 AND `Name` IN ('冰喉','寒冽之喉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '寒冽之喉' WHERE `entry` = 33687 AND `Name` = '冰喉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33695,'zhCN','教徒投弹手' FROM `creature_template` WHERE `entry` = 33695 AND `Name` IN ('诅咒教派投弹手','教徒投弹手')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '教徒投弹手' WHERE `entry` = 33695 AND `Name` = '诅咒教派投弹手';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33759,'zhCN','『纯净者』埃卓克' FROM `creature_template` WHERE `entry` = 33759 AND `Name` IN ('纯洁者耶德瑞克','『纯净者』埃卓克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '『纯净者』埃卓克' WHERE `entry` = 33759 AND `Name` = '纯洁者耶德瑞克';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33762,'zhCN','克罗科·天谴克星' FROM `creature_template` WHERE `entry` = 33762 AND `Name` IN ('科罗克·斩亡者','克罗科·天谴克星')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '克罗科·天谴克星' WHERE `entry` = 33762 AND `Name` = '科罗克·斩亡者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33763,'zhCN','瑟利安·破晓' FROM `creature_template` WHERE `entry` = 33763 AND `Name` IN ('塞利安·碎日','瑟利安·破晓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '瑟利安·破晓' WHERE `entry` = 33763 AND `Name` = '塞利安·碎日';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33769,'zhCN','『放血者』佐尔必' FROM `creature_template` WHERE `entry` = 33769 AND `Name` IN ('放血者佐尔比','『放血者』佐尔必')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '『放血者』佐尔必' WHERE `entry` = 33769 AND `Name` = '放血者佐尔比';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33770,'zhCN','伊黎芮·夜暮' FROM `creature_template` WHERE `entry` = 33770 AND `Name` IN ('伊尔蕾·夜幕','伊黎芮·夜暮')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '伊黎芮·夜暮' WHERE `entry` = 33770 AND `Name` = '伊尔蕾·夜幕';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33771,'zhCN','露莉' FROM `creature_template` WHERE `entry` = 33771 AND `Name` IN ('鲁莉','露莉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '露莉' WHERE `entry` = 33771 AND `Name` = '鲁莉';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33817,'zhCN','审判者玛瑞尔·真心' FROM `creature_template` WHERE `entry` = 33817 AND `Name` IN ('裁决者玛蕾尔·图哈特','审判者玛瑞尔·真心')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '审判者玛瑞尔·真心' WHERE `entry` = 33817 AND `Name` = '裁决者玛蕾尔·图哈特';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33956,'zhCN','勘察员多伦' FROM `creature_template` WHERE `entry` = 33956 AND `Name` IN ('勘探员多尔伦','勘察员多伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '勘察员多伦' WHERE `entry` = 33956 AND `Name` = '勘探员多尔伦';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33972,'zhCN','鲁根·钢腹' FROM `creature_template` WHERE `entry` = 33972 AND `Name` IN ('卢格安·钢胃','鲁根·钢腹')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '鲁根·钢腹' WHERE `entry` = 33972 AND `Name` = '卢格安·钢胃';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 34127,'zhCN','骨卫指挥官' FROM `creature_template` WHERE `entry` = 34127 AND `Name` IN ('白骨卫士指挥官','骨卫指挥官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '骨卫指挥官' WHERE `entry` = 34127 AND `Name` = '白骨卫士指挥官';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 34210,'zhCN','侍从亚缇' FROM `creature_template` WHERE `entry` = 34210 AND `Name` IN ('侍从亚迪','侍从亚缇')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '侍从亚缇' WHERE `entry` = 34210 AND `Name` = '侍从亚迪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 6,'zhCN','加瑞克·护足的赏金' FROM `quest_template` WHERE `ID` = 6 AND `LogTitle` IN ('加瑞克·帕德弗特的赏金','加瑞克·护足的赏金')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '加瑞克·护足的赏金' WHERE `ID` = 6 AND `LogTitle` = '加瑞克·帕德弗特的赏金';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 23,'zhCN','乌萨茍斯的爪子' FROM `quest_template` WHERE `ID` = 23 AND `LogTitle` IN ('乌萨苟斯的爪子','乌萨茍斯的爪子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乌萨茍斯的爪子' WHERE `ID` = 23 AND `LogTitle` = '乌萨苟斯的爪子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 236,'zhCN','为石毁车补给燃料' FROM `quest_template` WHERE `ID` = 236 AND `LogTitle` IN ('战车的燃料','为石毁车补给燃料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为石毁车补给燃料' WHERE `ID` = 236 AND `LogTitle` = '战车的燃料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 999,'zhCN','梦魇成真' FROM `quest_template` WHERE `ID` = 999 AND `LogTitle` IN ('噩梦成真','梦魇成真')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '梦魇成真' WHERE `ID` = 999 AND `LogTitle` = '噩梦成真';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1116,'zhCN','沼泽中的梦境粉尘' FROM `quest_template` WHERE `ID` = 1116 AND `LogTitle` IN ('梦境之尘','沼泽中的梦境粉尘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沼泽中的梦境粉尘' WHERE `ID` = 1116 AND `LogTitle` = '梦境之尘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1174,'zhCN','地精获胜!' FROM `quest_template` WHERE `ID` = 1174 AND `LogTitle` IN ('侏儒获胜！','地精获胜!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '地精获胜!' WHERE `ID` = 1174 AND `LogTitle` = '侏儒获胜！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1444,'zhCN','向费泽鲁尔覆命' FROM `quest_template` WHERE `ID` = 1444 AND `LogTitle` IN ('向费泽鲁尔复命','向费泽鲁尔覆命')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向费泽鲁尔覆命' WHERE `ID` = 1444 AND `LogTitle` = '向费泽鲁尔复命';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1452,'zhCN','拉普索迪的卡林多鸡尾酒' FROM `quest_template` WHERE `ID` = 1452 AND `LogTitle` IN ('拉普索迪的卡利姆多鸡尾酒','拉普索迪的卡林多鸡尾酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拉普索迪的卡林多鸡尾酒' WHERE `ID` = 1452 AND `LogTitle` = '拉普索迪的卡利姆多鸡尾酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1941,'zhCN','法力之纹长袍' FROM `quest_template` WHERE `ID` = 1941 AND `LogTitle` IN ('法纹长袍','法力之纹长袍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '法力之纹长袍' WHERE `ID` = 1941 AND `LogTitle` = '法纹长袍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1963,'zhCN','碎手氏族长' FROM `quest_template` WHERE `ID` = 1963 AND `LogTitle` IN ('碎手氏族','碎手氏族长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '碎手氏族长' WHERE `ID` = 1963 AND `LogTitle` = '碎手氏族';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 5306,'zhCN','沃什加斯的蛇石' FROM `quest_template` WHERE `ID` = 5306 AND `LogTitle` IN ('沃什加斯的菊石','沃什加斯的蛇石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃什加斯的蛇石' WHERE `ID` = 5306 AND `LogTitle` = '沃什加斯的菊石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 5647,'zhCN','毫无畏惧' FROM `quest_template` WHERE `ID` = 5647 AND `LogTitle` IN ('缺乏恐惧','毫无畏惧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '毫无畏惧' WHERE `ID` = 5647 AND `LogTitle` = '缺乏恐惧';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 5678,'zhCN','奥术回馈者' FROM `quest_template` WHERE `ID` = 5678 AND `LogTitle` IN ('奥术回馈','奥术回馈者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奥术回馈者' WHERE `ID` = 5678 AND `LogTitle` = '奥术回馈';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 5702,'zhCN','古代祭仪' FROM `quest_template` WHERE `ID` = 5702 AND `LogTitle` IN ('古代仪式','古代祭仪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '古代祭仪' WHERE `ID` = 5702 AND `LogTitle` = '古代仪式';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 5703,'zhCN','古代祭仪' FROM `quest_template` WHERE `ID` = 5703 AND `LogTitle` IN ('古代仪式','古代祭仪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '古代祭仪' WHERE `ID` = 5703 AND `LogTitle` = '古代仪式';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 5762,'zhCN','赫米特·奈辛瓦里二世' FROM `quest_template` WHERE `ID` = 5762 AND `LogTitle` IN ('赫米特·奈辛瓦里','赫米特·奈辛瓦里二世')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赫米特·奈辛瓦里二世' WHERE `ID` = 5762 AND `LogTitle` = '赫米特·奈辛瓦里';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 6147,'zhCN','向纳萨诺斯覆命' FROM `quest_template` WHERE `ID` = 6147 AND `LogTitle` IN ('向纳萨诺斯复命','向纳萨诺斯覆命')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向纳萨诺斯覆命' WHERE `ID` = 6147 AND `LogTitle` = '向纳萨诺斯复命';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 6568,'zhCN','罗卡洛的证明' FROM `quest_template` WHERE `ID` = 6568 AND `LogTitle` IN ('幻术的欺诈','罗卡洛的证明')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '罗卡洛的证明' WHERE `ID` = 6568 AND `LogTitle` = '幻术的欺诈';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 6862,'zhCN','斯菲莱克斯的可携式伐木机' FROM `quest_template` WHERE `ID` = 6862 AND `LogTitle` IN ('斯菲莱克斯的便携式伐木机','斯菲莱克斯的可携式伐木机')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '斯菲莱克斯的可携式伐木机' WHERE `ID` = 6862 AND `LogTitle` = '斯菲莱克斯的便携式伐木机';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7221,'zhCN','勘察员塔雷·石镐' FROM `quest_template` WHERE `ID` = 7221 AND `LogTitle` IN ('勘查员塔雷·石镐','勘察员塔雷·石镐')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '勘察员塔雷·石镐' WHERE `ID` = 7221 AND `LogTitle` = '勘查员塔雷·石镐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7402,'zhCN','通缉：兽人！ (PvP)' FROM `quest_template` WHERE `ID` = 7402 AND `LogTitle` IN ('通缉：兽人！','通缉：兽人！ (PvP)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '通缉：兽人！ (PvP)' WHERE `ID` = 7402 AND `LogTitle` = '通缉：兽人！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7603,'zhCN','克啰苏斯的恶魔之核' FROM `quest_template` WHERE `ID` = 7603 AND `LogTitle` IN ('克罗苏斯的恶魔之核','克啰苏斯的恶魔之核')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '克啰苏斯的恶魔之核' WHERE `ID` = 7603 AND `LogTitle` = '克罗苏斯的恶魔之核';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7847,'zhCN','向断齿族长覆命' FROM `quest_template` WHERE `ID` = 7847 AND `LogTitle` IN ('向断齿族长复命','向断齿族长覆命')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向断齿族长覆命' WHERE `ID` = 7847 AND `LogTitle` = '向断齿族长复命';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7872,'zhCN','击败入侵者！' FROM `quest_template` WHERE `ID` = 7872 AND `LogTitle` IN ('击败入侵者！ (PvP)','击败入侵者！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '击败入侵者！' WHERE `ID` = 7872 AND `LogTitle` = '击败入侵者！ (PvP)';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7873,'zhCN','击败入侵者！' FROM `quest_template` WHERE `ID` = 7873 AND `LogTitle` IN ('击败入侵者！ (PvP)','击败入侵者！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '击败入侵者！' WHERE `ID` = 7873 AND `LogTitle` = '击败入侵者！ (PvP)';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7882,'zhCN','狂欢节上衣' FROM `quest_template` WHERE `ID` = 7882 AND `LogTitle` IN ('狂欢节外套','狂欢节上衣')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狂欢节上衣' WHERE `ID` = 7882 AND `LogTitle` = '狂欢节外套';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7908,'zhCN','竞技场大师' FROM `quest_template` WHERE `ID` = 7908 AND `LogTitle` IN ('竞技场高手','竞技场大师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '竞技场大师' WHERE `ID` = 7908 AND `LogTitle` = '竞技场高手';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7930,'zhCN','5张奖券 - 暗月小花' FROM `quest_template` WHERE `ID` = 7930 AND `LogTitle` IN ('5张奖券 - 暗月花束','5张奖券 - 暗月小花')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '5张奖券 - 暗月小花' WHERE `ID` = 7930 AND `LogTitle` = '5张奖券 - 暗月花束';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7936,'zhCN','50张奖券 - 去年的羊肉' FROM `quest_template` WHERE `ID` = 7936 AND `LogTitle` IN ('50张彩票 - 去年的羊肉','50张奖券 - 去年的羊肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '50张奖券 - 去年的羊肉' WHERE `ID` = 7936 AND `LogTitle` = '50张彩票 - 去年的羊肉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7961,'zhCN','狡猾的兔子!' FROM `quest_template` WHERE `ID` = 7961 AND `LogTitle` IN ('淘气兔！','狡猾的兔子!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狡猾的兔子!' WHERE `ID` = 7961 AND `LogTitle` = '淘气兔！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7962,'zhCN','兔皮' FROM `quest_template` WHERE `ID` = 7962 AND `LogTitle` IN ('兔子皮','兔皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '兔皮' WHERE `ID` = 7962 AND `LogTitle` = '兔子皮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8001,'zhCN','战歌先遣骑 ' FROM `quest_template` WHERE `ID` = 8001 AND `LogTitle` IN ('战歌先锋','战歌先遣骑 ')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战歌先遣骑 ' WHERE `ID` = 8001 AND `LogTitle` = '战歌先锋';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8052,'zhCN','祖达萨的全视之眼' FROM `quest_template` WHERE `ID` = 8052 AND `LogTitle` IN ('祖达萨全视之眼','祖达萨的全视之眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '祖达萨的全视之眼' WHERE `ID` = 8052 AND `LogTitle` = '祖达萨全视之眼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8053,'zhCN','权力珍宝:思考者臂甲' FROM `quest_template` WHERE `ID` = 8053 AND `LogTitle` IN ('权力珍宝：思考者护臂','权力珍宝:思考者臂甲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '权力珍宝:思考者臂甲' WHERE `ID` = 8053 AND `LogTitle` = '权力珍宝：思考者护臂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8223,'zhCN','更多发光的蝎血' FROM `quest_template` WHERE `ID` = 8223 AND `LogTitle` IN ('更多发光的蠍血','更多发光的蝎血')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '更多发光的蝎血' WHERE `ID` = 8223 AND `LogTitle` = '更多发光的蠍血';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8274,'zhCN','测试杀戮任务' FROM `quest_template` WHERE `ID` = 8274 AND `LogTitle` IN ('测试猎杀任务','测试杀戮任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '测试杀戮任务' WHERE `ID` = 8274 AND `LogTitle` = '测试猎杀任务';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8290,'zhCN','击败入侵者' FROM `quest_template` WHERE `ID` = 8290 AND `LogTitle` IN ('击败入侵者！ (PvP)','击败入侵者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '击败入侵者' WHERE `ID` = 8290 AND `LogTitle` = '击败入侵者！ (PvP)';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8332,'zhCN','议会公爵' FROM `quest_template` WHERE `ID` = 8332 AND `LogTitle` IN ('议会的公爵','议会公爵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '议会公爵' WHERE `ID` = 8332 AND `LogTitle` = '议会的公爵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8341,'zhCN','议会领主' FROM `quest_template` WHERE `ID` = 8341 AND `LogTitle` IN ('议会的领主','议会领主')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '议会领主' WHERE `ID` = 8341 AND `LogTitle` = '议会的领主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8342,'zhCN','暮光徽记之戒' FROM `quest_template` WHERE `ID` = 8342 AND `LogTitle` IN ('暮光贵族之戒','暮光徽记之戒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暮光徽记之戒' WHERE `ID` = 8342 AND `LogTitle` = '暮光贵族之戒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8368,'zhCN','峡谷之战' FROM `quest_template` WHERE `ID` = 8368 AND `LogTitle` IN ('峡谷中的战斗','峡谷之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷之战' WHERE `ID` = 8368 AND `LogTitle` = '峡谷中的战斗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8372,'zhCN','峡谷之战' FROM `quest_template` WHERE `ID` = 8372 AND `LogTitle` IN ('战歌峡谷之战','峡谷之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷之战' WHERE `ID` = 8372 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8400,'zhCN','峡谷之战' FROM `quest_template` WHERE `ID` = 8400 AND `LogTitle` IN ('战歌峡谷之战','峡谷之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷之战' WHERE `ID` = 8400 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8401,'zhCN','峡谷之战' FROM `quest_template` WHERE `ID` = 8401 AND `LogTitle` IN ('战歌峡谷之战','峡谷之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷之战' WHERE `ID` = 8401 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8404,'zhCN','峡谷之战' FROM `quest_template` WHERE `ID` = 8404 AND `LogTitle` IN ('战歌峡谷之战','峡谷之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷之战' WHERE `ID` = 8404 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8470,'zhCN','木喉熊怪的盟友' FROM `quest_template` WHERE `ID` = 8470 AND `LogTitle` IN ('死木仪祭图腾','木喉熊怪的盟友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '木喉熊怪的盟友' WHERE `ID` = 8470 AND `LogTitle` = '死木仪祭图腾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8530,'zhCN','联盟需要烧焦的核心石!' FROM `quest_template` WHERE `ID` = 8530 AND `LogTitle` IN ('联盟需要熔火之石！','联盟需要烧焦的核心石!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '联盟需要烧焦的核心石!' WHERE `ID` = 8530 AND `LogTitle` = '联盟需要熔火之石！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8531,'zhCN','联盟需要更多烧焦的核心石!' FROM `quest_template` WHERE `ID` = 8531 AND `LogTitle` IN ('联盟需要更多熔火之石！','联盟需要更多烧焦的核心石!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '联盟需要更多烧焦的核心石!' WHERE `ID` = 8531 AND `LogTitle` = '联盟需要更多熔火之石！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8595,'zhCN','人类胜利者' FROM `quest_template` WHERE `ID` = 8595 AND `LogTitle` IN ('凡人中的勇士','人类胜利者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '人类胜利者' WHERE `ID` = 8595 AND `LogTitle` = '凡人中的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8617,'zhCN','部落需要烧焦的核心石!' FROM `quest_template` WHERE `ID` = 8617 AND `LogTitle` IN ('部落需要熔火之石！','部落需要烧焦的核心石!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '部落需要烧焦的核心石!' WHERE `ID` = 8617 AND `LogTitle` = '部落需要熔火之石！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8618,'zhCN','部落需要更多烧焦的核心石!' FROM `quest_template` WHERE `ID` = 8618 AND `LogTitle` IN ('部落需要更多熔火之石！','部落需要更多烧焦的核心石!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '部落需要更多烧焦的核心石!' WHERE `ID` = 8618 AND `LogTitle` = '部落需要更多熔火之石！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8741,'zhCN','勇士回来了' FROM `quest_template` WHERE `ID` = 8741 AND `LogTitle` IN ('冠军的回报','勇士回来了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '勇士回来了' WHERE `ID` = 8741 AND `LogTitle` = '冠军的回报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8742,'zhCN','卡林多的力量' FROM `quest_template` WHERE `ID` = 8742 AND `LogTitle` IN ('卡利姆多的威力','卡林多的力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡林多的力量' WHERE `ID` = 8742 AND `LogTitle` = '卡利姆多的威力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8745,'zhCN','永恒之王的财宝' FROM `quest_template` WHERE `ID` = 8745 AND `LogTitle` IN ('永恒之宝的宝藏','永恒之王的财宝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '永恒之王的财宝' WHERE `ID` = 8745 AND `LogTitle` = '永恒之宝的宝藏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8751,'zhCN','卡林多的保护者' FROM `quest_template` WHERE `ID` = 8751 AND `LogTitle` IN ('卡利姆多的保护者','卡林多的保护者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡林多的保护者' WHERE `ID` = 8751 AND `LogTitle` = '卡利姆多的保护者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8765,'zhCN','远离塑能师之道' FROM `quest_template` WHERE `ID` = 8765 AND `LogTitle` IN ('远离祈求者之路','远离塑能师之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '远离塑能师之道' WHERE `ID` = 8765 AND `LogTitle` = '远离祈求者之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8767,'zhCN','轻轻摇晃过的礼物' FROM `quest_template` WHERE `ID` = 8767 AND `LogTitle` IN ('轻轻摇晃过的礼品','轻轻摇晃过的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '轻轻摇晃过的礼物' WHERE `ID` = 8767 AND `LogTitle` = '轻轻摇晃过的礼品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8775,'zhCN','目标：雷戈喷毒者' FROM `quest_template` WHERE `ID` = 8775 AND `LogTitle` IN ('目标：雷戈喷火者','目标：雷戈喷毒者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '目标：雷戈喷毒者' WHERE `ID` = 8775 AND `LogTitle` = '目标：雷戈喷火者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8802,'zhCN','卡林多的救星' FROM `quest_template` WHERE `ID` = 8802 AND `LogTitle` IN ('卡利姆多的救世主','卡林多的救星')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡林多的救星' WHERE `ID` = 8802 AND `LogTitle` = '卡利姆多的救世主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8869,'zhCN','甜美的平静' FROM `quest_template` WHERE `ID` = 8869 AND `LogTitle` IN ('甜蜜的宁静','甜美的平静')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '甜美的平静' WHERE `ID` = 8869 AND `LogTitle` = '甜蜜的宁静';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8884,'zhCN','鱼头……' FROM `quest_template` WHERE `ID` = 8884 AND `LogTitle` IN ('鱼人……','鱼头……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鱼头……' WHERE `ID` = 8884 AND `LogTitle` = '鱼人……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8885,'zhCN','魔钩的戒指' FROM `quest_template` WHERE `ID` = 8885 AND `LogTitle` IN ('呜啦哇啦的戒指','魔钩的戒指')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '魔钩的戒指' WHERE `ID` = 8885 AND `LogTitle` = '呜啦哇啦的戒指';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8956,'zhCN','安希恩的离别感言' FROM `quest_template` WHERE `ID` = 8956 AND `LogTitle` IN ('告别安泰恩','安希恩的离别感言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '安希恩的离别感言' WHERE `ID` = 8956 AND `LogTitle` = '告别安泰恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8958,'zhCN','安希恩的离别感言' FROM `quest_template` WHERE `ID` = 8958 AND `LogTitle` IN ('告别安泰恩','安希恩的离别感言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '安希恩的离别感言' WHERE `ID` = 8958 AND `LogTitle` = '告别安泰恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8960,'zhCN','不德利的不幸' FROM `quest_template` WHERE `ID` = 8960 AND `LogTitle` IN ('伯德雷的不幸','不德利的不幸')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不德利的不幸' WHERE `ID` = 8960 AND `LogTitle` = '伯德雷的不幸';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8981,'zhCN','送礼物' FROM `quest_template` WHERE `ID` = 8981 AND `LogTitle` IN ('赠送礼品','送礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '送礼物' WHERE `ID` = 8981 AND `LogTitle` = '赠送礼品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9030,'zhCN','安希恩的离别感言' FROM `quest_template` WHERE `ID` = 9030 AND `LogTitle` IN ('告别安泰恩','安希恩的离别感言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '安希恩的离别感言' WHERE `ID` = 9030 AND `LogTitle` = '告别安泰恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9031,'zhCN','安希恩的离别感言' FROM `quest_template` WHERE `ID` = 9031 AND `LogTitle` IN ('告别安泰恩','安希恩的离别感言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '安希恩的离别感言' WHERE `ID` = 9031 AND `LogTitle` = '告别安泰恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9085,'zhCN','死亡暗影' FROM `quest_template` WHERE `ID` = 9085 AND `LogTitle` IN ('末日之影','死亡暗影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡暗影' WHERE `ID` = 9085 AND `LogTitle` = '末日之影';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9155,'zhCN','前往死亡之痕' FROM `quest_template` WHERE `ID` = 9155 AND `LogTitle` IN ('转至死亡之痕','前往死亡之痕')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往死亡之痕' WHERE `ID` = 9155 AND `LogTitle` = '转至死亡之痕';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9168,'zhCN','死亡之域中心' FROM `quest_template` WHERE `ID` = 9168 AND `LogTitle` IN ('戴索姆之心','死亡之域中心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡之域中心' WHERE `ID` = 9168 AND `LogTitle` = '戴索姆之心';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9215,'zhCN','克尔加什的头颅！' FROM `quest_template` WHERE `ID` = 9215 AND `LogTitle` IN ('克尔加什的徽记！','克尔加什的头颅！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '克尔加什的头颅！' WHERE `ID` = 9215 AND `LogTitle` = '克尔加什的徽记！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9216,'zhCN','腐烂之心' FROM `quest_template` WHERE `ID` = 9216 AND `LogTitle` IN ('腐烂精华','腐烂之心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '腐烂之心' WHERE `ID` = 9216 AND `LogTitle` = '腐烂精华';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9217,'zhCN','更多腐烂之心' FROM `quest_template` WHERE `ID` = 9217 AND `LogTitle` IN ('更多腐烂精华','更多腐烂之心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '更多腐烂之心' WHERE `ID` = 9217 AND `LogTitle` = '更多腐烂精华';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9247,'zhCN','保管者的征召' FROM `quest_template` WHERE `ID` = 9247 AND `LogTitle` IN ('圣光的召唤','保管者的征召')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '保管者的征召' WHERE `ID` = 9247 AND `LogTitle` = '圣光的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9257,'zhCN','阿泰丝，守护者之杖' FROM `quest_template` WHERE `ID` = 9257 AND `LogTitle` IN ('埃提耶什，守护者的传说之杖','阿泰丝，守护者之杖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿泰丝，守护者之杖' WHERE `ID` = 9257 AND `LogTitle` = '埃提耶什，守护者的传说之杖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9260,'zhCN','调查暴风城的天谴军团' FROM `quest_template` WHERE `ID` = 9260 AND `LogTitle` IN ('调查暴风城的天灾入侵','调查暴风城的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查暴风城的天谴军团' WHERE `ID` = 9260 AND `LogTitle` = '调查暴风城的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9261,'zhCN','调查铁炉堡的天谴军团' FROM `quest_template` WHERE `ID` = 9261 AND `LogTitle` IN ('调查铁炉堡的天灾入侵','调查铁炉堡的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查铁炉堡的天谴军团' WHERE `ID` = 9261 AND `LogTitle` = '调查铁炉堡的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9262,'zhCN','调查达纳苏斯的天谴军团' FROM `quest_template` WHERE `ID` = 9262 AND `LogTitle` IN ('调查达纳苏斯的天灾入侵','调查达纳苏斯的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查达纳苏斯的天谴军团' WHERE `ID` = 9262 AND `LogTitle` = '调查达纳苏斯的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9263,'zhCN','调查奥格玛的天谴军团' FROM `quest_template` WHERE `ID` = 9263 AND `LogTitle` IN ('调查奥格瑞玛的天灾入侵','调查奥格玛的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查奥格玛的天谴军团' WHERE `ID` = 9263 AND `LogTitle` = '调查奥格瑞玛的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9264,'zhCN','调查雷霆崖的天谴军团' FROM `quest_template` WHERE `ID` = 9264 AND `LogTitle` IN ('调查雷霆崖的天灾入侵','调查雷霆崖的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查雷霆崖的天谴军团' WHERE `ID` = 9264 AND `LogTitle` = '调查雷霆崖的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9265,'zhCN','调查幽暗城的天谴军团' FROM `quest_template` WHERE `ID` = 9265 AND `LogTitle` IN ('调查幽暗城的天灾入侵','调查幽暗城的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查幽暗城的天谴军团' WHERE `ID` = 9265 AND `LogTitle` = '调查幽暗城的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9269,'zhCN','阿泰丝，守护者之杖' FROM `quest_template` WHERE `ID` = 9269 AND `LogTitle` IN ('埃提耶什，守护者的传说之杖','阿泰丝，守护者之杖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿泰丝，守护者之杖' WHERE `ID` = 9269 AND `LogTitle` = '埃提耶什，守护者的传说之杖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9292,'zhCN','破碎的亡域水晶' FROM `quest_template` WHERE `ID` = 9292 AND `LogTitle` IN ('破碎的死灵水晶','破碎的亡域水晶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破碎的亡域水晶' WHERE `ID` = 9292 AND `LogTitle` = '破碎的死灵水晶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9295,'zhCN','来自前线的信件' FROM `quest_template` WHERE `ID` = 9295 AND `LogTitle` IN ('被撕碎的信','来自前线的信件')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来自前线的信件' WHERE `ID` = 9295 AND `LogTitle` = '被撕碎的信';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9299,'zhCN','前线的便笺' FROM `quest_template` WHERE `ID` = 9299 AND `LogTitle` IN ('前线的便条','前线的便笺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前线的便笺' WHERE `ID` = 9299 AND `LogTitle` = '前线的便条';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9300,'zhCN','前线的书页' FROM `quest_template` WHERE `ID` = 9300 AND `LogTitle` IN ('破旧的信','前线的书页')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前线的书页' WHERE `ID` = 9300 AND `LogTitle` = '破旧的信';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9301,'zhCN','前线的信封' FROM `quest_template` WHERE `ID` = 9301 AND `LogTitle` IN ('浸血的信封','前线的信封')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前线的信封' WHERE `ID` = 9301 AND `LogTitle` = '浸血的信封';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9302,'zhCN','前线的公文' FROM `quest_template` WHERE `ID` = 9302 AND `LogTitle` IN ('被弄皱的信','前线的公文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前线的公文' WHERE `ID` = 9302 AND `LogTitle` = '被弄皱的信';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9310,'zhCN','黯淡的亡域水晶' FROM `quest_template` WHERE `ID` = 9310 AND `LogTitle` IN ('暗淡的死灵水晶','黯淡的亡域水晶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黯淡的亡域水晶' WHERE `ID` = 9310 AND `LogTitle` = '暗淡的死灵水晶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9313,'zhCN','前往碧蓝岗哨' FROM `quest_template` WHERE `ID` = 9313 AND `LogTitle` IN ('转至碧蓝岗哨','前往碧蓝岗哨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往碧蓝岗哨' WHERE `ID` = 9313 AND `LogTitle` = '转至碧蓝岗哨';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9318,'zhCN','受祝福的巫师之油' FROM `quest_template` WHERE `ID` = 9318 AND `LogTitle` IN ('神圣巫师之油','受祝福的巫师之油')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '受祝福的巫师之油' WHERE `ID` = 9318 AND `LogTitle` = '神圣巫师之油';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9321,'zhCN','超强效治疗药水' FROM `quest_template` WHERE `ID` = 9321 AND `LogTitle` IN ('超级治疗药水','超强效治疗药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '超强效治疗药水' WHERE `ID` = 9321 AND `LogTitle` = '超级治疗药水';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9322,'zhCN','卡林多的野火' FROM `quest_template` WHERE `ID` = 9322 AND `LogTitle` IN ('卡利姆多的野火','卡林多的野火')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡林多的野火' WHERE `ID` = 9322 AND `LogTitle` = '卡利姆多的野火';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9335,'zhCN','圣化磨刀石' FROM `quest_template` WHERE `ID` = 9335 AND `LogTitle` IN ('神圣磨刀石','圣化磨刀石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣化磨刀石' WHERE `ID` = 9335 AND `LogTitle` = '神圣磨刀石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9337,'zhCN','超强效法力药水' FROM `quest_template` WHERE `ID` = 9337 AND `LogTitle` IN ('超级法力药水','超强效法力药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '超强效法力药水' WHERE `ID` = 9337 AND `LogTitle` = '超级法力药水';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9341,'zhCN','银色黎明外袍' FROM `quest_template` WHERE `ID` = 9341 AND `LogTitle` IN ('银色黎明战袍','银色黎明外袍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '银色黎明外袍' WHERE `ID` = 9341 AND `LogTitle` = '银色黎明战袍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9379,'zhCN','强化恶魔猎犬' FROM `quest_template` WHERE `ID` = 9379 AND `LogTitle` IN ('地狱猎犬的补品','强化恶魔猎犬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '强化恶魔猎犬' WHERE `ID` = 9379 AND `LogTitle` = '地狱猎犬的补品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9388,'zhCN','卡林多的火焰' FROM `quest_template` WHERE `ID` = 9388 AND `LogTitle` IN ('卡利姆多的火焰','卡林多的火焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡林多的火焰' WHERE `ID` = 9388 AND `LogTitle` = '卡利姆多的火焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9425,'zhCN','前往塔伦米尔' FROM `quest_template` WHERE `ID` = 9425 AND `LogTitle` IN ('转至塔伦米尔','前往塔伦米尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往塔伦米尔' WHERE `ID` = 9425 AND `LogTitle` = '转至塔伦米尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9426,'zhCN','阿茍纳之池' FROM `quest_template` WHERE `ID` = 9426 AND `LogTitle` IN ('阿苟纳之池','阿茍纳之池')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿茍纳之池' WHERE `ID` = 9426 AND `LogTitle` = '阿苟纳之池';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9428,'zhCN','前往碎木岗哨' FROM `quest_template` WHERE `ID` = 9428 AND `LogTitle` IN ('转至碎木岗哨','前往碎木岗哨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往碎木岗哨' WHERE `ID` = 9428 AND `LogTitle` = '转至碎木岗哨';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9429,'zhCN','前往夜色镇' FROM `quest_template` WHERE `ID` = 9429 AND `LogTitle` IN ('转至夜色镇','前往夜色镇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往夜色镇' WHERE `ID` = 9429 AND `LogTitle` = '转至夜色镇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9432,'zhCN','前往阿斯特兰纳' FROM `quest_template` WHERE `ID` = 9432 AND `LogTitle` IN ('转至阿斯特兰纳','前往阿斯特兰纳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往阿斯特兰纳' WHERE `ID` = 9432 AND `LogTitle` = '转至阿斯特兰纳';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9497,'zhCN','魔狱部落的徽章' FROM `quest_template` WHERE `ID` = 9497 AND `LogTitle` IN ('邪部落的象征','魔狱部落的徽章')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '魔狱部落的徽章' WHERE `ID` = 9497 AND `LogTitle` = '邪部落的象征';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9500,'zhCN','水的召唤' FROM `quest_template` WHERE `ID` = 9500 AND `LogTitle` IN ('水之召唤','水的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '水的召唤' WHERE `ID` = 9500 AND `LogTitle` = '水之召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9532,'zhCN','找到卡特斯·暗叶' FROM `quest_template` WHERE `ID` = 9532 AND `LogTitle` IN ('找到克尔图斯·暗叶','找到卡特斯·暗叶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '找到卡特斯·暗叶' WHERE `ID` = 9532 AND `LogTitle` = '找到克尔图斯·暗叶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9547,'zhCN','风的召唤' FROM `quest_template` WHERE `ID` = 9547 AND `LogTitle` IN ('空气的召唤','风的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风的召唤' WHERE `ID` = 9547 AND `LogTitle` = '空气的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9551,'zhCN','风的召唤' FROM `quest_template` WHERE `ID` = 9551 AND `LogTitle` IN ('空气的召唤','风的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风的召唤' WHERE `ID` = 9551 AND `LogTitle` = '空气的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9556,'zhCN','给胜利者……' FROM `quest_template` WHERE `ID` = 9556 AND `LogTitle` IN ('胜者为王','给胜利者……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给胜利者……' WHERE `ID` = 9556 AND `LogTitle` = '胜者为王';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9601,'zhCN','前往亡灵壁垒' FROM `quest_template` WHERE `ID` = 9601 AND `LogTitle` IN ('转至亡灵壁垒','前往亡灵壁垒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往亡灵壁垒' WHERE `ID` = 9601 AND `LogTitle` = '转至亡灵壁垒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9612,'zhCN','衷心的感谢!' FROM `quest_template` WHERE `ID` = 9612 AND `LogTitle` IN ('非常感谢！','衷心的感谢!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '衷心的感谢!' WHERE `ID` = 9612 AND `LogTitle` = '非常感谢！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9633,'zhCN','前往奥伯丁' FROM `quest_template` WHERE `ID` = 9633 AND `LogTitle` IN ('转至奥伯丁','前往奥伯丁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往奥伯丁' WHERE `ID` = 9633 AND `LogTitle` = '转至奥伯丁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9677,'zhCN','骑士领导者·伯洛德瓦勒的召唤' FROM `quest_template` WHERE `ID` = 9677 AND `LogTitle` IN ('骑士领主布拉德瓦罗的召唤','骑士领导者·伯洛德瓦勒的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '骑士领导者·伯洛德瓦勒的召唤' WHERE `ID` = 9677 AND `LogTitle` = '骑士领主布拉德瓦罗的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9721,'zhCN','女公爵·莉雅淳的召唤' FROM `quest_template` WHERE `ID` = 9721 AND `LogTitle` IN ('索拉纳大人的召唤','女公爵·莉雅淳的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '女公爵·莉雅淳的召唤' WHERE `ID` = 9721 AND `LogTitle` = '索拉纳大人的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9723,'zhCN','承诺的手势' FROM `quest_template` WHERE `ID` = 9723 AND `LogTitle` IN ('血骑士的义务','承诺的手势')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '承诺的手势' WHERE `ID` = 9723 AND `LogTitle` = '血骑士的义务';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9725,'zhCN','展现忠诚' FROM `quest_template` WHERE `ID` = 9725 AND `LogTitle` IN ('忠诚的表现','展现忠诚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '展现忠诚' WHERE `ID` = 9725 AND `LogTitle` = '忠诚的表现';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9735,'zhCN','圣光真正的主人' FROM `quest_template` WHERE `ID` = 9735 AND `LogTitle` IN ('圣光的主人','圣光真正的主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣光真正的主人' WHERE `ID` = 9735 AND `LogTitle` = '圣光的主人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9736,'zhCN','圣光真正的主人' FROM `quest_template` WHERE `ID` = 9736 AND `LogTitle` IN ('圣光的主人','圣光真正的主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣光真正的主人' WHERE `ID` = 9736 AND `LogTitle` = '圣光的主人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9737,'zhCN','圣光真正的主人' FROM `quest_template` WHERE `ID` = 9737 AND `LogTitle` IN ('圣光的主人','圣光真正的主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣光真正的主人' WHERE `ID` = 9737 AND `LogTitle` = '圣光的主人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9927,'zhCN','残忍的狡猾' FROM `quest_template` WHERE `ID` = 9927 AND `LogTitle` IN ('无情的计谋','残忍的狡猾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '残忍的狡猾' WHERE `ID` = 9927 AND `LogTitle` = '无情的计谋';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9928,'zhCN','欺骗的军备' FROM `quest_template` WHERE `ID` = 9928 AND `LogTitle` IN ('欺诈所需的军备','欺骗的军备')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '欺骗的军备' WHERE `ID` = 9928 AND `LogTitle` = '欺诈所需的军备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9960,'zhCN','塞纳里奥灌木林发生了什么事?' FROM `quest_template` WHERE `ID` = 9960 AND `LogTitle` IN ('塞纳里奥树林出事了？','塞纳里奥灌木林发生了什么事?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '塞纳里奥灌木林发生了什么事?' WHERE `ID` = 9960 AND `LogTitle` = '塞纳里奥树林出事了？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9984,'zhCN','隐秘城市的主人' FROM `quest_template` WHERE `ID` = 9984 AND `LogTitle` IN ('隐秘之城','隐秘城市的主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '隐秘城市的主人' WHERE `ID` = 9984 AND `LogTitle` = '隐秘之城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9985,'zhCN','隐秘城市的主人' FROM `quest_template` WHERE `ID` = 9985 AND `LogTitle` IN ('隐秘之城','隐秘城市的主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '隐秘城市的主人' WHERE `ID` = 9985 AND `LogTitle` = '隐秘之城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9988,'zhCN','花花公子的知音' FROM `quest_template` WHERE `ID` = 9988 AND `LogTitle` IN ('公子哥的好朋友','花花公子的知音')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '花花公子的知音' WHERE `ID` = 9988 AND `LogTitle` = '公子哥的好朋友';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9989,'zhCN','不同的灵魂' FROM `quest_template` WHERE `ID` = 9989 AND `LogTitle` IN ('异类的灵魂','不同的灵魂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不同的灵魂' WHERE `ID` = 9989 AND `LogTitle` = '异类的灵魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10014,'zhCN','火翼岗哨计划' FROM `quest_template` WHERE `ID` = 10014 AND `LogTitle` IN ('火翼岗哨的项目','火翼岗哨计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '火翼岗哨计划' WHERE `ID` = 10014 AND `LogTitle` = '火翼岗哨的项目';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10015,'zhCN','火翼岗哨计划' FROM `quest_template` WHERE `ID` = 10015 AND `LogTitle` IN ('火翼岗哨的项目','火翼岗哨计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '火翼岗哨计划' WHERE `ID` = 10015 AND `LogTitle` = '火翼岗哨的项目';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10022,'zhCN','狡猾的铁颚' FROM `quest_template` WHERE `ID` = 10022 AND `LogTitle` IN ('狡猾的铁腭','狡猾的铁颚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狡猾的铁颚' WHERE `ID` = 10022 AND `LogTitle` = '狡猾的铁腭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10023,'zhCN','狼王铁颚' FROM `quest_template` WHERE `ID` = 10023 AND `LogTitle` IN ('狼王铁腭','狼王铁颚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狼王铁颚' WHERE `ID` = 10023 AND `LogTitle` = '狼王铁腭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10032,'zhCN','从杜瑞来的古器' FROM `quest_template` WHERE `ID` = 10032 AND `LogTitle` IN ('图雷姆的神器','从杜瑞来的古器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从杜瑞来的古器' WHERE `ID` = 10032 AND `LogTitle` = '图雷姆的神器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10048,'zhCN','一把魔法粉尘' FROM `quest_template` WHERE `ID` = 10048 AND `LogTitle` IN ('魔法粉尘','一把魔法粉尘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一把魔法粉尘' WHERE `ID` = 10048 AND `LogTitle` = '魔法粉尘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10049,'zhCN','一把魔法粉尘' FROM `quest_template` WHERE `ID` = 10049 AND `LogTitle` IN ('魔法粉尘','一把魔法粉尘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一把魔法粉尘' WHERE `ID` = 10049 AND `LogTitle` = '魔法粉尘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10053,'zhCN','解决萨斯葛尔' FROM `quest_template` WHERE `ID` = 10053 AND `LogTitle` IN ('进攻塞斯高','解决萨斯葛尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解决萨斯葛尔' WHERE `ID` = 10053 AND `LogTitle` = '进攻塞斯高';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10056,'zhCN','血之谷补给品' FROM `quest_template` WHERE `ID` = 10056 AND `LogTitle` IN ('血环补给品','血之谷补给品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血之谷补给品' WHERE `ID` = 10056 AND `LogTitle` = '血环补给品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10059,'zhCN','解决萨斯葛尔' FROM `quest_template` WHERE `ID` = 10059 AND `LogTitle` IN ('塞斯高的首领','解决萨斯葛尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解决萨斯葛尔' WHERE `ID` = 10059 AND `LogTitle` = '塞斯高的首领';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10062,'zhCN','与领导者同在' FROM `quest_template` WHERE `ID` = 10062 AND `LogTitle` IN ('寻找领袖','与领导者同在')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与领导者同在' WHERE `ID` = 10062 AND `LogTitle` = '寻找领袖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10122,'zhCN','堡垒的联系' FROM `quest_template` WHERE `ID` = 10122 AND `LogTitle` IN ('堡垒的外围','堡垒的联系')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '堡垒的联系' WHERE `ID` = 10122 AND `LogTitle` = '堡垒的外围';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10126,'zhCN','战王奈克罗格的命令' FROM `quest_template` WHERE `ID` = 10126 AND `LogTitle` IN ('指挥官奈克罗格的命令','战王奈克罗格的命令')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战王奈克罗格的命令' WHERE `ID` = 10126 AND `LogTitle` = '指挥官奈克罗格的命令';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10128,'zhCN','抢救士兵艾玛伦' FROM `quest_template` WHERE `ID` = 10128 AND `LogTitle` IN ('拯救大兵伊玛里恩','抢救士兵艾玛伦')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抢救士兵艾玛伦' WHERE `ID` = 10128 AND `LogTitle` = '拯救大兵伊玛里恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10131,'zhCN','脱逃计划' FROM `quest_template` WHERE `ID` = 10131 AND `LogTitle` IN ('逃脱计划','脱逃计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '脱逃计划' WHERE `ID` = 10131 AND `LogTitle` = '逃脱计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10150,'zhCN','堡垒的联系' FROM `quest_template` WHERE `ID` = 10150 AND `LogTitle` IN ('堡垒的外围','堡垒的联系')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '堡垒的联系' WHERE `ID` = 10150 AND `LogTitle` = '堡垒的外围';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10151,'zhCN','战王奈克罗格的命令' FROM `quest_template` WHERE `ID` = 10151 AND `LogTitle` IN ('指挥官奈克罗格的命令','战王奈克罗格的命令')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战王奈克罗格的命令' WHERE `ID` = 10151 AND `LogTitle` = '指挥官奈克罗格的命令';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10153,'zhCN','拯救斥候马克哈' FROM `quest_template` WHERE `ID` = 10153 AND `LogTitle` IN ('拯救斥候玛克哈','拯救斥候马克哈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拯救斥候马克哈' WHERE `ID` = 10153 AND `LogTitle` = '拯救斥候玛克哈';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10154,'zhCN','脱逃计划' FROM `quest_template` WHERE `ID` = 10154 AND `LogTitle` IN ('逃脱计划','脱逃计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '脱逃计划' WHERE `ID` = 10154 AND `LogTitle` = '逃脱计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10158,'zhCN','血之谷补给品' FROM `quest_template` WHERE `ID` = 10158 AND `LogTitle` IN ('血环补给品','血之谷补给品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血之谷补给品' WHERE `ID` = 10158 AND `LogTitle` = '血环补给品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10196,'zhCN','更多的阿拉卡羽毛' FROM `quest_template` WHERE `ID` = 10196 AND `LogTitle` IN ('更多鸦人羽毛','更多的阿拉卡羽毛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '更多的阿拉卡羽毛' WHERE `ID` = 10196 AND `LogTitle` = '更多鸦人羽毛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10219,'zhCN','溜狗' FROM `quest_template` WHERE `ID` = 10219 AND `LogTitle` IN ('遛狗','溜狗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '溜狗' WHERE `ID` = 10219 AND `LogTitle` = '遛狗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10279,'zhCN','前往主人的巢穴' FROM `quest_template` WHERE `ID` = 10279 AND `LogTitle` IN ('主宰之巢','前往主人的巢穴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往主人的巢穴' WHERE `ID` = 10279 AND `LogTitle` = '主宰之巢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10282,'zhCN','旧时的希尔斯布莱德' FROM `quest_template` WHERE `ID` = 10282 AND `LogTitle` IN ('往日的希尔斯布莱德','旧时的希尔斯布莱德')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '旧时的希尔斯布莱德' WHERE `ID` = 10282 AND `LogTitle` = '往日的希尔斯布莱德';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10292,'zhCN','更多的能源!' FROM `quest_template` WHERE `ID` = 10292 AND `LogTitle` IN ('更多能量！','更多的能源!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '更多的能源!' WHERE `ID` = 10292 AND `LogTitle` = '更多能量！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10364,'zhCN','希德摩斯' FROM `quest_template` WHERE `ID` = 10364 AND `LogTitle` IN ('凯德莫斯','希德摩斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '希德摩斯' WHERE `ID` = 10364 AND `LogTitle` = '凯德莫斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10372,'zhCN','谨慎的要求' FROM `quest_template` WHERE `ID` = 10372 AND `LogTitle` IN ('谨慎的询问','谨慎的要求')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '谨慎的要求' WHERE `ID` = 10372 AND `LogTitle` = '谨慎的询问';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10375,'zhCN','黑曜石战争串珠' FROM `quest_template` WHERE `ID` = 10375 AND `LogTitle` IN ('黑曜石作战念珠','黑曜石战争串珠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑曜石战争串珠' WHERE `ID` = 10375 AND `LogTitle` = '黑曜石作战念珠';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10376,'zhCN','希望的象征' FROM `quest_template` WHERE `ID` = 10376 AND `LogTitle` IN ('希望符记','希望的象征')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '希望的象征' WHERE `ID` = 10376 AND `LogTitle` = '希望符记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10378,'zhCN','魔法专注' FROM `quest_template` WHERE `ID` = 10378 AND `LogTitle` IN ('吞噬魔法','魔法专注')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '魔法专注' WHERE `ID` = 10378 AND `LogTitle` = '吞噬魔法';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10386,'zhCN','恶魔劫夺者杀手' FROM `quest_template` WHERE `ID` = 10386 AND `LogTitle` IN ('魔能机甲的摧毁者','恶魔劫夺者杀手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恶魔劫夺者杀手' WHERE `ID` = 10386 AND `LogTitle` = '魔能机甲的摧毁者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10389,'zhCN','苦痛的黑暗' FROM `quest_template` WHERE `ID` = 10389 AND `LogTitle` IN ('痛苦与黑暗','苦痛的黑暗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '苦痛的黑暗' WHERE `ID` = 10389 AND `LogTitle` = '痛苦与黑暗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10414,'zhCN','单一的火翼徽章' FROM `quest_template` WHERE `ID` = 10414 AND `LogTitle` IN ('单枚火翼徽记','单一的火翼徽章')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '单一的火翼徽章' WHERE `ID` = 10414 AND `LogTitle` = '单枚火翼徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10459,'zhCN','得到塞纳里奥远征队的尊敬' FROM `quest_template` WHERE `ID` = 10459 AND `LogTitle` IN ('塞纳里奥远征队的崇敬','得到塞纳里奥远征队的尊敬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '得到塞纳里奥远征队的尊敬' WHERE `ID` = 10459 AND `LogTitle` = '塞纳里奥远征队的崇敬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10460,'zhCN','防卫者的誓言' FROM `quest_template` WHERE `ID` = 10460 AND `LogTitle` IN ('防御者的契约','防卫者的誓言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '防卫者的誓言' WHERE `ID` = 10460 AND `LogTitle` = '防御者的契约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10461,'zhCN','治疗师的誓言' FROM `quest_template` WHERE `ID` = 10461 AND `LogTitle` IN ('治愈者的契约','治疗师的誓言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '治疗师的誓言' WHERE `ID` = 10461 AND `LogTitle` = '治愈者的契约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10465,'zhCN','治疗师的誓约' FROM `quest_template` WHERE `ID` = 10465 AND `LogTitle` IN ('治愈者的誓约','治疗师的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '治疗师的誓约' WHERE `ID` = 10465 AND `LogTitle` = '治愈者的誓约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10467,'zhCN','防卫者的誓约' FROM `quest_template` WHERE `ID` = 10467 AND `LogTitle` IN ('防御者的誓约','防卫者的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '防卫者的誓约' WHERE `ID` = 10467 AND `LogTitle` = '防御者的誓约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10469,'zhCN','治疗者的誓约' FROM `quest_template` WHERE `ID` = 10469 AND `LogTitle` IN ('治愈者的誓言','治疗者的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '治疗者的誓约' WHERE `ID` = 10469 AND `LogTitle` = '治愈者的誓言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10471,'zhCN','防卫者的誓约' FROM `quest_template` WHERE `ID` = 10471 AND `LogTitle` IN ('防御者的誓言','防卫者的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '防卫者的誓约' WHERE `ID` = 10471 AND `LogTitle` = '防御者的誓言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10472,'zhCN','法师的盟约' FROM `quest_template` WHERE `ID` = 10472 AND `LogTitle` IN ('先知的盟约','法师的盟约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '法师的盟约' WHERE `ID` = 10472 AND `LogTitle` = '先知的盟约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10473,'zhCN','治疗者的盟约' FROM `quest_template` WHERE `ID` = 10473 AND `LogTitle` IN ('治愈者的盟约','治疗者的盟约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '治疗者的盟约' WHERE `ID` = 10473 AND `LogTitle` = '治愈者的盟约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10475,'zhCN','防卫者的盟约' FROM `quest_template` WHERE `ID` = 10475 AND `LogTitle` IN ('防御者的盟约','防卫者的盟约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '防卫者的盟约' WHERE `ID` = 10475 AND `LogTitle` = '防御者的盟约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10491,'zhCN','空气召唤' FROM `quest_template` WHERE `ID` = 10491 AND `LogTitle` IN ('空气的召唤','空气召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '空气召唤' WHERE `ID` = 10491 AND `LogTitle` = '空气的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10492,'zhCN','诚挚的建议' FROM `quest_template` WHERE `ID` = 10492 AND `LogTitle` IN ('热心的建议','诚挚的建议')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诚挚的建议' WHERE `ID` = 10492 AND `LogTitle` = '热心的建议';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10493,'zhCN','诚挚的建议' FROM `quest_template` WHERE `ID` = 10493 AND `LogTitle` IN ('热心的建议','诚挚的建议')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诚挚的建议' WHERE `ID` = 10493 AND `LogTitle` = '热心的建议';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10496,'zhCN','安希恩的离别感言' FROM `quest_template` WHERE `ID` = 10496 AND `LogTitle` IN ('告别安泰恩','安希恩的离别感言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '安希恩的离别感言' WHERE `ID` = 10496 AND `LogTitle` = '告别安泰恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10497,'zhCN','安希恩的离别感言' FROM `quest_template` WHERE `ID` = 10497 AND `LogTitle` IN ('告别安泰恩','安希恩的离别感言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '安希恩的离别感言' WHERE `ID` = 10497 AND `LogTitle` = '告别安泰恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10561,'zhCN','时光守望者的崇敬' FROM `quest_template` WHERE `ID` = 10561 AND `LogTitle` IN ('时光守护者：崇敬','时光守望者的崇敬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '时光守望者的崇敬' WHERE `ID` = 10561 AND `LogTitle` = '时光守护者：崇敬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10563,'zhCN','前往军团要塞' FROM `quest_template` WHERE `ID` = 10563 AND `LogTitle` IN ('转至军团要塞','前往军团要塞')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往军团要塞' WHERE `ID` = 10563 AND `LogTitle` = '转至军团要塞';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10593,'zhCN','古老的祸害' FROM `quest_template` WHERE `ID` = 10593 AND `LogTitle` IN ('远古的邪恶','古老的祸害')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '古老的祸害' WHERE `ID` = 10593 AND `LogTitle` = '远古的邪恶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10596,'zhCN','前往军团要塞' FROM `quest_template` WHERE `ID` = 10596 AND `LogTitle` IN ('转至军团要塞','前往军团要塞')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往军团要塞' WHERE `ID` = 10596 AND `LogTitle` = '转至军团要塞';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10619,'zhCN','灰舌部族' FROM `quest_template` WHERE `ID` = 10619 AND `LogTitle` IN ('灰舌氏族','灰舌部族')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '灰舌部族' WHERE `ID` = 10619 AND `LogTitle` = '灰舌氏族';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10752,'zhCN','前往灰谷' FROM `quest_template` WHERE `ID` = 10752 AND `LogTitle` IN ('转至灰谷','前往灰谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往灰谷' WHERE `ID` = 10752 AND `LogTitle` = '转至灰谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10789,'zhCN','返回凯伦丁·哈加尔那里' FROM `quest_template` WHERE `ID` = 10789 AND `LogTitle` IN ('返回凯伦丁·哈加尔身边','返回凯伦丁·哈加尔那里')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '返回凯伦丁·哈加尔那里' WHERE `ID` = 10789 AND `LogTitle` = '返回凯伦丁·哈加尔身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10790,'zhCN','返回甘卢尔·血眼那里' FROM `quest_template` WHERE `ID` = 10790 AND `LogTitle` IN ('返回甘鲁尔·血眼身边','返回甘卢尔·血眼那里')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '返回甘卢尔·血眼那里' WHERE `ID` = 10790 AND `LogTitle` = '返回甘鲁尔·血眼身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10829,'zhCN','树老长者必须知道' FROM `quest_template` WHERE `ID` = 10829 AND `LogTitle` IN ('通知特维布尔','树老长者必须知道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '树老长者必须知道' WHERE `ID` = 10829 AND `LogTitle` = '通知特维布尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10831,'zhCN','成为一名月布裁缝师' FROM `quest_template` WHERE `ID` = 10831 AND `LogTitle` IN ('成为月布裁缝','成为一名月布裁缝师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '成为一名月布裁缝师' WHERE `ID` = 10831 AND `LogTitle` = '成为月布裁缝';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10892,'zhCN','帝国的金属盔甲' FROM `quest_template` WHERE `ID` = 10892 AND `LogTitle` IN ('君王板甲','帝国的金属盔甲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '帝国的金属盔甲' WHERE `ID` = 10892 AND `LogTitle` = '君王板甲';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10925,'zhCN','邪恶逼近' FROM `quest_template` WHERE `ID` = 10925 AND `LogTitle` IN ('邪恶将至','邪恶逼近')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '邪恶逼近' WHERE `ID` = 10925 AND `LogTitle` = '邪恶将至';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10931,'zhCN','回到艾克索达' FROM `quest_template` WHERE `ID` = 10931 AND `LogTitle` IN ('回到埃索达','回到艾克索达')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回到艾克索达' WHERE `ID` = 10931 AND `LogTitle` = '回到埃索达';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10935,'zhCN','乔渥上校的驱邪仪式' FROM `quest_template` WHERE `ID` = 10935 AND `LogTitle` IN ('尤勒斯的驱魔仪式','乔渥上校的驱邪仪式')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乔渥上校的驱邪仪式' WHERE `ID` = 10935 AND `LogTitle` = '尤勒斯的驱魔仪式';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10941,'zhCN','暗月失心套卡' FROM `quest_template` WHERE `ID` = 10941 AND `LogTitle` IN ('暗月愚人套牌','暗月失心套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗月失心套卡' WHERE `ID` = 10941 AND `LogTitle` = '暗月愚人套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10960,'zhCN','等我长大……' FROM `quest_template` WHERE `ID` = 10960 AND `LogTitle` IN ('等我长大了……','等我长大……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '等我长大……' WHERE `ID` = 10960 AND `LogTitle` = '等我长大了……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10962,'zhCN','前往洞穴的时刻' FROM `quest_template` WHERE `ID` = 10962 AND `LogTitle` IN ('参观时光之穴','前往洞穴的时刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往洞穴的时刻' WHERE `ID` = 10962 AND `LogTitle` = '参观时光之穴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10963,'zhCN','前往洞穴的时刻' FROM `quest_template` WHERE `ID` = 10963 AND `LogTitle` IN ('参观时光之穴','前往洞穴的时刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往洞穴的时刻' WHERE `ID` = 10963 AND `LogTitle` = '参观时光之穴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10968,'zhCN','拜访先知' FROM `quest_template` WHERE `ID` = 10968 AND `LogTitle` IN ('拜访预言者','拜访先知')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拜访先知' WHERE `ID` = 10968 AND `LogTitle` = '拜访预言者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10980,'zhCN','乌鸦圣典' FROM `quest_template` WHERE `ID` = 10980 AND `LogTitle` IN ('乌鸦之书','乌鸦圣典')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乌鸦圣典' WHERE `ID` = 10980 AND `LogTitle` = '乌鸦之书';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10982,'zhCN','哈拉玛德之眼' FROM `quest_template` WHERE `ID` = 10982 AND `LogTitle` IN ('哈拉迈德之眼','哈拉玛德之眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '哈拉玛德之眼' WHERE `ID` = 10982 AND `LogTitle` = '哈拉迈德之眼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10989,'zhCN','干瘪的莫格多克' FROM `quest_template` WHERE `ID` = 10989 AND `LogTitle` IN ('枯瘦的莫戈多格','干瘪的莫格多克')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '干瘪的莫格多克' WHERE `ID` = 10989 AND `LogTitle` = '枯瘦的莫戈多格';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10993,'zhCN','回到塞纳里奥避难所' FROM `quest_template` WHERE `ID` = 10993 AND `LogTitle` IN ('返回塞纳里奥庇护所','回到塞纳里奥避难所')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回到塞纳里奥避难所' WHERE `ID` = 10993 AND `LogTitle` = '返回塞纳里奥庇护所';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10998,'zhCN','抢夺魔典' FROM `quest_template` WHERE `ID` = 10998 AND `LogTitle` IN ('维姆高尔的魔典','抢夺魔典')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抢夺魔典' WHERE `ID` = 10998 AND `LogTitle` = '维姆高尔的魔典';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10999,'zhCN','见一个杀一个' FROM `quest_template` WHERE `ID` = 10999 AND `LogTitle` IN ('一下一个','见一个杀一个')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '见一个杀一个' WHERE `ID` = 10999 AND `LogTitle` = '一下一个';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11011,'zhCN','永久的警戒' FROM `quest_template` WHERE `ID` = 11011 AND `LogTitle` IN ('永恒的警惕','永久的警戒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '永久的警戒' WHERE `ID` = 11011 AND `LogTitle` = '永恒的警惕';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11019,'zhCN','你在里面的朋友' FROM `quest_template` WHERE `ID` = 11019 AND `LogTitle` IN ('你的伙伴','你在里面的朋友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你在里面的朋友' WHERE `ID` = 11019 AND `LogTitle` = '你的伙伴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11027,'zhCN','你带来暗色符文了吗?' FROM `quest_template` WHERE `ID` = 11027 AND `LogTitle` IN ('你有黑暗符印吗？','你带来暗色符文了吗?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你带来暗色符文了吗?' WHERE `ID` = 11027 AND `LogTitle` = '你有黑暗符印吗？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11032,'zhCN','不再是保卫者' FROM `quest_template` WHERE `ID` = 11032 AND `LogTitle` IN ('远离保卫者之路','不再是保卫者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不再是保卫者' WHERE `ID` = 11032 AND `LogTitle` = '远离保卫者之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11033,'zhCN','不再是刺客' FROM `quest_template` WHERE `ID` = 11033 AND `LogTitle` IN ('远离刺客之路','不再是刺客')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不再是刺客' WHERE `ID` = 11033 AND `LogTitle` = '远离刺客之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11050,'zhCN','接受所有的蛋' FROM `quest_template` WHERE `ID` = 11050 AND `LogTitle` IN ('所有的龙卵','接受所有的蛋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '接受所有的蛋' WHERE `ID` = 11050 AND `LogTitle` = '所有的龙卵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11060,'zhCN','晶铸暗色符文' FROM `quest_template` WHERE `ID` = 11060 AND `LogTitle` IN ('晶铸黑暗符印','晶铸暗色符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '晶铸暗色符文' WHERE `ID` = 11060 AND `LogTitle` = '晶铸黑暗符印';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11104,'zhCN','不再是治疗师' FROM `quest_template` WHERE `ID` = 11104 AND `LogTitle` IN ('远离治愈者之路','不再是治疗师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不再是治疗师' WHERE `ID` = 11104 AND `LogTitle` = '远离治愈者之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11105,'zhCN','不再是勇士' FROM `quest_template` WHERE `ID` = 11105 AND `LogTitle` IN ('远离勇士之路','不再是勇士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不再是勇士' WHERE `ID` = 11105 AND `LogTitle` = '远离勇士之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11106,'zhCN','不再是防卫者' FROM `quest_template` WHERE `ID` = 11106 AND `LogTitle` IN ('远离防御者之路','不再是防卫者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不再是防卫者' WHERE `ID` = 11106 AND `LogTitle` = '远离防御者之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11117,'zhCN','抓住鹿角飞天兔！' FROM `quest_template` WHERE `ID` = 11117 AND `LogTitle` IN ('抓住鹿角小飞兔！','抓住鹿角飞天兔！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抓住鹿角飞天兔！' WHERE `ID` = 11117 AND `LogTitle` = '抓住鹿角小飞兔！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11118,'zhCN','粉红伊莱克游行' FROM `quest_template` WHERE `ID` = 11118 AND `LogTitle` IN ('粉色的雷象','粉红伊莱克游行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '粉红伊莱克游行' WHERE `ID` = 11118 AND `LogTitle` = '粉色的雷象';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11120,'zhCN','粉红伊莱克游行' FROM `quest_template` WHERE `ID` = 11120 AND `LogTitle` IN ('粉色的雷象','粉红伊莱克游行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '粉红伊莱克游行' WHERE `ID` = 11120 AND `LogTitle` = '粉色的雷象';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11153,'zhCN','突破封锁线' FROM `quest_template` WHERE `ID` = 11153 AND `LogTitle` IN ('冲破封锁','突破封锁线')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '突破封锁线' WHERE `ID` = 11153 AND `LogTitle` = '冲破封锁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11154,'zhCN','吓到他们挫屎!' FROM `quest_template` WHERE `ID` = 11154 AND `LogTitle` IN ('吓出它们的……','吓到他们挫屎!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '吓到他们挫屎!' WHERE `ID` = 11154 AND `LogTitle` = '吓出它们的……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11155,'zhCN','又是锹牙汤?' FROM `quest_template` WHERE `ID` = 11155 AND `LogTitle` IN ('又是铲齿鹿汤？','又是锹牙汤?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '又是锹牙汤?' WHERE `ID` = 11155 AND `LogTitle` = '又是铲齿鹿汤？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11157,'zhCN','邪恶窝巢' FROM `quest_template` WHERE `ID` = 11157 AND `LogTitle` IN ('邪恶之巢','邪恶窝巢')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '邪恶窝巢' WHERE `ID` = 11157 AND `LogTitle` = '邪恶之巢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11167,'zhCN','新种瘟疫' FROM `quest_template` WHERE `ID` = 11167 AND `LogTitle` IN ('新的药剂','新种瘟疫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '新种瘟疫' WHERE `ID` = 11167 AND `LogTitle` = '新的药剂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11187,'zhCN','法师中尉玛历斯特' FROM `quest_template` WHERE `ID` = 11187 AND `LogTitle` IN ('法师中尉玛利斯特','法师中尉玛历斯特')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '法师中尉玛历斯特' WHERE `ID` = 11187 AND `LogTitle` = '法师中尉玛利斯特';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11188,'zhCN','两个错误…' FROM `quest_template` WHERE `ID` = 11188 AND `LogTitle` IN ('一错再错……','两个错误…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '两个错误…' WHERE `ID` = 11188 AND `LogTitle` = '一错再错……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11202,'zhCN','任务:永燃之焰' FROM `quest_template` WHERE `ID` = 11202 AND `LogTitle` IN ('任务：永恒的烈焰','任务:永燃之焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '任务:永燃之焰' WHERE `ID` = 11202 AND `LogTitle` = '任务：永恒的烈焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11214,'zhCN','前往泥链镇' FROM `quest_template` WHERE `ID` = 11214 AND `LogTitle` IN ('转至泥链镇','前往泥链镇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往泥链镇' WHERE `ID` = 11214 AND `LogTitle` = '转至泥链镇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11218,'zhCN','危险!炸弹!' FROM `quest_template` WHERE `ID` = 11218 AND `LogTitle` IN ('危险！爆炸品！','危险!炸弹!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '危险!炸弹!' WHERE `ID` = 11218 AND `LogTitle` = '危险！爆炸品！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11221,'zhCN','来自战场的报告' FROM `quest_template` WHERE `ID` = 11221 AND `LogTitle` IN ('战况报告','来自战场的报告')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来自战场的报告' WHERE `ID` = 11221 AND `LogTitle` = '战况报告';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11222,'zhCN','背叛的证据' FROM `quest_template` WHERE `ID` = 11222 AND `LogTitle` IN ('叛变的证据','背叛的证据')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '背叛的证据' WHERE `ID` = 11222 AND `LogTitle` = '叛变的证据';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11223,'zhCN','回覆珍娜' FROM `quest_template` WHERE `ID` = 11223 AND `LogTitle` IN ('返回吉安娜身边','回覆珍娜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回覆珍娜' WHERE `ID` = 11223 AND `LogTitle` = '返回吉安娜身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11224,'zhCN','赶回骡群' FROM `quest_template` WHERE `ID` = 11224 AND `LogTitle` IN ('骡子和货物','赶回骡群')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赶回骡群' WHERE `ID` = 11224 AND `LogTitle` = '骡子和货物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11227,'zhCN','让他们吃乌鸦' FROM `quest_template` WHERE `ID` = 11227 AND `LogTitle` IN ('让它们吃乌鸦','让他们吃乌鸦')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '让他们吃乌鸦' WHERE `ID` = 11227 AND `LogTitle` = '让它们吃乌鸦';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11228,'zhCN','冰封地狱……' FROM `quest_template` WHERE `ID` = 11228 AND `LogTitle` IN ('冰冻的地狱……','冰封地狱……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰封地狱……' WHERE `ID` = 11228 AND `LogTitle` = '冰冻的地狱……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11230,'zhCN','埋伏!' FROM `quest_template` WHERE `ID` = 11230 AND `LogTitle` IN ('伏击！','埋伏!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '埋伏!' WHERE `ID` = 11230 AND `LogTitle` = '伏击！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11232,'zhCN','指引方向' FROM `quest_template` WHERE `ID` = 11232 AND `LogTitle` IN ('指引方位','指引方向')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '指引方向' WHERE `ID` = 11232 AND `LogTitle` = '指引方位';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11234,'zhCN','回报安赛姆' FROM `quest_template` WHERE `ID` = 11234 AND `LogTitle` IN ('向安希尔姆复命','回报安赛姆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回报安赛姆' WHERE `ID` = 11234 AND `LogTitle` = '向安希尔姆复命';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11237,'zhCN','夏勒布隆攻击计划' FROM `quest_template` WHERE `ID` = 11237 AND `LogTitle` IN ('亚勒伯龙攻击计划','夏勒布隆攻击计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '夏勒布隆攻击计划' WHERE `ID` = 11237 AND `LogTitle` = '亚勒伯龙攻击计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11238,'zhCN','冰霜巨龙与其主人' FROM `quest_template` WHERE `ID` = 11238 AND `LogTitle` IN ('冰霜巨龙和它的主人','冰霜巨龙与其主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰霜巨龙与其主人' WHERE `ID` = 11238 AND `LogTitle` = '冰霜巨龙和它的主人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11239,'zhCN','侍奉圣光' FROM `quest_template` WHERE `ID` = 11239 AND `LogTitle` IN ('为圣光效力','侍奉圣光')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '侍奉圣光' WHERE `ID` = 11239 AND `LogTitle` = '为圣光效力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11240,'zhCN','发狂者的首领' FROM `quest_template` WHERE `ID` = 11240 AND `LogTitle` IN ('疯人的头领','发狂者的首领')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '发狂者的首领' WHERE `ID` = 11240 AND `LogTitle` = '疯人的头领';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11241,'zhCN','火的踪迹' FROM `quest_template` WHERE `ID` = 11241 AND `LogTitle` IN ('烈火冲天','火的踪迹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '火的踪迹' WHERE `ID` = 11241 AND `LogTitle` = '烈火冲天';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11242,'zhCN','终获自由!' FROM `quest_template` WHERE `ID` = 11242 AND `LogTitle` IN ('终于解脱了！','终获自由!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '终获自由!' WHERE `ID` = 11242 AND `LogTitle` = '终于解脱了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11245,'zhCN','摧毁哨塔' FROM `quest_template` WHERE `ID` = 11245 AND `LogTitle` IN ('危险的塔楼','摧毁哨塔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁哨塔' WHERE `ID` = 11245 AND `LogTitle` = '危险的塔楼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11247,'zhCN','燃烧吧，斯考恩!' FROM `quest_template` WHERE `ID` = 11247 AND `LogTitle` IN ('燃烧吧，斯克恩，燃烧吧！','燃烧吧，斯考恩!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '燃烧吧，斯考恩!' WHERE `ID` = 11247 AND `LogTitle` = '燃烧吧，斯克恩，燃烧吧！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11250,'zhCN','斯考恩征服者万岁!' FROM `quest_template` WHERE `ID` = 11250 AND `LogTitle` IN ('向斯克恩的征服者致敬！','斯考恩征服者万岁!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '斯考恩征服者万岁!' WHERE `ID` = 11250 AND `LogTitle` = '向斯克恩的征服者致敬！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11255,'zhCN','龙颅囚犯' FROM `quest_template` WHERE `ID` = 11255 AND `LogTitle` IN ('龙颅村的囚犯','龙颅囚犯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '龙颅囚犯' WHERE `ID` = 11255 AND `LogTitle` = '龙颅村的囚犯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11258,'zhCN','烧啊，斯考恩，烧啊!' FROM `quest_template` WHERE `ID` = 11258 AND `LogTitle` IN ('燃烧吧，斯克恩，燃烧吧！','烧啊，斯考恩，烧啊!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '烧啊，斯考恩，烧啊!' WHERE `ID` = 11258 AND `LogTitle` = '燃烧吧，斯克恩，燃烧吧！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11259,'zhCN','厄运的哨塔' FROM `quest_template` WHERE `ID` = 11259 AND `LogTitle` IN ('危险的塔楼','厄运的哨塔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '厄运的哨塔' WHERE `ID` = 11259 AND `LogTitle` = '危险的塔楼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11261,'zhCN','斯考恩征服者!' FROM `quest_template` WHERE `ID` = 11261 AND `LogTitle` IN ('斯克恩的征服者！','斯考恩征服者!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '斯考恩征服者!' WHERE `ID` = 11261 AND `LogTitle` = '斯克恩的征服者！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11266,'zhCN','夏勒布隆攻击计划' FROM `quest_template` WHERE `ID` = 11266 AND `LogTitle` IN ('亚勒伯龙攻击计划','夏勒布隆攻击计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '夏勒布隆攻击计划' WHERE `ID` = 11266 AND `LogTitle` = '亚勒伯龙攻击计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11267,'zhCN','冰霜巨龙与它的主人' FROM `quest_template` WHERE `ID` = 11267 AND `LogTitle` IN ('冰霜巨龙和它的主人','冰霜巨龙与它的主人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰霜巨龙与它的主人' WHERE `ID` = 11267 AND `LogTitle` = '冰霜巨龙和它的主人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11268,'zhCN','活尸横行' FROM `quest_template` WHERE `ID` = 11268 AND `LogTitle` IN ('行尸走肉','活尸横行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '活尸横行' WHERE `ID` = 11268 AND `LogTitle` = '行尸走肉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11269,'zhCN','羽绒之于丝线' FROM `quest_template` WHERE `ID` = 11269 AND `LogTitle` IN ('羽绒披风','羽绒之于丝线')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '羽绒之于丝线' WHERE `ID` = 11269 AND `LogTitle` = '羽绒披风';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11270,'zhCN','战争就是地狱' FROM `quest_template` WHERE `ID` = 11270 AND `LogTitle` IN ('地狱般的战争','战争就是地狱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争就是地狱' WHERE `ID` = 11270 AND `LogTitle` = '地狱般的战争';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11271,'zhCN','加紧准备' FROM `quest_template` WHERE `ID` = 11271 AND `LogTitle` IN ('物资储备','加紧准备')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '加紧准备' WHERE `ID` = 11271 AND `LogTitle` = '物资储备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11274,'zhCN','齐德可能死了' FROM `quest_template` WHERE `ID` = 11274 AND `LogTitle` IN ('塞德也许已经死了','齐德可能死了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '齐德可能死了' WHERE `ID` = 11274 AND `LogTitle` = '塞德也许已经死了';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11276,'zhCN','还有两个……' FROM `quest_template` WHERE `ID` = 11276 AND `LogTitle` IN ('失踪的两人……','还有两个……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '还有两个……' WHERE `ID` = 11276 AND `LogTitle` = '失踪的两人……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11277,'zhCN','邪恶深渊' FROM `quest_template` WHERE `ID` = 11277 AND `LogTitle` IN ('堕落的深渊','邪恶深渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '邪恶深渊' WHERE `ID` = 11277 AND `LogTitle` = '堕落的深渊';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11279,'zhCN','绿色的龙蛋和幼龙' FROM `quest_template` WHERE `ID` = 11279 AND `LogTitle` IN ('绿色的龙卵和龙崽','绿色的龙蛋和幼龙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '绿色的龙蛋和幼龙' WHERE `ID` = 11279 AND `LogTitle` = '绿色的龙卵和龙崽';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11280,'zhCN','龙胃炎' FROM `quest_template` WHERE `ID` = 11280 AND `LogTitle` IN ('龙的胃病','龙胃炎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '龙胃炎' WHERE `ID` = 11280 AND `LogTitle` = '龙的胃病';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11281,'zhCN','模仿自然的呼唤' FROM `quest_template` WHERE `ID` = 11281 AND `LogTitle` IN ('模仿叫声','模仿自然的呼唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '模仿自然的呼唤' WHERE `ID` = 11281 AND `LogTitle` = '模仿叫声';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11284,'zhCN','隔壁的雪怪' FROM `quest_template` WHERE `ID` = 11284 AND `LogTitle` IN ('隔壁的雪人','隔壁的雪怪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '隔壁的雪怪' WHERE `ID` = 11284 AND `LogTitle` = '隔壁的雪人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11285,'zhCN','烧尽贝尔海姆!' FROM `quest_template` WHERE `ID` = 11285 AND `LogTitle` IN ('拜尔海姆在燃烧！','烧尽贝尔海姆!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '烧尽贝尔海姆!' WHERE `ID` = 11285 AND `LogTitle` = '拜尔海姆在燃烧！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11286,'zhCN','钢铁之门的神器' FROM `quest_template` WHERE `ID` = 11286 AND `LogTitle` IN ('钢铁之门的古器','钢铁之门的神器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '钢铁之门的神器' WHERE `ID` = 11286 AND `LogTitle` = '钢铁之门的古器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11287,'zhCN','找到贤者雾行' FROM `quest_template` WHERE `ID` = 11287 AND `LogTitle` IN ('找到先知拉瑞恩·迷雾行者','找到贤者雾行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '找到贤者雾行' WHERE `ID` = 11287 AND `LogTitle` = '找到先知拉瑞恩·迷雾行者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11293,'zhCN','叫卖麦酒!' FROM `quest_template` WHERE `ID` = 11293 AND `LogTitle` IN ('为麦酒呐喊！','叫卖麦酒!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '叫卖麦酒!' WHERE `ID` = 11293 AND `LogTitle` = '为麦酒呐喊！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11294,'zhCN','叫卖雷酒!' FROM `quest_template` WHERE `ID` = 11294 AND `LogTitle` IN ('为雷酒呐喊！','叫卖雷酒!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '叫卖雷酒!' WHERE `ID` = 11294 AND `LogTitle` = '为雷酒呐喊！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11296,'zhCN','裂木森林的俘虏' FROM `quest_template` WHERE `ID` = 11296 AND `LogTitle` IN ('裂木森林的囚犯','裂木森林的俘虏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '裂木森林的俘虏' WHERE `ID` = 11296 AND `LogTitle` = '裂木森林的囚犯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11298,'zhCN','那瓶酒是啥?' FROM `quest_template` WHERE `ID` = 11298 AND `LogTitle` IN ('酒里有什么？','那瓶酒是啥?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '那瓶酒是啥?' WHERE `ID` = 11298 AND `LogTitle` = '酒里有什么？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11299,'zhCN','审判之环' FROM `quest_template` WHERE `ID` = 11299 AND `LogTitle` IN ('审判竞技场','审判之环')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '审判之环' WHERE `ID` = 11299 AND `LogTitle` = '审判竞技场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11302,'zhCN','谜样的冰霜水精' FROM `quest_template` WHERE `ID` = 11302 AND `LogTitle` IN ('神秘的冰雪树妖','谜样的冰霜水精')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '谜样的冰霜水精' WHERE `ID` = 11302 AND `LogTitle` = '神秘的冰雪树妖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11306,'zhCN','进行高温搅拌' FROM `quest_template` WHERE `ID` = 11306 AND `LogTitle` IN ('加热搅拌','进行高温搅拌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进行高温搅拌' WHERE `ID` = 11306 AND `LogTitle` = '加热搅拌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11311,'zhCN','压制元素' FROM `quest_template` WHERE `ID` = 11311 AND `LogTitle` IN ('压制元素生物','压制元素')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '压制元素' WHERE `ID` = 11311 AND `LogTitle` = '压制元素生物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11312,'zhCN','冰冻林地' FROM `quest_template` WHERE `ID` = 11312 AND `LogTitle` IN ('冰雪林地','冰冻林地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰冻林地' WHERE `ID` = 11312 AND `LogTitle` = '冰雪林地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11313,'zhCN','冰的灵魂' FROM `quest_template` WHERE `ID` = 11313 AND `LogTitle` IN ('冰之精魂','冰的灵魂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰的灵魂' WHERE `ID` = 11313 AND `LogTitle` = '冰之精魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11314,'zhCN','堕落的姊妹' FROM `quest_template` WHERE `ID` = 11314 AND `LogTitle` IN ('堕落的姐妹','堕落的姊妹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '堕落的姊妹' WHERE `ID` = 11314 AND `LogTitle` = '堕落的姐妹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11315,'zhCN','狂乱的藤蔓' FROM `quest_template` WHERE `ID` = 11315 AND `LogTitle` IN ('野蛮之藤','狂乱的藤蔓')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狂乱的藤蔓' WHERE `ID` = 11315 AND `LogTitle` = '野蛮之藤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11316,'zhCN','扭曲林地之子' FROM `quest_template` WHERE `ID` = 11316 AND `LogTitle` IN ('扭曲之林','扭曲林地之子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '扭曲林地之子' WHERE `ID` = 11316 AND `LogTitle` = '扭曲之林';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11318,'zhCN','现在就是山羊竞速…差不多。' FROM `quest_template` WHERE `ID` = 11318 AND `LogTitle` IN ('赛羊会前的热身','现在就是山羊竞速…差不多。')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '现在就是山羊竞速…差不多。' WHERE `ID` = 11318 AND `LogTitle` = '赛羊会前的热身';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11319,'zhCN','黑魂看守者种子' FROM `quest_template` WHERE `ID` = 11319 AND `LogTitle` IN ('暗魂守护者的种子','黑魂看守者种子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑魂看守者种子' WHERE `ID` = 11319 AND `LogTitle` = '暗魂守护者的种子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11323,'zhCN','披着座狼皮' FROM `quest_template` WHERE `ID` = 11323 AND `LogTitle` IN ('座狼的伪装','披着座狼皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '披着座狼皮' WHERE `ID` = 11323 AND `LogTitle` = '座狼的伪装';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11324,'zhCN','座狼首领' FROM `quest_template` WHERE `ID` = 11324 AND `LogTitle` IN ('头狼','座狼首领')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '座狼首领' WHERE `ID` = 11324 AND `LogTitle` = '头狼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11325,'zhCN','披着座狼皮' FROM `quest_template` WHERE `ID` = 11325 AND `LogTitle` IN ('座狼的伪装','披着座狼皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '披着座狼皮' WHERE `ID` = 11325 AND `LogTitle` = '座狼的伪装';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11326,'zhCN','座狼首领' FROM `quest_template` WHERE `ID` = 11326 AND `LogTitle` IN ('头狼','座狼首领')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '座狼首领' WHERE `ID` = 11326 AND `LogTitle` = '头狼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11331,'zhCN','你跟他说…嗝!' FROM `quest_template` WHERE `ID` = 11331 AND `LogTitle` IN ('你去告诉他……嗝儿！','你跟他说…嗝!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你跟他说…嗝!' WHERE `ID` = 11331 AND `LogTitle` = '你去告诉他……嗝儿！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11332,'zhCN','任务:毁掉瘟疫!' FROM `quest_template` WHERE `ID` = 11332 AND `LogTitle` IN ('任务：瘟疫罐！','任务:毁掉瘟疫!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '任务:毁掉瘟疫!' WHERE `ID` = 11332 AND `LogTitle` = '任务：瘟疫罐！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11333,'zhCN','进入灵体世界' FROM `quest_template` WHERE `ID` = 11333 AND `LogTitle` IN ('进入灵魂世界','进入灵体世界')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进入灵体世界' WHERE `ID` = 11333 AND `LogTitle` = '进入灵魂世界';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11335,'zhCN','战斗的号角: 阿拉希盆地' FROM `quest_template` WHERE `ID` = 11335 AND `LogTitle` IN ('战斗的召唤：阿拉希盆地','战斗的号角: 阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角: 阿拉希盆地' WHERE `ID` = 11335 AND `LogTitle` = '战斗的召唤：阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11336,'zhCN','战斗的号角:奥特兰克山谷' FROM `quest_template` WHERE `ID` = 11336 AND `LogTitle` IN ('战斗的召唤：奥特兰克山谷','战斗的号角:奥特兰克山谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:奥特兰克山谷' WHERE `ID` = 11336 AND `LogTitle` = '战斗的召唤：奥特兰克山谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11337,'zhCN','战斗的号角:暴风之眼' FROM `quest_template` WHERE `ID` = 11337 AND `LogTitle` IN ('战斗的召唤：风暴之眼','战斗的号角:暴风之眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:暴风之眼' WHERE `ID` = 11337 AND `LogTitle` = '战斗的召唤：风暴之眼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11338,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 11338 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 11338 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11339,'zhCN','战斗的号角: 阿拉希盆地' FROM `quest_template` WHERE `ID` = 11339 AND `LogTitle` IN ('战斗的召唤：阿拉希盆地','战斗的号角: 阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角: 阿拉希盆地' WHERE `ID` = 11339 AND `LogTitle` = '战斗的召唤：阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11340,'zhCN','战斗的号角:奥特兰克山谷' FROM `quest_template` WHERE `ID` = 11340 AND `LogTitle` IN ('战斗的召唤：奥特兰克山谷','战斗的号角:奥特兰克山谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:奥特兰克山谷' WHERE `ID` = 11340 AND `LogTitle` = '战斗的召唤：奥特兰克山谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11341,'zhCN','战斗的号角:暴风之眼' FROM `quest_template` WHERE `ID` = 11341 AND `LogTitle` IN ('战斗的召唤：风暴之眼','战斗的号角:暴风之眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:暴风之眼' WHERE `ID` = 11341 AND `LogTitle` = '战斗的召唤：风暴之眼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11342,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 11342 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 11342 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11343,'zhCN','依米伦的回响' FROM `quest_template` WHERE `ID` = 11343 AND `LogTitle` IN ('伊米隆的回响','依米伦的回响')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '依米伦的回响' WHERE `ID` = 11343 AND `LogTitle` = '伊米隆的回响';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11345,'zhCN','弹丸的奖品' FROM `quest_template` WHERE `ID` = 11345 AND `LogTitle` IN ('打靶奖励','弹丸的奖品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '弹丸的奖品' WHERE `ID` = 11345 AND `LogTitle` = '打靶奖励';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11348,'zhCN','指挥符文' FROM `quest_template` WHERE `ID` = 11348 AND `LogTitle` IN ('命令符文','指挥符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '指挥符文' WHERE `ID` = 11348 AND `LogTitle` = '命令符文';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11349,'zhCN','精通符文' FROM `quest_template` WHERE `ID` = 11349 AND `LogTitle` IN ('掌控符文','精通符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '精通符文' WHERE `ID` = 11349 AND `LogTitle` = '掌控符文';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11351,'zhCN','专精符文' FROM `quest_template` WHERE `ID` = 11351 AND `LogTitle` IN ('掌控符文','专精符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '专精符文' WHERE `ID` = 11351 AND `LogTitle` = '掌控符文';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11352,'zhCN','指挥符文' FROM `quest_template` WHERE `ID` = 11352 AND `LogTitle` IN ('命令符文','指挥符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '指挥符文' WHERE `ID` = 11352 AND `LogTitle` = '命令符文';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11354,'zhCN','悬赏:纳桑的骑乘马鞭' FROM `quest_template` WHERE `ID` = 11354 AND `LogTitle` IN ('悬赏：纳杉的骑鞭','悬赏:纳桑的骑乘马鞭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:纳桑的骑乘马鞭' WHERE `ID` = 11354 AND `LogTitle` = '悬赏：纳杉的骑鞭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11355,'zhCN','巨人的行进' FROM `quest_template` WHERE `ID` = 11355 AND `LogTitle` IN ('巨人的迁徙','巨人的行进')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巨人的行进' WHERE `ID` = 11355 AND `LogTitle` = '巨人的迁徙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11356,'zhCN','变装的孤儿监护员' FROM `quest_template` WHERE `ID` = 11356 AND `LogTitle` IN ('穿戏服的孤儿院长','变装的孤儿监护员')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '变装的孤儿监护员' WHERE `ID` = 11356 AND `LogTitle` = '穿戏服的孤儿院长';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11357,'zhCN','戴面具的孤儿监护员' FROM `quest_template` WHERE `ID` = 11357 AND `LogTitle` IN ('戴面具的孤儿院长','戴面具的孤儿监护员')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '戴面具的孤儿监护员' WHERE `ID` = 11357 AND `LogTitle` = '戴面具的孤儿院长';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11359,'zhCN','破坏麦加力斯' FROM `quest_template` WHERE `ID` = 11359 AND `LogTitle` IN ('击败麦加利斯','破坏麦加力斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破坏麦加力斯' WHERE `ID` = 11359 AND `LogTitle` = '击败麦加利斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11360,'zhCN','救火队演练' FROM `quest_template` WHERE `ID` = 11360 AND `LogTitle` IN ('消防练习','救火队演练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '救火队演练' WHERE `ID` = 11360 AND `LogTitle` = '消防练习';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11361,'zhCN','消防演练' FROM `quest_template` WHERE `ID` = 11361 AND `LogTitle` IN ('灭火练习','消防演练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '消防演练' WHERE `ID` = 11361 AND `LogTitle` = '灭火练习';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11363,'zhCN','悬赏:刃拳的徽印' FROM `quest_template` WHERE `ID` = 11363 AND `LogTitle` IN ('悬赏：刃拳的印记','悬赏:刃拳的徽印')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:刃拳的徽印' WHERE `ID` = 11363 AND `LogTitle` = '悬赏：刃拳的印记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11364,'zhCN','悬赏:破碎之手百夫长' FROM `quest_template` WHERE `ID` = 11364 AND `LogTitle` IN ('悬赏：碎手百夫长','悬赏:破碎之手百夫长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:破碎之手百夫长' WHERE `ID` = 11364 AND `LogTitle` = '悬赏：碎手百夫长';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11365,'zhCN','巨人的行进' FROM `quest_template` WHERE `ID` = 11365 AND `LogTitle` IN ('巨人的迁徙','巨人的行进')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巨人的行进' WHERE `ID` = 11365 AND `LogTitle` = '巨人的迁徙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11367,'zhCN','破坏麦加力斯' FROM `quest_template` WHERE `ID` = 11367 AND `LogTitle` IN ('击败麦加利斯','破坏麦加力斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破坏麦加力斯' WHERE `ID` = 11367 AND `LogTitle` = '击败麦加利斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11368,'zhCN','悬赏:奎克米瑞之心' FROM `quest_template` WHERE `ID` = 11368 AND `LogTitle` IN ('悬赏：夸格米拉之心','悬赏:奎克米瑞之心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:奎克米瑞之心' WHERE `ID` = 11368 AND `LogTitle` = '悬赏：夸格米拉之心';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11378,'zhCN','悬赏:纪元狩猎者的头颅' FROM `quest_template` WHERE `ID` = 11378 AND `LogTitle` IN ('悬赏：时空猎手的徽记','悬赏:纪元狩猎者的头颅')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:纪元狩猎者的头颅' WHERE `ID` = 11378 AND `LogTitle` = '悬赏：时空猎手的徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11382,'zhCN','悬赏:艾奥那斯的沙漏' FROM `quest_template` WHERE `ID` = 11382 AND `LogTitle` IN ('悬赏：埃欧努斯的沙漏','悬赏:艾奥那斯的沙漏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:艾奥那斯的沙漏' WHERE `ID` = 11382 AND `LogTitle` = '悬赏：埃欧努斯的沙漏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11383,'zhCN','悬赏:裂缝领主' FROM `quest_template` WHERE `ID` = 11383 AND `LogTitle` IN ('悬赏：裂隙领主','悬赏:裂缝领主')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:裂缝领主' WHERE `ID` = 11383 AND `LogTitle` = '悬赏：裂隙领主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11390,'zhCN','我有飞行器了!' FROM `quest_template` WHERE `ID` = 11390 AND `LogTitle` IN ('我有飞行器！','我有飞行器了!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我有飞行器了!' WHERE `ID` = 11390 AND `LogTitle` = '我有飞行器！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11391,'zhCN','巡逻钢铁之门' FROM `quest_template` WHERE `ID` = 11391 AND `LogTitle` IN ('钢铁之门的巡逻兵','巡逻钢铁之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巡逻钢铁之门' WHERE `ID` = 11391 AND `LogTitle` = '钢铁之门的巡逻兵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11393,'zhCN','探险者贾伦在哪?' FROM `quest_template` WHERE `ID` = 11393 AND `LogTitle` IN ('探险者亚伦在哪里？','探险者贾伦在哪?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '探险者贾伦在哪?' WHERE `ID` = 11393 AND `LogTitle` = '探险者亚伦在哪里？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11394,'zhCN','你还以为鱼人已经够臭了!' FROM `quest_template` WHERE `ID` = 11394 AND `LogTitle` IN ('比鱼人更恶臭……','你还以为鱼人已经够臭了!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你还以为鱼人已经够臭了!' WHERE `ID` = 11394 AND `LogTitle` = '比鱼人更恶臭……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11395,'zhCN','这是个天谴装置' FROM `quest_template` WHERE `ID` = 11395 AND `LogTitle` IN ('天灾装置','这是个天谴装置')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '这是个天谴装置' WHERE `ID` = 11395 AND `LogTitle` = '天灾装置';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11396,'zhCN','关闭那些护盾' FROM `quest_template` WHERE `ID` = 11396 AND `LogTitle` IN ('关闭护盾','关闭那些护盾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '关闭那些护盾' WHERE `ID` = 11396 AND `LogTitle` = '关闭护盾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11397,'zhCN','你觉得鱼人很臭!' FROM `quest_template` WHERE `ID` = 11397 AND `LogTitle` IN ('比鱼人更恶臭……','你觉得鱼人很臭!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你觉得鱼人很臭!' WHERE `ID` = 11397 AND `LogTitle` = '比鱼人更恶臭……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11398,'zhCN','这是个天谴装置' FROM `quest_template` WHERE `ID` = 11398 AND `LogTitle` IN ('天灾装置','这是个天谴装置')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '这是个天谴装置' WHERE `ID` = 11398 AND `LogTitle` = '天灾装置';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11399,'zhCN','关闭那些护盾' FROM `quest_template` WHERE `ID` = 11399 AND `LogTitle` IN ('关闭护盾','关闭那些护盾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '关闭那些护盾' WHERE `ID` = 11399 AND `LogTitle` = '关闭护盾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11400,'zhCN','啤酒节骑乘用山羊' FROM `quest_template` WHERE `ID` = 11400 AND `LogTitle` IN ('美酒节赛羊会','啤酒节骑乘用山羊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '啤酒节骑乘用山羊' WHERE `ID` = 11400 AND `LogTitle` = '美酒节赛羊会';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11403,'zhCN','终获自由!' FROM `quest_template` WHERE `ID` = 11403 AND `LogTitle` IN ('终于解脱了！','终获自由!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '终获自由!' WHERE `ID` = 11403 AND `LogTitle` = '终于解脱了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11406,'zhCN','一切都要准备好' FROM `quest_template` WHERE `ID` = 11406 AND `LogTitle` IN ('一切必须准备就绪','一切都要准备好')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一切都要准备好' WHERE `ID` = 11406 AND `LogTitle` = '一切必须准备就绪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11407,'zhCN','为德罗恩的酿酒厂而呐喊!' FROM `quest_template` WHERE `ID` = 11407 AND `LogTitle` IN ('为德罗恩的美酒呐喊！','为德罗恩的酿酒厂而呐喊!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为德罗恩的酿酒厂而呐喊!' WHERE `ID` = 11407 AND `LogTitle` = '为德罗恩的美酒呐喊！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11408,'zhCN','为提洽里的巫毒酿酒厂而呐喊!' FROM `quest_template` WHERE `ID` = 11408 AND `LogTitle` IN ('为塔卡里的巫毒酒呐喊！','为提洽里的巫毒酿酒厂而呐喊!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为提洽里的巫毒酿酒厂而呐喊!' WHERE `ID` = 11408 AND `LogTitle` = '为塔卡里的巫毒酒呐喊！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11409,'zhCN','现在就是山羊竞速…差不多。' FROM `quest_template` WHERE `ID` = 11409 AND `LogTitle` IN ('赛羊会前的热身','现在就是山羊竞速…差不多。')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '现在就是山羊竞速…差不多。' WHERE `ID` = 11409 AND `LogTitle` = '赛羊会前的热身';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11410,'zhCN','逃脱的家伙' FROM `quest_template` WHERE `ID` = 11410 AND `LogTitle` IN ('逃走的大鱼','逃脱的家伙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逃脱的家伙' WHERE `ID` = 11410 AND `LogTitle` = '逃走的大鱼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11412,'zhCN','来回跑' FROM `quest_template` WHERE `ID` = 11412 AND `LogTitle` IN ('来来回回','来回跑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来回跑' WHERE `ID` = 11412 AND `LogTitle` = '来来回回';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11418,'zhCN','我们都叫他钢羽' FROM `quest_template` WHERE `ID` = 11418 AND `LogTitle` IN ('我们叫他钢羽','我们都叫他钢羽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我们都叫他钢羽' WHERE `ID` = 11418 AND `LogTitle` = '我们叫他钢羽';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11419,'zhCN','啤酒节骑乘用山羊' FROM `quest_template` WHERE `ID` = 11419 AND `LogTitle` IN ('美酒节赛羊会','啤酒节骑乘用山羊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '啤酒节骑乘用山羊' WHERE `ID` = 11419 AND `LogTitle` = '美酒节赛羊会';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11422,'zhCN','儿子的三叉戟' FROM `quest_template` WHERE `ID` = 11422 AND `LogTitle` IN ('腐鳃的三叉戟','儿子的三叉戟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '儿子的三叉戟' WHERE `ID` = 11422 AND `LogTitle` = '腐鳃的三叉戟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11428,'zhCN','守护者凋叶' FROM `quest_template` WHERE `ID` = 11428 AND `LogTitle` IN ('凋零之叶','守护者凋叶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '守护者凋叶' WHERE `ID` = 11428 AND `LogTitle` = '凋零之叶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11431,'zhCN','抓住野生鹿角兔!' FROM `quest_template` WHERE `ID` = 11431 AND `LogTitle` IN ('抓住鹿角小飞兔！','抓住野生鹿角兔!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抓住野生鹿角兔!' WHERE `ID` = 11431 AND `LogTitle` = '抓住鹿角小飞兔！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11435,'zhCN','收集南瓜' FROM `quest_template` WHERE `ID` = 11435 AND `LogTitle` IN ('收集南瓜灯','收集南瓜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '收集南瓜' WHERE `ID` = 11435 AND `LogTitle` = '收集南瓜灯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11439,'zhCN','救火队演练' FROM `quest_template` WHERE `ID` = 11439 AND `LogTitle` IN ('消防练习','救火队演练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '救火队演练' WHERE `ID` = 11439 AND `LogTitle` = '消防练习';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11440,'zhCN','救火队演练' FROM `quest_template` WHERE `ID` = 11440 AND `LogTitle` IN ('消防练习','救火队演练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '救火队演练' WHERE `ID` = 11440 AND `LogTitle` = '消防练习';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11441,'zhCN','啤酒节!' FROM `quest_template` WHERE `ID` = 11441 AND `LogTitle` IN ('美酒节！','啤酒节!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '啤酒节!' WHERE `ID` = 11441 AND `LogTitle` = '美酒节！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11442,'zhCN','欢迎来到啤酒节!' FROM `quest_template` WHERE `ID` = 11442 AND `LogTitle` IN ('欢迎来到美酒节！','欢迎来到啤酒节!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '欢迎来到啤酒节!' WHERE `ID` = 11442 AND `LogTitle` = '欢迎来到美酒节！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11446,'zhCN','啤酒节!' FROM `quest_template` WHERE `ID` = 11446 AND `LogTitle` IN ('美酒节！','啤酒节!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '啤酒节!' WHERE `ID` = 11446 AND `LogTitle` = '美酒节！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11448,'zhCN','探险者协会前哨' FROM `quest_template` WHERE `ID` = 11448 AND `LogTitle` IN ('探险者协会哨站','探险者协会前哨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '探险者协会前哨' WHERE `ID` = 11448 AND `LogTitle` = '探险者协会哨站';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11449,'zhCN','消防演练' FROM `quest_template` WHERE `ID` = 11449 AND `LogTitle` IN ('灭火练习','消防演练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '消防演练' WHERE `ID` = 11449 AND `LogTitle` = '灭火练习';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11450,'zhCN','消防演练' FROM `quest_template` WHERE `ID` = 11450 AND `LogTitle` IN ('灭火练习','消防演练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '消防演练' WHERE `ID` = 11450 AND `LogTitle` = '灭火练习';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11454,'zhCN','寻找破坏者' FROM `quest_template` WHERE `ID` = 11454 AND `LogTitle` IN ('寻找主谋','寻找破坏者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找破坏者' WHERE `ID` = 11454 AND `LogTitle` = '寻找主谋';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11455,'zhCN','钱的气味' FROM `quest_template` WHERE `ID` = 11455 AND `LogTitle` IN ('金币的芳香','钱的气味')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '钱的气味' WHERE `ID` = 11455 AND `LogTitle` = '金币的芳香';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11457,'zhCN','卡玛廓备战' FROM `quest_template` WHERE `ID` = 11457 AND `LogTitle` IN ('卡玛古的武装','卡玛廓备战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡玛廓备战' WHERE `ID` = 11457 AND `LogTitle` = '卡玛古的武装';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11458,'zhCN','为伊斯考复仇' FROM `quest_template` WHERE `ID` = 11458 AND `LogTitle` IN ('伊斯卡尔的复仇','为伊斯考复仇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为伊斯考复仇' WHERE `ID` = 11458 AND `LogTitle` = '伊斯卡尔的复仇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11459,'zhCN','赛吉恩说' FROM `quest_template` WHERE `ID` = 11459 AND `LogTitle` IN ('塞吉说……','赛吉恩说')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赛吉恩说' WHERE `ID` = 11459 AND `LogTitle` = '塞吉说……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11460,'zhCN','赢得信赖' FROM `quest_template` WHERE `ID` = 11460 AND `LogTitle` IN ('获得信任','赢得信赖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赢得信赖' WHERE `ID` = 11460 AND `LogTitle` = '获得信任';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11466,'zhCN','杰克喜欢他的饮料' FROM `quest_template` WHERE `ID` = 11466 AND `LogTitle` IN ('嗜酒的杰克','杰克喜欢他的饮料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '杰克喜欢他的饮料' WHERE `ID` = 11466 AND `LogTitle` = '嗜酒的杰克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11467,'zhCN','死人的赌债' FROM `quest_template` WHERE `ID` = 11467 AND `LogTitle` IN ('死人的债务','死人的赌债')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死人的赌债' WHERE `ID` = 11467 AND `LogTitle` = '死人的债务';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11468,'zhCN','猎鹰对隼鹰' FROM `quest_template` WHERE `ID` = 11468 AND `LogTitle` IN ('鹰隼之战','猎鹰对隼鹰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '猎鹰对隼鹰' WHERE `ID` = 11468 AND `LogTitle` = '鹰隼之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11469,'zhCN','清洁肥皂' FROM `quest_template` WHERE `ID` = 11469 AND `LogTitle` IN ('制作肥皂的原料','清洁肥皂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '清洁肥皂' WHERE `ID` = 11469 AND `LogTitle` = '制作肥皂的原料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11472,'zhCN','传递心意……' FROM `quest_template` WHERE `ID` = 11472 AND `LogTitle` IN ('心心相印……','传递心意……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '传递心意……' WHERE `ID` = 11472 AND `LogTitle` = '心心相印……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11474,'zhCN','高耸峭壁上的问题' FROM `quest_template` WHERE `ID` = 11474 AND `LogTitle` IN ('悬崖上的麻烦','高耸峭壁上的问题')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '高耸峭壁上的问题' WHERE `ID` = 11474 AND `LogTitle` = '悬崖上的麻烦';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11475,'zhCN','完成工作的工具' FROM `quest_template` WHERE `ID` = 11475 AND `LogTitle` IN ('必需的工具','完成工作的工具')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '完成工作的工具' WHERE `ID` = 11475 AND `LogTitle` = '必需的工具';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11476,'zhCN','切切和呱呱' FROM `quest_template` WHERE `ID` = 11476 AND `LogTitle` IN ('呱呱叫的和刮东西的','切切和呱呱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '切切和呱呱' WHERE `ID` = 11476 AND `LogTitle` = '呱呱叫的和刮东西的';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11478,'zhCN','远方的前哨……' FROM `quest_template` WHERE `ID` = 11478 AND `LogTitle` IN ('远方的哨站','远方的前哨……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '远方的前哨……' WHERE `ID` = 11478 AND `LogTitle` = '远方的哨站';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11480,'zhCN','见见副司令' FROM `quest_template` WHERE `ID` = 11480 AND `LogTitle` IN ('见见二把手','见见副司令')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '见见副司令' WHERE `ID` = 11480 AND `LogTitle` = '见见二把手';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11485,'zhCN','铁符文傀儡与你:火箭跳跃' FROM `quest_template` WHERE `ID` = 11485 AND `LogTitle` IN ('铁符文构造体与你：火箭跳','铁符文傀儡与你:火箭跳跃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铁符文傀儡与你:火箭跳跃' WHERE `ID` = 11485 AND `LogTitle` = '铁符文构造体与你：火箭跳';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11486,'zhCN','最棒的啤酒' FROM `quest_template` WHERE `ID` = 11486 AND `LogTitle` IN ('美酒中的美酒','最棒的啤酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最棒的啤酒' WHERE `ID` = 11486 AND `LogTitle` = '美酒中的美酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11487,'zhCN','最棒的啤酒' FROM `quest_template` WHERE `ID` = 11487 AND `LogTitle` IN ('美酒中的美酒','最棒的啤酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最棒的啤酒' WHERE `ID` = 11487 AND `LogTitle` = '美酒中的美酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11489,'zhCN','铁符文傀儡和你:收集资料' FROM `quest_template` WHERE `ID` = 11489 AND `LogTitle` IN ('铁符文构造体与你：收集数据','铁符文傀儡和你:收集资料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铁符文傀儡和你:收集资料' WHERE `ID` = 11489 AND `LogTitle` = '铁符文构造体与你：收集数据';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11491,'zhCN','铁符文傀儡和你:虚张声势' FROM `quest_template` WHERE `ID` = 11491 AND `LogTitle` IN ('铁符文构造体与你：唬骗','铁符文傀儡和你:虚张声势')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铁符文傀儡和你:虚张声势' WHERE `ID` = 11491 AND `LogTitle` = '铁符文构造体与你：唬骗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11494,'zhCN','闪电灌能神器' FROM `quest_template` WHERE `ID` = 11494 AND `LogTitle` IN ('闪电圣物','闪电灌能神器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '闪电灌能神器' WHERE `ID` = 11494 AND `LogTitle` = '闪电圣物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11495,'zhCN','微妙的雷声' FROM `quest_template` WHERE `ID` = 11495 AND `LogTitle` IN ('轰鸣的雷霆','微妙的雷声')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '微妙的雷声' WHERE `ID` = 11495 AND `LogTitle` = '轰鸣的雷霆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11500,'zhCN','悬赏:折磨之女' FROM `quest_template` WHERE `ID` = 11500 AND `LogTitle` IN ('悬赏：痛苦妖女','悬赏:折磨之女')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:折磨之女' WHERE `ID` = 11500 AND `LogTitle` = '悬赏：痛苦妖女';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11501,'zhCN','来自东边的消息' FROM `quest_template` WHERE `ID` = 11501 AND `LogTitle` IN ('东边来的消息','来自东边的消息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来自东边的消息' WHERE `ID` = 11501 AND `LogTitle` = '东边来的消息';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11504,'zhCN','亡者重生!' FROM `quest_template` WHERE `ID` = 11504 AND `LogTitle` IN ('亡者复生！','亡者重生!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '亡者重生!' WHERE `ID` = 11504 AND `LogTitle` = '亡者复生！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11507,'zhCN','长者阿推克和卡玛廓' FROM `quest_template` WHERE `ID` = 11507 AND `LogTitle` IN ('卡玛古的长者阿图伊克','长者阿推克和卡玛廓')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '长者阿推克和卡玛廓' WHERE `ID` = 11507 AND `LogTitle` = '卡玛古的长者阿图伊克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11508,'zhCN','格瑞希克斯·断纺' FROM `quest_template` WHERE `ID` = 11508 AND `LogTitle` IN ('格雷兹克斯·斯宾德斯纳普','格瑞希克斯·断纺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '格瑞希克斯·断纺' WHERE `ID` = 11508 AND `LogTitle` = '格雷兹克斯·斯宾德斯纳普';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11511,'zhCN','风暴之怒法杖' FROM `quest_template` WHERE `ID` = 11511 AND `LogTitle` IN ('风暴愤怒法杖','风暴之怒法杖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风暴之怒法杖' WHERE `ID` = 11511 AND `LogTitle` = '风暴愤怒法杖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11512,'zhCN','伊苏铎夫的冰冻心脏' FROM `quest_template` WHERE `ID` = 11512 AND `LogTitle` IN ('伊斯多弗的冰冷之心','伊苏铎夫的冰冻心脏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伊苏铎夫的冰冻心脏' WHERE `ID` = 11512 AND `LogTitle` = '伊斯多弗的冰冷之心';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11515,'zhCN','以血换血' FROM `quest_template` WHERE `ID` = 11515 AND `LogTitle` IN ('血债血偿','以血换血')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以血换血' WHERE `ID` = 11515 AND `LogTitle` = '血债血偿';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11516,'zhCN','炸毁入口' FROM `quest_template` WHERE `ID` = 11516 AND `LogTitle` IN ('轰炸传送门','炸毁入口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '炸毁入口' WHERE `ID` = 11516 AND `LogTitle` = '轰炸传送门';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11519,'zhCN','失落的阿萨瑞特之盾' FROM `quest_template` WHERE `ID` = 11519 AND `LogTitle` IN ('失落的古神之盾','失落的阿萨瑞特之盾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '失落的阿萨瑞特之盾' WHERE `ID` = 11519 AND `LogTitle` = '失落的古神之盾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11523,'zhCN','保护结界!' FROM `quest_template` WHERE `ID` = 11523 AND `LogTitle` IN ('激活结界！','保护结界!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '保护结界!' WHERE `ID` = 11523 AND `LogTitle` = '激活结界！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11524,'zhCN','不稳定的运转' FROM `quest_template` WHERE `ID` = 11524 AND `LogTitle` IN ('游荡的奥术守卫','不稳定的运转')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不稳定的运转' WHERE `ID` = 11524 AND `LogTitle` = '游荡的奥术守卫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11525,'zhCN','进一步地转化' FROM `quest_template` WHERE `ID` = 11525 AND `LogTitle` IN ('转化更多奥术守卫','进一步地转化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进一步地转化' WHERE `ID` = 11525 AND `LogTitle` = '转化更多奥术守卫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11526,'zhCN','失踪的博学者' FROM `quest_template` WHERE `ID` = 11526 AND `LogTitle` IN ('失踪的魔导师','失踪的博学者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '失踪的博学者' WHERE `ID` = 11526 AND `LogTitle` = '失踪的魔导师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11527,'zhCN','慈悲号上的叛变' FROM `quest_template` WHERE `ID` = 11527 AND `LogTitle` IN ('慈悲修女号上的叛变','慈悲号上的叛变')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '慈悲号上的叛变' WHERE `ID` = 11527 AND `LogTitle` = '慈悲修女号上的叛变';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11528,'zhCN','一个冬幕节礼物' FROM `quest_template` WHERE `ID` = 11528 AND `LogTitle` IN ('冬幕节的礼物','一个冬幕节礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一个冬幕节礼物' WHERE `ID` = 11528 AND `LogTitle` = '冬幕节的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11529,'zhCN','索洛夫的战利品' FROM `quest_template` WHERE `ID` = 11529 AND `LogTitle` IN ('索罗夫的宝藏','索洛夫的战利品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '索洛夫的战利品' WHERE `ID` = 11529 AND `LogTitle` = '索罗夫的宝藏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11530,'zhCN','阿萨瑞特之盾' FROM `quest_template` WHERE `ID` = 11530 AND `LogTitle` IN ('古神之盾','阿萨瑞特之盾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿萨瑞特之盾' WHERE `ID` = 11530 AND `LogTitle` = '古神之盾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11531,'zhCN','奇怪的引擎零件' FROM `quest_template` WHERE `ID` = 11531 AND `LogTitle` IN ('奇怪的发动机零件','奇怪的引擎零件')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奇怪的引擎零件' WHERE `ID` = 11531 AND `LogTitle` = '奇怪的发动机零件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11532,'zhCN','分散死亡之痕的注意力' FROM `quest_template` WHERE `ID` = 11532 AND `LogTitle` IN ('轰炸死亡之痕','分散死亡之痕的注意力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '分散死亡之痕的注意力' WHERE `ID` = 11532 AND `LogTitle` = '轰炸死亡之痕';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11533,'zhCN','空中攻击必须持续' FROM `quest_template` WHERE `ID` = 11533 AND `LogTitle` IN ('继续空袭','空中攻击必须持续')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '空中攻击必须持续' WHERE `ID` = 11533 AND `LogTitle` = '继续空袭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11536,'zhCN','现在不能停止……' FROM `quest_template` WHERE `ID` = 11536 AND `LogTitle` IN ('不要停下……','现在不能停止……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '现在不能停止……' WHERE `ID` = 11536 AND `LogTitle` = '不要停下……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11537,'zhCN','战斗必须要继续' FROM `quest_template` WHERE `ID` = 11537 AND `LogTitle` IN ('继续作战','战斗必须要继续')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗必须要继续' WHERE `ID` = 11537 AND `LogTitle` = '继续作战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11538,'zhCN','日境军械库的战斗' FROM `quest_template` WHERE `ID` = 11538 AND `LogTitle` IN ('军械库之战','日境军械库的战斗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '日境军械库的战斗' WHERE `ID` = 11538 AND `LogTitle` = '军械库之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11541,'zhCN','干扰绿鳃海岸' FROM `quest_template` WHERE `ID` = 11541 AND `LogTitle` IN ('解救绿鳃奴隶','干扰绿鳃海岸')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '干扰绿鳃海岸' WHERE `ID` = 11541 AND `LogTitle` = '解救绿鳃奴隶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11543,'zhCN','在海岸阻挡敌军' FROM `quest_template` WHERE `ID` = 11543 AND `LogTitle` IN ('拒敌港外','在海岸阻挡敌军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在海岸阻挡敌军' WHERE `ID` = 11543 AND `LogTitle` = '拒敌港外';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11545,'zhCN','慷慨的捐赠' FROM `quest_template` WHERE `ID` = 11545 AND `LogTitle` IN ('仁慈的募捐','慷慨的捐赠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '慷慨的捐赠' WHERE `ID` = 11545 AND `LogTitle` = '仁慈的募捐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11546,'zhCN','开张营业' FROM `quest_template` WHERE `ID` = 11546 AND `LogTitle` IN ('开始营业','开张营业')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '开张营业' WHERE `ID` = 11546 AND `LogTitle` = '开始营业';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11547,'zhCN','了解你的地脉' FROM `quest_template` WHERE `ID` = 11547 AND `LogTitle` IN ('魔网能量线的读数','了解你的地脉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '了解你的地脉' WHERE `ID` = 11547 AND `LogTitle` = '魔网能量线的读数';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11548,'zhCN','你的持续支持' FROM `quest_template` WHERE `ID` = 11548 AND `LogTitle` IN ('鼎力支持','你的持续支持')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你的持续支持' WHERE `ID` = 11548 AND `LogTitle` = '鼎力支持';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11549,'zhCN','高尚的捐款人' FROM `quest_template` WHERE `ID` = 11549 AND `LogTitle` IN ('慷慨的捐赠者','高尚的捐款人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '高尚的捐款人' WHERE `ID` = 11549 AND `LogTitle` = '慷慨的捐赠者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11551,'zhCN','阿格玛司，初始之门' FROM `quest_template` WHERE `ID` = 11551 AND `LogTitle` IN ('第一道屏障，阿加麦斯之门','阿格玛司，初始之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿格玛司，初始之门' WHERE `ID` = 11551 AND `LogTitle` = '第一道屏障，阿加麦斯之门';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11552,'zhCN','洛罕铎，次之门' FROM `quest_template` WHERE `ID` = 11552 AND `LogTitle` IN ('第二道屏障，洛希多尔之门','洛罕铎，次之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '洛罕铎，次之门' WHERE `ID` = 11552 AND `LogTitle` = '第二道屏障，洛希多尔之门';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11553,'zhCN','亚坎努斯，终末之门' FROM `quest_template` WHERE `ID` = 11553 AND `LogTitle` IN ('最后的屏障，埃库尼苏之门','亚坎努斯，终末之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '亚坎努斯，终末之门' WHERE `ID` = 11553 AND `LogTitle` = '最后的屏障，埃库尼苏之门';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11554,'zhCN','在前线的朋友' FROM `quest_template` WHERE `ID` = 11554 AND `LogTitle` IN ('前线的伙伴','在前线的朋友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在前线的朋友' WHERE `ID` = 11554 AND `LogTitle` = '前线的伙伴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11555,'zhCN','被盟友所尊敬' FROM `quest_template` WHERE `ID` = 11555 AND `LogTitle` IN ('盟友的尊敬','被盟友所尊敬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '被盟友所尊敬' WHERE `ID` = 11555 AND `LogTitle` = '盟友的尊敬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11556,'zhCN','战场上的崇敬' FROM `quest_template` WHERE `ID` = 11556 AND `LogTitle` IN ('战友的景仰','战场上的崇敬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战场上的崇敬' WHERE `ID` = 11556 AND `LogTitle` = '战友的景仰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11558,'zhCN','危险的爱' FROM `quest_template` WHERE `ID` = 11558 AND `LogTitle` IN ('危险的爱情','危险的爱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '危险的爱' WHERE `ID` = 11558 AND `LogTitle` = '危险的爱情';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11559,'zhCN','冬鳍交易' FROM `quest_template` WHERE `ID` = 11559 AND `LogTitle` IN ('冬鳞鱼人的贸易','冬鳍交易')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冬鳍交易' WHERE `ID` = 11559 AND `LogTitle` = '冬鳞鱼人的贸易';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11560,'zhCN','喔不，蝌蚪!' FROM `quest_template` WHERE `ID` = 11560 AND `LogTitle` IN ('救救蝌蚪！','喔不，蝌蚪!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喔不，蝌蚪!' WHERE `ID` = 11560 AND `LogTitle` = '救救蝌蚪！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11562,'zhCN','我被我的清洁工勒索' FROM `quest_template` WHERE `ID` = 11562 AND `LogTitle` IN ('我被敲竹杠了！','我被我的清洁工勒索')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我被我的清洁工勒索' WHERE `ID` = 11562 AND `LogTitle` = '我被敲竹杠了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11564,'zhCN','多汁的虎鲸炖肉' FROM `quest_template` WHERE `ID` = 11564 AND `LogTitle` IN ('美味炖鲸肉','多汁的虎鲸炖肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '多汁的虎鲸炖肉' WHERE `ID` = 11564 AND `LogTitle` = '美味炖鲸肉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11565,'zhCN','备用服装' FROM `quest_template` WHERE `ID` = 11565 AND `LogTitle` IN ('备用的鱼人服','备用服装')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '备用服装' WHERE `ID` = 11565 AND `LogTitle` = '备用的鱼人服';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11566,'zhCN','永不……屈服!' FROM `quest_template` WHERE `ID` = 11566 AND `LogTitle` IN ('决不投降！','永不……屈服!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '永不……屈服!' WHERE `ID` = 11566 AND `LogTitle` = '决不投降！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11567,'zhCN','科瓦迪尔的上古盔甲' FROM `quest_template` WHERE `ID` = 11567 AND `LogTitle` IN ('克瓦迪尔上古甲胄','科瓦迪尔的上古盔甲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '科瓦迪尔的上古盔甲' WHERE `ID` = 11567 AND `LogTitle` = '克瓦迪尔上古甲胄';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11569,'zhCN','钥匙大师俄姆戈茍' FROM `quest_template` WHERE `ID` = 11569 AND `LogTitle` IN ('钥匙管理器呜啦咕噜','钥匙大师俄姆戈茍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '钥匙大师俄姆戈茍' WHERE `ID` = 11569 AND `LogTitle` = '钥匙管理器呜啦咕噜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11570,'zhCN','逃离冬鳍洞窟' FROM `quest_template` WHERE `ID` = 11570 AND `LogTitle` IN ('逃离冬鳞洞穴','逃离冬鳍洞窟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逃离冬鳍洞窟' WHERE `ID` = 11570 AND `LogTitle` = '逃离冬鳞洞穴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11572,'zhCN','回去找阿推克' FROM `quest_template` WHERE `ID` = 11572 AND `LogTitle` IN ('返回阿图伊克身边','回去找阿推克')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回去找阿推克' WHERE `ID` = 11572 AND `LogTitle` = '返回阿图伊克身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11573,'zhCN','卡玛廓的欧弗斯' FROM `quest_template` WHERE `ID` = 11573 AND `LogTitle` IN ('卡玛古的奥弗斯','卡玛廓的欧弗斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡玛廓的欧弗斯' WHERE `ID` = 11573 AND `LogTitle` = '卡玛古的奥弗斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11576,'zhCN','监控裂口:异常裂壁' FROM `quest_template` WHERE `ID` = 11576 AND `LogTitle` IN ('监视裂谷：悬崖异常','监控裂口:异常裂壁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '监控裂口:异常裂壁' WHERE `ID` = 11576 AND `LogTitle` = '监视裂谷：悬崖异常';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11580,'zhCN','亵渎这些火焰!' FROM `quest_template` WHERE `ID` = 11580 AND `LogTitle` IN ('亵渎这团火焰！','亵渎这些火焰!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '亵渎这些火焰!' WHERE `ID` = 11580 AND `LogTitle` = '亵渎这团火焰！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11582,'zhCN','监控裂口:破碎裂隙' FROM `quest_template` WHERE `ID` = 11582 AND `LogTitle` IN ('监视裂谷：峭壁断层','监控裂口:破碎裂隙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '监控裂口:破碎裂隙' WHERE `ID` = 11582 AND `LogTitle` = '监视裂谷：峭壁断层';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11583,'zhCN','荣耀火焰' FROM `quest_template` WHERE `ID` = 11583 AND `LogTitle` IN ('祭拜这团火焰','荣耀火焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '荣耀火焰' WHERE `ID` = 11583 AND `LogTitle` = '祭拜这团火焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11587,'zhCN','劫狱' FROM `quest_template` WHERE `ID` = 11587 AND `LogTitle` IN ('越狱','劫狱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '劫狱' WHERE `ID` = 11587 AND `LogTitle` = '越狱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11591,'zhCN','向钢颚商队回报' FROM `quest_template` WHERE `ID` = 11591 AND `LogTitle` IN ('钢腭的车队','向钢颚商队回报')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向钢颚商队回报' WHERE `ID` = 11591 AND `LogTitle` = '钢腭的车队';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11592,'zhCN','我们进攻!' FROM `quest_template` WHERE `ID` = 11592 AND `LogTitle` IN ('攻击！','我们进攻!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我们进攻!' WHERE `ID` = 11592 AND `LogTitle` = '攻击！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11593,'zhCN','可敬的死者' FROM `quest_template` WHERE `ID` = 11593 AND `LogTitle` IN ('亡者的尊严','可敬的死者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可敬的死者' WHERE `ID` = 11593 AND `LogTitle` = '亡者的尊严';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11598,'zhCN','夺回力石矿场' FROM `quest_template` WHERE `ID` = 11598 AND `LogTitle` IN ('夺回巨石采掘场','夺回力石矿场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '夺回力石矿场' WHERE `ID` = 11598 AND `LogTitle` = '夺回巨石采掘场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11600,'zhCN','已故的威廉·爱勒顿' FROM `quest_template` WHERE `ID` = 11600 AND `LogTitle` IN ('威廉·奥雷顿之死','已故的威廉·爱勒顿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '已故的威廉·爱勒顿' WHERE `ID` = 11600 AND `LogTitle` = '威廉·奥雷顿之死';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11602,'zhCN','切断来源' FROM `quest_template` WHERE `ID` = 11602 AND `LogTitle` IN ('切断虫源','切断来源')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '切断来源' WHERE `ID` = 11602 AND `LogTitle` = '切断虫源';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11603,'zhCN','酒后吐真言' FROM `quest_template` WHERE `ID` = 11603 AND `LogTitle` IN ('酒中的真相','酒后吐真言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '酒后吐真言' WHERE `ID` = 11603 AND `LogTitle` = '酒中的真相';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11605,'zhCN','尊荣的先祖' FROM `quest_template` WHERE `ID` = 11605 AND `LogTitle` IN ('海象人的先祖','尊荣的先祖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '尊荣的先祖' WHERE `ID` = 11605 AND `LogTitle` = '海象人的先祖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11606,'zhCN','耐心正是我们不需要的美德' FROM `quest_template` WHERE `ID` = 11606 AND `LogTitle` IN ('耐心是我们不需要的美德','耐心正是我们不需要的美德')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '耐心正是我们不需要的美德' WHERE `ID` = 11606 AND `LogTitle` = '耐心是我们不需要的美德';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11607,'zhCN','迷失的灵魂' FROM `quest_template` WHERE `ID` = 11607 AND `LogTitle` IN ('失落的灵魂','迷失的灵魂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '迷失的灵魂' WHERE `ID` = 11607 AND `LogTitle` = '失落的灵魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11608,'zhCN','把那些蟑螂埋起来!' FROM `quest_template` WHERE `ID` = 11608 AND `LogTitle` IN ('活埋了那些蟑螂！','把那些蟑螂埋起来!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '把那些蟑螂埋起来!' WHERE `ID` = 11608 AND `LogTitle` = '活埋了那些蟑螂！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11610,'zhCN','引领先祖返家' FROM `quest_template` WHERE `ID` = 11610 AND `LogTitle` IN ('先祖的回归','引领先祖返家')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '引领先祖返家' WHERE `ID` = 11610 AND `LogTitle` = '先祖的回归';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11611,'zhCN','被天谴军抓走' FROM `quest_template` WHERE `ID` = 11611 AND `LogTitle` IN ('被掠走的苦工','被天谴军抓走')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '被天谴军抓走' WHERE `ID` = 11611 AND `LogTitle` = '被掠走的苦工';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11612,'zhCN','收复矿场' FROM `quest_template` WHERE `ID` = 11612 AND `LogTitle` IN ('夺回采掘场','收复矿场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '收复矿场' WHERE `ID` = 11612 AND `LogTitle` = '夺回采掘场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11613,'zhCN','卡鲁克的誓约' FROM `quest_template` WHERE `ID` = 11613 AND `LogTitle` IN ('卡鲁克的誓言','卡鲁克的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡鲁克的誓约' WHERE `ID` = 11613 AND `LogTitle` = '卡鲁克的誓言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11614,'zhCN','没说出口的事实' FROM `quest_template` WHERE `ID` = 11614 AND `LogTitle` IN ('隐藏的真相','没说出口的事实')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '没说出口的事实' WHERE `ID` = 11614 AND `LogTitle` = '隐藏的真相';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11615,'zhCN','奈幽巴秘密' FROM `quest_template` WHERE `ID` = 11615 AND `LogTitle` IN ('尼鲁巴尔的秘密','奈幽巴秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奈幽巴秘密' WHERE `ID` = 11615 AND `LogTitle` = '尼鲁巴尔的秘密';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11616,'zhCN','传信给地狱吼' FROM `quest_template` WHERE `ID` = 11616 AND `LogTitle` IN ('通知地狱咆哮','传信给地狱吼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '传信给地狱吼' WHERE `ID` = 11616 AND `LogTitle` = '通知地狱咆哮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11617,'zhCN','阻碍他们的逃脱' FROM `quest_template` WHERE `ID` = 11617 AND `LogTitle` IN ('别让他们逃了！','阻碍他们的逃脱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阻碍他们的逃脱' WHERE `ID` = 11617 AND `LogTitle` = '别让他们逃了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11618,'zhCN','援军到来……' FROM `quest_template` WHERE `ID` = 11618 AND `LogTitle` IN ('增援来了……','援军到来……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '援军到来……' WHERE `ID` = 11618 AND `LogTitle` = '增援来了……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11619,'zhCN','‘残酷’加迈尔' FROM `quest_template` WHERE `ID` = 11619 AND `LogTitle` IN ('残忍的贾梅尔','‘残酷’加迈尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘残酷’加迈尔' WHERE `ID` = 11619 AND `LogTitle` = '残忍的贾梅尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11621,'zhCN','莱维罗希的石板' FROM `quest_template` WHERE `ID` = 11621 AND `LogTitle` IN ('利维洛斯石板','莱维罗希的石板')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '莱维罗希的石板' WHERE `ID` = 11621 AND `LogTitle` = '利维洛斯石板';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11622,'zhCN','裂鞭的秘密' FROM `quest_template` WHERE `ID` = 11622 AND `LogTitle` IN ('裂鞭海岸的秘密','裂鞭的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '裂鞭的秘密' WHERE `ID` = 11622 AND `LogTitle` = '裂鞭海岸的秘密';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11623,'zhCN','拜访监管者' FROM `quest_template` WHERE `ID` = 11623 AND `LogTitle` IN ('拜访馆长','拜访监管者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拜访监管者' WHERE `ID` = 11623 AND `LogTitle` = '拜访馆长';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11625,'zhCN','纳兹赞恩的三叉戟' FROM `quest_template` WHERE `ID` = 11625 AND `LogTitle` IN ('纳兹亚的三叉戟','纳兹赞恩的三叉戟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '纳兹赞恩的三叉戟' WHERE `ID` = 11625 AND `LogTitle` = '纳兹亚的三叉戟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11626,'zhCN','特使' FROM `quest_template` WHERE `ID` = 11626 AND `LogTitle` IN ('使者','特使')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特使' WHERE `ID` = 11626 AND `LogTitle` = '使者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11629,'zhCN','回去找灵语者' FROM `quest_template` WHERE `ID` = 11629 AND `LogTitle` IN ('返回灵语者身边','回去找灵语者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回去找灵语者' WHERE `ID` = 11629 AND `LogTitle` = '返回灵语者身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11630,'zhCN','恶土' FROM `quest_template` WHERE `ID` = 11630 AND `LogTitle` IN ('腐化的土地','恶土')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恶土' WHERE `ID` = 11630 AND `LogTitle` = '腐化的土地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11631,'zhCN','风之幻象' FROM `quest_template` WHERE `ID` = 11631 AND `LogTitle` IN ('空气的幻象','风之幻象')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风之幻象' WHERE `ID` = 11631 AND `LogTitle` = '空气的幻象';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11633,'zhCN','混入其中' FROM `quest_template` WHERE `ID` = 11633 AND `LogTitle` IN ('乔装潜入','混入其中')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '混入其中' WHERE `ID` = 11633 AND `LogTitle` = '乔装潜入';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11635,'zhCN','先知厉行者之灵' FROM `quest_template` WHERE `ID` = 11635 AND `LogTitle` IN ('先知格雷姆沃克之魂','先知厉行者之灵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '先知厉行者之灵' WHERE `ID` = 11635 AND `LogTitle` = '先知格雷姆沃克之魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11636,'zhCN','魔法飞毯骑乘' FROM `quest_template` WHERE `ID` = 11636 AND `LogTitle` IN ('魔法飞毯','魔法飞毯骑乘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '魔法飞毯骑乘' WHERE `ID` = 11636 AND `LogTitle` = '魔法飞毯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11637,'zhCN','卡甘尼苏' FROM `quest_template` WHERE `ID` = 11637 AND `LogTitle` IN ('卡加尼舒','卡甘尼苏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡甘尼苏' WHERE `ID` = 11637 AND `LogTitle` = '卡加尼舒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11639,'zhCN','向玛格默斯报仇' FROM `quest_template` WHERE `ID` = 11639 AND `LogTitle` IN ('向犸格莫斯复仇','向玛格默斯报仇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向玛格默斯报仇' WHERE `ID` = 11639 AND `LogTitle` = '向犸格莫斯复仇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11641,'zhCN','英勇一击' FROM `quest_template` WHERE `ID` = 11641 AND `LogTitle` IN ('勇猛的进攻','英勇一击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英勇一击' WHERE `ID` = 11641 AND `LogTitle` = '勇猛的进攻';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11642,'zhCN','坦克可不会自我修复' FROM `quest_template` WHERE `ID` = 11642 AND `LogTitle` IN ('坦克可不会自己修好！','坦克可不会自我修复')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '坦克可不会自我修复' WHERE `ID` = 11642 AND `LogTitle` = '坦克可不会自己修好！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11643,'zhCN','莫布的气动式坦克外钻模夹具' FROM `quest_template` WHERE `ID` = 11643 AND `LogTitle` IN ('莫布的坦克零件气动装配器','莫布的气动式坦克外钻模夹具')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '莫布的气动式坦克外钻模夹具' WHERE `ID` = 11643 AND `LogTitle` = '莫布的坦克零件气动装配器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11644,'zhCN','超强力金属板!' FROM `quest_template` WHERE `ID` = 11644 AND `LogTitle` IN ('超强度金属板！','超强力金属板!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '超强力金属板!' WHERE `ID` = 11644 AND `LogTitle` = '超强度金属板！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11645,'zhCN','肮脏、发臭的极地狗头人!' FROM `quest_template` WHERE `ID` = 11645 AND `LogTitle` IN ('恶心的北地狗头人！','肮脏、发臭的极地狗头人!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '肮脏、发臭的极地狗头人!' WHERE `ID` = 11645 AND `LogTitle` = '恶心的北地狗头人！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11647,'zhCN','中和大锅' FROM `quest_template` WHERE `ID` = 11647 AND `LogTitle` IN ('中和瘟疫之锅','中和大锅')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '中和大锅' WHERE `ID` = 11647 AND `LogTitle` = '中和瘟疫之锅';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11649,'zhCN','狂怒微粒' FROM `quest_template` WHERE `ID` = 11649 AND `LogTitle` IN ('风暴微粒','狂怒微粒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狂怒微粒' WHERE `ID` = 11649 AND `LogTitle` = '风暴微粒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11650,'zhCN','只要再几样东西……' FROM `quest_template` WHERE `ID` = 11650 AND `LogTitle` IN ('还要一些东西……','只要再几样东西……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '只要再几样东西……' WHERE `ID` = 11650 AND `LogTitle` = '还要一些东西……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11652,'zhCN','纳森平原' FROM `quest_template` WHERE `ID` = 11652 AND `LogTitle` IN ('纳萨姆平原','纳森平原')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '纳森平原' WHERE `ID` = 11652 AND `LogTitle` = '纳萨姆平原';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11653,'zhCN','哈…你现在可没那么大啰!' FROM `quest_template` WHERE `ID` = 11653 AND `LogTitle` IN ('大块头','哈…你现在可没那么大啰!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '哈…你现在可没那么大啰!' WHERE `ID` = 11653 AND `LogTitle` = '大块头';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11655,'zhCN','进入迷雾' FROM `quest_template` WHERE `ID` = 11655 AND `LogTitle` IN ('深入迷雾','进入迷雾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进入迷雾' WHERE `ID` = 11655 AND `LogTitle` = '深入迷雾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11657,'zhCN','接住火炬' FROM `quest_template` WHERE `ID` = 11657 AND `LogTitle` IN ('接火炬','接住火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '接住火炬' WHERE `ID` = 11657 AND `LogTitle` = '接火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11659,'zhCN','粉碎宝珠!' FROM `quest_template` WHERE `ID` = 11659 AND `LogTitle` IN ('击碎宝珠！','粉碎宝珠!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '粉碎宝珠!' WHERE `ID` = 11659 AND `LogTitle` = '击碎宝珠！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11660,'zhCN','上古海员号角' FROM `quest_template` WHERE `ID` = 11660 AND `LogTitle` IN ('古代水手的号角','上古海员号角')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '上古海员号角' WHERE `ID` = 11660 AND `LogTitle` = '古代水手的号角';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11661,'zhCN','‘舵手’欧拉布斯' FROM `quest_template` WHERE `ID` = 11661 AND `LogTitle` IN ('舵手奥拉布斯','‘舵手’欧拉布斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘舵手’欧拉布斯' WHERE `ID` = 11661 AND `LogTitle` = '舵手奥拉布斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11664,'zhCN','逃出迷雾' FROM `quest_template` WHERE `ID` = 11664 AND `LogTitle` IN ('逃离迷雾','逃出迷雾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逃出迷雾' WHERE `ID` = 11664 AND `LogTitle` = '逃离迷雾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11665,'zhCN','城里的鳄鱼' FROM `quest_template` WHERE `ID` = 11665 AND `LogTitle` IN ('城中的鳄鱼','城里的鳄鱼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '城里的鳄鱼' WHERE `ID` = 11665 AND `LogTitle` = '城中的鳄鱼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11670,'zhCN','真的是兽人做的!' FROM `quest_template` WHERE `ID` = 11670 AND `LogTitle` IN ('是兽人干的！真的！','真的是兽人做的!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '真的是兽人做的!' WHERE `ID` = 11670 AND `LogTitle` = '是兽人干的！真的！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11671,'zhCN','和时间赛跑' FROM `quest_template` WHERE `ID` = 11671 AND `LogTitle` IN ('与时间赛跑','和时间赛跑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '和时间赛跑' WHERE `ID` = 11671 AND `LogTitle` = '与时间赛跑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11672,'zhCN','征募日' FROM `quest_template` WHERE `ID` = 11672 AND `LogTitle` IN ('应征入伍','征募日')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征募日' WHERE `ID` = 11672 AND `LogTitle` = '应征入伍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11673,'zhCN','快把我弄出去!' FROM `quest_template` WHERE `ID` = 11673 AND `LogTitle` IN ('带我出去！','快把我弄出去!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '快把我弄出去!' WHERE `ID` = 11673 AND `LogTitle` = '带我出去！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11675,'zhCN','合宜的死' FROM `quest_template` WHERE `ID` = 11675 AND `LogTitle` IN ('死亡的解脱','合宜的死')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '合宜的死' WHERE `ID` = 11675 AND `LogTitle` = '死亡的解脱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11676,'zhCN','慈悲的自由' FROM `quest_template` WHERE `ID` = 11676 AND `LogTitle` IN ('慈悲为怀','慈悲的自由')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '慈悲的自由' WHERE `ID` = 11676 AND `LogTitle` = '慈悲为怀';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11678,'zhCN','寻找鬃角' FROM `quest_template` WHERE `ID` = 11678 AND `LogTitle` IN ('找到萨安·钢角','寻找鬃角')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找鬃角' WHERE `ID` = 11678 AND `LogTitle` = '找到萨安·钢角';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11680,'zhCN','起飞' FROM `quest_template` WHERE `ID` = 11680 AND `LogTitle` IN ('准备飞翔','起飞')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '起飞' WHERE `ID` = 11680 AND `LogTitle` = '准备飞翔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11681,'zhCN','解救伊娃诺' FROM `quest_template` WHERE `ID` = 11681 AND `LogTitle` IN ('营救艾瓦诺尔','解救伊娃诺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解救伊娃诺' WHERE `ID` = 11681 AND `LogTitle` = '营救艾瓦诺尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11683,'zhCN','坠毁的亡域' FROM `quest_template` WHERE `ID` = 11683 AND `LogTitle` IN ('坠落的浮空城','坠毁的亡域')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '坠毁的亡域' WHERE `ID` = 11683 AND `LogTitle` = '坠落的浮空城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11684,'zhCN','侦察排水口' FROM `quest_template` WHERE `ID` = 11684 AND `LogTitle` IN ('侦查虫孔','侦察排水口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '侦察排水口' WHERE `ID` = 11684 AND `LogTitle` = '侦查虫孔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11687,'zhCN','博士与巫妖领主' FROM `quest_template` WHERE `ID` = 11687 AND `LogTitle` IN ('博士和巫妖领主','博士与巫妖领主')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '博士与巫妖领主' WHERE `ID` = 11687 AND `LogTitle` = '博士和巫妖领主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11688,'zhCN','该死的不洁猪只' FROM `quest_template` WHERE `ID` = 11688 AND `LogTitle` IN ('该死的猪','该死的不洁猪只')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '该死的不洁猪只' WHERE `ID` = 11688 AND `LogTitle` = '该死的猪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11690,'zhCN','带它们活着回来' FROM `quest_template` WHERE `ID` = 11690 AND `LogTitle` IN ('把它们活着带回去','带它们活着回来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '带它们活着回来' WHERE `ID` = 11690 AND `LogTitle` = '把它们活着带回去';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11691,'zhCN','召唤艾胡恩' FROM `quest_template` WHERE `ID` = 11691 AND `LogTitle` IN ('召唤埃霍恩','召唤艾胡恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '召唤艾胡恩' WHERE `ID` = 11691 AND `LogTitle` = '召唤埃霍恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11692,'zhCN','找出碧西' FROM `quest_template` WHERE `ID` = 11692 AND `LogTitle` IN ('寻找比希','找出碧西')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '找出碧西' WHERE `ID` = 11692 AND `LogTitle` = '寻找比希';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11693,'zhCN','喔太好了…染疫猛玛像人!' FROM `quest_template` WHERE `ID` = 11693 AND `LogTitle` IN ('好极了……天灾猛犸人！','喔太好了…染疫猛玛像人!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喔太好了…染疫猛玛像人!' WHERE `ID` = 11693 AND `LogTitle` = '好极了……天灾猛犸人！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11694,'zhCN','洞穴里的古怪' FROM `quest_template` WHERE `ID` = 11694 AND `LogTitle` IN ('山洞中的瘟疫','洞穴里的古怪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '洞穴里的古怪' WHERE `ID` = 11694 AND `LogTitle` = '山洞中的瘟疫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11695,'zhCN','元素之怒号角' FROM `quest_template` WHERE `ID` = 11695 AND `LogTitle` IN ('元素愤怒号角','元素之怒号角')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '元素之怒号角' WHERE `ID` = 11695 AND `LogTitle` = '元素愤怒号角';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11696,'zhCN','艾胡恩就在这里!' FROM `quest_template` WHERE `ID` = 11696 AND `LogTitle` IN ('埃霍恩就在这里！','艾胡恩就在这里!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾胡恩就在这里!' WHERE `ID` = 11696 AND `LogTitle` = '埃霍恩就在这里！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11697,'zhCN','糟糕，汀基跑进了亡域!' FROM `quest_template` WHERE `ID` = 11697 AND `LogTitle` IN ('丁奇跑进浮空城了！','糟糕，汀基跑进了亡域!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '糟糕，汀基跑进了亡域!' WHERE `ID` = 11697 AND `LogTitle` = '丁奇跑进浮空城了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11698,'zhCN','不如彻底消灭天谴军团' FROM `quest_template` WHERE `ID` = 11698 AND `LogTitle` IN ('顺便清理天灾士兵','不如彻底消灭天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不如彻底消灭天谴军团' WHERE `ID` = 11698 AND `LogTitle` = '顺便清理天灾士兵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11699,'zhCN','我被困在这个该死的笼子…不过关不了太久了!' FROM `quest_template` WHERE `ID` = 11699 AND `LogTitle` IN ('我被困在笼子里了……','我被困在这个该死的笼子…不过关不了太久了!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我被困在这个该死的笼子…不过关不了太久了!' WHERE `ID` = 11699 AND `LogTitle` = '我被困在笼子里了……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11700,'zhCN','通知碧西' FROM `quest_template` WHERE `ID` = 11700 AND `LogTitle` IN ('通知比希','通知碧西')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '通知碧西' WHERE `ID` = 11700 AND `LogTitle` = '通知比希';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11701,'zhCN','回到简易机场' FROM `quest_template` WHERE `ID` = 11701 AND `LogTitle` IN ('返回机场','回到简易机场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回到简易机场' WHERE `ID` = 11701 AND `LogTitle` = '返回机场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11702,'zhCN','莫戈莫戈大王' FROM `quest_template` WHERE `ID` = 11702 AND `LogTitle` IN ('国王姆嘎姆嘎','莫戈莫戈大王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '莫戈莫戈大王' WHERE `ID` = 11702 AND `LogTitle` = '国王姆嘎姆嘎';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11703,'zhCN','去找盖特利' FROM `quest_template` WHERE `ID` = 11703 AND `LogTitle` IN ('暗影密探盖特莱','去找盖特利')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '去找盖特利' WHERE `ID` = 11703 AND `LogTitle` = '暗影密探盖特莱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11704,'zhCN','莫戈莫戈大王' FROM `quest_template` WHERE `ID` = 11704 AND `LogTitle` IN ('国王姆嘎姆嘎','莫戈莫戈大王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '莫戈莫戈大王' WHERE `ID` = 11704 AND `LogTitle` = '国王姆嘎姆嘎';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11706,'zhCN','崩坏' FROM `quest_template` WHERE `ID` = 11706 AND `LogTitle` IN ('天崩地裂','崩坏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '崩坏' WHERE `ID` = 11706 AND `LogTitle` = '天崩地裂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11708,'zhCN','机械地精' FROM `quest_template` WHERE `ID` = 11708 AND `LogTitle` IN ('机械侏儒','机械地精')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '机械地精' WHERE `ID` = 11708 AND `LogTitle` = '机械侏儒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11710,'zhCN','这个运输是怎么回事?' FROM `quest_template` WHERE `ID` = 11710 AND `LogTitle` IN ('转换器怎么了？','这个运输是怎么回事?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '这个运输是怎么回事?' WHERE `ID` = 11710 AND `LogTitle` = '转换器怎么了？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11711,'zhCN','胆小鬼货运…30分钟内送达否则免费' FROM `quest_template` WHERE `ID` = 11711 AND `LogTitle` IN ('逃兵快递，30分钟送到否则免费','胆小鬼货运…30分钟内送达否则免费')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '胆小鬼货运…30分钟内送达否则免费' WHERE `ID` = 11711 AND `LogTitle` = '逃兵快递，30分钟送到否则免费';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11712,'zhCN','逆转诅咒' FROM `quest_template` WHERE `ID` = 11712 AND `LogTitle` IN ('物质转换注射器','逆转诅咒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逆转诅咒' WHERE `ID` = 11712 AND `LogTitle` = '物质转换注射器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11713,'zhCN','侦察排水口' FROM `quest_template` WHERE `ID` = 11713 AND `LogTitle` IN ('侦查虫孔','侦察排水口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '侦察排水口' WHERE `ID` = 11713 AND `LogTitle` = '侦查虫孔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11716,'zhCN','不可思议的血孢' FROM `quest_template` WHERE `ID` = 11716 AND `LogTitle` IN ('奇妙的血孢','不可思议的血孢')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不可思议的血孢' WHERE `ID` = 11716 AND `LogTitle` = '奇妙的血孢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11717,'zhCN','花粉来源' FROM `quest_template` WHERE `ID` = 11717 AND `LogTitle` IN ('授粉的巨蛾','花粉来源')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '花粉来源' WHERE `ID` = 11717 AND `LogTitle` = '授粉的巨蛾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11718,'zhCN','长毛象外皮机器人' FROM `quest_template` WHERE `ID` = 11718 AND `LogTitle` IN ('猛犸的毛皮','长毛象外皮机器人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '长毛象外皮机器人' WHERE `ID` = 11718 AND `LogTitle` = '猛犸的毛皮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11721,'zhCN','‘折磨者’甘默斯拉' FROM `quest_template` WHERE `ID` = 11721 AND `LogTitle` IN ('折磨者迦莫斯拉','‘折磨者’甘默斯拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘折磨者’甘默斯拉' WHERE `ID` = 11721 AND `LogTitle` = '折磨者迦莫斯拉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11723,'zhCN','部署摇震器' FROM `quest_template` WHERE `ID` = 11723 AND `LogTitle` IN ('天摇地动！','部署摇震器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '部署摇震器' WHERE `ID` = 11723 AND `LogTitle` = '天摇地动！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11724,'zhCN','巨大蛾蛋卷?' FROM `quest_template` WHERE `ID` = 11724 AND `LogTitle` IN ('巨大的蛾卵','巨大蛾蛋卷?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巨大蛾蛋卷?' WHERE `ID` = 11724 AND `LogTitle` = '巨大的蛾卵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11725,'zhCN','寻找驾驶员尾旋' FROM `quest_template` WHERE `ID` = 11725 AND `LogTitle` IN ('寻找“尾旋”','寻找驾驶员尾旋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找驾驶员尾旋' WHERE `ID` = 11725 AND `LogTitle` = '寻找“尾旋”';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11726,'zhCN','有点辣' FROM `quest_template` WHERE `ID` = 11726 AND `LogTitle` IN ('一点辣椒','有点辣')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有点辣' WHERE `ID` = 11726 AND `LogTitle` = '一点辣椒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11728,'zhCN','狼便便' FROM `quest_template` WHERE `ID` = 11728 AND `LogTitle` IN ('狼的排泄物','狼便便')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狼便便' WHERE `ID` = 11728 AND `LogTitle` = '狼的排泄物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11729,'zhCN','超音波式螺丝起子' FROM `quest_template` WHERE `ID` = 11729 AND `LogTitle` IN ('超声波螺丝刀','超音波式螺丝起子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '超音波式螺丝起子' WHERE `ID` = 11729 AND `LogTitle` = '超声波螺丝刀';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11730,'zhCN','主人与仆从' FROM `quest_template` WHERE `ID` = 11730 AND `LogTitle` IN ('主与仆','主人与仆从')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '主人与仆从' WHERE `ID` = 11730 AND `LogTitle` = '主与仆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11731,'zhCN','投掷火炬' FROM `quest_template` WHERE `ID` = 11731 AND `LogTitle` IN ('扔火炬','投掷火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '投掷火炬' WHERE `ID` = 11731 AND `LogTitle` = '扔火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11733,'zhCN','横越裂缝' FROM `quest_template` WHERE `ID` = 11733 AND `LogTitle` IN ('飞越裂谷','横越裂缝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '横越裂缝' WHERE `ID` = 11733 AND `LogTitle` = '飞越裂谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11788,'zhCN','左转松，右转紧' FROM `quest_template` WHERE `ID` = 11788 AND `LogTitle` IN ('左膀右臂','左转松，右转紧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '左转松，右转紧' WHERE `ID` = 11788 AND `LogTitle` = '左膀右臂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11789,'zhCN','需要帮助的士兵' FROM `quest_template` WHERE `ID` = 11789 AND `LogTitle` IN ('急需帮助的士兵','需要帮助的士兵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '需要帮助的士兵' WHERE `ID` = 11789 AND `LogTitle` = '急需帮助的士兵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11790,'zhCN','教徒内奸' FROM `quest_template` WHERE `ID` = 11790 AND `LogTitle` IN ('隐藏的诅咒教徒','教徒内奸')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '教徒内奸' WHERE `ID` = 11790 AND `LogTitle` = '隐藏的诅咒教徒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11791,'zhCN','通知阿尔洛斯' FROM `quest_template` WHERE `ID` = 11791 AND `LogTitle` IN ('通知阿洛斯','通知阿尔洛斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '通知阿尔洛斯' WHERE `ID` = 11791 AND `LogTitle` = '通知阿洛斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11793,'zhCN','进一步的调查' FROM `quest_template` WHERE `ID` = 11793 AND `LogTitle` IN ('继续调查','进一步的调查')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进一步的调查' WHERE `ID` = 11793 AND `LogTitle` = '继续调查';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11795,'zhCN','紧急状况协定:章节8.2，段落C' FROM `quest_template` WHERE `ID` = 11795 AND `LogTitle` IN ('紧急情况守则：第8章，第2节，第3段','紧急状况协定:章节8.2，段落C')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '紧急状况协定:章节8.2，段落C' WHERE `ID` = 11795 AND `LogTitle` = '紧急情况守则：第8章，第2节，第3段';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11796,'zhCN','紧急状况协定:章节8.2，段落D' FROM `quest_template` WHERE `ID` = 11796 AND `LogTitle` IN ('紧急情况守则：第8章，第2节，第4段','紧急状况协定:章节8.2，段落D')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '紧急状况协定:章节8.2，段落D' WHERE `ID` = 11796 AND `LogTitle` = '紧急情况守则：第8章，第2节，第4段';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11865,'zhCN','不宜死亡' FROM `quest_template` WHERE `ID` = 11865 AND `LogTitle` IN ('死不足惜','不宜死亡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不宜死亡' WHERE `ID` = 11865 AND `LogTitle` = '死不足惜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11866,'zhCN','吾敌之耳' FROM `quest_template` WHERE `ID` = 11866 AND `LogTitle` IN ('敌人的耳环','吾敌之耳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '吾敌之耳' WHERE `ID` = 11866 AND `LogTitle` = '敌人的耳环';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11867,'zhCN','耳朵，永远都不够……' FROM `quest_template` WHERE `ID` = 11867 AND `LogTitle` IN ('更多耳环……','耳朵，永远都不够……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '耳朵，永远都不够……' WHERE `ID` = 11867 AND `LogTitle` = '更多耳环……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11869,'zhCN','跟蚌壳一样开心' FROM `quest_template` WHERE `ID` = 11869 AND `LogTitle` IN ('欢乐的蚌壳','跟蚌壳一样开心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '跟蚌壳一样开心' WHERE `ID` = 11869 AND `LogTitle` = '欢乐的蚌壳';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11872,'zhCN','恶劣的蚌壳大师' FROM `quest_template` WHERE `ID` = 11872 AND `LogTitle` IN ('罪恶的蛤蜊主宰……','恶劣的蚌壳大师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恶劣的蚌壳大师' WHERE `ID` = 11872 AND `LogTitle` = '罪恶的蛤蜊主宰……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11876,'zhCN','帮助那些无力自救者' FROM `quest_template` WHERE `ID` = 11876 AND `LogTitle` IN ('帮助弱小','帮助那些无力自救者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '帮助那些无力自救者' WHERE `ID` = 11876 AND `LogTitle` = '帮助弱小';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11878,'zhCN','库诺克知道' FROM `quest_template` WHERE `ID` = 11878 AND `LogTitle` IN ('库诺克的智慧','库诺克知道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '库诺克知道' WHERE `ID` = 11878 AND `LogTitle` = '库诺克的智慧';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11879,'zhCN','‘长毛象摧毁者’卡乌' FROM `quest_template` WHERE `ID` = 11879 AND `LogTitle` IN ('猛犸毁灭者卡奥','‘长毛象摧毁者’卡乌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘长毛象摧毁者’卡乌' WHERE `ID` = 11879 AND `LogTitle` = '猛犸毁灭者卡奥';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11883,'zhCN','火舞?' FROM `quest_template` WHERE `ID` = 11883 AND `LogTitle` IN ('火焰的舞蹈？','火舞?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '火舞?' WHERE `ID` = 11883 AND `LogTitle` = '火焰的舞蹈？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11884,'zhCN','犀牛王尼德…' FROM `quest_template` WHERE `ID` = 11884 AND `LogTitle` IN ('尼达尔，犀牛之王……','犀牛王尼德…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '犀牛王尼德…' WHERE `ID` = 11884 AND `LogTitle` = '尼达尔，犀牛之王……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11886,'zhCN','不寻常的活动' FROM `quest_template` WHERE `ID` = 11886 AND `LogTitle` IN ('反常的活动','不寻常的活动')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不寻常的活动' WHERE `ID` = 11886 AND `LogTitle` = '反常的活动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11887,'zhCN','紧急补给' FROM `quest_template` WHERE `ID` = 11887 AND `LogTitle` IN ('应急的物资','紧急补给')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '紧急补给' WHERE `ID` = 11887 AND `LogTitle` = '应急的物资';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11888,'zhCN','前往坦卡雷村' FROM `quest_template` WHERE `ID` = 11888 AND `LogTitle` IN ('转至牦牛村','前往坦卡雷村')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往坦卡雷村' WHERE `ID` = 11888 AND `LogTitle` = '转至牦牛村';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11889,'zhCN','从天而降的死亡' FROM `quest_template` WHERE `ID` = 11889 AND `LogTitle` IN ('空中的虫子','从天而降的死亡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从天而降的死亡' WHERE `ID` = 11889 AND `LogTitle` = '空中的虫子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11890,'zhCN','他们在搞什么鬼?' FROM `quest_template` WHERE `ID` = 11890 AND `LogTitle` IN ('他们想干什么？','他们在搞什么鬼?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '他们在搞什么鬼?' WHERE `ID` = 11890 AND `LogTitle` = '他们想干什么？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11891,'zhCN','无辜的伪装' FROM `quest_template` WHERE `ID` = 11891 AND `LogTitle` IN ('人畜无害','无辜的伪装')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '无辜的伪装' WHERE `ID` = 11891 AND `LogTitle` = '人畜无害';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11894,'zhCN','拼凑贴补' FROM `quest_template` WHERE `ID` = 11894 AND `LogTitle` IN ('修修补补','拼凑贴补')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拼凑贴补' WHERE `ID` = 11894 AND `LogTitle` = '修修补补';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11895,'zhCN','驾驭风暴' FROM `quest_template` WHERE `ID` = 11895 AND `LogTitle` IN ('风暴的主宰','驾驭风暴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驾驭风暴' WHERE `ID` = 11895 AND `LogTitle` = '风暴的主宰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11896,'zhCN','电击弱点' FROM `quest_template` WHERE `ID` = 11896 AND `LogTitle` IN ('闪电的力量','电击弱点')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '电击弱点' WHERE `ID` = 11896 AND `LogTitle` = '闪电的力量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11899,'zhCN','除咒的灵魂' FROM `quest_template` WHERE `ID` = 11899 AND `LogTitle` IN ('灵魂的解脱','除咒的灵魂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '除咒的灵魂' WHERE `ID` = 11899 AND `LogTitle` = '灵魂的解脱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11902,'zhCN','有毒的证据' FROM `quest_template` WHERE `ID` = 11902 AND `LogTitle` IN ('致命的谷物','有毒的证据')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有毒的证据' WHERE `ID` = 11902 AND `LogTitle` = '致命的谷物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11903,'zhCN','是行动的时候了' FROM `quest_template` WHERE `ID` = 11903 AND `LogTitle` IN ('战斗的时刻','是行动的时候了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '是行动的时候了' WHERE `ID` = 11903 AND `LogTitle` = '战斗的时刻';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11907,'zhCN','副手' FROM `quest_template` WHERE `ID` = 11907 AND `LogTitle` IN ('机械副官','副手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '副手' WHERE `ID` = 11907 AND `LogTitle` = '机械副官';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11909,'zhCN','打败齿轮大师' FROM `quest_template` WHERE `ID` = 11909 AND `LogTitle` IN ('击败机甲专家','打败齿轮大师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '打败齿轮大师' WHERE `ID` = 11909 AND `LogTitle` = '击败机甲专家';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11912,'zhCN','为莓发狂' FROM `quest_template` WHERE `ID` = 11912 AND `LogTitle` IN ('冰冷的草莓','为莓发狂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为莓发狂' WHERE `ID` = 11912 AND `LogTitle` = '冰冷的草莓';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11921,'zhCN','投掷更多的火炬' FROM `quest_template` WHERE `ID` = 11921 AND `LogTitle` IN ('继续扔火炬','投掷更多的火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '投掷更多的火炬' WHERE `ID` = 11921 AND `LogTitle` = '继续扔火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11922,'zhCN','投掷火炬' FROM `quest_template` WHERE `ID` = 11922 AND `LogTitle` IN ('扔火炬','投掷火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '投掷火炬' WHERE `ID` = 11922 AND `LogTitle` = '扔火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11923,'zhCN','接住火炬' FROM `quest_template` WHERE `ID` = 11923 AND `LogTitle` IN ('接火炬','接住火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '接住火炬' WHERE `ID` = 11923 AND `LogTitle` = '接火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11924,'zhCN','接住更多的火炬' FROM `quest_template` WHERE `ID` = 11924 AND `LogTitle` IN ('继续接火炬','接住更多的火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '接住更多的火炬' WHERE `ID` = 11924 AND `LogTitle` = '继续接火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11926,'zhCN','投掷更多的火炬' FROM `quest_template` WHERE `ID` = 11926 AND `LogTitle` IN ('继续扔火炬','投掷更多的火炬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '投掷更多的火炬' WHERE `ID` = 11926 AND `LogTitle` = '继续扔火炬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11927,'zhCN','街上的消息' FROM `quest_template` WHERE `ID` = 11927 AND `LogTitle` IN ('坊间的传言','街上的消息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '街上的消息' WHERE `ID` = 11927 AND `LogTitle` = '坊间的传言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11932,'zhCN','懦夫与傻瓜' FROM `quest_template` WHERE `ID` = 11932 AND `LogTitle` IN ('懦夫和蠢货','懦夫与傻瓜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '懦夫与傻瓜' WHERE `ID` = 11932 AND `LogTitle` = '懦夫和蠢货';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11933,'zhCN','盗取艾克索达之焰' FROM `quest_template` WHERE `ID` = 11933 AND `LogTitle` IN ('盗取埃索达的烈焰','盗取艾克索达之焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '盗取艾克索达之焰' WHERE `ID` = 11933 AND `LogTitle` = '盗取埃索达的烈焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11935,'zhCN','盗取银月之焰' FROM `quest_template` WHERE `ID` = 11935 AND `LogTitle` IN ('盗取银月城的烈焰','盗取银月之焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '盗取银月之焰' WHERE `ID` = 11935 AND `LogTitle` = '盗取银月城的烈焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11944,'zhCN','受到包围!' FROM `quest_template` WHERE `ID` = 11944 AND `LogTitle` IN ('我们被包围了！','受到包围!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '受到包围!' WHERE `ID` = 11944 AND `LogTitle` = '我们被包围了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11945,'zhCN','作最坏的打算' FROM `quest_template` WHERE `ID` = 11945 AND `LogTitle` IN ('做最坏的打算','作最坏的打算')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '作最坏的打算' WHERE `ID` = 11945 AND `LogTitle` = '做最坏的打算';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11949,'zhCN','决心一战!' FROM `quest_template` WHERE `ID` = 11949 AND `LogTitle` IN ('战斗到底！','决心一战!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '决心一战!' WHERE `ID` = 11949 AND `LogTitle` = '战斗到底！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11950,'zhCN','穆亚希的智慧' FROM `quest_template` WHERE `ID` = 11950 AND `LogTitle` IN ('穆希特的智慧','穆亚希的智慧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '穆亚希的智慧' WHERE `ID` = 11950 AND `LogTitle` = '穆希特的智慧';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11956,'zhCN','寻找骨匣' FROM `quest_template` WHERE `ID` = 11956 AND `LogTitle` IN ('寻找护命匣','寻找骨匣')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找骨匣' WHERE `ID` = 11956 AND `LogTitle` = '寻找护命匣';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11957,'zhCN','萨拉茍莎的下场' FROM `quest_template` WHERE `ID` = 11957 AND `LogTitle` IN ('莎拉苟萨的末日','萨拉茍莎的下场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨拉茍莎的下场' WHERE `ID` = 11957 AND `LogTitle` = '莎拉苟萨的末日';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11959,'zhCN','杀掉洛根' FROM `quest_template` WHERE `ID` = 11959 AND `LogTitle` IN ('消灭洛根','杀掉洛根')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '杀掉洛根' WHERE `ID` = 11959 AND `LogTitle` = '消灭洛根';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11960,'zhCN','计划未来' FROM `quest_template` WHERE `ID` = 11960 AND `LogTitle` IN ('未来的种子','计划未来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '计划未来' WHERE `ID` = 11960 AND `LogTitle` = '未来的种子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11961,'zhCN','精灵在看照着我们' FROM `quest_template` WHERE `ID` = 11961 AND `LogTitle` IN ('神灵的眷顾','精灵在看照着我们')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '精灵在看照着我们' WHERE `ID` = 11961 AND `LogTitle` = '神灵的眷顾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11963,'zhCN','给远郡的武器' FROM `quest_template` WHERE `ID` = 11963 AND `LogTitle` IN ('给致远郡的武器','给远郡的武器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给远郡的武器' WHERE `ID` = 11963 AND `LogTitle` = '给致远郡的武器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11964,'zhCN','夏日小焦焰的薰香' FROM `quest_template` WHERE `ID` = 11964 AND `LogTitle` IN ('夏季的焚香','夏日小焦焰的薰香')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '夏日小焦焰的薰香' WHERE `ID` = 11964 AND `LogTitle` = '夏季的焚香';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11965,'zhCN','集结!' FROM `quest_template` WHERE `ID` = 11965 AND `LogTitle` IN ('集结的钟声！','集结!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '集结!' WHERE `ID` = 11965 AND `LogTitle` = '集结的钟声！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11966,'zhCN','节庆小焦焰薰香' FROM `quest_template` WHERE `ID` = 11966 AND `LogTitle` IN ('节日的焚香','节庆小焦焰薰香')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '节庆小焦焰薰香' WHERE `ID` = 11966 AND `LogTitle` = '节日的焚香';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11968,'zhCN','局势转变' FROM `quest_template` WHERE `ID` = 11968 AND `LogTitle` IN ('情势扭转','局势转变')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '局势转变' WHERE `ID` = 11968 AND `LogTitle` = '情势扭转';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11970,'zhCN','夏日传说大师' FROM `quest_template` WHERE `ID` = 11970 AND `LogTitle` IN ('节日博学者','夏日传说大师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '夏日传说大师' WHERE `ID` = 11970 AND `LogTitle` = '节日博学者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11971,'zhCN','夏日故事使者' FROM `quest_template` WHERE `ID` = 11971 AND `LogTitle` IN ('节日诗人','夏日故事使者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '夏日故事使者' WHERE `ID` = 11971 AND `LogTitle` = '节日诗人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11972,'zhCN','艾胡恩裂片' FROM `quest_template` WHERE `ID` = 11972 AND `LogTitle` IN ('埃霍恩的碎片','艾胡恩裂片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾胡恩裂片' WHERE `ID` = 11972 AND `LogTitle` = '埃霍恩的碎片';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11975,'zhCN','现在，等我长大…' FROM `quest_template` WHERE `ID` = 11975 AND `LogTitle` IN ('等我长大了……','现在，等我长大…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '现在，等我长大…' WHERE `ID` = 11975 AND `LogTitle` = '等我长大了……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11976,'zhCN','寒冰裂片' FROM `quest_template` WHERE `ID` = 11976 AND `LogTitle` IN ('冰片','寒冰裂片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寒冰裂片' WHERE `ID` = 11976 AND `LogTitle` = '冰片';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11977,'zhCN','坦卡族中的牛头人' FROM `quest_template` WHERE `ID` = 11977 AND `LogTitle` IN ('牦牛人中的牛头人','坦卡族中的牛头人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '坦卡族中的牛头人' WHERE `ID` = 11977 AND `LogTitle` = '牦牛人中的牛头人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11986,'zhCN','破损的日志' FROM `quest_template` WHERE `ID` = 11986 AND `LogTitle` IN ('破损的日记','破损的日志')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破损的日志' WHERE `ID` = 11986 AND `LogTitle` = '破损的日记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11987,'zhCN','zzOLD占卜卡:银色' FROM `quest_template` WHERE `ID` = 11987 AND `LogTitle` IN ('幸运卡片：白银','zzOLD占卜卡:银色')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = 'zzOLD占卜卡:银色' WHERE `ID` = 11987 AND `LogTitle` = '幸运卡片：白银';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11988,'zhCN','符刻拱心石' FROM `quest_template` WHERE `ID` = 11988 AND `LogTitle` IN ('符文钥石','符刻拱心石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '符刻拱心石' WHERE `ID` = 11988 AND `LogTitle` = '符文钥石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11989,'zhCN','休战?' FROM `quest_template` WHERE `ID` = 11989 AND `LogTitle` IN ('停战？','休战?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '休战?' WHERE `ID` = 11989 AND `LogTitle` = '停战？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11992,'zhCN','航海图(Deprecated)' FROM `quest_template` WHERE `ID` = 11992 AND `LogTitle` IN ('海图','航海图(Deprecated)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '航海图(Deprecated)' WHERE `ID` = 11992 AND `LogTitle` = '海图';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11993,'zhCN','符文预言' FROM `quest_template` WHERE `ID` = 11993 AND `LogTitle` IN ('符文中的预言','符文预言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '符文预言' WHERE `ID` = 11993 AND `LogTitle` = '符文中的预言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11995,'zhCN','繁星之眠需要你' FROM `quest_template` WHERE `ID` = 11995 AND `LogTitle` IN ('转至群星之墓','繁星之眠需要你')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '繁星之眠需要你' WHERE `ID` = 11995 AND `LogTitle` = '转至群星之墓';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12002,'zhCN','战斗中的弟兄' FROM `quest_template` WHERE `ID` = 12002 AND `LogTitle` IN ('战斗中的兄弟','战斗中的弟兄')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗中的弟兄' WHERE `ID` = 12002 AND `LogTitle` = '战斗中的兄弟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12003,'zhCN','发掘隧道' FROM `quest_template` WHERE `ID` = 12003 AND `LogTitle` IN ('寻找隧道','发掘隧道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '发掘隧道' WHERE `ID` = 12003 AND `LogTitle` = '寻找隧道';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12009,'zhCN','突凯亚的螃蟹陷阱' FROM `quest_template` WHERE `ID` = 12009 AND `LogTitle` IN ('图尔凯的螃蟹陷阱','突凯亚的螃蟹陷阱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '突凯亚的螃蟹陷阱' WHERE `ID` = 12009 AND `LogTitle` = '图尔凯的螃蟹陷阱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12010,'zhCN','欧隆德的命运' FROM `quest_template` WHERE `ID` = 12010 AND `LogTitle` IN ('奥尔隆德的命运','欧隆德的命运')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '欧隆德的命运' WHERE `ID` = 12010 AND `LogTitle` = '奥尔隆德的命运';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12011,'zhCN','大海问题的征兆' FROM `quest_template` WHERE `ID` = 12011 AND `LogTitle` IN ('大麻烦的征兆','大海问题的征兆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大海问题的征兆' WHERE `ID` = 12011 AND `LogTitle` = '大麻烦的征兆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12012,'zhCN','通知长老' FROM `quest_template` WHERE `ID` = 12012 AND `LogTitle` IN ('通知长者','通知长老')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '通知长老' WHERE `ID` = 12012 AND `LogTitle` = '通知长者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12013,'zhCN','终结阿肯尼玛斯' FROM `quest_template` WHERE `ID` = 12013 AND `LogTitle` IN ('阿坎尼姆斯的终结','终结阿肯尼玛斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '终结阿肯尼玛斯' WHERE `ID` = 12013 AND `LogTitle` = '阿坎尼姆斯的终结';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12017,'zhCN','钩上的肉' FROM `quest_template` WHERE `ID` = 12017 AND `LogTitle` IN ('鱼钩上的肉','钩上的肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '钩上的肉' WHERE `ID` = 12017 AND `LogTitle` = '鱼钩上的肉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12019,'zhCN','最后的仪式' FROM `quest_template` WHERE `ID` = 12019 AND `LogTitle` IN ('最后的义务','最后的仪式')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最后的仪式' WHERE `ID` = 12019 AND `LogTitle` = '最后的义务';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12020,'zhCN','就这么一次，在我酒醉的时候…' FROM `quest_template` WHERE `ID` = 12020 AND `LogTitle` IN ('那次，我喝醉了之后……','就这么一次，在我酒醉的时候…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '就这么一次，在我酒醉的时候…' WHERE `ID` = 12020 AND `LogTitle` = '那次，我喝醉了之后……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12026,'zhCN','破损的日志' FROM `quest_template` WHERE `ID` = 12026 AND `LogTitle` IN ('破损的日记','破损的日志')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破损的日志' WHERE `ID` = 12026 AND `LogTitle` = '破损的日记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12027,'zhCN','软绵绵先生的冒险之旅' FROM `quest_template` WHERE `ID` = 12027 AND `LogTitle` IN ('小毛球的冒险','软绵绵先生的冒险之旅')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '软绵绵先生的冒险之旅' WHERE `ID` = 12027 AND `LogTitle` = '小毛球的冒险';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12028,'zhCN','灵魂洞察' FROM `quest_template` WHERE `ID` = 12028 AND `LogTitle` IN ('灵魂视界','灵魂洞察')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '灵魂洞察' WHERE `ID` = 12028 AND `LogTitle` = '灵魂视界';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12029,'zhCN','烧焦的天谴军' FROM `quest_template` WHERE `ID` = 12029 AND `LogTitle` IN ('净化天灾巨魔','烧焦的天谴军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '烧焦的天谴军' WHERE `ID` = 12029 AND `LogTitle` = '净化天灾巨魔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12030,'zhCN','长者马纳洛亚' FROM `quest_template` WHERE `ID` = 12030 AND `LogTitle` IN ('长者玛纳洛','长者马纳洛亚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '长者马纳洛亚' WHERE `ID` = 12030 AND `LogTitle` = '长者玛纳洛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12031,'zhCN','解放徘徊者' FROM `quest_template` WHERE `ID` = 12031 AND `LogTitle` IN ('解脱和安息','解放徘徊者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解放徘徊者' WHERE `ID` = 12031 AND `LogTitle` = '解脱和安息';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12032,'zhCN','深海晤谈' FROM `quest_template` WHERE `ID` = 12032 AND `LogTitle` IN ('海洋女神','深海晤谈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '深海晤谈' WHERE `ID` = 12032 AND `LogTitle` = '海洋女神';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12033,'zhCN','从西方来的消息' FROM `quest_template` WHERE `ID` = 12033 AND `LogTitle` IN ('萨鲁法尔的信','从西方来的消息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从西方来的消息' WHERE `ID` = 12033 AND `LogTitle` = '萨鲁法尔的信';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12034,'zhCN','胜利在望…' FROM `quest_template` WHERE `ID` = 12034 AND `LogTitle` IN ('胜利将近……','胜利在望…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '胜利在望…' WHERE `ID` = 12034 AND `LogTitle` = '胜利将近……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12036,'zhCN','从阿兹欧-奈幽的深处' FROM `quest_template` WHERE `ID` = 12036 AND `LogTitle` IN ('艾卓-尼鲁布的深渊','从阿兹欧-奈幽的深处')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从阿兹欧-奈幽的深处' WHERE `ID` = 12036 AND `LogTitle` = '艾卓-尼鲁布的深渊';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12037,'zhCN','搜救行动' FROM `quest_template` WHERE `ID` = 12037 AND `LogTitle` IN ('搜寻和营救','搜救行动')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '搜救行动' WHERE `ID` = 12037 AND `LogTitle` = '搜寻和营救';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12043,'zhCN','锈鼻防御' FROM `quest_template` WHERE `ID` = 12043 AND `LogTitle` IN ('诺兹拉斯的防御','锈鼻防御')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '锈鼻防御' WHERE `ID` = 12043 AND `LogTitle` = '诺兹拉斯的防御';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12045,'zhCN','锉冰' FROM `quest_template` WHERE `ID` = 12045 AND `LogTitle` IN ('刨冰','锉冰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '锉冰' WHERE `ID` = 12045 AND `LogTitle` = '刨冰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12046,'zhCN','柔软的弹壳' FROM `quest_template` WHERE `ID` = 12046 AND `LogTitle` IN ('柔软的包装','柔软的弹壳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '柔软的弹壳' WHERE `ID` = 12046 AND `LogTitle` = '柔软的包装';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12050,'zhCN','伐木' FROM `quest_template` WHERE `ID` = 12050 AND `LogTitle` IN ('抢木材','伐木')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伐木' WHERE `ID` = 12050 AND `LogTitle` = '抢木材';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12054,'zhCN','日志解读' FROM `quest_template` WHERE `ID` = 12054 AND `LogTitle` IN ('翻译日记','日志解读')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '日志解读' WHERE `ID` = 12054 AND `LogTitle` = '翻译日记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12055,'zhCN','奇怪的装置' FROM `quest_template` WHERE `ID` = 12055 AND `LogTitle` IN ('奇怪的设备','奇怪的装置')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奇怪的装置' WHERE `ID` = 12055 AND `LogTitle` = '奇怪的设备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12058,'zhCN','符文预言' FROM `quest_template` WHERE `ID` = 12058 AND `LogTitle` IN ('符文中的预言','符文预言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '符文预言' WHERE `ID` = 12058 AND `LogTitle` = '符文中的预言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12059,'zhCN','奇怪的装置' FROM `quest_template` WHERE `ID` = 12059 AND `LogTitle` IN ('奇怪的设备','奇怪的装置')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奇怪的装置' WHERE `ID` = 12059 AND `LogTitle` = '奇怪的设备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12060,'zhCN','投影与计划' FROM `quest_template` WHERE `ID` = 12060 AND `LogTitle` IN ('投影和计划','投影与计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '投影与计划' WHERE `ID` = 12060 AND `LogTitle` = '投影和计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12061,'zhCN','投影与计划' FROM `quest_template` WHERE `ID` = 12061 AND `LogTitle` IN ('投影和计划','投影与计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '投影与计划' WHERE `ID` = 12061 AND `LogTitle` = '投影和计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12062,'zhCN','羞辱寇仁·恐酒' FROM `quest_template` WHERE `ID` = 12062 AND `LogTitle` IN ('侮辱科林·烈酒','羞辱寇仁·恐酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '羞辱寇仁·恐酒' WHERE `ID` = 12062 AND `LogTitle` = '侮辱科林·烈酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12065,'zhCN','海滩上的节点' FROM `quest_template` WHERE `ID` = 12065 AND `LogTitle` IN ('海岸上的魔法焦点','海滩上的节点')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '海滩上的节点' WHERE `ID` = 12065 AND `LogTitle` = '海岸上的魔法焦点';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12066,'zhCN','海滩上的节点' FROM `quest_template` WHERE `ID` = 12066 AND `LogTitle` IN ('海岸上的魔法焦点','海滩上的节点')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '海滩上的节点' WHERE `ID` = 12066 AND `LogTitle` = '海岸上的魔法焦点';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12071,'zhCN','空袭!' FROM `quest_template` WHERE `ID` = 12071 AND `LogTitle` IN ('空中打击！','空袭!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '空袭!' WHERE `ID` = 12071 AND `LogTitle` = '空中打击！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12072,'zhCN','荒兽死定了!' FROM `quest_template` WHERE `ID` = 12072 AND `LogTitle` IN ('该死的荒芜兽！','荒兽死定了!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '荒兽死定了!' WHERE `ID` = 12072 AND `LogTitle` = '该死的荒芜兽！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12073,'zhCN','重击铁矮人' FROM `quest_template` WHERE `ID` = 12073 AND `LogTitle` IN ('“钢铁之子”','重击铁矮人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重击铁矮人' WHERE `ID` = 12073 AND `LogTitle` = '“钢铁之子”';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12074,'zhCN','权衡之下的盟友' FROM `quest_template` WHERE `ID` = 12074 AND `LogTitle` IN ('新的盟友','权衡之下的盟友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '权衡之下的盟友' WHERE `ID` = 12074 AND `LogTitle` = '新的盟友';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12076,'zhCN','肮脏的事情' FROM `quest_template` WHERE `ID` = 12076 AND `LogTitle` IN ('恶心的生意','肮脏的事情')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '肮脏的事情' WHERE `ID` = 12076 AND `LogTitle` = '恶心的生意';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12078,'zhCN','牧虫人' FROM `quest_template` WHERE `ID` = 12078 AND `LogTitle` IN ('抓虫子','牧虫人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '牧虫人' WHERE `ID` = 12078 AND `LogTitle` = '抓虫子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12079,'zhCN','重踏地面' FROM `quest_template` WHERE `ID` = 12079 AND `LogTitle` IN ('践踏大地','重踏地面')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重踏地面' WHERE `ID` = 12079 AND `LogTitle` = '践踏大地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12080,'zhCN','超级大虫' FROM `quest_template` WHERE `ID` = 12080 AND `LogTitle` IN ('冰虫之母','超级大虫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '超级大虫' WHERE `ID` = 12080 AND `LogTitle` = '冰虫之母';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12081,'zhCN','葛夫洛克' FROM `quest_template` WHERE `ID` = 12081 AND `LogTitle` IN ('加弗洛克','葛夫洛克')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '葛夫洛克' WHERE `ID` = 12081 AND `LogTitle` = '加弗洛克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12082,'zhCN','嘟–答–嘟–哒!' FROM `quest_template` WHERE `ID` = 12082 AND `LogTitle` IN ('喔——哒！！','嘟–答–嘟–哒!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '嘟–答–嘟–哒!' WHERE `ID` = 12082 AND `LogTitle` = '喔——哒！！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12083,'zhCN','林地之上' FROM `quest_template` WHERE `ID` = 12083 AND `LogTitle` IN ('森林上空','林地之上')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '林地之上' WHERE `ID` = 12083 AND `LogTitle` = '森林上空';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12084,'zhCN','林地之上' FROM `quest_template` WHERE `ID` = 12084 AND `LogTitle` IN ('森林上空','林地之上')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '林地之上' WHERE `ID` = 12084 AND `LogTitle` = '森林上空';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12085,'zhCN','家书' FROM `quest_template` WHERE `ID` = 12085 AND `LogTitle` IN ('一封家书','家书')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '家书' WHERE `ID` = 12085 AND `LogTitle` = '一封家书';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12088,'zhCN','萨沙理安，死亡骑士' FROM `quest_template` WHERE `ID` = 12088 AND `LogTitle` IN ('死亡骑士萨萨里安','萨沙理安，死亡骑士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨沙理安，死亡骑士' WHERE `ID` = 12088 AND `LogTitle` = '死亡骑士萨萨里安';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12093,'zhCN','强制符文' FROM `quest_template` WHERE `ID` = 12093 AND `LogTitle` IN ('压制符文','强制符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '强制符文' WHERE `ID` = 12093 AND `LogTitle` = '压制符文';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12094,'zhCN','潜在的力量' FROM `quest_template` WHERE `ID` = 12094 AND `LogTitle` IN ('潜在的能量','潜在的力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '潜在的力量' WHERE `ID` = 12094 AND `LogTitle` = '潜在的能量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12097,'zhCN','萨拉丝婥，北方灾厄' FROM `quest_template` WHERE `ID` = 12097 AND `LogTitle` IN ('萨拉斯塔，北地的灾祸','萨拉丝婥，北方灾厄')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨拉丝婥，北方灾厄' WHERE `ID` = 12097 AND `LogTitle` = '萨拉斯塔，北地的灾祸';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12099,'zhCN','终获自由' FROM `quest_template` WHERE `ID` = 12099 AND `LogTitle` IN ('终获解救','终获自由')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '终获自由' WHERE `ID` = 12099 AND `LogTitle` = '终获解救';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12101,'zhCN','好医生…' FROM `quest_template` WHERE `ID` = 12101 AND `LogTitle` IN ('好医生……','好医生…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '好医生…' WHERE `ID` = 12101 AND `LogTitle` = '好医生……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12104,'zhCN','向梭尔回报' FROM `quest_template` WHERE `ID` = 12104 AND `LogTitle` IN ('返回索艾身边','向梭尔回报')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向梭尔回报' WHERE `ID` = 12104 AND `LogTitle` = '返回索艾身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12105,'zhCN','深入黑暗' FROM `quest_template` WHERE `ID` = 12105 AND `LogTitle` IN ('坠入黑暗','深入黑暗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '深入黑暗' WHERE `ID` = 12105 AND `LogTitle` = '坠入黑暗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12109,'zhCN','向格里安·斯托曼报到…又来了' FROM `quest_template` WHERE `ID` = 12109 AND `LogTitle` IN ('再次向格里安·斯托曼报到','向格里安·斯托曼报到…又来了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向格里安·斯托曼报到…又来了' WHERE `ID` = 12109 AND `LogTitle` = '再次向格里安·斯托曼报到';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12111,'zhCN','野生物游荡之地' FROM `quest_template` WHERE `ID` = 12111 AND `LogTitle` IN ('野生动物的疫苗','野生物游荡之地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '野生物游荡之地' WHERE `ID` = 12111 AND `LogTitle` = '野生动物的疫苗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12112,'zhCN','艰难的交涉' FROM `quest_template` WHERE `ID` = 12112 AND `LogTitle` IN ('艰难的沟通','艰难的交涉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艰难的交涉' WHERE `ID` = 12112 AND `LogTitle` = '艰难的沟通';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12113,'zhCN','很高兴认识你……的肉!' FROM `quest_template` WHERE `ID` = 12113 AND `LogTitle` IN ('等肉下锅','很高兴认识你……的肉!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '很高兴认识你……的肉!' WHERE `ID` = 12113 AND `LogTitle` = '等肉下锅';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12115,'zhCN','寇尔提拉与死亡的语言' FROM `quest_template` WHERE `ID` = 12115 AND `LogTitle` IN ('库尔迪拉和亡者之语','寇尔提拉与死亡的语言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寇尔提拉与死亡的语言' WHERE `ID` = 12115 AND `LogTitle` = '库尔迪拉和亡者之语';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12116,'zhCN','胆子要大…' FROM `quest_template` WHERE `ID` = 12116 AND `LogTitle` IN ('孤胆英雄……','胆子要大…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '胆子要大…' WHERE `ID` = 12116 AND `LogTitle` = '孤胆英雄……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12126,'zhCN','为秽邪效力' FROM `quest_template` WHERE `ID` = 12126 AND `LogTitle` IN ('邪恶之约','为秽邪效力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为秽邪效力' WHERE `ID` = 12126 AND `LogTitle` = '邪恶之约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12128,'zhCN','与瑞加尔联系' FROM `quest_template` WHERE `ID` = 12128 AND `LogTitle` IN ('找到莱加尔','与瑞加尔联系')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与瑞加尔联系' WHERE `ID` = 12128 AND `LogTitle` = '找到莱加尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12129,'zhCN','完美的设计图' FROM `quest_template` WHERE `ID` = 12129 AND `LogTitle` IN ('完美的计划','完美的设计图')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '完美的设计图' WHERE `ID` = 12129 AND `LogTitle` = '完美的计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12131,'zhCN','我们要能量' FROM `quest_template` WHERE `ID` = 12131 AND `LogTitle` IN ('我们有能源','我们要能量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我们要能量' WHERE `ID` = 12131 AND `LogTitle` = '我们有能源';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12133,'zhCN','砸碎南瓜' FROM `quest_template` WHERE `ID` = 12133 AND `LogTitle` IN ('击碎南瓜','砸碎南瓜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '砸碎南瓜' WHERE `ID` = 12133 AND `LogTitle` = '击碎南瓜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12134,'zhCN','莎夏的狩猎' FROM `quest_template` WHERE `ID` = 12134 AND `LogTitle` IN ('萨莎的狩猎','莎夏的狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '莎夏的狩猎' WHERE `ID` = 12134 AND `LogTitle` = '萨莎的狩猎';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12136,'zhCN','译妥的骨书' FROM `quest_template` WHERE `ID` = 12136 AND `LogTitle` IN ('翻译过的魔典','译妥的骨书')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '译妥的骨书' WHERE `ID` = 12136 AND `LogTitle` = '翻译过的魔典';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12138,'zhCN','…也许还没' FROM `quest_template` WHERE `ID` = 12138 AND `LogTitle` IN ('……我们没有能源','…也许还没')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '…也许还没' WHERE `ID` = 12138 AND `LogTitle` = '……我们没有能源';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12140,'zhCN','全体向隆诺克致敬!' FROM `quest_template` WHERE `ID` = 12140 AND `LogTitle` IN ('洛纳乌克万岁！','全体向隆诺克致敬!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '全体向隆诺克致敬!' WHERE `ID` = 12140 AND `LogTitle` = '洛纳乌克万岁！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12143,'zhCN','峡谷追击战' FROM `quest_template` WHERE `ID` = 12143 AND `LogTitle` IN ('峡谷追击','峡谷追击战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷追击战' WHERE `ID` = 12143 AND `LogTitle` = '峡谷追击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12145,'zhCN','峡谷追击战' FROM `quest_template` WHERE `ID` = 12145 AND `LogTitle` IN ('峡谷追击','峡谷追击战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '峡谷追击战' WHERE `ID` = 12145 AND `LogTitle` = '峡谷追击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12149,'zhCN','强悍的猛玛像人' FROM `quest_template` WHERE `ID` = 12149 AND `LogTitle` IN ('强大的猛犸人','强悍的猛玛像人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '强悍的猛玛像人' WHERE `ID` = 12149 AND `LogTitle` = '强大的猛犸人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12151,'zhCN','跋扈的督军' FROM `quest_template` WHERE `ID` = 12151 AND `LogTitle` IN ('暴虐的酋长','跋扈的督军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '跋扈的督军' WHERE `ID` = 12151 AND `LogTitle` = '暴虐的酋长';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12152,'zhCN','吉纳拉克的末路' FROM `quest_template` WHERE `ID` = 12152 AND `LogTitle` IN ('金亚拉克的末日','吉纳拉克的末路')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '吉纳拉克的末路' WHERE `ID` = 12152 AND `LogTitle` = '金亚拉克的末日';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12153,'zhCN','铁族长与他的铁砧' FROM `quest_template` WHERE `ID` = 12153 AND `LogTitle` IN ('铁领主和他的保镖','铁族长与他的铁砧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铁族长与他的铁砧' WHERE `ID` = 12153 AND `LogTitle` = '铁领主和他的保镖';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12155,'zhCN','砸碎南瓜' FROM `quest_template` WHERE `ID` = 12155 AND `LogTitle` IN ('击碎南瓜','砸碎南瓜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '砸碎南瓜' WHERE `ID` = 12155 AND `LogTitle` = '击碎南瓜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12158,'zhCN','穴石矿坑' FROM `quest_template` WHERE `ID` = 12158 AND `LogTitle` IN ('空石矿洞','穴石矿坑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '穴石矿坑' WHERE `ID` = 12158 AND `LogTitle` = '空石矿洞';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12159,'zhCN','无法安息的灵魂' FROM `quest_template` WHERE `ID` = 12159 AND `LogTitle` IN ('不能安息的灵魂','无法安息的灵魂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '无法安息的灵魂' WHERE `ID` = 12159 AND `LogTitle` = '不能安息的灵魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12160,'zhCN','来自往日的名字' FROM `quest_template` WHERE `ID` = 12160 AND `LogTitle` IN ('往日的名字','来自往日的名字')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来自往日的名字' WHERE `ID` = 12160 AND `LogTitle` = '往日的名字';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12161,'zhCN','‘瞎子’鲁巫娜' FROM `quest_template` WHERE `ID` = 12161 AND `LogTitle` IN ('盲眼卢娜','‘瞎子’鲁巫娜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘瞎子’鲁巫娜' WHERE `ID` = 12161 AND `LogTitle` = '盲眼卢娜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12164,'zhCN','猎狼时刻' FROM `quest_template` WHERE `ID` = 12164 AND `LogTitle` IN ('狼人的末日','猎狼时刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '猎狼时刻' WHERE `ID` = 12164 AND `LogTitle` = '狼人的末日';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12165,'zhCN','阴谋策划' FROM `quest_template` WHERE `ID` = 12165 AND `LogTitle` IN ('有趣的计划','阴谋策划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阴谋策划' WHERE `ID` = 12165 AND `LogTitle` = '有趣的计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12166,'zhCN','伊露恩的液态火焰' FROM `quest_template` WHERE `ID` = 12166 AND `LogTitle` IN ('艾露恩的火油','伊露恩的液态火焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伊露恩的液态火焰' WHERE `ID` = 12166 AND `LogTitle` = '艾露恩的火油';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12167,'zhCN','杀光教徒' FROM `quest_template` WHERE `ID` = 12167 AND `LogTitle` IN ('消灭教徒','杀光教徒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '杀光教徒' WHERE `ID` = 12167 AND `LogTitle` = '消灭教徒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12168,'zhCN','赞古司的信札' FROM `quest_template` WHERE `ID` = 12168 AND `LogTitle` IN ('扎古斯的礼物','赞古司的信札')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赞古司的信札' WHERE `ID` = 12168 AND `LogTitle` = '扎古斯的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12172,'zhCN','与达拉然同调' FROM `quest_template` WHERE `ID` = 12172 AND `LogTitle` IN ('达拉然的能量调和','与达拉然同调')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与达拉然同调' WHERE `ID` = 12172 AND `LogTitle` = '达拉然的能量调和';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12173,'zhCN','与达拉然同调' FROM `quest_template` WHERE `ID` = 12173 AND `LogTitle` IN ('达拉然的能量调和','与达拉然同调')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与达拉然同调' WHERE `ID` = 12173 AND `LogTitle` = '达拉然的能量调和';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12175,'zhCN','银灰座狼皮' FROM `quest_template` WHERE `ID` = 12175 AND `LogTitle` IN ('灰狼的毛皮','银灰座狼皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '银灰座狼皮' WHERE `ID` = 12175 AND `LogTitle` = '灰狼的毛皮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12178,'zhCN','交货给克莲娜' FROM `quest_template` WHERE `ID` = 12178 AND `LogTitle` IN ('给克雷娜送货','交货给克莲娜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '交货给克莲娜' WHERE `ID` = 12178 AND `LogTitle` = '给克雷娜送货';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12180,'zhCN','被俘的勘察员' FROM `quest_template` WHERE `ID` = 12180 AND `LogTitle` IN ('被俘虏的勘探员','被俘的勘察员')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '被俘的勘察员' WHERE `ID` = 12180 AND `LogTitle` = '被俘虏的勘探员';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12181,'zhCN','取名' FROM `quest_template` WHERE `ID` = 12181 AND `LogTitle` IN ('给它一个名字','取名')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '取名' WHERE `ID` = 12181 AND `LogTitle` = '给它一个名字';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12190,'zhCN','跟我的小朋友问好' FROM `quest_template` WHERE `ID` = 12190 AND `LogTitle` IN ('跟我的小朋友打招呼','跟我的小朋友问好')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '跟我的小朋友问好' WHERE `ID` = 12190 AND `LogTitle` = '跟我的小朋友打招呼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12192,'zhCN','就这么一次，在我酒醉的时候…' FROM `quest_template` WHERE `ID` = 12192 AND `LogTitle` IN ('那次，我喝醉了之后……','就这么一次，在我酒醉的时候…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '就这么一次，在我酒醉的时候…' WHERE `ID` = 12192 AND `LogTitle` = '那次，我喝醉了之后……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12193,'zhCN','喂，听说今年没有纪念品，是不是真的啊?' FROM `quest_template` WHERE `ID` = 12193 AND `LogTitle` IN ('今年有没有纪念品？','喂，听说今年没有纪念品，是不是真的啊?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喂，听说今年没有纪念品，是不是真的啊?' WHERE `ID` = 12193 AND `LogTitle` = '今年有没有纪念品？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12194,'zhCN','喂，听说今年没有纪念品，是不是真的啊?' FROM `quest_template` WHERE `ID` = 12194 AND `LogTitle` IN ('今年有没有纪念品？','喂，听说今年没有纪念品，是不是真的啊?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喂，听说今年没有纪念品，是不是真的啊?' WHERE `ID` = 12194 AND `LogTitle` = '今年有没有纪念品？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12197,'zhCN','拥有电力' FROM `quest_template` WHERE `ID` = 12197 AND `LogTitle` IN ('我们有能源','拥有电力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拥有电力' WHERE `ID` = 12197 AND `LogTitle` = '我们有能源';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12198,'zhCN','…也许，我们不会放了你' FROM `quest_template` WHERE `ID` = 12198 AND `LogTitle` IN ('……我们没有能源','…也许，我们不会放了你')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '…也许，我们不会放了你' WHERE `ID` = 12198 AND `LogTitle` = '……我们没有能源';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12199,'zhCN','打倒铁族长' FROM `quest_template` WHERE `ID` = 12199 AND `LogTitle` IN ('击败铁领主','打倒铁族长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '打倒铁族长' WHERE `ID` = 12199 AND `LogTitle` = '击败铁领主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12205,'zhCN','悬赏:血色突袭军' FROM `quest_template` WHERE `ID` = 12205 AND `LogTitle` IN ('通缉：血色先锋军','悬赏:血色突袭军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏:血色突袭军' WHERE `ID` = 12205 AND `LogTitle` = '通缉：血色先锋军';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12207,'zhCN','沃达希尔的倾圮' FROM `quest_template` WHERE `ID` = 12207 AND `LogTitle` IN ('沃达希尔的陨落','沃达希尔的倾圮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃达希尔的倾圮' WHERE `ID` = 12207 AND `LogTitle` = '沃达希尔的陨落';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12209,'zhCN','掠夺军品' FROM `quest_template` WHERE `ID` = 12209 AND `LogTitle` IN ('夺取装备','掠夺军品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '掠夺军品' WHERE `ID` = 12209 AND `LogTitle` = '夺取装备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12211,'zhCN','阻止他们复活!' FROM `quest_template` WHERE `ID` = 12211 AND `LogTitle` IN ('确保他们不再站起来！','阻止他们复活!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阻止他们复活!' WHERE `ID` = 12211 AND `LogTitle` = '确保他们不再站起来！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12212,'zhCN','仓库补货' FROM `quest_template` WHERE `ID` = 12212 AND `LogTitle` IN ('补充食物','仓库补货')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '仓库补货' WHERE `ID` = 12212 AND `LogTitle` = '补充食物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12213,'zhCN','窜出的黑暗' FROM `quest_template` WHERE `ID` = 12213 AND `LogTitle` IN ('地下的黑暗','窜出的黑暗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '窜出的黑暗' WHERE `ID` = 12213 AND `LogTitle` = '地下的黑暗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12215,'zhCN','不是你死，就是我亡!' FROM `quest_template` WHERE `ID` = 12215 AND `LogTitle` IN ('你死我活！','不是你死，就是我亡!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不是你死，就是我亡!' WHERE `ID` = 12215 AND `LogTitle` = '你死我活！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12217,'zhCN','鹰眼' FROM `quest_template` WHERE `ID` = 12217 AND `LogTitle` IN ('鹰的眼睛','鹰眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鹰眼' WHERE `ID` = 12217 AND `LogTitle` = '鹰的眼睛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12219,'zhCN','衰退的世界树' FROM `quest_template` WHERE `ID` = 12219 AND `LogTitle` IN ('倒下的世界之树','衰退的世界树')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '衰退的世界树' WHERE `ID` = 12219 AND `LogTitle` = '倒下的世界之树';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12222,'zhCN','缚火者的秘密' FROM `quest_template` WHERE `ID` = 12222 AND `LogTitle` IN ('缚焰者的秘密','缚火者的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '缚火者的秘密' WHERE `ID` = 12222 AND `LogTitle` = '缚焰者的秘密';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12224,'zhCN','柯尔克隆先锋驻地!' FROM `quest_template` WHERE `ID` = 12224 AND `LogTitle` IN ('库卡隆先锋！','柯尔克隆先锋驻地!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '柯尔克隆先锋驻地!' WHERE `ID` = 12224 AND `LogTitle` = '库卡隆先锋！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12225,'zhCN','嗯…琥珀种子!' FROM `quest_template` WHERE `ID` = 12225 AND `LogTitle` IN ('美味的琥珀种子！','嗯…琥珀种子!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '嗯…琥珀种子!' WHERE `ID` = 12225 AND `LogTitle` = '美味的琥珀种子！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12227,'zhCN','我可帮不了你' FROM `quest_template` WHERE `ID` = 12227 AND `LogTitle` IN ('尽你的职责','我可帮不了你')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我可帮不了你' WHERE `ID` = 12227 AND `LogTitle` = '尽你的职责';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12230,'zhCN','窃取攻城铁匠' FROM `quest_template` WHERE `ID` = 12230 AND `LogTitle` IN ('收取炸弹','窃取攻城铁匠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '窃取攻城铁匠' WHERE `ID` = 12230 AND `LogTitle` = '收取炸弹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12231,'zhCN','熊神的后裔' FROM `quest_template` WHERE `ID` = 12231 AND `LogTitle` IN ('熊神的后代','熊神的后裔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '熊神的后裔' WHERE `ID` = 12231 AND `LogTitle` = '熊神的后代';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12235,'zhCN','纳克萨玛斯与温特加德的陷落' FROM `quest_template` WHERE `ID` = 12235 AND `LogTitle` IN ('纳克萨玛斯与暮冬城的陷落','纳克萨玛斯与温特加德的陷落')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '纳克萨玛斯与温特加德的陷落' WHERE `ID` = 12235 AND `LogTitle` = '纳克萨玛斯与暮冬城的陷落';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12236,'zhCN','熊神厄索克' FROM `quest_template` WHERE `ID` = 12236 AND `LogTitle` IN ('乌索克，巨熊之神','熊神厄索克')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '熊神厄索克' WHERE `ID` = 12236 AND `LogTitle` = '乌索克，巨熊之神';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12239,'zhCN','新壁炉谷中的间谍' FROM `quest_template` WHERE `ID` = 12239 AND `LogTitle` IN ('新壁炉谷的卧底','新壁炉谷中的间谍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '新壁炉谷中的间谍' WHERE `ID` = 12239 AND `LogTitle` = '新壁炉谷的卧底';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12240,'zhCN','解决手段' FROM `quest_template` WHERE `ID` = 12240 AND `LogTitle` IN ('解决方案','解决手段')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解决手段' WHERE `ID` = 12240 AND `LogTitle` = '解决方案';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12242,'zhCN','沃达希尔种子' FROM `quest_template` WHERE `ID` = 12242 AND `LogTitle` IN ('沃达希尔的种子','沃达希尔种子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃达希尔种子' WHERE `ID` = 12242 AND `LogTitle` = '沃达希尔的种子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12243,'zhCN','水火同源' FROM `quest_template` WHERE `ID` = 12243 AND `LogTitle` IN ('水火之灾','水火同源')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '水火同源' WHERE `ID` = 12243 AND `LogTitle` = '水火之灾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12244,'zhCN','伐木机维修' FROM `quest_template` WHERE `ID` = 12244 AND `LogTitle` IN ('翻修伐木机','伐木机维修')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伐木机维修' WHERE `ID` = 12244 AND `LogTitle` = '翻修伐木机';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12246,'zhCN','可能的关联性' FROM `quest_template` WHERE `ID` = 12246 AND `LogTitle` IN ('可能的关联','可能的关联性')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可能的关联性' WHERE `ID` = 12246 AND `LogTitle` = '可能的关联';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12247,'zhCN','厄索克的子嗣' FROM `quest_template` WHERE `ID` = 12247 AND `LogTitle` IN ('乌索克的孩子','厄索克的子嗣')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '厄索克的子嗣' WHERE `ID` = 12247 AND `LogTitle` = '乌索克的孩子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12248,'zhCN','沃达希尔树苗' FROM `quest_template` WHERE `ID` = 12248 AND `LogTitle` IN ('沃达希尔的树苗','沃达希尔树苗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃达希尔树苗' WHERE `ID` = 12248 AND `LogTitle` = '沃达希尔的树苗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12249,'zhCN','熊神厄索克' FROM `quest_template` WHERE `ID` = 12249 AND `LogTitle` IN ('乌索克，巨熊之神','熊神厄索克')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '熊神厄索克' WHERE `ID` = 12249 AND `LogTitle` = '乌索克，巨熊之神';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12250,'zhCN','沃达希尔种子' FROM `quest_template` WHERE `ID` = 12250 AND `LogTitle` IN ('沃达希尔的种子','沃达希尔种子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃达希尔种子' WHERE `ID` = 12250 AND `LogTitle` = '沃达希尔的种子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12252,'zhCN','折磨拷问者' FROM `quest_template` WHERE `ID` = 12252 AND `LogTitle` IN ('拷问者里克拉夫','折磨拷问者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '折磨拷问者' WHERE `ID` = 12252 AND `LogTitle` = '拷问者里克拉夫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12253,'zhCN','城镇广场救援行动' FROM `quest_template` WHERE `ID` = 12253 AND `LogTitle` IN ('拯救暮冬城的平民','城镇广场救援行动')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '城镇广场救援行动' WHERE `ID` = 12253 AND `LogTitle` = '拯救暮冬城的平民';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12254,'zhCN','除去祈祷' FROM `quest_template` WHERE `ID` = 12254 AND `LogTitle` IN ('祈祷之书','除去祈祷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '除去祈祷' WHERE `ID` = 12254 AND `LogTitle` = '祈祷之书';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12255,'zhCN','沃德卢恩的族长' FROM `quest_template` WHERE `ID` = 12255 AND `LogTitle` IN ('沃德伦的领主','沃德卢恩的族长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃德卢恩的族长' WHERE `ID` = 12255 AND `LogTitle` = '沃德伦的领主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12259,'zhCN','沃德卢恩的族长' FROM `quest_template` WHERE `ID` = 12259 AND `LogTitle` IN ('沃德伦的领主','沃德卢恩的族长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沃德卢恩的族长' WHERE `ID` = 12259 AND `LogTitle` = '沃德伦的领主';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12260,'zhCN','完美的假象' FROM `quest_template` WHERE `ID` = 12260 AND `LogTitle` IN ('完美的伪装','完美的假象')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '完美的假象' WHERE `ID` = 12260 AND `LogTitle` = '完美的伪装';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12261,'zhCN','无处可逃' FROM `quest_template` WHERE `ID` = 12261 AND `LogTitle` IN ('无路可逃','无处可逃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '无处可逃' WHERE `ID` = 12261 AND `LogTitle` = '无路可逃';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12263,'zhCN','不怀好意' FROM `quest_template` WHERE `ID` = 12263 AND `LogTitle` IN ('敌人的意图','不怀好意')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不怀好意' WHERE `ID` = 12263 AND `LogTitle` = '敌人的意图';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12264,'zhCN','剔除诅咒神教' FROM `quest_template` WHERE `ID` = 12264 AND `LogTitle` IN ('扫荡诅咒教派','剔除诅咒神教')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '剔除诅咒神教' WHERE `ID` = 12264 AND `LogTitle` = '扫荡诅咒教派';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12265,'zhCN','污染污染者' FROM `quest_template` WHERE `ID` = 12265 AND `LogTitle` IN ('污染的能量','污染污染者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '污染污染者' WHERE `ID` = 12265 AND `LogTitle` = '污染的能量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12267,'zhCN','奈萨里奥之焰' FROM `quest_template` WHERE `ID` = 12267 AND `LogTitle` IN ('奈萨里奥的烈焰','奈萨里奥之焰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奈萨里奥之焰' WHERE `ID` = 12267 AND `LogTitle` = '奈萨里奥的烈焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12268,'zhCN','拼凑零件' FROM `quest_template` WHERE `ID` = 12268 AND `LogTitle` IN ('伐木机零件','拼凑零件')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拼凑零件' WHERE `ID` = 12268 AND `LogTitle` = '伐木机零件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12270,'zhCN','锯开联盟' FROM `quest_template` WHERE `ID` = 12270 AND `LogTitle` IN ('收割联盟','锯开联盟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '锯开联盟' WHERE `ID` = 12270 AND `LogTitle` = '收割联盟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12271,'zhCN','强制权杖' FROM `quest_template` WHERE `ID` = 12271 AND `LogTitle` IN ('强制魔棒','强制权杖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '强制权杖' WHERE `ID` = 12271 AND `LogTitle` = '强制魔棒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12276,'zhCN','寻找史霖金' FROM `quest_template` WHERE `ID` = 12276 AND `LogTitle` IN ('寻找斯林奇','寻找史霖金')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找史霖金' WHERE `ID` = 12276 AND `LogTitle` = '寻找斯林奇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12278,'zhCN','每月啤酒俱乐部' FROM `quest_template` WHERE `ID` = 12278 AND `LogTitle` IN ('本月美酒俱乐部','每月啤酒俱乐部')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '每月啤酒俱乐部' WHERE `ID` = 12278 AND `LogTitle` = '本月美酒俱乐部';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12279,'zhCN','大胃熊' FROM `quest_template` WHERE `ID` = 12279 AND `LogTitle` IN ('熊的美食','大胃熊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大胃熊' WHERE `ID` = 12279 AND `LogTitle` = '熊的美食';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12280,'zhCN','维修工作' FROM `quest_template` WHERE `ID` = 12280 AND `LogTitle` IN ('修理伐木机','维修工作')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '维修工作' WHERE `ID` = 12280 AND `LogTitle` = '修理伐木机';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12281,'zhCN','了解天谴战争机器' FROM `quest_template` WHERE `ID` = 12281 AND `LogTitle` IN ('天灾战争机器的奥秘','了解天谴战争机器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '了解天谴战争机器' WHERE `ID` = 12281 AND `LogTitle` = '天灾战争机器的奥秘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12283,'zhCN','真相大白' FROM `quest_template` WHERE `ID` = 12283 AND `LogTitle` IN ('寻找真相','真相大白')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '真相大白' WHERE `ID` = 12283 AND `LogTitle` = '寻找真相';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12284,'zhCN','让他们动弹不得' FROM `quest_template` WHERE `ID` = 12284 AND `LogTitle` IN ('穷追不舍','让他们动弹不得')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '让他们动弹不得' WHERE `ID` = 12284 AND `LogTitle` = '穷追不舍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12286,'zhCN','糖果桶' FROM `quest_template` WHERE `ID` = 12286 AND `LogTitle` IN ('糖罐','糖果桶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '糖果桶' WHERE `ID` = 12286 AND `LogTitle` = '糖罐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12288,'zhCN','溃不成军!' FROM `quest_template` WHERE `ID` = 12288 AND `LogTitle` IN ('力不能支！','溃不成军!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '溃不成军!' WHERE `ID` = 12288 AND `LogTitle` = '力不能支！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12292,'zhCN','当地人的支援' FROM `quest_template` WHERE `ID` = 12292 AND `LogTitle` IN ('当地人的支持','当地人的支援')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '当地人的支援' WHERE `ID` = 12292 AND `LogTitle` = '当地人的支持';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12293,'zhCN','完成约定' FROM `quest_template` WHERE `ID` = 12293 AND `LogTitle` IN ('完成交易','完成约定')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '完成约定' WHERE `ID` = 12293 AND `LogTitle` = '完成交易';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12294,'zhCN','暂时性的条约' FROM `quest_template` WHERE `ID` = 12294 AND `LogTitle` IN ('暂时的协议','暂时性的条约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暂时性的条约' WHERE `ID` = 12294 AND `LogTitle` = '暂时的协议';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12295,'zhCN','外交行动' FROM `quest_template` WHERE `ID` = 12295 AND `LogTitle` IN ('外交活动','外交行动')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '外交行动' WHERE `ID` = 12295 AND `LogTitle` = '外交活动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12296,'zhCN','生死一线' FROM `quest_template` WHERE `ID` = 12296 AND `LogTitle` IN ('生存或是死亡','生死一线')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '生死一线' WHERE `ID` = 12296 AND `LogTitle` = '生存或是死亡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12299,'zhCN','北方的待客之道' FROM `quest_template` WHERE `ID` = 12299 AND `LogTitle` IN ('北边的敌人','北方的待客之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '北方的待客之道' WHERE `ID` = 12299 AND `LogTitle` = '北边的敌人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12300,'zhCN','坚毅试炼' FROM `quest_template` WHERE `ID` = 12300 AND `LogTitle` IN ('勇气的试炼','坚毅试炼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '坚毅试炼' WHERE `ID` = 12300 AND `LogTitle` = '勇气的试炼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12302,'zhCN','警告的话语' FROM `quest_template` WHERE `ID` = 12302 AND `LogTitle` IN ('萨莎的警告','警告的话语')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '警告的话语' WHERE `ID` = 12302 AND `LogTitle` = '萨莎的警告';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12304,'zhCN','海滨地产' FROM `quest_template` WHERE `ID` = 12304 AND `LogTitle` IN ('海边的地产','海滨地产')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '海滨地产' WHERE `ID` = 12304 AND `LogTitle` = '海边的地产';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12306,'zhCN','每月啤酒俱乐部' FROM `quest_template` WHERE `ID` = 12306 AND `LogTitle` IN ('本月美酒俱乐部','每月啤酒俱乐部')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '每月啤酒俱乐部' WHERE `ID` = 12306 AND `LogTitle` = '本月美酒俱乐部';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12307,'zhCN','祸狼根' FROM `quest_template` WHERE `ID` = 12307 AND `LogTitle` IN ('破狼草','祸狼根')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '祸狼根' WHERE `ID` = 12307 AND `LogTitle` = '破狼草';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12311,'zhCN','贵族之墓' FROM `quest_template` WHERE `ID` = 12311 AND `LogTitle` IN ('贵族的陵墓','贵族之墓')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '贵族之墓' WHERE `ID` = 12311 AND `LogTitle` = '贵族的陵墓';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12314,'zhCN','和柔纳船长一并击沉!' FROM `quest_template` WHERE `ID` = 12314 AND `LogTitle` IN ('除掉佐娜船长！','和柔纳船长一并击沉!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '和柔纳船长一并击沉!' WHERE `ID` = 12314 AND `LogTitle` = '除掉佐娜船长！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12315,'zhCN','粉碎澈水舰长!' FROM `quest_template` WHERE `ID` = 12315 AND `LogTitle` IN ('消灭布莱沃特船长！','粉碎澈水舰长!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '粉碎澈水舰长!' WHERE `ID` = 12315 AND `LogTitle` = '消灭布莱沃特船长！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12318,'zhCN','挽救啤酒节!' FROM `quest_template` WHERE `ID` = 12318 AND `LogTitle` IN ('拯救美酒节！','挽救啤酒节!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '挽救啤酒节!' WHERE `ID` = 12318 AND `LogTitle` = '拯救美酒节！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12327,'zhCN','出窍体验' FROM `quest_template` WHERE `ID` = 12327 AND `LogTitle` IN ('梦游体验','出窍体验')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '出窍体验' WHERE `ID` = 12327 AND `LogTitle` = '梦游体验';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12328,'zhCN','鲁巫娜的要求' FROM `quest_template` WHERE `ID` = 12328 AND `LogTitle` IN ('卢娜的要求','鲁巫娜的要求')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鲁巫娜的要求' WHERE `ID` = 12328 AND `LogTitle` = '卢娜的要求';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12330,'zhCN','逼安那托利开口' FROM `quest_template` WHERE `ID` = 12330 AND `LogTitle` IN ('阿纳托雷','逼安那托利开口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逼安那托利开口' WHERE `ID` = 12330 AND `LogTitle` = '阿纳托雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12411,'zhCN','守护妹妹的誓言' FROM `quest_template` WHERE `ID` = 12411 AND `LogTitle` IN ('姐姐的誓言','守护妹妹的誓言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '守护妹妹的誓言' WHERE `ID` = 12411 AND `LogTitle` = '姐姐的誓言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12412,'zhCN','敌人之友' FROM `quest_template` WHERE `ID` = 12412 AND `LogTitle` IN ('我的敌人的朋友','敌人之友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '敌人之友' WHERE `ID` = 12412 AND `LogTitle` = '我的敌人的朋友';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12413,'zhCN','银溪之战' FROM `quest_template` WHERE `ID` = 12413 AND `LogTitle` IN ('攻击银溪镇','银溪之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '银溪之战' WHERE `ID` = 12413 AND `LogTitle` = '攻击银溪镇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12414,'zhCN','准备马匹' FROM `quest_template` WHERE `ID` = 12414 AND `LogTitle` IN ('顺手牵马','准备马匹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '准备马匹' WHERE `ID` = 12414 AND `LogTitle` = '顺手牵马';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12415,'zhCN','吓唬马匹' FROM `quest_template` WHERE `ID` = 12415 AND `LogTitle` IN ('惊吓野马','吓唬马匹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '吓唬马匹' WHERE `ID` = 12415 AND `LogTitle` = '惊吓野马';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12416,'zhCN','战火升温' FROM `quest_template` WHERE `ID` = 12416 AND `LogTitle` IN ('白热化的战斗','战火升温')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战火升温' WHERE `ID` = 12416 AND `LogTitle` = '白热化的战斗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12417,'zhCN','回归大地' FROM `quest_template` WHERE `ID` = 12417 AND `LogTitle` IN ('重归尘土','回归大地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回归大地' WHERE `ID` = 12417 AND `LogTitle` = '重归尘土';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12418,'zhCN','走过燃烧之境' FROM `quest_template` WHERE `ID` = 12418 AND `LogTitle` IN ('烈焰之地','走过燃烧之境')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '走过燃烧之境' WHERE `ID` = 12418 AND `LogTitle` = '烈焰之地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12423,'zhCN','米克哈尔的日志' FROM `quest_template` WHERE `ID` = 12423 AND `LogTitle` IN ('米克哈尔的日记','米克哈尔的日志')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '米克哈尔的日志' WHERE `ID` = 12423 AND `LogTitle` = '米克哈尔的日记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12424,'zhCN','高耿娜' FROM `quest_template` WHERE `ID` = 12424 AND `LogTitle` IN ('高戈娜','高耿娜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '高耿娜' WHERE `ID` = 12424 AND `LogTitle` = '高戈娜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12425,'zhCN','‘瞎子’鲁巫娜' FROM `quest_template` WHERE `ID` = 12425 AND `LogTitle` IN ('盲眼卢娜','‘瞎子’鲁巫娜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘瞎子’鲁巫娜' WHERE `ID` = 12425 AND `LogTitle` = '盲眼卢娜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12427,'zhCN','征服之渊:熊摔角!' FROM `quest_template` WHERE `ID` = 12427 AND `LogTitle` IN ('征服斗兽场：斗熊！','征服之渊:熊摔角!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服之渊:熊摔角!' WHERE `ID` = 12427 AND `LogTitle` = '征服斗兽场：斗熊！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12428,'zhCN','征服之渊:疯熊怪之战' FROM `quest_template` WHERE `ID` = 12428 AND `LogTitle` IN ('征服斗兽场：疯狂的熊怪','征服之渊:疯熊怪之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服之渊:疯熊怪之战' WHERE `ID` = 12428 AND `LogTitle` = '征服斗兽场：疯狂的熊怪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12429,'zhCN','征服之渊:铁与血' FROM `quest_template` WHERE `ID` = 12429 AND `LogTitle` IN ('征服斗兽场：鲜血与金属','征服之渊:铁与血')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服之渊:铁与血' WHERE `ID` = 12429 AND `LogTitle` = '征服斗兽场：鲜血与金属';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12430,'zhCN','征服之渊:致死方休' FROM `quest_template` WHERE `ID` = 12430 AND `LogTitle` IN ('征服斗兽场：九死一生','征服之渊:致死方休')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服之渊:致死方休' WHERE `ID` = 12430 AND `LogTitle` = '征服斗兽场：九死一生';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12431,'zhCN','征服之渊:摊牌时刻' FROM `quest_template` WHERE `ID` = 12431 AND `LogTitle` IN ('征服斗兽场：摊牌','征服之渊:摊牌时刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服之渊:摊牌时刻' WHERE `ID` = 12431 AND `LogTitle` = '征服斗兽场：摊牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12432,'zhCN','乘着红色火箭' FROM `quest_template` WHERE `ID` = 12432 AND `LogTitle` IN ('驾驶红色火箭','乘着红色火箭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乘着红色火箭' WHERE `ID` = 12432 AND `LogTitle` = '驾驶红色火箭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12433,'zhCN','寻找溶剂' FROM `quest_template` WHERE `ID` = 12433 AND `LogTitle` IN ('寻找溶解剂','寻找溶剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找溶剂' WHERE `ID` = 12433 AND `LogTitle` = '寻找溶解剂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12434,'zhCN','总是在找溶剂' FROM `quest_template` WHERE `ID` = 12434 AND `LogTitle` IN ('继续寻找溶解剂','总是在找溶剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '总是在找溶剂' WHERE `ID` = 12434 AND `LogTitle` = '继续寻找溶解剂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12436,'zhCN','额外收入' FROM `quest_template` WHERE `ID` = 12436 AND `LogTitle` IN ('赚外快','额外收入')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '额外收入' WHERE `ID` = 12436 AND `LogTitle` = '赚外快';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12437,'zhCN','乘着红色火箭' FROM `quest_template` WHERE `ID` = 12437 AND `LogTitle` IN ('红色鱼雷','乘着红色火箭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乘着红色火箭' WHERE `ID` = 12437 AND `LogTitle` = '红色鱼雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12443,'zhCN','寻找溶剂' FROM `quest_template` WHERE `ID` = 12443 AND `LogTitle` IN ('寻找溶解剂','寻找溶剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找溶剂' WHERE `ID` = 12443 AND `LogTitle` = '寻找溶解剂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12444,'zhCN','黑河前哨战' FROM `quest_template` WHERE `ID` = 12444 AND `LogTitle` IN ('黑水伐木场的战斗','黑河前哨战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑河前哨战' WHERE `ID` = 12444 AND `LogTitle` = '黑水伐木场的战斗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12447,'zhCN','黑曜龙殿' FROM `quest_template` WHERE `ID` = 12447 AND `LogTitle` IN ('黑曜石巨龙圣地','黑曜龙殿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑曜龙殿' WHERE `ID` = 12447 AND `LogTitle` = '黑曜石巨龙圣地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12448,'zhCN','战火升温' FROM `quest_template` WHERE `ID` = 12448 AND `LogTitle` IN ('白热化的战斗','战火升温')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战火升温' WHERE `ID` = 12448 AND `LogTitle` = '白热化的战斗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12449,'zhCN','回归大地' FROM `quest_template` WHERE `ID` = 12449 AND `LogTitle` IN ('重归尘土','回归大地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回归大地' WHERE `ID` = 12449 AND `LogTitle` = '重归尘土';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12450,'zhCN','走过燃烧之境' FROM `quest_template` WHERE `ID` = 12450 AND `LogTitle` IN ('烈焰之地','走过燃烧之境')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '走过燃烧之境' WHERE `ID` = 12450 AND `LogTitle` = '烈焰之地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12451,'zhCN','前往欧尼克瓦营地' FROM `quest_template` WHERE `ID` = 12451 AND `LogTitle` IN ('转至欧尼瓦营地','前往欧尼克瓦营地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往欧尼克瓦营地' WHERE `ID` = 12451 AND `LogTitle` = '转至欧尼瓦营地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12453,'zhCN','上空的窥伺' FROM `quest_template` WHERE `ID` = 12453 AND `LogTitle` IN ('白肩鹰的眼睛','上空的窥伺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '上空的窥伺' WHERE `ID` = 12453 AND `LogTitle` = '白肩鹰的眼睛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12456,'zhCN','艾里史卓斯的长羽' FROM `quest_template` WHERE `ID` = 12456 AND `LogTitle` IN ('奥雷托斯的羽毛','艾里史卓斯的长羽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾里史卓斯的长羽' WHERE `ID` = 12456 AND `LogTitle` = '奥雷托斯的羽毛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12458,'zhCN','鞭笞者之种' FROM `quest_template` WHERE `ID` = 12458 AND `LogTitle` IN ('鞭笞者的种子','鞭笞者之种')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鞭笞者之种' WHERE `ID` = 12458 AND `LogTitle` = '鞭笞者的种子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12460,'zhCN','到晶红龙殿报到' FROM `quest_template` WHERE `ID` = 12460 AND `LogTitle` IN ('转至红玉巨龙圣地','到晶红龙殿报到')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '到晶红龙殿报到' WHERE `ID` = 12460 AND `LogTitle` = '转至红玉巨龙圣地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12461,'zhCN','到晶红龙殿报到' FROM `quest_template` WHERE `ID` = 12461 AND `LogTitle` IN ('转至红玉巨龙圣地','到晶红龙殿报到')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '到晶红龙殿报到' WHERE `ID` = 12461 AND `LogTitle` = '转至红玉巨龙圣地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12464,'zhCN','我的宿敌' FROM `quest_template` WHERE `ID` = 12464 AND `LogTitle` IN ('我的老对手','我的宿敌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我的宿敌' WHERE `ID` = 12464 AND `LogTitle` = '我的老对手';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12467,'zhCN','追击冰飓:赛尔赞的骨匣' FROM `quest_template` WHERE `ID` = 12467 AND `LogTitle` IN ('追击冰雪风暴：塞尔赞的护命匣','追击冰飓:赛尔赞的骨匣')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '追击冰飓:赛尔赞的骨匣' WHERE `ID` = 12467 AND `LogTitle` = '追击冰雪风暴：塞尔赞的护命匣';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12470,'zhCN','恒龙的秘密' FROM `quest_template` WHERE `ID` = 12470 AND `LogTitle` IN ('永恒之龙的秘密','恒龙的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恒龙的秘密' WHERE `ID` = 12470 AND `LogTitle` = '永恒之龙的秘密';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12471,'zhCN','科瓦迪尔的凶残' FROM `quest_template` WHERE `ID` = 12471 AND `LogTitle` IN ('残忍的科瓦迪尔','科瓦迪尔的凶残')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '科瓦迪尔的凶残' WHERE `ID` = 12471 AND `LogTitle` = '残忍的科瓦迪尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12478,'zhCN','霜之哀伤洞窟' FROM `quest_template` WHERE `ID` = 12478 AND `LogTitle` IN ('霜之哀伤洞穴','霜之哀伤洞窟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '霜之哀伤洞窟' WHERE `ID` = 12478 AND `LogTitle` = '霜之哀伤洞穴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12483,'zhCN','炖幻光菇' FROM `quest_template` WHERE `ID` = 12483 AND `LogTitle` IN ('蘑菇汤！','炖幻光菇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '炖幻光菇' WHERE `ID` = 12483 AND `LogTitle` = '蘑菇汤！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12484,'zhCN','天谴烤肉' FROM `quest_template` WHERE `ID` = 12484 AND `LogTitle` IN ('清理天灾','天谴烤肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '天谴烤肉' WHERE `ID` = 12484 AND `LogTitle` = '清理天灾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12487,'zhCN','前往征服堡，但要小心!' FROM `quest_template` WHERE `ID` = 12487 AND `LogTitle` IN ('转至征服堡，自求多福吧！','前往征服堡，但要小心!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往征服堡，但要小心!' WHERE `ID` = 12487 AND `LogTitle` = '转至征服堡，自求多福吧！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12488,'zhCN','高阶执行官需要你' FROM `quest_template` WHERE `ID` = 12488 AND `LogTitle` IN ('高级执行官需要你','高阶执行官需要你')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '高阶执行官需要你' WHERE `ID` = 12488 AND `LogTitle` = '高级执行官需要你';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12490,'zhCN','薇迦的复仇' FROM `quest_template` WHERE `ID` = 12490 AND `LogTitle` IN ('维赫亚的复仇','薇迦的复仇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '薇迦的复仇' WHERE `ID` = 12490 AND `LogTitle` = '维赫亚的复仇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12491,'zhCN','恐酒的恐酒' FROM `quest_template` WHERE `ID` = 12491 AND `LogTitle` IN ('科林的烈酒','恐酒的恐酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恐酒的恐酒' WHERE `ID` = 12491 AND `LogTitle` = '科林的烈酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12492,'zhCN','恐酒的恐酒' FROM `quest_template` WHERE `ID` = 12492 AND `LogTitle` IN ('科林的烈酒','恐酒的恐酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恐酒的恐酒' WHERE `ID` = 12492 AND `LogTitle` = '科林的烈酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12509,'zhCN','食人妖巡逻:勇气' FROM `quest_template` WHERE `ID` = 12509 AND `LogTitle` IN ('巡逻员：鼓舞士气','食人妖巡逻:勇气')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食人妖巡逻:勇气' WHERE `ID` = 12509 AND `LogTitle` = '巡逻员：鼓舞士气';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12512,'zhCN','一个都不能少' FROM `quest_template` WHERE `ID` = 12512 AND `LogTitle` IN ('一个也不能少','一个都不能少')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一个都不能少' WHERE `ID` = 12512 AND `LogTitle` = '一个也不能少';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12513,'zhCN','漂亮的帽子……' FROM `quest_template` WHERE `ID` = 12513 AND `LogTitle` IN ('好帽子……','漂亮的帽子……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '漂亮的帽子……' WHERE `ID` = 12513 AND `LogTitle` = '好帽子……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12517,'zhCN','群盗套卡' FROM `quest_template` WHERE `ID` = 12517 AND `LogTitle` IN ('盗贼套牌','群盗套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '群盗套卡' WHERE `ID` = 12517 AND `LogTitle` = '盗贼套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12518,'zhCN','法师套卡' FROM `quest_template` WHERE `ID` = 12518 AND `LogTitle` IN ('法师套牌','法师套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '法师套卡' WHERE `ID` = 12518 AND `LogTitle` = '法师套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12519,'zhCN','食人妖巡逻:你想要啥，一面勋章?' FROM `quest_template` WHERE `ID` = 12519 AND `LogTitle` IN ('巡逻员：你想要勋章？','食人妖巡逻:你想要啥，一面勋章?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食人妖巡逻:你想要啥，一面勋章?' WHERE `ID` = 12519 AND `LogTitle` = '巡逻员：你想要勋章？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12522,'zhCN','需要引擎，就拿一个' FROM `quest_template` WHERE `ID` = 12522 AND `LogTitle` IN ('需要引擎','需要引擎，就拿一个')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '需要引擎，就拿一个' WHERE `ID` = 12522 AND `LogTitle` = '需要引擎';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12523,'zhCN','零件转手' FROM `quest_template` WHERE `ID` = 12523 AND `LogTitle` IN ('借零件','零件转手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '零件转手' WHERE `ID` = 12523 AND `LogTitle` = '借零件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12524,'zhCN','风险投资公司的祸事' FROM `quest_template` WHERE `ID` = 12524 AND `LogTitle` IN ('风险投资公司的风险','风险投资公司的祸事')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风险投资公司的祸事' WHERE `ID` = 12524 AND `LogTitle` = '风险投资公司的风险';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12538,'zhCN','雾未曾倾听' FROM `quest_template` WHERE `ID` = 12538 AND `LogTitle` IN ('猎杀雾语鳄鱼人','雾未曾倾听')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雾未曾倾听' WHERE `ID` = 12538 AND `LogTitle` = '猎杀雾语鳄鱼人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12539,'zhCN','踱步' FROM `quest_template` WHERE `ID` = 12539 AND `LogTitle` IN ('步行回家','踱步')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '踱步' WHERE `ID` = 12539 AND `LogTitle` = '步行回家';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12547,'zhCN','启动符文' FROM `quest_template` WHERE `ID` = 12547 AND `LogTitle` IN ('引导符文','启动符文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '启动符文' WHERE `ID` = 12547 AND `LogTitle` = '引导符文';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12550,'zhCN','惧刃豹专精:跟踪猎物' FROM `quest_template` WHERE `ID` = 12550 AND `LogTitle` IN ('狩猎恶刃豹：跟踪猎物','惧刃豹专精:跟踪猎物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '惧刃豹专精:跟踪猎物' WHERE `ID` = 12550 AND `LogTitle` = '狩猎恶刃豹：跟踪猎物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12551,'zhCN','鳄鱼专精:磨练' FROM `quest_template` WHERE `ID` = 12551 AND `LogTitle` IN ('狩猎鳄鱼：试炼','鳄鱼专精:磨练')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鳄鱼专精:磨练' WHERE `ID` = 12551 AND `LogTitle` = '狩猎鳄鱼：试炼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12552,'zhCN','杀死死灵魔导师' FROM `quest_template` WHERE `ID` = 12552 AND `LogTitle` IN ('通灵师之死','杀死死灵魔导师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '杀死死灵魔导师' WHERE `ID` = 12552 AND `LogTitle` = '通灵师之死';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12553,'zhCN','剥夺者的丝囊' FROM `quest_template` WHERE `ID` = 12553 AND `LogTitle` IN ('撒网者的喷丝头','剥夺者的丝囊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '剥夺者的丝囊' WHERE `ID` = 12553 AND `LogTitle` = '撒网者的喷丝头';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12554,'zhCN','‘堕落者’玛拉斯' FROM `quest_template` WHERE `ID` = 12554 AND `LogTitle` IN ('腐蚀者玛拉斯','‘堕落者’玛拉斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘堕落者’玛拉斯' WHERE `ID` = 12554 AND `LogTitle` = '腐蚀者玛拉斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12556,'zhCN','犀牛专精:猎杀' FROM `quest_template` WHERE `ID` = 12556 AND `LogTitle` IN ('狩猎犀牛：终极决战','犀牛专精:猎杀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '犀牛专精:猎杀' WHERE `ID` = 12556 AND `LogTitle` = '狩猎犀牛：终极决战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12557,'zhCN','实验室作业' FROM `quest_template` WHERE `ID` = 12557 AND `LogTitle` IN ('实验室的学徒','实验室作业')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '实验室作业' WHERE `ID` = 12557 AND `LogTitle` = '实验室的学徒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12558,'zhCN','惧刃豹专精:准备突袭' FROM `quest_template` WHERE `ID` = 12558 AND `LogTitle` IN ('狩猎恶刃豹：突然袭击','惧刃豹专精:准备突袭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '惧刃豹专精:准备突袭' WHERE `ID` = 12558 AND `LogTitle` = '狩猎恶刃豹：突然袭击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12559,'zhCN','甬道之门充能 - 造物者栖所' FROM `quest_template` WHERE `ID` = 12559 AND `LogTitle` IN ('打开界门 - 造物者之座','甬道之门充能 - 造物者栖所')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '甬道之门充能 - 造物者栖所' WHERE `ID` = 12559 AND `LogTitle` = '打开界门 - 造物者之座';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12560,'zhCN','鳄鱼专精:谋划' FROM `quest_template` WHERE `ID` = 12560 AND `LogTitle` IN ('狩猎鳄鱼：计划','鳄鱼专精:谋划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鳄鱼专精:谋划' WHERE `ID` = 12560 AND `LogTitle` = '狩猎鳄鱼：计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12561,'zhCN','信任问题' FROM `quest_template` WHERE `ID` = 12561 AND `LogTitle` IN ('信任危机','信任问题')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '信任问题' WHERE `ID` = 12561 AND `LogTitle` = '信任危机';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12564,'zhCN','食人妖巡逻:痛苦特效药' FROM `quest_template` WHERE `ID` = 12564 AND `LogTitle` IN ('巡逻员：止痛药','食人妖巡逻:痛苦特效药')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食人妖巡逻:痛苦特效药' WHERE `ID` = 12564 AND `LogTitle` = '巡逻员：止痛药';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12567,'zhCN','辛阿布瓦的祝福' FROM `quest_template` WHERE `ID` = 12567 AND `LogTitle` IN ('希姆埃巴的祝福','辛阿布瓦的祝福')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '辛阿布瓦的祝福' WHERE `ID` = 12567 AND `LogTitle` = '希姆埃巴的祝福';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12569,'zhCN','鳄鱼专精:伏击' FROM `quest_template` WHERE `ID` = 12569 AND `LogTitle` IN ('狩猎鳄鱼：伏击','鳄鱼专精:伏击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鳄鱼专精:伏击' WHERE `ID` = 12569 AND `LogTitle` = '狩猎鳄鱼：伏击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12577,'zhCN','回家啰!' FROM `quest_template` WHERE `ID` = 12577 AND `LogTitle` IN ('回家喽！','回家啰!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回家啰!' WHERE `ID` = 12577 AND `LogTitle` = '回家喽！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12583,'zhCN','坠毁的喷洒器' FROM `quest_template` WHERE `ID` = 12583 AND `LogTitle` IN ('坠毁的喷射器','坠毁的喷洒器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '坠毁的喷洒器' WHERE `ID` = 12583 AND `LogTitle` = '坠毁的喷射器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12585,'zhCN','食人妖巡逻:物质享受' FROM `quest_template` WHERE `ID` = 12585 AND `LogTitle` IN ('巡逻员：温暖的篝火','食人妖巡逻:物质享受')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食人妖巡逻:物质享受' WHERE `ID` = 12585 AND `LogTitle` = '巡逻员：温暖的篝火';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12589,'zhCN','后座力?什么后座力?' FROM `quest_template` WHERE `ID` = 12589 AND `LogTitle` IN ('后坐力？什么后坐力？','后座力?什么后座力?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '后座力?什么后座力?' WHERE `ID` = 12589 AND `LogTitle` = '后坐力？什么后坐力？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12591,'zhCN','食人妖巡逻:投弹' FROM `quest_template` WHERE `ID` = 12591 AND `LogTitle` IN ('巡逻员：扔手雷','食人妖巡逻:投弹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食人妖巡逻:投弹' WHERE `ID` = 12591 AND `LogTitle` = '巡逻员：扔手雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12592,'zhCN','伟大猎人的挑战' FROM `quest_template` WHERE `ID` = 12592 AND `LogTitle` IN ('猎人的挑战','伟大猎人的挑战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伟大猎人的挑战' WHERE `ID` = 12592 AND `LogTitle` = '猎人的挑战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12593,'zhCN','为巫妖王效力' FROM `quest_template` WHERE `ID` = 12593 AND `LogTitle` IN ('为巫妖王而战','为巫妖王效力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为巫妖王效力' WHERE `ID` = 12593 AND `LogTitle` = '为巫妖王而战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12594,'zhCN','食人妖巡逻:无法坐视' FROM `quest_template` WHERE `ID` = 12594 AND `LogTitle` IN ('巡逻员：清理场地','食人妖巡逻:无法坐视')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食人妖巡逻:无法坐视' WHERE `ID` = 12594 AND `LogTitle` = '巡逻员：清理场地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12595,'zhCN','搜寻更大的猎物' FROM `quest_template` WHERE `ID` = 12595 AND `LogTitle` IN ('更大的猎物','搜寻更大的猎物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '搜寻更大的猎物' WHERE `ID` = 12595 AND `LogTitle` = '更大的猎物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12597,'zhCN','痛苦特效药' FROM `quest_template` WHERE `ID` = 12597 AND `LogTitle` IN ('止痛药','痛苦特效药')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '痛苦特效药' WHERE `ID` = 12597 AND `LogTitle` = '止痛药';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12598,'zhCN','扔下去' FROM `quest_template` WHERE `ID` = 12598 AND `LogTitle` IN ('扔手雷','扔下去')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '扔下去' WHERE `ID` = 12598 AND `LogTitle` = '扔手雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12603,'zhCN','磨利你的爪子' FROM `quest_template` WHERE `ID` = 12603 AND `LogTitle` IN ('磨尖你的爪子','磨利你的爪子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '磨利你的爪子' WHERE `ID` = 12603 AND `LogTitle` = '磨尖你的爪子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12605,'zhCN','确保诱饵' FROM `quest_template` WHERE `ID` = 12605 AND `LogTitle` IN ('诱龙出巢','确保诱饵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '确保诱饵' WHERE `ID` = 12605 AND `LogTitle` = '诱龙出巢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12606,'zhCN','茧缚!' FROM `quest_template` WHERE `ID` = 12606 AND `LogTitle` IN ('茧中人','茧缚!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '茧缚!' WHERE `ID` = 12606 AND `LogTitle` = '茧中人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12607,'zhCN','一个长毛象任务' FROM `quest_template` WHERE `ID` = 12607 AND `LogTitle` IN ('驯服猛犸象','一个长毛象任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一个长毛象任务' WHERE `ID` = 12607 AND `LogTitle` = '驯服猛犸象';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12610,'zhCN','剪掉他们的翅膀' FROM `quest_template` WHERE `ID` = 12610 AND `LogTitle` IN ('蝙蝠翅膀','剪掉他们的翅膀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '剪掉他们的翅膀' WHERE `ID` = 12610 AND `LogTitle` = '蝙蝠翅膀';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12612,'zhCN','倾倒之柱' FROM `quest_template` WHERE `ID` = 12612 AND `LogTitle` IN ('倒塌的水晶柱','倾倒之柱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '倾倒之柱' WHERE `ID` = 12612 AND `LogTitle` = '倒塌的水晶柱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12613,'zhCN','甬道之门充能 - 造物者瞰台' FROM `quest_template` WHERE `ID` = 12613 AND `LogTitle` IN ('打开界门 - 造物者悬台','甬道之门充能 - 造物者瞰台')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '甬道之门充能 - 造物者瞰台' WHERE `ID` = 12613 AND `LogTitle` = '打开界门 - 造物者悬台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12617,'zhCN','灭绝入侵者' FROM `quest_template` WHERE `ID` = 12617 AND `LogTitle` IN ('消灭入侵者','灭绝入侵者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '灭绝入侵者' WHERE `ID` = 12617 AND `LogTitle` = '消灭入侵者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12618,'zhCN','辛托加的祝福' FROM `quest_template` WHERE `ID` = 12618 AND `LogTitle` IN ('希姆托加的祝福','辛托加的祝福')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '辛托加的祝福' WHERE `ID` = 12618 AND `LogTitle` = '希姆托加的祝福';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12619,'zhCN','纹饰符文刃' FROM `quest_template` WHERE `ID` = 12619 AND `LogTitle` IN ('符文之剑','纹饰符文刃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '纹饰符文刃' WHERE `ID` = 12619 AND `LogTitle` = '符文之剑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12620,'zhCN','生命守护者之怒' FROM `quest_template` WHERE `ID` = 12620 AND `LogTitle` IN ('生命守卫者之怒','生命守护者之怒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '生命守护者之怒' WHERE `ID` = 12620 AND `LogTitle` = '生命守卫者之怒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12621,'zhCN','芙蕾雅的契约' FROM `quest_template` WHERE `ID` = 12621 AND `LogTitle` IN ('弗蕾亚的契约','芙蕾雅的契约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '芙蕾雅的契约' WHERE `ID` = 12621 AND `LogTitle` = '弗蕾亚的契约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12626,'zhCN','诅咒连队' FROM `quest_template` WHERE `ID` = 12626 AND `LogTitle` IN ('诅咒连','诅咒连队')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诅咒连队' WHERE `ID` = 12626 AND `LogTitle` = '诅咒连';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12627,'zhCN','突破金阿莱' FROM `quest_template` WHERE `ID` = 12627 AND `LogTitle` IN ('横扫金亚莱','突破金阿莱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '突破金阿莱' WHERE `ID` = 12627 AND `LogTitle` = '横扫金亚莱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12628,'zhCN','与哈寇亚谈话' FROM `quest_template` WHERE `ID` = 12628 AND `LogTitle` IN ('与哈克娅交谈','与哈寇亚谈话')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与哈寇亚谈话' WHERE `ID` = 12628 AND `LogTitle` = '与哈克娅交谈';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12629,'zhCN','你可以逃，但你躲不了' FROM `quest_template` WHERE `ID` = 12629 AND `LogTitle` IN ('无处可藏','你可以逃，但你躲不了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你可以逃，但你躲不了' WHERE `ID` = 12629 AND `LogTitle` = '无处可藏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12630,'zhCN','踢纳斯、拿毛发' FROM `quest_template` WHERE `ID` = 12630 AND `LogTitle` IN ('纳斯和巨魔的毛发','踢纳斯、拿毛发')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '踢纳斯、拿毛发' WHERE `ID` = 12630 AND `LogTitle` = '纳斯和巨魔的毛发';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12631,'zhCN','某种邀请…' FROM `quest_template` WHERE `ID` = 12631 AND `LogTitle` IN ('某种邀请……','某种邀请…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '某种邀请…' WHERE `ID` = 12631 AND `LogTitle` = '某种邀请……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12633,'zhCN','黑暗呼唤' FROM `quest_template` WHERE `ID` = 12633 AND `LogTitle` IN ('黑暗的召唤','黑暗呼唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑暗呼唤' WHERE `ID` = 12633 AND `LogTitle` = '黑暗的召唤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12634,'zhCN','有些人会打成柠檬汁，有些人会酿成酒' FROM `quest_template` WHERE `ID` = 12634 AND `LogTitle` IN ('酿酒的材料','有些人会打成柠檬汁，有些人会酿成酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有些人会打成柠檬汁，有些人会酿成酒' WHERE `ID` = 12634 AND `LogTitle` = '酿酒的材料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12635,'zhCN','雪豹女神的圣物' FROM `quest_template` WHERE `ID` = 12635 AND `LogTitle` IN ('雪豹之神的圣物','雪豹女神的圣物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雪豹女神的圣物' WHERE `ID` = 12635 AND `LogTitle` = '雪豹之神的圣物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12639,'zhCN','冰冻土元素' FROM `quest_template` WHERE `ID` = 12639 AND `LogTitle` IN ('冻土精华','冰冻土元素')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰冻土元素' WHERE `ID` = 12639 AND `LogTitle` = '冻土精华';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12640,'zhCN','封闭裂隙' FROM `quest_template` WHERE `ID` = 12640 AND `LogTitle` IN ('封印裂隙','封闭裂隙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '封闭裂隙' WHERE `ID` = 12640 AND `LogTitle` = '封印裂隙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12642,'zhCN','鲁诺克之灵' FROM `quest_template` WHERE `ID` = 12642 AND `LogTitle` IN ('伦诺克之魂','鲁诺克之灵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鲁诺克之灵' WHERE `ID` = 12642 AND `LogTitle` = '伦诺克之魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12646,'zhCN','我的预言者，我的敌人' FROM `quest_template` WHERE `ID` = 12646 AND `LogTitle` IN ('我的先知，我的敌人','我的预言者，我的敌人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我的预言者，我的敌人' WHERE `ID` = 12646 AND `LogTitle` = '我的先知，我的敌人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12647,'zhCN','苦难的尽头' FROM `quest_template` WHERE `ID` = 12647 AND `LogTitle` IN ('结束痛苦','苦难的尽头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '苦难的尽头' WHERE `ID` = 12647 AND `LogTitle` = '结束痛苦';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12648,'zhCN','装扮' FROM `quest_template` WHERE `ID` = 12648 AND `LogTitle` IN ('乔装打扮','装扮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '装扮' WHERE `ID` = 12648 AND `LogTitle` = '乔装打扮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12649,'zhCN','着装!' FROM `quest_template` WHERE `ID` = 12649 AND `LogTitle` IN ('乔装打扮！','着装!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '着装!' WHERE `ID` = 12649 AND `LogTitle` = '乔装打扮！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12651,'zhCN','湖畔起降场' FROM `quest_template` WHERE `ID` = 12651 AND `LogTitle` IN ('湖边着陆场','湖畔起降场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '湖畔起降场' WHERE `ID` = 12651 AND `LogTitle` = '湖边着陆场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12652,'zhCN','喂食食尸鬼' FROM `quest_template` WHERE `ID` = 12652 AND `LogTitle` IN ('喂饱食尸鬼','喂食食尸鬼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喂食食尸鬼' WHERE `ID` = 12652 AND `LogTitle` = '喂饱食尸鬼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12653,'zhCN','返回哈寇亚处' FROM `quest_template` WHERE `ID` = 12653 AND `LogTitle` IN ('返回哈克娅身边','返回哈寇亚处')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '返回哈寇亚处' WHERE `ID` = 12653 AND `LogTitle` = '返回哈克娅身边';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12654,'zhCN','兼差猎人' FROM `quest_template` WHERE `ID` = 12654 AND `LogTitle` IN ('兼职猎人','兼差猎人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '兼差猎人' WHERE `ID` = 12654 AND `LogTitle` = '兼职猎人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12656,'zhCN','辛茹克的祝福' FROM `quest_template` WHERE `ID` = 12656 AND `LogTitle` IN ('希姆鲁克的祝福','辛茹克的祝福')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '辛茹克的祝福' WHERE `ID` = 12656 AND `LogTitle` = '希姆鲁克的祝福';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12658,'zhCN','我的大鹏宠物' FROM `quest_template` WHERE `ID` = 12658 AND `LogTitle` IN ('我的宠物大鹏','我的大鹏宠物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我的大鹏宠物' WHERE `ID` = 12658 AND `LogTitle` = '我的宠物大鹏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12659,'zhCN','割头皮!' FROM `quest_template` WHERE `ID` = 12659 AND `LogTitle` IN ('巫毒头饰！','割头皮!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '割头皮!' WHERE `ID` = 12659 AND `LogTitle` = '巫毒头饰！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12660,'zhCN','毁灭武器' FROM `quest_template` WHERE `ID` = 12660 AND `LogTitle` IN ('毁灭性的武器','毁灭武器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '毁灭武器' WHERE `ID` = 12660 AND `LogTitle` = '毁灭性的武器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12661,'zhCN','渗透沃塔鲁斯' FROM `quest_template` WHERE `ID` = 12661 AND `LogTitle` IN ('潜入沃尔塔鲁斯','渗透沃塔鲁斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '渗透沃塔鲁斯' WHERE `ID` = 12661 AND `LogTitle` = '潜入沃尔塔鲁斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12662,'zhCN','宰掉希伯金' FROM `quest_template` WHERE `ID` = 12662 AND `LogTitle` IN ('击落赫布金','宰掉希伯金')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '宰掉希伯金' WHERE `ID` = 12662 AND `LogTitle` = '击落赫布金';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12665,'zhCN','我感应到不安' FROM `quest_template` WHERE `ID` = 12665 AND `LogTitle` IN ('不祥的扰动','我感应到不安')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我感应到不安' WHERE `ID` = 12665 AND `LogTitle` = '不祥的扰动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12666,'zhCN','进入幽界的准备' FROM `quest_template` WHERE `ID` = 12666 AND `LogTitle` IN ('进入灵界的准备','进入幽界的准备')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进入幽界的准备' WHERE `ID` = 12666 AND `LogTitle` = '进入灵界的准备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12669,'zhCN','目前为止一切都很糟' FROM `quest_template` WHERE `ID` = 12669 AND `LogTitle` IN ('当前为止，一切很糟','目前为止一切都很糟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '目前为止一切都很糟' WHERE `ID` = 12669 AND `LogTitle` = '当前为止，一切很糟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12671,'zhCN','空中侦察' FROM `quest_template` WHERE `ID` = 12671 AND `LogTitle` IN ('侦察飞行','空中侦察')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '空中侦察' WHERE `ID` = 12671 AND `LogTitle` = '侦察飞行';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12674,'zhCN','地狱会愤怒' FROM `quest_template` WHERE `ID` = 12674 AND `LogTitle` IN ('地狱的复仇','地狱会愤怒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '地狱会愤怒' WHERE `ID` = 12674 AND `LogTitle` = '地狱的复仇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12675,'zhCN','最后一件事' FROM `quest_template` WHERE `ID` = 12675 AND `LogTitle` IN ('最后一步','最后一件事')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最后一件事' WHERE `ID` = 12675 AND `LogTitle` = '最后一步';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12676,'zhCN','破坏工作' FROM `quest_template` WHERE `ID` = 12676 AND `LogTitle` IN ('爆破活动','破坏工作')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破坏工作' WHERE `ID` = 12676 AND `LogTitle` = '爆破活动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12677,'zhCN','危险物质' FROM `quest_template` WHERE `ID` = 12677 AND `LogTitle` IN ('危险的材料','危险物质')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '危险物质' WHERE `ID` = 12677 AND `LogTitle` = '危险的材料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12678,'zhCN','混沌所驱，让苦难控制你的情感' FROM `quest_template` WHERE `ID` = 12678 AND `LogTitle` IN ('混乱战车，苦痛驭之','混沌所驱，让苦难控制你的情感')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '混沌所驱，让苦难控制你的情感' WHERE `ID` = 12678 AND `LogTitle` = '混乱战车，苦痛驭之';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12679,'zhCN','今晚我们在避风郡用餐' FROM `quest_template` WHERE `ID` = 12679 AND `LogTitle` IN ('今夜，我们在海文郡欢宴！','今晚我们在避风郡用餐')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '今晚我们在避风郡用餐' WHERE `ID` = 12679 AND `LogTitle` = '今夜，我们在海文郡欢宴！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12680,'zhCN','侠盗猎马手里' FROM `quest_template` WHERE `ID` = 12680 AND `LogTitle` IN ('阿彻鲁斯战马','侠盗猎马手里')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '侠盗猎马手里' WHERE `ID` = 12680 AND `LogTitle` = '阿彻鲁斯战马';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12684,'zhCN','逝神之血' FROM `quest_template` WHERE `ID` = 12684 AND `LogTitle` IN ('死去神灵的血液','逝神之血')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逝神之血' WHERE `ID` = 12684 AND `LogTitle` = '死去神灵的血液';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12686,'zhCN','忍无可忍' FROM `quest_template` WHERE `ID` = 12686 AND `LogTitle` IN ('不能容忍','忍无可忍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '忍无可忍' WHERE `ID` = 12686 AND `LogTitle` = '不能容忍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12687,'zhCN','进入阴影之境' FROM `quest_template` WHERE `ID` = 12687 AND `LogTitle` IN ('进入暗影界','进入阴影之境')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进入阴影之境' WHERE `ID` = 12687 AND `LogTitle` = '进入暗影界';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12688,'zhCN','设计工程灾难' FROM `quest_template` WHERE `ID` = 12688 AND `LogTitle` IN ('工程师的逃亡','设计工程灾难')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '设计工程灾难' WHERE `ID` = 12688 AND `LogTitle` = '工程师的逃亡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12693,'zhCN','獾狼怪阵营选择追踪' FROM `quest_template` WHERE `ID` = 12693 AND `LogTitle` IN ('狼獾人阵营','獾狼怪阵营选择追踪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '獾狼怪阵营选择追踪' WHERE `ID` = 12693 AND `LogTitle` = '狼獾人阵营';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12696,'zhCN','空中监视' FROM `quest_template` WHERE `ID` = 12696 AND `LogTitle` IN ('空中侦察','空中监视')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '空中监视' WHERE `ID` = 12696 AND `LogTitle` = '空中侦察';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12697,'zhCN','‘收割者’高希' FROM `quest_template` WHERE `ID` = 12697 AND `LogTitle` IN ('收割者戈提克','‘收割者’高希')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘收割者’高希' WHERE `ID` = 12697 AND `LogTitle` = '收割者戈提克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12698,'zhCN','好礼送不完' FROM `quest_template` WHERE `ID` = 12698 AND `LogTitle` IN ('收割者的礼物','好礼送不完')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '好礼送不完' WHERE `ID` = 12698 AND `LogTitle` = '收割者的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12699,'zhCN','难堪的插曲' FROM `quest_template` WHERE `ID` = 12699 AND `LogTitle` IN ('尴尬的处境','难堪的插曲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '难堪的插曲' WHERE `ID` = 12699 AND `LogTitle` = '尴尬的处境';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12701,'zhCN','圣光之尖大屠杀' FROM `quest_template` WHERE `ID` = 12701 AND `LogTitle` IN ('炮轰圣光哨站','圣光之尖大屠杀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣光之尖大屠杀' WHERE `ID` = 12701 AND `LogTitle` = '炮轰圣光哨站';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12702,'zhCN','鸡派对!' FROM `quest_template` WHERE `ID` = 12702 AND `LogTitle` IN ('抓鸡狂欢节！','鸡派对!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鸡派对!' WHERE `ID` = 12702 AND `LogTitle` = '抓鸡狂欢节！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12715,'zhCN','缅怀墓穴' FROM `quest_template` WHERE `ID` = 12715 AND `LogTitle` IN ('追忆墓穴','缅怀墓穴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '缅怀墓穴' WHERE `ID` = 12715 AND `LogTitle` = '追忆墓穴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12716,'zhCN','瘟疫使者的要求' FROM `quest_template` WHERE `ID` = 12716 AND `LogTitle` IN ('药剂师的要求','瘟疫使者的要求')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '瘟疫使者的要求' WHERE `ID` = 12716 AND `LogTitle` = '药剂师的要求';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12717,'zhCN','诺斯特调' FROM `quest_template` WHERE `ID` = 12717 AND `LogTitle` IN ('诺斯的特殊药剂','诺斯特调')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诺斯特调' WHERE `ID` = 12717 AND `LogTitle` = '诺斯的特殊药剂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12718,'zhCN','用更多的颅骨来酿制' FROM `quest_template` WHERE `ID` = 12718 AND `LogTitle` IN ('更多的徽记','用更多的颅骨来酿制')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '用更多的颅骨来酿制' WHERE `ID` = 12718 AND `LogTitle` = '更多的徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12719,'zhCN','无处可逃，无处可躲' FROM `quest_template` WHERE `ID` = 12719 AND `LogTitle` IN ('无路可逃，无处可藏','无处可逃，无处可躲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '无处可逃，无处可躲' WHERE `ID` = 12719 AND `LogTitle` = '无路可逃，无处可藏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12722,'zhCN','待宰羔羊' FROM `quest_template` WHERE `ID` = 12722 AND `LogTitle` IN ('羊入虎口','待宰羔羊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '待宰羔羊' WHERE `ID` = 12722 AND `LogTitle` = '羊入虎口';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12723,'zhCN','在血色防线后方' FROM `quest_template` WHERE `ID` = 12723 AND `LogTitle` IN ('深入血色敌后','在血色防线后方')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在血色防线后方' WHERE `ID` = 12723 AND `LogTitle` = '深入血色敌后';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12724,'zhCN','正义十字军之道' FROM `quest_template` WHERE `ID` = 12724 AND `LogTitle` IN ('十字军的巡逻路线','正义十字军之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '正义十字军之道' WHERE `ID` = 12724 AND `LogTitle` = '十字军的巡逻路线';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12725,'zhCN','亡者兄弟' FROM `quest_template` WHERE `ID` = 12725 AND `LogTitle` IN ('死亡骑士的兄弟情谊','亡者兄弟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '亡者兄弟' WHERE `ID` = 12725 AND `LogTitle` = '死亡骑士的兄弟情谊';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12727,'zhCN','血腥突围' FROM `quest_template` WHERE `ID` = 12727 AND `LogTitle` IN ('杀出一条血路','血腥突围')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血腥突围' WHERE `ID` = 12727 AND `LogTitle` = '杀出一条血路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12728,'zhCN','监控裂口:冬鳍洞窟' FROM `quest_template` WHERE `ID` = 12728 AND `LogTitle` IN ('监视裂谷：冬鳞洞穴','监控裂口:冬鳍洞窟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '监控裂口:冬鳍洞窟' WHERE `ID` = 12728 AND `LogTitle` = '监视裂谷：冬鳞洞穴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12729,'zhCN','诸神已然开口' FROM `quest_template` WHERE `ID` = 12729 AND `LogTitle` IN ('诸神的指引','诸神已然开口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诸神已然开口' WHERE `ID` = 12729 AND `LogTitle` = '诸神的指引';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12732,'zhCN','心脏血液的力量' FROM `quest_template` WHERE `ID` = 12732 AND `LogTitle` IN ('日灼之力','心脏血液的力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '心脏血液的力量' WHERE `ID` = 12732 AND `LogTitle` = '日灼之力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12736,'zhCN','冥思之歌' FROM `quest_template` WHERE `ID` = 12736 AND `LogTitle` IN ('沉思之歌','冥思之歌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冥思之歌' WHERE `ID` = 12736 AND `LogTitle` = '沉思之歌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12739,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12739 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12739 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12741,'zhCN','暴风的力量' FROM `quest_template` WHERE `ID` = 12741 AND `LogTitle` IN ('雷雨之力','暴风的力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暴风的力量' WHERE `ID` = 12741 AND `LogTitle` = '雷雨之力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12742,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12742 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12742 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12743,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12743 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12743 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12744,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12744 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12744 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12745,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12745 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12745 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12746,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12746 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12746 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12747,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12747 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12747 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12748,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12748 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12748 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12749,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12749 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12749 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12750,'zhCN','特别惊喜' FROM `quest_template` WHERE `ID` = 12750 AND `LogTitle` IN ('特殊的怜悯','特别惊喜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '特别惊喜' WHERE `ID` = 12750 AND `LogTitle` = '特殊的怜悯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12754,'zhCN','瞰台伏击' FROM `quest_template` WHERE `ID` = 12754 AND `LogTitle` IN ('悬崖伏击','瞰台伏击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '瞰台伏击' WHERE `ID` = 12754 AND `LogTitle` = '悬崖伏击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12755,'zhCN','与命运相见' FROM `quest_template` WHERE `ID` = 12755 AND `LogTitle` IN ('命运的交汇点','与命运相见')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与命运相见' WHERE `ID` = 12755 AND `LogTitle` = '命运的交汇点';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12756,'zhCN','血色突袭军出线' FROM `quest_template` WHERE `ID` = 12756 AND `LogTitle` IN ('血色先锋军','血色突袭军出线')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血色突袭军出线' WHERE `ID` = 12756 AND `LogTitle` = '血色先锋军';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12759,'zhCN','战争工具' FROM `quest_template` WHERE `ID` = 12759 AND `LogTitle` IN ('战争的工具','战争工具')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争工具' WHERE `ID` = 12759 AND `LogTitle` = '战争的工具';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12762,'zhCN','伟大诸神的力量' FROM `quest_template` WHERE `ID` = 12762 AND `LogTitle` IN ('造物主的力量','伟大诸神的力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伟大诸神的力量' WHERE `ID` = 12762 AND `LogTitle` = '造物主的力量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12766,'zhCN','与你的大使谈谈' FROM `quest_template` WHERE `ID` = 12766 AND `LogTitle` IN ('与你们的大使相谈','与你的大使谈谈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与你的大使谈谈' WHERE `ID` = 12766 AND `LogTitle` = '与你们的大使相谈';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12767,'zhCN','与你的大使谈谈' FROM `quest_template` WHERE `ID` = 12767 AND `LogTitle` IN ('与你们的大使相谈','与你的大使谈谈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与你的大使谈谈' WHERE `ID` = 12767 AND `LogTitle` = '与你们的大使相谈';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12778,'zhCN','血色天启' FROM `quest_template` WHERE `ID` = 12778 AND `LogTitle` IN ('血色十字军的末日','血色天启')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血色天启' WHERE `ID` = 12778 AND `LogTitle` = '血色十字军的末日';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12779,'zhCN','万事万物的终结……' FROM `quest_template` WHERE `ID` = 12779 AND `LogTitle` IN ('万物的终结……','万事万物的终结……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '万事万物的终结……' WHERE `ID` = 12779 AND `LogTitle` = '万物的终结……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12785,'zhCN','奥格玛' FROM `quest_template` WHERE `ID` = 12785 AND `LogTitle` IN ('奥格瑞玛','奥格玛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奥格玛' WHERE `ID` = 12785 AND `LogTitle` = '奥格瑞玛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12798,'zhCN','众剑套卡' FROM `quest_template` WHERE `ID` = 12798 AND `LogTitle` IN ('长剑套牌','众剑套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '众剑套卡' WHERE `ID` = 12798 AND `LogTitle` = '长剑套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12802,'zhCN','我心与你同在' FROM `quest_template` WHERE `ID` = 12802 AND `LogTitle` IN ('尽在掌控','我心与你同在')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我心与你同在' WHERE `ID` = 12802 AND `LogTitle` = '尽在掌控';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12803,'zhCN','自然之力' FROM `quest_template` WHERE `ID` = 12803 AND `LogTitle` IN ('自然的力量','自然之力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然之力' WHERE `ID` = 12803 AND `LogTitle` = '自然的力量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12804,'zhCN','适合猎人的肉排' FROM `quest_template` WHERE `ID` = 12804 AND `LogTitle` IN ('猎人们的肉排','适合猎人的肉排')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '适合猎人的肉排' WHERE `ID` = 12804 AND `LogTitle` = '猎人们的肉排';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12805,'zhCN','抢救生命之力' FROM `quest_template` WHERE `ID` = 12805 AND `LogTitle` IN ('回收生命的力量','抢救生命之力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抢救生命之力' WHERE `ID` = 12805 AND `LogTitle` = '回收生命的力量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12806,'zhCN','全速前往高地!' FROM `quest_template` WHERE `ID` = 12806 AND `LogTitle` IN ('全速赶往死亡高地！','全速前往高地!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '全速前往高地!' WHERE `ID` = 12806 AND `LogTitle` = '全速赶往死亡高地！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12807,'zhCN','至今的故事…' FROM `quest_template` WHERE `ID` = 12807 AND `LogTitle` IN ('迄今为止的故事……','至今的故事…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '至今的故事…' WHERE `ID` = 12807 AND `LogTitle` = '迄今为止的故事……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12812,'zhCN','奥格玛' FROM `quest_template` WHERE `ID` = 12812 AND `LogTitle` IN ('奥格瑞玛','奥格玛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奥格玛' WHERE `ID` = 12812 AND `LogTitle` = '奥格瑞玛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12813,'zhCN','从他们的尸体上复苏!' FROM `quest_template` WHERE `ID` = 12813 AND `LogTitle` IN ('转化尸体','从他们的尸体上复苏!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从他们的尸体上复苏!' WHERE `ID` = 12813 AND `LogTitle` = '转化尸体';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12814,'zhCN','你会需要一头狮鹫兽' FROM `quest_template` WHERE `ID` = 12814 AND `LogTitle` IN ('你需要狮鹫','你会需要一头狮鹫兽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '你会需要一头狮鹫兽' WHERE `ID` = 12814 AND `LogTitle` = '你需要狮鹫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12815,'zhCN','禁航区' FROM `quest_template` WHERE `ID` = 12815 AND `LogTitle` IN ('禁飞区','禁航区')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '禁航区' WHERE `ID` = 12815 AND `LogTitle` = '禁飞区';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12816,'zhCN','调查银月城的天谴军团' FROM `quest_template` WHERE `ID` = 12816 AND `LogTitle` IN ('调查银月城的天灾入侵','调查银月城的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查银月城的天谴军团' WHERE `ID` = 12816 AND `LogTitle` = '调查银月城的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12817,'zhCN','调查艾克索达的天谴军团' FROM `quest_template` WHERE `ID` = 12817 AND `LogTitle` IN ('调查埃索达的天灾入侵','调查艾克索达的天谴军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '调查艾克索达的天谴军团' WHERE `ID` = 12817 AND `LogTitle` = '调查埃索达的天灾入侵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12818,'zhCN','清理' FROM `quest_template` WHERE `ID` = 12818 AND `LogTitle` IN ('清理残骸','清理')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '清理' WHERE `ID` = 12818 AND `LogTitle` = '清理残骸';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12821,'zhCN','打开后门' FROM `quest_template` WHERE `ID` = 12821 AND `LogTitle` IN ('开后门','打开后门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '打开后门' WHERE `ID` = 12821 AND `LogTitle` = '开后门';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12822,'zhCN','不知恐惧为何物' FROM `quest_template` WHERE `ID` = 12822 AND `LogTitle` IN ('无所畏惧','不知恐惧为何物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不知恐惧为何物' WHERE `ID` = 12822 AND `LogTitle` = '无所畏惧';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12823,'zhCN','天衣无缝的计划' FROM `quest_template` WHERE `ID` = 12823 AND `LogTitle` IN ('完美的计划','天衣无缝的计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '天衣无缝的计划' WHERE `ID` = 12823 AND `LogTitle` = '完美的计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12827,'zhCN','回收干粮再利用' FROM `quest_template` WHERE `ID` = 12827 AND `LogTitle` IN ('收集粮食','回收干粮再利用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回收干粮再利用' WHERE `ID` = 12827 AND `LogTitle` = '收集粮食';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12830,'zhCN','重新获得矿石' FROM `quest_template` WHERE `ID` = 12830 AND `LogTitle` IN ('收集矿石','重新获得矿石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重新获得矿石' WHERE `ID` = 12830 AND `LogTitle` = '收集矿石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12831,'zhCN','只忘一半' FROM `quest_template` WHERE `ID` = 12831 AND `LogTitle` IN ('未被遗忘','只忘一半')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '只忘一半' WHERE `ID` = 12831 AND `LogTitle` = '未被遗忘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12832,'zhCN','苦涩的启程' FROM `quest_template` WHERE `ID` = 12832 AND `LogTitle` IN ('痛苦的离别','苦涩的启程')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '苦涩的启程' WHERE `ID` = 12832 AND `LogTitle` = '痛苦的离别';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12833,'zhCN','存货过多' FROM `quest_template` WHERE `ID` = 12833 AND `LogTitle` IN ('库存过剩','存货过多')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '存货过多' WHERE `ID` = 12833 AND `LogTitle` = '库存过剩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12835,'zhCN','全部长大' FROM `quest_template` WHERE `ID` = 12835 AND `LogTitle` IN ('长大成人','全部长大')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '全部长大' WHERE `ID` = 12835 AND `LogTitle` = '长大成人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12838,'zhCN','情报收集' FROM `quest_template` WHERE `ID` = 12838 AND `LogTitle` IN ('收集情报','情报收集')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '情报收集' WHERE `ID` = 12838 AND `LogTitle` = '收集情报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12839,'zhCN','上将的伟大计划' FROM `quest_template` WHERE `ID` = 12839 AND `LogTitle` IN ('元帅的计划','上将的伟大计划')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '上将的伟大计划' WHERE `ID` = 12839 AND `LogTitle` = '元帅的计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12841,'zhCN','老太婆的交易' FROM `quest_template` WHERE `ID` = 12841 AND `LogTitle` IN ('女巫的交易','老太婆的交易')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '老太婆的交易' WHERE `ID` = 12841 AND `LogTitle` = '女巫的交易';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12844,'zhCN','装备回收' FROM `quest_template` WHERE `ID` = 12844 AND `LogTitle` IN ('夺回设备','装备回收')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '装备回收' WHERE `ID` = 12844 AND `LogTitle` = '夺回设备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12849,'zhCN','血魄、冰霜与秽邪之力' FROM `quest_template` WHERE `ID` = 12849 AND `LogTitle` IN ('鲜血、冰霜与邪恶的力量','血魄、冰霜与秽邪之力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血魄、冰霜与秽邪之力' WHERE `ID` = 12849 AND `LogTitle` = '鲜血、冰霜与邪恶的力量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12850,'zhCN','向天谴指挥官萨拉诺报到' FROM `quest_template` WHERE `ID` = 12850 AND `LogTitle` IN ('向天灾指挥官萨拉诺尔报到','向天谴指挥官萨拉诺报到')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '向天谴指挥官萨拉诺报到' WHERE `ID` = 12850 AND `LogTitle` = '向天灾指挥官萨拉诺尔报到';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12851,'zhCN','骑上熊背' FROM `quest_template` WHERE `ID` = 12851 AND `LogTitle` IN ('骑熊作战','骑上熊背')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '骑上熊背' WHERE `ID` = 12851 AND `LogTitle` = '骑熊作战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12853,'zhCN','华丽登场!' FROM `quest_template` WHERE `ID` = 12853 AND `LogTitle` IN ('豪华的体验！','华丽登场!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '华丽登场!' WHERE `ID` = 12853 AND `LogTitle` = '豪华的体验！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12854,'zhCN','跟随布莱恩的足迹' FROM `quest_template` WHERE `ID` = 12854 AND `LogTitle` IN ('布莱恩的踪迹','跟随布莱恩的足迹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '跟随布莱恩的足迹' WHERE `ID` = 12854 AND `LogTitle` = '布莱恩的踪迹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12856,'zhCN','冰冷之心' FROM `quest_template` WHERE `ID` = 12856 AND `LogTitle` IN ('冰冷的心','冰冷之心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰冷之心' WHERE `ID` = 12856 AND `LogTitle` = '冰冷的心';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12857,'zhCN','悬赏: 怒鬃的蹼' FROM `quest_template` WHERE `ID` = 12857 AND `LogTitle` IN ('悬赏：怒鬃的鳍肢','悬赏: 怒鬃的蹼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '悬赏: 怒鬃的蹼' WHERE `ID` = 12857 AND `LogTitle` = '悬赏：怒鬃的鳍肢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12859,'zhCN','这个赞:火还很烫!' FROM `quest_template` WHERE `ID` = 12859 AND `LogTitle` IN ('火仍在烧！','这个赞:火还很烫!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '这个赞:火还很烫!' WHERE `ID` = 12859 AND `LogTitle` = '火仍在烧！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12863,'zhCN','致谢' FROM `quest_template` WHERE `ID` = 12863 AND `LogTitle` IN ('表示感谢','致谢')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '致谢' WHERE `ID` = 12863 AND `LogTitle` = '表示感谢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12864,'zhCN','消失的斥候' FROM `quest_template` WHERE `ID` = 12864 AND `LogTitle` IN ('失踪的斥候','消失的斥候')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '消失的斥候' WHERE `ID` = 12864 AND `LogTitle` = '失踪的斥候';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12866,'zhCN','击退来犯者' FROM `quest_template` WHERE `ID` = 12866 AND `LogTitle` IN ('震慑侵犯者','击退来犯者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '击退来犯者' WHERE `ID` = 12866 AND `LogTitle` = '震慑侵犯者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12867,'zhCN','偷婴贼' FROM `quest_template` WHERE `ID` = 12867 AND `LogTitle` IN ('偷宝宝的鹰身人','偷婴贼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '偷婴贼' WHERE `ID` = 12867 AND `LogTitle` = '偷宝宝的鹰身人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12868,'zhCN','西拉纳·冰啸' FROM `quest_template` WHERE `ID` = 12868 AND `LogTitle` IN ('希尔拉娜·冰啸','西拉纳·冰啸')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '西拉纳·冰啸' WHERE `ID` = 12868 AND `LogTitle` = '希尔拉娜·冰啸';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12870,'zhCN','远古圣物' FROM `quest_template` WHERE `ID` = 12870 AND `LogTitle` IN ('远古的圣物','远古圣物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '远古圣物' WHERE `ID` = 12870 AND `LogTitle` = '远古的圣物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12871,'zhCN','来自探索者联盟的援助' FROM `quest_template` WHERE `ID` = 12871 AND `LogTitle` IN ('探险者协会的帮助','来自探索者联盟的援助')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来自探索者联盟的援助' WHERE `ID` = 12871 AND `LogTitle` = '探险者协会的帮助';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12875,'zhCN','经验老到的导游' FROM `quest_template` WHERE `ID` = 12875 AND `LogTitle` IN ('经验丰富的向导','经验老到的导游')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '经验老到的导游' WHERE `ID` = 12875 AND `LogTitle` = '经验丰富的向导';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12877,'zhCN','孤独看守者' FROM `quest_template` WHERE `ID` = 12877 AND `LogTitle` IN ('孤独的守护者','孤独看守者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '孤独看守者' WHERE `ID` = 12877 AND `LogTitle` = '孤独的守护者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12880,'zhCN','探索大师' FROM `quest_template` WHERE `ID` = 12880 AND `LogTitle` IN ('探险大师','探索大师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '探索大师' WHERE `ID` = 12880 AND `LogTitle` = '探险大师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12889,'zhCN','标准控制台' FROM `quest_template` WHERE `ID` = 12889 AND `LogTitle` IN ('原型机控制台','标准控制台')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '标准控制台' WHERE `ID` = 12889 AND `LogTitle` = '原型机控制台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12890,'zhCN','要是大小重要的话……' FROM `quest_template` WHERE `ID` = 12890 AND `LogTitle` IN ('如果尺寸真的重要……','要是大小重要的话……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '要是大小重要的话……' WHERE `ID` = 12890 AND `LogTitle` = '如果尺寸真的重要……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12891,'zhCN','我有个点子，但首先……' FROM `quest_template` WHERE `ID` = 12891 AND `LogTitle` IN ('我有一计……','我有个点子，但首先……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我有个点子，但首先……' WHERE `ID` = 12891 AND `LogTitle` = '我有一计……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12893,'zhCN','解放你的心灵' FROM `quest_template` WHERE `ID` = 12893 AND `LogTitle` IN ('解放你的思想','解放你的心灵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解放你的心灵' WHERE `ID` = 12893 AND `LogTitle` = '解放你的思想';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12894,'zhCN','十字军前进营地' FROM `quest_template` WHERE `ID` = 12894 AND `LogTitle` IN ('北伐军前线营地','十字军前进营地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '十字军前进营地' WHERE `ID` = 12894 AND `LogTitle` = '北伐军前线营地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12900,'zhCN','制作鞍具' FROM `quest_template` WHERE `ID` = 12900 AND `LogTitle` IN ('制造挽具','制作鞍具')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '制作鞍具' WHERE `ID` = 12900 AND `LogTitle` = '制造挽具';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12901,'zhCN','无中生有' FROM `quest_template` WHERE `ID` = 12901 AND `LogTitle` IN ('从无到有','无中生有')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '无中生有' WHERE `ID` = 12901 AND `LogTitle` = '从无到有';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12903,'zhCN','这就是朋友的意义……' FROM `quest_template` WHERE `ID` = 12903 AND `LogTitle` IN ('朋友的意义……','这就是朋友的意义……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '这就是朋友的意义……' WHERE `ID` = 12903 AND `LogTitle` = '朋友的意义……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12904,'zhCN','圣光不会赐予我复仇' FROM `quest_template` WHERE `ID` = 12904 AND `LogTitle` IN ('圣光不能为我复仇','圣光不会赐予我复仇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣光不会赐予我复仇' WHERE `ID` = 12904 AND `LogTitle` = '圣光不能为我复仇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12905,'zhCN','残酷的米欧瑞德' FROM `quest_template` WHERE `ID` = 12905 AND `LogTitle` IN ('残酷的米尔德蕾','残酷的米欧瑞德')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '残酷的米欧瑞德' WHERE `ID` = 12905 AND `LogTitle` = '残酷的米尔德蕾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12910,'zhCN','嗅出犯人' FROM `quest_template` WHERE `ID` = 12910 AND `LogTitle` IN ('跟踪罪犯','嗅出犯人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '嗅出犯人' WHERE `ID` = 12910 AND `LogTitle` = '跟踪罪犯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12912,'zhCN','巨大风暴的迫近' FROM `quest_template` WHERE `ID` = 12912 AND `LogTitle` IN ('风暴将至','巨大风暴的迫近')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巨大风暴的迫近' WHERE `ID` = 12912 AND `LogTitle` = '风暴将至';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12913,'zhCN','说兽人语啊，老兄!' FROM `quest_template` WHERE `ID` = 12913 AND `LogTitle` IN ('讲兽人语会死吗？','说兽人语啊，老兄!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '说兽人语啊，老兄!' WHERE `ID` = 12913 AND `LogTitle` = '讲兽人语会死吗？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12914,'zhCN','拯救基默' FROM `quest_template` WHERE `ID` = 12914 AND `LogTitle` IN ('拯救盖米尔','拯救基默')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拯救基默' WHERE `ID` = 12914 AND `LogTitle` = '拯救盖米尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12916,'zhCN','我们唯一的希望' FROM `quest_template` WHERE `ID` = 12916 AND `LogTitle` IN ('唯一的希望','我们唯一的希望')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我们唯一的希望' WHERE `ID` = 12916 AND `LogTitle` = '唯一的希望';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12917,'zhCN','以风之声交谈' FROM `quest_template` WHERE `ID` = 12917 AND `LogTitle` IN ('寒风的声音','以风之声交谈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以风之声交谈' WHERE `ID` = 12917 AND `LogTitle` = '寒风的声音';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12918,'zhCN','宝石完美工法' FROM `quest_template` WHERE `ID` = 12918 AND `LogTitle` IN ('完美宝石','宝石完美工法')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '宝石完美工法' WHERE `ID` = 12918 AND `LogTitle` = '完美宝石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12920,'zhCN','追上布莱恩' FROM `quest_template` WHERE `ID` = 12920 AND `LogTitle` IN ('联络布莱恩','追上布莱恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '追上布莱恩' WHERE `ID` = 12920 AND `LogTitle` = '联络布莱恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12926,'zhCN','拼图的碎片' FROM `quest_template` WHERE `ID` = 12926 AND `LogTitle` IN ('拼图游戏','拼图的碎片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拼图的碎片' WHERE `ID` = 12926 AND `LogTitle` = '拼图游戏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12934,'zhCN','苦痛露天竞技场:超越次元!' FROM `quest_template` WHERE `ID` = 12934 AND `LogTitle` IN ('痛苦斗兽场：异界的对手！','苦痛露天竞技场:超越次元!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '苦痛露天竞技场:超越次元!' WHERE `ID` = 12934 AND `LogTitle` = '痛苦斗兽场：异界的对手！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12935,'zhCN','苦痛露天竞技场:巨牙世界末日!' FROM `quest_template` WHERE `ID` = 12935 AND `LogTitle` IN ('痛苦斗兽场：海象人的末日！','苦痛露天竞技场:巨牙世界末日!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '苦痛露天竞技场:巨牙世界末日!' WHERE `ID` = 12935 AND `LogTitle` = '痛苦斗兽场：海象人的末日！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12937,'zhCN','解救倒下者' FROM `quest_template` WHERE `ID` = 12937 AND `LogTitle` IN ('救死扶伤','解救倒下者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解救倒下者' WHERE `ID` = 12937 AND `LogTitle` = '救死扶伤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12949,'zhCN','取得钥匙' FROM `quest_template` WHERE `ID` = 12949 AND `LogTitle` IN ('夺取钥匙','取得钥匙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '取得钥匙' WHERE `ID` = 12949 AND `LogTitle` = '夺取钥匙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12952,'zhCN','宝石完美工法' FROM `quest_template` WHERE `ID` = 12952 AND `LogTitle` IN ('完美宝石','宝石完美工法')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '宝石完美工法' WHERE `ID` = 12952 AND `LogTitle` = '完美宝石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12953,'zhCN','烧吧，华尔基伦，烧吧' FROM `quest_template` WHERE `ID` = 12953 AND `LogTitle` IN ('燃烧吧，瓦基里安','烧吧，华尔基伦，烧吧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '烧吧，华尔基伦，烧吧' WHERE `ID` = 12953 AND `LogTitle` = '燃烧吧，瓦基里安';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12957,'zhCN','风暴冶炼奴隶' FROM `quest_template` WHERE `ID` = 12957 AND `LogTitle` IN ('雷铸铁矮人的奴隶','风暴冶炼奴隶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风暴冶炼奴隶' WHERE `ID` = 12957 AND `LogTitle` = '雷铸铁矮人的奴隶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12958,'zhCN','货品:血玉护符' FROM `quest_template` WHERE `ID` = 12958 AND `LogTitle` IN ('货单：血玉护符','货品:血玉护符')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '货品:血玉护符' WHERE `ID` = 12958 AND `LogTitle` = '货单：血玉护符';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12959,'zhCN','货品:发光象牙刻像' FROM `quest_template` WHERE `ID` = 12959 AND `LogTitle` IN ('货单：炽热鹿牙雕像','货品:发光象牙刻像')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '货品:发光象牙刻像' WHERE `ID` = 12959 AND `LogTitle` = '货单：炽热鹿牙雕像';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12960,'zhCN','货品:邪恶烈日胸针' FROM `quest_template` WHERE `ID` = 12960 AND `LogTitle` IN ('货单：邪恶太阳胸针','货品:邪恶烈日胸针')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '货品:邪恶烈日胸针' WHERE `ID` = 12960 AND `LogTitle` = '货单：邪恶太阳胸针';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12961,'zhCN','货品:错综龙骨刻像' FROM `quest_template` WHERE `ID` = 12961 AND `LogTitle` IN ('货单：精致龙骨雕像','货品:错综龙骨刻像')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '货品:错综龙骨刻像' WHERE `ID` = 12961 AND `LogTitle` = '货单：精致龙骨雕像';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12962,'zhCN','货品:光亮护甲圣物' FROM `quest_template` WHERE `ID` = 12962 AND `LogTitle` IN ('货单：光芒护甲圣物','货品:光亮护甲圣物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '货品:光亮护甲圣物' WHERE `ID` = 12962 AND `LogTitle` = '货单：光芒护甲圣物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12963,'zhCN','货品:移形烈日珍品' FROM `quest_template` WHERE `ID` = 12963 AND `LogTitle` IN ('货单：迅捷烈日古器','货品:移形烈日珍品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '货品:移形烈日珍品' WHERE `ID` = 12963 AND `LogTitle` = '货单：迅捷烈日古器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12964,'zhCN','黑暗矿石' FROM `quest_template` WHERE `ID` = 12964 AND `LogTitle` IN ('黑暗的矿石','黑暗矿石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑暗矿石' WHERE `ID` = 12964 AND `LogTitle` = '黑暗的矿石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12967,'zhCN','与元素作战' FROM `quest_template` WHERE `ID` = 12967 AND `LogTitle` IN ('元素之战','与元素作战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与元素作战' WHERE `ID` = 12967 AND `LogTitle` = '元素之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12968,'zhCN','优尔达的愚行' FROM `quest_template` WHERE `ID` = 12968 AND `LogTitle` IN ('伊尔达的愚行','优尔达的愚行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '优尔达的愚行' WHERE `ID` = 12968 AND `LogTitle` = '伊尔达的愚行';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12971,'zhCN','接受所有挑战' FROM `quest_template` WHERE `ID` = 12971 AND `LogTitle` IN ('迎接挑战者','接受所有挑战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '接受所有挑战' WHERE `ID` = 12971 AND `LogTitle` = '迎接挑战者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12979,'zhCN','黑暗护甲' FROM `quest_template` WHERE `ID` = 12979 AND `LogTitle` IN ('黑暗的护甲板','黑暗护甲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑暗护甲' WHERE `ID` = 12979 AND `LogTitle` = '黑暗的护甲板';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12980,'zhCN','护甲的秘密' FROM `quest_template` WHERE `ID` = 12980 AND `LogTitle` IN ('护甲板的秘密','护甲的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '护甲的秘密' WHERE `ID` = 12980 AND `LogTitle` = '护甲板的秘密';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12983,'zhCN','最后一头' FROM `quest_template` WHERE `ID` = 12983 AND `LogTitle` IN ('最后的母熊','最后一头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最后一头' WHERE `ID` = 12983 AND `LogTitle` = '最后的母熊';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12984,'zhCN','‘风暴降生’瓦杜然' FROM `quest_template` WHERE `ID` = 12984 AND `LogTitle` IN ('风暴之子瓦杜兰','‘风暴降生’瓦杜然')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘风暴降生’瓦杜然' WHERE `ID` = 12984 AND `LogTitle` = '风暴之子瓦杜兰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12993,'zhCN','巨大的威胁' FROM `quest_template` WHERE `ID` = 12993 AND `LogTitle` IN ('巨像的威胁','巨大的威胁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巨大的威胁' WHERE `ID` = 12993 AND `LogTitle` = '巨像的威胁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12994,'zhCN','间谍猎人' FROM `quest_template` WHERE `ID` = 12994 AND `LogTitle` IN ('猎杀间谍','间谍猎人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '间谍猎人' WHERE `ID` = 12994 AND `LogTitle` = '猎杀间谍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12996,'zhCN','热身' FROM `quest_template` WHERE `ID` = 12996 AND `LogTitle` IN ('热身赛','热身')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '热身' WHERE `ID` = 12996 AND `LogTitle` = '热身赛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12997,'zhCN','进入深渊' FROM `quest_template` WHERE `ID` = 12997 AND `LogTitle` IN ('进入利齿之坑','进入深渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进入深渊' WHERE `ID` = 12997 AND `LogTitle` = '进入利齿之坑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12998,'zhCN','风暴之芯' FROM `quest_template` WHERE `ID` = 12998 AND `LogTitle` IN ('风暴之心','风暴之芯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风暴之芯' WHERE `ID` = 12998 AND `LogTitle` = '风暴之心';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13002,'zhCN','宝石完美工法' FROM `quest_template` WHERE `ID` = 13002 AND `LogTitle` IN ('完美宝石','宝石完美工法')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '宝石完美工法' WHERE `ID` = 13002 AND `LogTitle` = '完美宝石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13004,'zhCN','宝石完美工法' FROM `quest_template` WHERE `ID` = 13004 AND `LogTitle` IN ('完美宝石','宝石完美工法')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '宝石完美工法' WHERE `ID` = 13004 AND `LogTitle` = '完美宝石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13005,'zhCN','土灵誓约' FROM `quest_template` WHERE `ID` = 13005 AND `LogTitle` IN ('土灵的誓言','土灵誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '土灵誓约' WHERE `ID` = 13005 AND `LogTitle` = '土灵的誓言';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13006,'zhCN','打磨头盔' FROM `quest_template` WHERE `ID` = 13006 AND `LogTitle` IN ('擦亮霍迪尔的头盔','打磨头盔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '打磨头盔' WHERE `ID` = 13006 AND `LogTitle` = '擦亮霍迪尔的头盔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13007,'zhCN','铁巨像' FROM `quest_template` WHERE `ID` = 13007 AND `LogTitle` IN ('钢铁巨像','铁巨像')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铁巨像' WHERE `ID` = 13007 AND `LogTitle` = '钢铁巨像';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13010,'zhCN','克洛米尔，风暴之锤' FROM `quest_template` WHERE `ID` = 13010 AND `LogTitle` IN ('科洛米尔，风暴之锤','克洛米尔，风暴之锤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '克洛米尔，风暴之锤' WHERE `ID` = 13010 AND `LogTitle` = '科洛米尔，风暴之锤';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13011,'zhCN','乔穆塔有够肥…' FROM `quest_template` WHERE `ID` = 13011 AND `LogTitle` IN ('肥胖的尤姆塔尔','乔穆塔有够肥…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乔穆塔有够肥…' WHERE `ID` = 13011 AND `LogTitle` = '肥胖的尤姆塔尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13012,'zhCN','沙迪斯长者' FROM `quest_template` WHERE `ID` = 13012 AND `LogTitle` IN ('长者萨迪斯','沙迪斯长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沙迪斯长者' WHERE `ID` = 13012 AND `LogTitle` = '长者萨迪斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13013,'zhCN','贝尔达克长者' FROM `quest_template` WHERE `ID` = 13013 AND `LogTitle` IN ('长者贝尔达','贝尔达克长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '贝尔达克长者' WHERE `ID` = 13013 AND `LogTitle` = '长者贝尔达';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13014,'zhCN','莫尔希长者' FROM `quest_template` WHERE `ID` = 13014 AND `LogTitle` IN ('长者墨尔希','莫尔希长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '莫尔希长者' WHERE `ID` = 13014 AND `LogTitle` = '长者墨尔希';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13015,'zhCN','法尔高长者' FROM `quest_template` WHERE `ID` = 13015 AND `LogTitle` IN ('长者法迦尔','法尔高长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '法尔高长者' WHERE `ID` = 13015 AND `LogTitle` = '长者法迦尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13016,'zhCN','诺尔索长者' FROM `quest_template` WHERE `ID` = 13016 AND `LogTitle` IN ('长者诺塔尔','诺尔索长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诺尔索长者' WHERE `ID` = 13016 AND `LogTitle` = '长者诺塔尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13017,'zhCN','加坦长者' FROM `quest_template` WHERE `ID` = 13017 AND `LogTitle` IN ('长者亚尔特恩','加坦长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '加坦长者' WHERE `ID` = 13017 AND `LogTitle` = '长者亚尔特恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13018,'zhCN','杉德林长者' FROM `quest_template` WHERE `ID` = 13018 AND `LogTitle` IN ('长者杉德雷','杉德林长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '杉德林长者' WHERE `ID` = 13018 AND `LogTitle` = '长者杉德雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13019,'zhCN','索依姆长者' FROM `quest_template` WHERE `ID` = 13019 AND `LogTitle` IN ('长者索伊姆','索依姆长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '索依姆长者' WHERE `ID` = 13019 AND `LogTitle` = '长者索伊姆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13021,'zhCN','伊加修长者' FROM `quest_template` WHERE `ID` = 13021 AND `LogTitle` IN ('长者伊加苏','伊加修长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伊加修长者' WHERE `ID` = 13021 AND `LogTitle` = '长者伊加苏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13022,'zhCN','讷金长者' FROM `quest_template` WHERE `ID` = 13022 AND `LogTitle` IN ('长者努尔根','讷金长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '讷金长者' WHERE `ID` = 13022 AND `LogTitle` = '长者努尔根';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13023,'zhCN','奇里亚斯长者' FROM `quest_template` WHERE `ID` = 13023 AND `LogTitle` IN ('长者基里亚斯','奇里亚斯长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奇里亚斯长者' WHERE `ID` = 13023 AND `LogTitle` = '长者基里亚斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13024,'zhCN','瓦尼卡雅长者' FROM `quest_template` WHERE `ID` = 13024 AND `LogTitle` IN ('长者瓦尼卡','瓦尼卡雅长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '瓦尼卡雅长者' WHERE `ID` = 13024 AND `LogTitle` = '长者瓦尼卡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13025,'zhCN','鲁纳罗长者' FROM `quest_template` WHERE `ID` = 13025 AND `LogTitle` IN ('长者卢纳罗','鲁纳罗长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鲁纳罗长者' WHERE `ID` = 13025 AND `LogTitle` = '长者卢纳罗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13027,'zhCN','陶罗斯长者' FROM `quest_template` WHERE `ID` = 13027 AND `LogTitle` IN ('长者陶鲁斯','陶罗斯长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '陶罗斯长者' WHERE `ID` = 13027 AND `LogTitle` = '长者陶鲁斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13029,'zhCN','帕姆亚长者' FROM `quest_template` WHERE `ID` = 13029 AND `LogTitle` IN ('长者帕姆亚','帕姆亚长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '帕姆亚长者' WHERE `ID` = 13029 AND `LogTitle` = '长者帕姆亚';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13030,'zhCN','胡瑞恩长者' FROM `quest_template` WHERE `ID` = 13030 AND `LogTitle` IN ('长者伍雷恩','胡瑞恩长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '胡瑞恩长者' WHERE `ID` = 13030 AND `LogTitle` = '长者伍雷恩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13031,'zhCN','天卫长者' FROM `quest_template` WHERE `ID` = 13031 AND `LogTitle` IN ('天守长者','天卫长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '天卫长者' WHERE `ID` = 13031 AND `LogTitle` = '天守长者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13032,'zhCN','慕拉可长者' FROM `quest_template` WHERE `ID` = 13032 AND `LogTitle` IN ('长者穆拉克','慕拉可长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '慕拉可长者' WHERE `ID` = 13032 AND `LogTitle` = '长者穆拉克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13033,'zhCN','阿尔普长者' FROM `quest_template` WHERE `ID` = 13033 AND `LogTitle` IN ('雷吼长者','阿尔普长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿尔普长者' WHERE `ID` = 13033 AND `LogTitle` = '雷吼长者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13037,'zhCN','风暴之蹄的回忆' FROM `quest_template` WHERE `ID` = 13037 AND `LogTitle` IN ('雷蹄的记忆','风暴之蹄的回忆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '风暴之蹄的回忆' WHERE `ID` = 13037 AND `LogTitle` = '雷蹄的记忆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13038,'zhCN','扭曲时间' FROM `quest_template` WHERE `ID` = 13038 AND `LogTitle` IN ('时间的扰动','扭曲时间')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '扭曲时间' WHERE `ID` = 13038 AND `LogTitle` = '时间的扰动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13046,'zhCN','喂食安格林' FROM `quest_template` WHERE `ID` = 13046 AND `LogTitle` IN ('喂饱安格里姆','喂食安格林')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喂食安格林' WHERE `ID` = 13046 AND `LogTitle` = '喂饱安格里姆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13048,'zhCN','时间错置' FROM `quest_template` WHERE `ID` = 13048 AND `LogTitle` IN ('错误的时间流','时间错置')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '时间错置' WHERE `ID` = 13048 AND `LogTitle` = '错误的时间流';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13049,'zhCN','英雄的武器' FROM `quest_template` WHERE `ID` = 13049 AND `LogTitle` IN ('英雄的装备','英雄的武器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄的武器' WHERE `ID` = 13049 AND `LogTitle` = '英雄的装备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13052,'zhCN','空中监视' FROM `quest_template` WHERE `ID` = 13052 AND `LogTitle` IN ('空中侦察','空中监视')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '空中监视' WHERE `ID` = 13052 AND `LogTitle` = '空中侦察';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13053,'zhCN','寻找生还者' FROM `quest_template` WHERE `ID` = 13053 AND `LogTitle` IN ('寻找幸存者','寻找生还者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找生还者' WHERE `ID` = 13053 AND `LogTitle` = '寻找幸存者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13054,'zhCN','失踪的追踪者' FROM `quest_template` WHERE `ID` = 13054 AND `LogTitle` IN ('失踪的猎人','失踪的追踪者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '失踪的追踪者' WHERE `ID` = 13054 AND `LogTitle` = '失踪的猎人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13055,'zhCN','洞穴中的解药' FROM `quest_template` WHERE `ID` = 13055 AND `LogTitle` IN ('洞穴中的药品','洞穴中的解药')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '洞穴中的解药' WHERE `ID` = 13055 AND `LogTitle` = '洞穴中的药品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13056,'zhCN','君子复仇，十年不晚' FROM `quest_template` WHERE `ID` = 13056 AND `LogTitle` IN ('有仇必报','君子复仇，十年不晚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '君子复仇，十年不晚' WHERE `ID` = 13056 AND `LogTitle` = '有仇必报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13058,'zhCN','改变风的吹向' FROM `quest_template` WHERE `ID` = 13058 AND `LogTitle` IN ('改变风向','改变风的吹向')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '改变风的吹向' WHERE `ID` = 13058 AND `LogTitle` = '改变风向';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13059,'zhCN','为瓦茍复仇' FROM `quest_template` WHERE `ID` = 13059 AND `LogTitle` IN ('瓦古的复仇','为瓦茍复仇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为瓦茍复仇' WHERE `ID` = 13059 AND `LogTitle` = '瓦古的复仇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13061,'zhCN','为荣耀准备' FROM `quest_template` WHERE `ID` = 13061 AND `LogTitle` IN ('为荣耀而战','为荣耀准备')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为荣耀准备' WHERE `ID` = 13061 AND `LogTitle` = '为荣耀而战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13062,'zhCN','洛莉拉的临别礼物' FROM `quest_template` WHERE `ID` = 13062 AND `LogTitle` IN ('洛莉拉的离别赠礼','洛莉拉的临别礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '洛莉拉的临别礼物' WHERE `ID` = 13062 AND `LogTitle` = '洛莉拉的离别赠礼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13065,'zhCN','欧汉兹长者' FROM `quest_template` WHERE `ID` = 13065 AND `LogTitle` IN ('长者奥哈齐','欧汉兹长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '欧汉兹长者' WHERE `ID` = 13065 AND `LogTitle` = '长者奥哈齐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13066,'zhCN','由罗克长者' FROM `quest_template` WHERE `ID` = 13066 AND `LogTitle` IN ('长者尤拉克','由罗克长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '由罗克长者' WHERE `ID` = 13066 AND `LogTitle` = '长者尤拉克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13067,'zhCN','修干加达长者' FROM `quest_template` WHERE `ID` = 13067 AND `LogTitle` IN ('长者库甘达加','修干加达长者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '修干加达长者' WHERE `ID` = 13067 AND `LogTitle` = '长者库甘达加';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13068,'zhCN','英勇的故事' FROM `quest_template` WHERE `ID` = 13068 AND `LogTitle` IN ('勇气的传说','英勇的故事')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英勇的故事' WHERE `ID` = 13068 AND `LogTitle` = '勇气的传说';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13069,'zhCN','把他们射成刺猬' FROM `quest_template` WHERE `ID` = 13069 AND `LogTitle` IN ('把它们打下来！','把他们射成刺猬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '把他们射成刺猬' WHERE `ID` = 13069 AND `LogTitle` = '把它们打下来！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13071,'zhCN','暗邪爱看烟火秀!' FROM `quest_template` WHERE `ID` = 13071 AND `LogTitle` IN ('维尔喜欢火焰！','暗邪爱看烟火秀!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗邪爱看烟火秀!' WHERE `ID` = 13071 AND `LogTitle` = '维尔喜欢火焰！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13072,'zhCN','英雄尚存' FROM `quest_template` WHERE `ID` = 13072 AND `LogTitle` IN ('弥留的英雄','英雄尚存')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄尚存' WHERE `ID` = 13072 AND `LogTitle` = '弥留的英雄';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13074,'zhCN','翡翠梦魇中的一丝希望' FROM `quest_template` WHERE `ID` = 13074 AND `LogTitle` IN ('翡翠噩梦中的希望','翡翠梦魇中的一丝希望')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '翡翠梦魇中的一丝希望' WHERE `ID` = 13074 AND `LogTitle` = '翡翠噩梦中的希望';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13075,'zhCN','雷姆洛斯之恩' FROM `quest_template` WHERE `ID` = 13075 AND `LogTitle` IN ('雷姆洛斯的恩赐','雷姆洛斯之恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雷姆洛斯之恩' WHERE `ID` = 13075 AND `LogTitle` = '雷姆洛斯的恩赐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13076,'zhCN','尚有时间' FROM `quest_template` WHERE `ID` = 13076 AND `LogTitle` IN ('仍有时间','尚有时间')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '尚有时间' WHERE `ID` = 13076 AND `LogTitle` = '仍有时间';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13078,'zhCN','妲莉雅之泪' FROM `quest_template` WHERE `ID` = 13078 AND `LogTitle` IN ('达莉亚之泪','妲莉雅之泪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '妲莉雅之泪' WHERE `ID` = 13078 AND `LogTitle` = '达莉亚之泪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13079,'zhCN','雅立史卓莎之恩' FROM `quest_template` WHERE `ID` = 13079 AND `LogTitle` IN ('阿莱克丝塔萨的恩赐','雅立史卓莎之恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雅立史卓莎之恩' WHERE `ID` = 13079 AND `LogTitle` = '阿莱克丝塔萨的恩赐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13080,'zhCN','希望尚存' FROM `quest_template` WHERE `ID` = 13080 AND `LogTitle` IN ('仍有希望','希望尚存')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '希望尚存' WHERE `ID` = 13080 AND `LogTitle` = '仍有希望';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13083,'zhCN','黑暗中的一丝微光' FROM `quest_template` WHERE `ID` = 13083 AND `LogTitle` IN ('黑暗中的光明','黑暗中的一丝微光')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑暗中的一丝微光' WHERE `ID` = 13083 AND `LogTitle` = '黑暗中的光明';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13085,'zhCN','维伦回来了' FROM `quest_template` WHERE `ID` = 13085 AND `LogTitle` IN ('维林回来了','维伦回来了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '维伦回来了' WHERE `ID` = 13085 AND `LogTitle` = '维林回来了';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13087,'zhCN','北方厨艺' FROM `quest_template` WHERE `ID` = 13087 AND `LogTitle` IN ('诺森德的厨师','北方厨艺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '北方厨艺' WHERE `ID` = 13087 AND `LogTitle` = '诺森德的厨师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13088,'zhCN','北方厨艺' FROM `quest_template` WHERE `ID` = 13088 AND `LogTitle` IN ('诺森德的厨师','北方厨艺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '北方厨艺' WHERE `ID` = 13088 AND `LogTitle` = '诺森德的厨师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13089,'zhCN','北方厨艺' FROM `quest_template` WHERE `ID` = 13089 AND `LogTitle` IN ('诺森德的厨师','北方厨艺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '北方厨艺' WHERE `ID` = 13089 AND `LogTitle` = '诺森德的厨师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13090,'zhCN','北方厨艺' FROM `quest_template` WHERE `ID` = 13090 AND `LogTitle` IN ('诺森德的厨师','北方厨艺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '北方厨艺' WHERE `ID` = 13090 AND `LogTitle` = '诺森德的厨师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13100,'zhCN','灌能蘑菇肉糕' FROM `quest_template` WHERE `ID` = 13100 AND `LogTitle` IN ('魔法蘑菇肉片','灌能蘑菇肉糕')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '灌能蘑菇肉糕' WHERE `ID` = 13100 AND `LogTitle` = '魔法蘑菇肉片';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13101,'zhCN','戏法旅舍的会议' FROM `quest_template` WHERE `ID` = 13101 AND `LogTitle` IN ('魔术旅馆的集会','戏法旅舍的会议')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '戏法旅舍的会议' WHERE `ID` = 13101 AND `LogTitle` = '魔术旅馆的集会';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13103,'zhCN','给怒金的起司' FROM `quest_template` WHERE `ID` = 13103 AND `LogTitle` IN ('兰尼德的奶酪','给怒金的起司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给怒金的起司' WHERE `ID` = 13103 AND `LogTitle` = '兰尼德的奶酪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13107,'zhCN','芥末热狗!' FROM `quest_template` WHERE `ID` = 13107 AND `LogTitle` IN ('荠菜热狗！','芥末热狗!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '芥末热狗!' WHERE `ID` = 13107 AND `LogTitle` = '荠菜热狗！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13110,'zhCN','死不瞑目' FROM `quest_template` WHERE `ID` = 13110 AND `LogTitle` IN ('永不安息的亡者','死不瞑目')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死不瞑目' WHERE `ID` = 13110 AND `LogTitle` = '永不安息的亡者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13112,'zhCN','灌能蘑菇肉糕' FROM `quest_template` WHERE `ID` = 13112 AND `LogTitle` IN ('魔法蘑菇肉片','灌能蘑菇肉糕')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '灌能蘑菇肉糕' WHERE `ID` = 13112 AND `LogTitle` = '魔法蘑菇肉片';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13113,'zhCN','戏法旅舍的会议' FROM `quest_template` WHERE `ID` = 13113 AND `LogTitle` IN ('魔术旅馆的集会','戏法旅舍的会议')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '戏法旅舍的会议' WHERE `ID` = 13113 AND `LogTitle` = '魔术旅馆的集会';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13115,'zhCN','给怒金的起司' FROM `quest_template` WHERE `ID` = 13115 AND `LogTitle` IN ('兰尼德的奶酪','给怒金的起司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给怒金的起司' WHERE `ID` = 13115 AND `LogTitle` = '兰尼德的奶酪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13116,'zhCN','芥末热狗!' FROM `quest_template` WHERE `ID` = 13116 AND `LogTitle` IN ('荠菜热狗！','芥末热狗!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '芥末热狗!' WHERE `ID` = 13116 AND `LogTitle` = '荠菜热狗！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13117,'zhCN','他们打哪来的?' FROM `quest_template` WHERE `ID` = 13117 AND `LogTitle` IN ('它们从哪儿来的？','他们打哪来的?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '他们打哪来的?' WHERE `ID` = 13117 AND `LogTitle` = '它们从哪儿来的？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13120,'zhCN','死亡凝视' FROM `quest_template` WHERE `ID` = 13120 AND `LogTitle` IN ('死亡的凝视','死亡凝视')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡凝视' WHERE `ID` = 13120 AND `LogTitle` = '死亡的凝视';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13126,'zhCN','共同战线' FROM `quest_template` WHERE `ID` = 13126 AND `LogTitle` IN ('协同作战','共同战线')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '共同战线' WHERE `ID` = 13126 AND `LogTitle` = '协同作战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13127,'zhCN','法师领主厄隆' FROM `quest_template` WHERE `ID` = 13127 AND `LogTitle` IN ('法师领主伊洛姆','法师领主厄隆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '法师领主厄隆' WHERE `ID` = 13127 AND `LogTitle` = '法师领主伊洛姆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13129,'zhCN','斗智游戏' FROM `quest_template` WHERE `ID` = 13129 AND `LogTitle` IN ('欺骗游戏','斗智游戏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '斗智游戏' WHERE `ID` = 13129 AND `LogTitle` = '欺骗游戏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13130,'zhCN','革命的基石' FROM `quest_template` WHERE `ID` = 13130 AND `LogTitle` IN ('公正堡的基石','革命的基石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '革命的基石' WHERE `ID` = 13130 AND `LogTitle` = '公正堡的基石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13131,'zhCN','我箱子里的垃圾' FROM `quest_template` WHERE `ID` = 13131 AND `LogTitle` IN ('宝箱中的垃圾','我箱子里的垃圾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我箱子里的垃圾' WHERE `ID` = 13131 AND `LogTitle` = '宝箱中的垃圾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13132,'zhCN','我将复仇!' FROM `quest_template` WHERE `ID` = 13132 AND `LogTitle` IN ('我要复仇！','我将复仇!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我将复仇!' WHERE `ID` = 13132 AND `LogTitle` = '我要复仇！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13133,'zhCN','寻找远古英雄' FROM `quest_template` WHERE `ID` = 13133 AND `LogTitle` IN ('找到古代英雄','寻找远古英雄')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻找远古英雄' WHERE `ID` = 13133 AND `LogTitle` = '找到古代英雄';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13134,'zhCN','让他们血溅五步' FROM `quest_template` WHERE `ID` = 13134 AND `LogTitle` IN ('抛洒它们的血','让他们血溅五步')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '让他们血溅五步' WHERE `ID` = 13134 AND `LogTitle` = '抛洒它们的血';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13136,'zhCN','锯齿裂片' FROM `quest_template` WHERE `ID` = 13136 AND `LogTitle` IN ('粗糙的碎片','锯齿裂片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '锯齿裂片' WHERE `ID` = 13136 AND `LogTitle` = '粗糙的碎片';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13140,'zhCN','玛里库立斯的符文铁匠' FROM `quest_template` WHERE `ID` = 13140 AND `LogTitle` IN ('玛雷卡里斯的符文锻造师','玛里库立斯的符文铁匠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '玛里库立斯的符文铁匠' WHERE `ID` = 13140 AND `LogTitle` = '玛雷卡里斯的符文锻造师';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13144,'zhCN','一石二鸟' FROM `quest_template` WHERE `ID` = 13144 AND `LogTitle` IN ('一举两得','一石二鸟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一石二鸟' WHERE `ID` = 13144 AND `LogTitle` = '一举两得';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13145,'zhCN','邪鄙堡' FROM `quest_template` WHERE `ID` = 13145 AND `LogTitle` IN ('邪恶城堡','邪鄙堡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '邪鄙堡' WHERE `ID` = 13145 AND `LogTitle` = '邪恶城堡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13148,'zhCN','修复项链' FROM `quest_template` WHERE `ID` = 13148 AND `LogTitle` IN ('修理项链','修复项链')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '修复项链' WHERE `ID` = 13148 AND `LogTitle` = '修理项链';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13149,'zhCN','驱散幻影' FROM `quest_template` WHERE `ID` = 13149 AND `LogTitle` IN ('驱除幻象','驱散幻影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驱散幻影' WHERE `ID` = 13149 AND `LogTitle` = '驱除幻象';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13151,'zhCN','忠诚护卫' FROM `quest_template` WHERE `ID` = 13151 AND `LogTitle` IN ('皇家护卫','忠诚护卫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '忠诚护卫' WHERE `ID` = 13151 AND `LogTitle` = '皇家护卫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13153,'zhCN','保卫勇士' FROM `quest_template` WHERE `ID` = 13153 AND `LogTitle` IN ('保护士兵','保卫勇士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '保卫勇士' WHERE `ID` = 13153 AND `LogTitle` = '保护士兵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13155,'zhCN','奸诈的维瑞希' FROM `quest_template` WHERE `ID` = 13155 AND `LogTitle` IN ('狡诈者维雷斯','奸诈的维瑞希')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奸诈的维瑞希' WHERE `ID` = 13155 AND `LogTitle` = '狡诈者维雷斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13156,'zhCN','罕见的草药' FROM `quest_template` WHERE `ID` = 13156 AND `LogTitle` IN ('稀有的草药','罕见的草药')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '罕见的草药' WHERE `ID` = 13156 AND `LogTitle` = '稀有的草药';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13158,'zhCN','谨慎是关键' FROM `quest_template` WHERE `ID` = 13158 AND `LogTitle` IN ('谨慎行事','谨慎是关键')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '谨慎是关键' WHERE `ID` = 13158 AND `LogTitle` = '谨慎行事';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13161,'zhCN','秽邪骑士' FROM `quest_template` WHERE `ID` = 13161 AND `LogTitle` IN ('邪恶骑士','秽邪骑士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '秽邪骑士' WHERE `ID` = 13161 AND `LogTitle` = '邪恶骑士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13167,'zhCN','狙杀逆王' FROM `quest_template` WHERE `ID` = 13167 AND `LogTitle` IN ('叛徒国王之死','狙杀逆王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '狙杀逆王' WHERE `ID` = 13167 AND `LogTitle` = '叛徒国王之死';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13168,'zhCN','临别礼物' FROM `quest_template` WHERE `ID` = 13168 AND `LogTitle` IN ('离别礼物','临别礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '临别礼物' WHERE `ID` = 13168 AND `LogTitle` = '离别礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13169,'zhCN','不死生物的忠实朋友' FROM `quest_template` WHERE `ID` = 13169 AND `LogTitle` IN ('亡灵的好朋友','不死生物的忠实朋友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不死生物的忠实朋友' WHERE `ID` = 13169 AND `LogTitle` = '亡灵的好朋友';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13171,'zhCN','从何而来' FROM `quest_template` WHERE `ID` = 13171 AND `LogTitle` IN ('来去无踪','从何而来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从何而来' WHERE `ID` = 13171 AND `LogTitle` = '来去无踪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13172,'zhCN','混乱之源' FROM `quest_template` WHERE `ID` = 13172 AND `LogTitle` IN ('混乱之种','混乱之源')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '混乱之源' WHERE `ID` = 13172 AND `LogTitle` = '混乱之种';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13182,'zhCN','别忘了那些蛋!' FROM `quest_template` WHERE `ID` = 13182 AND `LogTitle` IN ('别忘了蛛卵！','别忘了那些蛋!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别忘了那些蛋!' WHERE `ID` = 13182 AND `LogTitle` = '别忘了蛛卵！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13183,'zhCN','冬握之捷' FROM `quest_template` WHERE `ID` = 13183 AND `LogTitle` IN ('冬拥湖的胜利','冬握之捷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冬握之捷' WHERE `ID` = 13183 AND `LogTitle` = '冬拥湖的胜利';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13187,'zhCN','忘却者' FROM `quest_template` WHERE `ID` = 13187 AND `LogTitle` IN ('无面者','忘却者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '忘却者' WHERE `ID` = 13187 AND `LogTitle` = '无面者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13188,'zhCN','诸王之道' FROM `quest_template` WHERE `ID` = 13188 AND `LogTitle` IN ('王者之城','诸王之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诸王之道' WHERE `ID` = 13188 AND `LogTitle` = '王者之城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13189,'zhCN','大酋长的祝福' FROM `quest_template` WHERE `ID` = 13189 AND `LogTitle` IN ('酋长的祝福','大酋长的祝福')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大酋长的祝福' WHERE `ID` = 13189 AND `LogTitle` = '酋长的祝福';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13190,'zhCN','好时光的一切' FROM `quest_template` WHERE `ID` = 13190 AND `LogTitle` IN ('黄金时代','好时光的一切')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '好时光的一切' WHERE `ID` = 13190 AND `LogTitle` = '黄金时代';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13191,'zhCN','为石毁车补给燃料' FROM `quest_template` WHERE `ID` = 13191 AND `LogTitle` IN ('战车的燃料','为石毁车补给燃料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为石毁车补给燃料' WHERE `ID` = 13191 AND `LogTitle` = '战车的燃料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13192,'zhCN','护卫城墙' FROM `quest_template` WHERE `ID` = 13192 AND `LogTitle` IN ('防卫城墙','护卫城墙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '护卫城墙' WHERE `ID` = 13192 AND `LogTitle` = '防卫城墙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13193,'zhCN','龙骨与箭头' FROM `quest_template` WHERE `ID` = 13193 AND `LogTitle` IN ('骨头和箭矢','龙骨与箭头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '龙骨与箭头' WHERE `ID` = 13193 AND `LogTitle` = '骨头和箭矢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13194,'zhCN','以玫瑰治疗' FROM `quest_template` WHERE `ID` = 13194 AND `LogTitle` IN ('治疗用的玫瑰','以玫瑰治疗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以玫瑰治疗' WHERE `ID` = 13194 AND `LogTitle` = '治疗用的玫瑰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13195,'zhCN','罕见的草药' FROM `quest_template` WHERE `ID` = 13195 AND `LogTitle` IN ('稀有的草药','罕见的草药')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '罕见的草药' WHERE `ID` = 13195 AND `LogTitle` = '稀有的草药';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13197,'zhCN','为石毁车补给燃料' FROM `quest_template` WHERE `ID` = 13197 AND `LogTitle` IN ('战车的燃料','为石毁车补给燃料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为石毁车补给燃料' WHERE `ID` = 13197 AND `LogTitle` = '战车的燃料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13198,'zhCN','保卫勇士' FROM `quest_template` WHERE `ID` = 13198 AND `LogTitle` IN ('保护士兵','保卫勇士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '保卫勇士' WHERE `ID` = 13198 AND `LogTitle` = '保护士兵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13199,'zhCN','龙骨与箭头' FROM `quest_template` WHERE `ID` = 13199 AND `LogTitle` IN ('骨头和箭矢','龙骨与箭头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '龙骨与箭头' WHERE `ID` = 13199 AND `LogTitle` = '骨头和箭矢';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13200,'zhCN','为石毁车补给燃料' FROM `quest_template` WHERE `ID` = 13200 AND `LogTitle` IN ('战车的燃料','为石毁车补给燃料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为石毁车补给燃料' WHERE `ID` = 13200 AND `LogTitle` = '战车的燃料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13201,'zhCN','以玫瑰治疗' FROM `quest_template` WHERE `ID` = 13201 AND `LogTitle` IN ('治疗用的玫瑰','以玫瑰治疗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以玫瑰治疗' WHERE `ID` = 13201 AND `LogTitle` = '治疗用的玫瑰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13204,'zhCN','恶臭磨菇' FROM `quest_template` WHERE `ID` = 13204 AND `LogTitle` IN ('奇怪的蘑菇','恶臭磨菇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恶臭磨菇' WHERE `ID` = 13204 AND `LogTitle` = '奇怪的蘑菇';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13211,'zhCN','以火净化' FROM `quest_template` WHERE `ID` = 13211 AND `LogTitle` IN ('净化的火焰','以火净化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以火净化' WHERE `ID` = 13211 AND `LogTitle` = '净化的火焰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13213,'zhCN','英灵殿之战' FROM `quest_template` WHERE `ID` = 13213 AND `LogTitle` IN ('瓦哈拉斯之战','英灵殿之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英灵殿之战' WHERE `ID` = 13213 AND `LogTitle` = '瓦哈拉斯之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13214,'zhCN','英灵殿之战:已逝的英雄' FROM `quest_template` WHERE `ID` = 13214 AND `LogTitle` IN ('瓦哈拉斯之战：堕落的英雄','英灵殿之战:已逝的英雄')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英灵殿之战:已逝的英雄' WHERE `ID` = 13214 AND `LogTitle` = '瓦哈拉斯之战：堕落的英雄';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13215,'zhCN','英灵殿之战:‘黑暗大师’齐特瑞司' FROM `quest_template` WHERE `ID` = 13215 AND `LogTitle` IN ('瓦哈拉斯之战：黑暗主宰西塔利克斯','英灵殿之战:‘黑暗大师’齐特瑞司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英灵殿之战:‘黑暗大师’齐特瑞司' WHERE `ID` = 13215 AND `LogTitle` = '瓦哈拉斯之战：黑暗主宰西塔利克斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13216,'zhCN','英灵殿之战:席格芮·冰诞回来了' FROM `quest_template` WHERE `ID` = 13216 AND `LogTitle` IN ('瓦哈拉斯之战：齐格莉德归来','英灵殿之战:席格芮·冰诞回来了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英灵殿之战:席格芮·冰诞回来了' WHERE `ID` = 13216 AND `LogTitle` = '瓦哈拉斯之战：齐格莉德归来';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13217,'zhCN','英灵殿之战:卡纳基!' FROM `quest_template` WHERE `ID` = 13217 AND `LogTitle` IN ('瓦哈拉斯之战：血肉巨人卡纳基！','英灵殿之战:卡纳基!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英灵殿之战:卡纳基!' WHERE `ID` = 13217 AND `LogTitle` = '瓦哈拉斯之战：血肉巨人卡纳基！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13220,'zhCN','将欧拉金拼凑回来' FROM `quest_template` WHERE `ID` = 13220 AND `LogTitle` IN ('重新组合欧尔拉金','将欧拉金拼凑回来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '将欧拉金拼凑回来' WHERE `ID` = 13220 AND `LogTitle` = '重新组合欧尔拉金';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13222,'zhCN','护卫攻城行动' FROM `quest_template` WHERE `ID` = 13222 AND `LogTitle` IN ('保卫攻城车','护卫攻城行动')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '护卫攻城行动' WHERE `ID` = 13222 AND `LogTitle` = '保卫攻城车';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13223,'zhCN','护卫攻城行动' FROM `quest_template` WHERE `ID` = 13223 AND `LogTitle` IN ('保卫攻城车','护卫攻城行动')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '护卫攻城行动' WHERE `ID` = 13223 AND `LogTitle` = '保卫攻城车';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13230,'zhCN','替我复仇!' FROM `quest_template` WHERE `ID` = 13230 AND `LogTitle` IN ('为我复仇！','替我复仇!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '替我复仇!' WHERE `ID` = 13230 AND `LogTitle` = '为我复仇！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13232,'zhCN','给我个痛快!' FROM `quest_template` WHERE `ID` = 13232 AND `LogTitle` IN ('让我解脱吧！','给我个痛快!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给我个痛快!' WHERE `ID` = 13232 AND `LogTitle` = '让我解脱吧！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13233,'zhCN','绝不留情!' FROM `quest_template` WHERE `ID` = 13233 AND `LogTitle` IN ('决不留情！','绝不留情!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '绝不留情!' WHERE `ID` = 13233 AND `LogTitle` = '决不留情！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13236,'zhCN','诅咒军团' FROM `quest_template` WHERE `ID` = 13236 AND `LogTitle` IN ('召唤大军','诅咒军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诅咒军团' WHERE `ID` = 13236 AND `LogTitle` = '召唤大军';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13238,'zhCN','有什么好料的?' FROM `quest_template` WHERE `ID` = 13238 AND `LogTitle` IN ('有价值的帮手？','有什么好料的?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有什么好料的?' WHERE `ID` = 13238 AND `LogTitle` = '有价值的帮手？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13240,'zhCN','泰弥亚在你的未来预见了离心傀儡!' FROM `quest_template` WHERE `ID` = 13240 AND `LogTitle` IN ('提迈尔的预言：离心构造体！','泰弥亚在你的未来预见了离心傀儡!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '泰弥亚在你的未来预见了离心傀儡!' WHERE `ID` = 13240 AND `LogTitle` = '提迈尔的预言：离心构造体！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13242,'zhCN','当黑暗降临' FROM `quest_template` WHERE `ID` = 13242 AND `LogTitle` IN ('黑暗的骚动','当黑暗降临')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '当黑暗降临' WHERE `ID` = 13242 AND `LogTitle` = '黑暗的骚动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13243,'zhCN','泰弥亚在你的未来预见了恒龙密探!' FROM `quest_template` WHERE `ID` = 13243 AND `LogTitle` IN ('提迈尔的预言：永恒密探！','泰弥亚在你的未来预见了恒龙密探!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '泰弥亚在你的未来预见了恒龙密探!' WHERE `ID` = 13243 AND `LogTitle` = '提迈尔的预言：永恒密探！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13252,'zhCN','死亡证明:‘塑铁者’斯雍尼尔' FROM `quest_template` WHERE `ID` = 13252 AND `LogTitle` IN ('死亡证明：塑铁者斯约尼尔','死亡证明:‘塑铁者’斯雍尼尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡证明:‘塑铁者’斯雍尼尔' WHERE `ID` = 13252 AND `LogTitle` = '死亡证明：塑铁者斯约尼尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13255,'zhCN','死亡证明:信使沃菈齐' FROM `quest_template` WHERE `ID` = 13255 AND `LogTitle` IN ('死亡证明：传令官沃拉兹','死亡证明:信使沃菈齐')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡证明:信使沃菈齐' WHERE `ID` = 13255 AND `LogTitle` = '死亡证明：传令官沃拉兹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13256,'zhCN','死亡证明:霞妮茍莎' FROM `quest_template` WHERE `ID` = 13256 AND `LogTitle` IN ('死亡证明：塞安妮苟萨','死亡证明:霞妮茍莎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡证明:霞妮茍莎' WHERE `ID` = 13256 AND `LogTitle` = '死亡证明：塞安妮苟萨';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13257,'zhCN','战争的气息' FROM `quest_template` WHERE `ID` = 13257 AND `LogTitle` IN ('战争的使者','战争的气息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的气息' WHERE `ID` = 13257 AND `LogTitle` = '战争的使者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13265,'zhCN','布料搜掠' FROM `quest_template` WHERE `ID` = 13265 AND `LogTitle` IN ('布匹搜寻','布料搜掠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '布料搜掠' WHERE `ID` = 13265 AND `LogTitle` = '布匹搜寻';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13266,'zhCN','此生无悔' FROM `quest_template` WHERE `ID` = 13266 AND `LogTitle` IN ('毫无遗憾的一生','此生无悔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '此生无悔' WHERE `ID` = 13266 AND `LogTitle` = '毫无遗憾的一生';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13273,'zhCN','追寻核心' FROM `quest_template` WHERE `ID` = 13273 AND `LogTitle` IN ('追查诺甘农之核','追寻核心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '追寻核心' WHERE `ID` = 13273 AND `LogTitle` = '追查诺甘农之核';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13274,'zhCN','核心的守护者' FROM `quest_template` WHERE `ID` = 13274 AND `LogTitle` IN ('诺甘农之核的守护者','核心的守护者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '核心的守护者' WHERE `ID` = 13274 AND `LogTitle` = '诺甘农之核的守护者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13277,'zhCN','抵抗巨人族' FROM `quest_template` WHERE `ID` = 13277 AND `LogTitle` IN ('对抗巨人','抵抗巨人族')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抵抗巨人族' WHERE `ID` = 13277 AND `LogTitle` = '对抗巨人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13280,'zhCN','山脉之王' FROM `quest_template` WHERE `ID` = 13280 AND `LogTitle` IN ('占山为王','山脉之王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '山脉之王' WHERE `ID` = 13280 AND `LogTitle` = '占山为王';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13282,'zhCN','重返地表' FROM `quest_template` WHERE `ID` = 13282 AND `LogTitle` IN ('返回地面','重返地表')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重返地表' WHERE `ID` = 13282 AND `LogTitle` = '返回地面';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13283,'zhCN','山脉之王' FROM `quest_template` WHERE `ID` = 13283 AND `LogTitle` IN ('占山为王','山脉之王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '山脉之王' WHERE `ID` = 13283 AND `LogTitle` = '占山为王';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13285,'zhCN','打造钥匙' FROM `quest_template` WHERE `ID` = 13285 AND `LogTitle` IN ('铸造钥石','打造钥匙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '打造钥匙' WHERE `ID` = 13285 AND `LogTitle` = '铸造钥石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13286,'zhCN','竭尽所能' FROM `quest_template` WHERE `ID` = 13286 AND `LogTitle` IN ('……所有可能的帮助','竭尽所能')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '竭尽所能' WHERE `ID` = 13286 AND `LogTitle` = '……所有可能的帮助';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13291,'zhCN','借来的科技' FROM `quest_template` WHERE `ID` = 13291 AND `LogTitle` IN ('“借来”的技术','借来的科技')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '借来的科技' WHERE `ID` = 13291 AND `LogTitle` = '“借来”的技术';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13294,'zhCN','抵抗巨人族' FROM `quest_template` WHERE `ID` = 13294 AND `LogTitle` IN ('对抗巨人','抵抗巨人族')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抵抗巨人族' WHERE `ID` = 13294 AND `LogTitle` = '对抗巨人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13304,'zhCN','战地抢修' FROM `quest_template` WHERE `ID` = 13304 AND `LogTitle` IN ('战地维修','战地抢修')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战地抢修' WHERE `ID` = 13304 AND `LogTitle` = '战地维修';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13306,'zhCN','架起路障' FROM `quest_template` WHERE `ID` = 13306 AND `LogTitle` IN ('构建路障','架起路障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '架起路障' WHERE `ID` = 13306 AND `LogTitle` = '构建路障';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13311,'zhCN','群魔套卡' FROM `quest_template` WHERE `ID` = 13311 AND `LogTitle` IN ('恶魔套牌','群魔套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '群魔套卡' WHERE `ID` = 13311 AND `LogTitle` = '恶魔套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13319,'zhCN','切断指挥炼' FROM `quest_template` WHERE `ID` = 13319 AND `LogTitle` IN ('指挥体系','切断指挥炼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '切断指挥炼' WHERE `ID` = 13319 AND `LogTitle` = '指挥体系';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13320,'zhCN','重制失败' FROM `quest_template` WHERE `ID` = 13320 AND `LogTitle` IN ('无法复制','重制失败')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重制失败' WHERE `ID` = 13320 AND `LogTitle` = '无法复制';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13324,'zhCN','暗月棱光套卡' FROM `quest_template` WHERE `ID` = 13324 AND `LogTitle` IN ('暗月棱镜套牌','暗月棱光套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗月棱光套卡' WHERE `ID` = 13324 AND `LogTitle` = '暗月棱镜套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13325,'zhCN','暗月混沌套卡' FROM `quest_template` WHERE `ID` = 13325 AND `LogTitle` IN ('暗月混乱套牌','暗月混沌套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗月混沌套卡' WHERE `ID` = 13325 AND `LogTitle` = '暗月混乱套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13326,'zhCN','暗月贵族套卡' FROM `quest_template` WHERE `ID` = 13326 AND `LogTitle` IN ('暗月高尚套牌','暗月贵族套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗月贵族套卡' WHERE `ID` = 13326 AND `LogTitle` = '暗月高尚套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13327,'zhCN','暗月不死套卡' FROM `quest_template` WHERE `ID` = 13327 AND `LogTitle` IN ('暗月死灵套牌','暗月不死套卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗月不死套卡' WHERE `ID` = 13327 AND `LogTitle` = '暗月死灵套牌';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13329,'zhCN','惊怖之门' FROM `quest_template` WHERE `ID` = 13329 AND `LogTitle` IN ('在恐惧之门前','惊怖之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '惊怖之门' WHERE `ID` = 13329 AND `LogTitle` = '在恐惧之门前';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13331,'zhCN','别让联盟重见天日' FROM `quest_template` WHERE `ID` = 13331 AND `LogTitle` IN ('盲目的联盟','别让联盟重见天日')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别让联盟重见天日' WHERE `ID` = 13331 AND `LogTitle` = '盲目的联盟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13332,'zhCN','架起路障' FROM `quest_template` WHERE `ID` = 13332 AND `LogTitle` IN ('构建路障','架起路障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '架起路障' WHERE `ID` = 13332 AND `LogTitle` = '构建路障';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13335,'zhCN','惊怖之门' FROM `quest_template` WHERE `ID` = 13335 AND `LogTitle` IN ('在恐惧之门前','惊怖之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '惊怖之门' WHERE `ID` = 13335 AND `LogTitle` = '在恐惧之门前';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13343,'zhCN','恒龙之谜，复苏' FROM `quest_template` WHERE `ID` = 13343 AND `LogTitle` IN ('永恒之龙的秘密，再来一次','恒龙之谜，复苏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恒龙之谜，复苏' WHERE `ID` = 13343 AND `LogTitle` = '永恒之龙的秘密，再来一次';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13345,'zhCN','需要更多资讯' FROM `quest_template` WHERE `ID` = 13345 AND `LogTitle` IN ('需要更多情报','需要更多资讯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '需要更多资讯' WHERE `ID` = 13345 AND `LogTitle` = '需要更多情报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13347,'zhCN','从灰烬中重生' FROM `quest_template` WHERE `ID` = 13347 AND `LogTitle` IN ('浴火重生','从灰烬中重生')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从灰烬中重生' WHERE `ID` = 13347 AND `LogTitle` = '浴火重生';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13354,'zhCN','切断指挥炼' FROM `quest_template` WHERE `ID` = 13354 AND `LogTitle` IN ('指挥体系','切断指挥炼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '切断指挥炼' WHERE `ID` = 13354 AND `LogTitle` = '指挥体系';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13355,'zhCN','重制失败' FROM `quest_template` WHERE `ID` = 13355 AND `LogTitle` IN ('不能复制','重制失败')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重制失败' WHERE `ID` = 13355 AND `LogTitle` = '不能复制';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13359,'zhCN','龙殒之地' FROM `quest_template` WHERE `ID` = 13359 AND `LogTitle` IN ('巨龙的墓地','龙殒之地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '龙殒之地' WHERE `ID` = 13359 AND `LogTitle` = '巨龙的墓地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13361,'zhCN','王子与猎手' FROM `quest_template` WHERE `ID` = 13361 AND `LogTitle` IN ('猎人与王子','王子与猎手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '王子与猎手' WHERE `ID` = 13361 AND `LogTitle` = '猎人与王子';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13362,'zhCN','最沉重的负荷' FROM `quest_template` WHERE `ID` = 13362 AND `LogTitle` IN ('知识是可怕的负担','最沉重的负荷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最沉重的负荷' WHERE `ID` = 13362 AND `LogTitle` = '知识是可怕的负担';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13366,'zhCN','需要更多资讯' FROM `quest_template` WHERE `ID` = 13366 AND `LogTitle` IN ('需要更多情报','需要更多资讯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '需要更多资讯' WHERE `ID` = 13366 AND `LogTitle` = '需要更多情报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13370,'zhCN','皇室的政变' FROM `quest_template` WHERE `ID` = 13370 AND `LogTitle` IN ('政变','皇室的政变')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '皇室的政变' WHERE `ID` = 13370 AND `LogTitle` = '政变';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13373,'zhCN','激进科学的好处' FROM `quest_template` WHERE `ID` = 13373 AND `LogTitle` IN ('边缘科学的益处','激进科学的好处')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '激进科学的好处' WHERE `ID` = 13373 AND `LogTitle` = '边缘科学的益处';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13376,'zhCN','遭遇抵抗:逝望山谷!' FROM `quest_template` WHERE `ID` = 13376 AND `LogTitle` IN ('长途轰炸：失落希望之谷！','遭遇抵抗:逝望山谷!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '遭遇抵抗:逝望山谷!' WHERE `ID` = 13376 AND `LogTitle` = '长途轰炸：失落希望之谷！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13378,'zhCN','首席工程师铜爪' FROM `quest_template` WHERE `ID` = 13378 AND `LogTitle` IN ('首席技师考伯克拉','首席工程师铜爪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '首席工程师铜爪' WHERE `ID` = 13378 AND `LogTitle` = '首席技师考伯克拉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13381,'zhCN','下个目标' FROM `quest_template` WHERE `ID` = 13381 AND `LogTitle` IN ('目标是什么？','下个目标')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '下个目标' WHERE `ID` = 13381 AND `LogTitle` = '目标是什么？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13382,'zhCN','持续轰炸:逝望山谷' FROM `quest_template` WHERE `ID` = 13382 AND `LogTitle` IN ('长途轰炸：失落希望之谷','持续轰炸:逝望山谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '持续轰炸:逝望山谷' WHERE `ID` = 13382 AND `LogTitle` = '长途轰炸：失落希望之谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13383,'zhCN','基罗赫兹' FROM `quest_template` WHERE `ID` = 13383 AND `LogTitle` IN ('吉普利·基罗赫斯','基罗赫兹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '基罗赫兹' WHERE `ID` = 13383 AND `LogTitle` = '吉普利·基罗赫斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13387,'zhCN','确保周边阵地' FROM `quest_template` WHERE `ID` = 13387 AND `LogTitle` IN ('保护现场','确保周边阵地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '确保周边阵地' WHERE `ID` = 13387 AND `LogTitle` = '保护现场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13389,'zhCN','引线过短' FROM `quest_template` WHERE `ID` = 13389 AND `LogTitle` IN ('引线太短','引线过短')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '引线过短' WHERE `ID` = 13389 AND `LogTitle` = '引线太短';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13390,'zhCN','来自黑暗的声音' FROM `quest_template` WHERE `ID` = 13390 AND `LogTitle` IN ('黑暗中的声音','来自黑暗的声音')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '来自黑暗的声音' WHERE `ID` = 13390 AND `LogTitle` = '黑暗中的声音';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13392,'zhCN','重返地表' FROM `quest_template` WHERE `ID` = 13392 AND `LogTitle` IN ('返回地面','重返地表')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重返地表' WHERE `ID` = 13392 AND `LogTitle` = '返回地面';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13393,'zhCN','战地抢修' FROM `quest_template` WHERE `ID` = 13393 AND `LogTitle` IN ('战地维修','战地抢修')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战地抢修' WHERE `ID` = 13393 AND `LogTitle` = '战地维修';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13395,'zhCN','诅咒军团' FROM `quest_template` WHERE `ID` = 13395 AND `LogTitle` IN ('召唤大军','诅咒军团')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诅咒军团' WHERE `ID` = 13395 AND `LogTitle` = '召唤大军';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13397,'zhCN','辛德拉茍莎之殒' FROM `quest_template` WHERE `ID` = 13397 AND `LogTitle` IN ('辛达苟萨之墓','辛德拉茍莎之殒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '辛德拉茍莎之殒' WHERE `ID` = 13397 AND `LogTitle` = '辛达苟萨之墓';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13401,'zhCN','最沉重的负荷' FROM `quest_template` WHERE `ID` = 13401 AND `LogTitle` IN ('知识是可怕的负担','最沉重的负荷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '最沉重的负荷' WHERE `ID` = 13401 AND `LogTitle` = '知识是可怕的负担';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13404,'zhCN','静电震击小组:轰炸地' FROM `quest_template` WHERE `ID` = 13404 AND `LogTitle` IN ('短程行动：轰炸场','静电震击小组:轰炸地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '静电震击小组:轰炸地' WHERE `ID` = 13404 AND `LogTitle` = '短程行动：轰炸场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13405,'zhCN','战斗的号角:远祖滩头' FROM `quest_template` WHERE `ID` = 13405 AND `LogTitle` IN ('战斗的召唤：远古海滩','战斗的号角:远祖滩头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:远祖滩头' WHERE `ID` = 13405 AND `LogTitle` = '战斗的召唤：远古海滩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13406,'zhCN','乘着绿光前进:轰炸地' FROM `quest_template` WHERE `ID` = 13406 AND `LogTitle` IN ('短程行动：轰炸场','乘着绿光前进:轰炸地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '乘着绿光前进:轰炸地' WHERE `ID` = 13406 AND `LogTitle` = '短程行动：轰炸场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13407,'zhCN','战斗的号角:远祖滩头' FROM `quest_template` WHERE `ID` = 13407 AND `LogTitle` IN ('战斗的召唤：远古海滩','战斗的号角:远祖滩头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:远祖滩头' WHERE `ID` = 13407 AND `LogTitle` = '战斗的召唤：远古海滩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13409,'zhCN','地狱火防御堡垒' FROM `quest_template` WHERE `ID` = 13409 AND `LogTitle` IN ('地狱火半岛的工事','地狱火防御堡垒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '地狱火防御堡垒' WHERE `ID` = 13409 AND `LogTitle` = '地狱火半岛的工事';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13414,'zhCN','振翼高飞!' FROM `quest_template` WHERE `ID` = 13414 AND `LogTitle` IN ('展翅高飞！','振翼高飞!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '振翼高飞!' WHERE `ID` = 13414 AND `LogTitle` = '展翅高飞！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13415,'zhCN','图书馆里的操控台' FROM `quest_template` WHERE `ID` = 13415 AND `LogTitle` IN ('图书馆的控制台','图书馆里的操控台')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '图书馆里的操控台' WHERE `ID` = 13415 AND `LogTitle` = '图书馆的控制台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13416,'zhCN','图书馆里的操控台' FROM `quest_template` WHERE `ID` = 13416 AND `LogTitle` IN ('图书馆的控制台','图书馆里的操控台')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '图书馆里的操控台' WHERE `ID` = 13416 AND `LogTitle` = '图书馆的控制台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13420,'zhCN','永霜' FROM `quest_template` WHERE `ID` = 13420 AND `LogTitle` IN ('永冻之冰','永霜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '永霜' WHERE `ID` = 13420 AND `LogTitle` = '永冻之冰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13421,'zhCN','牢记永霜!' FROM `quest_template` WHERE `ID` = 13421 AND `LogTitle` IN ('铭记永冻之冰！','牢记永霜!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '牢记永霜!' WHERE `ID` = 13421 AND `LogTitle` = '铭记永冻之冰！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13422,'zhCN','维护纪律' FROM `quest_template` WHERE `ID` = 13422 AND `LogTitle` IN ('维持纪律','维护纪律')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '维护纪律' WHERE `ID` = 13422 AND `LogTitle` = '维持纪律';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13423,'zhCN','卫冕' FROM `quest_template` WHERE `ID` = 13423 AND `LogTitle` IN ('卫冕战','卫冕')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卫冕' WHERE `ID` = 13423 AND `LogTitle` = '卫冕战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13424,'zhCN','重返深渊' FROM `quest_template` WHERE `ID` = 13424 AND `LogTitle` IN ('返回利齿之坑','重返深渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重返深渊' WHERE `ID` = 13424 AND `LogTitle` = '返回利齿之坑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13425,'zhCN','那些畸形非死不可' FROM `quest_template` WHERE `ID` = 13425 AND `LogTitle` IN ('消灭那些怪胎！','那些畸形非死不可')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '那些畸形非死不可' WHERE `ID` = 13425 AND `LogTitle` = '消灭那些怪胎！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13427,'zhCN','战斗的号角:奥特兰克山谷' FROM `quest_template` WHERE `ID` = 13427 AND `LogTitle` IN ('战斗的召唤：奥特兰克山谷','战斗的号角:奥特兰克山谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:奥特兰克山谷' WHERE `ID` = 13427 AND `LogTitle` = '战斗的召唤：奥特兰克山谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13479,'zhCN','彩蛋大狩猎' FROM `quest_template` WHERE `ID` = 13479 AND `LogTitle` IN ('寻蛋','彩蛋大狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '彩蛋大狩猎' WHERE `ID` = 13479 AND `LogTitle` = '寻蛋';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13480,'zhCN','彩蛋大狩猎' FROM `quest_template` WHERE `ID` = 13480 AND `LogTitle` IN ('寻蛋','彩蛋大狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '彩蛋大狩猎' WHERE `ID` = 13480 AND `LogTitle` = '寻蛋';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13481,'zhCN','让我们离开这里!' FROM `quest_template` WHERE `ID` = 13481 AND `LogTitle` IN ('我们离开这里吧','让我们离开这里!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '让我们离开这里!' WHERE `ID` = 13481 AND `LogTitle` = '我们离开这里吧';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13482,'zhCN','让我们离开这里!' FROM `quest_template` WHERE `ID` = 13482 AND `LogTitle` IN ('我们离开这里吧','让我们离开这里!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '让我们离开这里!' WHERE `ID` = 13482 AND `LogTitle` = '我们离开这里吧';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13483,'zhCN','春日搜集者' FROM `quest_template` WHERE `ID` = 13483 AND `LogTitle` IN ('春季收集者','春日搜集者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '春日搜集者' WHERE `ID` = 13483 AND `LogTitle` = '春季收集者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13484,'zhCN','春日收集者' FROM `quest_template` WHERE `ID` = 13484 AND `LogTitle` IN ('春季收藏者','春日收集者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '春日收集者' WHERE `ID` = 13484 AND `LogTitle` = '春季收藏者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13502,'zhCN','滴搭滴，贵族花园篮' FROM `quest_template` WHERE `ID` = 13502 AND `LogTitle` IN ('巧克力甜又甜，全都装进彩蛋篮','滴搭滴，贵族花园篮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '滴搭滴，贵族花园篮' WHERE `ID` = 13502 AND `LogTitle` = '巧克力甜又甜，全都装进彩蛋篮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13503,'zhCN','滴搭滴，贵族花园篮' FROM `quest_template` WHERE `ID` = 13503 AND `LogTitle` IN ('巧克力甜又甜，全都装进彩蛋篮','滴搭滴，贵族花园篮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '滴搭滴，贵族花园篮' WHERE `ID` = 13503 AND `LogTitle` = '巧克力甜又甜，全都装进彩蛋篮';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13538,'zhCN','南方破坏工作' FROM `quest_template` WHERE `ID` = 13538 AND `LogTitle` IN ('南部的塔楼','南方破坏工作')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '南方破坏工作' WHERE `ID` = 13538 AND `LogTitle` = '南部的塔楼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13539,'zhCN','推倒哨塔' FROM `quest_template` WHERE `ID` = 13539 AND `LogTitle` IN ('摧毁塔楼','推倒哨塔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '推倒哨塔' WHERE `ID` = 13539 AND `LogTitle` = '摧毁塔楼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13593,'zhCN','暴风城骁士' FROM `quest_template` WHERE `ID` = 13593 AND `LogTitle` IN ('暴风城的勇士','暴风城骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暴风城骁士' WHERE `ID` = 13593 AND `LogTitle` = '暴风城的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13604,'zhCN','大资料库资料圆盘' FROM `quest_template` WHERE `ID` = 13604 AND `LogTitle` IN ('文件馆数据圆盘','大资料库资料圆盘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大资料库资料圆盘' WHERE `ID` = 13604 AND `LogTitle` = '文件馆数据圆盘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13606,'zhCN','芙蕾雅的符印' FROM `quest_template` WHERE `ID` = 13606 AND `LogTitle` IN ('弗蕾亚的徽记','芙蕾雅的符印')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '芙蕾雅的符印' WHERE `ID` = 13606 AND `LogTitle` = '弗蕾亚的徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13607,'zhCN','星穹浑天仪' FROM `quest_template` WHERE `ID` = 13607 AND `LogTitle` IN ('天文台','星穹浑天仪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '星穹浑天仪' WHERE `ID` = 13607 AND `LogTitle` = '天文台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13611,'zhCN','弥米伦的符印' FROM `quest_template` WHERE `ID` = 13611 AND `LogTitle` IN ('米米尔隆的徽记','弥米伦的符印')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '弥米伦的符印' WHERE `ID` = 13611 AND `LogTitle` = '米米尔隆的徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13614,'zhCN','艾尔加隆' FROM `quest_template` WHERE `ID` = 13614 AND `LogTitle` IN ('奥尔加隆','艾尔加隆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾尔加隆' WHERE `ID` = 13614 AND `LogTitle` = '奥尔加隆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13622,'zhCN','上古史' FROM `quest_template` WHERE `ID` = 13622 AND `LogTitle` IN ('远古的历史','上古史')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '上古史' WHERE `ID` = 13622 AND `LogTitle` = '远古的历史';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13631,'zhCN','情况良好，完美收场' FROM `quest_template` WHERE `ID` = 13631 AND `LogTitle` IN ('结果好，一切都好','情况良好，完美收场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '情况良好，完美收场' WHERE `ID` = 13631 AND `LogTitle` = '结果好，一切都好';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13643,'zhCN','死者的故事' FROM `quest_template` WHERE `ID` = 13643 AND `LogTitle` IN ('死者讲述的故事','死者的故事')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死者的故事' WHERE `ID` = 13643 AND `LogTitle` = '死者讲述的故事';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13662,'zhCN','赢得认同' FROM `quest_template` WHERE `ID` = 13662 AND `LogTitle` IN ('获得信任','赢得认同')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赢得认同' WHERE `ID` = 13662 AND `LogTitle` = '获得信任';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13703,'zhCN','铁炉堡骁士' FROM `quest_template` WHERE `ID` = 13703 AND `LogTitle` IN ('铁炉堡的勇士','铁炉堡骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铁炉堡骁士' WHERE `ID` = 13703 AND `LogTitle` = '铁炉堡的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13704,'zhCN','诺姆瑞根骁士' FROM `quest_template` WHERE `ID` = 13704 AND `LogTitle` IN ('诺莫瑞根的勇士','诺姆瑞根骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诺姆瑞根骁士' WHERE `ID` = 13704 AND `LogTitle` = '诺莫瑞根的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13705,'zhCN','艾克索达骁士' FROM `quest_template` WHERE `ID` = 13705 AND `LogTitle` IN ('埃索达的勇士','艾克索达骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾克索达骁士' WHERE `ID` = 13705 AND `LogTitle` = '埃索达的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13706,'zhCN','达纳苏斯骁士' FROM `quest_template` WHERE `ID` = 13706 AND `LogTitle` IN ('达纳苏斯的勇士','达纳苏斯骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '达纳苏斯骁士' WHERE `ID` = 13706 AND `LogTitle` = '达纳苏斯的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13707,'zhCN','奥格玛骁士' FROM `quest_template` WHERE `ID` = 13707 AND `LogTitle` IN ('奥格瑞玛的勇士','奥格玛骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '奥格玛骁士' WHERE `ID` = 13707 AND `LogTitle` = '奥格瑞玛的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13708,'zhCN','森金骁士' FROM `quest_template` WHERE `ID` = 13708 AND `LogTitle` IN ('森金的勇士','森金骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '森金骁士' WHERE `ID` = 13708 AND `LogTitle` = '森金的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13709,'zhCN','雷霆崖骁士' FROM `quest_template` WHERE `ID` = 13709 AND `LogTitle` IN ('雷霆崖的勇士','雷霆崖骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雷霆崖骁士' WHERE `ID` = 13709 AND `LogTitle` = '雷霆崖的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13710,'zhCN','幽暗城骁士' FROM `quest_template` WHERE `ID` = 13710 AND `LogTitle` IN ('幽暗城的勇士','幽暗城骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '幽暗城骁士' WHERE `ID` = 13710 AND `LogTitle` = '幽暗城的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13711,'zhCN','银月城骁士' FROM `quest_template` WHERE `ID` = 13711 AND `LogTitle` IN ('银月城的勇士','银月城骁士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '银月城骁士' WHERE `ID` = 13711 AND `LogTitle` = '银月城的勇士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13816,'zhCN','英雄:星穹浑天仪' FROM `quest_template` WHERE `ID` = 13816 AND `LogTitle` IN ('英雄：天文台','英雄:星穹浑天仪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄:星穹浑天仪' WHERE `ID` = 13816 AND `LogTitle` = '英雄：天文台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13817,'zhCN','英雄:大资料库资料圆盘' FROM `quest_template` WHERE `ID` = 13817 AND `LogTitle` IN ('英雄：文件馆数据圆盘','英雄:大资料库资料圆盘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄:大资料库资料圆盘' WHERE `ID` = 13817 AND `LogTitle` = '英雄：文件馆数据圆盘';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13818,'zhCN','英雄:艾尔加隆' FROM `quest_template` WHERE `ID` = 13818 AND `LogTitle` IN ('英雄：奥尔加隆','英雄:艾尔加隆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄:艾尔加隆' WHERE `ID` = 13818 AND `LogTitle` = '英雄：奥尔加隆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13819,'zhCN','英雄:情况良好，完美收场' FROM `quest_template` WHERE `ID` = 13819 AND `LogTitle` IN ('英雄：结果好，一切都好','英雄:情况良好，完美收场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄:情况良好，完美收场' WHERE `ID` = 13819 AND `LogTitle` = '英雄：结果好，一切都好';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13821,'zhCN','英雄:芙蕾雅的符印' FROM `quest_template` WHERE `ID` = 13821 AND `LogTitle` IN ('英雄：弗蕾亚的徽记','英雄:芙蕾雅的符印')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄:芙蕾雅的符印' WHERE `ID` = 13821 AND `LogTitle` = '英雄：弗蕾亚的徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13824,'zhCN','英雄:弥米伦的符印' FROM `quest_template` WHERE `ID` = 13824 AND `LogTitle` IN ('英雄：米米尔隆的徽记','英雄:弥米伦的符印')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '英雄:弥米伦的符印' WHERE `ID` = 13824 AND `LogTitle` = '英雄：米米尔隆的徽记';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13832,'zhCN','下水道的珠宝' FROM `quest_template` WHERE `ID` = 13832 AND `LogTitle` IN ('下水道中的珍宝','下水道的珠宝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '下水道的珠宝' WHERE `ID` = 13832 AND `LogTitle` = '下水道中的珍宝';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13834,'zhCN','危险的美味' FROM `quest_template` WHERE `ID` = 13834 AND `LogTitle` IN ('危险的美食','危险的美味')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '危险的美味' WHERE `ID` = 13834 AND `LogTitle` = '危险的美食';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13843,'zhCN','废料机器人组装包' FROM `quest_template` WHERE `ID` = 13843 AND `LogTitle` IN ('废物贩卖机器人制造器','废料机器人组装包')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '废料机器人组装包' WHERE `ID` = 13843 AND `LogTitle` = '废物贩卖机器人制造器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13850,'zhCN','抗御毒性' FROM `quest_template` WHERE `ID` = 13850 AND `LogTitle` IN ('毒药的免疫力','抗御毒性')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '抗御毒性' WHERE `ID` = 13850 AND `LogTitle` = '毒药的免疫力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13904,'zhCN','煮熟?热炒?还是生吃?' FROM `quest_template` WHERE `ID` = 13904 AND `LogTitle` IN ('水煮、爆炒还是生吃？','煮熟?热炒?还是生吃?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '煮熟?热炒?还是生吃?' WHERE `ID` = 13904 AND `LogTitle` = '水煮、爆炒还是生吃？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13905,'zhCN','炎鹏羽毛' FROM `quest_template` WHERE `ID` = 13905 AND `LogTitle` IN ('炎鹏的羽毛','炎鹏羽毛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '炎鹏羽毛' WHERE `ID` = 13905 AND `LogTitle` = '炎鹏的羽毛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13916,'zhCN','煮熟?热炒?还是生吃?' FROM `quest_template` WHERE `ID` = 13916 AND `LogTitle` IN ('水煮、爆炒还是生吃？','煮熟?热炒?还是生吃?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '煮熟?热炒?还是生吃?' WHERE `ID` = 13916 AND `LogTitle` = '水煮、爆炒还是生吃？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13927,'zhCN','獾狼小孤儿恰嘎' FROM `quest_template` WHERE `ID` = 13927 AND `LogTitle` IN ('狼獾人孤儿科科','獾狼小孤儿恰嘎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '獾狼小孤儿恰嘎' WHERE `ID` = 13927 AND `LogTitle` = '狼獾人孤儿科科';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13929,'zhCN','有史以来最大的树!' FROM `quest_template` WHERE `ID` = 13929 AND `LogTitle` IN ('史上最巨大的树！','有史以来最大的树!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有史以来最大的树!' WHERE `ID` = 13929 AND `LogTitle` = '史上最巨大的树！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13930,'zhCN','熊怪的家' FROM `quest_template` WHERE `ID` = 13930 AND `LogTitle` IN ('熊怪的家园','熊怪的家')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '熊怪的家' WHERE `ID` = 13930 AND `LogTitle` = '熊怪的家园';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13931,'zhCN','又过了一年，又一个纪念品。' FROM `quest_template` WHERE `ID` = 13931 AND `LogTitle` IN ('又一年，又一次纪念','又过了一年，又一个纪念品。')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '又过了一年，又一个纪念品。' WHERE `ID` = 13931 AND `LogTitle` = '又一年，又一次纪念';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13932,'zhCN','又过了一年，又一个纪念品。' FROM `quest_template` WHERE `ID` = 13932 AND `LogTitle` IN ('又是一年美酒飘香时。','又过了一年，又一个纪念品。')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '又过了一年，又一个纪念品。' WHERE `ID` = 13932 AND `LogTitle` = '又是一年美酒飘香时。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13937,'zhCN','神奇玩具屋之旅' FROM `quest_template` WHERE `ID` = 13937 AND `LogTitle` IN ('转至奇妙玩具店的旅行','神奇玩具屋之旅')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '神奇玩具屋之旅' WHERE `ID` = 13937 AND `LogTitle` = '转至奇妙玩具店的旅行';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13938,'zhCN','神奇玩具屋之行' FROM `quest_template` WHERE `ID` = 13938 AND `LogTitle` IN ('转至奇妙玩具店的旅行','神奇玩具屋之行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '神奇玩具屋之行' WHERE `ID` = 13938 AND `LogTitle` = '转至奇妙玩具店的旅行';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13952,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 13952 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 13952 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13960,'zhCN','回到孤儿院' FROM `quest_template` WHERE `ID` = 13960 AND `LogTitle` IN ('返回孤儿院','回到孤儿院')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '回到孤儿院' WHERE `ID` = 13960 AND `LogTitle` = '返回孤儿院';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13986,'zhCN','一位受伤的同僚' FROM `quest_template` WHERE `ID` = 13986 AND `LogTitle` IN ('受伤的同伴','一位受伤的同僚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一位受伤的同僚' WHERE `ID` = 13986 AND `LogTitle` = '受伤的同伴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13990,'zhCN','兑换商品 - 鸡座骑' FROM `quest_template` WHERE `ID` = 13990 AND `LogTitle` IN ('魔法公鸡','兑换商品 - 鸡座骑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '兑换商品 - 鸡座骑' WHERE `ID` = 13990 AND `LogTitle` = '魔法公鸡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13997,'zhCN','如果你在我处于战斗中时读到这个…' FROM `quest_template` WHERE `ID` = 13997 AND `LogTitle` IN ('如果在我战斗的时候，你读到了这个……','如果你在我处于战斗中时读到这个…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '如果你在我处于战斗中时读到这个…' WHERE `ID` = 13997 AND `LogTitle` = '如果在我战斗的时候，你读到了这个……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14023,'zhCN','香料面包馅料' FROM `quest_template` WHERE `ID` = 14023 AND `LogTitle` IN ('玉米馅料','香料面包馅料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '香料面包馅料' WHERE `ID` = 14023 AND `LogTitle` = '玉米馅料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14024,'zhCN','南瓜派' FROM `quest_template` WHERE `ID` = 14024 AND `LogTitle` IN ('南瓜馅饼','南瓜派')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '南瓜派' WHERE `ID` = 14024 AND `LogTitle` = '南瓜馅饼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14028,'zhCN','蔓越莓酸甜酱' FROM `quest_template` WHERE `ID` = 14028 AND `LogTitle` IN ('酸果蔓酱','蔓越莓酸甜酱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '蔓越莓酸甜酱' WHERE `ID` = 14028 AND `LogTitle` = '酸果蔓酱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14030,'zhCN','达纳苏斯的贪吃鬼' FROM `quest_template` WHERE `ID` = 14030 AND `LogTitle` IN ('达纳苏斯的人都饿极了','达纳苏斯的贪吃鬼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '达纳苏斯的贪吃鬼' WHERE `ID` = 14030 AND `LogTitle` = '达纳苏斯的人都饿极了';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14032,'zhCN','清理狗头人营地' FROM `quest_template` WHERE `ID` = 14032 AND `LogTitle` IN ('清剿狗头人营地','清理狗头人营地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '清理狗头人营地' WHERE `ID` = 14032 AND `LogTitle` = '清剿狗头人营地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14033,'zhCN','糖煮甜薯' FROM `quest_template` WHERE `ID` = 14033 AND `LogTitle` IN ('糖心甜土豆','糖煮甜薯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '糖煮甜薯' WHERE `ID` = 14033 AND `LogTitle` = '糖心甜土豆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14035,'zhCN','炆烤火鸡' FROM `quest_template` WHERE `ID` = 14035 AND `LogTitle` IN ('慢烤火鸡','炆烤火鸡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '炆烤火鸡' WHERE `ID` = 14035 AND `LogTitle` = '慢烤火鸡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14037,'zhCN','香料面包馅料' FROM `quest_template` WHERE `ID` = 14037 AND `LogTitle` IN ('玉米馅料','香料面包馅料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '香料面包馅料' WHERE `ID` = 14037 AND `LogTitle` = '玉米馅料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14040,'zhCN','南瓜派' FROM `quest_template` WHERE `ID` = 14040 AND `LogTitle` IN ('南瓜馅饼','南瓜派')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '南瓜派' WHERE `ID` = 14040 AND `LogTitle` = '南瓜馅饼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14041,'zhCN','蔓越莓酸甜酱' FROM `quest_template` WHERE `ID` = 14041 AND `LogTitle` IN ('酸果蔓酱','蔓越莓酸甜酱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '蔓越莓酸甜酱' WHERE `ID` = 14041 AND `LogTitle` = '酸果蔓酱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14043,'zhCN','糖煮甜薯' FROM `quest_template` WHERE `ID` = 14043 AND `LogTitle` IN ('糖心甜土豆','糖煮甜薯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '糖煮甜薯' WHERE `ID` = 14043 AND `LogTitle` = '糖心甜土豆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14044,'zhCN','食物短缺的幽暗城' FROM `quest_template` WHERE `ID` = 14044 AND `LogTitle` IN ('幽暗城急需美食','食物短缺的幽暗城')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '食物短缺的幽暗城' WHERE `ID` = 14044 AND `LogTitle` = '幽暗城急需美食';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14047,'zhCN','炆烤火鸡' FROM `quest_template` WHERE `ID` = 14047 AND `LogTitle` IN ('慢烤火鸡','炆烤火鸡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '炆烤火鸡' WHERE `ID` = 14047 AND `LogTitle` = '慢烤火鸡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14048,'zhCN','火鸡不足' FROM `quest_template` WHERE `ID` = 14048 AND `LogTitle` IN ('火鸡还是缺','火鸡不足')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '火鸡不足' WHERE `ID` = 14048 AND `LogTitle` = '火鸡还是缺';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14051,'zhCN','别忘了馅料!' FROM `quest_template` WHERE `ID` = 14051 AND `LogTitle` IN ('别忘了那馅料！','别忘了馅料!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别忘了馅料!' WHERE `ID` = 14051 AND `LogTitle` = '别忘了那馅料！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14053,'zhCN','蔓越莓酸甜酱又吃完了?' FROM `quest_template` WHERE `ID` = 14053 AND `LogTitle` IN ('酸果蔓酱又吃完了？','蔓越莓酸甜酱又吃完了?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '蔓越莓酸甜酱又吃完了?' WHERE `ID` = 14053 AND `LogTitle` = '酸果蔓酱又吃完了？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14054,'zhCN','一“派”轻松' FROM `quest_template` WHERE `ID` = 14054 AND `LogTitle` IN ('小菜一碟','一“派”轻松')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一“派”轻松' WHERE `ID` = 14054 AND `LogTitle` = '小菜一碟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14055,'zhCN','她要甜薯' FROM `quest_template` WHERE `ID` = 14055 AND `LogTitle` IN ('她喜欢土豆','她要甜薯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '她要甜薯' WHERE `ID` = 14055 AND `LogTitle` = '她喜欢土豆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14058,'zhCN','她要甜薯' FROM `quest_template` WHERE `ID` = 14058 AND `LogTitle` IN ('她喜欢土豆','她要甜薯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '她要甜薯' WHERE `ID` = 14058 AND `LogTitle` = '她喜欢土豆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14059,'zhCN','蔓越莓酸甜酱又吃完了?' FROM `quest_template` WHERE `ID` = 14059 AND `LogTitle` IN ('酸果蔓酱又吃完了？','蔓越莓酸甜酱又吃完了?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '蔓越莓酸甜酱又吃完了?' WHERE `ID` = 14059 AND `LogTitle` = '酸果蔓酱又吃完了？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14060,'zhCN','一“派”轻松' FROM `quest_template` WHERE `ID` = 14060 AND `LogTitle` IN ('小菜一碟','一“派”轻松')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一“派”轻松' WHERE `ID` = 14060 AND `LogTitle` = '小菜一碟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14061,'zhCN','火鸡不足' FROM `quest_template` WHERE `ID` = 14061 AND `LogTitle` IN ('火鸡还是缺','火鸡不足')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '火鸡不足' WHERE `ID` = 14061 AND `LogTitle` = '火鸡还是缺';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14062,'zhCN','别忘了馅料!' FROM `quest_template` WHERE `ID` = 14062 AND `LogTitle` IN ('别忘了那馅料！','别忘了馅料!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别忘了馅料!' WHERE `ID` = 14062 AND `LogTitle` = '别忘了那馅料！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14064,'zhCN','分享丰年祭盛宴' FROM `quest_template` WHERE `ID` = 14064 AND `LogTitle` IN ('分享盛宴大餐','分享丰年祭盛宴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '分享丰年祭盛宴' WHERE `ID` = 14064 AND `LogTitle` = '分享盛宴大餐';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14079,'zhCN','在艾尔文森林学习骑术' FROM `quest_template` WHERE `ID` = 14079 AND `LogTitle` IN ('驰骋在艾尔文森林','在艾尔文森林学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在艾尔文森林学习骑术' WHERE `ID` = 14079 AND `LogTitle` = '驰骋在艾尔文森林';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14081,'zhCN','在永歌森林学习骑术' FROM `quest_template` WHERE `ID` = 14081 AND `LogTitle` IN ('驰骋在永歌森林','在永歌森林学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在永歌森林学习骑术' WHERE `ID` = 14081 AND `LogTitle` = '驰骋在永歌森林';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14082,'zhCN','在艾克索达学习骑术' FROM `quest_template` WHERE `ID` = 14082 AND `LogTitle` IN ('驰骋在埃索达','在艾克索达学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在艾克索达学习骑术' WHERE `ID` = 14082 AND `LogTitle` = '驰骋在埃索达';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14083,'zhCN','在丹莫洛学习骑术' FROM `quest_template` WHERE `ID` = 14083 AND `LogTitle` IN ('驰骋在丹莫罗','在丹莫洛学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在丹莫洛学习骑术' WHERE `ID` = 14083 AND `LogTitle` = '驰骋在丹莫罗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14084,'zhCN','在丹莫洛学习骑术' FROM `quest_template` WHERE `ID` = 14084 AND `LogTitle` IN ('驰骋在丹莫罗','在丹莫洛学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在丹莫洛学习骑术' WHERE `ID` = 14084 AND `LogTitle` = '驰骋在丹莫罗';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14085,'zhCN','在达纳苏斯学习骑术' FROM `quest_template` WHERE `ID` = 14085 AND `LogTitle` IN ('驰骋在达纳苏斯','在达纳苏斯学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在达纳苏斯学习骑术' WHERE `ID` = 14085 AND `LogTitle` = '驰骋在达纳苏斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14086,'zhCN','在奥格玛学习骑术' FROM `quest_template` WHERE `ID` = 14086 AND `LogTitle` IN ('驰骋在奥格瑞玛','在奥格玛学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在奥格玛学习骑术' WHERE `ID` = 14086 AND `LogTitle` = '驰骋在奥格瑞玛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14087,'zhCN','在莫高雷学习骑术' FROM `quest_template` WHERE `ID` = 14087 AND `LogTitle` IN ('驰骋在莫高雷','在莫高雷学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在莫高雷学习骑术' WHERE `ID` = 14087 AND `LogTitle` = '驰骋在莫高雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14088,'zhCN','在杜洛塔学习骑术' FROM `quest_template` WHERE `ID` = 14088 AND `LogTitle` IN ('驰骋在杜隆塔尔','在杜洛塔学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在杜洛塔学习骑术' WHERE `ID` = 14088 AND `LogTitle` = '驰骋在杜隆塔尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14089,'zhCN','在提里斯法林地学习骑术' FROM `quest_template` WHERE `ID` = 14089 AND `LogTitle` IN ('驰骋在提瑞斯法林地','在提里斯法林地学习骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在提里斯法林地学习骑术' WHERE `ID` = 14089 AND `LogTitle` = '驰骋在提瑞斯法林地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14095,'zhCN','鉴定尸体' FROM `quest_template` WHERE `ID` = 14095 AND `LogTitle` IN ('鉴定遗留物','鉴定尸体')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鉴定尸体' WHERE `ID` = 14095 AND `LogTitle` = '鉴定遗留物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14103,'zhCN','泰坦钢粉末' FROM `quest_template` WHERE `ID` = 14103 AND `LogTitle` IN ('泰坦神铁粉末','泰坦钢粉末')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '泰坦钢粉末' WHERE `ID` = 14103 AND `LogTitle` = '泰坦神铁粉末';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14151,'zhCN','绯色红宝石' FROM `quest_template` WHERE `ID` = 14151 AND `LogTitle` IN ('赤玉石','绯色红宝石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '绯色红宝石' WHERE `ID` = 14151 AND `LogTitle` = '赤玉石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14160,'zhCN','功绩令状' FROM `quest_template` WHERE `ID` = 14160 AND `LogTitle` IN ('功勋状','功绩令状')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '功绩令状' WHERE `ID` = 14160 AND `LogTitle` = '功勋状';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14166,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14166 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14166 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14167,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14167 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14167 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14168,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14168 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14168 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14169,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14169 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14169 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14170,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14170 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14170 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14171,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14171 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14171 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14172,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14172 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14172 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14173,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14173 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14173 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14174,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14174 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14174 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14175,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14175 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14175 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14176,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14176 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14176 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14177,'zhCN','感激的亡者' FROM `quest_template` WHERE `ID` = 14177 AND `LogTitle` IN ('死者的感激','感激的亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感激的亡者' WHERE `ID` = 14177 AND `LogTitle` = '死者的感激';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14178,'zhCN','战斗的号角: 阿拉希盆地' FROM `quest_template` WHERE `ID` = 14178 AND `LogTitle` IN ('战斗的召唤：阿拉希盆地','战斗的号角: 阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角: 阿拉希盆地' WHERE `ID` = 14178 AND `LogTitle` = '战斗的召唤：阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14179,'zhCN','战斗的号角:暴风之眼' FROM `quest_template` WHERE `ID` = 14179 AND `LogTitle` IN ('战斗的召唤：风暴之眼','战斗的号角:暴风之眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:暴风之眼' WHERE `ID` = 14179 AND `LogTitle` = '战斗的召唤：风暴之眼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14180,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 14180 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 14180 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14181,'zhCN','战斗的号角: 阿拉希盆地' FROM `quest_template` WHERE `ID` = 14181 AND `LogTitle` IN ('战斗的召唤：阿拉希盆地','战斗的号角: 阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角: 阿拉希盆地' WHERE `ID` = 14181 AND `LogTitle` = '战斗的召唤：阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14182,'zhCN','战斗的号角:暴风之眼DEPRECATED' FROM `quest_template` WHERE `ID` = 14182 AND `LogTitle` IN ('战斗的召唤：风暴之眼','战斗的号角:暴风之眼DEPRECATED')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:暴风之眼DEPRECATED' WHERE `ID` = 14182 AND `LogTitle` = '战斗的召唤：风暴之眼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14183,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 14183 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 14183 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14203,'zhCN','浸水的配方' FROM `quest_template` WHERE `ID` = 14203 AND `LogTitle` IN ('被浸透的配方','浸水的配方')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '浸水的配方' WHERE `ID` = 14203 AND `LogTitle` = '被浸透的配方';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14350,'zhCN','红衣信差' FROM `quest_template` WHERE `ID` = 14350 AND `LogTitle` IN ('红衣信使','红衣信差')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '红衣信差' WHERE `ID` = 14350 AND `LogTitle` = '红衣信使';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14355,'zhCN','深入血色修道院' FROM `quest_template` WHERE `ID` = 14355 AND `LogTitle` IN ('进入血色修道院','深入血色修道院')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '深入血色修道院' WHERE `ID` = 14355 AND `LogTitle` = '进入血色修道院';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14356,'zhCN','毁灭之力…' FROM `quest_template` WHERE `ID` = 14356 AND `LogTitle` IN ('毁灭的力量……','毁灭之力…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '毁灭之力…' WHERE `ID` = 14356 AND `LogTitle` = '毁灭的力量……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14409,'zhCN','谨慎的回归' FROM `quest_template` WHERE `ID` = 14409 AND `LogTitle` IN ('谨慎的回访','谨慎的回归')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '谨慎的回归' WHERE `ID` = 14409 AND `LogTitle` = '谨慎的回访';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14436,'zhCN','矮人挖掘' FROM `quest_template` WHERE `ID` = 14436 AND `LogTitle` IN ('矮人的挖掘场','矮人挖掘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '矮人挖掘' WHERE `ID` = 14436 AND `LogTitle` = '矮人的挖掘场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14437,'zhCN','大地之母祭仪' FROM `quest_template` WHERE `ID` = 14437 AND `LogTitle` IN ('大地之母仪祭','大地之母祭仪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大地之母祭仪' WHERE `ID` = 14437 AND `LogTitle` = '大地之母仪祭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14440,'zhCN','大地之母祭仪' FROM `quest_template` WHERE `ID` = 14440 AND `LogTitle` IN ('大地之母仪祭','大地之母祭仪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大地之母祭仪' WHERE `ID` = 14440 AND `LogTitle` = '大地之母仪祭';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14441,'zhCN','卡尔洛斯的亲笔签名' FROM `quest_template` WHERE `ID` = 14441 AND `LogTitle` IN ('加尔鲁什的亲笔签名','卡尔洛斯的亲笔签名')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡尔洛斯的亲笔签名' WHERE `ID` = 14441 AND `LogTitle` = '加尔鲁什的亲笔签名';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24217,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 24217 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 24217 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24223,'zhCN','战斗的号角: 阿拉希盆地' FROM `quest_template` WHERE `ID` = 24223 AND `LogTitle` IN ('战斗的召唤：阿拉希盆地','战斗的号角: 阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角: 阿拉希盆地' WHERE `ID` = 24223 AND `LogTitle` = '战斗的召唤：阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24224,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 24224 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 24224 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24225,'zhCN','战斗的号角:战歌峡谷' FROM `quest_template` WHERE `ID` = 24225 AND `LogTitle` IN ('战斗的召唤：战歌峡谷','战斗的号角:战歌峡谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:战歌峡谷' WHERE `ID` = 24225 AND `LogTitle` = '战斗的召唤：战歌峡谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24226,'zhCN','战斗的号角: 阿拉希盆地' FROM `quest_template` WHERE `ID` = 24226 AND `LogTitle` IN ('战斗的召唤：阿拉希盆地','战斗的号角: 阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角: 阿拉希盆地' WHERE `ID` = 24226 AND `LogTitle` = '战斗的召唤：阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24426,'zhCN','战斗的号角:奥特兰克山谷' FROM `quest_template` WHERE `ID` = 24426 AND `LogTitle` IN ('战斗的召唤：奥特兰克山谷','战斗的号角:奥特兰克山谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:奥特兰克山谷' WHERE `ID` = 24426 AND `LogTitle` = '战斗的召唤：奥特兰克山谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24427,'zhCN','战斗的号角:奥特兰克山谷' FROM `quest_template` WHERE `ID` = 24427 AND `LogTitle` IN ('战斗的召唤：奥特兰克山谷','战斗的号角:奥特兰克山谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战斗的号角:奥特兰克山谷' WHERE `ID` = 24427 AND `LogTitle` = '战斗的召唤：奥特兰克山谷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24428,'zhCN','难以置信的挑战' FROM `quest_template` WHERE `ID` = 24428 AND `LogTitle` IN ('诡秘的事件','难以置信的挑战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '难以置信的挑战' WHERE `ID` = 24428 AND `LogTitle` = '诡秘的事件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24429,'zhCN','难以置信的挑战' FROM `quest_template` WHERE `ID` = 24429 AND `LogTitle` IN ('诡秘的事件','难以置信的挑战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '难以置信的挑战' WHERE `ID` = 24429 AND `LogTitle` = '诡秘的事件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24498,'zhCN','入城之径' FROM `quest_template` WHERE `ID` = 24498 AND `LogTitle` IN ('通向堡垒之路','入城之径')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '入城之径' WHERE `ID` = 24498 AND `LogTitle` = '通向堡垒之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24499,'zhCN','受苦灵魂的回声' FROM `quest_template` WHERE `ID` = 24499 AND `LogTitle` IN ('痛苦灵魂的回声','受苦灵魂的回声')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '受苦灵魂的回声' WHERE `ID` = 24499 AND `LogTitle` = '痛苦灵魂的回声';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24507,'zhCN','入城之径' FROM `quest_template` WHERE `ID` = 24507 AND `LogTitle` IN ('通向堡垒之路','入城之径')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '入城之径' WHERE `ID` = 24507 AND `LogTitle` = '通向堡垒之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24508,'zhCN','暂时任务记录' FROM `quest_template` WHERE `ID` = 24508 AND `LogTitle` IN ('临时任务记录','暂时任务记录')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暂时任务记录' WHERE `ID` = 24508 AND `LogTitle` = '临时任务记录';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24511,'zhCN','受苦灵魂的回声' FROM `quest_template` WHERE `ID` = 24511 AND `LogTitle` IN ('痛苦灵魂的回声','受苦灵魂的回声')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '受苦灵魂的回声' WHERE `ID` = 24511 AND `LogTitle` = '痛苦灵魂的回声';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24522,'zhCN','前往太阳之井' FROM `quest_template` WHERE `ID` = 24522 AND `LogTitle` IN ('太阳之井之旅','前往太阳之井')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往太阳之井' WHERE `ID` = 24522 AND `LogTitle` = '太阳之井之旅';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24535,'zhCN','萨洛瑞安·曦寻者' FROM `quest_template` WHERE `ID` = 24535 AND `LogTitle` IN ('萨洛瑞安·寻晨者','萨洛瑞安·曦寻者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨洛瑞安·曦寻者' WHERE `ID` = 24535 AND `LogTitle` = '萨洛瑞安·寻晨者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24541,'zhCN','窃取香水' FROM `quest_template` WHERE `ID` = 24541 AND `LogTitle` IN ('香水行动','窃取香水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '窃取香水' WHERE `ID` = 24541 AND `LogTitle` = '香水行动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24545,'zhCN','圣洁与堕落' FROM `quest_template` WHERE `ID` = 24545 AND `LogTitle` IN ('神圣的和堕落的','圣洁与堕落')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '圣洁与堕落' WHERE `ID` = 24545 AND `LogTitle` = '神圣的和堕落的';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24547,'zhCN','众魂宴' FROM `quest_template` WHERE `ID` = 24547 AND `LogTitle` IN ('灵魂盛宴','众魂宴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '众魂宴' WHERE `ID` = 24547 AND `LogTitle` = '灵魂盛宴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24548,'zhCN','破碎的王座' FROM `quest_template` WHERE `ID` = 24548 AND `LogTitle` IN ('碎裂的王座','破碎的王座')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '破碎的王座' WHERE `ID` = 24548 AND `LogTitle` = '碎裂的王座';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24549,'zhCN','影之哀伤…' FROM `quest_template` WHERE `ID` = 24549 AND `LogTitle` IN ('影之哀伤……','影之哀伤…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '影之哀伤…' WHERE `ID` = 24549 AND `LogTitle` = '影之哀伤……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24553,'zhCN','净化奎尔德拉' FROM `quest_template` WHERE `ID` = 24553 AND `LogTitle` IN ('奎尔德拉的净化','净化奎尔德拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '净化奎尔德拉' WHERE `ID` = 24553 AND `LogTitle` = '奎尔德拉的净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24562,'zhCN','前往太阳之井' FROM `quest_template` WHERE `ID` = 24562 AND `LogTitle` IN ('太阳之井之旅','前往太阳之井')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '前往太阳之井' WHERE `ID` = 24562 AND `LogTitle` = '太阳之井之旅';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24563,'zhCN','萨洛瑞安·曦寻者' FROM `quest_template` WHERE `ID` = 24563 AND `LogTitle` IN ('萨洛瑞安·寻晨者','萨洛瑞安·曦寻者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨洛瑞安·曦寻者' WHERE `ID` = 24563 AND `LogTitle` = '萨洛瑞安·寻晨者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24564,'zhCN','净化奎尔德拉' FROM `quest_template` WHERE `ID` = 24564 AND `LogTitle` IN ('奎尔德拉的净化','净化奎尔德拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '净化奎尔德拉' WHERE `ID` = 24564 AND `LogTitle` = '奎尔德拉的净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24576,'zhCN','善意的沟通…' FROM `quest_template` WHERE `ID` = 24576 AND `LogTitle` IN ('友善地交谈……','善意的沟通…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '善意的沟通…' WHERE `ID` = 24576 AND `LogTitle` = '友善地交谈……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24580,'zhCN','阿努比瑞克汉必须死!' FROM `quest_template` WHERE `ID` = 24580 AND `LogTitle` IN ('阿努布雷坎必须死','阿努比瑞克汉必须死!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '阿努比瑞克汉必须死!' WHERE `ID` = 24580 AND `LogTitle` = '阿努布雷坎必须死';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24581,'zhCN','‘瘟疫使者’诺斯必须死!' FROM `quest_template` WHERE `ID` = 24581 AND `LogTitle` IN ('消灭药剂师诺斯！','‘瘟疫使者’诺斯必须死!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '‘瘟疫使者’诺斯必须死!' WHERE `ID` = 24581 AND `LogTitle` = '消灭药剂师诺斯！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24582,'zhCN','讲师拉祖维斯必须死!' FROM `quest_template` WHERE `ID` = 24582 AND `LogTitle` IN ('消灭教官拉苏维奥斯！','讲师拉祖维斯必须死!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '讲师拉祖维斯必须死!' WHERE `ID` = 24582 AND `LogTitle` = '消灭教官拉苏维奥斯！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24594,'zhCN','净化奎尔德拉' FROM `quest_template` WHERE `ID` = 24594 AND `LogTitle` IN ('奎尔德拉的净化','净化奎尔德拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '净化奎尔德拉' WHERE `ID` = 24594 AND `LogTitle` = '奎尔德拉的净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24595,'zhCN','净化奎尔德拉' FROM `quest_template` WHERE `ID` = 24595 AND `LogTitle` IN ('奎尔德拉的净化','净化奎尔德拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '净化奎尔德拉' WHERE `ID` = 24595 AND `LogTitle` = '奎尔德拉的净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24596,'zhCN','净化奎尔德拉' FROM `quest_template` WHERE `ID` = 24596 AND `LogTitle` IN ('奎尔德拉的净化','净化奎尔德拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '净化奎尔德拉' WHERE `ID` = 24596 AND `LogTitle` = '奎尔德拉的净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24597,'zhCN','给暴风城国王的礼物' FROM `quest_template` WHERE `ID` = 24597 AND `LogTitle` IN ('为暴风城之王准备的礼物','给暴风城国王的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给暴风城国王的礼物' WHERE `ID` = 24597 AND `LogTitle` = '为暴风城之王准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24598,'zhCN','净化奎尔德拉' FROM `quest_template` WHERE `ID` = 24598 AND `LogTitle` IN ('奎尔德拉的净化','净化奎尔德拉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '净化奎尔德拉' WHERE `ID` = 24598 AND `LogTitle` = '奎尔德拉的净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24609,'zhCN','给铁炉堡国王的礼物' FROM `quest_template` WHERE `ID` = 24609 AND `LogTitle` IN ('为铁炉堡国王准备的礼物','给铁炉堡国王的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给铁炉堡国王的礼物' WHERE `ID` = 24609 AND `LogTitle` = '为铁炉堡国王准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24610,'zhCN','给伊露恩的高阶女祭司的礼物' FROM `quest_template` WHERE `ID` = 24610 AND `LogTitle` IN ('为艾露恩的高阶祭司准备的礼物','给伊露恩的高阶女祭司的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给伊露恩的高阶女祭司的礼物' WHERE `ID` = 24610 AND `LogTitle` = '为艾露恩的高阶祭司准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24611,'zhCN','给预言者的礼物' FROM `quest_template` WHERE `ID` = 24611 AND `LogTitle` IN ('为先知准备的礼物','给预言者的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给预言者的礼物' WHERE `ID` = 24611 AND `LogTitle` = '为先知准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24612,'zhCN','给大酋长的礼物' FROM `quest_template` WHERE `ID` = 24612 AND `LogTitle` IN ('为酋长准备的礼物','给大酋长的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给大酋长的礼物' WHERE `ID` = 24612 AND `LogTitle` = '为酋长准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24613,'zhCN','给女妖之王的礼物' FROM `quest_template` WHERE `ID` = 24613 AND `LogTitle` IN ('为黑暗女王准备的礼物','给女妖之王的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给女妖之王的礼物' WHERE `ID` = 24613 AND `LogTitle` = '为黑暗女王准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24614,'zhCN','给大酋长的礼物' FROM `quest_template` WHERE `ID` = 24614 AND `LogTitle` IN ('为大酋长准备的礼物','给大酋长的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给大酋长的礼物' WHERE `ID` = 24614 AND `LogTitle` = '为大酋长准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24615,'zhCN','给奎尔萨拉斯摄政王的礼物' FROM `quest_template` WHERE `ID` = 24615 AND `LogTitle` IN ('为奎尔萨拉斯的摄政王准备的礼物','给奎尔萨拉斯摄政王的礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '给奎尔萨拉斯摄政王的礼物' WHERE `ID` = 24615 AND `LogTitle` = '为奎尔萨拉斯的摄政王准备的礼物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24629,'zhCN','完美香氛' FROM `quest_template` WHERE `ID` = 24629 AND `LogTitle` IN ('完美的香水','完美香氛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '完美香氛' WHERE `ID` = 24629 AND `LogTitle` = '完美的香水';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24635,'zhCN','典雅古龙' FROM `quest_template` WHERE `ID` = 24635 AND `LogTitle` IN ('一滴优雅的古龙水','典雅古龙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '典雅古龙' WHERE `ID` = 24635 AND `LogTitle` = '一滴优雅的古龙水';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24638,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24638 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24638 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24645,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24645 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24645 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24647,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24647 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24647 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24648,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24648 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24648 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24649,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24649 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24649 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24650,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24650 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24650 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24656,'zhCN','窃取香水' FROM `quest_template` WHERE `ID` = 24656 AND `LogTitle` IN ('香水行动','窃取香水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '窃取香水' WHERE `ID` = 24656 AND `LogTitle` = '香水行动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24657,'zhCN','善意的沟通…' FROM `quest_template` WHERE `ID` = 24657 AND `LogTitle` IN ('友善地交谈……','善意的沟通…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '善意的沟通…' WHERE `ID` = 24657 AND `LogTitle` = '友善地交谈……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24658,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24658 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24658 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24659,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24659 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24659 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24660,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24660 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24660 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24661,'zhCN','重复使用我' FROM `quest_template` WHERE `ID` = 24661 AND `LogTitle` IN ('再次使用','重复使用我')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重复使用我' WHERE `ID` = 24661 AND `LogTitle` = '再次使用';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24662,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24662 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24662 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24663,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24663 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24663 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24664,'zhCN','摧毁化学制药公司' FROM `quest_template` WHERE `ID` = 24664 AND `LogTitle` IN ('粉碎皇冠药剂公司','摧毁化学制药公司')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁化学制药公司' WHERE `ID` = 24664 AND `LogTitle` = '粉碎皇冠药剂公司';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24682,'zhCN','萨伦之渊' FROM `quest_template` WHERE `ID` = 24682 AND `LogTitle` IN ('萨隆矿坑','萨伦之渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨伦之渊' WHERE `ID` = 24682 AND `LogTitle` = '萨隆矿坑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24683,'zhCN','萨伦之渊' FROM `quest_template` WHERE `ID` = 24683 AND `LogTitle` IN ('萨隆矿坑','萨伦之渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '萨伦之渊' WHERE `ID` = 24683 AND `LogTitle` = '萨隆矿坑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24710,'zhCN','逃离深渊' FROM `quest_template` WHERE `ID` = 24710 AND `LogTitle` IN ('深渊的裁决','逃离深渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逃离深渊' WHERE `ID` = 24710 AND `LogTitle` = '深渊的裁决';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24743,'zhCN','暗影之锋' FROM `quest_template` WHERE `ID` = 24743 AND `LogTitle` IN ('影锋','暗影之锋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暗影之锋' WHERE `ID` = 24743 AND `LogTitle` = '影锋';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24748,'zhCN','巫妖王的末日' FROM `quest_template` WHERE `ID` = 24748 AND `LogTitle` IN ('巫妖王最后的阵地','巫妖王的末日')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巫妖王的末日' WHERE `ID` = 24748 AND `LogTitle` = '巫妖王最后的阵地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24749,'zhCN','秽邪之能' FROM `quest_template` WHERE `ID` = 24749 AND `LogTitle` IN ('注入邪恶','秽邪之能')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '秽邪之能' WHERE `ID` = 24749 AND `LogTitle` = '注入邪恶';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24756,'zhCN','血魄之能' FROM `quest_template` WHERE `ID` = 24756 AND `LogTitle` IN ('鲜血灌注','血魄之能')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血魄之能' WHERE `ID` = 24756 AND `LogTitle` = '鲜血灌注';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24757,'zhCN','冰霜之能' FROM `quest_template` WHERE `ID` = 24757 AND `LogTitle` IN ('冰霜灌注','冰霜之能')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '冰霜之能' WHERE `ID` = 24757 AND `LogTitle` = '冰霜灌注';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24788,'zhCN','每日英雄随机(第一次)' FROM `quest_template` WHERE `ID` = 24788 AND `LogTitle` IN ('随机英雄日常 （第一次）','每日英雄随机(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '每日英雄随机(第一次)' WHERE `ID` = 24788 AND `LogTitle` = '随机英雄日常 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24789,'zhCN','每日英雄随机(第N次)' FROM `quest_template` WHERE `ID` = 24789 AND `LogTitle` IN ('随机英雄日常 （第N次）','每日英雄随机(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '每日英雄随机(第N次)' WHERE `ID` = 24789 AND `LogTitle` = '随机英雄日常 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24790,'zhCN','每日普通随机(第一次)' FROM `quest_template` WHERE `ID` = 24790 AND `LogTitle` IN ('随机普通日常 （第一次）','每日普通随机(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '每日普通随机(第一次)' WHERE `ID` = 24790 AND `LogTitle` = '随机普通日常 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24791,'zhCN','每日普通随机(第N次)' FROM `quest_template` WHERE `ID` = 24791 AND `LogTitle` IN ('随机普通日常 （第N次）','每日普通随机(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '每日普通随机(第N次)' WHERE `ID` = 24791 AND `LogTitle` = '随机普通日常 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24803,'zhCN','卡鲁耶克钓鱼大赛' FROM `quest_template` WHERE `ID` = 24803 AND `LogTitle` IN ('卡鲁亚克钓鱼大赛','卡鲁耶克钓鱼大赛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '卡鲁耶克钓鱼大赛' WHERE `ID` = 24803 AND `LogTitle` = '卡鲁亚克钓鱼大赛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24806,'zhCN','下次会更好' FROM `quest_template` WHERE `ID` = 24806 AND `LogTitle` IN ('祝下次好运','下次会更好')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '下次会更好' WHERE `ID` = 24806 AND `LogTitle` = '祝下次好运';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24815,'zhCN','择你所向' FROM `quest_template` WHERE `ID` = 24815 AND `LogTitle` IN ('道路的选择','择你所向')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '择你所向' WHERE `ID` = 24815 AND `LogTitle` = '道路的选择';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24819,'zhCN','改变心意' FROM `quest_template` WHERE `ID` = 24819 AND `LogTitle` IN ('心灵的改变','改变心意')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '改变心意' WHERE `ID` = 24819 AND `LogTitle` = '心灵的改变';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24848,'zhCN','镶金玫瑰之恋' FROM `quest_template` WHERE `ID` = 24848 AND `LogTitle` IN ('镶金玫瑰的焰火','镶金玫瑰之恋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '镶金玫瑰之恋' WHERE `ID` = 24848 AND `LogTitle` = '镶金玫瑰的焰火';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24850,'zhCN','史尼佛的心上人' FROM `quest_template` WHERE `ID` = 24850 AND `LogTitle` IN ('斯内维尔的情人','史尼佛的心上人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '史尼佛的心上人' WHERE `ID` = 24850 AND `LogTitle` = '斯内维尔的情人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24857,'zhCN','袭击纳拉其营地' FROM `quest_template` WHERE `ID` = 24857 AND `LogTitle` IN ('纳拉其营地的危机','袭击纳拉其营地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '袭击纳拉其营地' WHERE `ID` = 24857 AND `LogTitle` = '纳拉其营地的危机';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24874,'zhCN','血脉贲张' FROM `quest_template` WHERE `ID` = 24874 AND `LogTitle` IN ('鲜血涌动','血脉贲张')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '血脉贲张' WHERE `ID` = 24874 AND `LogTitle` = '鲜血涌动';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24881,'zhCN','艾泽拉斯随机5至15(第一次)' FROM `quest_template` WHERE `ID` = 24881 AND `LogTitle` IN ('经典旧世随机 5-15级 （第一次）','艾泽拉斯随机5至15(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机5至15(第一次)' WHERE `ID` = 24881 AND `LogTitle` = '经典旧世随机 5-15级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24882,'zhCN','艾泽拉斯随机15至25(第一次)' FROM `quest_template` WHERE `ID` = 24882 AND `LogTitle` IN ('经典旧世随机 15-25级 （第一次）','艾泽拉斯随机15至25(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机15至25(第一次)' WHERE `ID` = 24882 AND `LogTitle` = '经典旧世随机 15-25级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24883,'zhCN','艾泽拉斯随机24至34(第一次)' FROM `quest_template` WHERE `ID` = 24883 AND `LogTitle` IN ('经典旧世随机 24-34级 （第一次）','艾泽拉斯随机24至34(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机24至34(第一次)' WHERE `ID` = 24883 AND `LogTitle` = '经典旧世随机 24-34级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24884,'zhCN','艾泽拉斯随机35至45(第一次)' FROM `quest_template` WHERE `ID` = 24884 AND `LogTitle` IN ('经典旧世随机 35-45级 （第一次）','艾泽拉斯随机35至45(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机35至45(第一次)' WHERE `ID` = 24884 AND `LogTitle` = '经典旧世随机 35-45级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24885,'zhCN','艾泽拉斯随机46至55(第一次)' FROM `quest_template` WHERE `ID` = 24885 AND `LogTitle` IN ('经典旧世随机 46-55级 （第一次）','艾泽拉斯随机46至55(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机46至55(第一次)' WHERE `ID` = 24885 AND `LogTitle` = '经典旧世随机 46-55级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24886,'zhCN','艾泽拉斯随机56至60(第一次)' FROM `quest_template` WHERE `ID` = 24886 AND `LogTitle` IN ('经典旧世随机 56-60级 （第一次）','艾泽拉斯随机56至60(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机56至60(第一次)' WHERE `ID` = 24886 AND `LogTitle` = '经典旧世随机 56-60级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24887,'zhCN','艾泽拉斯随机60至64(第一次)' FROM `quest_template` WHERE `ID` = 24887 AND `LogTitle` IN ('经典旧世随机 60-64级 （第一次）','艾泽拉斯随机60至64(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机60至64(第一次)' WHERE `ID` = 24887 AND `LogTitle` = '经典旧世随机 60-64级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24888,'zhCN','艾泽拉斯随机65至70(第一次)' FROM `quest_template` WHERE `ID` = 24888 AND `LogTitle` IN ('经典旧世随机 65-70级 （第一次）','艾泽拉斯随机65至70(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机65至70(第一次)' WHERE `ID` = 24888 AND `LogTitle` = '经典旧世随机 65-70级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24889,'zhCN','艾泽拉斯随机5至15(第N次)' FROM `quest_template` WHERE `ID` = 24889 AND `LogTitle` IN ('经典旧世随机 5-15级 （第N次）','艾泽拉斯随机5至15(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机5至15(第N次)' WHERE `ID` = 24889 AND `LogTitle` = '经典旧世随机 5-15级 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24890,'zhCN','艾泽拉斯随机15至25(第N次)' FROM `quest_template` WHERE `ID` = 24890 AND `LogTitle` IN ('经典旧世随机 15-25级 （第N次）','艾泽拉斯随机15至25(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机15至25(第N次)' WHERE `ID` = 24890 AND `LogTitle` = '经典旧世随机 15-25级 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24891,'zhCN','艾泽拉斯随机24至34(第N次)' FROM `quest_template` WHERE `ID` = 24891 AND `LogTitle` IN ('经典旧世随机 24-34级 （第一次）','艾泽拉斯随机24至34(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机24至34(第N次)' WHERE `ID` = 24891 AND `LogTitle` = '经典旧世随机 24-34级 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24892,'zhCN','艾泽拉斯随机35至45(第N次)' FROM `quest_template` WHERE `ID` = 24892 AND `LogTitle` IN ('经典旧世随机 35-45级 （第N次）','艾泽拉斯随机35至45(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机35至45(第N次)' WHERE `ID` = 24892 AND `LogTitle` = '经典旧世随机 35-45级 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24893,'zhCN','艾泽拉斯随机46至55(第N次)' FROM `quest_template` WHERE `ID` = 24893 AND `LogTitle` IN ('经典旧世随机 46-55级 （第M次）','艾泽拉斯随机46至55(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机46至55(第N次)' WHERE `ID` = 24893 AND `LogTitle` = '经典旧世随机 46-55级 （第M次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24894,'zhCN','艾泽拉斯随机56至60(第N次)' FROM `quest_template` WHERE `ID` = 24894 AND `LogTitle` IN ('经典旧世随机 56-60 （第N次）','艾泽拉斯随机56至60(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机56至60(第N次)' WHERE `ID` = 24894 AND `LogTitle` = '经典旧世随机 56-60 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24895,'zhCN','艾泽拉斯随机60至64(第N次)' FROM `quest_template` WHERE `ID` = 24895 AND `LogTitle` IN ('经典旧世随机 60-64级 （第N次）','艾泽拉斯随机60至64(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机60至64(第N次)' WHERE `ID` = 24895 AND `LogTitle` = '经典旧世随机 60-64级 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24896,'zhCN','艾泽拉斯随机65至70(第N次)' FROM `quest_template` WHERE `ID` = 24896 AND `LogTitle` IN ('经典旧世随机 65-70级 （第N次）','艾泽拉斯随机65至70(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机65至70(第N次)' WHERE `ID` = 24896 AND `LogTitle` = '经典旧世随机 65-70级 （第N次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24922,'zhCN','艾泽拉斯随机英雄(第一次)' FROM `quest_template` WHERE `ID` = 24922 AND `LogTitle` IN ('经典旧世随机 英雄 （第一次）','艾泽拉斯随机英雄(第一次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯随机英雄(第一次)' WHERE `ID` = 24922 AND `LogTitle` = '经典旧世随机 英雄 （第一次）';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24923,'zhCN','燃烧的远征随机英雄(第N次)' FROM `quest_template` WHERE `ID` = 24923 AND `LogTitle` IN ('燃烧的远征随机英雄 (Nth)','燃烧的远征随机英雄(第N次)')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '燃烧的远征随机英雄(第N次)' WHERE `ID` = 24923 AND `LogTitle` = '燃烧的远征随机英雄 (Nth)';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 25055,'zhCN','制伏元素' FROM `quest_template` WHERE `ID` = 25055 AND `LogTitle` IN ('元素研究','制伏元素')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '制伏元素' WHERE `ID` = 25055 AND `LogTitle` = '元素研究';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 25092,'zhCN','制伏元素' FROM `quest_template` WHERE `ID` = 25092 AND `LogTitle` IN ('元素研究','制伏元素')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '制伏元素' WHERE `ID` = 25092 AND `LogTitle` = '元素研究';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 25482,'zhCN','世界事件副本 - 无头骑士' FROM `quest_template` WHERE `ID` = 25482 AND `LogTitle` IN ('地下城世界事件 - 无头骑士','世界事件副本 - 无头骑士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '世界事件副本 - 无头骑士' WHERE `ID` = 25482 AND `LogTitle` = '地下城世界事件 - 无头骑士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 25483,'zhCN','世界事件副本 - 科林·烈酒' FROM `quest_template` WHERE `ID` = 25483 AND `LogTitle` IN ('地下城世界事件 - 科林·烈酒','世界事件副本 - 科林·烈酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '世界事件副本 - 科林·烈酒' WHERE `ID` = 25483 AND `LogTitle` = '地下城世界事件 - 科林·烈酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 25484,'zhCN','世界事件副本 - 埃霍恩' FROM `quest_template` WHERE `ID` = 25484 AND `LogTitle` IN ('地下城世界事件 - 埃霍恩','世界事件副本 - 埃霍恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '世界事件副本 - 埃霍恩' WHERE `ID` = 25484 AND `LogTitle` = '地下城世界事件 - 埃霍恩';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 118,'zhCN','觅食的灰狼' FROM `creature_template` WHERE `entry` = 118 AND `Name` IN ('徘徊者','觅食的灰狼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '觅食的灰狼' WHERE `entry` = 118 AND `Name` = '徘徊者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 958,'zhCN','当恩·布赖特斯塔' FROM `creature_template` WHERE `entry` = 958 AND `Name` IN ('黎明·亮星','当恩·布赖特斯塔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '当恩·布赖特斯塔' WHERE `entry` = 958 AND `Name` = '黎明·亮星';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 1293,'zhCN','安柏·凯许' FROM `creature_template` WHERE `entry` = 1293 AND `Name` IN ('阿姆博·卡什','安柏·凯许')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '安柏·凯许' WHERE `entry` = 1293 AND `Name` = '阿姆博·卡什';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 3872,'zhCN','死亡之誓' FROM `creature_template` WHERE `entry` = 3872 AND `Name` IN ('米德温特队长','死亡之誓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '死亡之誓' WHERE `entry` = 3872 AND `Name` = '米德温特队长';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 5172,'zhCN','石南草' FROM `creature_template` WHERE `entry` = 5172 AND `Name` IN ('布瑞尔索恩','石南草')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '石南草' WHERE `entry` = 5172 AND `Name` = '布瑞尔索恩';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 5912,'zhCN','变异精灵龙' FROM `creature_template` WHERE `entry` = 5912 AND `Name` IN ('亮翼','变异精灵龙')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '变异精灵龙' WHERE `entry` = 5912 AND `Name` = '亮翼';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 6071,'zhCN','恶魔指挥官' FROM `creature_template` WHERE `entry` = 6071 AND `Name` IN ('军团犬','恶魔指挥官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '恶魔指挥官' WHERE `entry` = 6071 AND `Name` = '军团犬';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 9218,'zhCN','尖石统帅' FROM `creature_template` WHERE `entry` = 9218 AND `Name` IN ('斩首者拉兹莫格','尖石统帅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '尖石统帅' WHERE `entry` = 9218 AND `Name` = '斩首者拉兹莫格';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 11662,'zhCN','烈焰行者祭司' FROM `creature_template` WHERE `entry` = 11662 AND `Name` IN ('敏捷的科沃斯','烈焰行者祭司')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '烈焰行者祭司' WHERE `entry` = 11662 AND `Name` = '敏捷的科沃斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14695,'zhCN','黑木王' FROM `creature_template` WHERE `entry` = 14695 AND `Name` IN ('布莱克伍德公爵','黑木王')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '黑木王' WHERE `entry` = 14695 AND `Name` = '布莱克伍德公爵';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15687,'zhCN','摩洛' FROM `creature_template` WHERE `entry` = 15687 AND `Name` IN ('莫罗斯','摩洛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '摩洛' WHERE `entry` = 15687 AND `Name` = '莫罗斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 15689,'zhCN','尼德斯' FROM `creature_template` WHERE `entry` = 15689 AND `Name` IN ('虚空幽龙','尼德斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '尼德斯' WHERE `entry` = 15689 AND `Name` = '虚空幽龙';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 16461,'zhCN','妖女' FROM `creature_template` WHERE `entry` = 16461 AND `Name` IN ('狂热情人','妖女')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '妖女' WHERE `entry` = 16461 AND `Name` = '狂热情人';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17104,'zhCN','隐士·迪蓝' FROM `creature_template` WHERE `entry` = 17104 AND `Name` IN ('学者德尔兰','隐士·迪蓝')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '隐士·迪蓝' WHERE `entry` = 17104 AND `Name` = '学者德尔兰';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 17538,'zhCN','欧萝丝' FROM `creature_template` WHERE `entry` = 17538 AND `Name` IN ('沃洛斯','欧萝丝')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '欧萝丝' WHERE `entry` = 17538 AND `Name` = '沃洛斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 18677,'zhCN','地狱火稀有地狱兽人' FROM `creature_template` WHERE `entry` = 18677 AND `Name` IN ('野蛮的麦索格','地狱火稀有地狱兽人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '地狱火稀有地狱兽人' WHERE `entry` = 18677 AND `Name` = '野蛮的麦索格';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 18679,'zhCN','地狱火稀有愤怒守卫' FROM `creature_template` WHERE `entry` = 18679 AND `Name` IN ('沃拉克姆','地狱火稀有愤怒守卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '地狱火稀有愤怒守卫' WHERE `entry` = 18679 AND `Name` = '沃拉克姆';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 18685,'zhCN','欧克瑞克' FROM `creature_template` WHERE `entry` = 18685 AND `Name` IN ('奥卡雷','欧克瑞克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '欧克瑞克' WHERE `entry` = 18685 AND `Name` = '奥卡雷';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 19372,'zhCN','欧莱恩·咆酿' FROM `creature_template` WHERE `entry` = 19372 AND `Name` IN ('奥兰·枪酒','欧莱恩·咆酿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '欧莱恩·咆酿' WHERE `entry` = 19372 AND `Name` = '奥兰·枪酒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 23604,'zhCN','阿妮丝·远胛' FROM `creature_template` WHERE `entry` = 23604 AND `Name` IN ('艾格尼·法维瑟','阿妮丝·远胛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '阿妮丝·远胛' WHERE `entry` = 23604 AND `Name` = '艾格尼·法维瑟';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24711,'zhCN','泰伯·诈桶' FROM `creature_template` WHERE `entry` = 24711 AND `Name` IN ('塔波尔·斯威雷格','泰伯·诈桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '泰伯·诈桶' WHERE `entry` = 24711 AND `Name` = '塔波尔·斯威雷格';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 24934,'zhCN','被捕获的图腾' FROM `creature_template` WHERE `entry` = 24934 AND `Name` IN ('零食售卖器IV型','被捕获的图腾')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '被捕获的图腾' WHERE `entry` = 24934 AND `Name` = '零食售卖器IV型';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 25324,'zhCN','陶土议会向导' FROM `creature_template` WHERE `entry` = 25324 AND `Name` IN ('大地之环幽灵狼','陶土议会向导')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '陶土议会向导' WHERE `entry` = 25324 AND `Name` = '大地之环幽灵狼';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 26196,'zhCN','卢古恩' FROM `creature_template` WHERE `entry` = 26196 AND `Name` IN ('洛根','卢古恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '卢古恩' WHERE `entry` = 26196 AND `Name` = '洛根';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 27871,'zhCN','噬体食尸鬼' FROM `creature_template` WHERE `entry` = 27871 AND `Name` IN ('达克隆折磨者','噬体食尸鬼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '噬体食尸鬼' WHERE `entry` = 27871 AND `Name` = '达克隆折磨者';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 29123,'zhCN','畸形恶灵' FROM `creature_template` WHERE `entry` = 29123 AND `Name` IN ('天灾巨怪','畸形恶灵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '畸形恶灵' WHERE `entry` = 29123 AND `Name` = '天灾巨怪';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 29519,'zhCN','毫无价值的新兵' FROM `creature_template` WHERE `entry` = 29519 AND `Name` IN ('黑锋叛徒','毫无价值的新兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '毫无价值的新兵' WHERE `entry` = 29519 AND `Name` = '黑锋叛徒';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33379,'zhCN','艾瑞西雅·曦咏' FROM `creature_template` WHERE `entry` = 33379 AND `Name` IN ('埃蕾希·晨歌','艾瑞西雅·曦咏')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '艾瑞西雅·曦咏' WHERE `entry` = 33379 AND `Name` = '埃蕾希·晨歌';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33545,'zhCN','嘎尤' FROM `creature_template` WHERE `entry` = 33545 AND `Name` IN ('加尔祖','嘎尤')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '嘎尤' WHERE `entry` = 33545 AND `Name` = '加尔祖';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33594,'zhCN','费奇司·爆栓' FROM `creature_template` WHERE `entry` = 33594 AND `Name` IN ('菲兹克斯·布拉斯波','费奇司·爆栓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '费奇司·爆栓' WHERE `entry` = 33594 AND `Name` = '菲兹克斯·布拉斯波';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33621,'zhCN','急救' FROM `creature_template` WHERE `entry` = 33621 AND `Name` IN ('绷带图样','急救')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '急救' WHERE `entry` = 33621 AND `Name` = '绷带图样';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33655,'zhCN','山铎士' FROM `creature_template` WHERE `entry` = 33655 AND `Name` IN ('萨安度斯','山铎士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '山铎士' WHERE `entry` = 33655 AND `Name` = '萨安度斯';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33675,'zhCN','昂杜' FROM `creature_template` WHERE `entry` = 33675 AND `Name` IN ('奥努度','昂杜')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '昂杜' WHERE `entry` = 33675 AND `Name` = '奥努度';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33676,'zhCN','祖瑞' FROM `creature_template` WHERE `entry` = 33676 AND `Name` IN ('苏蕾','祖瑞')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '祖瑞' WHERE `entry` = 33676 AND `Name` = '苏蕾';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 33973,'zhCN','杰伦·锁木' FROM `creature_template` WHERE `entry` = 33973 AND `Name` IN ('耶兰·洛克伍德','杰伦·锁木')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '杰伦·锁木' WHERE `entry` = 33973 AND `Name` = '耶兰·洛克伍德';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 34191,'zhCN','垃圾' FROM `creature_template` WHERE `entry` = 34191 AND `Name` IN ('废料','垃圾')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '垃圾' WHERE `entry` = 34191 AND `Name` = '废料';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 38293,'zhCN','资浅巡官' FROM `creature_template` WHERE `entry` = 38293 AND `Name` IN ('初级探员','资浅巡官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '资浅巡官' WHERE `entry` = 38293 AND `Name` = '初级探员';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 38471,'zhCN','渗透者敏加' FROM `creature_template` WHERE `entry` = 38471 AND `Name` IN ('内线米查尔','渗透者敏加')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '渗透者敏加' WHERE `entry` = 38471 AND `Name` = '内线米查尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 38558,'zhCN','渗透者敏加' FROM `creature_template` WHERE `entry` = 38558 AND `Name` IN ('内线米查尔','渗透者敏加')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '渗透者敏加' WHERE `entry` = 38558 AND `Name` = '内线米查尔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 40101,'zhCN','奥尼尔上尉' FROM `creature_template` WHERE `entry` = 40101 AND `Name` IN ('英雄谷计数','奥尼尔上尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '奥尼尔上尉' WHERE `entry` = 40101 AND `Name` = '英雄谷计数';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 40103,'zhCN','卡特尔中尉' FROM `creature_template` WHERE `entry` = 40103 AND `Name` IN ('闪金镇计数','卡特尔中尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '卡特尔中尉' WHERE `entry` = 40103 AND `Name` = '闪金镇计数';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 40104,'zhCN','克莱特军士长' FROM `creature_template` WHERE `entry` = 40104 AND `Name` IN ('暴怒的风元素','克莱特军士长')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '克莱特军士长' WHERE `entry` = 40104 AND `Name` = '暴怒的风元素';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 137,'zhCN','暴风城奖状' FROM `quest_template` WHERE `ID` = 137 AND `LogTitle` IN ('暂无内容','暴风城奖状')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暴风城奖状' WHERE `ID` = 137 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1005,'zhCN','潜藏的危机' FROM `quest_template` WHERE `ID` = 1005 AND `LogTitle` IN ('逃出影牙城堡','潜藏的危机')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '潜藏的危机' WHERE `ID` = 1005 AND `LogTitle` = '逃出影牙城堡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1006,'zhCN','隐藏的危机' FROM `quest_template` WHERE `ID` = 1006 AND `LogTitle` IN ('逃出影牙城堡','隐藏的危机')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '隐藏的危机' WHERE `ID` = 1006 AND `LogTitle` = '逃出影牙城堡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1044,'zhCN','问题的答案' FROM `quest_template` WHERE `ID` = 1044 AND `LogTitle` IN ('回复珊蒂斯','问题的答案')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '问题的答案' WHERE `ID` = 1044 AND `LogTitle` = '回复珊蒂斯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1218,'zhCN','沼泽蛙的腿' FROM `quest_template` WHERE `ID` = 1218 AND `LogTitle` IN ('舒心草','沼泽蛙的腿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沼泽蛙的腿' WHERE `ID` = 1218 AND `LogTitle` = '舒心草';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 3064,'zhCN','海盗帽' FROM `quest_template` WHERE `ID` = 3064 AND `LogTitle` IN ('暂无内容','海盗帽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '海盗帽' WHERE `ID` = 3064 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 3241,'zhCN','鬼雾峰' FROM `quest_template` WHERE `ID` = 3241 AND `LogTitle` IN ('暂无内容','鬼雾峰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鬼雾峰' WHERE `ID` = 3241 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 3885,'zhCN','护送' FROM `quest_template` WHERE `ID` = 3885 AND `LogTitle` IN ('暂无内容','护送')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '护送' WHERE `ID` = 3885 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 3910,'zhCN','护送' FROM `quest_template` WHERE `ID` = 3910 AND `LogTitle` IN ('暂无内容','护送')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '护送' WHERE `ID` = 3910 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 4299,'zhCN','七英雄之墓' FROM `quest_template` WHERE `ID` = 4299 AND `LogTitle` IN ('暂无内容','七英雄之墓')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '七英雄之墓' WHERE `ID` = 4299 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 4503,'zhCN','希兹尔的飞行器' FROM `quest_template` WHERE `ID` = 4503 AND `LogTitle` IN ('希兹尔的的飞行器','希兹尔的飞行器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '希兹尔的飞行器' WHERE `ID` = 4503 AND `LogTitle` = '希兹尔的的飞行器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 4905,'zhCN','暂无内容' FROM `quest_template` WHERE `ID` = 4905 AND `LogTitle` IN ('<UNUSED>','暂无内容')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暂无内容' WHERE `ID` = 4905 AND `LogTitle` = '<UNUSED>';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7384,'zhCN','黑龙鳞片' FROM `quest_template` WHERE `ID` = 7384 AND `LogTitle` IN ('暂无内容','黑龙鳞片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '黑龙鳞片' WHERE `ID` = 7384 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 7521,'zhCN','逐风者桑德兰' FROM `quest_template` WHERE `ID` = 7521 AND `LogTitle` IN ('为部落效力','逐风者桑德兰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '逐风者桑德兰' WHERE `ID` = 7521 AND `LogTitle` = '为部落效力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8021,'zhCN','兑换可口可乐兑奖券' FROM `quest_template` WHERE `ID` = 8021 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','兑换可口可乐兑奖券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '兑换可口可乐兑奖券' WHERE `ID` = 8021 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8022,'zhCN','可口可乐宠物兑换券' FROM `quest_template` WHERE `ID` = 8022 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','可口可乐宠物兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐宠物兑换券' WHERE `ID` = 8022 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8023,'zhCN','可口可乐宠物兑换券' FROM `quest_template` WHERE `ID` = 8023 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','可口可乐宠物兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐宠物兑换券' WHERE `ID` = 8023 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8024,'zhCN','可口可乐宠物兑换券' FROM `quest_template` WHERE `ID` = 8024 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','可口可乐宠物兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐宠物兑换券' WHERE `ID` = 8024 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8025,'zhCN','可口可乐宠物兑换券' FROM `quest_template` WHERE `ID` = 8025 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','可口可乐宠物兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐宠物兑换券' WHERE `ID` = 8025 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8026,'zhCN','可口可乐宠物兑换券' FROM `quest_template` WHERE `ID` = 8026 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','可口可乐宠物兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐宠物兑换券' WHERE `ID` = 8026 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8237,'zhCN','占位字符' FROM `quest_template` WHERE `ID` = 8237 AND `LogTitle` IN ('REUSE','占位字符')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '占位字符' WHERE `ID` = 8237 AND `LogTitle` = 'REUSE';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8384,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8384 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8384 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8386,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8386 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8386 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8391,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8391 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8391 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8392,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8392 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8392 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8393,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8393 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8393 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8394,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8394 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8394 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8395,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8395 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8395 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8397,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8397 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8397 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8398,'zhCN','战争的动力' FROM `quest_template` WHERE `ID` = 8398 AND `LogTitle` IN ('占领阿拉希盆地','战争的动力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战争的动力' WHERE `ID` = 8398 AND `LogTitle` = '占领阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8399,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8399 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8399 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8402,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8402 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8402 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8403,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8403 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8403 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8405,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8405 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8405 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8406,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8406 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8406 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8407,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8407 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8407 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8408,'zhCN','自然屏障' FROM `quest_template` WHERE `ID` = 8408 AND `LogTitle` IN ('战歌峡谷之战','自然屏障')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然屏障' WHERE `ID` = 8408 AND `LogTitle` = '战歌峡谷之战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8437,'zhCN','征服阿拉希盆地' FROM `quest_template` WHERE `ID` = 8437 AND `LogTitle` IN ('资源竞赛','征服阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服阿拉希盆地' WHERE `ID` = 8437 AND `LogTitle` = '资源竞赛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8439,'zhCN','征服阿拉希盆地' FROM `quest_template` WHERE `ID` = 8439 AND `LogTitle` IN ('资源竞赛','征服阿拉希盆地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '征服阿拉希盆地' WHERE `ID` = 8439 AND `LogTitle` = '资源竞赛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8440,'zhCN','资源竞赛' FROM `quest_template` WHERE `ID` = 8440 AND `LogTitle` IN ('征服阿拉希盆地','资源竞赛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '资源竞赛' WHERE `ID` = 8440 AND `LogTitle` = '征服阿拉希盆地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8458,'zhCN','巡影者的头皮' FROM `quest_template` WHERE `ID` = 8458 AND `LogTitle` IN ('暂无内容','巡影者的头皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '巡影者的头皮' WHERE `ID` = 8458 AND `LogTitle` = '暂无内容';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8471,'zhCN','木喉熊怪的盟友' FROM `quest_template` WHERE `ID` = 8471 AND `LogTitle` IN ('冬泉仪祭图腾','木喉熊怪的盟友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '木喉熊怪的盟友' WHERE `ID` = 8471 AND `LogTitle` = '冬泉仪祭图腾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8534,'zhCN','灰烬公爵' FROM `quest_template` WHERE `ID` = 8534 AND `LogTitle` IN ('佐拉虫巢侦查报告','灰烬公爵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '灰烬公爵' WHERE `ID` = 8534 AND `LogTitle` = '佐拉虫巢侦查报告';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8536,'zhCN','碎石公爵' FROM `quest_template` WHERE `ID` = 8536 AND `LogTitle` IN ('土色圣殿骑士','碎石公爵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '碎石公爵' WHERE `ID` = 8536 AND `LogTitle` = '土色圣殿骑士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8737,'zhCN','碧蓝圣殿骑士' FROM `quest_template` WHERE `ID` = 8737 AND `LogTitle` IN ('灰烬公爵','碧蓝圣殿骑士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '碧蓝圣殿骑士' WHERE `ID` = 8737 AND `LogTitle` = '灰烬公爵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8739,'zhCN','亚什虫巢侦查报告' FROM `quest_template` WHERE `ID` = 8739 AND `LogTitle` IN ('灰烬公爵','亚什虫巢侦查报告')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '亚什虫巢侦查报告' WHERE `ID` = 8739 AND `LogTitle` = '灰烬公爵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8740,'zhCN','暮光掠夺者' FROM `quest_template` WHERE `ID` = 8740 AND `LogTitle` IN ('圣殿骑士','暮光掠夺者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '暮光掠夺者' WHERE `ID` = 8740 AND `LogTitle` = '圣殿骑士';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8743,'zhCN','敲响甲虫之锣!' FROM `quest_template` WHERE `ID` = 8743 AND `LogTitle` IN ('砰！','敲响甲虫之锣!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '敲响甲虫之锣!' WHERE `ID` = 8743 AND `LogTitle` = '砰！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8761,'zhCN','大塑能师' FROM `quest_template` WHERE `ID` = 8761 AND `LogTitle` IN ('虔诚的祈求者','大塑能师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大塑能师' WHERE `ID` = 8761 AND `LogTitle` = '虔诚的祈求者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 8829,'zhCN','沙漠生存包' FROM `quest_template` WHERE `ID` = 8829 AND `LogTitle` IN ('终极的伪装','沙漠生存包')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '沙漠生存包' WHERE `ID` = 8829 AND `LogTitle` = '终极的伪装';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9035,'zhCN','拦路抢劫' FROM `quest_template` WHERE `ID` = 9035 AND `LogTitle` IN ('打探匪情','拦路抢劫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '拦路抢劫' WHERE `ID` = 9035 AND `LogTitle` = '打探匪情';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9231,'zhCN','占位字符' FROM `quest_template` WHERE `ID` = 9231 AND `LogTitle` IN ('reuse','占位字符')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '占位字符' WHERE `ID` = 9231 AND `LogTitle` = 'reuse';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9273,'zhCN','可口可乐宠物兑换券' FROM `quest_template` WHERE `ID` = 9273 AND `LogTitle` IN ('Redeem iCoke Prize Voucher','可口可乐宠物兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐宠物兑换券' WHERE `ID` = 9273 AND `LogTitle` = 'Redeem iCoke Prize Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9353,'zhCN','可口可乐礼物盒兑换券' FROM `quest_template` WHERE `ID` = 9353 AND `LogTitle` IN ('Redeem iCoke Gift Box Voucher','可口可乐礼物盒兑换券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可口可乐礼物盒兑换券' WHERE `ID` = 9353 AND `LogTitle` = 'Redeem iCoke Gift Box Voucher';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9380,'zhCN','供不应求' FROM `quest_template` WHERE `ID` = 9380 AND `LogTitle` IN ('群居的猎犬','供不应求')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '供不应求' WHERE `ID` = 9380 AND `LogTitle` = '群居的猎犬';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9384,'zhCN','驾驭圣光' FROM `quest_template` WHERE `ID` = 9384 AND `LogTitle` IN ('<待完成任务>','驾驭圣光')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驾驭圣光' WHERE `ID` = 9384 AND `LogTitle` = '<待完成任务>';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9412,'zhCN','雪花喉糖' FROM `quest_template` WHERE `ID` = 9412 AND `LogTitle` IN ('<UNUSED>Crystal Flake Throat Lozenge','雪花喉糖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雪花喉糖' WHERE `ID` = 9412 AND `LogTitle` = '<UNUSED>Crystal Flake Throat Lozenge';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9458,'zhCN','感官增强药水' FROM `quest_template` WHERE `ID` = 9458 AND `LogTitle` IN ('<UNUSED>Potion of Heightened Senses','感官增强药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '感官增强药水' WHERE `ID` = 9458 AND `LogTitle` = '<UNUSED>Potion of Heightened Senses';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9460,'zhCN','结合力量' FROM `quest_template` WHERE `ID` = 9460 AND `LogTitle` IN ('窃取情报','结合力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '结合力量' WHERE `ID` = 9460 AND `LogTitle` = '窃取情报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9477,'zhCN','自然护甲药水' FROM `quest_template` WHERE `ID` = 9477 AND `LogTitle` IN ('<UNUSED>Potion of Nature''s Armor','自然护甲药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自然护甲药水' WHERE `ID` = 9477 AND `LogTitle` = '<UNUSED>Potion of Nature''s Armor';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9479,'zhCN','联盟的光荣旗帜' FROM `quest_template` WHERE `ID` = 9479 AND `LogTitle` IN ('<UNUSED>Glorious Standard of the Alliance','联盟的光荣旗帜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '联盟的光荣旗帜' WHERE `ID` = 9479 AND `LogTitle` = '<UNUSED>Glorious Standard of the Alliance';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9546,'zhCN','履行承诺' FROM `quest_template` WHERE `ID` = 9546 AND `LogTitle` IN ('预言中的英雄','履行承诺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '履行承诺' WHERE `ID` = 9546 AND `LogTitle` = '预言中的英雄';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 9611,'zhCN','秘蓝岛：aa - A - 任务标志 000' FROM `quest_template` WHERE `ID` = 9611 AND `LogTitle` IN ('Azuremyst: aa - A - Quest Flag 000','秘蓝岛：aa - A - 任务标志 000')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '秘蓝岛：aa - A - 任务标志 000' WHERE `ID` = 9611 AND `LogTitle` = 'Azuremyst: aa - A - Quest Flag 000';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10137,'zhCN','激怒战王' FROM `quest_template` WHERE `ID` = 10137 AND `LogTitle` IN ('挑衅指挥官','激怒战王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '激怒战王' WHERE `ID` = 10137 AND `LogTitle` = '挑衅指挥官';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10155,'zhCN','激怒战王' FROM `quest_template` WHERE `ID` = 10155 AND `LogTitle` IN ('挑衅指挥官','激怒战王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '激怒战王' WHERE `ID` = 10155 AND `LogTitle` = '挑衅指挥官';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10156,'zhCN','幕后策划者' FROM `quest_template` WHERE `ID` = 10156 AND `LogTitle` IN ('谁的命令？','幕后策划者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '幕后策划者' WHERE `ID` = 10156 AND `LogTitle` = '谁的命令？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10195,'zhCN','雇佣兵看到了，雇佣兵就要' FROM `quest_template` WHERE `ID` = 10195 AND `LogTitle` IN ('流行时尚','雇佣兵看到了，雇佣兵就要')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '雇佣兵看到了，雇佣兵就要' WHERE `ID` = 10195 AND `LogTitle` = '流行时尚';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10287,'zhCN','埃雷利恩的情妇' FROM `quest_template` WHERE `ID` = 10287 AND `LogTitle` IN ('“恋人”曝光','埃雷利恩的情妇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '埃雷利恩的情妇' WHERE `ID` = 10287 AND `LogTitle` = '“恋人”曝光';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10304,'zhCN','复仇者艾德' FROM `quest_template` WHERE `ID` = 10304 AND `LogTitle` IN ('守备官奥达尔','复仇者艾德')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '复仇者艾德' WHERE `ID` = 10304 AND `LogTitle` = '守备官奥达尔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 10454,'zhCN','标志-脱轨' FROM `quest_template` WHERE `ID` = 10454 AND `LogTitle` IN ('FLAG - OFF THE RAILS','标志-脱轨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '标志-脱轨' WHERE `ID` = 10454 AND `LogTitle` = 'FLAG - OFF THE RAILS';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11103,'zhCN','不再是圣人' FROM `quest_template` WHERE `ID` = 11103 AND `LogTitle` IN ('远离先知之路','不再是圣人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不再是圣人' WHERE `ID` = 11103 AND `LogTitle` = '远离先知之路';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11168,'zhCN','掺入混合物' FROM `quest_template` WHERE `ID` = 11168 AND `LogTitle` IN ('强化毒素','掺入混合物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '掺入混合物' WHERE `ID` = 11168 AND `LogTitle` = '强化毒素';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11176,'zhCN','监督运作' FROM `quest_template` WHERE `ID` = 11176 AND `LogTitle` IN ('工程的进展','监督运作')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '监督运作' WHERE `ID` = 11176 AND `LogTitle` = '工程的进展';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11190,'zhCN','一个尺寸可不是全部适用' FROM `quest_template` WHERE `ID` = 11190 AND `LogTitle` IN ('非标准炮弹','一个尺寸可不是全部适用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一个尺寸可不是全部适用' WHERE `ID` = 11190 AND `LogTitle` = '非标准炮弹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11233,'zhCN','痛下杀手' FROM `quest_template` WHERE `ID` = 11233 AND `LogTitle` IN ('致命的打击','痛下杀手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '痛下杀手' WHERE `ID` = 11233 AND `LogTitle` = '致命的打击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11251,'zhCN','生力军' FROM `quest_template` WHERE `ID` = 11251 AND `LogTitle` IN ('跑腿侦查','生力军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '生力军' WHERE `ID` = 11251 AND `LogTitle` = '跑腿侦查';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11292,'zhCN','掠夺弱者' FROM `quest_template` WHERE `ID` = 11292 AND `LogTitle` IN ('陷阱中的猎物','掠夺弱者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '掠夺弱者' WHERE `ID` = 11292 AND `LogTitle` = '陷阱中的猎物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11297,'zhCN','注意入侵者' FROM `quest_template` WHERE `ID` = 11297 AND `LogTitle` IN ('留神不速之客','注意入侵者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '注意入侵者' WHERE `ID` = 11297 AND `LogTitle` = '留神不速之客';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11300,'zhCN','审判之环中的惨败' FROM `quest_template` WHERE `ID` = 11300 AND `LogTitle` IN ('扫平竞技场','审判之环中的惨败')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '审判之环中的惨败' WHERE `ID` = 11300 AND `LogTitle` = '扫平竞技场';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11301,'zhCN','脑!脑!脑!' FROM `quest_template` WHERE `ID` = 11301 AND `LogTitle` IN ('疯狂的研究','脑!脑!脑!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '脑!脑!脑!' WHERE `ID` = 11301 AND `LogTitle` = '疯狂的研究';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11309,'zhCN','工作所需' FROM `quest_template` WHERE `ID` = 11309 AND `LogTitle` IN ('重要零件','工作所需')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '工作所需' WHERE `ID` = 11309 AND `LogTitle` = '重要零件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11329,'zhCN','我什么都愿意尝试!' FROM `quest_template` WHERE `ID` = 11329 AND `LogTitle` IN ('想尽办法！','我什么都愿意尝试!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '我什么都愿意尝试!' WHERE `ID` = 11329 AND `LogTitle` = '想尽办法！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11353,'zhCN','FLAG:去拿工作服' FROM `quest_template` WHERE `ID` = 11353 AND `LogTitle` IN ('FLAG: Got the work shirt[日常]','FLAG:去拿工作服')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = 'FLAG:去拿工作服' WHERE `ID` = 11353 AND `LogTitle` = 'FLAG: Got the work shirt[日常]';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11358,'zhCN','诱因' FROM `quest_template` WHERE `ID` = 11358 AND `LogTitle` IN ('破碎石板','诱因')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诱因' WHERE `ID` = 11358 AND `LogTitle` = '破碎石板';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11366,'zhCN','诱因' FROM `quest_template` WHERE `ID` = 11366 AND `LogTitle` IN ('破碎石板','诱因')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '诱因' WHERE `ID` = 11366 AND `LogTitle` = '破碎石板';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11402,'zhCN','Clayton的任务: Extreme!' FROM `quest_template` WHERE `ID` = 11402 AND `LogTitle` IN ('Clayton/s Quest: Extreme！！[日常]','Clayton的任务: Extreme!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = 'Clayton的任务: Extreme!' WHERE `ID` = 11402 AND `LogTitle` = 'Clayton/s Quest: Extreme！！[日常]';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11456,'zhCN','喂饱幸存者' FROM `quest_template` WHERE `ID` = 11456 AND `LogTitle` IN ('难民的食物','喂饱幸存者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '喂饱幸存者' WHERE `ID` = 11456 AND `LogTitle` = '难民的食物';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11471,'zhCN','鱼儿上勾' FROM `quest_template` WHERE `ID` = 11471 AND `LogTitle` IN ('取而代之','鱼儿上勾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鱼儿上勾' WHERE `ID` = 11471 AND `LogTitle` = '取而代之';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11473,'zhCN','叛徒潜伏' FROM `quest_template` WHERE `ID` = 11473 AND `LogTitle` IN ('有内鬼！','叛徒潜伏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '叛徒潜伏' WHERE `ID` = 11473 AND `LogTitle` = '有内鬼！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11477,'zhCN','非我族群?' FROM `quest_template` WHERE `ID` = 11477 AND `LogTitle` IN ('不自量力？','非我族群?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '非我族群?' WHERE `ID` = 11477 AND `LogTitle` = '不自量力？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11488,'zhCN','博学者殿堂' FROM `quest_template` WHERE `ID` = 11488 AND `LogTitle` IN ('魔导师平台','博学者殿堂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '博学者殿堂' WHERE `ID` = 11488 AND `LogTitle` = '魔导师平台';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11509,'zhCN','街头“信用”' FROM `quest_template` WHERE `ID` = 11509 AND `LogTitle` IN ('“银月”哈瑞','街头“信用”')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '街头“信用”' WHERE `ID` = 11509 AND `LogTitle` = '“银月”哈瑞';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11540,'zhCN','摧毁曦刃' FROM `quest_template` WHERE `ID` = 11540 AND `LogTitle` IN ('击溃晨锋部队','摧毁曦刃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '摧毁曦刃' WHERE `ID` = 11540 AND `LogTitle` = '击溃晨锋部队';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11557,'zhCN','所有战士的崇拜' FROM `quest_template` WHERE `ID` = 11557 AND `LogTitle` IN ('勇冠三军','所有战士的崇拜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '所有战士的崇拜' WHERE `ID` = 11557 AND `LogTitle` = '勇冠三军';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11563,'zhCN','戈墨尔吉珥 墨勒吉尔 吉尔戈!!!' FROM `quest_template` WHERE `ID` = 11563 AND `LogTitle` IN ('咕噜咕噜呜啦哇啦！','戈墨尔吉珥 墨勒吉尔 吉尔戈!!!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '戈墨尔吉珥 墨勒吉尔 吉尔戈!!!' WHERE `ID` = 11563 AND `LogTitle` = '咕噜咕噜呜啦哇啦！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11568,'zhCN','归于平静' FROM `quest_template` WHERE `ID` = 11568 AND `LogTitle` IN ('安息','归于平静')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '归于平静' WHERE `ID` = 11568 AND `LogTitle` = '安息';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11574,'zhCN','千钧一发' FROM `quest_template` WHERE `ID` = 11574 AND `LogTitle` IN ('危在旦夕','千钧一发')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '千钧一发' WHERE `ID` = 11574 AND `LogTitle` = '危在旦夕';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11575,'zhCN','关键时刻' FROM `quest_template` WHERE `ID` = 11575 AND `LogTitle` IN ('千钧一发','关键时刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '关键时刻' WHERE `ID` = 11575 AND `LogTitle` = '千钧一发';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11590,'zhCN','绑架' FROM `quest_template` WHERE `ID` = 11590 AND `LogTitle` IN ('调查','绑架')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '绑架' WHERE `ID` = 11590 AND `LogTitle` = '调查';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11601,'zhCN','寻人' FROM `quest_template` WHERE `ID` = 11601 AND `LogTitle` IN ('柳暗花明','寻人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寻人' WHERE `ID` = 11601 AND `LogTitle` = '柳暗花明';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11609,'zhCN','捡起碎片' FROM `quest_template` WHERE `ID` = 11609 AND `LogTitle` IN ('寻找古器','捡起碎片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '捡起碎片' WHERE `ID` = 11609 AND `LogTitle` = '寻找古器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11624,'zhCN','天空知道' FROM `quest_template` WHERE `ID` = 11624 AND `LogTitle` IN ('睿智的气元素','天空知道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '天空知道' WHERE `ID` = 11624 AND `LogTitle` = '睿智的气元素';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11638,'zhCN','交回我的残骸' FROM `quest_template` WHERE `ID` = 11638 AND `LogTitle` IN ('落叶归根','交回我的残骸')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '交回我的残骸' WHERE `ID` = 11638 AND `LogTitle` = '落叶归根';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11640,'zhCN','真言' FROM `quest_template` WHERE `ID` = 11640 AND `LogTitle` IN ('力量之语','真言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '真言' WHERE `ID` = 11640 AND `LogTitle` = '力量之语';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11646,'zhCN','北风调查' FROM `quest_template` WHERE `ID` = 11646 AND `LogTitle` IN ('苔原上的审讯','北风调查')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '北风调查' WHERE `ID` = 11646 AND `LogTitle` = '苔原上的审讯';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11651,'zhCN','非常感谢……' FROM `quest_template` WHERE `ID` = 11651 AND `LogTitle` IN ('坦克准备就绪！','非常感谢……')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '非常感谢……' WHERE `ID` = 11651 AND `LogTitle` = '坦克准备就绪！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11656,'zhCN','焚火示众' FROM `quest_template` WHERE `ID` = 11656 AND `LogTitle` IN ('烧毁船只','焚火示众')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '焚火示众' WHERE `ID` = 11656 AND `LogTitle` = '烧毁船只';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11674,'zhCN','贤者高台不见了' FROM `quest_template` WHERE `ID` = 11674 AND `LogTitle` IN ('先知赫米萨','贤者高台不见了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '贤者高台不见了' WHERE `ID` = 11674 AND `LogTitle` = '先知赫米萨';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11682,'zhCN','与龙交谈' FROM `quest_template` WHERE `ID` = 11682 AND `LogTitle` IN ('苏雷斯塔兹','与龙交谈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '与龙交谈' WHERE `ID` = 11682 AND `LogTitle` = '苏雷斯塔兹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11689,'zhCN','带着噩耗回来' FROM `quest_template` WHERE `ID` = 11689 AND `LogTitle` IN ('报告坏消息','带着噩耗回来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '带着噩耗回来' WHERE `ID` = 11689 AND `LogTitle` = '报告坏消息';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11707,'zhCN','苦恼的请求' FROM `quest_template` WHERE `ID` = 11707 AND `LogTitle` IN ('迫在眉睫','苦恼的请求')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '苦恼的请求' WHERE `ID` = 11707 AND `LogTitle` = '迫在眉睫';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11714,'zhCN','歼灭害虫' FROM `quest_template` WHERE `ID` = 11714 AND `LogTitle` IN ('清除北地狗头人','歼灭害虫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '歼灭害虫' WHERE `ID` = 11714 AND `LogTitle` = '清除北地狗头人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11715,'zhCN','供给工程的燃料' FROM `quest_template` WHERE `ID` = 11715 AND `LogTitle` IN ('石油资源','供给工程的燃料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '供给工程的燃料' WHERE `ID` = 11715 AND `LogTitle` = '石油资源';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11797,'zhCN','围攻' FROM `quest_template` WHERE `ID` = 11797 AND `LogTitle` IN ('虫临城下','围攻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '围攻' WHERE `ID` = 11797 AND `LogTitle` = '虫临城下';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11798,'zhCN','齿轮大师' FROM `quest_template` WHERE `ID` = 11798 AND `LogTitle` IN ('机甲专家麦卡佐德','齿轮大师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '齿轮大师' WHERE `ID` = 11798 AND `LogTitle` = '机甲专家麦卡佐德';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11864,'zhCN','任务声明' FROM `quest_template` WHERE `ID` = 11864 AND `LogTitle` IN ('决战奈辛瓦里','任务声明')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '任务声明' WHERE `ID` = 11864 AND `LogTitle` = '决战奈辛瓦里';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11868,'zhCN','挑选者来了' FROM `quest_template` WHERE `ID` = 11868 AND `LogTitle` IN ('驯鹿杀手之死','挑选者来了')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '挑选者来了' WHERE `ID` = 11868 AND `LogTitle` = '驯鹿杀手之死';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11871,'zhCN','在我们的看守下，想都别想' FROM `quest_template` WHERE `ID` = 11871 AND `LogTitle` IN ('不可容忍','在我们的看守下，想都别想')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '在我们的看守下，想都别想' WHERE `ID` = 11871 AND `LogTitle` = '不可容忍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11873,'zhCN','传递消息给嘶轴' FROM `quest_template` WHERE `ID` = 11873 AND `LogTitle` IN ('通知菲兹兰克','传递消息给嘶轴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '传递消息给嘶轴' WHERE `ID` = 11873 AND `LogTitle` = '通知菲兹兰克';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11874,'zhCN','上层甲板促销 - 火箭坐骑' FROM `quest_template` WHERE `ID` = 11874 AND `LogTitle` IN ('Upper Deck Promo - Rocket Mount','上层甲板促销 - 火箭坐骑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '上层甲板促销 - 火箭坐骑' WHERE `ID` = 11874 AND `LogTitle` = 'Upper Deck Promo - Rocket Mount';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11875,'zhCN','取得优势' FROM `quest_template` WHERE `ID` = 11875 AND `LogTitle` IN ('占据上风','取得优势')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '取得优势' WHERE `ID` = 11875 AND `LogTitle` = '占据上风';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11881,'zhCN','带回来!' FROM `quest_template` WHERE `ID` = 11881 AND `LogTitle` IN ('运货行动！','带回来!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '带回来!' WHERE `ID` = 11881 AND `LogTitle` = '运货行动！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11898,'zhCN','突破' FROM `quest_template` WHERE `ID` = 11898 AND `LogTitle` IN ('过关斩将','突破')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '突破' WHERE `ID` = 11898 AND `LogTitle` = '过关斩将';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11908,'zhCN','相关用具' FROM `quest_template` WHERE `ID` = 11908 AND `LogTitle` IN ('参考资料','相关用具')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '相关用具' WHERE `ID` = 11908 AND `LogTitle` = '参考资料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11913,'zhCN','不要冒险' FROM `quest_template` WHERE `ID` = 11913 AND `LogTitle` IN ('万无一失','不要冒险')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不要冒险' WHERE `ID` = 11913 AND `LogTitle` = '万无一失';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11941,'zhCN','谜题…' FROM `quest_template` WHERE `ID` = 11941 AND `LogTitle` IN ('奇怪……','谜题…')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '谜题…' WHERE `ID` = 11941 AND `LogTitle` = '奇怪……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11942,'zhCN','真言' FROM `quest_template` WHERE `ID` = 11942 AND `LogTitle` IN ('通行之语','真言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '真言' WHERE `ID` = 11942 AND `LogTitle` = '通行之语';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11982,'zhCN','降下毁灭' FROM `quest_template` WHERE `ID` = 11982 AND `LogTitle` IN ('巨石横飞','降下毁灭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '降下毁灭' WHERE `ID` = 11982 AND `LogTitle` = '巨石横飞';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11984,'zhCN','把笼子装满' FROM `quest_template` WHERE `ID` = 11984 AND `LogTitle` IN ('抓巨魔','把笼子装满')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '把笼子装满' WHERE `ID` = 11984 AND `LogTitle` = '抓巨魔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11985,'zhCN','进入缺口' FROM `quest_template` WHERE `ID` = 11985 AND `LogTitle` IN ('攻破防线','进入缺口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进入缺口' WHERE `ID` = 11985 AND `LogTitle` = '攻破防线';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 11997,'zhCN','重复利用' FROM `quest_template` WHERE `ID` = 11997 AND `LogTitle` IN ('再次向格里安·斯托曼报到','重复利用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重复利用' WHERE `ID` = 11997 AND `LogTitle` = '再次向格里安·斯托曼报到';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12001,'zhCN','zzOLD狩猎塔罗牌:次级野兽' FROM `quest_template` WHERE `ID` = 12001 AND `LogTitle` IN ('zzOLDHunting Tarot: Lesser Beasts[日常]','zzOLD狩猎塔罗牌:次级野兽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = 'zzOLD狩猎塔罗牌:次级野兽' WHERE `ID` = 12001 AND `LogTitle` = 'zzOLDHunting Tarot: Lesser Beasts[日常]';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12014,'zhCN','稳若泰山?' FROM `quest_template` WHERE `ID` = 12014 AND `LogTitle` IN ('坚如盘石？','稳若泰山?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '稳若泰山?' WHERE `ID` = 12014 AND `LogTitle` = '坚如盘石？';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12022,'zhCN','干了再砸!' FROM `quest_template` WHERE `ID` = 12022 AND `LogTitle` IN ('扔酒杯！','干了再砸!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '干了再砸!' WHERE `ID` = 12022 AND `LogTitle` = '扔酒杯！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12035,'zhCN','改写技术' FROM `quest_template` WHERE `ID` = 12035 AND `LogTitle` IN ('重新装配','改写技术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '改写技术' WHERE `ID` = 12035 AND `LogTitle` = '重新装配';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12042,'zhCN','先祖之心' FROM `quest_template` WHERE `ID` = 12042 AND `LogTitle` IN ('古树精华宝石','先祖之心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '先祖之心' WHERE `ID` = 12042 AND `LogTitle` = '古树精华宝石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12044,'zhCN','进货' FROM `quest_template` WHERE `ID` = 12044 AND `LogTitle` IN ('囤积矿石','进货')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '进货' WHERE `ID` = 12044 AND `LogTitle` = '囤积矿石';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12051,'zhCN','偷一些羽毛' FROM `quest_template` WHERE `ID` = 12051 AND `LogTitle` IN ('消灭鹰身人','偷一些羽毛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '偷一些羽毛' WHERE `ID` = 12051 AND `LogTitle` = '消灭鹰身人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12052,'zhCN','有够啰唆!' FROM `quest_template` WHERE `ID` = 12052 AND `LogTitle` IN ('该死的鹰身人！','有够啰唆!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有够啰唆!' WHERE `ID` = 12052 AND `LogTitle` = '该死的鹰身人！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12057,'zhCN','镶肉骨书' FROM `quest_template` WHERE `ID` = 12057 AND `LogTitle` IN ('血之魔典','镶肉骨书')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '镶肉骨书' WHERE `ID` = 12057 AND `LogTitle` = '血之魔典';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12070,'zhCN','重整部队' FROM `quest_template` WHERE `ID` = 12070 AND `LogTitle` IN ('鼓舞士气','重整部队')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重整部队' WHERE `ID` = 12070 AND `LogTitle` = '鼓舞士气';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12075,'zhCN','精挑细选' FROM `quest_template` WHERE `ID` = 12075 AND `LogTitle` IN ('采集样本','精挑细选')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '精挑细选' WHERE `ID` = 12075 AND `LogTitle` = '采集样本';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12077,'zhCN','一天两次外敷' FROM `quest_template` WHERE `ID` = 12077 AND `LogTitle` IN ('主动示好','一天两次外敷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一天两次外敷' WHERE `ID` = 12077 AND `LogTitle` = '主动示好';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12123,'zhCN','警告龙后' FROM `quest_template` WHERE `ID` = 12123 AND `LogTitle` IN ('通知女王','警告龙后')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '警告龙后' WHERE `ID` = 12123 AND `LogTitle` = '通知女王';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12124,'zhCN','警告龙后' FROM `quest_template` WHERE `ID` = 12124 AND `LogTitle` IN ('通知女王','警告龙后')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '警告龙后' WHERE `ID` = 12124 AND `LogTitle` = '通知女王';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12125,'zhCN','为血魄效力' FROM `quest_template` WHERE `ID` = 12125 AND `LogTitle` IN ('邪能之约','为血魄效力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '为血魄效力' WHERE `ID` = 12125 AND `LogTitle` = '邪能之约';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12130,'zhCN','可以盗用的时候为什么要动手制造?' FROM `quest_template` WHERE `ID` = 12130 AND `LogTitle` IN ('抢夺零件','可以盗用的时候为什么要动手制造?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '可以盗用的时候为什么要动手制造?' WHERE `ID` = 12130 AND `LogTitle` = '抢夺零件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12148,'zhCN','一族之长' FROM `quest_template` WHERE `ID` = 12148 AND `LogTitle` IN ('集结的信号','一族之长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一族之长' WHERE `ID` = 12148 AND `LogTitle` = '集结的信号';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12154,'zhCN','熄灯号' FROM `quest_template` WHERE `ID` = 12154 AND `LogTitle` IN ('停电','熄灯号')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '熄灯号' WHERE `ID` = 12154 AND `LogTitle` = '停电';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12176,'zhCN','穷则变变则通' FROM `quest_template` WHERE `ID` = 12176 AND `LogTitle` IN ('替换品','穷则变变则通')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '穷则变变则通' WHERE `ID` = 12176 AND `LogTitle` = '替换品';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12177,'zhCN','越描越灰' FROM `quest_template` WHERE `ID` = 12177 AND `LogTitle` IN ('休尼克的掩饰','越描越灰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '越描越灰' WHERE `ID` = 12177 AND `LogTitle` = '休尼克的掩饰';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12184,'zhCN','留下倩影' FROM `quest_template` WHERE `ID` = 12184 AND `LogTitle` IN ('拍摄照片','留下倩影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '留下倩影' WHERE `ID` = 12184 AND `LogTitle` = '拍摄照片';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12191,'zhCN','干了再砸!' FROM `quest_template` WHERE `ID` = 12191 AND `LogTitle` IN ('扔酒杯！','干了再砸!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '干了再砸!' WHERE `ID` = 12191 AND `LogTitle` = '扔酒杯！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12196,'zhCN','从头开始' FROM `quest_template` WHERE `ID` = 12196 AND `LogTitle` IN ('收集零件','从头开始')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从头开始' WHERE `ID` = 12196 AND `LogTitle` = '收集零件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12202,'zhCN','留下倩影' FROM `quest_template` WHERE `ID` = 12202 AND `LogTitle` IN ('活灵活现','留下倩影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '留下倩影' WHERE `ID` = 12202 AND `LogTitle` = '活灵活现';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12206,'zhCN','荒疫告别式' FROM `quest_template` WHERE `ID` = 12206 AND `LogTitle` IN ('测试药剂','荒疫告别式')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '荒疫告别式' WHERE `ID` = 12206 AND `LogTitle` = '测试药剂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12214,'zhCN','新鲜的马匹' FROM `quest_template` WHERE `ID` = 12214 AND `LogTitle` IN ('补充坐骑','新鲜的马匹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '新鲜的马匹' WHERE `ID` = 12214 AND `LogTitle` = '补充坐骑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12216,'zhCN','从后面上!' FROM `quest_template` WHERE `ID` = 12216 AND `LogTitle` IN ('猎熊！','从后面上!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '从后面上!' WHERE `ID` = 12216 AND `LogTitle` = '猎熊！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12223,'zhCN','削弱敌军' FROM `quest_template` WHERE `ID` = 12223 AND `LogTitle` IN ('先发制人','削弱敌军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '削弱敌军' WHERE `ID` = 12223 AND `LogTitle` = '先发制人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12226,'zhCN','一路畅通到底' FROM `quest_template` WHERE `ID` = 12226 AND `LogTitle` IN ('种子穿肠过……','一路畅通到底')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一路畅通到底' WHERE `ID` = 12226 AND `LogTitle` = '种子穿肠过……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12234,'zhCN','不可不知' FROM `quest_template` WHERE `ID` = 12234 AND `LogTitle` IN ('日常计划','不可不知')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不可不知' WHERE `ID` = 12234 AND `LogTitle` = '日常计划';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12237,'zhCN','温特加德防卫者的航行' FROM `quest_template` WHERE `ID` = 12237 AND `LogTitle` IN ('拯救暮冬城平民','温特加德防卫者的航行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '温特加德防卫者的航行' WHERE `ID` = 12237 AND `LogTitle` = '拯救暮冬城平民';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12245,'zhCN','格杀俘虏' FROM `quest_template` WHERE `ID` = 12245 AND `LogTitle` IN ('毫不留情','格杀俘虏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '格杀俘虏' WHERE `ID` = 12245 AND `LogTitle` = '毫不留情';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12262,'zhCN','求救无门' FROM `quest_template` WHERE `ID` = 12262 AND `LogTitle` IN ('驱逐天灾','求救无门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '求救无门' WHERE `ID` = 12262 AND `LogTitle` = '驱逐天灾';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12273,'zhCN','辱骂' FROM `quest_template` WHERE `ID` = 12273 AND `LogTitle` IN ('谴责','辱骂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '辱骂' WHERE `ID` = 12273 AND `LogTitle` = '谴责';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12274,'zhCN','失宠' FROM `quest_template` WHERE `ID` = 12274 AND `LogTitle` IN ('狼狈不堪','失宠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '失宠' WHERE `ID` = 12274 AND `LogTitle` = '狼狈不堪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12285,'zhCN','以牙还牙' FROM `quest_template` WHERE `ID` = 12285 AND `LogTitle` IN ('先发制人','以牙还牙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以牙还牙' WHERE `ID` = 12285 AND `LogTitle` = '先发制人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12289,'zhCN','落井下石' FROM `quest_template` WHERE `ID` = 12289 AND `LogTitle` IN ('乘胜追击','落井下石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '落井下石' WHERE `ID` = 12289 AND `LogTitle` = '乘胜追击';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12303,'zhCN','提供军资金' FROM `quest_template` WHERE `ID` = 12303 AND `LogTitle` IN ('战争的开销','提供军资金')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '提供军资金' WHERE `ID` = 12303 AND `LogTitle` = '战争的开销';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12316,'zhCN','死守海湾!' FROM `quest_template` WHERE `ID` = 12316 AND `LogTitle` IN ('夺取港口！','死守海湾!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死守海湾!' WHERE `ID` = 12316 AND `LogTitle` = '夺取港口！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12317,'zhCN','死守海湾' FROM `quest_template` WHERE `ID` = 12317 AND `LogTitle` IN ('港口中的联盟','死守海湾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死守海湾' WHERE `ID` = 12317 AND `LogTitle` = '港口中的联盟';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12320,'zhCN','了解死者的语言' FROM `quest_template` WHERE `ID` = 12320 AND `LogTitle` IN ('破译魔典','了解死者的语言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '了解死者的语言' WHERE `ID` = 12320 AND `LogTitle` = '破译魔典';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12321,'zhCN','谆谆善诱' FROM `quest_template` WHERE `ID` = 12321 AND `LogTitle` IN ('正义的审判','谆谆善诱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '谆谆善诱' WHERE `ID` = 12321 AND `LogTitle` = '正义的审判';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12422,'zhCN','战术性赦免' FROM `quest_template` WHERE `ID` = 12422 AND `LogTitle` IN ('顺藤摸瓜','战术性赦免')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '战术性赦免' WHERE `ID` = 12422 AND `LogTitle` = '顺藤摸瓜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12452,'zhCN','zzOLD晶红龙殿的命运' FROM `quest_template` WHERE `ID` = 12452 AND `LogTitle` IN ('zzOLD The Fate of the Ruby Dragonshrine','zzOLD晶红龙殿的命运')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = 'zzOLD晶红龙殿的命运' WHERE `ID` = 12452 AND `LogTitle` = 'zzOLD The Fate of the Ruby Dragonshrine';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12459,'zhCN','水能载舟亦能覆舟' FROM `quest_template` WHERE `ID` = 12459 AND `LogTitle` IN ('创造与毁灭的力量','水能载舟亦能覆舟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '水能载舟亦能覆舟' WHERE `ID` = 12459 AND `LogTitle` = '创造与毁灭的力量';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12508,'zhCN','完成任务' FROM `quest_template` WHERE `ID` = 12508 AND `LogTitle` IN ('扫清巨魔','完成任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '完成任务' WHERE `ID` = 12508 AND `LogTitle` = '扫清巨魔';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12525,'zhCN','让他再也笑不出来' FROM `quest_template` WHERE `ID` = 12525 AND `LogTitle` IN ('工头斯温迪格林','让他再也笑不出来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '让他再也笑不出来' WHERE `ID` = 12525 AND `LogTitle` = '工头斯温迪格林';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12530,'zhCN','折磨软拳' FROM `quest_template` WHERE `ID` = 12530 AND `LogTitle` IN ('狩猎硬皮猩猩','折磨软拳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '折磨软拳' WHERE `ID` = 12530 AND `LogTitle` = '狩猎硬皮猩猩';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12532,'zhCN','离巢!' FROM `quest_template` WHERE `ID` = 12532 AND `LogTitle` IN ('鸡飞狼跳！','离巢!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '离巢!' WHERE `ID` = 12532 AND `LogTitle` = '鸡飞狼跳！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12537,'zhCN','祸不单行' FROM `quest_template` WHERE `ID` = 12537 AND `LogTitle` IN ('闪电确实两次打中同一个地方！','祸不单行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '祸不单行' WHERE `ID` = 12537 AND `LogTitle` = '闪电确实两次打中同一个地方！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12546,'zhCN','开辟' FROM `quest_template` WHERE `ID` = 12546 AND `LogTitle` IN ('力挽狂澜','开辟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '开辟' WHERE `ID` = 12546 AND `LogTitle` = '力挽狂澜';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12548,'zhCN','伊提米迪安' FROM `quest_template` WHERE `ID` = 12548 AND `LogTitle` IN ('源生石像','伊提米迪安')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '伊提米迪安' WHERE `ID` = 12548 AND `LogTitle` = '源生石像';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12555,'zhCN','盘根错节' FROM `quest_template` WHERE `ID` = 12555 AND `LogTitle` IN ('缠绕投网器','盘根错节')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '盘根错节' WHERE `ID` = 12555 AND `LogTitle` = '缠绕投网器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12599,'zhCN','物质享受' FROM `quest_template` WHERE `ID` = 12599 AND `LogTitle` IN ('温暖的篝火','物质享受')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '物质享受' WHERE `ID` = 12599 AND `LogTitle` = '温暖的篝火';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12604,'zhCN','恭喜!' FROM `quest_template` WHERE `ID` = 12604 AND `LogTitle` IN ('祝贺你！','恭喜!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '恭喜!' WHERE `ID` = 12604 AND `LogTitle` = '祝贺你！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12614,'zhCN','产后忧郁' FROM `quest_template` WHERE `ID` = 12614 AND `LogTitle` IN ('母龙之怒','产后忧郁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '产后忧郁' WHERE `ID` = 12614 AND `LogTitle` = '母龙之怒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12624,'zhCN','它可能在任何地方!' FROM `quest_template` WHERE `ID` = 12624 AND `LogTitle` IN ('不知所踪！','它可能在任何地方!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '它可能在任何地方!' WHERE `ID` = 12624 AND `LogTitle` = '不知所踪！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12637,'zhCN','擦身而过' FROM `quest_template` WHERE `ID` = 12637 AND `LogTitle` IN ('幸免于难','擦身而过')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '擦身而过' WHERE `ID` = 12637 AND `LogTitle` = '幸免于难';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12638,'zhCN','千钧一发' FROM `quest_template` WHERE `ID` = 12638 AND `LogTitle` IN ('侥幸逃脱','千钧一发')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '千钧一发' WHERE `ID` = 12638 AND `LogTitle` = '侥幸逃脱';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12643,'zhCN','银内衬' FROM `quest_template` WHERE `ID` = 12643 AND `LogTitle` IN ('一线希望','银内衬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '银内衬' WHERE `ID` = 12643 AND `LogTitle` = '一线希望';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12644,'zhCN','静置' FROM `quest_template` WHERE `ID` = 12644 AND `LogTitle` IN ('酒香犹存','静置')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '静置' WHERE `ID` = 12644 AND `LogTitle` = '酒香犹存';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12645,'zhCN','试喝' FROM `quest_template` WHERE `ID` = 12645 AND `LogTitle` IN ('品酒','试喝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '试喝' WHERE `ID` = 12645 AND `LogTitle` = '品酒';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12672,'zhCN','准备舞台' FROM `quest_template` WHERE `ID` = 12672 AND `LogTitle` IN ('创造条件','准备舞台')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '准备舞台' WHERE `ID` = 12672 AND `LogTitle` = '创造条件';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12673,'zhCN','滚下山坡' FROM `quest_template` WHERE `ID` = 12673 AND `LogTitle` IN ('官大一级压死人','滚下山坡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '滚下山坡' WHERE `ID` = 12673 AND `LogTitle` = '官大一级压死人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12681,'zhCN','试剂专员' FROM `quest_template` WHERE `ID` = 12681 AND `LogTitle` IN ('猎取材料','试剂专员')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '试剂专员' WHERE `ID` = 12681 AND `LogTitle` = '猎取材料';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12683,'zhCN','十万火急' FROM `quest_template` WHERE `ID` = 12683 AND `LogTitle` IN ('燃烧的唾液','十万火急')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '十万火急' WHERE `ID` = 12683 AND `LogTitle` = '燃烧的唾液';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12685,'zhCN','自作自受' FROM `quest_template` WHERE `ID` = 12685 AND `LogTitle` IN ('种瓜得瓜种豆得豆','自作自受')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '自作自受' WHERE `ID` = 12685 AND `LogTitle` = '种瓜得瓜种豆得豆';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12700,'zhCN','趁势攻击' FROM `quest_template` WHERE `ID` = 12700 AND `LogTitle` IN ('伺机待发','趁势攻击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '趁势攻击' WHERE `ID` = 12700 AND `LogTitle` = '伺机待发';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12720,'zhCN','如何影响敌人，获得朋友' FROM `quest_template` WHERE `ID` = 12720 AND `LogTitle` IN ('说服者','如何影响敌人，获得朋友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '如何影响敌人，获得朋友' WHERE `ID` = 12720 AND `LogTitle` = '说服者';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12751,'zhCN','算是光荣返乡' FROM `quest_template` WHERE `ID` = 12751 AND `LogTitle` IN ('欢迎回家','算是光荣返乡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '算是光荣返乡' WHERE `ID` = 12751 AND `LogTitle` = '欢迎回家';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12819,'zhCN','危机四伏' FROM `quest_template` WHERE `ID` = 12819 AND `LogTitle` IN ('雷区里的工具','危机四伏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '危机四伏' WHERE `ID` = 12819 AND `LogTitle` = '雷区里的工具';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12820,'zhCN','精巧的手法' FROM `quest_template` WHERE `ID` = 12820 AND `LogTitle` IN ('亲密接触','精巧的手法')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '精巧的手法' WHERE `ID` = 12820 AND `LogTitle` = '亲密接触';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12826,'zhCN','轻微不稳定' FROM `quest_template` WHERE `ID` = 12826 AND `LogTitle` IN ('新型地雷','轻微不稳定')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '轻微不稳定' WHERE `ID` = 12826 AND `LogTitle` = '新型地雷';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12828,'zhCN','丰沛的灵感' FROM `quest_template` WHERE `ID` = 12828 AND `LogTitle` IN ('突发奇想','丰沛的灵感')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '丰沛的灵感' WHERE `ID` = 12828 AND `LogTitle` = '突发奇想';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12829,'zhCN','上前线' FROM `quest_template` WHERE `ID` = 12829 AND `LogTitle` IN ('进入矿洞','上前线')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '上前线' WHERE `ID` = 12829 AND `LogTitle` = '进入矿洞';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12836,'zhCN','表达谢意' FROM `quest_template` WHERE `ID` = 12836 AND `LogTitle` IN ('感激之情','表达谢意')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '表达谢意' WHERE `ID` = 12836 AND `LogTitle` = '感激之情';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12840,'zhCN','绝对机密' FROM `quest_template` WHERE `ID` = 12840 AND `LogTitle` IN ('心腹的情报','绝对机密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '绝对机密' WHERE `ID` = 12840 AND `LogTitle` = '心腹的情报';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12852,'zhCN','揭露上将' FROM `quest_template` WHERE `ID` = 12852 AND `LogTitle` IN ('元帅的下落','揭露上将')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '揭露上将' WHERE `ID` = 12852 AND `LogTitle` = '元帅的下落';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12860,'zhCN','资料探勘' FROM `quest_template` WHERE `ID` = 12860 AND `LogTitle` IN ('采集数据','资料探勘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '资料探勘' WHERE `ID` = 12860 AND `LogTitle` = '采集数据';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12886,'zhCN','德拉坎舍试炼' FROM `quest_template` WHERE `ID` = 12886 AND `LogTitle` IN ('驭龙赛','德拉坎舍试炼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '德拉坎舍试炼' WHERE `ID` = 12886 AND `LogTitle` = '驭龙赛';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12888,'zhCN','废料E号' FROM `quest_template` WHERE `ID` = 12888 AND `LogTitle` IN ('E型检修员','废料E号')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '废料E号' WHERE `ID` = 12888 AND `LogTitle` = 'E型检修员';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12909,'zhCN','鼻子知道' FROM `quest_template` WHERE `ID` = 12909 AND `LogTitle` IN ('敏锐的嗅觉','鼻子知道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '鼻子知道' WHERE `ID` = 12909 AND `LogTitle` = '敏锐的嗅觉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12925,'zhCN','畸形' FROM `quest_template` WHERE `ID` = 12925 AND `LogTitle` IN ('维持传统','畸形')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '畸形' WHERE `ID` = 12925 AND `LogTitle` = '维持传统';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12927,'zhCN','挖掘资料' FROM `quest_template` WHERE `ID` = 12927 AND `LogTitle` IN ('采集数据','挖掘资料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '挖掘资料' WHERE `ID` = 12927 AND `LogTitle` = '采集数据';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 12991,'zhCN','打击他们的弱点' FROM `quest_template` WHERE `ID` = 12991 AND `LogTitle` IN ('正中要害','打击他们的弱点')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '打击他们的弱点' WHERE `ID` = 12991 AND `LogTitle` = '正中要害';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13041,'zhCN','使命必达' FROM `quest_template` WHERE `ID` = 13041 AND `LogTitle` IN ('完成订单','使命必达')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '使命必达' WHERE `ID` = 13041 AND `LogTitle` = '完成订单';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13043,'zhCN','聚沙成塔' FROM `quest_template` WHERE `ID` = 13043 AND `LogTitle` IN ('一加一大于二','聚沙成塔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '聚沙成塔' WHERE `ID` = 13043 AND `LogTitle` = '一加一大于二';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13051,'zhCN','非法入境' FROM `quest_template` WHERE `ID` = 13051 AND `LogTitle` IN ('侵犯领土','非法入境')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '非法入境' WHERE `ID` = 13051 AND `LogTitle` = '侵犯领土';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13063,'zhCN','野人献曝' FROM `quest_template` WHERE `ID` = 13063 AND `LogTitle` IN ('证明价值','野人献曝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '野人献曝' WHERE `ID` = 13063 AND `LogTitle` = '证明价值';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13064,'zhCN','兄弟阋墙' FROM `quest_template` WHERE `ID` = 13064 AND `LogTitle` IN ('骨肉相残','兄弟阋墙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '兄弟阋墙' WHERE `ID` = 13064 AND `LogTitle` = '骨肉相残';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13093,'zhCN','解读骸骨' FROM `quest_template` WHERE `ID` = 13093 AND `LogTitle` IN ('占命卜运','解读骸骨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '解读骸骨' WHERE `ID` = 13093 AND `LogTitle` = '占命卜运';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13143,'zhCN','生力军' FROM `quest_template` WHERE `ID` = 13143 AND `LogTitle` IN ('新兵','生力军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '生力军' WHERE `ID` = 13143 AND `LogTitle` = '新兵';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13146,'zhCN','慷慨大放送' FROM `quest_template` WHERE `ID` = 13146 AND `LogTitle` IN ('深信不疑','慷慨大放送')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '慷慨大放送' WHERE `ID` = 13146 AND `LogTitle` = '深信不疑';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13147,'zhCN','速配达人' FROM `quest_template` WHERE `ID` = 13147 AND `LogTitle` IN ('煽风点火','速配达人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '速配达人' WHERE `ID` = 13147 AND `LogTitle` = '煽风点火';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13152,'zhCN','探访博士' FROM `quest_template` WHERE `ID` = 13152 AND `LogTitle` IN ('看医生','探访博士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '探访博士' WHERE `ID` = 13152 AND `LogTitle` = '看医生';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13159,'zhCN','牵制' FROM `quest_template` WHERE `ID` = 13159 AND `LogTitle` IN ('堵截','牵制')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '牵制' WHERE `ID` = 13159 AND `LogTitle` = '堵截';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13160,'zhCN','惨不忍睹' FROM `quest_template` WHERE `ID` = 13160 AND `LogTitle` IN ('壮观的景象','惨不忍睹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '惨不忍睹' WHERE `ID` = 13160 AND `LogTitle` = '壮观的景象';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13170,'zhCN','弱者才需要荣耀' FROM `quest_template` WHERE `ID` = 13170 AND `LogTitle` IN ('不择手段','弱者才需要荣耀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '弱者才需要荣耀' WHERE `ID` = 13170 AND `LogTitle` = '不择手段';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13174,'zhCN','骚动之中' FROM `quest_template` WHERE `ID` = 13174 AND `LogTitle` IN ('一片狼藉','骚动之中')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '骚动之中' WHERE `ID` = 13174 AND `LogTitle` = '一片狼藉';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13177,'zhCN','以其人之道，还治其人之身' FROM `quest_template` WHERE `ID` = 13177 AND `LogTitle` IN ('绝不留情','以其人之道，还治其人之身')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以其人之道，还治其人之身' WHERE `ID` = 13177 AND `LogTitle` = '绝不留情';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13178,'zhCN','赶尽杀绝!' FROM `quest_template` WHERE `ID` = 13178 AND `LogTitle` IN ('全都干掉！','赶尽杀绝!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赶尽杀绝!' WHERE `ID` = 13178 AND `LogTitle` = '全都干掉！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13179,'zhCN','以其人之道，还治其人之身' FROM `quest_template` WHERE `ID` = 13179 AND `LogTitle` IN ('绝不留情','以其人之道，还治其人之身')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '以其人之道，还治其人之身' WHERE `ID` = 13179 AND `LogTitle` = '绝不留情';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13180,'zhCN','赶尽杀绝!' FROM `quest_template` WHERE `ID` = 13180 AND `LogTitle` IN ('全都干掉！','赶尽杀绝!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '赶尽杀绝!' WHERE `ID` = 13180 AND `LogTitle` = '全都干掉！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13185,'zhCN','突破重围' FROM `quest_template` WHERE `ID` = 13185 AND `LogTitle` IN ('阻止攻城','突破重围')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '突破重围' WHERE `ID` = 13185 AND `LogTitle` = '阻止攻城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13186,'zhCN','突破重围' FROM `quest_template` WHERE `ID` = 13186 AND `LogTitle` IN ('阻止攻城','突破重围')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '突破重围' WHERE `ID` = 13186 AND `LogTitle` = '阻止攻城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13202,'zhCN','大祸临头' FROM `quest_template` WHERE `ID` = 13202 AND `LogTitle` IN ('攻打城墙','大祸临头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大祸临头' WHERE `ID` = 13202 AND `LogTitle` = '攻打城墙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13206,'zhCN','撤除武装' FROM `quest_template` WHERE `ID` = 13206 AND `LogTitle` IN ('削减军备','撤除武装')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '撤除武装' WHERE `ID` = 13206 AND `LogTitle` = '削减军备';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13237,'zhCN','刺探' FROM `quest_template` WHERE `ID` = 13237 AND `LogTitle` IN ('知己知彼','刺探')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '刺探' WHERE `ID` = 13237 AND `LogTitle` = '知己知彼';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13239,'zhCN','烈不烈' FROM `quest_template` WHERE `ID` = 13239 AND `LogTitle` IN ('爆炸油','烈不烈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '烈不烈' WHERE `ID` = 13239 AND `LogTitle` = '爆炸油';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13259,'zhCN','先声夺人' FROM `quest_template` WHERE `ID` = 13259 AND `LogTitle` IN ('确立优势','先声夺人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '先声夺人' WHERE `ID` = 13259 AND `LogTitle` = '确立优势';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13260,'zhCN','引荐' FROM `quest_template` WHERE `ID` = 13260 AND `LogTitle` IN ('知根知底','引荐')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '引荐' WHERE `ID` = 13260 AND `LogTitle` = '知根知底';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13261,'zhCN','烈不烈' FROM `quest_template` WHERE `ID` = 13261 AND `LogTitle` IN ('爆炸油','烈不烈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '烈不烈' WHERE `ID` = 13261 AND `LogTitle` = '爆炸油';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13262,'zhCN','炸翻它!' FROM `quest_template` WHERE `ID` = 13262 AND `LogTitle` IN ('引爆！','炸翻它!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '炸翻它!' WHERE `ID` = 13262 AND `LogTitle` = '引爆！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13263,'zhCN','一触即发' FROM `quest_template` WHERE `ID` = 13263 AND `LogTitle` IN ('引线太短','一触即发')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一触即发' WHERE `ID` = 13263 AND `LogTitle` = '引线太短';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13275,'zhCN','快躲起来' FROM `quest_template` WHERE `ID` = 13275 AND `LogTitle` IN ('藏匿行踪','快躲起来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '快躲起来' WHERE `ID` = 13275 AND `LogTitle` = '藏匿行踪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13276,'zhCN','有够讨厌!' FROM `quest_template` WHERE `ID` = 13276 AND `LogTitle` IN ('你的憎恶伙伴','有够讨厌!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有够讨厌!' WHERE `ID` = 13276 AND `LogTitle` = '你的憎恶伙伴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13289,'zhCN','有够讨厌!' FROM `quest_template` WHERE `ID` = 13289 AND `LogTitle` IN ('你的憎恶伙伴','有够讨厌!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '有够讨厌!' WHERE `ID` = 13289 AND `LogTitle` = '你的憎恶伙伴';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13290,'zhCN','照过来!' FROM `quest_template` WHERE `ID` = 13290 AND `LogTitle` IN ('请留意一下……','照过来!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '照过来!' WHERE `ID` = 13290 AND `LogTitle` = '请留意一下……';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13292,'zhCN','溶剂就是好计' FROM `quest_template` WHERE `ID` = 13292 AND `LogTitle` IN ('偷来的解决方案','溶剂就是好计')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '溶剂就是好计' WHERE `ID` = 13292 AND `LogTitle` = '偷来的解决方案';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13305,'zhCN','别太认真' FROM `quest_template` WHERE `ID` = 13305 AND `LogTitle` IN ('竭尽全力','别太认真')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别太认真' WHERE `ID` = 13305 AND `LogTitle` = '竭尽全力';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13308,'zhCN','千里传音' FROM `quest_template` WHERE `ID` = 13308 AND `LogTitle` IN ('思维诡计','千里传音')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '千里传音' WHERE `ID` = 13308 AND `LogTitle` = '思维诡计';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13318,'zhCN','举手之劳' FROM `quest_template` WHERE `ID` = 13318 AND `LogTitle` IN ('从天而“降”','举手之劳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '举手之劳' WHERE `ID` = 13318 AND `LogTitle` = '从天而“降”';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13323,'zhCN','举手之劳' FROM `quest_template` WHERE `ID` = 13323 AND `LogTitle` IN ('从天而“降”','举手之劳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '举手之劳' WHERE `ID` = 13323 AND `LogTitle` = '从天而“降”';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13342,'zhCN','不只是虫子' FROM `quest_template` WHERE `ID` = 13342 AND `LogTitle` IN ('活动窃听器','不只是虫子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不只是虫子' WHERE `ID` = 13342 AND `LogTitle` = '活动窃听器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13344,'zhCN','不只是虫子' FROM `quest_template` WHERE `ID` = 13344 AND `LogTitle` IN ('活动窃听器','不只是虫子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不只是虫子' WHERE `ID` = 13344 AND `LogTitle` = '活动窃听器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13346,'zhCN','别让邪恶伺机喘息' FROM `quest_template` WHERE `ID` = 13346 AND `LogTitle` IN ('片刻不得安宁','别让邪恶伺机喘息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别让邪恶伺机喘息' WHERE `ID` = 13346 AND `LogTitle` = '片刻不得安宁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13348,'zhCN','毫无意义' FROM `quest_template` WHERE `ID` = 13348 AND `LogTitle` IN ('徒劳','毫无意义')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '毫无意义' WHERE `ID` = 13348 AND `LogTitle` = '徒劳';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13350,'zhCN','别让邪恶伺机喘息' FROM `quest_template` WHERE `ID` = 13350 AND `LogTitle` IN ('片刻不得安宁','别让邪恶伺机喘息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别让邪恶伺机喘息' WHERE `ID` = 13350 AND `LogTitle` = '片刻不得安宁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13352,'zhCN','举手之劳' FROM `quest_template` WHERE `ID` = 13352 AND `LogTitle` IN ('从天而“降”','举手之劳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '举手之劳' WHERE `ID` = 13352 AND `LogTitle` = '从天而“降”';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13353,'zhCN','举手之劳' FROM `quest_template` WHERE `ID` = 13353 AND `LogTitle` IN ('从天而“降”','举手之劳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '举手之劳' WHERE `ID` = 13353 AND `LogTitle` = '从天而“降”';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13358,'zhCN','不只是虫子' FROM `quest_template` WHERE `ID` = 13358 AND `LogTitle` IN ('活动窃听器','不只是虫子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不只是虫子' WHERE `ID` = 13358 AND `LogTitle` = '活动窃听器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13365,'zhCN','不只是虫子' FROM `quest_template` WHERE `ID` = 13365 AND `LogTitle` IN ('活动窃听器','不只是虫子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '不只是虫子' WHERE `ID` = 13365 AND `LogTitle` = '活动窃听器';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13367,'zhCN','别让邪恶伺机喘息' FROM `quest_template` WHERE `ID` = 13367 AND `LogTitle` IN ('片刻不得安宁','别让邪恶伺机喘息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别让邪恶伺机喘息' WHERE `ID` = 13367 AND `LogTitle` = '片刻不得安宁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13368,'zhCN','别让邪恶伺机喘息' FROM `quest_template` WHERE `ID` = 13368 AND `LogTitle` IN ('片刻不得安宁','别让邪恶伺机喘息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '别让邪恶伺机喘息' WHERE `ID` = 13368 AND `LogTitle` = '片刻不得安宁';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13369,'zhCN','事与愿违' FROM `quest_template` WHERE `ID` = 13369 AND `LogTitle` IN ('造化弄人','事与愿违')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '事与愿违' WHERE `ID` = 13369 AND `LogTitle` = '造化弄人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13374,'zhCN','大反击!' FROM `quest_template` WHERE `ID` = 13374 AND `LogTitle` IN ('炸翻天！','大反击!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '大反击!' WHERE `ID` = 13374 AND `LogTitle` = '炸翻天！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13380,'zhCN','率领攻击' FROM `quest_template` WHERE `ID` = 13380 AND `LogTitle` IN ('委以重任','率领攻击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '率领攻击' WHERE `ID` = 13380 AND `LogTitle` = '委以重任';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13396,'zhCN','毫无意义' FROM `quest_template` WHERE `ID` = 13396 AND `LogTitle` IN ('徒劳','毫无意义')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '毫无意义' WHERE `ID` = 13396 AND `LogTitle` = '徒劳';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13836,'zhCN','胃袋大肚鱼' FROM `quest_template` WHERE `ID` = 13836 AND `LogTitle` IN ('胳膊丢了！','胃袋大肚鱼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '胃袋大肚鱼' WHERE `ID` = 13836 AND `LogTitle` = '胳膊丢了！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13889,'zhCN','嗷嗷待哺' FROM `quest_template` WHERE `ID` = 13889 AND `LogTitle` IN ('饥饿的小龙','嗷嗷待哺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '嗷嗷待哺' WHERE `ID` = 13889 AND `LogTitle` = '饥饿的小龙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13906,'zhCN','一暝大一吋' FROM `quest_template` WHERE `ID` = 13906 AND `LogTitle` IN ('飞速成长','一暝大一吋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '一暝大一吋' WHERE `ID` = 13906 AND `LogTitle` = '飞速成长';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 13908,'zhCN','整装待发' FROM `quest_template` WHERE `ID` = 13908 AND `LogTitle` IN ('好龙配好鞍','整装待发')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '整装待发' WHERE `ID` = 13908 AND `LogTitle` = '好龙配好鞍';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14022,'zhCN','旅人丰年祭' FROM `quest_template` WHERE `ID` = 14022 AND `LogTitle` IN ('感恩节','旅人丰年祭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '旅人丰年祭' WHERE `ID` = 14022 AND `LogTitle` = '感恩节';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14036,'zhCN','旅人丰年祭' FROM `quest_template` WHERE `ID` = 14036 AND `LogTitle` IN ('感恩节','旅人丰年祭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '旅人丰年祭' WHERE `ID` = 14036 AND `LogTitle` = '感恩节';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14100,'zhCN','陶土议会圣物' FROM `quest_template` WHERE `ID` = 14100 AND `LogTitle` IN ('大地之环的遗迹','陶土议会圣物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '陶土议会圣物' WHERE `ID` = 14100 AND `LogTitle` = '大地之环的遗迹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14111,'zhCN','陶土议会圣物' FROM `quest_template` WHERE `ID` = 14111 AND `LogTitle` IN ('大地之环的遗迹','陶土议会圣物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '陶土议会圣物' WHERE `ID` = 14111 AND `LogTitle` = '大地之环的遗迹';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 14488,'zhCN','服务到家' FROM `quest_template` WHERE `ID` = 14488 AND `LogTitle` IN ('递送传票','服务到家')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '服务到家' WHERE `ID` = 14488 AND `LogTitle` = '递送传票';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 17014,'zhCN','清理荒野' FROM `quest_template` WHERE `ID` = 17014 AND `LogTitle` IN ('杀戮之地','清理荒野')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '清理荒野' WHERE `ID` = 17014 AND `LogTitle` = '杀戮之地';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 17844,'zhCN','死亡熔炉大扫荡' FROM `quest_template` WHERE `ID` = 17844 AND `LogTitle` IN ('三场巅峰狩猎','死亡熔炉大扫荡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '死亡熔炉大扫荡' WHERE `ID` = 17844 AND `LogTitle` = '三场巅峰狩猎';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 18017,'zhCN','铲除魔爪' FROM `quest_template` WHERE `ID` = 18017 AND `LogTitle` IN ('清剿死木部族','铲除魔爪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '铲除魔爪' WHERE `ID` = 18017 AND `LogTitle` = '清剿死木部族';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24536,'zhCN','事有蹊跷' FROM `quest_template` WHERE `ID` = 24536 AND `LogTitle` IN ('恶臭的东西','事有蹊跷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '事有蹊跷' WHERE `ID` = 24536 AND `LogTitle` = '恶臭的东西';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24636,'zhCN','甜食总动员' FROM `quest_template` WHERE `ID` = 24636 AND `LogTitle` IN ('糖果闪电战','甜食总动员')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '甜食总动员' WHERE `ID` = 24636 AND `LogTitle` = '糖果闪电战';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24655,'zhCN','事有蹊跷' FROM `quest_template` WHERE `ID` = 24655 AND `LogTitle` IN ('恶臭的东西','事有蹊跷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '事有蹊跷' WHERE `ID` = 24655 AND `LogTitle` = '恶臭的东西';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24792,'zhCN','里应外合' FROM `quest_template` WHERE `ID` = 24792 AND `LogTitle` IN ('打入内部','里应外合')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '里应外合' WHERE `ID` = 24792 AND `LogTitle` = '打入内部';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24804,'zhCN','香水疑云' FROM `quest_template` WHERE `ID` = 24804 AND `LogTitle` IN ('不正常的气味','香水疑云')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '香水疑云' WHERE `ID` = 24804 AND `LogTitle` = '不正常的气味';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24849,'zhCN','重要线索' FROM `quest_template` WHERE `ID` = 24849 AND `LogTitle` IN ('热力跟踪','重要线索')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重要线索' WHERE `ID` = 24849 AND `LogTitle` = '热力跟踪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24851,'zhCN','重要线索' FROM `quest_template` WHERE `ID` = 24851 AND `LogTitle` IN ('热力跟踪','重要线索')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '重要线索' WHERE `ID` = 24851 AND `LogTitle` = '热力跟踪';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24869,'zhCN','改邪归正' FROM `quest_template` WHERE `ID` = 24869 AND `LogTitle` IN ('思想净化','改邪归正')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '改邪归正' WHERE `ID` = 24869 AND `LogTitle` = '思想净化';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24870,'zhCN','攻占壁垒' FROM `quest_template` WHERE `ID` = 24870 AND `LogTitle` IN ('保卫城墙','攻占壁垒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '攻占壁垒' WHERE `ID` = 24870 AND `LogTitle` = '保卫城墙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24871,'zhCN','攻占壁垒' FROM `quest_template` WHERE `ID` = 24871 AND `LogTitle` IN ('保卫城墙','攻占壁垒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '攻占壁垒' WHERE `ID` = 24871 AND `LogTitle` = '保卫城墙';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24873,'zhCN','残渣有约' FROM `quest_template` WHERE `ID` = 24873 AND `LogTitle` IN ('药剂融合','残渣有约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '残渣有约' WHERE `ID` = 24873 AND `LogTitle` = '药剂融合';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 24912,'zhCN','强化仪式' FROM `quest_template` WHERE `ID` = 24912 AND `LogTitle` IN ('斧成','强化仪式')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '强化仪式' WHERE `ID` = 24912 AND `LogTitle` = '斧成';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 175146,'zhCN','寒冬之路' FROM `quest_template` WHERE `ID` = 175146 AND `LogTitle` IN ('博雷奥斯堡','寒冬之路')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '寒冬之路' WHERE `ID` = 175146 AND `LogTitle` = '博雷奥斯堡';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 254011,'zhCN','闪闪发光！' FROM `quest_template` WHERE `ID` = 254011 AND `LogTitle` IN ('亮晶晶！','闪闪发光！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '闪闪发光！' WHERE `ID` = 254011 AND `LogTitle` = '亮晶晶！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 255020,'zhCN','合适的人选' FROM `quest_template` WHERE `ID` = 255020 AND `LogTitle` IN ('得力之手','合适的人选')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '合适的人选' WHERE `ID` = 255020 AND `LogTitle` = '得力之手';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 255078,'zhCN','随音乐起舞' FROM `quest_template` WHERE `ID` = 255078 AND `LogTitle` IN ('凭感觉演奏','随音乐起舞')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '随音乐起舞' WHERE `ID` = 255078 AND `LogTitle` = '凭感觉演奏';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660018,'zhCN','陨落者们' FROM `quest_template` WHERE `ID` = 1660018 AND `LogTitle` IN ('那些倒下的人','陨落者们')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '陨落者们' WHERE `ID` = 1660018 AND `LogTitle` = '那些倒下的人';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660051,'zhCN','质变融合体' FROM `quest_template` WHERE `ID` = 1660051 AND `LogTitle` IN ('不止是部件的总和','质变融合体')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '质变融合体' WHERE `ID` = 1660051 AND `LogTitle` = '不止是部件的总和';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660054,'zhCN','驻足片刻' FROM `quest_template` WHERE `ID` = 1660054 AND `LogTitle` IN ('稍作停留','驻足片刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驻足片刻' WHERE `ID` = 1660054 AND `LogTitle` = '稍作停留';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660060,'zhCN','驻足片刻' FROM `quest_template` WHERE `ID` = 1660060 AND `LogTitle` IN ('稍作停留','驻足片刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驻足片刻' WHERE `ID` = 1660060 AND `LogTitle` = '稍作停留';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660065,'zhCN','驻足片刻' FROM `quest_template` WHERE `ID` = 1660065 AND `LogTitle` IN ('稍作停留','驻足片刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驻足片刻' WHERE `ID` = 1660065 AND `LogTitle` = '稍作停留';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660070,'zhCN','驻足片刻' FROM `quest_template` WHERE `ID` = 1660070 AND `LogTitle` IN ('稍作停留','驻足片刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驻足片刻' WHERE `ID` = 1660070 AND `LogTitle` = '稍作停留';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660075,'zhCN','驻足片刻' FROM `quest_template` WHERE `ID` = 1660075 AND `LogTitle` IN ('稍作停留','驻足片刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驻足片刻' WHERE `ID` = 1660075 AND `LogTitle` = '稍作停留';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 1660080,'zhCN','驻足片刻' FROM `quest_template` WHERE `ID` = 1660080 AND `LogTitle` IN ('稍作停留','驻足片刻')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '驻足片刻' WHERE `ID` = 1660080 AND `LogTitle` = '稍作停留';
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
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 10404,'zhCN','脓肿恐兽' FROM `creature_template` WHERE `entry` = 10404 AND `Name` IN ('毒脓恐魔','脓肿恐兽')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '脓肿恐兽' WHERE `entry` = 10404 AND `Name` = '毒脓恐魔';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 14532,'zhCN','拉扎什毒血蝙蝠' FROM `creature_template` WHERE `entry` = 14532 AND `Name` IN ('拉扎什毒血蜘蛛','拉扎什毒血蝙蝠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '拉扎什毒血蝙蝠' WHERE `entry` = 14532 AND `Name` = '拉扎什毒血蜘蛛';
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) SELECT 34481,'zhCN','兴奋的地精灵魂' FROM `creature_template` WHERE `entry` = 34481 AND `Name` IN ('欢快的侏儒灵魂','兴奋的地精灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
UPDATE `creature_template` SET `Name` = '兴奋的地精灵魂' WHERE `entry` = 34481 AND `Name` = '欢快的侏儒灵魂';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`) SELECT 175183,'zhCN','督军的核心圈' FROM `quest_template` WHERE `ID` = 175183 AND `LogTitle` IN ('领主的亲信','督军的核心圈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
UPDATE `quest_template` SET `LogTitle` = '督军的核心圈' WHERE `ID` = 175183 AND `LogTitle` = '领主的亲信';
COMMIT;
