-- ============================================================================
-- B2 NPC 名 + 任务标题：ItemTranslator 权威词库校正（base + locale 同源双写）
-- 批号：B2 / 2026-12-12；范围：creature_template.name / creature_template_locale.Name(zhCN)
--                              quest_template.LogTitle / quest_template_locale.Title(zhCN)
-- 来源：Name-zhCN.lua(ID->中文 12,285)、QuestData_CN.lua(ID->标题)，并与 Name-enUS/NPC_Name_Map、QuestData_EN/Quest_Name_Map 交叉校验
-- 守卫：base 与 locale 均以 base 当前旧值为条件；locale 已有行：creature 350/368、quest 24/724
-- 数量：creature 368 条 + quest 724 条 = 1092 条
-- 回滚：docs/coa/zhcn-cleanup/B2-rollback.sql.txt；时效：仅在对应正向批之后、后续译名批之前有效
-- ============================================================================

-- ---- NPC 名（creature_template.name + creature_template_locale.Name）368 条 ----
START TRANSACTION;

DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 66,'zhCN','萨瑞恩·博丁' FROM `creature_template` WHERE `entry` = 66 AND `name` IN ('萨林·布登','萨瑞恩·博丁')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 103,'zhCN','加瑞克·帕德弗特' FROM `creature_template` WHERE `entry` = 103 AND `name` IN ('加里克·帕德福特','加瑞克·帕德弗特')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 822,'zhCN','森林熊幼崽' FROM `creature_template` WHERE `entry` = 822 AND `name` IN ('年幼的森林熊','森林熊幼崽')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 1428,'zhCN','雷玛·施涅德' FROM `creature_template` WHERE `entry` = 1428 AND `name` IN ('雷玛·斯涅德','雷玛·施涅德')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 2275,'zhCN','暴怒的斯坦利' FROM `creature_template` WHERE `entry` = 2275 AND `name` IN ('暴怒的斯坦雷','暴怒的斯坦利')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 2381,'zhCN','米莎·杨斯' FROM `creature_template` WHERE `entry` = 2381 AND `name` IN ('米沙·杨斯','米莎·杨斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 2487,'zhCN','舰队指挥官卡拉·海角' FROM `creature_template` WHERE `entry` = 2487 AND `name` IN ('舰队指挥官海角','舰队指挥官卡拉·海角')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 3229,'zhCN','“尖叫者”酋长' FROM `creature_template` WHERE `entry` = 3229 AND `name` IN ('尖叫者索恩曼图','“尖叫者”酋长')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 4100,'zhCN','尖啸的鹰身人' FROM `creature_template` WHERE `entry` = 4100 AND `name` IN ('尖啸鹰身人','尖啸的鹰身人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 4101,'zhCN','尖啸的游荡者' FROM `creature_template` WHERE `entry` = 4101 AND `name` IN ('尖啸游荡者','尖啸的游荡者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 5683,'zhCN','科马·韦拉德' FROM `creature_template` WHERE `entry` = 5683 AND `name` IN ('科玛·韦拉德','科马·韦拉德')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 5936,'zhCN','虎鲸' FROM `creature_template` WHERE `entry` = 5936 AND `name` IN ('逆戟鲸','虎鲸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 6907,'zhCN','艾瑞克' FROM `creature_template` WHERE `entry` = 6907 AND `name` IN ('埃瑞克','艾瑞克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 7206,'zhCN','古石守护者' FROM `creature_template` WHERE `entry` = 7206 AND `name` IN ('古代的石头看守者','古石守护者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 8389,'zhCN','地平线轻帆号工程师' FROM `creature_template` WHERE `entry` = 8389 AND `name` IN ('地平线轻帆号技师','地平线轻帆号工程师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 8479,'zhCN','卡拉然·温布雷' FROM `creature_template` WHERE `entry` = 8479 AND `name` IN ('威拉罗克·温布雷','卡拉然·温布雷')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 9217,'zhCN','尖石首席法师' FROM `creature_template` WHERE `entry` = 9217 AND `name` IN ('魔术师维兹马格','尖石首席法师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 9219,'zhCN','尖石屠夫' FROM `creature_template` WHERE `entry` = 9219 AND `name` IN ('屠夫乔普戈格','尖石屠夫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 10263,'zhCN','燃烧地狱守卫' FROM `creature_template` WHERE `entry` = 10263 AND `name` IN ('燃烧者克索特霍特','燃烧地狱守卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 10400,'zhCN','图萨丁亡灵法师' FROM `creature_template` WHERE `entry` = 10400 AND `name` IN ('图萨丁死灵法师','图萨丁亡灵法师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 10404,'zhCN','脓肿恐兽' FROM `creature_template` WHERE `entry` = 10404 AND `name` IN ('毒脓恐魔','脓肿恐兽')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 10477,'zhCN','通灵学院亡灵法师' FROM `creature_template` WHERE `entry` = 10477 AND `name` IN ('通灵学院死灵法师','通灵学院亡灵法师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 11072,'zhCN','基塔·费温德' FROM `creature_template` WHERE `entry` = 11072 AND `name` IN ('基塔·火风','基塔·费温德')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 11497,'zhCN','拉札' FROM `creature_template` WHERE `entry` = 11497 AND `name` IN ('拉扎尔','拉札')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 12121,'zhCN','德拉卡' FROM `creature_template` WHERE `entry` = 12121 AND `name` IN ('德拉坎','德拉卡')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 13598,'zhCN','雷矛爆破专家' FROM `creature_template` WHERE `entry` = 13598 AND `name` IN ('联盟爆破专家','雷矛爆破专家')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 14028,'zhCN','召唤者杰斯托' FROM `creature_template` WHERE `entry` = 14028 AND `name` IN ('触发 杰兹托','召唤者杰斯托')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 14029,'zhCN','召唤者艾克曼' FROM `creature_template` WHERE `entry` = 14029 AND `name` IN ('触发 伊奇曼','召唤者艾克曼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 14031,'zhCN','召唤者维波里' FROM `creature_template` WHERE `entry` = 14031 AND `name` IN ('触发 维波尔','召唤者维波里')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 14532,'zhCN','拉扎什毒血蝙蝠' FROM `creature_template` WHERE `entry` = 14532 AND `name` IN ('拉扎什毒血蜘蛛','拉扎什毒血蝙蝠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 14721,'zhCN','艾法希比元帅' FROM `creature_template` WHERE `entry` = 14721 AND `name` IN ('斯托布里奇元帅','艾法希比元帅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 14732,'zhCN','PvP CTF 标记*' FROM `creature_template` WHERE `entry` = 14732 AND `name` IN ('PvP 夺旗计数标记','PvP CTF 标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15001,'zhCN','PvP A-Mid 标记*' FROM `creature_template` WHERE `entry` = 15001 AND `name` IN ('PvP A 中场计数标记','PvP A-Mid 标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15002,'zhCN','PvP Mid 标记*' FROM `creature_template` WHERE `entry` = 15002 AND `name` IN ('PvP 中场计数标记','PvP Mid 标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15003,'zhCN','PvP H-Mid 标记*' FROM `creature_template` WHERE `entry` = 15003 AND `name` IN ('PvP H 中场计数标记','PvP H-Mid 标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15004,'zhCN','PvP ALT-S 标记*' FROM `creature_template` WHERE `entry` = 15004 AND `name` IN ('PvP ALT-S 计数标记','PvP ALT-S 标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15005,'zhCN','PvP ALT-N 标记*' FROM `creature_template` WHERE `entry` = 15005 AND `name` IN ('PvP ALT-N 计数标记','PvP ALT-N 标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15221,'zhCN','弗兰卡隐形触发器*' FROM `creature_template` WHERE `entry` = 15221 AND `name` IN ('弗兰卡尔隐形触发','弗兰卡隐形触发器*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15222,'zhCN','鲁特加尔隐形触发器*' FROM `creature_template` WHERE `entry` = 15222 AND `name` IN ('鲁特加隐形触发','鲁特加尔隐形触发器*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15415,'zhCN','南海镇臭气弹清洁者' FROM `creature_template` WHERE `entry` = 15415 AND `name` IN ('南海镇臭弹计数器','南海镇臭气弹清洁者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15690,'zhCN','莫克札王子' FROM `creature_template` WHERE `entry` = 15690 AND `name` IN ('玛克扎尔王子','莫克札王子')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15868,'zhCN','大领主李奥瑞克·冯·泽尔迪格' FROM `creature_template` WHERE `entry` = 15868 AND `name` IN ('李奥瑞克·冯·泽尔迪格公爵','大领主李奥瑞克·冯·泽尔迪格')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15893,'zhCN','春节烟火标记*' FROM `creature_template` WHERE `entry` = 15893 AND `name` IN ('春节烟花计数标记','春节烟火标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15894,'zhCN','春节烟花标记*' FROM `creature_template` WHERE `entry` = 15894 AND `name` IN ('月华簇计数标记','春节烟花标记*')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 15954,'zhCN','瘟疫使者诺斯' FROM `creature_template` WHERE `entry` = 15954 AND `name` IN ('药剂师诺斯','瘟疫使者诺斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16025,'zhCN','缝合呕吐者' FROM `creature_template` WHERE `entry` = 16025 AND `name` IN ('缝合巨人','缝合呕吐者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16034,'zhCN','瘟疫兽' FROM `creature_template` WHERE `entry` = 16034 AND `name` IN ('天灾兽','瘟疫兽')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16067,'zhCN','骸骨战马' FROM `creature_template` WHERE `entry` = 16067 AND `name` IN ('死亡战马','骸骨战马')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16089,'zhCN','『测试龙』奥玛' FROM `creature_template` WHERE `entry` = 16089 AND `name` IN ('测试龙奥马尔','『测试龙』奥玛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16117,'zhCN','瘟疫野猪' FROM `creature_template` WHERE `entry` = 16117 AND `name` IN ('天灾野猪','瘟疫野猪')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16154,'zhCN','复活的死亡骑士' FROM `creature_template` WHERE `entry` = 16154 AND `name` IN ('复活的侍从','复活的死亡骑士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16166,'zhCN','瑟尔伦击杀荣誉' FROM `creature_template` WHERE `entry` = 16166 AND `name` IN ('塞尔德伦击杀计数','瑟尔伦击杀荣誉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16243,'zhCN','瘟疫软泥怪' FROM `creature_template` WHERE `entry` = 16243 AND `name` IN ('天灾软泥怪','瘟疫软泥怪')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16254,'zhCN','战场元帅钱柏' FROM `creature_template` WHERE `entry` = 16254 AND `name` IN ('查博斯元帅','战场元帅钱柏')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16299,'zhCN','骸骨震击者' FROM `creature_template` WHERE `entry` = 16299 AND `name` IN ('骷髅突击队员','骸骨震击者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16355,'zhCN','小型瘟疫蝠' FROM `creature_template` WHERE `entry` = 16355 AND `name` IN ('小型天灾蝠','小型瘟疫蝠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16379,'zhCN','诅咒神教亡魂' FROM `creature_template` WHERE `entry` = 16379 AND `name` IN ('诅咒者之魂','诅咒神教亡魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16380,'zhCN','骸骨巫师' FROM `creature_template` WHERE `entry` = 16380 AND `name` IN ('骨巫','骸骨巫师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16383,'zhCN','火焰震荡者' FROM `creature_template` WHERE `entry` = 16383 AND `name` IN ('烈焰震击者','火焰震荡者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16422,'zhCN','骸骨士兵' FROM `creature_template` WHERE `entry` = 16422 AND `name` IN ('骷髅士兵','骸骨士兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16423,'zhCN','鬼灵幻象' FROM `creature_template` WHERE `entry` = 16423 AND `name` IN ('鬼灵幻影','鬼灵幻象')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16438,'zhCN','骸骨装甲兵' FROM `creature_template` WHERE `entry` = 16438 AND `name` IN ('骷髅步兵','骸骨装甲兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16534,'zhCN','注射过的奈斯特灌木林枭兽' FROM `creature_template` WHERE `entry` = 16534 AND `name` IN ('感染的木巢枭兽','注射过的奈斯特灌木林枭兽')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 16570,'zhCN','疯狂的水之灵' FROM `creature_template` WHERE `entry` = 16570 AND `name` IN ('狂乱的水之魂','疯狂的水之灵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 17521,'zhCN','大野狼' FROM `creature_template` WHERE `entry` = 17521 AND `name` IN ('大灰狼','大野狼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 17654,'zhCN','已标记的黑沙斥候' FROM `creature_template` WHERE `entry` = 17654 AND `name` IN ('被标记的黑沙斥候','已标记的黑沙斥候')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 17678,'zhCN','赛罗娜斯' FROM `creature_template` WHERE `entry` = 17678 AND `name` IN ('希隆娜丝','赛罗娜斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18154,'zhCN','斯利斯' FROM `creature_template` WHERE `entry` = 18154 AND `name` IN ('萨斯里斯','斯利斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18241,'zhCN','硬壳' FROM `creature_template` WHERE `entry` = 18241 AND `name` IN ('硬壳蟹','硬壳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18319,'zhCN','迷失的占卜者' FROM `creature_template` WHERE `entry` = 18319 AND `name` IN ('迷时的占卜者','迷失的占卜者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18320,'zhCN','迷失的暗影法师' FROM `creature_template` WHERE `entry` = 18320 AND `name` IN ('迷时的暗影法师','迷失的暗影法师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18327,'zhCN','迷失的控制者' FROM `creature_template` WHERE `entry` = 18327 AND `name` IN ('迷时的控制者','迷失的控制者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18494,'zhCN','迪罗姆' FROM `creature_template` WHERE `entry` = 18494 AND `name` IN ('迪鲁姆','迪罗姆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18496,'zhCN','杜葛尔' FROM `creature_template` WHERE `entry` = 18496 AND `name` IN ('杜加尔','杜葛尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18686,'zhCN','末日预言者裘瑞姆' FROM `creature_template` WHERE `entry` = 18686 AND `name` IN ('灾难预言者尤瑞姆','末日预言者裘瑞姆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18838,'zhCN','黑夜领主玛法斯' FROM `creature_template` WHERE `entry` = 18838 AND `name` IN ('夜魔之王玛尔法斯','黑夜领主玛法斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18927,'zhCN','多话的人类' FROM `creature_template` WHERE `entry` = 18927 AND `name` IN ('人类平民','多话的人类')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18963,'zhCN','雌性风翼猎鹰' FROM `creature_template` WHERE `entry` = 18963 AND `name` IN ('雌性狩猎风鹏','雌性风翼猎鹰')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 18996,'zhCN','风翼猎鹰' FROM `creature_template` WHERE `entry` = 18996 AND `name` IN ('雄性狩猎风鹏','风翼猎鹰')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 19169,'zhCN','多话的血精灵' FROM `creature_template` WHERE `entry` = 19169 AND `name` IN ('血精灵平民','多话的血精灵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 19265,'zhCN','斥侯马克哈' FROM `creature_template` WHERE `entry` = 19265 AND `name` IN ('斥候玛克哈','斥侯马克哈')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 19266,'zhCN','艾玛利安士兵' FROM `creature_template` WHERE `entry` = 19266 AND `name` IN ('列兵伊玛里恩','艾玛利安士兵')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 19371,'zhCN','戴林·顽锤' FROM `creature_template` WHERE `entry` = 19371 AND `name` IN ('达尔林·硬锤','戴林·顽锤')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 19595,'zhCN','被吸取的相位捕猎者' FROM `creature_template` WHERE `entry` = 19595 AND `name` IN ('乏力的相位猎手','被吸取的相位捕猎者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 19938,'zhCN','指挥官萨瑞尼斯的幻影' FROM `creature_template` WHERE `entry` = 19938 AND `name` IN ('指挥官萨拉妮丝的影像','指挥官萨瑞尼斯的幻影')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20783,'zhCN','『宝石吞咽者』波弗斯' FROM `creature_template` WHERE `entry` = 20783 AND `name` IN ('掘钻者波弗斯','『宝石吞咽者』波弗斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20785,'zhCN','恶魔技工祖坦' FROM `creature_template` WHERE `entry` = 20785 AND `name` IN ('魔能工匠索尔坦','恶魔技工祖坦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20786,'zhCN','古柏尔' FROM `creature_template` WHERE `entry` = 20786 AND `name` IN ('古尔博','古柏尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20788,'zhCN','弗古斯' FROM `creature_template` WHERE `entry` = 20788 AND `name` IN ('弗尔高什','弗古斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20789,'zhCN','愤怒使者拉兹泰拉西' FROM `creature_template` WHERE `entry` = 20789 AND `name` IN ('天罚使者拉塔莱什','愤怒使者拉兹泰拉西')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20790,'zhCN','疯狂的马拉弗斯' FROM `creature_template` WHERE `entry` = 20790 AND `name` IN ('疯狂的玛尔弗斯','疯狂的马拉弗斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20888,'zhCN','不朽的索鲁斯' FROM `creature_template` WHERE `entry` = 20888 AND `name` IN ('永恒者索鲁斯','不朽的索鲁斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20982,'zhCN','隐形塔巴克奖励' FROM `creature_template` WHERE `entry` = 20982 AND `name` IN ('隐形塔布羊计数','隐形塔巴克奖励')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 20983,'zhCN','突变的法拉隆鞭笞者' FROM `creature_template` WHERE `entry` = 20983 AND `name` IN ('变异的法兰伦鞭笞者','突变的法拉隆鞭笞者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 22137,'zhCN','现世的远古之神' FROM `creature_template` WHERE `entry` = 22137 AND `name` IN ('被召唤的上古之神','现世的远古之神')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 22217,'zhCN','邪恶风暴堕落者' FROM `creature_template` WHERE `entry` = 22217 AND `name` IN ('魔风腐蚀者','邪恶风暴堕落者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 22825,'zhCN','女侍卫长利萨哈尔' FROM `creature_template` WHERE `entry` = 22825 AND `name` IN ('里萨哈','女侍卫长利萨哈尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 22826,'zhCN','杜布理瑟王' FROM `creature_template` WHERE `entry` = 22826 AND `name` IN ('多弗布鲁瑟国王','杜布理瑟王')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 22827,'zhCN','『全知者』戈尔多隆' FROM `creature_template` WHERE `entry` = 22827 AND `name` IN ('全视者格苟尔隆','『全知者』戈尔多隆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 22828,'zhCN','特罗费兹' FROM `creature_template` WHERE `entry` = 22828 AND `name` IN ('特雷洛帕兹','特罗费兹')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23333,'zhCN','伟大的收集者' FROM `creature_template` WHERE `entry` = 23333 AND `name` IN ('收集者','伟大的收集者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23486,'zhCN','茍达克·狙猎者' FROM `creature_template` WHERE `entry` = 23486 AND `name` IN ('葛达克·猎枪','茍达克·狙猎者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23507,'zhCN','艾尔文粉红伊莱克' FROM `creature_template` WHERE `entry` = 23507 AND `name` IN ('艾尔文森林粉色雷象','艾尔文粉红伊莱克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23521,'zhCN','安·桑默思' FROM `creature_template` WHERE `entry` = 23521 AND `name` IN ('安妮·萨莫斯','安·桑默思')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23525,'zhCN','卡特莱特老兄' FROM `creature_template` WHERE `entry` = 23525 AND `name` IN ('卡特维特修士','卡特莱特老兄')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23527,'zhCN','泰达希尔粉红伊莱克' FROM `creature_template` WHERE `entry` = 23527 AND `name` IN ('泰达希尔粉色雷象','泰达希尔粉红伊莱克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23528,'zhCN','蓝谜粉红伊莱克' FROM `creature_template` WHERE `entry` = 23528 AND `name` IN ('秘蓝岛粉色雷象','蓝谜粉红伊莱克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23529,'zhCN','莫高雷粉红伊莱克' FROM `creature_template` WHERE `entry` = 23529 AND `name` IN ('莫高雷粉色雷象','莫高雷粉红伊莱克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23530,'zhCN','提里斯法粉红伊莱克' FROM `creature_template` WHERE `entry` = 23530 AND `name` IN ('提瑞斯法粉色雷象','提里斯法粉红伊莱克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23531,'zhCN','永歌粉红伊莱克' FROM `creature_template` WHERE `entry` = 23531 AND `name` IN ('永歌森林粉色雷象','永歌粉红伊莱克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23564,'zhCN','感染瘟疫的掠龙部族成员' FROM `creature_template` WHERE `entry` = 23564 AND `name` IN ('被感染的掠龙部族成员','感染瘟疫的掠龙部族成员')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23606,'zhCN','日触学徒' FROM `creature_template` WHERE `entry` = 23606 AND `name` IN ('血精灵酿酒学徒','日触学徒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23653,'zhCN','斯克恩长矛手' FROM `creature_template` WHERE `entry` = 23653 AND `name` IN ('蔑冬长矛手','斯克恩长矛手')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23655,'zhCN','斯克恩碾骨者' FROM `creature_template` WHERE `entry` = 23655 AND `name` IN ('蔑冬碾骨者','斯克恩碾骨者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23657,'zhCN','斯克恩吟游诗人' FROM `creature_template` WHERE `entry` = 23657 AND `name` IN ('蔑冬吟游诗人','斯克恩吟游诗人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23669,'zhCN','斯克恩预言者' FROM `creature_template` WHERE `entry` = 23669 AND `name` IN ('蔑冬预言者','斯克恩预言者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23670,'zhCN','斯克恩长者' FROM `creature_template` WHERE `entry` = 23670 AND `name` IN ('蔑冬长者','斯克恩长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23751,'zhCN','北方帐棚' FROM `creature_template` WHERE `entry` = 23751 AND `name` IN ('北部帐篷','北方帐棚')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23752,'zhCN','东北方帐棚' FROM `creature_template` WHERE `entry` = 23752 AND `name` IN ('东北部帐篷','东北方帐棚')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23753,'zhCN','东方帐棚' FROM `creature_template` WHERE `entry` = 23753 AND `name` IN ('东部帐篷','东方帐棚')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23760,'zhCN','亡灵瘟疫使者' FROM `creature_template` WHERE `entry` = 23760 AND `name` IN ('亡灵药剂师','亡灵瘟疫使者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 23814,'zhCN','祖阿曼 - 雄鹰神隐形人' FROM `creature_template` WHERE `entry` = 23814 AND `name` IN ('祖阿曼 - 鹰神隐形人','祖阿曼 - 雄鹰神隐形人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24015,'zhCN','斯克恩防御者' FROM `creature_template` WHERE `entry` = 24015 AND `name` IN ('蔑冬防御者','斯克恩防御者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24108,'zhCN','自转及振荡作用目标' FROM `creature_template` WHERE `entry` = 24108 AND `name` IN ('自动搅拌工具','自转及振荡作用目标')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24198,'zhCN','感染瘟疫的掠龙符文法师' FROM `creature_template` WHERE `entry` = 24198 AND `name` IN ('被感染的掠龙符文法师','感染瘟疫的掠龙符文法师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24284,'zhCN','掠龙维库囚犯' FROM `creature_template` WHERE `entry` = 24284 AND `name` IN ('掠龙维库长老','掠龙维库囚犯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24333,'zhCN','招待员杰森·古哈奇' FROM `creature_template` WHERE `entry` = 24333 AND `name` IN ('杰森·古德哈彻','招待员杰森·古哈奇')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24657,'zhCN','葛罗卓克·猎狙者' FROM `creature_template` WHERE `entry` = 24657 AND `name` IN ('高达克·枪猎','葛罗卓克·猎狙者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24867,'zhCN','哈剌敌方战斗员' FROM `creature_template` WHERE `entry` = 24867 AND `name` IN ('哈兰敌方战斗人员','哈剌敌方战斗员')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 24957,'zhCN','诅咒教派瘟疫使者' FROM `creature_template` WHERE `entry` = 24957 AND `name` IN ('诅咒教派药剂师','诅咒教派瘟疫使者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 25052,'zhCN','船舱长哈伦宝利' FROM `creature_template` WHERE `entry` = 25052 AND `name` IN ('厨师长哈鲁沃雷','船舱长哈伦宝利')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 25329,'zhCN','碾压者格尔基' FROM `creature_template` WHERE `entry` = 25329 AND `name` IN ('歼灭者格雷克罗','碾压者格尔基')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 25478,'zhCN','被囚禁的蓝玉巫师' FROM `creature_template` WHERE `entry` = 25478 AND `name` IN ('被封印的蓝玉巫师','被囚禁的蓝玉巫师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 25717,'zhCN','考达拉鳞誓龙人' FROM `creature_template` WHERE `entry` = 25717 AND `name` IN ('考达拉鳞誓龙兽','考达拉鳞誓龙人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 25740,'zhCN','艾胡恩' FROM `creature_template` WHERE `entry` = 25740 AND `name` IN ('埃霍恩','艾胡恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26081,'zhCN','高阶上将『壳甲』乔瑞克' FROM `creature_template` WHERE `entry` = 26081 AND `name` IN ('舰队司令“贝壳”约里克','高阶上将『壳甲』乔瑞克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26113,'zhCN','吞焰者大师' FROM `creature_template` WHERE `entry` = 26113 AND `name` IN ('食焰大师','吞焰者大师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26166,'zhCN','异端水晶守卫' FROM `creature_template` WHERE `entry` = 26166 AND `name` IN ('异教徒水晶卫士','异端水晶守卫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26222,'zhCN','暮光冰法师' FROM `creature_template` WHERE `entry` = 26222 AND `name` IN ('暮光冰术师','暮光冰法师')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26223,'zhCN','暮光冰霜之刃' FROM `creature_template` WHERE `entry` = 26223 AND `name` IN ('暮光霜刃战士','暮光冰霜之刃')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26621,'zhCN','食尸鬼折磨者' FROM `creature_template` WHERE `entry` = 26621 AND `name` IN ('要塞折磨者','食尸鬼折磨者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26679,'zhCN','银溪镇猎人' FROM `creature_template` WHERE `entry` = 26679 AND `name` IN ('银溪镇猎户','银溪镇猎人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 26705,'zhCN','雪原徒工' FROM `creature_template` WHERE `entry` = 26705 AND `name` IN ('冰原徒工','雪原徒工')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27209,'zhCN','拷问者里克拉夫' FROM `creature_template` WHERE `entry` = 27209 AND `name` IN ('拷问者阿方斯','拷问者里克拉夫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27215,'zhCN','博克西·栓旋者' FROM `creature_template` WHERE `entry` = 27215 AND `name` IN ('波克希·博斯宾','博克西·栓旋者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27216,'zhCN','比索·迅提' FROM `creature_template` WHERE `entry` = 27216 AND `name` IN ('比兹尔·奎利弗','比索·迅提')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27278,'zhCN','雪原狂战士' FROM `creature_template` WHERE `entry` = 27278 AND `name` IN ('冰原狂战士','雪原狂战士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27279,'zhCN','雪原萨满祭司' FROM `creature_template` WHERE `entry` = 27279 AND `name` IN ('冰原萨满祭司','雪原萨满祭司')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27374,'zhCN','邪恶的执政官' FROM `creature_template` WHERE `entry` = 27374 AND `name` IN ('邪恶执政官','邪恶的执政官')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27378,'zhCN','首席抄写员巴里加' FROM `creature_template` WHERE `entry` = 27378 AND `name` IN ('首席抄写员基尼迪乌斯','首席抄写员巴里加')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27575,'zhCN','阿弗拉沙斯塔兹' FROM `creature_template` WHERE `entry` = 27575 AND `name` IN ('德弗雷斯塔兹领主','阿弗拉沙斯塔兹')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 27941,'zhCN','达卡莱瘟疫散播者' FROM `creature_template` WHERE `entry` = 27941 AND `name` IN ('达卡莱天灾传播者','达卡莱瘟疫散播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 28559,'zhCN','新阿瓦隆平民' FROM `creature_template` WHERE `entry` = 28559 AND `name` IN ('新阿瓦隆预备兵','新阿瓦隆平民')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 28576,'zhCN','海文郡平民' FROM `creature_template` WHERE `entry` = 28576 AND `name` IN ('海文郡预备兵','海文郡平民')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 28577,'zhCN','海文郡平民' FROM `creature_template` WHERE `entry` = 28577 AND `name` IN ('海文郡预备兵','海文郡平民')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 28641,'zhCN','凋零的尸体' FROM `creature_template` WHERE `entry` = 28641 AND `name` IN ('凋零的身体','凋零的尸体')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 28697,'zhCN','加斯汀·欧希克' FROM `creature_template` WHERE `entry` = 28697 AND `name` IN ('迪墨菲·欧申克','加斯汀·欧希克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 29072,'zhCN','库格·铁腭' FROM `creature_template` WHERE `entry` = 29072 AND `name` IN ('库格·铁颚','库格·铁腭')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 29407,'zhCN','雪盲信徒' FROM `creature_template` WHERE `entry` = 29407 AND `name` IN ('雪盲崇拜者','雪盲信徒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 29734,'zhCN','被释放的布伦希尔达人' FROM `creature_template` WHERE `entry` = 29734 AND `name` IN ('被解救的布伦希尔达村民','被释放的布伦希尔达人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30283,'zhCN','瘟疫漫步者' FROM `creature_template` WHERE `entry` = 30283 AND `name` IN ('天灾漫步者','瘟疫漫步者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30348,'zhCN','沙迪斯长者' FROM `creature_template` WHERE `entry` = 30348 AND `name` IN ('长者萨迪斯','沙迪斯长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30357,'zhCN','贝尔达克长者' FROM `creature_template` WHERE `entry` = 30357 AND `name` IN ('长者贝尔达','贝尔达克长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30358,'zhCN','莫尔希长者' FROM `creature_template` WHERE `entry` = 30358 AND `name` IN ('长者墨尔希','莫尔希长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30359,'zhCN','法尔高长者' FROM `creature_template` WHERE `entry` = 30359 AND `name` IN ('长者法迦尔','法尔高长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30360,'zhCN','诺尔索长者' FROM `creature_template` WHERE `entry` = 30360 AND `name` IN ('长者诺塔尔','诺尔索长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30362,'zhCN','杉德林长者' FROM `creature_template` WHERE `entry` = 30362 AND `name` IN ('长者杉德雷','杉德林长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30363,'zhCN','索依姆长者' FROM `creature_template` WHERE `entry` = 30363 AND `name` IN ('长者索伊姆','索依姆长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30364,'zhCN','阿尔普长者' FROM `creature_template` WHERE `entry` = 30364 AND `name` IN ('雷吼长者','阿尔普长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30365,'zhCN','瓦尼卡雅长者' FROM `creature_template` WHERE `entry` = 30365 AND `name` IN ('长者瓦尼卡','瓦尼卡雅长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30367,'zhCN','鲁纳罗长者' FROM `creature_template` WHERE `entry` = 30367 AND `name` IN ('长者卢纳罗','鲁纳罗长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30369,'zhCN','陶罗斯长者' FROM `creature_template` WHERE `entry` = 30369 AND `name` IN ('长者陶鲁斯','陶罗斯长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30371,'zhCN','帕姆亚长者' FROM `creature_template` WHERE `entry` = 30371 AND `name` IN ('长者帕姆亚','帕姆亚长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30372,'zhCN','胡瑞恩长者' FROM `creature_template` WHERE `entry` = 30372 AND `name` IN ('长者伍雷恩','胡瑞恩长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30373,'zhCN','天卫长者' FROM `creature_template` WHERE `entry` = 30373 AND `name` IN ('天守长者','天卫长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30374,'zhCN','慕拉可长者' FROM `creature_template` WHERE `entry` = 30374 AND `name` IN ('长者穆拉克','慕拉可长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30531,'zhCN','加坦长者' FROM `creature_template` WHERE `entry` = 30531 AND `name` IN ('长者亚尔特恩','加坦长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30533,'zhCN','讷金长者' FROM `creature_template` WHERE `entry` = 30533 AND `name` IN ('长者努尔根','讷金长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30534,'zhCN','奇里亚斯长者' FROM `creature_template` WHERE `entry` = 30534 AND `name` IN ('长者基里亚斯','奇里亚斯长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30535,'zhCN','由罗克长者' FROM `creature_template` WHERE `entry` = 30535 AND `name` IN ('长者尤拉克','由罗克长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30536,'zhCN','伊加修长者' FROM `creature_template` WHERE `entry` = 30536 AND `name` IN ('长者伊加苏','伊加修长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30537,'zhCN','欧汉兹长者' FROM `creature_template` WHERE `entry` = 30537 AND `name` IN ('长者奥哈齐','欧汉兹长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 30538,'zhCN','修干加达长者' FROM `creature_template` WHERE `entry` = 30538 AND `name` IN ('长者库甘达加','修干加达长者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 31119,'zhCN','血腥的肉' FROM `creature_template` WHERE `entry` = 31119 AND `name` IN ('血淋淋的肉','血腥的肉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32149,'zhCN','堕落英雄之魂' FROM `creature_template` WHERE `entry` = 32149 AND `name` IN ('陨落英雄之魂','堕落英雄之魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32798,'zhCN','春日蒐集者' FROM `creature_template` WHERE `entry` = 32798 AND `name` IN ('春季收集者','春日蒐集者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32799,'zhCN','春日收集者' FROM `creature_template` WHERE `entry` = 32799 AND `name` IN ('春季收藏者','春日收集者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32836,'zhCN','贵族花园商贩' FROM `creature_template` WHERE `entry` = 32836 AND `name` IN ('复活节小贩','贵族花园商贩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32837,'zhCN','贵族花园商人' FROM `creature_template` WHERE `entry` = 32837 AND `name` IN ('复活节商人','贵族花园商人')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32865,'zhCN','索林姆' FROM `creature_template` WHERE `entry` = 32865 AND `name` IN ('托里姆','索林姆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32867,'zhCN','破钢者' FROM `creature_template` WHERE `entry` = 32867 AND `name` IN ('断钢者','破钢者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32871,'zhCN','『观察者』艾尔加隆' FROM `creature_template` WHERE `entry` = 32871 AND `name` IN ('观察者奥尔加隆','『观察者』艾尔加隆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 32906,'zhCN','芙蕾雅' FROM `creature_template` WHERE `entry` = 32906 AND `name` IN ('弗蕾亚','芙蕾雅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33113,'zhCN','烈焰战轮' FROM `creature_template` WHERE `entry` = 33113 AND `name` IN ('烈焰巨兽','烈焰战轮')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33118,'zhCN','『火炉之主』伊格尼司' FROM `creature_template` WHERE `entry` = 33118 AND `name` IN ('掌炉者伊格尼斯','『火炉之主』伊格尼司')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33186,'zhCN','锐鳞' FROM `creature_template` WHERE `entry` = 33186 AND `name` IN ('锋鳞','锐鳞')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33288,'zhCN','尤格萨伦' FROM `creature_template` WHERE `entry` = 33288 AND `name` IN ('尤格-萨隆','尤格萨伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33350,'zhCN','弥米伦' FROM `creature_template` WHERE `entry` = 33350 AND `name` IN ('米米尔隆','弥米伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33519,'zhCN','黑色战争狮鹫兽' FROM `creature_template` WHERE `entry` = 33519 AND `name` IN ('黑色作战狮鹫','黑色战争狮鹫兽')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33580,'zhCN','达斯汀·范尔' FROM `creature_template` WHERE `entry` = 33580 AND `name` IN ('达斯汀·维尔','达斯汀·范尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33586,'zhCN','宾奇·亮轮' FROM `creature_template` WHERE `entry` = 33586 AND `name` IN ('宾吉·明链','宾奇·亮轮')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33589,'zhCN','约瑟夫·威尔森' FROM `creature_template` WHERE `entry` = 33589 AND `name` IN ('约瑟弗·威尔森','约瑟夫·威尔森')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33591,'zhCN','『铁锤』瑞卡' FROM `creature_template` WHERE `entry` = 33591 AND `name` IN ('重锤蕾卡','『铁锤』瑞卡')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33595,'zhCN','莫菈·迷雾行者' FROM `creature_template` WHERE `entry` = 33595 AND `name` IN ('麦拉·迷雾行者','莫菈·迷雾行者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33596,'zhCN','默琳·幽径' FROM `creature_template` WHERE `entry` = 33596 AND `name` IN ('麦琳·暗路','默琳·幽径')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33599,'zhCN','布洛连·麦须' FROM `creature_template` WHERE `entry` = 33599 AND `name` IN ('布罗雷·麦须','布洛连·麦须')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33600,'zhCN','瑟芮·雀歌' FROM `creature_template` WHERE `entry` = 33600 AND `name` IN ('塞莉·雀歌','瑟芮·雀歌')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33601,'zhCN','艾尔卡·风暴啤酒' FROM `creature_template` WHERE `entry` = 33601 AND `name` IN ('艾尔卡·雷酒','艾尔卡·风暴啤酒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33608,'zhCN','鍊金术' FROM `creature_template` WHERE `entry` = 33608 AND `name` IN ('炼金','鍊金术')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33617,'zhCN','挖矿' FROM `creature_template` WHERE `entry` = 33617 AND `name` IN ('采矿','挖矿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33630,'zhCN','艾尔辛' FROM `creature_template` WHERE `entry` = 33630 AND `name` IN ('埃尔辛','艾尔辛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33631,'zhCN','巴瑞恩' FROM `creature_template` WHERE `entry` = 33631 AND `name` IN ('巴利尔','巴瑞恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33633,'zhCN','女附魔师安狄雅菈' FROM `creature_template` WHERE `entry` = 33633 AND `name` IN ('附魔师安蒂亚拉','女附魔师安狄雅菈')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33634,'zhCN','工程师辛贝' FROM `creature_template` WHERE `entry` = 33634 AND `name` IN ('工程师辛蓓','工程师辛贝')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33635,'zhCN','丹瑞尔' FROM `creature_template` WHERE `entry` = 33635 AND `name` IN ('戴恩瑞尔','丹瑞尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33636,'zhCN','米拉莉丝' FROM `creature_template` WHERE `entry` = 33636 AND `name` IN ('米拉丽丝','米拉莉丝')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33639,'zhCN','植物学家爱莲拉' FROM `creature_template` WHERE `entry` = 33639 AND `name` IN ('草药学家奥莱拉','植物学家爱莲拉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33640,'zhCN','汉里尔' FROM `creature_template` WHERE `entry` = 33640 AND `name` IN ('韩里尔','汉里尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33669,'zhCN','石毁车工程师冲扳' FROM `creature_template` WHERE `entry` = 33669 AND `name` IN ('攻城技师布拉斯特维奇','石毁车工程师冲扳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33674,'zhCN','鍊金师坎修' FROM `creature_template` WHERE `entry` = 33674 AND `name` IN ('炼金师卡恩胡','鍊金师坎修')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33677,'zhCN','技师米希菈' FROM `creature_template` WHERE `entry` = 33677 AND `name` IN ('技师米希拉','技师米希菈')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33678,'zhCN','吉吉雅' FROM `creature_template` WHERE `entry` = 33678 AND `name` IN ('吉嘉','吉吉雅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33681,'zhCN','柯瑞姆' FROM `creature_template` WHERE `entry` = 33681 AND `name` IN ('库里姆','柯瑞姆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33684,'zhCN','织者艾欧雅' FROM `creature_template` WHERE `entry` = 33684 AND `name` IN ('编织者欧尔','织者艾欧雅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33710,'zhCN','湖畔钳嘴龟' FROM `creature_template` WHERE `entry` = 33710 AND `name` IN ('湖水钳嘴龟','湖畔钳嘴龟')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33711,'zhCN','染疫钳嘴龟' FROM `creature_template` WHERE `entry` = 33711 AND `name` IN ('天灾钳嘴龟','染疫钳嘴龟')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 33957,'zhCN','勘察员洛伦' FROM `creature_template` WHERE `entry` = 33957 AND `name` IN ('勘探员罗尔伦','勘察员洛伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34085,'zhCN','熔炉傀儡' FROM `creature_template` WHERE `entry` = 34085 AND `name` IN ('熔炉构造体','熔炉傀儡')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34365,'zhCN','孤儿监护员阿瑞雅' FROM `creature_template` WHERE `entry` = 34365 AND `name` IN ('孤儿监护员艾蕊娅','孤儿监护员阿瑞雅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34435,'zhCN','兴奋的人类灵魂' FROM `creature_template` WHERE `entry` = 34435 AND `name` IN ('欢快的人类灵魂','兴奋的人类灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34476,'zhCN','兴奋的被遗忘者灵魂' FROM `creature_template` WHERE `entry` = 34476 AND `name` IN ('欢快的被遗忘者灵魂','兴奋的被遗忘者灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34477,'zhCN','兴奋的兽人灵魂' FROM `creature_template` WHERE `entry` = 34477 AND `name` IN ('欢快的兽人灵魂','兴奋的兽人灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34478,'zhCN','兴奋的矮人灵魂' FROM `creature_template` WHERE `entry` = 34478 AND `name` IN ('欢快的矮人灵魂','兴奋的矮人灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34479,'zhCN','兴奋的夜精灵灵魂' FROM `creature_template` WHERE `entry` = 34479 AND `name` IN ('欢快的暗夜精灵灵魂','兴奋的夜精灵灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34480,'zhCN','兴奋的牛头人灵魂' FROM `creature_template` WHERE `entry` = 34480 AND `name` IN ('欢快的牛头人灵魂','兴奋的牛头人灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34481,'zhCN','兴奋的地精灵魂' FROM `creature_template` WHERE `entry` = 34481 AND `name` IN ('欢快的侏儒灵魂','兴奋的地精灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34483,'zhCN','兴奋的血精灵灵魂' FROM `creature_template` WHERE `entry` = 34483 AND `name` IN ('欢快的血精灵灵魂','兴奋的血精灵灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34484,'zhCN','兴奋的德莱尼灵魂' FROM `creature_template` WHERE `entry` = 34484 AND `name` IN ('欢快的德莱尼灵魂','兴奋的德莱尼灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34526,'zhCN','阿波尼·亮鬃' FROM `creature_template` WHERE `entry` = 34526 AND `name` IN ('奥伯妮·亮鬃','阿波尼·亮鬃')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34645,'zhCN','伊莉莎白·贝克·温斯洛' FROM `creature_template` WHERE `entry` = 34645 AND `name` IN ('伊丽莎白·文斯洛','伊莉莎白·贝克·温斯洛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34653,'zhCN','丰年祭餐席女侍' FROM `creature_template` WHERE `entry` = 34653 AND `name` IN ('盛宴餐桌女招待','丰年祭餐席女侍')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34654,'zhCN','丰年祭盛宴女侍' FROM `creature_template` WHERE `entry` = 34654 AND `name` IN ('盛宴大餐女招待','丰年祭盛宴女侍')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34675,'zhCN','葛列格里·塔波' FROM `creature_template` WHERE `entry` = 34675 AND `name` IN ('格雷戈里·塔波','葛列格里·塔波')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34676,'zhCN','艾萨克·爱勒顿' FROM `creature_template` WHERE `entry` = 34676 AND `name` IN ('艾萨克·奥勒登','艾萨克·爱勒顿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34677,'zhCN','迈尔斯·墨壺' FROM `creature_template` WHERE `entry` = 34677 AND `name` IN ('米尔斯·斯坦迪什','迈尔斯·墨壺')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34678,'zhCN','杜金·远野' FROM `creature_template` WHERE `entry` = 34678 AND `name` IN ('多金·辽原','杜金·远野')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34679,'zhCN','法兰西斯·埃顿' FROM `creature_template` WHERE `entry` = 34679 AND `name` IN ('弗朗西斯·伊顿','法兰西斯·埃顿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34681,'zhCN','艾坎巴·夏眠' FROM `creature_template` WHERE `entry` = 34681 AND `name` IN ('伊卡内芭·落夏','艾坎巴·夏眠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34682,'zhCN','薇敏娜·霍贝克' FROM `creature_template` WHERE `entry` = 34682 AND `name` IN ('威尔米娜·霍柏克','薇敏娜·霍贝克')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34683,'zhCN','萝丝·墨壺' FROM `creature_template` WHERE `entry` = 34683 AND `name` IN ('罗丝·斯坦迪什','萝丝·墨壺')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34684,'zhCN','拉荷·远野' FROM `creature_template` WHERE `entry` = 34684 AND `name` IN ('拉哈·辽原','拉荷·远野')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34685,'zhCN','达妮·劲草' FROM `creature_template` WHERE `entry` = 34685 AND `name` IN ('达尔尼·深草','达妮·劲草')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34708,'zhCN','凯特伦·铁壺' FROM `creature_template` WHERE `entry` = 34708 AND `name` IN ('凯特琳·铁壶','凯特伦·铁壺')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34710,'zhCN','爱莲·摩尔' FROM `creature_template` WHERE `entry` = 34710 AND `name` IN ('艾伦·摩尔','爱莲·摩尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34711,'zhCN','玛丽·爱勒顿' FROM `creature_template` WHERE `entry` = 34711 AND `name` IN ('玛丽·奥勒登','玛丽·爱勒顿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34712,'zhCN','萝贝塔·卡特' FROM `creature_template` WHERE `entry` = 34712 AND `name` IN ('罗贝塔·卡特','萝贝塔·卡特')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34713,'zhCN','昂达尼·巨磨' FROM `creature_template` WHERE `entry` = 34713 AND `name` IN ('昂丹尼','昂达尼·巨磨')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34714,'zhCN','玛哈拉·金麦' FROM `creature_template` WHERE `entry` = 34714 AND `name` IN ('玛哈拉·金穗','玛哈拉·金麦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34716,'zhCN','被俘虏的志士' FROM `creature_template` WHERE `entry` = 34716 AND `name` IN ('被俘虏的候选者','被俘虏的志士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34744,'zhCN','贾斯伯·摩尔' FROM `creature_template` WHERE `entry` = 34744 AND `name` IN ('加斯帕·摩尔','贾斯伯·摩尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34768,'zhCN','威廉·慕林' FROM `creature_template` WHERE `entry` = 34768 AND `name` IN ('威廉·穆林','威廉·慕林')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34771,'zhCN','『血渍』吉拉纳' FROM `creature_template` WHERE `entry` = 34771 AND `name` IN ('身经百战的吉莱娜','『血渍』吉拉纳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34780,'zhCN','贾拉克瑟斯领主' FROM `creature_template` WHERE `entry` = 34780 AND `name` IN ('加拉克苏斯大王','贾拉克瑟斯领主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34783,'zhCN','伦妮莎·白枝' FROM `creature_template` WHERE `entry` = 34783 AND `name` IN ('拉妮莎·白枝','伦妮莎·白枝')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34787,'zhCN','约翰·帆谷' FROM `creature_template` WHERE `entry` = 34787 AND `name` IN ('约翰·瑞格斯戴尔','约翰·帆谷')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34808,'zhCN','亡颂者凯洛斯' FROM `creature_template` WHERE `entry` = 34808 AND `name` IN ('亡语者卡罗斯','亡颂者凯洛斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34838,'zhCN','科瓦迪尔劫夺者' FROM `creature_template` WHERE `entry` = 34838 AND `name` IN ('克瓦迪尔掠夺者','科瓦迪尔劫夺者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34839,'zhCN','科瓦迪尔缚雾者' FROM `creature_template` WHERE `entry` = 34839 AND `name` IN ('克瓦迪尔缚雾者','科瓦迪尔缚雾者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34852,'zhCN','被杀的托利克村民' FROM `creature_template` WHERE `entry` = 34852 AND `name` IN ('被袭击的图亚里克村民','被杀的托利克村民')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34880,'zhCN','娜拉希·雪曦' FROM `creature_template` WHERE `entry` = 34880 AND `name` IN ('纳莱丝·晨雪','娜拉希·雪曦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34882,'zhCN','高阶十字军艾德拉' FROM `creature_template` WHERE `entry` = 34882 AND `name` IN ('高阶十字军艾德拉德','高阶十字军艾德拉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34907,'zhCN','科瓦迪尔鱼叉手' FROM `creature_template` WHERE `entry` = 34907 AND `name` IN ('克瓦迪尔持戟者','科瓦迪尔鱼叉手')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34912,'zhCN','莎薇娜·识歌' FROM `creature_template` WHERE `entry` = 34912 AND `name` IN ('萨雯妮娅·慧歌','莎薇娜·识歌')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34914,'zhCN','提洛斯·曦奔' FROM `creature_template` WHERE `entry` = 34914 AND `name` IN ('泰罗斯·晨行者','提洛斯·曦奔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34920,'zhCN','深地蛰猛巨虫' FROM `creature_template` WHERE `entry` = 34920 AND `name` IN ('深土冰虫','深地蛰猛巨虫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34947,'zhCN','科瓦迪尔劫掠者' FROM `creature_template` WHERE `entry` = 34947 AND `name` IN ('克瓦迪尔狂暴者','科瓦迪尔劫掠者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34956,'zhCN','『鲁莽』库尔' FROM `creature_template` WHERE `entry` = 34956 AND `name` IN ('鲁莽的库尔','『鲁莽』库尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34965,'zhCN','唤雾者伊格瓦' FROM `creature_template` WHERE `entry` = 34965 AND `name` IN ('唤雾者伊戈瓦尔','唤雾者伊格瓦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 34980,'zhCN','多廷·赫鲁斯加' FROM `creature_template` WHERE `entry` = 34980 AND `name` IN ('德罗丁·洛斯加尔','多廷·赫鲁斯加')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35012,'zhCN','『刀疤』欧诺夫' FROM `creature_template` WHERE `entry` = 35012 AND `name` IN ('疤面者奥诺夫','『刀疤』欧诺夫')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35060,'zhCN','北海蛇颈龙' FROM `creature_template` WHERE `entry` = 35060 AND `name` IN ('北海长尾鲨','北海蛇颈龙')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35073,'zhCN','先知埃努' FROM `creature_template` WHERE `entry` = 35073 AND `name` IN ('先知安努','先知埃努')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35092,'zhCN','科瓦迪尔深海呼唤者' FROM `creature_template` WHERE `entry` = 35092 AND `name` IN ('克瓦迪尔深渊呼唤者','科瓦迪尔深海呼唤者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35094,'zhCN','十字军银曦' FROM `creature_template` WHERE `entry` = 35094 AND `name` IN ('北伐军战士希瓦多恩','十字军银曦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35113,'zhCN','寇勒医生' FROM `creature_template` WHERE `entry` = 35113 AND `name` IN ('科勒博士','寇勒医生')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35256,'zhCN','兴奋的达拉然灵魂' FROM `creature_template` WHERE `entry` = 35256 AND `name` IN ('欢快的达拉然灵魂','兴奋的达拉然灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35260,'zhCN','兴奋的奥多尔灵魂' FROM `creature_template` WHERE `entry` = 35260 AND `name` IN ('欢快的奥尔多灵魂','兴奋的奥多尔灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35261,'zhCN','兴奋的占卜者灵魂' FROM `creature_template` WHERE `entry` = 35261 AND `name` IN ('欢快的占星者灵魂','兴奋的占卜者灵魂')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35337,'zhCN','丰年祭大桶' FROM `creature_template` WHERE `entry` = 35337 AND `name` IN ('盛满食物的木桶','丰年祭大桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35338,'zhCN','丰年祭大桶' FROM `creature_template` WHERE `entry` = 35338 AND `name` IN ('盛满食物的木桶','丰年祭大桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35340,'zhCN','丰年祭大桶' FROM `creature_template` WHERE `entry` = 35340 AND `name` IN ('盛满食物的木桶','丰年祭大桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35341,'zhCN','丰年祭大桶' FROM `creature_template` WHERE `entry` = 35341 AND `name` IN ('盛满食物的木桶','丰年祭大桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35342,'zhCN','丰年祭大桶' FROM `creature_template` WHERE `entry` = 35342 AND `name` IN ('盛满食物的木桶','丰年祭大桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 35343,'zhCN','丰年祭大桶' FROM `creature_template` WHERE `entry` = 35343 AND `name` IN ('盛满食物的木桶','丰年祭大桶')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36208,'zhCN','瑟拉希·火刃' FROM `creature_template` WHERE `entry` = 36208 AND `name` IN ('夏拉什·火刃','瑟拉希·火刃')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36273,'zhCN','贝拉戈·血拳' FROM `creature_template` WHERE `entry` = 36273 AND `name` IN ('布拉贡·血拳','贝拉戈·血拳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36296,'zhCN','药剂师胡默尔' FROM `creature_template` WHERE `entry` = 36296 AND `name` IN ('药剂师汉摩尔','药剂师胡默尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36479,'zhCN','大法师摩丹特·平影' FROM `creature_template` WHERE `entry` = 36479 AND `name` IN ('大法师莫丹特·永影','大法师摩丹特·平影')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36494,'zhCN','锻造大师加弗罗斯' FROM `creature_template` WHERE `entry` = 36494 AND `name` IN ('熔炉之主加弗斯特','锻造大师加弗罗斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36497,'zhCN','布朗吉姆' FROM `creature_template` WHERE `entry` = 36497 AND `name` IN ('布隆亚姆','布朗吉姆')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36502,'zhCN','众魂吞噬者' FROM `creature_template` WHERE `entry` = 36502 AND `name` IN ('噬魂者','众魂吞噬者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36506,'zhCN','达洛斯·月枪' FROM `creature_template` WHERE `entry` = 36506 AND `name` IN ('达罗斯·月矛','达洛斯·月枪')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36517,'zhCN','艾尔瑞克·霍金斯' FROM `creature_template` WHERE `entry` = 36517 AND `name` IN ('阿勒瑞克·霍克金斯','艾尔瑞克·霍金斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36612,'zhCN','玛洛嘉领主' FROM `creature_template` WHERE `entry` = 36612 AND `name` IN ('玛洛加尔领主','玛洛嘉领主')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36624,'zhCN','卡拉迪斯·亮矛' FROM `creature_template` WHERE `entry` = 36624 AND `name` IN ('卡莱迪斯·亮矛','卡拉迪斯·亮矛')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36626,'zhCN','脓肠' FROM `creature_template` WHERE `entry` = 36626 AND `name` IN ('烂肠','脓肠')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36627,'zhCN','腐脸' FROM `creature_template` WHERE `entry` = 36627 AND `name` IN ('腐面','腐脸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36642,'zhCN','米拉连恩·日炎' FROM `creature_template` WHERE `entry` = 36642 AND `name` IN ('麦雷昂·阳炎','米拉连恩·日炎')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36658,'zhCN','天谴领主提朗纽斯' FROM `creature_template` WHERE `entry` = 36658 AND `name` IN ('天灾领主泰兰努斯','天谴领主提朗纽斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36669,'zhCN','秘法师泰巴林' FROM `creature_template` WHERE `entry` = 36669 AND `name` IN ('奥术师泰拜林','秘法师泰巴林')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36670,'zhCN','博学者哈索瑞尔' FROM `creature_template` WHERE `entry` = 36670 AND `name` IN ('魔导师哈瑟尔','博学者哈索瑞尔')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36764,'zhCN','联盟奴隸' FROM `creature_template` WHERE `entry` = 36764 AND `name` IN ('联盟奴隶','联盟奴隸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36770,'zhCN','部落奴隸' FROM `creature_template` WHERE `entry` = 36770 AND `name` IN ('部落奴隶','部落奴隸')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36774,'zhCN','白银誓盟密探' FROM `creature_template` WHERE `entry` = 36774 AND `name` IN ('银色盟约密探','白银誓盟密探')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36853,'zhCN','辛德拉苟莎' FROM `creature_template` WHERE `entry` = 36853 AND `name` IN ('辛达苟萨','辛德拉苟莎')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36990,'zhCN','希瓦娜斯·风行者女士' FROM `creature_template` WHERE `entry` = 36990 AND `name` IN ('希尔瓦娜斯·风行者','希瓦娜斯·风行者女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 36993,'zhCN','珍娜·普劳德摩尔女士' FROM `creature_template` WHERE `entry` = 36993 AND `name` IN ('吉安娜·普罗德摩尔','珍娜·普劳德摩尔女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37120,'zhCN','大领主达瑞安·莫格莱尼' FROM `creature_template` WHERE `entry` = 37120 AND `name` IN ('大领主达里安·莫格莱尼','大领主达瑞安·莫格莱尼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37172,'zhCN','警探史内卜·凸栓' FROM `creature_template` WHERE `entry` = 37172 AND `name` IN ('侦探斯奈普·滑栓','警探史内卜·凸栓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37214,'zhCN','王冠公司仆从' FROM `creature_template` WHERE `entry` = 37214 AND `name` IN ('皇冠仆从','王冠公司仆从')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37221,'zhCN','珍娜·普劳德摩尔女士' FROM `creature_template` WHERE `entry` = 37221 AND `name` IN ('吉安娜·普罗德摩尔','珍娜·普劳德摩尔女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37223,'zhCN','希瓦娜斯·风行者女士' FROM `creature_template` WHERE `entry` = 37223 AND `name` IN ('希尔瓦娜斯·风行者','希瓦娜斯·风行者女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37527,'zhCN','赫杜伦·亮翼' FROM `creature_template` WHERE `entry` = 37527 AND `name` IN ('哈杜伦·明翼','赫杜伦·亮翼')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37554,'zhCN','希瓦娜斯·风行者女士' FROM `creature_template` WHERE `entry` = 37554 AND `name` IN ('希尔瓦娜斯·风行者','希瓦娜斯·风行者女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37591,'zhCN','马汀·维特斯' FROM `creature_template` WHERE `entry` = 37591 AND `name` IN ('马丁·维克图斯','马汀·维特斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37592,'zhCN','葛刚·铁颅' FROM `creature_template` WHERE `entry` = 37592 AND `name` IN ('戈库恩·铁颅','葛刚·铁颅')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37596,'zhCN','希瓦娜斯·风行者女士' FROM `creature_template` WHERE `entry` = 37596 AND `name` IN ('希尔瓦娜斯·风行者','希瓦娜斯·风行者女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37597,'zhCN','珍娜·普劳德摩尔女士' FROM `creature_template` WHERE `entry` = 37597 AND `name` IN ('吉安娜·普罗德摩尔','珍娜·普劳德摩尔女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37675,'zhCN','公共关系仲介商' FROM `creature_template` WHERE `entry` = 37675 AND `name` IN ('公关专员','公共关系仲介商')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37776,'zhCN','学徒纳尔菲' FROM `creature_template` WHERE `entry` = 37776 AND `name` IN ('学徒奈尔菲','学徒纳尔菲')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37779,'zhCN','黑暗游侠洛拉伦' FROM `creature_template` WHERE `entry` = 37779 AND `name` IN ('黑暗游侠萝拉兰','黑暗游侠洛拉伦')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37780,'zhCN','黑暗游侠沃瑞' FROM `creature_template` WHERE `entry` = 37780 AND `name` IN ('黑暗游侠沃蕾尔','黑暗游侠沃瑞')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37887,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 37887 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37904,'zhCN','布瑞奇·盖兹' FROM `creature_template` WHERE `entry` = 37904 AND `name` IN ('布雷泽·盖茨','布瑞奇·盖兹')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37917,'zhCN','王冠公司暴徒' FROM `creature_template` WHERE `entry` = 37917 AND `name` IN ('皇冠暴徒','王冠公司暴徒')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37935,'zhCN','药剂师坎蒂斯·汤玛斯' FROM `creature_template` WHERE `entry` = 37935 AND `name` IN ('药剂师坎迪丝·托马斯','药剂师坎蒂斯·汤玛斯')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37936,'zhCN','摩根·日炎' FROM `creature_template` WHERE `entry` = 37936 AND `name` IN ('摩根·日芒','摩根·日炎')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 37984,'zhCN','王冠公司清洁工' FROM `creature_template` WHERE `entry` = 37984 AND `name` IN ('皇冠清洁者','王冠公司清洁工')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38006,'zhCN','王冠公司流氓' FROM `creature_template` WHERE `entry` = 38006 AND `name` IN ('皇冠恶霸','王冠公司流氓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38016,'zhCN','王冠公司密探' FROM `creature_template` WHERE `entry` = 38016 AND `name` IN ('皇冠密探','王冠公司密探')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38023,'zhCN','王冠公司洒水员' FROM `creature_template` WHERE `entry` = 38023 AND `name` IN ('皇冠洒水者','王冠公司洒水员')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38030,'zhCN','王冠公司部属' FROM `creature_template` WHERE `entry` = 38030 AND `name` IN ('皇冠杂兵','王冠公司部属')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38032,'zhCN','王冠公司喷洒者' FROM `creature_template` WHERE `entry` = 38032 AND `name` IN ('皇冠喷水者','王冠公司喷洒者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38035,'zhCN','化学货车' FROM `creature_template` WHERE `entry` = 38035 AND `name` IN ('药剂车','化学货车')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38039,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38039 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38040,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38040 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38041,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38041 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38042,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38042 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38043,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38043 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38044,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38044 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38045,'zhCN','丘比特·传播者' FROM `creature_template` WHERE `entry` = 38045 AND `name` IN ('基维·Q·匹德菲特','丘比特·传播者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38066,'zhCN','巡官史尼卜·凸栓' FROM `creature_template` WHERE `entry` = 38066 AND `name` IN ('探员斯尼普·滑栓','巡官史尼卜·凸栓')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38160,'zhCN','珍娜·普劳德摩尔女士' FROM `creature_template` WHERE `entry` = 38160 AND `name` IN ('吉安娜·普罗德摩尔','珍娜·普劳德摩尔女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38161,'zhCN','希瓦娜斯·风行者女士' FROM `creature_template` WHERE `entry` = 38161 AND `name` IN ('希尔瓦娜斯·风行者','希瓦娜斯·风行者女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38188,'zhCN','珍娜·普劳德摩尔女士' FROM `creature_template` WHERE `entry` = 38188 AND `name` IN ('吉安娜·普罗德摩尔','珍娜·普劳德摩尔女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38189,'zhCN','希瓦娜斯·风行者女士' FROM `creature_template` WHERE `entry` = 38189 AND `name` IN ('希尔瓦娜斯·风行者','希瓦娜斯·风行者女士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38208,'zhCN','调查员菲赞·铜钉' FROM `creature_template` WHERE `entry` = 38208 AND `name` IN ('调查员费岑·布莱斯塔克','调查员菲赞·铜钉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38295,'zhCN','资浅警探' FROM `creature_template` WHERE `entry` = 38295 AND `name` IN ('初级侦探','资浅警探')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38325,'zhCN','玛莉恩·苏顿' FROM `creature_template` WHERE `entry` = 38325 AND `name` IN ('玛丽恩·桑顿','玛莉恩·苏顿')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38328,'zhCN','萝卡' FROM `creature_template` WHERE `entry` = 38328 AND `name` IN ('洛卡','萝卡')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38491,'zhCN','柯尔克隆中尉' FROM `creature_template` WHERE `entry` = 38491 AND `name` IN ('库卡隆将领','柯尔克隆中尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38492,'zhCN','破天者号中尉' FROM `creature_template` WHERE `entry` = 38492 AND `name` IN ('破天号将领','破天者号中尉')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38501,'zhCN','鍊金师雅卓安娜' FROM `creature_template` WHERE `entry` = 38501 AND `name` IN ('采炼师阿德里安娜','鍊金师雅卓安娜')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38551,'zhCN','『捷巧』艾琳' FROM `creature_template` WHERE `entry` = 38551 AND `name` IN ('敏捷的埃尔林','『捷巧』艾琳')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 38589,'zhCN','瓦莉丝瑞雅·梦行者' FROM `creature_template` WHERE `entry` = 38589 AND `name` IN ('踏梦者瓦莉瑟瑞娅','瓦莉丝瑞雅·梦行者')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 39863,'zhCN','海莱恩' FROM `creature_template` WHERE `entry` = 39863 AND `name` IN ('海里昂','海莱恩')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 40102,'zhCN','埃雷恩军士' FROM `creature_template` WHERE `entry` = 40102 AND `name` IN ('西溪驻军计数','埃雷恩军士')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);
DELETE FROM `creature_template_locale` WHERE 1 = 0;
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT 40429,'zhCN','圣所守护者泽芮史卓莎' FROM `creature_template` WHERE `entry` = 40429 AND `name` IN ('圣殿守卫赫蕾丝塔萨','圣所守护者泽芮史卓莎')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);

UPDATE `creature_template` SET `name` = '萨瑞恩·博丁' WHERE `entry` = 66 AND `name` = '萨林·布登';
UPDATE `creature_template` SET `name` = '加瑞克·帕德弗特' WHERE `entry` = 103 AND `name` = '加里克·帕德福特';
UPDATE `creature_template` SET `name` = '森林熊幼崽' WHERE `entry` = 822 AND `name` = '年幼的森林熊';
UPDATE `creature_template` SET `name` = '雷玛·施涅德' WHERE `entry` = 1428 AND `name` = '雷玛·斯涅德';
UPDATE `creature_template` SET `name` = '暴怒的斯坦利' WHERE `entry` = 2275 AND `name` = '暴怒的斯坦雷';
UPDATE `creature_template` SET `name` = '米莎·杨斯' WHERE `entry` = 2381 AND `name` = '米沙·杨斯';
UPDATE `creature_template` SET `name` = '舰队指挥官卡拉·海角' WHERE `entry` = 2487 AND `name` = '舰队指挥官海角';
UPDATE `creature_template` SET `name` = '“尖叫者”酋长' WHERE `entry` = 3229 AND `name` = '尖叫者索恩曼图';
UPDATE `creature_template` SET `name` = '尖啸的鹰身人' WHERE `entry` = 4100 AND `name` = '尖啸鹰身人';
UPDATE `creature_template` SET `name` = '尖啸的游荡者' WHERE `entry` = 4101 AND `name` = '尖啸游荡者';
UPDATE `creature_template` SET `name` = '科马·韦拉德' WHERE `entry` = 5683 AND `name` = '科玛·韦拉德';
UPDATE `creature_template` SET `name` = '虎鲸' WHERE `entry` = 5936 AND `name` = '逆戟鲸';
UPDATE `creature_template` SET `name` = '艾瑞克' WHERE `entry` = 6907 AND `name` = '埃瑞克';
UPDATE `creature_template` SET `name` = '古石守护者' WHERE `entry` = 7206 AND `name` = '古代的石头看守者';
UPDATE `creature_template` SET `name` = '地平线轻帆号工程师' WHERE `entry` = 8389 AND `name` = '地平线轻帆号技师';
UPDATE `creature_template` SET `name` = '卡拉然·温布雷' WHERE `entry` = 8479 AND `name` = '威拉罗克·温布雷';
UPDATE `creature_template` SET `name` = '尖石首席法师' WHERE `entry` = 9217 AND `name` = '魔术师维兹马格';
UPDATE `creature_template` SET `name` = '尖石屠夫' WHERE `entry` = 9219 AND `name` = '屠夫乔普戈格';
UPDATE `creature_template` SET `name` = '燃烧地狱守卫' WHERE `entry` = 10263 AND `name` = '燃烧者克索特霍特';
UPDATE `creature_template` SET `name` = '图萨丁亡灵法师' WHERE `entry` = 10400 AND `name` = '图萨丁死灵法师';
UPDATE `creature_template` SET `name` = '脓肿恐兽' WHERE `entry` = 10404 AND `name` = '毒脓恐魔';
UPDATE `creature_template` SET `name` = '通灵学院亡灵法师' WHERE `entry` = 10477 AND `name` = '通灵学院死灵法师';
UPDATE `creature_template` SET `name` = '基塔·费温德' WHERE `entry` = 11072 AND `name` = '基塔·火风';
UPDATE `creature_template` SET `name` = '拉札' WHERE `entry` = 11497 AND `name` = '拉扎尔';
UPDATE `creature_template` SET `name` = '德拉卡' WHERE `entry` = 12121 AND `name` = '德拉坎';
UPDATE `creature_template` SET `name` = '雷矛爆破专家' WHERE `entry` = 13598 AND `name` = '联盟爆破专家';
UPDATE `creature_template` SET `name` = '召唤者杰斯托' WHERE `entry` = 14028 AND `name` = '触发 杰兹托';
UPDATE `creature_template` SET `name` = '召唤者艾克曼' WHERE `entry` = 14029 AND `name` = '触发 伊奇曼';
UPDATE `creature_template` SET `name` = '召唤者维波里' WHERE `entry` = 14031 AND `name` = '触发 维波尔';
UPDATE `creature_template` SET `name` = '拉扎什毒血蝙蝠' WHERE `entry` = 14532 AND `name` = '拉扎什毒血蜘蛛';
UPDATE `creature_template` SET `name` = '艾法希比元帅' WHERE `entry` = 14721 AND `name` = '斯托布里奇元帅';
UPDATE `creature_template` SET `name` = 'PvP CTF 标记*' WHERE `entry` = 14732 AND `name` = 'PvP 夺旗计数标记';
UPDATE `creature_template` SET `name` = 'PvP A-Mid 标记*' WHERE `entry` = 15001 AND `name` = 'PvP A 中场计数标记';
UPDATE `creature_template` SET `name` = 'PvP Mid 标记*' WHERE `entry` = 15002 AND `name` = 'PvP 中场计数标记';
UPDATE `creature_template` SET `name` = 'PvP H-Mid 标记*' WHERE `entry` = 15003 AND `name` = 'PvP H 中场计数标记';
UPDATE `creature_template` SET `name` = 'PvP ALT-S 标记*' WHERE `entry` = 15004 AND `name` = 'PvP ALT-S 计数标记';
UPDATE `creature_template` SET `name` = 'PvP ALT-N 标记*' WHERE `entry` = 15005 AND `name` = 'PvP ALT-N 计数标记';
UPDATE `creature_template` SET `name` = '弗兰卡隐形触发器*' WHERE `entry` = 15221 AND `name` = '弗兰卡尔隐形触发';
UPDATE `creature_template` SET `name` = '鲁特加尔隐形触发器*' WHERE `entry` = 15222 AND `name` = '鲁特加隐形触发';
UPDATE `creature_template` SET `name` = '南海镇臭气弹清洁者' WHERE `entry` = 15415 AND `name` = '南海镇臭弹计数器';
UPDATE `creature_template` SET `name` = '莫克札王子' WHERE `entry` = 15690 AND `name` = '玛克扎尔王子';
UPDATE `creature_template` SET `name` = '大领主李奥瑞克·冯·泽尔迪格' WHERE `entry` = 15868 AND `name` = '李奥瑞克·冯·泽尔迪格公爵';
UPDATE `creature_template` SET `name` = '春节烟火标记*' WHERE `entry` = 15893 AND `name` = '春节烟花计数标记';
UPDATE `creature_template` SET `name` = '春节烟花标记*' WHERE `entry` = 15894 AND `name` = '月华簇计数标记';
UPDATE `creature_template` SET `name` = '瘟疫使者诺斯' WHERE `entry` = 15954 AND `name` = '药剂师诺斯';
UPDATE `creature_template` SET `name` = '缝合呕吐者' WHERE `entry` = 16025 AND `name` = '缝合巨人';
UPDATE `creature_template` SET `name` = '瘟疫兽' WHERE `entry` = 16034 AND `name` = '天灾兽';
UPDATE `creature_template` SET `name` = '骸骨战马' WHERE `entry` = 16067 AND `name` = '死亡战马';
UPDATE `creature_template` SET `name` = '『测试龙』奥玛' WHERE `entry` = 16089 AND `name` = '测试龙奥马尔';
UPDATE `creature_template` SET `name` = '瘟疫野猪' WHERE `entry` = 16117 AND `name` = '天灾野猪';
UPDATE `creature_template` SET `name` = '复活的死亡骑士' WHERE `entry` = 16154 AND `name` = '复活的侍从';
UPDATE `creature_template` SET `name` = '瑟尔伦击杀荣誉' WHERE `entry` = 16166 AND `name` = '塞尔德伦击杀计数';
UPDATE `creature_template` SET `name` = '瘟疫软泥怪' WHERE `entry` = 16243 AND `name` = '天灾软泥怪';
UPDATE `creature_template` SET `name` = '战场元帅钱柏' WHERE `entry` = 16254 AND `name` = '查博斯元帅';
UPDATE `creature_template` SET `name` = '骸骨震击者' WHERE `entry` = 16299 AND `name` = '骷髅突击队员';
UPDATE `creature_template` SET `name` = '小型瘟疫蝠' WHERE `entry` = 16355 AND `name` = '小型天灾蝠';
UPDATE `creature_template` SET `name` = '诅咒神教亡魂' WHERE `entry` = 16379 AND `name` = '诅咒者之魂';
UPDATE `creature_template` SET `name` = '骸骨巫师' WHERE `entry` = 16380 AND `name` = '骨巫';
UPDATE `creature_template` SET `name` = '火焰震荡者' WHERE `entry` = 16383 AND `name` = '烈焰震击者';
UPDATE `creature_template` SET `name` = '骸骨士兵' WHERE `entry` = 16422 AND `name` = '骷髅士兵';
UPDATE `creature_template` SET `name` = '鬼灵幻象' WHERE `entry` = 16423 AND `name` = '鬼灵幻影';
UPDATE `creature_template` SET `name` = '骸骨装甲兵' WHERE `entry` = 16438 AND `name` = '骷髅步兵';
UPDATE `creature_template` SET `name` = '注射过的奈斯特灌木林枭兽' WHERE `entry` = 16534 AND `name` = '感染的木巢枭兽';
UPDATE `creature_template` SET `name` = '疯狂的水之灵' WHERE `entry` = 16570 AND `name` = '狂乱的水之魂';
UPDATE `creature_template` SET `name` = '大野狼' WHERE `entry` = 17521 AND `name` = '大灰狼';
UPDATE `creature_template` SET `name` = '已标记的黑沙斥候' WHERE `entry` = 17654 AND `name` = '被标记的黑沙斥候';
UPDATE `creature_template` SET `name` = '赛罗娜斯' WHERE `entry` = 17678 AND `name` = '希隆娜丝';
UPDATE `creature_template` SET `name` = '斯利斯' WHERE `entry` = 18154 AND `name` = '萨斯里斯';
UPDATE `creature_template` SET `name` = '硬壳' WHERE `entry` = 18241 AND `name` = '硬壳蟹';
UPDATE `creature_template` SET `name` = '迷失的占卜者' WHERE `entry` = 18319 AND `name` = '迷时的占卜者';
UPDATE `creature_template` SET `name` = '迷失的暗影法师' WHERE `entry` = 18320 AND `name` = '迷时的暗影法师';
UPDATE `creature_template` SET `name` = '迷失的控制者' WHERE `entry` = 18327 AND `name` = '迷时的控制者';
UPDATE `creature_template` SET `name` = '迪罗姆' WHERE `entry` = 18494 AND `name` = '迪鲁姆';
UPDATE `creature_template` SET `name` = '杜葛尔' WHERE `entry` = 18496 AND `name` = '杜加尔';
UPDATE `creature_template` SET `name` = '末日预言者裘瑞姆' WHERE `entry` = 18686 AND `name` = '灾难预言者尤瑞姆';
UPDATE `creature_template` SET `name` = '黑夜领主玛法斯' WHERE `entry` = 18838 AND `name` = '夜魔之王玛尔法斯';
UPDATE `creature_template` SET `name` = '多话的人类' WHERE `entry` = 18927 AND `name` = '人类平民';
UPDATE `creature_template` SET `name` = '雌性风翼猎鹰' WHERE `entry` = 18963 AND `name` = '雌性狩猎风鹏';
UPDATE `creature_template` SET `name` = '风翼猎鹰' WHERE `entry` = 18996 AND `name` = '雄性狩猎风鹏';
UPDATE `creature_template` SET `name` = '多话的血精灵' WHERE `entry` = 19169 AND `name` = '血精灵平民';
UPDATE `creature_template` SET `name` = '斥侯马克哈' WHERE `entry` = 19265 AND `name` = '斥候玛克哈';
UPDATE `creature_template` SET `name` = '艾玛利安士兵' WHERE `entry` = 19266 AND `name` = '列兵伊玛里恩';
UPDATE `creature_template` SET `name` = '戴林·顽锤' WHERE `entry` = 19371 AND `name` = '达尔林·硬锤';
UPDATE `creature_template` SET `name` = '被吸取的相位捕猎者' WHERE `entry` = 19595 AND `name` = '乏力的相位猎手';
UPDATE `creature_template` SET `name` = '指挥官萨瑞尼斯的幻影' WHERE `entry` = 19938 AND `name` = '指挥官萨拉妮丝的影像';
UPDATE `creature_template` SET `name` = '『宝石吞咽者』波弗斯' WHERE `entry` = 20783 AND `name` = '掘钻者波弗斯';
UPDATE `creature_template` SET `name` = '恶魔技工祖坦' WHERE `entry` = 20785 AND `name` = '魔能工匠索尔坦';
UPDATE `creature_template` SET `name` = '古柏尔' WHERE `entry` = 20786 AND `name` = '古尔博';
UPDATE `creature_template` SET `name` = '弗古斯' WHERE `entry` = 20788 AND `name` = '弗尔高什';
UPDATE `creature_template` SET `name` = '愤怒使者拉兹泰拉西' WHERE `entry` = 20789 AND `name` = '天罚使者拉塔莱什';
UPDATE `creature_template` SET `name` = '疯狂的马拉弗斯' WHERE `entry` = 20790 AND `name` = '疯狂的玛尔弗斯';
UPDATE `creature_template` SET `name` = '不朽的索鲁斯' WHERE `entry` = 20888 AND `name` = '永恒者索鲁斯';
UPDATE `creature_template` SET `name` = '隐形塔巴克奖励' WHERE `entry` = 20982 AND `name` = '隐形塔布羊计数';
UPDATE `creature_template` SET `name` = '突变的法拉隆鞭笞者' WHERE `entry` = 20983 AND `name` = '变异的法兰伦鞭笞者';
UPDATE `creature_template` SET `name` = '现世的远古之神' WHERE `entry` = 22137 AND `name` = '被召唤的上古之神';
UPDATE `creature_template` SET `name` = '邪恶风暴堕落者' WHERE `entry` = 22217 AND `name` = '魔风腐蚀者';
UPDATE `creature_template` SET `name` = '女侍卫长利萨哈尔' WHERE `entry` = 22825 AND `name` = '里萨哈';
UPDATE `creature_template` SET `name` = '杜布理瑟王' WHERE `entry` = 22826 AND `name` = '多弗布鲁瑟国王';
UPDATE `creature_template` SET `name` = '『全知者』戈尔多隆' WHERE `entry` = 22827 AND `name` = '全视者格苟尔隆';
UPDATE `creature_template` SET `name` = '特罗费兹' WHERE `entry` = 22828 AND `name` = '特雷洛帕兹';
UPDATE `creature_template` SET `name` = '伟大的收集者' WHERE `entry` = 23333 AND `name` = '收集者';
UPDATE `creature_template` SET `name` = '茍达克·狙猎者' WHERE `entry` = 23486 AND `name` = '葛达克·猎枪';
UPDATE `creature_template` SET `name` = '艾尔文粉红伊莱克' WHERE `entry` = 23507 AND `name` = '艾尔文森林粉色雷象';
UPDATE `creature_template` SET `name` = '安·桑默思' WHERE `entry` = 23521 AND `name` = '安妮·萨莫斯';
UPDATE `creature_template` SET `name` = '卡特莱特老兄' WHERE `entry` = 23525 AND `name` = '卡特维特修士';
UPDATE `creature_template` SET `name` = '泰达希尔粉红伊莱克' WHERE `entry` = 23527 AND `name` = '泰达希尔粉色雷象';
UPDATE `creature_template` SET `name` = '蓝谜粉红伊莱克' WHERE `entry` = 23528 AND `name` = '秘蓝岛粉色雷象';
UPDATE `creature_template` SET `name` = '莫高雷粉红伊莱克' WHERE `entry` = 23529 AND `name` = '莫高雷粉色雷象';
UPDATE `creature_template` SET `name` = '提里斯法粉红伊莱克' WHERE `entry` = 23530 AND `name` = '提瑞斯法粉色雷象';
UPDATE `creature_template` SET `name` = '永歌粉红伊莱克' WHERE `entry` = 23531 AND `name` = '永歌森林粉色雷象';
UPDATE `creature_template` SET `name` = '感染瘟疫的掠龙部族成员' WHERE `entry` = 23564 AND `name` = '被感染的掠龙部族成员';
UPDATE `creature_template` SET `name` = '日触学徒' WHERE `entry` = 23606 AND `name` = '血精灵酿酒学徒';
UPDATE `creature_template` SET `name` = '斯克恩长矛手' WHERE `entry` = 23653 AND `name` = '蔑冬长矛手';
UPDATE `creature_template` SET `name` = '斯克恩碾骨者' WHERE `entry` = 23655 AND `name` = '蔑冬碾骨者';
UPDATE `creature_template` SET `name` = '斯克恩吟游诗人' WHERE `entry` = 23657 AND `name` = '蔑冬吟游诗人';
UPDATE `creature_template` SET `name` = '斯克恩预言者' WHERE `entry` = 23669 AND `name` = '蔑冬预言者';
UPDATE `creature_template` SET `name` = '斯克恩长者' WHERE `entry` = 23670 AND `name` = '蔑冬长者';
UPDATE `creature_template` SET `name` = '北方帐棚' WHERE `entry` = 23751 AND `name` = '北部帐篷';
UPDATE `creature_template` SET `name` = '东北方帐棚' WHERE `entry` = 23752 AND `name` = '东北部帐篷';
UPDATE `creature_template` SET `name` = '东方帐棚' WHERE `entry` = 23753 AND `name` = '东部帐篷';
UPDATE `creature_template` SET `name` = '亡灵瘟疫使者' WHERE `entry` = 23760 AND `name` = '亡灵药剂师';
UPDATE `creature_template` SET `name` = '祖阿曼 - 雄鹰神隐形人' WHERE `entry` = 23814 AND `name` = '祖阿曼 - 鹰神隐形人';
UPDATE `creature_template` SET `name` = '斯克恩防御者' WHERE `entry` = 24015 AND `name` = '蔑冬防御者';
UPDATE `creature_template` SET `name` = '自转及振荡作用目标' WHERE `entry` = 24108 AND `name` = '自动搅拌工具';
UPDATE `creature_template` SET `name` = '感染瘟疫的掠龙符文法师' WHERE `entry` = 24198 AND `name` = '被感染的掠龙符文法师';
UPDATE `creature_template` SET `name` = '掠龙维库囚犯' WHERE `entry` = 24284 AND `name` = '掠龙维库长老';
UPDATE `creature_template` SET `name` = '招待员杰森·古哈奇' WHERE `entry` = 24333 AND `name` = '杰森·古德哈彻';
UPDATE `creature_template` SET `name` = '葛罗卓克·猎狙者' WHERE `entry` = 24657 AND `name` = '高达克·枪猎';
UPDATE `creature_template` SET `name` = '哈剌敌方战斗员' WHERE `entry` = 24867 AND `name` = '哈兰敌方战斗人员';
UPDATE `creature_template` SET `name` = '诅咒教派瘟疫使者' WHERE `entry` = 24957 AND `name` = '诅咒教派药剂师';
UPDATE `creature_template` SET `name` = '船舱长哈伦宝利' WHERE `entry` = 25052 AND `name` = '厨师长哈鲁沃雷';
UPDATE `creature_template` SET `name` = '碾压者格尔基' WHERE `entry` = 25329 AND `name` = '歼灭者格雷克罗';
UPDATE `creature_template` SET `name` = '被囚禁的蓝玉巫师' WHERE `entry` = 25478 AND `name` = '被封印的蓝玉巫师';
UPDATE `creature_template` SET `name` = '考达拉鳞誓龙人' WHERE `entry` = 25717 AND `name` = '考达拉鳞誓龙兽';
UPDATE `creature_template` SET `name` = '艾胡恩' WHERE `entry` = 25740 AND `name` = '埃霍恩';
UPDATE `creature_template` SET `name` = '高阶上将『壳甲』乔瑞克' WHERE `entry` = 26081 AND `name` = '舰队司令“贝壳”约里克';
UPDATE `creature_template` SET `name` = '吞焰者大师' WHERE `entry` = 26113 AND `name` = '食焰大师';
UPDATE `creature_template` SET `name` = '异端水晶守卫' WHERE `entry` = 26166 AND `name` = '异教徒水晶卫士';
UPDATE `creature_template` SET `name` = '暮光冰法师' WHERE `entry` = 26222 AND `name` = '暮光冰术师';
UPDATE `creature_template` SET `name` = '暮光冰霜之刃' WHERE `entry` = 26223 AND `name` = '暮光霜刃战士';
UPDATE `creature_template` SET `name` = '食尸鬼折磨者' WHERE `entry` = 26621 AND `name` = '要塞折磨者';
UPDATE `creature_template` SET `name` = '银溪镇猎人' WHERE `entry` = 26679 AND `name` = '银溪镇猎户';
UPDATE `creature_template` SET `name` = '雪原徒工' WHERE `entry` = 26705 AND `name` = '冰原徒工';
UPDATE `creature_template` SET `name` = '拷问者里克拉夫' WHERE `entry` = 27209 AND `name` = '拷问者阿方斯';
UPDATE `creature_template` SET `name` = '博克西·栓旋者' WHERE `entry` = 27215 AND `name` = '波克希·博斯宾';
UPDATE `creature_template` SET `name` = '比索·迅提' WHERE `entry` = 27216 AND `name` = '比兹尔·奎利弗';
UPDATE `creature_template` SET `name` = '雪原狂战士' WHERE `entry` = 27278 AND `name` = '冰原狂战士';
UPDATE `creature_template` SET `name` = '雪原萨满祭司' WHERE `entry` = 27279 AND `name` = '冰原萨满祭司';
UPDATE `creature_template` SET `name` = '邪恶的执政官' WHERE `entry` = 27374 AND `name` = '邪恶执政官';
UPDATE `creature_template` SET `name` = '首席抄写员巴里加' WHERE `entry` = 27378 AND `name` = '首席抄写员基尼迪乌斯';
UPDATE `creature_template` SET `name` = '阿弗拉沙斯塔兹' WHERE `entry` = 27575 AND `name` = '德弗雷斯塔兹领主';
UPDATE `creature_template` SET `name` = '达卡莱瘟疫散播者' WHERE `entry` = 27941 AND `name` = '达卡莱天灾传播者';
UPDATE `creature_template` SET `name` = '新阿瓦隆平民' WHERE `entry` = 28559 AND `name` = '新阿瓦隆预备兵';
UPDATE `creature_template` SET `name` = '海文郡平民' WHERE `entry` = 28576 AND `name` = '海文郡预备兵';
UPDATE `creature_template` SET `name` = '海文郡平民' WHERE `entry` = 28577 AND `name` = '海文郡预备兵';
UPDATE `creature_template` SET `name` = '凋零的尸体' WHERE `entry` = 28641 AND `name` = '凋零的身体';
UPDATE `creature_template` SET `name` = '加斯汀·欧希克' WHERE `entry` = 28697 AND `name` = '迪墨菲·欧申克';
UPDATE `creature_template` SET `name` = '库格·铁腭' WHERE `entry` = 29072 AND `name` = '库格·铁颚';
UPDATE `creature_template` SET `name` = '雪盲信徒' WHERE `entry` = 29407 AND `name` = '雪盲崇拜者';
UPDATE `creature_template` SET `name` = '被释放的布伦希尔达人' WHERE `entry` = 29734 AND `name` = '被解救的布伦希尔达村民';
UPDATE `creature_template` SET `name` = '瘟疫漫步者' WHERE `entry` = 30283 AND `name` = '天灾漫步者';
UPDATE `creature_template` SET `name` = '沙迪斯长者' WHERE `entry` = 30348 AND `name` = '长者萨迪斯';
UPDATE `creature_template` SET `name` = '贝尔达克长者' WHERE `entry` = 30357 AND `name` = '长者贝尔达';
UPDATE `creature_template` SET `name` = '莫尔希长者' WHERE `entry` = 30358 AND `name` = '长者墨尔希';
UPDATE `creature_template` SET `name` = '法尔高长者' WHERE `entry` = 30359 AND `name` = '长者法迦尔';
UPDATE `creature_template` SET `name` = '诺尔索长者' WHERE `entry` = 30360 AND `name` = '长者诺塔尔';
UPDATE `creature_template` SET `name` = '杉德林长者' WHERE `entry` = 30362 AND `name` = '长者杉德雷';
UPDATE `creature_template` SET `name` = '索依姆长者' WHERE `entry` = 30363 AND `name` = '长者索伊姆';
UPDATE `creature_template` SET `name` = '阿尔普长者' WHERE `entry` = 30364 AND `name` = '雷吼长者';
UPDATE `creature_template` SET `name` = '瓦尼卡雅长者' WHERE `entry` = 30365 AND `name` = '长者瓦尼卡';
UPDATE `creature_template` SET `name` = '鲁纳罗长者' WHERE `entry` = 30367 AND `name` = '长者卢纳罗';
UPDATE `creature_template` SET `name` = '陶罗斯长者' WHERE `entry` = 30369 AND `name` = '长者陶鲁斯';
UPDATE `creature_template` SET `name` = '帕姆亚长者' WHERE `entry` = 30371 AND `name` = '长者帕姆亚';
UPDATE `creature_template` SET `name` = '胡瑞恩长者' WHERE `entry` = 30372 AND `name` = '长者伍雷恩';
UPDATE `creature_template` SET `name` = '天卫长者' WHERE `entry` = 30373 AND `name` = '天守长者';
UPDATE `creature_template` SET `name` = '慕拉可长者' WHERE `entry` = 30374 AND `name` = '长者穆拉克';
UPDATE `creature_template` SET `name` = '加坦长者' WHERE `entry` = 30531 AND `name` = '长者亚尔特恩';
UPDATE `creature_template` SET `name` = '讷金长者' WHERE `entry` = 30533 AND `name` = '长者努尔根';
UPDATE `creature_template` SET `name` = '奇里亚斯长者' WHERE `entry` = 30534 AND `name` = '长者基里亚斯';
UPDATE `creature_template` SET `name` = '由罗克长者' WHERE `entry` = 30535 AND `name` = '长者尤拉克';
UPDATE `creature_template` SET `name` = '伊加修长者' WHERE `entry` = 30536 AND `name` = '长者伊加苏';
UPDATE `creature_template` SET `name` = '欧汉兹长者' WHERE `entry` = 30537 AND `name` = '长者奥哈齐';
UPDATE `creature_template` SET `name` = '修干加达长者' WHERE `entry` = 30538 AND `name` = '长者库甘达加';
UPDATE `creature_template` SET `name` = '血腥的肉' WHERE `entry` = 31119 AND `name` = '血淋淋的肉';
UPDATE `creature_template` SET `name` = '堕落英雄之魂' WHERE `entry` = 32149 AND `name` = '陨落英雄之魂';
UPDATE `creature_template` SET `name` = '春日蒐集者' WHERE `entry` = 32798 AND `name` = '春季收集者';
UPDATE `creature_template` SET `name` = '春日收集者' WHERE `entry` = 32799 AND `name` = '春季收藏者';
UPDATE `creature_template` SET `name` = '贵族花园商贩' WHERE `entry` = 32836 AND `name` = '复活节小贩';
UPDATE `creature_template` SET `name` = '贵族花园商人' WHERE `entry` = 32837 AND `name` = '复活节商人';
UPDATE `creature_template` SET `name` = '索林姆' WHERE `entry` = 32865 AND `name` = '托里姆';
UPDATE `creature_template` SET `name` = '破钢者' WHERE `entry` = 32867 AND `name` = '断钢者';
UPDATE `creature_template` SET `name` = '『观察者』艾尔加隆' WHERE `entry` = 32871 AND `name` = '观察者奥尔加隆';
UPDATE `creature_template` SET `name` = '芙蕾雅' WHERE `entry` = 32906 AND `name` = '弗蕾亚';
UPDATE `creature_template` SET `name` = '烈焰战轮' WHERE `entry` = 33113 AND `name` = '烈焰巨兽';
UPDATE `creature_template` SET `name` = '『火炉之主』伊格尼司' WHERE `entry` = 33118 AND `name` = '掌炉者伊格尼斯';
UPDATE `creature_template` SET `name` = '锐鳞' WHERE `entry` = 33186 AND `name` = '锋鳞';
UPDATE `creature_template` SET `name` = '尤格萨伦' WHERE `entry` = 33288 AND `name` = '尤格-萨隆';
UPDATE `creature_template` SET `name` = '弥米伦' WHERE `entry` = 33350 AND `name` = '米米尔隆';
UPDATE `creature_template` SET `name` = '黑色战争狮鹫兽' WHERE `entry` = 33519 AND `name` = '黑色作战狮鹫';
UPDATE `creature_template` SET `name` = '达斯汀·范尔' WHERE `entry` = 33580 AND `name` = '达斯汀·维尔';
UPDATE `creature_template` SET `name` = '宾奇·亮轮' WHERE `entry` = 33586 AND `name` = '宾吉·明链';
UPDATE `creature_template` SET `name` = '约瑟夫·威尔森' WHERE `entry` = 33589 AND `name` = '约瑟弗·威尔森';
UPDATE `creature_template` SET `name` = '『铁锤』瑞卡' WHERE `entry` = 33591 AND `name` = '重锤蕾卡';
UPDATE `creature_template` SET `name` = '莫菈·迷雾行者' WHERE `entry` = 33595 AND `name` = '麦拉·迷雾行者';
UPDATE `creature_template` SET `name` = '默琳·幽径' WHERE `entry` = 33596 AND `name` = '麦琳·暗路';
UPDATE `creature_template` SET `name` = '布洛连·麦须' WHERE `entry` = 33599 AND `name` = '布罗雷·麦须';
UPDATE `creature_template` SET `name` = '瑟芮·雀歌' WHERE `entry` = 33600 AND `name` = '塞莉·雀歌';
UPDATE `creature_template` SET `name` = '艾尔卡·风暴啤酒' WHERE `entry` = 33601 AND `name` = '艾尔卡·雷酒';
UPDATE `creature_template` SET `name` = '鍊金术' WHERE `entry` = 33608 AND `name` = '炼金';
UPDATE `creature_template` SET `name` = '挖矿' WHERE `entry` = 33617 AND `name` = '采矿';
UPDATE `creature_template` SET `name` = '艾尔辛' WHERE `entry` = 33630 AND `name` = '埃尔辛';
UPDATE `creature_template` SET `name` = '巴瑞恩' WHERE `entry` = 33631 AND `name` = '巴利尔';
UPDATE `creature_template` SET `name` = '女附魔师安狄雅菈' WHERE `entry` = 33633 AND `name` = '附魔师安蒂亚拉';
UPDATE `creature_template` SET `name` = '工程师辛贝' WHERE `entry` = 33634 AND `name` = '工程师辛蓓';
UPDATE `creature_template` SET `name` = '丹瑞尔' WHERE `entry` = 33635 AND `name` = '戴恩瑞尔';
UPDATE `creature_template` SET `name` = '米拉莉丝' WHERE `entry` = 33636 AND `name` = '米拉丽丝';
UPDATE `creature_template` SET `name` = '植物学家爱莲拉' WHERE `entry` = 33639 AND `name` = '草药学家奥莱拉';
UPDATE `creature_template` SET `name` = '汉里尔' WHERE `entry` = 33640 AND `name` = '韩里尔';
UPDATE `creature_template` SET `name` = '石毁车工程师冲扳' WHERE `entry` = 33669 AND `name` = '攻城技师布拉斯特维奇';
UPDATE `creature_template` SET `name` = '鍊金师坎修' WHERE `entry` = 33674 AND `name` = '炼金师卡恩胡';
UPDATE `creature_template` SET `name` = '技师米希菈' WHERE `entry` = 33677 AND `name` = '技师米希拉';
UPDATE `creature_template` SET `name` = '吉吉雅' WHERE `entry` = 33678 AND `name` = '吉嘉';
UPDATE `creature_template` SET `name` = '柯瑞姆' WHERE `entry` = 33681 AND `name` = '库里姆';
UPDATE `creature_template` SET `name` = '织者艾欧雅' WHERE `entry` = 33684 AND `name` = '编织者欧尔';
UPDATE `creature_template` SET `name` = '湖畔钳嘴龟' WHERE `entry` = 33710 AND `name` = '湖水钳嘴龟';
UPDATE `creature_template` SET `name` = '染疫钳嘴龟' WHERE `entry` = 33711 AND `name` = '天灾钳嘴龟';
UPDATE `creature_template` SET `name` = '勘察员洛伦' WHERE `entry` = 33957 AND `name` = '勘探员罗尔伦';
UPDATE `creature_template` SET `name` = '熔炉傀儡' WHERE `entry` = 34085 AND `name` = '熔炉构造体';
UPDATE `creature_template` SET `name` = '孤儿监护员阿瑞雅' WHERE `entry` = 34365 AND `name` = '孤儿监护员艾蕊娅';
UPDATE `creature_template` SET `name` = '兴奋的人类灵魂' WHERE `entry` = 34435 AND `name` = '欢快的人类灵魂';
UPDATE `creature_template` SET `name` = '兴奋的被遗忘者灵魂' WHERE `entry` = 34476 AND `name` = '欢快的被遗忘者灵魂';
UPDATE `creature_template` SET `name` = '兴奋的兽人灵魂' WHERE `entry` = 34477 AND `name` = '欢快的兽人灵魂';
UPDATE `creature_template` SET `name` = '兴奋的矮人灵魂' WHERE `entry` = 34478 AND `name` = '欢快的矮人灵魂';
UPDATE `creature_template` SET `name` = '兴奋的夜精灵灵魂' WHERE `entry` = 34479 AND `name` = '欢快的暗夜精灵灵魂';
UPDATE `creature_template` SET `name` = '兴奋的牛头人灵魂' WHERE `entry` = 34480 AND `name` = '欢快的牛头人灵魂';
UPDATE `creature_template` SET `name` = '兴奋的地精灵魂' WHERE `entry` = 34481 AND `name` = '欢快的侏儒灵魂';
UPDATE `creature_template` SET `name` = '兴奋的血精灵灵魂' WHERE `entry` = 34483 AND `name` = '欢快的血精灵灵魂';
UPDATE `creature_template` SET `name` = '兴奋的德莱尼灵魂' WHERE `entry` = 34484 AND `name` = '欢快的德莱尼灵魂';
UPDATE `creature_template` SET `name` = '阿波尼·亮鬃' WHERE `entry` = 34526 AND `name` = '奥伯妮·亮鬃';
UPDATE `creature_template` SET `name` = '伊莉莎白·贝克·温斯洛' WHERE `entry` = 34645 AND `name` = '伊丽莎白·文斯洛';
UPDATE `creature_template` SET `name` = '丰年祭餐席女侍' WHERE `entry` = 34653 AND `name` = '盛宴餐桌女招待';
UPDATE `creature_template` SET `name` = '丰年祭盛宴女侍' WHERE `entry` = 34654 AND `name` = '盛宴大餐女招待';
UPDATE `creature_template` SET `name` = '葛列格里·塔波' WHERE `entry` = 34675 AND `name` = '格雷戈里·塔波';
UPDATE `creature_template` SET `name` = '艾萨克·爱勒顿' WHERE `entry` = 34676 AND `name` = '艾萨克·奥勒登';
UPDATE `creature_template` SET `name` = '迈尔斯·墨壺' WHERE `entry` = 34677 AND `name` = '米尔斯·斯坦迪什';
UPDATE `creature_template` SET `name` = '杜金·远野' WHERE `entry` = 34678 AND `name` = '多金·辽原';
UPDATE `creature_template` SET `name` = '法兰西斯·埃顿' WHERE `entry` = 34679 AND `name` = '弗朗西斯·伊顿';
UPDATE `creature_template` SET `name` = '艾坎巴·夏眠' WHERE `entry` = 34681 AND `name` = '伊卡内芭·落夏';
UPDATE `creature_template` SET `name` = '薇敏娜·霍贝克' WHERE `entry` = 34682 AND `name` = '威尔米娜·霍柏克';
UPDATE `creature_template` SET `name` = '萝丝·墨壺' WHERE `entry` = 34683 AND `name` = '罗丝·斯坦迪什';
UPDATE `creature_template` SET `name` = '拉荷·远野' WHERE `entry` = 34684 AND `name` = '拉哈·辽原';
UPDATE `creature_template` SET `name` = '达妮·劲草' WHERE `entry` = 34685 AND `name` = '达尔尼·深草';
UPDATE `creature_template` SET `name` = '凯特伦·铁壺' WHERE `entry` = 34708 AND `name` = '凯特琳·铁壶';
UPDATE `creature_template` SET `name` = '爱莲·摩尔' WHERE `entry` = 34710 AND `name` = '艾伦·摩尔';
UPDATE `creature_template` SET `name` = '玛丽·爱勒顿' WHERE `entry` = 34711 AND `name` = '玛丽·奥勒登';
UPDATE `creature_template` SET `name` = '萝贝塔·卡特' WHERE `entry` = 34712 AND `name` = '罗贝塔·卡特';
UPDATE `creature_template` SET `name` = '昂达尼·巨磨' WHERE `entry` = 34713 AND `name` = '昂丹尼';
UPDATE `creature_template` SET `name` = '玛哈拉·金麦' WHERE `entry` = 34714 AND `name` = '玛哈拉·金穗';
UPDATE `creature_template` SET `name` = '被俘虏的志士' WHERE `entry` = 34716 AND `name` = '被俘虏的候选者';
UPDATE `creature_template` SET `name` = '贾斯伯·摩尔' WHERE `entry` = 34744 AND `name` = '加斯帕·摩尔';
UPDATE `creature_template` SET `name` = '威廉·慕林' WHERE `entry` = 34768 AND `name` = '威廉·穆林';
UPDATE `creature_template` SET `name` = '『血渍』吉拉纳' WHERE `entry` = 34771 AND `name` = '身经百战的吉莱娜';
UPDATE `creature_template` SET `name` = '贾拉克瑟斯领主' WHERE `entry` = 34780 AND `name` = '加拉克苏斯大王';
UPDATE `creature_template` SET `name` = '伦妮莎·白枝' WHERE `entry` = 34783 AND `name` = '拉妮莎·白枝';
UPDATE `creature_template` SET `name` = '约翰·帆谷' WHERE `entry` = 34787 AND `name` = '约翰·瑞格斯戴尔';
UPDATE `creature_template` SET `name` = '亡颂者凯洛斯' WHERE `entry` = 34808 AND `name` = '亡语者卡罗斯';
UPDATE `creature_template` SET `name` = '科瓦迪尔劫夺者' WHERE `entry` = 34838 AND `name` = '克瓦迪尔掠夺者';
UPDATE `creature_template` SET `name` = '科瓦迪尔缚雾者' WHERE `entry` = 34839 AND `name` = '克瓦迪尔缚雾者';
UPDATE `creature_template` SET `name` = '被杀的托利克村民' WHERE `entry` = 34852 AND `name` = '被袭击的图亚里克村民';
UPDATE `creature_template` SET `name` = '娜拉希·雪曦' WHERE `entry` = 34880 AND `name` = '纳莱丝·晨雪';
UPDATE `creature_template` SET `name` = '高阶十字军艾德拉' WHERE `entry` = 34882 AND `name` = '高阶十字军艾德拉德';
UPDATE `creature_template` SET `name` = '科瓦迪尔鱼叉手' WHERE `entry` = 34907 AND `name` = '克瓦迪尔持戟者';
UPDATE `creature_template` SET `name` = '莎薇娜·识歌' WHERE `entry` = 34912 AND `name` = '萨雯妮娅·慧歌';
UPDATE `creature_template` SET `name` = '提洛斯·曦奔' WHERE `entry` = 34914 AND `name` = '泰罗斯·晨行者';
UPDATE `creature_template` SET `name` = '深地蛰猛巨虫' WHERE `entry` = 34920 AND `name` = '深土冰虫';
UPDATE `creature_template` SET `name` = '科瓦迪尔劫掠者' WHERE `entry` = 34947 AND `name` = '克瓦迪尔狂暴者';
UPDATE `creature_template` SET `name` = '『鲁莽』库尔' WHERE `entry` = 34956 AND `name` = '鲁莽的库尔';
UPDATE `creature_template` SET `name` = '唤雾者伊格瓦' WHERE `entry` = 34965 AND `name` = '唤雾者伊戈瓦尔';
UPDATE `creature_template` SET `name` = '多廷·赫鲁斯加' WHERE `entry` = 34980 AND `name` = '德罗丁·洛斯加尔';
UPDATE `creature_template` SET `name` = '『刀疤』欧诺夫' WHERE `entry` = 35012 AND `name` = '疤面者奥诺夫';
UPDATE `creature_template` SET `name` = '北海蛇颈龙' WHERE `entry` = 35060 AND `name` = '北海长尾鲨';
UPDATE `creature_template` SET `name` = '先知埃努' WHERE `entry` = 35073 AND `name` = '先知安努';
UPDATE `creature_template` SET `name` = '科瓦迪尔深海呼唤者' WHERE `entry` = 35092 AND `name` = '克瓦迪尔深渊呼唤者';
UPDATE `creature_template` SET `name` = '十字军银曦' WHERE `entry` = 35094 AND `name` = '北伐军战士希瓦多恩';
UPDATE `creature_template` SET `name` = '寇勒医生' WHERE `entry` = 35113 AND `name` = '科勒博士';
UPDATE `creature_template` SET `name` = '兴奋的达拉然灵魂' WHERE `entry` = 35256 AND `name` = '欢快的达拉然灵魂';
UPDATE `creature_template` SET `name` = '兴奋的奥多尔灵魂' WHERE `entry` = 35260 AND `name` = '欢快的奥尔多灵魂';
UPDATE `creature_template` SET `name` = '兴奋的占卜者灵魂' WHERE `entry` = 35261 AND `name` = '欢快的占星者灵魂';
UPDATE `creature_template` SET `name` = '丰年祭大桶' WHERE `entry` = 35337 AND `name` = '盛满食物的木桶';
UPDATE `creature_template` SET `name` = '丰年祭大桶' WHERE `entry` = 35338 AND `name` = '盛满食物的木桶';
UPDATE `creature_template` SET `name` = '丰年祭大桶' WHERE `entry` = 35340 AND `name` = '盛满食物的木桶';
UPDATE `creature_template` SET `name` = '丰年祭大桶' WHERE `entry` = 35341 AND `name` = '盛满食物的木桶';
UPDATE `creature_template` SET `name` = '丰年祭大桶' WHERE `entry` = 35342 AND `name` = '盛满食物的木桶';
UPDATE `creature_template` SET `name` = '丰年祭大桶' WHERE `entry` = 35343 AND `name` = '盛满食物的木桶';
UPDATE `creature_template` SET `name` = '瑟拉希·火刃' WHERE `entry` = 36208 AND `name` = '夏拉什·火刃';
UPDATE `creature_template` SET `name` = '贝拉戈·血拳' WHERE `entry` = 36273 AND `name` = '布拉贡·血拳';
UPDATE `creature_template` SET `name` = '药剂师胡默尔' WHERE `entry` = 36296 AND `name` = '药剂师汉摩尔';
UPDATE `creature_template` SET `name` = '大法师摩丹特·平影' WHERE `entry` = 36479 AND `name` = '大法师莫丹特·永影';
UPDATE `creature_template` SET `name` = '锻造大师加弗罗斯' WHERE `entry` = 36494 AND `name` = '熔炉之主加弗斯特';
UPDATE `creature_template` SET `name` = '布朗吉姆' WHERE `entry` = 36497 AND `name` = '布隆亚姆';
UPDATE `creature_template` SET `name` = '众魂吞噬者' WHERE `entry` = 36502 AND `name` = '噬魂者';
UPDATE `creature_template` SET `name` = '达洛斯·月枪' WHERE `entry` = 36506 AND `name` = '达罗斯·月矛';
UPDATE `creature_template` SET `name` = '艾尔瑞克·霍金斯' WHERE `entry` = 36517 AND `name` = '阿勒瑞克·霍克金斯';
UPDATE `creature_template` SET `name` = '玛洛嘉领主' WHERE `entry` = 36612 AND `name` = '玛洛加尔领主';
UPDATE `creature_template` SET `name` = '卡拉迪斯·亮矛' WHERE `entry` = 36624 AND `name` = '卡莱迪斯·亮矛';
UPDATE `creature_template` SET `name` = '脓肠' WHERE `entry` = 36626 AND `name` = '烂肠';
UPDATE `creature_template` SET `name` = '腐脸' WHERE `entry` = 36627 AND `name` = '腐面';
UPDATE `creature_template` SET `name` = '米拉连恩·日炎' WHERE `entry` = 36642 AND `name` = '麦雷昂·阳炎';
UPDATE `creature_template` SET `name` = '天谴领主提朗纽斯' WHERE `entry` = 36658 AND `name` = '天灾领主泰兰努斯';
UPDATE `creature_template` SET `name` = '秘法师泰巴林' WHERE `entry` = 36669 AND `name` = '奥术师泰拜林';
UPDATE `creature_template` SET `name` = '博学者哈索瑞尔' WHERE `entry` = 36670 AND `name` = '魔导师哈瑟尔';
UPDATE `creature_template` SET `name` = '联盟奴隸' WHERE `entry` = 36764 AND `name` = '联盟奴隶';
UPDATE `creature_template` SET `name` = '部落奴隸' WHERE `entry` = 36770 AND `name` = '部落奴隶';
UPDATE `creature_template` SET `name` = '白银誓盟密探' WHERE `entry` = 36774 AND `name` = '银色盟约密探';
UPDATE `creature_template` SET `name` = '辛德拉苟莎' WHERE `entry` = 36853 AND `name` = '辛达苟萨';
UPDATE `creature_template` SET `name` = '希瓦娜斯·风行者女士' WHERE `entry` = 36990 AND `name` = '希尔瓦娜斯·风行者';
UPDATE `creature_template` SET `name` = '珍娜·普劳德摩尔女士' WHERE `entry` = 36993 AND `name` = '吉安娜·普罗德摩尔';
UPDATE `creature_template` SET `name` = '大领主达瑞安·莫格莱尼' WHERE `entry` = 37120 AND `name` = '大领主达里安·莫格莱尼';
UPDATE `creature_template` SET `name` = '警探史内卜·凸栓' WHERE `entry` = 37172 AND `name` = '侦探斯奈普·滑栓';
UPDATE `creature_template` SET `name` = '王冠公司仆从' WHERE `entry` = 37214 AND `name` = '皇冠仆从';
UPDATE `creature_template` SET `name` = '珍娜·普劳德摩尔女士' WHERE `entry` = 37221 AND `name` = '吉安娜·普罗德摩尔';
UPDATE `creature_template` SET `name` = '希瓦娜斯·风行者女士' WHERE `entry` = 37223 AND `name` = '希尔瓦娜斯·风行者';
UPDATE `creature_template` SET `name` = '赫杜伦·亮翼' WHERE `entry` = 37527 AND `name` = '哈杜伦·明翼';
UPDATE `creature_template` SET `name` = '希瓦娜斯·风行者女士' WHERE `entry` = 37554 AND `name` = '希尔瓦娜斯·风行者';
UPDATE `creature_template` SET `name` = '马汀·维特斯' WHERE `entry` = 37591 AND `name` = '马丁·维克图斯';
UPDATE `creature_template` SET `name` = '葛刚·铁颅' WHERE `entry` = 37592 AND `name` = '戈库恩·铁颅';
UPDATE `creature_template` SET `name` = '希瓦娜斯·风行者女士' WHERE `entry` = 37596 AND `name` = '希尔瓦娜斯·风行者';
UPDATE `creature_template` SET `name` = '珍娜·普劳德摩尔女士' WHERE `entry` = 37597 AND `name` = '吉安娜·普罗德摩尔';
UPDATE `creature_template` SET `name` = '公共关系仲介商' WHERE `entry` = 37675 AND `name` = '公关专员';
UPDATE `creature_template` SET `name` = '学徒纳尔菲' WHERE `entry` = 37776 AND `name` = '学徒奈尔菲';
UPDATE `creature_template` SET `name` = '黑暗游侠洛拉伦' WHERE `entry` = 37779 AND `name` = '黑暗游侠萝拉兰';
UPDATE `creature_template` SET `name` = '黑暗游侠沃瑞' WHERE `entry` = 37780 AND `name` = '黑暗游侠沃蕾尔';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 37887 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '布瑞奇·盖兹' WHERE `entry` = 37904 AND `name` = '布雷泽·盖茨';
UPDATE `creature_template` SET `name` = '王冠公司暴徒' WHERE `entry` = 37917 AND `name` = '皇冠暴徒';
UPDATE `creature_template` SET `name` = '药剂师坎蒂斯·汤玛斯' WHERE `entry` = 37935 AND `name` = '药剂师坎迪丝·托马斯';
UPDATE `creature_template` SET `name` = '摩根·日炎' WHERE `entry` = 37936 AND `name` = '摩根·日芒';
UPDATE `creature_template` SET `name` = '王冠公司清洁工' WHERE `entry` = 37984 AND `name` = '皇冠清洁者';
UPDATE `creature_template` SET `name` = '王冠公司流氓' WHERE `entry` = 38006 AND `name` = '皇冠恶霸';
UPDATE `creature_template` SET `name` = '王冠公司密探' WHERE `entry` = 38016 AND `name` = '皇冠密探';
UPDATE `creature_template` SET `name` = '王冠公司洒水员' WHERE `entry` = 38023 AND `name` = '皇冠洒水者';
UPDATE `creature_template` SET `name` = '王冠公司部属' WHERE `entry` = 38030 AND `name` = '皇冠杂兵';
UPDATE `creature_template` SET `name` = '王冠公司喷洒者' WHERE `entry` = 38032 AND `name` = '皇冠喷水者';
UPDATE `creature_template` SET `name` = '化学货车' WHERE `entry` = 38035 AND `name` = '药剂车';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38039 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38040 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38041 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38042 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38043 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38044 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '丘比特·传播者' WHERE `entry` = 38045 AND `name` = '基维·Q·匹德菲特';
UPDATE `creature_template` SET `name` = '巡官史尼卜·凸栓' WHERE `entry` = 38066 AND `name` = '探员斯尼普·滑栓';
UPDATE `creature_template` SET `name` = '珍娜·普劳德摩尔女士' WHERE `entry` = 38160 AND `name` = '吉安娜·普罗德摩尔';
UPDATE `creature_template` SET `name` = '希瓦娜斯·风行者女士' WHERE `entry` = 38161 AND `name` = '希尔瓦娜斯·风行者';
UPDATE `creature_template` SET `name` = '珍娜·普劳德摩尔女士' WHERE `entry` = 38188 AND `name` = '吉安娜·普罗德摩尔';
UPDATE `creature_template` SET `name` = '希瓦娜斯·风行者女士' WHERE `entry` = 38189 AND `name` = '希尔瓦娜斯·风行者';
UPDATE `creature_template` SET `name` = '调查员菲赞·铜钉' WHERE `entry` = 38208 AND `name` = '调查员费岑·布莱斯塔克';
UPDATE `creature_template` SET `name` = '资浅警探' WHERE `entry` = 38295 AND `name` = '初级侦探';
UPDATE `creature_template` SET `name` = '玛莉恩·苏顿' WHERE `entry` = 38325 AND `name` = '玛丽恩·桑顿';
UPDATE `creature_template` SET `name` = '萝卡' WHERE `entry` = 38328 AND `name` = '洛卡';
UPDATE `creature_template` SET `name` = '柯尔克隆中尉' WHERE `entry` = 38491 AND `name` = '库卡隆将领';
UPDATE `creature_template` SET `name` = '破天者号中尉' WHERE `entry` = 38492 AND `name` = '破天号将领';
UPDATE `creature_template` SET `name` = '鍊金师雅卓安娜' WHERE `entry` = 38501 AND `name` = '采炼师阿德里安娜';
UPDATE `creature_template` SET `name` = '『捷巧』艾琳' WHERE `entry` = 38551 AND `name` = '敏捷的埃尔林';
UPDATE `creature_template` SET `name` = '瓦莉丝瑞雅·梦行者' WHERE `entry` = 38589 AND `name` = '踏梦者瓦莉瑟瑞娅';
UPDATE `creature_template` SET `name` = '海莱恩' WHERE `entry` = 39863 AND `name` = '海里昂';
UPDATE `creature_template` SET `name` = '埃雷恩军士' WHERE `entry` = 40102 AND `name` = '西溪驻军计数';
UPDATE `creature_template` SET `name` = '圣所守护者泽芮史卓莎' WHERE `entry` = 40429 AND `name` = '圣殿守卫赫蕾丝塔萨';

-- ---- 任务标题（quest_template.LogTitle + quest_template_locale.Title）724 条 ----

DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 960,'zhCN','正在冥想的安努' FROM `quest_template` WHERE `ID` = 960 AND `LogTitle` IN ('安努正在沉思','正在冥想的安努')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1227,'zhCN','邪铸之死！（高危险）' FROM `quest_template` WHERE `ID` = 1227 AND `LogTitle` IN ('消灭魔能锻造者！（高风险）','邪铸之死！（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1228,'zhCN','荣誉战斗：地下城（高危险）' FROM `quest_template` WHERE `ID` = 1228 AND `LogTitle` IN ('荣誉战斗：地下城（高风险）','荣誉战斗：地下城（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1229,'zhCN','荣誉之战：祖尔格拉布（高风险）' FROM `quest_template` WHERE `ID` = 1229 AND `LogTitle` IN ('荣誉战斗：祖尔格拉布（高风险）','荣誉之战：祖尔格拉布（高风险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1230,'zhCN','荣誉战斗：熔火之心（高危险）' FROM `quest_template` WHERE `ID` = 1230 AND `LogTitle` IN ('荣誉战斗：熔火之心（高风险）','荣誉战斗：熔火之心（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1231,'zhCN','荣誉战斗：奥妮克希亚（高危险）' FROM `quest_template` WHERE `ID` = 1231 AND `LogTitle` IN ('荣誉战斗：奥妮克希亚（高风险）','荣誉战斗：奥妮克希亚（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1232,'zhCN','荣誉战斗：黑翼之巢（高危险）' FROM `quest_template` WHERE `ID` = 1232 AND `LogTitle` IN ('荣誉战斗：黑翼之巢（高风险）','荣誉战斗：黑翼之巢（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1233,'zhCN','荣誉战斗：安其拉（高危险）' FROM `quest_template` WHERE `ID` = 1233 AND `LogTitle` IN ('荣誉战斗：安其拉（高风险）','荣誉战斗：安其拉（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1234,'zhCN','荣誉战斗：纳克萨玛斯（高危险）' FROM `quest_template` WHERE `ID` = 1234 AND `LogTitle` IN ('荣誉战斗：纳克萨玛斯（高风险）','荣誉战斗：纳克萨玛斯（高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1313,'zhCN','哨兵岭的药剂' FROM `quest_template` WHERE `ID` = 1313 AND `LogTitle` IN ('哨兵岭的药水','哨兵岭的药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1317,'zhCN','揭破密码' FROM `quest_template` WHERE `ID` = 1317 AND `LogTitle` IN ('破译密码','揭破密码')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1328,'zhCN','苔行蛛精通' FROM `quest_template` WHERE `ID` = 1328 AND `LogTitle` IN ('苔藓爬行者精通','苔行蛛精通')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1330,'zhCN','山狮精通' FROM `quest_template` WHERE `ID` = 1330 AND `LogTitle` IN ('山地狮精通','山狮精通')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1331,'zhCN','山狮精通 II' FROM `quest_template` WHERE `ID` = 1331 AND `LogTitle` IN ('山地狮精通 II','山狮精通 II')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1332,'zhCN','苔行蛛精通 II' FROM `quest_template` WHERE `ID` = 1332 AND `LogTitle` IN ('苔藓爬行者精通 II','苔行蛛精通 II')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1334,'zhCN','苔行蛛精通 III' FROM `quest_template` WHERE `ID` = 1334 AND `LogTitle` IN ('苔藓爬行者精通 III','苔行蛛精通 III')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1335,'zhCN','山狮精通 III' FROM `quest_template` WHERE `ID` = 1335 AND `LogTitle` IN ('山地狮精通 III','山狮精通 III')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1337,'zhCN','碧蓝矿脉突击' FROM `quest_template` WHERE `ID` = 1337 AND `LogTitle` IN ('碧蓝矿洞袭击','碧蓝矿脉突击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1342,'zhCN','爆炸性开支' FROM `quest_template` WHERE `ID` = 1342 AND `LogTitle` IN ('爆炸的开销','爆炸性开支')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1343,'zhCN','收复奈杉德农场' FROM `quest_template` WHERE `ID` = 1343 AND `LogTitle` IN ('夺回内桑德农场','收复奈杉德农场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1344,'zhCN','恐怖野兽' FROM `quest_template` WHERE `ID` = 1344 AND `LogTitle` IN ('骇人的野兽','恐怖野兽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1345,'zhCN','献给死者的花朵' FROM `quest_template` WHERE `ID` = 1345 AND `LogTitle` IN ('献给死者的花','献给死者的花朵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1346,'zhCN','与死者太近' FROM `quest_template` WHERE `ID` = 1346 AND `LogTitle` IN ('离死者太近','与死者太近')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1347,'zhCN','由内而外的腐烂' FROM `quest_template` WHERE `ID` = 1347 AND `LogTitle` IN ('里外皆腐','由内而外的腐烂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1349,'zhCN','持续的抱怨' FROM `quest_template` WHERE `ID` = 1349 AND `LogTitle` IN ('抱怨不休','持续的抱怨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1353,'zhCN','死者所记得的' FROM `quest_template` WHERE `ID` = 1353 AND `LogTitle` IN ('死者所铭记','死者所记得的')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1354,'zhCN','治疗的痛苦' FROM `quest_template` WHERE `ID` = 1354 AND `LogTitle` IN ('治愈之痛','治疗的痛苦')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1355,'zhCN','悲剧性的告别' FROM `quest_template` WHERE `ID` = 1355 AND `LogTitle` IN ('悲惨的告别','悲剧性的告别')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1357,'zhCN','银之礼物' FROM `quest_template` WHERE `ID` = 1357 AND `LogTitle` IN ('白银之礼','银之礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1377,'zhCN','在死亡的恐惧中' FROM `quest_template` WHERE `ID` = 1377 AND `LogTitle` IN ('惧于死亡','在死亡的恐惧中')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1379,'zhCN','敏感的递送' FROM `quest_template` WHERE `ID` = 1379 AND `LogTitle` IN ('机密投递','敏感的递送')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1401,'zhCN','最后的怜悯' FROM `quest_template` WHERE `ID` = 1401 AND `LogTitle` IN ('最后的仁慈','最后的怜悯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 5924,'zhCN','回应召唤' FROM `quest_template` WHERE `ID` = 5924 AND `LogTitle` IN ('响应召唤','回应召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 7788,'zhCN','击败入侵者!' FROM `quest_template` WHERE `ID` = 7788 AND `LogTitle` IN ('击败入侵者！ (PvP)','击败入侵者!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 7871,'zhCN','击败入侵者!' FROM `quest_template` WHERE `ID` = 7871 AND `LogTitle` IN ('击败入侵者！ (PvP)','击败入侵者!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 8378,'zhCN','军备物资' FROM `quest_template` WHERE `ID` = 8378 AND `LogTitle` IN ('军备之战','军备物资')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 8379,'zhCN','军备物资' FROM `quest_template` WHERE `ID` = 8379 AND `LogTitle` IN ('军备之战','军备物资')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 8382,'zhCN','军备物资' FROM `quest_template` WHERE `ID` = 8382 AND `LogTitle` IN ('军备之战','军备物资')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 8851,'zhCN','五枚荣誉徽章换取物资' FROM `quest_template` WHERE `ID` = 8851 AND `LogTitle` IN ('五部落荣誉徽章','五枚荣誉徽章换取物资')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 8931,'zhCN','公平的补偿' FROM `quest_template` WHERE `ID` = 8931 AND `LogTitle` IN ('小小的补偿','公平的补偿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 8935,'zhCN','公平的补偿' FROM `quest_template` WHERE `ID` = 8935 AND `LogTitle` IN ('小小的补偿','公平的补偿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 10494,'zhCN','公平的补偿' FROM `quest_template` WHERE `ID` = 10494 AND `LogTitle` IN ('小小的补偿','公平的补偿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 10495,'zhCN','公平的补偿' FROM `quest_template` WHERE `ID` = 10495 AND `LogTitle` IN ('小小的补偿','公平的补偿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 11321,'zhCN','有人说“纪念品”吗?' FROM `quest_template` WHERE `ID` = 11321 AND `LogTitle` IN ('刚才有人说“纪念品”？','有人说“纪念品”吗?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 11413,'zhCN','有人说“纪念品”吗?' FROM `quest_template` WHERE `ID` = 11413 AND `LogTitle` IN ('刚才有人说“纪念品”？','有人说“纪念品”吗?')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 11443,'zhCN','匕鞘湾潜水' FROM `quest_template` WHERE `ID` = 11443 AND `LogTitle` IN ('匕鞘湾潜水行动','匕鞘湾潜水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 11479,'zhCN','‘鸦腿’丹' FROM `quest_template` WHERE `ID` = 11479 AND `LogTitle` IN ('“火柴腿”丹','‘鸦腿’丹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 11510,'zhCN','‘史酷朵斯’' FROM `quest_template` WHERE `ID` = 11510 AND `LogTitle` IN ('斯库德','‘史酷朵斯’')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 11934,'zhCN','解放你的潜能' FROM `quest_template` WHERE `ID` = 11934 AND `LogTitle` IN ('发掘你的潜力','解放你的潜能')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 12135,'zhCN','“让火焰来吧!”' FROM `quest_template` WHERE `ID` = 12135 AND `LogTitle` IN ('“放火过来吧！”','“让火焰来吧!”')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 12139,'zhCN','“让火焰来吧!”' FROM `quest_template` WHERE `ID` = 12139 AND `LogTitle` IN ('“放火过来吧！”','“让火焰来吧!”')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 12195,'zhCN','意外的访客' FROM `quest_template` WHERE `ID` = 12195 AND `LogTitle` IN ('不速之“客”','意外的访客')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 12233,'zhCN','含泪播种' FROM `quest_template` WHERE `ID` = 12233 AND `LogTitle` IN ('处理种子','含泪播种')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 13203,'zhCN','冬幕节礼物' FROM `quest_template` WHERE `ID` = 13203 AND `LogTitle` IN ('冬幕节的礼物','冬幕节礼物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17000,'zhCN','被盗物资' FROM `quest_template` WHERE `ID` = 17000 AND `LogTitle` IN ('被盗的补给品','被盗物资')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17001,'zhCN','奢华订单' FROM `quest_template` WHERE `ID` = 17001 AND `LogTitle` IN ('奢华的订单','奢华订单')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17003,'zhCN','圆滑解决方案' FROM `quest_template` WHERE `ID` = 17003 AND `LogTitle` IN ('黏滑的溶液','圆滑解决方案')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17005,'zhCN','最后的纪念' FROM `quest_template` WHERE `ID` = 17005 AND `LogTitle` IN ('最后的遗物','最后的纪念')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17007,'zhCN','送货到湖畔镇' FROM `quest_template` WHERE `ID` = 17007 AND `LogTitle` IN ('送往湖畔镇','送货到湖畔镇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17008,'zhCN','夺回收获' FROM `quest_template` WHERE `ID` = 17008 AND `LogTitle` IN ('夺回收成','夺回收获')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17009,'zhCN','水下宝藏' FROM `quest_template` WHERE `ID` = 17009 AND `LogTitle` IN ('沉没的宝藏','水下宝藏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17011,'zhCN','河爪种族灭绝' FROM `quest_template` WHERE `ID` = 17011 AND `LogTitle` IN ('河爪豺狼人灭绝','河爪种族灭绝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17012,'zhCN','河爪种族灭绝' FROM `quest_template` WHERE `ID` = 17012 AND `LogTitle` IN ('河爪豺狼人灭绝','河爪种族灭绝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 17926,'zhCN','清理冬泉谷' FROM `quest_template` WHERE `ID` = 17926 AND `LogTitle` IN ('冬泉清洗','清理冬泉谷')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18018,'zhCN','枯木和荒芜' FROM `quest_template` WHERE `ID` = 18018 AND `LogTitle` IN ('木材与枯萎','枯木和荒芜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18019,'zhCN','驱散恶魔：驱除碧火' FROM `quest_template` WHERE `ID` = 18019 AND `LogTitle` IN ('恶魔驱散：驱除碧火','驱散恶魔：驱除碧火')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18030,'zhCN','瘟疫掠食者成灾' FROM `quest_template` WHERE `ID` = 18030 AND `LogTitle` IN ('瘟疫的掠食性害虫','瘟疫掠食者成灾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18034,'zhCN','横扫血色：魔法与力量' FROM `quest_template` WHERE `ID` = 18034 AND `LogTitle` IN ('血色清扫：魔法与力量','横扫血色：魔法与力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18036,'zhCN','干掉血色精英' FROM `quest_template` WHERE `ID` = 18036 AND `LogTitle` IN ('击溃血色精英','干掉血色精英')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18044,'zhCN','奎尔林斯的骚乱' FROM `quest_template` WHERE `ID` = 18044 AND `LogTitle` IN ('奎尔林斯的不安','奎尔林斯的骚乱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18045,'zhCN','奎尔林斯的灭亡' FROM `quest_template` WHERE `ID` = 18045 AND `LogTitle` IN ('地穴爬行者的灭亡','奎尔林斯的灭亡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18046,'zhCN','该死的饥饿' FROM `quest_template` WHERE `ID` = 18046 AND `LogTitle` IN ('被诅咒者的饥饿','该死的饥饿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18055,'zhCN','不死的威胁' FROM `quest_template` WHERE `ID` = 18055 AND `LogTitle` IN ('不朽的威胁','不死的威胁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18056,'zhCN','粘液化和准备战斗' FROM `quest_template` WHERE `ID` = 18056 AND `LogTitle` IN ('黏滑备战','粘液化和准备战斗')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18065,'zhCN','猩猩战争' FROM `quest_template` WHERE `ID` = 18065 AND `LogTitle` IN ('大猩猩战争','猩猩战争')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18090,'zhCN','雷加什的阴影' FROM `quest_template` WHERE `ID` = 18090 AND `LogTitle` IN ('雷加什之影','雷加什的阴影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18104,'zhCN','撕裂虫巢' FROM `quest_template` WHERE `ID` = 18104 AND `LogTitle` IN ('瓦解虫巢','撕裂虫巢')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18105,'zhCN','暮光之锤的阴影' FROM `quest_template` WHERE `ID` = 18105 AND `LogTitle` IN ('锤子之影','暮光之锤的阴影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18109,'zhCN','压制雷戈虫巢' FROM `quest_template` WHERE `ID` = 18109 AND `LogTitle` IN ('肃清雷加虫巢','压制雷戈虫巢')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18175,'zhCN','逃跑的那个' FROM `quest_template` WHERE `ID` = 18175 AND `LogTitle` IN ('逃之夭夭的那只','逃跑的那个')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 18179,'zhCN','返回莱玛' FROM `quest_template` WHERE `ID` = 18179 AND `LogTitle` IN ('回到莱玛身边','返回莱玛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 26035,'zhCN','野战医疗：灵纹绷带' FROM `quest_template` WHERE `ID` = 26035 AND `LogTitle` IN ('战地医师：灵纹绷带','野战医疗：灵纹绷带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 26053,'zhCN','調高熱量：魔铁锭' FROM `quest_template` WHERE `ID` = 26053 AND `LogTitle` IN ('加热：魔铁锭','調高熱量：魔铁锭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 41715,'zhCN','爆破科技' FROM `quest_template` WHERE `ID` = 41715 AND `LogTitle` IN ('拆除科技','爆破科技')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49977,'zhCN','守护者的誓言' FROM `quest_template` WHERE `ID` = 49977 AND `LogTitle` IN ('守护者誓约','守护者的誓言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49978,'zhCN','圣骑士的誓约' FROM `quest_template` WHERE `ID` = 49978 AND `LogTitle` IN ('圣殿骑士誓言','圣骑士的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49982,'zhCN','通灵日志' FROM `quest_template` WHERE `ID` = 49982 AND `LogTitle` IN ('死灵日志','通灵日志')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49983,'zhCN','烈焰法典' FROM `quest_template` WHERE `ID` = 49983 AND `LogTitle` IN ('火焰法典','烈焰法典')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49984,'zhCN','禁断论文' FROM `quest_template` WHERE `ID` = 49984 AND `LogTitle` IN ('禁忌论著','禁断论文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49985,'zhCN','工程学手册' FROM `quest_template` WHERE `ID` = 49985 AND `LogTitle` IN ('工程手册','工程学手册')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49990,'zhCN','古代石板' FROM `quest_template` WHERE `ID` = 49990 AND `LogTitle` IN ('古老石板','古代石板')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49991,'zhCN','部族卷轴' FROM `quest_template` WHERE `ID` = 49991 AND `LogTitle` IN ('部落卷轴','部族卷轴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 49992,'zhCN','神圣信函' FROM `quest_template` WHERE `ID` = 49992 AND `LogTitle` IN ('神圣信件','神圣信函')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51001,'zhCN','守护者的誓言' FROM `quest_template` WHERE `ID` = 51001 AND `LogTitle` IN ('守护者誓言','守护者的誓言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51002,'zhCN','圣骑士的誓约' FROM `quest_template` WHERE `ID` = 51002 AND `LogTitle` IN ('圣殿骑士誓约','圣骑士的誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51004,'zhCN','时空手稿' FROM `quest_template` WHERE `ID` = 51004 AND `LogTitle` IN ('时光手稿','时空手稿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51005,'zhCN','通灵日志' FROM `quest_template` WHERE `ID` = 51005 AND `LogTitle` IN ('死灵日志','通灵日志')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51007,'zhCN','禁断论文' FROM `quest_template` WHERE `ID` = 51007 AND `LogTitle` IN ('禁忌论著','禁断论文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51009,'zhCN','工程学手册' FROM `quest_template` WHERE `ID` = 51009 AND `LogTitle` IN ('工程手册','工程学手册')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51011,'zhCN','古代石板' FROM `quest_template` WHERE `ID` = 51011 AND `LogTitle` IN ('古老石板','古代石板')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 51012,'zhCN','猎人的使命' FROM `quest_template` WHERE `ID` = 51012 AND `LogTitle` IN ('猎手令状','猎人的使命')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 52001,'zhCN','猩红秘术' FROM `quest_template` WHERE `ID` = 52001 AND `LogTitle` IN ('猩红之术','猩红秘术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 52006,'zhCN','灵魂交汇' FROM `quest_template` WHERE `ID` = 52006 AND `LogTitle` IN ('灵魂沟通','灵魂交汇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 52009,'zhCN','荒野的呼唤' FROM `quest_template` WHERE `ID` = 52009 AND `LogTitle` IN ('荒野召唤','荒野的呼唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 52010,'zhCN','古代铭文' FROM `quest_template` WHERE `ID` = 52010 AND `LogTitle` IN ('古老符文','古代铭文')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 52016,'zhCN','先祖智慧' FROM `quest_template` WHERE `ID` = 52016 AND `LogTitle` IN ('祖先智慧','先祖智慧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53000,'zhCN','愤怒石板' FROM `quest_template` WHERE `ID` = 53000 AND `LogTitle` IN ('怒火石板','愤怒石板')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53001,'zhCN','深红卷轴' FROM `quest_template` WHERE `ID` = 53001 AND `LogTitle` IN ('猩红卷轴','深红卷轴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53004,'zhCN','守护者誓言' FROM `quest_template` WHERE `ID` = 53004 AND `LogTitle` IN ('守护者誓约','守护者誓言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53008,'zhCN','灼烧典籍' FROM `quest_template` WHERE `ID` = 53008 AND `LogTitle` IN ('灼烧之书','灼烧典籍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53013,'zhCN','神圣誓约' FROM `quest_template` WHERE `ID` = 53013 AND `LogTitle` IN ('神圣誓言','神圣誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53016,'zhCN','灵魂神器' FROM `quest_template` WHERE `ID` = 53016 AND `LogTitle` IN ('灵魂神像','灵魂神器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53017,'zhCN','审判官信函' FROM `quest_template` WHERE `ID` = 53017 AND `LogTitle` IN ('审判官的信件','审判官信函')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 53201,'zhCN','星图' FROM `quest_template` WHERE `ID` = 53201 AND `LogTitle` IN ('星辰图','星图')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 55100,'zhCN','灼烧典籍' FROM `quest_template` WHERE `ID` = 55100 AND `LogTitle` IN ('灼烧之书','灼烧典籍')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 55107,'zhCN','雷霆召唤' FROM `quest_template` WHERE `ID` = 55107 AND `LogTitle` IN ('雷霆呼唤','雷霆召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 55110,'zhCN','平原猎人指南' FROM `quest_template` WHERE `ID` = 55110 AND `LogTitle` IN ('平原猎手指南','平原猎人指南')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 80954,'zhCN','重生：战场' FROM `quest_template` WHERE `ID` = 80954 AND `LogTitle` IN ('转生：战场','重生：战场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 80955,'zhCN','威望：地下城' FROM `quest_template` WHERE `ID` = 80955 AND `LogTitle` IN ('转生：地下城','威望：地下城')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 80956,'zhCN','威望：开放世界' FROM `quest_template` WHERE `ID` = 80956 AND `LogTitle` IN ('转生：开放世界','威望：开放世界')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 81244,'zhCN','深入地下城' FROM `quest_template` WHERE `ID` = 81244 AND `LogTitle` IN ('地下城潜水','深入地下城')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 81245,'zhCN','深入英雄地下城' FROM `quest_template` WHERE `ID` = 81245 AND `LogTitle` IN ('英雄地下城潜水','深入英雄地下城')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 81246,'zhCN','深入史诗地下城' FROM `quest_template` WHERE `ID` = 81246 AND `LogTitle` IN ('史诗地下城潜水','深入史诗地下城')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 81255,'zhCN','主城围攻：雷霆崖之战' FROM `quest_template` WHERE `ID` = 81255 AND `LogTitle` IN ('城市围攻：雷霆崖之战','主城围攻：雷霆崖之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 88850,'zhCN','削减数量' FROM `quest_template` WHERE `ID` = 88850 AND `LogTitle` IN ('削减它们的数量','削减数量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 88870,'zhCN','向达斯维船长报告' FROM `quest_template` WHERE `ID` = 88870 AND `LogTitle` IN ('向暗幕队长复命','向达斯维船长报告')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 90005,'zhCN','经典战场 51-60 （胜利）' FROM `quest_template` WHERE `ID` = 90005 AND `LogTitle` IN ('经典战场 51-59（胜利）','经典战场 51-60 （胜利）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 90012,'zhCN','经典战场 51-60 （失败）' FROM `quest_template` WHERE `ID` = 90012 AND `LogTitle` IN ('经典战场 51-59（失败）','经典战场 51-60 （失败）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 90189,'zhCN','[随机经典地下城：英雄]' FROM `quest_template` WHERE `ID` = 90189 AND `LogTitle` IN ('经典随机英雄 60 (首次) [随机经典地下城英雄]','[随机经典地下城：英雄]')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 90191,'zhCN','经典随机 英雄 60 （第N次） [随机经典地下城英雄]' FROM `quest_template` WHERE `ID` = 90191 AND `LogTitle` IN ('经典随机英雄 60 (非首次) [随机经典地下城英雄]','经典随机 英雄 60 （第N次） [随机经典地下城英雄]')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 90209,'zhCN','经典随机 史诗 60 （第1次） [随机经典地下城史诗]' FROM `quest_template` WHERE `ID` = 90209 AND `LogTitle` IN ('经典随机史诗 60 (首次) [随机经典地下城史诗]','经典随机 史诗 60 （第1次） [随机经典地下城史诗]')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 90211,'zhCN','经典随机 史诗 60 （第N次） [随机经典地下城史诗]' FROM `quest_template` WHERE `ID` = 90211 AND `LogTitle` IN ('经典随机史诗 60 (非首次) [随机经典地下城史诗]','经典随机 史诗 60 （第N次） [随机经典地下城史诗]')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 100073,'zhCN','补给任务' FROM `quest_template` WHERE `ID` = 100073 AND `LogTitle` IN ('补给行动','补给任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 100074,'zhCN','内部的背叛' FROM `quest_template` WHERE `ID` = 100074 AND `LogTitle` IN ('内部背叛','内部的背叛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 100078,'zhCN','带领地下城队伍！' FROM `quest_template` WHERE `ID` = 100078 AND `LogTitle` IN ('领导地下城！','带领地下城队伍！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 100082,'zhCN','狼群之首' FROM `quest_template` WHERE `ID` = 100082 AND `LogTitle` IN ('群兽之首','狼群之首')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149179,'zhCN','晋升之路：黑暗之门' FROM `quest_template` WHERE `ID` = 149179 AND `LogTitle` IN ('飞升之路：黑暗之门','晋升之路：黑暗之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149181,'zhCN','晋升之路：试炼与挑战' FROM `quest_template` WHERE `ID` = 149181 AND `LogTitle` IN ('飞升之路：试炼与挑战','晋升之路：试炼与挑战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149182,'zhCN','晋升之路：试炼与挑战' FROM `quest_template` WHERE `ID` = 149182 AND `LogTitle` IN ('飞升之路：试炼与挑战','晋升之路：试炼与挑战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149185,'zhCN','晋升之路：神秘附魔品质' FROM `quest_template` WHERE `ID` = 149185 AND `LogTitle` IN ('飞升之路：神秘附魔品质','晋升之路：神秘附魔品质')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149186,'zhCN','晋升之路：满载而归' FROM `quest_template` WHERE `ID` = 149186 AND `LogTitle` IN ('飞升之路：满载','晋升之路：满载而归')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149187,'zhCN','晋升之路：激活神秘卷轴' FROM `quest_template` WHERE `ID` = 149187 AND `LogTitle` IN ('飞升之路：激活神秘卷轴','晋升之路：激活神秘卷轴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149188,'zhCN','晋升之路：重铸与神秘精华' FROM `quest_template` WHERE `ID` = 149188 AND `LogTitle` IN ('飞升之路：重铸与神秘萃取物','晋升之路：重铸与神秘精华')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 149189,'zhCN','晋升之路：神秘附魔收藏' FROM `quest_template` WHERE `ID` = 149189 AND `LogTitle` IN ('飞升之路：神秘附魔收藏','晋升之路：神秘附魔收藏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 170010,'zhCN','艾泽拉斯的威胁：瑟提斯' FROM `quest_template` WHERE `ID` = 170010 AND `LogTitle` IN ('对艾泽拉斯的威胁：塞蒂斯','艾泽拉斯的威胁：瑟提斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 170015,'zhCN','艾泽拉斯的威胁：泰拉尔' FROM `quest_template` WHERE `ID` = 170015 AND `LogTitle` IN ('对艾泽拉斯的威胁：泰拉尔','艾泽拉斯的威胁：泰拉尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175000,'zhCN','苍白之手的召唤' FROM `quest_template` WHERE `ID` = 175000 AND `LogTitle` IN ('苍白之境的召唤','苍白之手的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175001,'zhCN','贵族厅' FROM `quest_template` WHERE `ID` = 175001 AND `LogTitle` IN ('贵族议会','贵族厅')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175003,'zhCN','灰空正义' FROM `quest_template` WHERE `ID` = 175003 AND `LogTitle` IN ('格雷斯基的正义','灰空正义')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175004,'zhCN','阴谋笔记' FROM `quest_template` WHERE `ID` = 175004 AND `LogTitle` IN ('阴谋手记','阴谋笔记')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175005,'zhCN','信仰理想即是背叛理想' FROM `quest_template` WHERE `ID` = 175005 AND `LogTitle` IN ('信仰理想，便甘愿背叛它','信仰理想即是背叛理想')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175006,'zhCN','灰空的黑鸦' FROM `quest_template` WHERE `ID` = 175006 AND `LogTitle` IN ('格雷斯基的黑堡','灰空的黑鸦')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175007,'zhCN','伤口、疤痕与流血' FROM `quest_template` WHERE `ID` = 175007 AND `LogTitle` IN ('创伤、疤痕与流血','伤口、疤痕与流血')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175008,'zhCN','日渐短暂' FROM `quest_template` WHERE `ID` = 175008 AND `LogTitle` IN ('白昼渐短之时','日渐短暂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175009,'zhCN','援助邓舍尔' FROM `quest_template` WHERE `ID` = 175009 AND `LogTitle` IN ('驰援邓希尔','援助邓舍尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175010,'zhCN','国王大道之战' FROM `quest_template` WHERE `ID` = 175010 AND `LogTitle` IN ('王者大道之战','国王大道之战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175011,'zhCN','援助克雷斯特海恩' FROM `quest_template` WHERE `ID` = 175011 AND `LogTitle` IN ('驰援克雷斯特海恩','援助克雷斯特海恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175012,'zhCN','圣风悬空修道院' FROM `quest_template` WHERE `ID` = 175012 AND `LogTitle` IN ('悬空圣风修道院','圣风悬空修道院')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175014,'zhCN','圣风的十字军' FROM `quest_template` WHERE `ID` = 175014 AND `LogTitle` IN ('圣风十字军','圣风的十字军')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175015,'zhCN','污坑净化' FROM `quest_template` WHERE `ID` = 175015 AND `LogTitle` IN ('肃清污坑','污坑净化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175016,'zhCN','污坑 cleansing' FROM `quest_template` WHERE `ID` = 175016 AND `LogTitle` IN ('净化污坑','污坑 cleansing')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175017,'zhCN','污秽之王之死' FROM `quest_template` WHERE `ID` = 175017 AND `LogTitle` IN ('污坑之王必须死','污秽之王之死')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175018,'zhCN','路边暴力' FROM `quest_template` WHERE `ID` = 175018 AND `LogTitle` IN ('路旁的暴行','路边暴力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175019,'zhCN','北方之剑' FROM `quest_template` WHERE `ID` = 175019 AND `LogTitle` IN ('北境之剑','北方之剑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175020,'zhCN','从影牙下来' FROM `quest_template` WHERE `ID` = 175020 AND `LogTitle` IN ('自影井而下','从影牙下来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175021,'zhCN','钩草疗伤' FROM `quest_template` WHERE `ID` = 175021 AND `LogTitle` IN ('为伤者采钩草','钩草疗伤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175022,'zhCN','白手套恶作剧' FROM `quest_template` WHERE `ID` = 175022 AND `LogTitle` IN ('白手套的恶作剧','白手套恶作剧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175023,'zhCN','矿井隐藏的秘密' FROM `quest_template` WHERE `ID` = 175023 AND `LogTitle` IN ('矿洞深处的秘密','矿井隐藏的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175024,'zhCN','女巫的援助' FROM `quest_template` WHERE `ID` = 175024 AND `LogTitle` IN ('女巫之助','女巫的援助')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175025,'zhCN','精灵之尘' FROM `quest_template` WHERE `ID` = 175025 AND `LogTitle` IN ('妖精之尘','精灵之尘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175026,'zhCN','安抚内心豺狼人' FROM `quest_template` WHERE `ID` = 175026 AND `LogTitle` IN ('驯服内心豺狼','安抚内心豺狼人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175028,'zhCN','邓舍尔招牌派' FROM `quest_template` WHERE `ID` = 175028 AND `LogTitle` IN ('邓希尔招牌馅饼','邓舍尔招牌派')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175029,'zhCN','从谷物到面粉' FROM `quest_template` WHERE `ID` = 175029 AND `LogTitle` IN ('谷粒成粉','从谷物到面粉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175030,'zhCN','从田地到餐桌' FROM `quest_template` WHERE `ID` = 175030 AND `LogTitle` IN ('田间到餐桌','从田地到餐桌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175031,'zhCN','甜蜜，甜蜜的耐心' FROM `quest_template` WHERE `ID` = 175031 AND `LogTitle` IN ('甜蜜的耐心','甜蜜，甜蜜的耐心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175032,'zhCN','丢失的护身符' FROM `quest_template` WHERE `ID` = 175032 AND `LogTitle` IN ('遗失的徽章','丢失的护身符')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175033,'zhCN','运往天堂的货物' FROM `quest_template` WHERE `ID` = 175033 AND `LogTitle` IN ('送往天堂的货物','运往天堂的货物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175034,'zhCN','熊类肆虐' FROM `quest_template` WHERE `ID` = 175034 AND `LogTitle` IN ('熊群暴走','熊类肆虐')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175036,'zhCN','埃尔德梅恩洞穴' FROM `quest_template` WHERE `ID` = 175036 AND `LogTitle` IN ('艾尔德梅因洞窟','埃尔德梅恩洞穴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175037,'zhCN','伊尔迪尔力量试炼' FROM `quest_template` WHERE `ID` = 175037 AND `LogTitle` IN ('艾尔迪尔的力量试炼','伊尔迪尔力量试炼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175038,'zhCN','悬赏人头' FROM `quest_template` WHERE `ID` = 175038 AND `LogTitle` IN ('人头的代价','悬赏人头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175040,'zhCN','无谓的死亡，破碎的心' FROM `quest_template` WHERE `ID` = 175040 AND `LogTitle` IN ('死得无谓，心已破碎','无谓的死亡，破碎的心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175041,'zhCN','没有父母应该埋葬他们的孩子' FROM `quest_template` WHERE `ID` = 175041 AND `LogTitle` IN ('不该白发人送黑发人','没有父母应该埋葬他们的孩子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175042,'zhCN','下方的噪音' FROM `quest_template` WHERE `ID` = 175042 AND `LogTitle` IN ('地下异响','下方的噪音')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175043,'zhCN','不惜一切代价' FROM `quest_template` WHERE `ID` = 175043 AND `LogTitle` IN ('不计任何代价','不惜一切代价')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175044,'zhCN','歌唱女巫' FROM `quest_template` WHERE `ID` = 175044 AND `LogTitle` IN ('歌唱的女巫','歌唱女巫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175047,'zhCN','清理渡口' FROM `quest_template` WHERE `ID` = 175047 AND `LogTitle` IN ('清剿渡口','清理渡口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175048,'zhCN','面纱消逝之处' FROM `quest_template` WHERE `ID` = 175048 AND `LogTitle` IN ('帷幕渐薄之处','面纱消逝之处')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175049,'zhCN','鲜血与责任' FROM `quest_template` WHERE `ID` = 175049 AND `LogTitle` IN ('血与职责','鲜血与责任')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175050,'zhCN','牺牲的象征' FROM `quest_template` WHERE `ID` = 175050 AND `LogTitle` IN ('牺牲的凭证','牺牲的象征')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175051,'zhCN','夺回国王大道' FROM `quest_template` WHERE `ID` = 175051 AND `LogTitle` IN ('夺回王者大道','夺回国王大道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175052,'zhCN','祖拉蒙达之牙' FROM `quest_template` WHERE `ID` = 175052 AND `LogTitle` IN ('祖拉蒙达之獠','祖拉蒙达之牙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175053,'zhCN','巨魔的残酷怜悯' FROM `quest_template` WHERE `ID` = 175053 AND `LogTitle` IN ('巨魔的残酷仁慈','巨魔的残酷怜悯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175055,'zhCN','瞭望塔中的庇护' FROM `quest_template` WHERE `ID` = 175055 AND `LogTitle` IN ('哨塔中的庇护','瞭望塔中的庇护')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175059,'zhCN','指引霜鬃之手' FROM `quest_template` WHERE `ID` = 175059 AND `LogTitle` IN ('操纵霜鬃的黑手','指引霜鬃之手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175061,'zhCN','斯卡伊登村' FROM `quest_template` WHERE `ID` = 175061 AND `LogTitle` IN ('斯凯德恩村','斯卡伊登村')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175064,'zhCN','狮鹫开胃菜' FROM `quest_template` WHERE `ID` = 175064 AND `LogTitle` IN ('狮鹫的开胃菜','狮鹫开胃菜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175066,'zhCN','乘着达尔恩之翼' FROM `quest_template` WHERE `ID` = 175066 AND `LogTitle` IN ('乘达恩之翼','乘着达尔恩之翼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175067,'zhCN','她的黑暗日子' FROM `quest_template` WHERE `ID` = 175067 AND `LogTitle` IN ('她的至暗时刻','她的黑暗日子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175068,'zhCN','鱼人血的代价' FROM `quest_template` WHERE `ID` = 175068 AND `LogTitle` IN ('以鱼人之血为代价','鱼人血的代价')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175070,'zhCN','狗头人血的代价' FROM `quest_template` WHERE `ID` = 175070 AND `LogTitle` IN ('以狗头人之血为代价','狗头人血的代价')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175072,'zhCN','那个怪物，我丈夫' FROM `quest_template` WHERE `ID` = 175072 AND `LogTitle` IN ('那个怪物，我的丈夫','那个怪物，我丈夫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175073,'zhCN','灰空的奶酪拼盘' FROM `quest_template` WHERE `ID` = 175073 AND `LogTitle` IN ('格雷斯基的奶酪拼盘','灰空的奶酪拼盘')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175074,'zhCN','风拂牛奶' FROM `quest_template` WHERE `ID` = 175074 AND `LogTitle` IN ('风袭鲜奶','风拂牛奶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175075,'zhCN','风拂霉菌' FROM `quest_template` WHERE `ID` = 175075 AND `LogTitle` IN ('风袭霉菌','风拂霉菌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175077,'zhCN','风拂头狼' FROM `quest_template` WHERE `ID` = 175077 AND `LogTitle` IN ('风袭头狼','风拂头狼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175078,'zhCN','阿拉塞尔营地' FROM `quest_template` WHERE `ID` = 175078 AND `LogTitle` IN ('阿拉塞尔的营地','阿拉塞尔营地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175079,'zhCN','宽广慷慨的背脊' FROM `quest_template` WHERE `ID` = 175079 AND `LogTitle` IN ('宽厚的后背','宽广慷慨的背脊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175082,'zhCN','牦牛狩猎' FROM `quest_template` WHERE `ID` = 175082 AND `LogTitle` IN ('猎取牦牛','牦牛狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175083,'zhCN','别向精灵求教' FROM `quest_template` WHERE `ID` = 175083 AND `LogTitle` IN ('莫向精灵求忠告','别向精灵求教')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175084,'zhCN','来自泉水的双耳瓶' FROM `quest_template` WHERE `ID` = 175084 AND `LogTitle` IN ('泉中陶瓮','来自泉水的双耳瓶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175085,'zhCN','严酷的教训' FROM `quest_template` WHERE `ID` = 175085 AND `LogTitle` IN ('残酷的一课','严酷的教训')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175086,'zhCN','凯瑞玻的阴影' FROM `quest_template` WHERE `ID` = 175086 AND `LogTitle` IN ('凯雷博尔的阴影','凯瑞玻的阴影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175087,'zhCN','卡拉波的三人' FROM `quest_template` WHERE `ID` = 175087 AND `LogTitle` IN ('凯雷博尔三害','卡拉波的三人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175088,'zhCN','凯瑞玻的纽带' FROM `quest_template` WHERE `ID` = 175088 AND `LogTitle` IN ('凯雷博尔的黏合剂','凯瑞玻的纽带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175089,'zhCN','暗井伏击' FROM `quest_template` WHERE `ID` = 175089 AND `LogTitle` IN ('影井伏击','暗井伏击')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175090,'zhCN','及时避免悲剧' FROM `quest_template` WHERE `ID` = 175090 AND `LogTitle` IN ('及时阻止悲剧','及时避免悲剧')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175091,'zhCN','号角吹响之时' FROM `quest_template` WHERE `ID` = 175091 AND `LogTitle` IN ('号角响起之时','号角吹响之时')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175093,'zhCN','通知领主' FROM `quest_template` WHERE `ID` = 175093 AND `LogTitle` IN ('通知参议员','通知领主')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175094,'zhCN','潜伏在树林中的危险' FROM `quest_template` WHERE `ID` = 175094 AND `LogTitle` IN ('林中潜伏的危机','潜伏在树林中的危险')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175095,'zhCN','贝洛莱特精灵' FROM `quest_template` WHERE `ID` = 175095 AND `LogTitle` IN ('贝洛莱特妖精','贝洛莱特精灵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175096,'zhCN','不易平息的愤怒' FROM `quest_template` WHERE `ID` = 175096 AND `LogTitle` IN ('难平的怒火','不易平息的愤怒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175097,'zhCN','他们只能用生命偿还的债务' FROM `quest_template` WHERE `ID` = 175097 AND `LogTitle` IN ('以命偿债','他们只能用生命偿还的债务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175098,'zhCN','给树妖的琥珀' FROM `quest_template` WHERE `ID` = 175098 AND `LogTitle` IN ('树妖的琥珀','给树妖的琥珀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175099,'zhCN','一切都是分心' FROM `quest_template` WHERE `ID` = 175099 AND `LogTitle` IN ('全是障眼法','一切都是分心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175100,'zhCN','艾尔达亚之厅' FROM `quest_template` WHERE `ID` = 175100 AND `LogTitle` IN ('厄尔达娅之厅','艾尔达亚之厅')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175101,'zhCN','大使馆内的邪教' FROM `quest_template` WHERE `ID` = 175101 AND `LogTitle` IN ('使馆内的教派','大使馆内的邪教')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175102,'zhCN','邪教族长' FROM `quest_template` WHERE `ID` = 175102 AND `LogTitle` IN ('教派族长','邪教族长')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175103,'zhCN','新开始的神圣种子' FROM `quest_template` WHERE `ID` = 175103 AND `LogTitle` IN ('新生的祝福之种','新开始的神圣种子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175104,'zhCN','我们从森林中获取的东西' FROM `quest_template` WHERE `ID` = 175104 AND `LogTitle` IN ('取自林间之物','我们从森林中获取的东西')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175106,'zhCN','桥下的敌人' FROM `quest_template` WHERE `ID` = 175106 AND `LogTitle` IN ('桥下之敌','桥下的敌人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175107,'zhCN','岩碎之灾' FROM `quest_template` WHERE `ID` = 175107 AND `LogTitle` IN ('碎岩之劫','岩碎之灾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175108,'zhCN','那些逃离的人' FROM `quest_template` WHERE `ID` = 175108 AND `LogTitle` IN ('逃亡之人','那些逃离的人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175110,'zhCN','那个命运之夜' FROM `quest_template` WHERE `ID` = 175110 AND `LogTitle` IN ('那个宿命之夜','那个命运之夜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175111,'zhCN','劳瑞林和泰尔佩里昂' FROM `quest_template` WHERE `ID` = 175111 AND `LogTitle` IN ('劳瑞林与泰尔佩里昂','劳瑞林和泰尔佩里昂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175112,'zhCN','来自布雷卡格高地的艾尔迪尔' FROM `quest_template` WHERE `ID` = 175112 AND `LogTitle` IN ('布赖卡格高地的艾尔迪尔','来自布雷卡格高地的艾尔迪尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175113,'zhCN','布雷卡格高地瞭望塔' FROM `quest_template` WHERE `ID` = 175113 AND `LogTitle` IN ('布赖卡格高地哨塔','布雷卡格高地瞭望塔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175114,'zhCN','酋长赛达恩' FROM `quest_template` WHERE `ID` = 175114 AND `LogTitle` IN ('赛达恩酋长','酋长赛达恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175116,'zhCN','我噩梦中的女巫' FROM `quest_template` WHERE `ID` = 175116 AND `LogTitle` IN ('我梦魇中的女巫','我噩梦中的女巫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175117,'zhCN','贝埃尔斯卡达的艾尔迪尔' FROM `quest_template` WHERE `ID` = 175117 AND `LogTitle` IN ('巴列斯卡达的艾尔迪尔','贝埃尔斯卡达的艾尔迪尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175118,'zhCN','叛逆女巫' FROM `quest_template` WHERE `ID` = 175118 AND `LogTitle` IN ('叛离的女巫','叛逆女巫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175119,'zhCN','摩根薇娜的沉默者' FROM `quest_template` WHERE `ID` = 175119 AND `LogTitle` IN ('摩根娜的寂静者','摩根薇娜的沉默者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175121,'zhCN','渡鸦之死' FROM `quest_template` WHERE `ID` = 175121 AND `LogTitle` IN ('白嘴鸦必须死','渡鸦之死')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175122,'zhCN','塞蕾妮亚的最后一咬' FROM `quest_template` WHERE `ID` = 175122 AND `LogTitle` IN ('塞伦娅的最后一口','塞蕾妮亚的最后一咬')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175123,'zhCN','死后的忏悔' FROM `quest_template` WHERE `ID` = 175123 AND `LogTitle` IN ('身后忏悔','死后的忏悔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175124,'zhCN','那场并未发生的刺杀' FROM `quest_template` WHERE `ID` = 175124 AND `LogTitle` IN ('未遂的暗杀','那场并未发生的刺杀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175125,'zhCN','女巫之母的魔法书' FROM `quest_template` WHERE `ID` = 175125 AND `LogTitle` IN ('巫母的魔典','女巫之母的魔法书')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175126,'zhCN','暗影骨渊' FROM `quest_template` WHERE `ID` = 175126 AND `LogTitle` IN ('影骨深渊','暗影骨渊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175129,'zhCN','羽鳞鱼人' FROM `quest_template` WHERE `ID` = 175129 AND `LogTitle` IN ('刺鳞鱼人','羽鳞鱼人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175130,'zhCN','变异鱼人羽刺' FROM `quest_template` WHERE `ID` = 175130 AND `LogTitle` IN ('变异鱼人棘刺','变异鱼人羽刺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175132,'zhCN','一封加密的信息' FROM `quest_template` WHERE `ID` = 175132 AND `LogTitle` IN ('加密的讯息','一封加密的信息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175133,'zhCN','毛茸茸的骄傲' FROM `quest_template` WHERE `ID` = 175133 AND `LogTitle` IN ('牦牛之傲','毛茸茸的骄傲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175134,'zhCN','解渴' FROM `quest_template` WHERE `ID` = 175134 AND `LogTitle` IN ('一解干渴','解渴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175135,'zhCN','破译密码' FROM `quest_template` WHERE `ID` = 175135 AND `LogTitle` IN ('破译密文','破译密码')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175137,'zhCN','奉将军之命' FROM `quest_template` WHERE `ID` = 175137 AND `LogTitle` IN ('在将军麾下','奉将军之命')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175138,'zhCN','援助大天线前哨' FROM `quest_template` WHERE `ID` = 175138 AND `LogTitle` IN ('援助麦坦泰纳前哨','援助大天线前哨')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175139,'zhCN','深铁中转站的外层水晶' FROM `quest_template` WHERE `ID` = 175139 AND `LogTitle` IN ('矿道地铁外层水晶','深铁中转站的外层水晶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175140,'zhCN','大天线车站警报！' FROM `quest_template` WHERE `ID` = 175140 AND `LogTitle` IN ('麦坦泰纳站警报！','大天线车站警报！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175143,'zhCN','警告！击杀！' FROM `quest_template` WHERE `ID` = 175143 AND `LogTitle` IN ('警告！杀戮！','警告！击杀！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175145,'zhCN','慷慨与责任' FROM `quest_template` WHERE `ID` = 175145 AND `LogTitle` IN ('慷慨与职责','慷慨与责任')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175147,'zhCN','用鲜血染红白雪' FROM `quest_template` WHERE `ID` = 175147 AND `LogTitle` IN ('让雪地染满他们的血','用鲜血染红白雪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175151,'zhCN','部落干涉' FROM `quest_template` WHERE `ID` = 175151 AND `LogTitle` IN ('部落插手','部落干涉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175152,'zhCN','冬之路' FROM `quest_template` WHERE `ID` = 175152 AND `LogTitle` IN ('寒冬之路','冬之路')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175153,'zhCN','被遗忘的祭坛' FROM `quest_template` WHERE `ID` = 175153 AND `LogTitle` IN ('几近遗忘的祭坛','被遗忘的祭坛')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175157,'zhCN','噬骨巨魔' FROM `quest_template` WHERE `ID` = 175157 AND `LogTitle` IN ('噬骨者巨魔','噬骨巨魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175158,'zhCN','噬骨巨魔' FROM `quest_template` WHERE `ID` = 175158 AND `LogTitle` IN ('噬骨者巨魔','噬骨巨魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175159,'zhCN','安祖拉克的亡灵术' FROM `quest_template` WHERE `ID` = 175159 AND `LogTitle` IN ('安祖拉克之坏死','安祖拉克的亡灵术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175160,'zhCN','安祖拉克的坏死' FROM `quest_template` WHERE `ID` = 175160 AND `LogTitle` IN ('安祖拉克之坏死','安祖拉克的坏死')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175161,'zhCN','百张嘴待哺' FROM `quest_template` WHERE `ID` = 175161 AND `LogTitle` IN ('百口待哺','百张嘴待哺')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175162,'zhCN','一个"智能"蒸汽坦克？' FROM `quest_template` WHERE `ID` = 175162 AND `LogTitle` IN ('“智能”蒸汽坦克？','一个"智能"蒸汽坦克？')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175163,'zhCN','一切皆循环' FROM `quest_template` WHERE `ID` = 175163 AND `LogTitle` IN ('凡转动之物皆如此','一切皆循环')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175164,'zhCN','安德拉斯的什一税' FROM `quest_template` WHERE `ID` = 175164 AND `LogTitle` IN ('安德拉斯特的贡赋','安德拉斯的什一税')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175165,'zhCN','旗帜钓鱼' FROM `quest_template` WHERE `ID` = 175165 AND `LogTitle` IN ('插旗垂钓','旗帜钓鱼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175166,'zhCN','英雄的葬礼' FROM `quest_template` WHERE `ID` = 175166 AND `LogTitle` IN ('勇士之葬','英雄的葬礼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175168,'zhCN','信仰的飞跃' FROM `quest_template` WHERE `ID` = 175168 AND `LogTitle` IN ('信仰之跃','信仰的飞跃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175169,'zhCN','信仰的飞跃' FROM `quest_template` WHERE `ID` = 175169 AND `LogTitle` IN ('信仰之跃','信仰的飞跃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175170,'zhCN','死者的尊严' FROM `quest_template` WHERE `ID` = 175170 AND `LogTitle` IN ('逝者的尊严','死者的尊严')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175171,'zhCN','死者的尊严' FROM `quest_template` WHERE `ID` = 175171 AND `LogTitle` IN ('逝者的尊严','死者的尊严')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175172,'zhCN','葬礼掠夺者' FROM `quest_template` WHERE `ID` = 175172 AND `LogTitle` IN ('墓地劫掠者','葬礼掠夺者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175173,'zhCN','葬礼掠夺者' FROM `quest_template` WHERE `ID` = 175173 AND `LogTitle` IN ('墓地劫掠者','葬礼掠夺者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175174,'zhCN','百年传统' FROM `quest_template` WHERE `ID` = 175174 AND `LogTitle` IN ('百年传承','百年传统')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175175,'zhCN','百年传统' FROM `quest_template` WHERE `ID` = 175175 AND `LogTitle` IN ('百年传承','百年传统')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175176,'zhCN','霜之 cohort' FROM `quest_template` WHERE `ID` = 175176 AND `LogTitle` IN ('寒霜之群','霜之 cohort')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175177,'zhCN','木材供奉' FROM `quest_template` WHERE `ID` = 175177 AND `LogTitle` IN ('木柴之祭','木材供奉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175181,'zhCN','会众壮大' FROM `quest_template` WHERE `ID` = 175181 AND `LogTitle` IN ('信众渐增','会众壮大')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175182,'zhCN','会众壮大' FROM `quest_template` WHERE `ID` = 175182 AND `LogTitle` IN ('信众渐增','会众壮大')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175183,'zhCN','督军的核心圈' FROM `quest_template` WHERE `ID` = 175183 AND `LogTitle` IN ('领主的亲信','督军的核心圈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175184,'zhCN','雪与灰交汇之处' FROM `quest_template` WHERE `ID` = 175184 AND `LogTitle` IN ('雪与灰之交','雪与灰交汇之处')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175185,'zhCN','火焰无心的馈赠' FROM `quest_template` WHERE `ID` = 175185 AND `LogTitle` IN ('火焰的无心馈赠','火焰无心的馈赠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175186,'zhCN','地狱中的朋友' FROM `quest_template` WHERE `ID` = 175186 AND `LogTitle` IN ('深渊中的朋友','地狱中的朋友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175187,'zhCN','灰烬之荫' FROM `quest_template` WHERE `ID` = 175187 AND `LogTitle` IN ('灰烬之影','灰烬之荫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175188,'zhCN','残酷者凯瑟瑞克' FROM `quest_template` WHERE `ID` = 175188 AND `LogTitle` IN ('残暴的凯瑟里克','残酷者凯瑟瑞克')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175189,'zhCN','暗影烈焰诞生之地' FROM `quest_template` WHERE `ID` = 175189 AND `LogTitle` IN ('暗影烈焰之源','暗影烈焰诞生之地')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175190,'zhCN','索尔格里姆的伤口' FROM `quest_template` WHERE `ID` = 175190 AND `LogTitle` IN ('陶尔格里姆之殇','索尔格里姆的伤口')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175191,'zhCN','新的险恶号令' FROM `quest_template` WHERE `ID` = 175191 AND `LogTitle` IN ('阴险的新命令','新的险恶号令')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175192,'zhCN','残酷的纪律' FROM `quest_template` WHERE `ID` = 175192 AND `LogTitle` IN ('残酷纪律','残酷的纪律')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175195,'zhCN','棋盘已布' FROM `quest_template` WHERE `ID` = 175195 AND `LogTitle` IN ('棋局已定','棋盘已布')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175196,'zhCN','背信的野心' FROM `quest_template` WHERE `ID` = 175196 AND `LogTitle` IN ('奸诈的野心','背信的野心')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175199,'zhCN','铁枝矿洞中的阴影' FROM `quest_template` WHERE `ID` = 175199 AND `LogTitle` IN ('铁枝矿洞的阴影','铁枝矿洞中的阴影')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175200,'zhCN','超越怜悯的罪孽' FROM `quest_template` WHERE `ID` = 175200 AND `LogTitle` IN ('罪无可恕','超越怜悯的罪孽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175201,'zhCN','矿洞隐藏的秘密' FROM `quest_template` WHERE `ID` = 175201 AND `LogTitle` IN ('矿洞所藏','矿洞隐藏的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175202,'zhCN','向灰天汇报' FROM `quest_template` WHERE `ID` = 175202 AND `LogTitle` IN ('向格雷斯基汇报','向灰天汇报')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175204,'zhCN','滔天之罪' FROM `quest_template` WHERE `ID` = 175204 AND `LogTitle` IN ('枢机之罪','滔天之罪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175205,'zhCN','冠岩传来的消息' FROM `quest_template` WHERE `ID` = 175205 AND `LogTitle` IN ('来自克雷斯特海恩的消息','冠岩传来的消息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175206,'zhCN','各式奶酪' FROM `quest_template` WHERE `ID` = 175206 AND `LogTitle` IN ('什锦奶酪','各式奶酪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175207,'zhCN','苍白之触' FROM `quest_template` WHERE `ID` = 175207 AND `LogTitle` IN ('苍白之境','苍白之触')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175323,'zhCN','心意转变' FROM `quest_template` WHERE `ID` = 175323 AND `LogTitle` IN ('回心转意','心意转变')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175324,'zhCN','以牙还歌' FROM `quest_template` WHERE `ID` = 175324 AND `LogTitle` IN ('以牙换歌','以牙还歌')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175325,'zhCN','蒙蔽黑鸦之眼' FROM `quest_template` WHERE `ID` = 175325 AND `LogTitle` IN ('蒙蔽黑鸦','蒙蔽黑鸦之眼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175326,'zhCN','附近的狼群' FROM `quest_template` WHERE `ID` = 175326 AND `LogTitle` IN ('狼群逼近','附近的狼群')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175328,'zhCN','不过是亡灵法术' FROM `quest_template` WHERE `ID` = 175328 AND `LogTitle` IN ('不过死灵法术','不过是亡灵法术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175330,'zhCN','矿藏与炉火之薪' FROM `quest_template` WHERE `ID` = 175330 AND `LogTitle` IN ('矿脉与燃料','矿藏与炉火之薪')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175331,'zhCN','歌唱的花朵' FROM `quest_template` WHERE `ID` = 175331 AND `LogTitle` IN ('歌唱的花','歌唱的花朵')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175332,'zhCN','附魔小饰品' FROM `quest_template` WHERE `ID` = 175332 AND `LogTitle` IN ('附魔饰品','附魔小饰品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175333,'zhCN','呆头鸟' FROM `quest_template` WHERE `ID` = 175333 AND `LogTitle` IN ('骨首之鸟','呆头鸟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175339,'zhCN','苍白如霜' FROM `quest_template` WHERE `ID` = 175339 AND `LogTitle` IN ('白如艾尔德弗罗斯特','苍白如霜')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175343,'zhCN','乏味的和平' FROM `quest_template` WHERE `ID` = 175343 AND `LogTitle` IN ('无聊的和平','乏味的和平')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175344,'zhCN','没有神圣的死者' FROM `quest_template` WHERE `ID` = 175344 AND `LogTitle` IN ('圣光之下无亡者','没有神圣的死者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175345,'zhCN','正义或许盲目，但并非聋哑' FROM `quest_template` WHERE `ID` = 175345 AND `LogTitle` IN ('正义虽盲却不聋','正义或许盲目，但并非聋哑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175346,'zhCN','边境上的探子' FROM `quest_template` WHERE `ID` = 175346 AND `LogTitle` IN ('边境上的眼线','边境上的探子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175347,'zhCN','暗影矿石' FROM `quest_template` WHERE `ID` = 175347 AND `LogTitle` IN ('影蚀矿石','暗影矿石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175348,'zhCN','送往灰天的消息' FROM `quest_template` WHERE `ID` = 175348 AND `LogTitle` IN ('格雷斯基的消息','送往灰天的消息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175349,'zhCN','痒需止痒' FROM `quest_template` WHERE `ID` = 175349 AND `LogTitle` IN ('止痒良方','痒需止痒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 175350,'zhCN','温和的牛群' FROM `quest_template` WHERE `ID` = 175350 AND `LogTitle` IN ('温顺的牛群','温和的牛群')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 189190,'zhCN','晋升之路：使用你的神秘附魔收藏' FROM `quest_template` WHERE `ID` = 189190 AND `LogTitle` IN ('飞升之路：使用你的神秘附魔收藏','晋升之路：使用你的神秘附魔收藏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200000,'zhCN','奇袭！' FROM `quest_template` WHERE `ID` = 200000 AND `LogTitle` IN ('突袭！','奇袭！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200003,'zhCN','奇袭！' FROM `quest_template` WHERE `ID` = 200003 AND `LogTitle` IN ('突然袭击！','奇袭！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200006,'zhCN','奇袭！' FROM `quest_template` WHERE `ID` = 200006 AND `LogTitle` IN ('突袭！','奇袭！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200009,'zhCN','奇袭！' FROM `quest_template` WHERE `ID` = 200009 AND `LogTitle` IN ('突袭！','奇袭！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200012,'zhCN','奇袭！' FROM `quest_template` WHERE `ID` = 200012 AND `LogTitle` IN ('突袭！','奇袭！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200015,'zhCN','奇袭！' FROM `quest_template` WHERE `ID` = 200015 AND `LogTitle` IN ('突袭！','奇袭！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200017,'zhCN','鲜血即力量' FROM `quest_template` WHERE `ID` = 200017 AND `LogTitle` IN ('血即力量','鲜血即力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200018,'zhCN','鲜血即力量' FROM `quest_template` WHERE `ID` = 200018 AND `LogTitle` IN ('血即力量','鲜血即力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200019,'zhCN','鲜血即力量' FROM `quest_template` WHERE `ID` = 200019 AND `LogTitle` IN ('血即力量','鲜血即力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200020,'zhCN','鲜血即力量' FROM `quest_template` WHERE `ID` = 200020 AND `LogTitle` IN ('血即力量','鲜血即力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200021,'zhCN','走向恶魔之道' FROM `quest_template` WHERE `ID` = 200021 AND `LogTitle` IN ('步入恶魔之道','走向恶魔之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200022,'zhCN','走向恶魔之道' FROM `quest_template` WHERE `ID` = 200022 AND `LogTitle` IN ('步入恶魔之道','走向恶魔之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200023,'zhCN','走向恶魔之道' FROM `quest_template` WHERE `ID` = 200023 AND `LogTitle` IN ('步入恶魔之道','走向恶魔之道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200024,'zhCN','“污染”世界' FROM `quest_template` WHERE `ID` = 200024 AND `LogTitle` IN ('毒害世界','“污染”世界')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200025,'zhCN','“污染”世界' FROM `quest_template` WHERE `ID` = 200025 AND `LogTitle` IN ('毒害世界','“污染”世界')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200026,'zhCN','“污染”世界' FROM `quest_template` WHERE `ID` = 200026 AND `LogTitle` IN ('毒害世界','“污染”世界')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200027,'zhCN','医生上线了！' FROM `quest_template` WHERE `ID` = 200027 AND `LogTitle` IN ('医生来了！','医生上线了！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200028,'zhCN','谁喊来了巫医？' FROM `quest_template` WHERE `ID` = 200028 AND `LogTitle` IN ('谁叫了医生？','谁喊来了巫医？')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200029,'zhCN','医生上线了！' FROM `quest_template` WHERE `ID` = 200029 AND `LogTitle` IN ('医生来了！','医生上线了！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200030,'zhCN','谁喊来了巫医？' FROM `quest_template` WHERE `ID` = 200030 AND `LogTitle` IN ('谁叫了医生？','谁喊来了巫医？')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200034,'zhCN','内心的恶魔' FROM `quest_template` WHERE `ID` = 200034 AND `LogTitle` IN ('内在的恶魔','内心的恶魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200035,'zhCN','内心的恶魔' FROM `quest_template` WHERE `ID` = 200035 AND `LogTitle` IN ('内在的恶魔','内心的恶魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200036,'zhCN','内心的恶魔' FROM `quest_template` WHERE `ID` = 200036 AND `LogTitle` IN ('内在的恶魔','内心的恶魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200041,'zhCN','亡者之召' FROM `quest_template` WHERE `ID` = 200041 AND `LogTitle` IN ('死亡在召唤','亡者之召')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200042,'zhCN','召唤亡者' FROM `quest_template` WHERE `ID` = 200042 AND `LogTitle` IN ('亡者的召唤','召唤亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200043,'zhCN','死亡的召唤' FROM `quest_template` WHERE `ID` = 200043 AND `LogTitle` IN ('死亡召唤','死亡的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200044,'zhCN','亡者之召' FROM `quest_template` WHERE `ID` = 200044 AND `LogTitle` IN ('死亡呼唤','亡者之召')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200045,'zhCN','召唤亡者' FROM `quest_template` WHERE `ID` = 200045 AND `LogTitle` IN ('亡者召唤','召唤亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200047,'zhCN','亡者之召' FROM `quest_template` WHERE `ID` = 200047 AND `LogTitle` IN ('死亡在召唤','亡者之召')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200048,'zhCN','召唤亡者' FROM `quest_template` WHERE `ID` = 200048 AND `LogTitle` IN ('亡者的召唤','召唤亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200050,'zhCN','亡者之召' FROM `quest_template` WHERE `ID` = 200050 AND `LogTitle` IN ('死亡在召唤','亡者之召')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200051,'zhCN','召唤亡者' FROM `quest_template` WHERE `ID` = 200051 AND `LogTitle` IN ('亡者的召唤','召唤亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200053,'zhCN','亡者之召' FROM `quest_template` WHERE `ID` = 200053 AND `LogTitle` IN ('死亡在召唤','亡者之召')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200054,'zhCN','召唤亡者' FROM `quest_template` WHERE `ID` = 200054 AND `LogTitle` IN ('亡者的召唤','召唤亡者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200055,'zhCN','开始狩猎' FROM `quest_template` WHERE `ID` = 200055 AND `LogTitle` IN ('狩猎开始','开始狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200056,'zhCN','开始狩猎' FROM `quest_template` WHERE `ID` = 200056 AND `LogTitle` IN ('狩猎开始','开始狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200057,'zhCN','开始狩猎' FROM `quest_template` WHERE `ID` = 200057 AND `LogTitle` IN ('狩猎开始','开始狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200058,'zhCN','丢失的吊坠' FROM `quest_template` WHERE `ID` = 200058 AND `LogTitle` IN ('遗失的吊坠','丢失的吊坠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200060,'zhCN','丢失的吊坠' FROM `quest_template` WHERE `ID` = 200060 AND `LogTitle` IN ('遗失的项链','丢失的吊坠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200061,'zhCN','丢失的吊坠' FROM `quest_template` WHERE `ID` = 200061 AND `LogTitle` IN ('遗失的吊坠','丢失的吊坠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200062,'zhCN','丢失的吊坠' FROM `quest_template` WHERE `ID` = 200062 AND `LogTitle` IN ('遗失的吊坠','丢失的吊坠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200064,'zhCN','丢失的吊坠' FROM `quest_template` WHERE `ID` = 200064 AND `LogTitle` IN ('遗失的吊坠','丢失的吊坠')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200065,'zhCN','巧思的巔峰之作！' FROM `quest_template` WHERE `ID` = 200065 AND `LogTitle` IN ('巧夺天工！','巧思的巔峰之作！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200066,'zhCN','巧思的巔峰之作！' FROM `quest_template` WHERE `ID` = 200066 AND `LogTitle` IN ('巧夺天工！','巧思的巔峰之作！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200067,'zhCN','巧思的巔峰之作！' FROM `quest_template` WHERE `ID` = 200067 AND `LogTitle` IN ('巧夺天工！','巧思的巔峰之作！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200068,'zhCN','巧思的巔峰之作！' FROM `quest_template` WHERE `ID` = 200068 AND `LogTitle` IN ('巧夺天工！','巧思的巔峰之作！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200069,'zhCN','巧思的巔峰之作！' FROM `quest_template` WHERE `ID` = 200069 AND `LogTitle` IN ('巧夺天工！','巧思的巔峰之作！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200071,'zhCN','疯狂中！' FROM `quest_template` WHERE `ID` = 200071 AND `LogTitle` IN ('陷入疯狂！','疯狂中！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200072,'zhCN','疯狂中！' FROM `quest_template` WHERE `ID` = 200072 AND `LogTitle` IN ('陷入疯狂！','疯狂中！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200073,'zhCN','疯狂中！' FROM `quest_template` WHERE `ID` = 200073 AND `LogTitle` IN ('陷入疯狂！','疯狂中！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200074,'zhCN','疯狂中！' FROM `quest_template` WHERE `ID` = 200074 AND `LogTitle` IN ('陷入疯狂！','疯狂中！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200075,'zhCN','疯狂中！' FROM `quest_template` WHERE `ID` = 200075 AND `LogTitle` IN ('陷入疯狂！','疯狂中！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200076,'zhCN','疯狂中！' FROM `quest_template` WHERE `ID` = 200076 AND `LogTitle` IN ('陷入疯狂！','疯狂中！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200077,'zhCN','宁静的生活' FROM `quest_template` WHERE `ID` = 200077 AND `LogTitle` IN ('平静的生活','宁静的生活')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200079,'zhCN','宁静的生活' FROM `quest_template` WHERE `ID` = 200079 AND `LogTitle` IN ('平静的生活','宁静的生活')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200080,'zhCN','宁静的生活' FROM `quest_template` WHERE `ID` = 200080 AND `LogTitle` IN ('平静的生活','宁静的生活')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200081,'zhCN','宁静的生活' FROM `quest_template` WHERE `ID` = 200081 AND `LogTitle` IN ('平静的生活','宁静的生活')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200082,'zhCN','宁静的生活' FROM `quest_template` WHERE `ID` = 200082 AND `LogTitle` IN ('平静的生活','宁静的生活')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200083,'zhCN','宁静的生活' FROM `quest_template` WHERE `ID` = 200083 AND `LogTitle` IN ('平静的生活','宁静的生活')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200086,'zhCN','你本身就有用' FROM `quest_template` WHERE `ID` = 200086 AND `LogTitle` IN ('你自有你的用处','你本身就有用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200088,'zhCN','为风暴使者而设的任务' FROM `quest_template` WHERE `ID` = 200088 AND `LogTitle` IN ('风暴使者的任务','为风暴使者而设的任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200089,'zhCN','你本身就有用' FROM `quest_template` WHERE `ID` = 200089 AND `LogTitle` IN ('发挥你自己的用处','你本身就有用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200091,'zhCN','为风暴使者而设的任务' FROM `quest_template` WHERE `ID` = 200091 AND `LogTitle` IN ('风暴使者的工作','为风暴使者而设的任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200092,'zhCN','你本身就有用' FROM `quest_template` WHERE `ID` = 200092 AND `LogTitle` IN ('你自有你的用处','你本身就有用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200094,'zhCN','为唤风者而设的任务' FROM `quest_template` WHERE `ID` = 200094 AND `LogTitle` IN ('风暴使者的任务','为唤风者而设的任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200095,'zhCN','你本身就有用' FROM `quest_template` WHERE `ID` = 200095 AND `LogTitle` IN ('你自有你的用处','你本身就有用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200097,'zhCN','为唤风者而设的任务' FROM `quest_template` WHERE `ID` = 200097 AND `LogTitle` IN ('风暴使者的任务','为唤风者而设的任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200098,'zhCN','你本身就有用' FROM `quest_template` WHERE `ID` = 200098 AND `LogTitle` IN ('你自有你的用处','你本身就有用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200100,'zhCN','为唤风者而设的任务' FROM `quest_template` WHERE `ID` = 200100 AND `LogTitle` IN ('风暴使者的任务','为唤风者而设的任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200101,'zhCN','你本身就有用' FROM `quest_template` WHERE `ID` = 200101 AND `LogTitle` IN ('你自有你的用处','你本身就有用')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200103,'zhCN','为唤风者而设的任务' FROM `quest_template` WHERE `ID` = 200103 AND `LogTitle` IN ('风暴使者的任务','为唤风者而设的任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200114,'zhCN','以力促和' FROM `quest_template` WHERE `ID` = 200114 AND `LogTitle` IN ('以力量求和平','以力促和')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200115,'zhCN','优先防御' FROM `quest_template` WHERE `ID` = 200115 AND `LogTitle` IN ('防御优先','优先防御')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200117,'zhCN','以力促和' FROM `quest_template` WHERE `ID` = 200117 AND `LogTitle` IN ('以力量求和平','以力促和')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200131,'zhCN','以力促和' FROM `quest_template` WHERE `ID` = 200131 AND `LogTitle` IN ('以力量求和平','以力促和')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200132,'zhCN','优先防御' FROM `quest_template` WHERE `ID` = 200132 AND `LogTitle` IN ('防御优先','优先防御')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200134,'zhCN','以力促和' FROM `quest_template` WHERE `ID` = 200134 AND `LogTitle` IN ('以力量求和平','以力促和')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200135,'zhCN','优先防御' FROM `quest_template` WHERE `ID` = 200135 AND `LogTitle` IN ('防御优先','优先防御')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200137,'zhCN','以力促和' FROM `quest_template` WHERE `ID` = 200137 AND `LogTitle` IN ('以力量求和平','以力促和')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200138,'zhCN','优先防御' FROM `quest_template` WHERE `ID` = 200138 AND `LogTitle` IN ('防御优先','优先防御')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200140,'zhCN','以力促和' FROM `quest_template` WHERE `ID` = 200140 AND `LogTitle` IN ('以力量求和平','以力促和')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200141,'zhCN','优先防御' FROM `quest_template` WHERE `ID` = 200141 AND `LogTitle` IN ('防御优先','优先防御')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200199,'zhCN','暗影之地的召唤' FROM `quest_template` WHERE `ID` = 200199 AND `LogTitle` IN ('暗影界的呼唤','暗影之地的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 200255,'zhCN','开始狩猎' FROM `quest_template` WHERE `ID` = 200255 AND `LogTitle` IN ('狩猎开始','开始狩猎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254000,'zhCN','一个小错误' FROM `quest_template` WHERE `ID` = 254000 AND `LogTitle` IN ('一个小失误','一个小错误')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254001,'zhCN','我们找到了她！' FROM `quest_template` WHERE `ID` = 254001 AND `LogTitle` IN ('找到她了！','我们找到了她！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254002,'zhCN','斥候的青睐' FROM `quest_template` WHERE `ID` = 254002 AND `LogTitle` IN ('斥候的请求','斥候的青睐')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254005,'zhCN','真实故事' FROM `quest_template` WHERE `ID` = 254005 AND `LogTitle` IN ('真相','真实故事')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254006,'zhCN','一瓶烈酒' FROM `quest_template` WHERE `ID` = 254006 AND `LogTitle` IN ('一瓶灵魂','一瓶烈酒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254008,'zhCN','寻找治疗方法' FROM `quest_template` WHERE `ID` = 254008 AND `LogTitle` IN ('寻找解药','寻找治疗方法')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254009,'zhCN','危险样本' FROM `quest_template` WHERE `ID` = 254009 AND `LogTitle` IN ('危险的样本','危险样本')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254012,'zhCN','女王法令' FROM `quest_template` WHERE `ID` = 254012 AND `LogTitle` IN ('女王的敕令','女王法令')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254013,'zhCN','阿维安娜的玫瑰' FROM `quest_template` WHERE `ID` = 254013 AND `LogTitle` IN ('阿维安娜之玫瑰','阿维安娜的玫瑰')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254015,'zhCN','转回' FROM `quest_template` WHERE `ID` = 254015 AND `LogTitle` IN ('逆转','转回')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254053,'zhCN','卑微的职责' FROM `quest_template` WHERE `ID` = 254053 AND `LogTitle` IN ('一份卑微的职责','卑微的职责')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254054,'zhCN','巴尔尼尔的安息' FROM `quest_template` WHERE `ID` = 254054 AND `LogTitle` IN ('巴尼尔家的安息','巴尔尼尔的安息')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254055,'zhCN','暗色犬的零食' FROM `quest_template` WHERE `ID` = 254055 AND `LogTitle` IN ('黑暗猎犬的零食','暗色犬的零食')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254059,'zhCN','战生之地："低牙"' FROM `quest_template` WHERE `ID` = 254059 AND `LogTitle` IN ('战铸竞技场：“低牙”','战生之地："低牙"')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254060,'zhCN','战生之地："死啸"' FROM `quest_template` WHERE `ID` = 254060 AND `LogTitle` IN ('战铸竞技场：“死亡尖啸”','战生之地："死啸"')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254061,'zhCN','战生之地："粉碎者"' FROM `quest_template` WHERE `ID` = 254061 AND `LogTitle` IN ('战铸竞技场：“粉碎者”','战生之地："粉碎者"')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254062,'zhCN','战生之地："影血"' FROM `quest_template` WHERE `ID` = 254062 AND `LogTitle` IN ('战铸竞技场：“影血”','战生之地："影血"')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254063,'zhCN','战生之地：最后一战' FROM `quest_template` WHERE `ID` = 254063 AND `LogTitle` IN ('战铸竞技场：最后一战','战生之地：最后一战')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254064,'zhCN','自由的本质' FROM `quest_template` WHERE `ID` = 254064 AND `LogTitle` IN ('自由的本性','自由的本质')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254067,'zhCN','米内薇娅的遗产' FROM `quest_template` WHERE `ID` = 254067 AND `LogTitle` IN ('米内维亚的遗产','米内薇娅的遗产')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254068,'zhCN','米内薇娅的过去' FROM `quest_template` WHERE `ID` = 254068 AND `LogTitle` IN ('米内维亚的往事','米内薇娅的过去')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254069,'zhCN','米内薇娅的命运' FROM `quest_template` WHERE `ID` = 254069 AND `LogTitle` IN ('米内维亚的命运','米内薇娅的命运')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254080,'zhCN','雷鳞威胁' FROM `quest_template` WHERE `ID` = 254080 AND `LogTitle` IN ('暴鳞的威胁','雷鳞威胁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254084,'zhCN','战士燃料' FROM `quest_template` WHERE `ID` = 254084 AND `LogTitle` IN ('斗士燃料','战士燃料')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254087,'zhCN','被黑暗夺走' FROM `quest_template` WHERE `ID` = 254087 AND `LogTitle` IN ('被黑暗所俘','被黑暗夺走')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254088,'zhCN','阿德尔的农场' FROM `quest_template` WHERE `ID` = 254088 AND `LogTitle` IN ('阿德尔的农庄','阿德尔的农场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254089,'zhCN','阿德尔的农场' FROM `quest_template` WHERE `ID` = 254089 AND `LogTitle` IN ('阿德尔的农庄','阿德尔的农场')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 254091,'zhCN','愿我们重聚' FROM `quest_template` WHERE `ID` = 254091 AND `LogTitle` IN ('愿我们重逢','愿我们重聚')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255029,'zhCN','高等精灵的腐蚀' FROM `quest_template` WHERE `ID` = 255029 AND `LogTitle` IN ('上层精灵的腐化','高等精灵的腐蚀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255037,'zhCN','无需申报' FROM `quest_template` WHERE `ID` = 255037 AND `LogTitle` IN ('无可申报','无需申报')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255048,'zhCN','水面上的烟雾' FROM `quest_template` WHERE `ID` = 255048 AND `LogTitle` IN ('水上之烟','水面上的烟雾')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255055,'zhCN','电池打捞' FROM `quest_template` WHERE `ID` = 255055 AND `LogTitle` IN ('电池回收','电池打捞')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255067,'zhCN','至死不渝' FROM `quest_template` WHERE `ID` = 255067 AND `LogTitle` IN ('直至死亡将我们分离','至死不渝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255068,'zhCN','不完整的订单' FROM `quest_template` WHERE `ID` = 255068 AND `LogTitle` IN ('未完成的订单','不完整的订单')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255069,'zhCN','死亡带来爱' FROM `quest_template` WHERE `ID` = 255069 AND `LogTitle` IN ('死亡中诞生爱情','死亡带来爱')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255070,'zhCN','对抗污秽的耕作' FROM `quest_template` WHERE `ID` = 255070 AND `LogTitle` IN ('对抗腐蚀的耕作','对抗污秽的耕作')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255072,'zhCN','愚者与污秽' FROM `quest_template` WHERE `ID` = 255072 AND `LogTitle` IN ('愚者与邪恶','愚者与污秽')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255073,'zhCN','爬行的同伴' FROM `quest_template` WHERE `ID` = 255073 AND `LogTitle` IN ('爬行的同床者','爬行的同伴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255075,'zhCN','汇聚之风' FROM `quest_template` WHERE `ID` = 255075 AND `LogTitle` IN ('风之汇聚','汇聚之风')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255076,'zhCN','不友好的对手' FROM `quest_template` WHERE `ID` = 255076 AND `LogTitle` IN ('不友善的对手','不友好的对手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255079,'zhCN','找到节奏' FROM `quest_template` WHERE `ID` = 255079 AND `LogTitle` IN ('寻找节奏','找到节奏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255080,'zhCN','随节拍跳舞' FROM `quest_template` WHERE `ID` = 255080 AND `LogTitle` IN ('跟着节拍起舞','随节拍跳舞')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255097,'zhCN','图书交换' FROM `quest_template` WHERE `ID` = 255097 AND `LogTitle` IN ('换书','图书交换')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255099,'zhCN','维斯普斯特斯' FROM `quest_template` WHERE `ID` = 255099 AND `LogTitle` IN ('维斯普里斯图斯','维斯普斯特斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255100,'zhCN','回到塞莱莎' FROM `quest_template` WHERE `ID` = 255100 AND `LogTitle` IN ('回到赛拉艾莎身边','回到塞莱莎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255102,'zhCN','异界科技' FROM `quest_template` WHERE `ID` = 255102 AND `LogTitle` IN ('另一个世界的科技','异界科技')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255105,'zhCN','丢失的机器人' FROM `quest_template` WHERE `ID` = 255105 AND `LogTitle` IN ('走失的机器人','丢失的机器人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255106,'zhCN','自毁行为' FROM `quest_template` WHERE `ID` = 255106 AND `LogTitle` IN ('自毁倾向','自毁行为')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255111,'zhCN','替代盟友' FROM `quest_template` WHERE `ID` = 255111 AND `LogTitle` IN ('备选盟友','替代盟友')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255112,'zhCN','过去的错误' FROM `quest_template` WHERE `ID` = 255112 AND `LogTitle` IN ('旧日错误','过去的错误')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255113,'zhCN','豺狼人吃的食物' FROM `quest_template` WHERE `ID` = 255113 AND `LogTitle` IN ('适合豺狼人的食物','豺狼人吃的食物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255116,'zhCN','收复奥尔瑟的磨坊' FROM `quest_template` WHERE `ID` = 255116 AND `LogTitle` IN ('夺回奥瑟尔磨坊','收复奥尔瑟的磨坊')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255118,'zhCN','适合活人的水' FROM `quest_template` WHERE `ID` = 255118 AND `LogTitle` IN ('适合生者的水','适合活人的水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255119,'zhCN','适合死人的水' FROM `quest_template` WHERE `ID` = 255119 AND `LogTitle` IN ('适合死者的水','适合死人的水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255123,'zhCN','异国口味' FROM `quest_template` WHERE `ID` = 255123 AND `LogTitle` IN ('异域口味','异国口味')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255124,'zhCN','贪食者的贪食' FROM `quest_template` WHERE `ID` = 255124 AND `LogTitle` IN ('暴食者的暴食','贪食者的贪食')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255125,'zhCN','吞食者的吞食' FROM `quest_template` WHERE `ID` = 255125 AND `LogTitle` IN ('吞噬者的饕餮','吞食者的吞食')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255126,'zhCN','好奇心致死' FROM `quest_template` WHERE `ID` = 255126 AND `LogTitle` IN ('好奇心害死人','好奇心致死')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255127,'zhCN','寻找灵魂' FROM `quest_template` WHERE `ID` = 255127 AND `LogTitle` IN ('寻觅灵魂','寻找灵魂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255128,'zhCN','缺乏法力' FROM `quest_template` WHERE `ID` = 255128 AND `LogTitle` IN ('因缺法力','缺乏法力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255136,'zhCN','给黑暗女士的报告' FROM `quest_template` WHERE `ID` = 255136 AND `LogTitle` IN ('呈给黑暗女士的报告','给黑暗女士的报告')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255140,'zhCN','圣光沐浴的利刃' FROM `quest_template` WHERE `ID` = 255140 AND `LogTitle` IN ('圣光沐浴的刀锋','圣光沐浴的利刃')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255141,'zhCN','南海镇的石头' FROM `quest_template` WHERE `ID` = 255141 AND `LogTitle` IN ('为南海镇采石','南海镇的石头')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255143,'zhCN','控制陨石坑' FROM `quest_template` WHERE `ID` = 255143 AND `LogTitle` IN ('封锁巨坑','控制陨石坑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255145,'zhCN','不受欢迎的 manifestations' FROM `quest_template` WHERE `ID` = 255145 AND `LogTitle` IN ('不受欢迎的显形','不受欢迎的 manifestations')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255149,'zhCN','苔行蛛精通 IV' FROM `quest_template` WHERE `ID` = 255149 AND `LogTitle` IN ('苔藓爬行者精通 IV','苔行蛛精通 IV')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255150,'zhCN','山丘之王' FROM `quest_template` WHERE `ID` = 255150 AND `LogTitle` IN ('群山之王','山丘之王')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255151,'zhCN','卑鄙的盗贼' FROM `quest_template` WHERE `ID` = 255151 AND `LogTitle` IN ('卑劣的窃贼','卑鄙的盗贼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 255153,'zhCN','送往米奈希尔的货物' FROM `quest_template` WHERE `ID` = 255153 AND `LogTitle` IN ('送往米奈希尔','送往米奈希尔的货物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 420458,'zhCN','荣誉战斗：外域地下城 [高危险]' FROM `quest_template` WHERE `ID` = 420458 AND `LogTitle` IN ('荣誉战斗：外域地下城（高风险）','荣誉战斗：外域地下城 [高危险]')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 420459,'zhCN','荣誉战斗：英雄外域地下城 [高危险]' FROM `quest_template` WHERE `ID` = 420459 AND `LogTitle` IN ('荣誉战斗：英雄外域地下城（高风险）','荣誉战斗：英雄外域地下城 [高危险]')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 500006,'zhCN','破冰者冰皮' FROM `quest_template` WHERE `ID` = 500006 AND `LogTitle` IN ('不破的冰皮','破冰者冰皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 500008,'zhCN','盐水中的鲜血' FROM `quest_template` WHERE `ID` = 500008 AND `LogTitle` IN ('盐水中的血','盐水中的鲜血')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 500009,'zhCN','老友记，浑水摸鱼' FROM `quest_template` WHERE `ID` = 500009 AND `LogTitle` IN ('老友，腥水','老友记，浑水摸鱼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580134,'zhCN','飞升之路：神秘附魔萃取币' FROM `quest_template` WHERE `ID` = 580134 AND `LogTitle` IN ('飞升之路：重铸与神秘萃取物','飞升之路：神秘附魔萃取币')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580135,'zhCN','飞升之路: 收集神秘附魔' FROM `quest_template` WHERE `ID` = 580135 AND `LogTitle` IN ('飞升之路：神秘附魔收藏','飞升之路: 收集神秘附魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580136,'zhCN','飞升之路: 藏品拍卖行' FROM `quest_template` WHERE `ID` = 580136 AND `LogTitle` IN ('飞升之路：外观拍卖','飞升之路: 藏品拍卖行')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580137,'zhCN','飞升之路: 幻化' FROM `quest_template` WHERE `ID` = 580137 AND `LogTitle` IN ('飞升之路：收集幻化外观','飞升之路: 幻化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580138,'zhCN','飞升之路: 终极BD' FROM `quest_template` WHERE `ID` = 580138 AND `LogTitle` IN ('飞升之路：终局构筑','飞升之路: 终极BD')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580139,'zhCN','飞升之路: PvE等级' FROM `quest_template` WHERE `ID` = 580139 AND `LogTitle` IN ('飞升之路：PvE 力量','飞升之路: PvE等级')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580140,'zhCN','飞升之路: PvP等级' FROM `quest_template` WHERE `ID` = 580140 AND `LogTitle` IN ('飞升之路：PvP 力量','飞升之路: PvP等级')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580141,'zhCN','飞升之路: 装备升级！' FROM `quest_template` WHERE `ID` = 580141 AND `LogTitle` IN ('飞升之路：装备起来！','飞升之路: 装备升级！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580142,'zhCN','飞升之路: 史诗神秘附魔藏品' FROM `quest_template` WHERE `ID` = 580142 AND `LogTitle` IN ('飞升之路：史诗神秘附魔收藏','飞升之路: 史诗神秘附魔藏品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580143,'zhCN','飞升之路: 传说神秘附魔藏品' FROM `quest_template` WHERE `ID` = 580143 AND `LogTitle` IN ('飞升之路：传说神秘附魔收藏','飞升之路: 传说神秘附魔藏品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580144,'zhCN','飞升之路: 刷副本' FROM `quest_template` WHERE `ID` = 580144 AND `LogTitle` IN ('飞升之路：地下城潜水','飞升之路: 刷副本')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580145,'zhCN','飞升之路: 英雄副本' FROM `quest_template` WHERE `ID` = 580145 AND `LogTitle` IN ('飞升之路：英雄地下城','飞升之路: 英雄副本')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580146,'zhCN','飞升之路: 弹性团本' FROM `quest_template` WHERE `ID` = 580146 AND `LogTitle` IN ('飞升之路：普通团队副本','飞升之路: 弹性团本')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580147,'zhCN','飞升之路: 大米' FROM `quest_template` WHERE `ID` = 580147 AND `LogTitle` IN ('飞升之路：史诗地下城','飞升之路: 大米')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580148,'zhCN','飞升之路: 大米+' FROM `quest_template` WHERE `ID` = 580148 AND `LogTitle` IN ('飞升之路：史诗+地下城','飞升之路: 大米+')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580149,'zhCN','飞升之路: 英雄团本' FROM `quest_template` WHERE `ID` = 580149 AND `LogTitle` IN ('飞升之路：英雄团队副本','飞升之路: 英雄团本')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580162,'zhCN','飞升之路: 飞升团本' FROM `quest_template` WHERE `ID` = 580162 AND `LogTitle` IN ('飞升之路：飞升团队副本','飞升之路: 飞升团本')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580167,'zhCN','飞升之路: 跟竞技场商人谈谈' FROM `quest_template` WHERE `ID` = 580167 AND `LogTitle` IN ('飞升之路：与竞技场商人交谈','飞升之路: 跟竞技场商人谈谈')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580168,'zhCN','飞升之路: 多复活 少跑路' FROM `quest_template` WHERE `ID` = 580168 AND `LogTitle` IN ('飞升之路：少跑路，多复活','飞升之路: 多复活 少跑路')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580170,'zhCN','飞升之路: 大师级骑术' FROM `quest_template` WHERE `ID` = 580170 AND `LogTitle` IN ('飞升之路：史诗骑术','飞升之路: 大师级骑术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580171,'zhCN','飞升之路: 双天赋' FROM `quest_template` WHERE `ID` = 580171 AND `LogTitle` IN ('飞升之路：专精 II','飞升之路: 双天赋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580172,'zhCN','飞升之路: 虚灵货币' FROM `quest_template` WHERE `ID` = 580172 AND `LogTitle` IN ('飞升之路：集市代币','飞升之路: 虚灵货币')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580173,'zhCN','飞升之路: 虚灵商人' FROM `quest_template` WHERE `ID` = 580173 AND `LogTitle` IN ('飞升之路：虚灵集市','飞升之路: 虚灵商人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580174,'zhCN','飞升之路: 贵宾实验传送器' FROM `quest_template` WHERE `ID` = 580174 AND `LogTitle` IN ('飞升之路：头等实验传送器','飞升之路: 贵宾实验传送器')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580175,'zhCN','飞升之路: 演习' FROM `quest_template` WHERE `ID` = 580175 AND `LogTitle` IN ('飞升之路：战争游戏','飞升之路: 演习')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580179,'zhCN','飞升之路: 击杀世界BOSS' FROM `quest_template` WHERE `ID` = 580179 AND `LogTitle` IN ('飞升之路：击倒世界首领','飞升之路: 击杀世界BOSS')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580181,'zhCN','飞升之路: 完成一次入侵事件' FROM `quest_template` WHERE `ID` = 580181 AND `LogTitle` IN ('飞升之路：完成一次入侵','飞升之路: 完成一次入侵事件')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580182,'zhCN','飞升之路: 给一件物品附魔' FROM `quest_template` WHERE `ID` = 580182 AND `LogTitle` IN ('飞升之路：使用你的神秘附魔收藏','飞升之路: 给一件物品附魔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580183,'zhCN','飞升之路: 重生' FROM `quest_template` WHERE `ID` = 580183 AND `LogTitle` IN ('飞升之路：转生','飞升之路: 重生')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580186,'zhCN','飞升之路：完整魔咒强化' FROM `quest_template` WHERE `ID` = 580186 AND `LogTitle` IN ('飞升之路：完全神秘附魔','飞升之路：完整魔咒强化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580187,'zhCN','飞升之路：激活传说魔咒' FROM `quest_template` WHERE `ID` = 580187 AND `LogTitle` IN ('飞升之路：激活一个传说神秘附魔','飞升之路：激活传说魔咒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580188,'zhCN','飞升之路 ：激活史诗魔咒' FROM `quest_template` WHERE `ID` = 580188 AND `LogTitle` IN ('飞升之路：激活史诗神秘附魔','飞升之路 ：激活史诗魔咒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580189,'zhCN','飞升之路 ：魔咒专精' FROM `quest_template` WHERE `ID` = 580189 AND `LogTitle` IN ('飞升之路：神秘附魔专精','飞升之路 ：魔咒专精')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580190,'zhCN','飞升之路 ：世界铸造魔咒' FROM `quest_template` WHERE `ID` = 580190 AND `LogTitle` IN ('飞升之路：世界铸造附魔','飞升之路 ：世界铸造魔咒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580193,'zhCN','飞升之路：完整魔咒强化' FROM `quest_template` WHERE `ID` = 580193 AND `LogTitle` IN ('飞升之路：完全神秘附魔','飞升之路：完整魔咒强化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580194,'zhCN','飞升之路：魔咒收藏' FROM `quest_template` WHERE `ID` = 580194 AND `LogTitle` IN ('飞升之路：神秘附魔收藏家','飞升之路：魔咒收藏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580195,'zhCN','飞升之路狂野抽卡：重抽法术' FROM `quest_template` WHERE `ID` = 580195 AND `LogTitle` IN ('飞升之路 外卡：重掷法术','飞升之路狂野抽卡：重抽法术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580196,'zhCN','飞升之路狂野抽卡：重抽天赋' FROM `quest_template` WHERE `ID` = 580196 AND `LogTitle` IN ('飞升之路 外卡：重掷天赋','飞升之路狂野抽卡：重抽天赋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580197,'zhCN','飞升之路狂野抽卡：锁定法术和天赋' FROM `quest_template` WHERE `ID` = 580197 AND `LogTitle` IN ('飞升之路 外卡：锁定法术和天赋','飞升之路狂野抽卡：锁定法术和天赋')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580198,'zhCN','飞升之路狂野抽卡：技能卡包' FROM `quest_template` WHERE `ID` = 580198 AND `LogTitle` IN ('飞升之路 外卡：技能卡包','飞升之路狂野抽卡：技能卡包')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580199,'zhCN','飞升之路白搭模式：技能金卡' FROM `quest_template` WHERE `ID` = 580199 AND `LogTitle` IN ('飞升之路 外卡：金色技能卡','飞升之路白搭模式：技能金卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580200,'zhCN','飞升之路白搭模式：暗月奖券' FROM `quest_template` WHERE `ID` = 580200 AND `LogTitle` IN ('飞升之路 外卡：暗月奖券','飞升之路白搭模式：暗月奖券')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580201,'zhCN','飞升之路白搭模式：激活一张技能卡' FROM `quest_template` WHERE `ID` = 580201 AND `LogTitle` IN ('飞升之路 外卡：激活技能卡','飞升之路白搭模式：激活一张技能卡')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580208,'zhCN','飞升之路：击败拉格纳罗斯' FROM `quest_template` WHERE `ID` = 580208 AND `LogTitle` IN ('飞升之路：普通：熔火之心','飞升之路：击败拉格纳罗斯')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580209,'zhCN','飞升之路：普通 - 奥妮克希亚（60）' FROM `quest_template` WHERE `ID` = 580209 AND `LogTitle` IN ('飞升之路：普通 - 奥妮克希亚（经典旧世）','飞升之路：普通 - 奥妮克希亚（60）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580210,'zhCN','飞升之路：普通 - 奈法利安' FROM `quest_template` WHERE `ID` = 580210 AND `LogTitle` IN ('飞升之路：普通：黑翼之巢','飞升之路：普通 - 奈法利安')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580211,'zhCN','飞升之路：普通 - 无疤者奥斯里安' FROM `quest_template` WHERE `ID` = 580211 AND `LogTitle` IN ('飞升之路：普通：安其拉废墟','飞升之路：普通 - 无疤者奥斯里安')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580212,'zhCN','飞升之路：普通 - 克苏恩' FROM `quest_template` WHERE `ID` = 580212 AND `LogTitle` IN ('飞升之路：普通：安其拉神殿','飞升之路：普通 - 克苏恩')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580215,'zhCN','飞升之路：英雄 - 奥妮克希亚（60）' FROM `quest_template` WHERE `ID` = 580215 AND `LogTitle` IN ('飞升之路：英雄 - 奥妮克希亚（经典旧世）','飞升之路：英雄 - 奥妮克希亚（60）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580221,'zhCN','飞升之路：史诗 - 奥妮克希亚（60）' FROM `quest_template` WHERE `ID` = 580221 AND `LogTitle` IN ('飞升之路：史诗 - 奥妮克希亚（经典旧世）','飞升之路：史诗 - 奥妮克希亚（60）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580231,'zhCN','飞升之路：普通 - 马克扎尔王子' FROM `quest_template` WHERE `ID` = 580231 AND `LogTitle` IN ('飞升之路：普通：卡拉赞','飞升之路：普通 - 马克扎尔王子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580232,'zhCN','飞升之路：普通 - 屠龙者格鲁尔' FROM `quest_template` WHERE `ID` = 580232 AND `LogTitle` IN ('飞升之路：普通：格鲁尔的巢穴','飞升之路：普通 - 屠龙者格鲁尔')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580233,'zhCN','飞升之路：普通 - 玛瑟里顿' FROM `quest_template` WHERE `ID` = 580233 AND `LogTitle` IN ('飞升之路：普通：玛瑟里顿的巢穴','飞升之路：普通 - 玛瑟里顿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580234,'zhCN','飞升之路：普通 - 瓦斯琪女士' FROM `quest_template` WHERE `ID` = 580234 AND `LogTitle` IN ('飞升之路：普通：毒蛇神殿','飞升之路：普通 - 瓦斯琪女士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580235,'zhCN','飞升之路：普通 - 凯尔萨斯·逐日者' FROM `quest_template` WHERE `ID` = 580235 AND `LogTitle` IN ('飞升之路：普通：风暴要塞','飞升之路：普通 - 凯尔萨斯·逐日者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580236,'zhCN','飞升之路：普通 - 祖金' FROM `quest_template` WHERE `ID` = 580236 AND `LogTitle` IN ('飞升之路：普通：祖阿曼','飞升之路：普通 - 祖金')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580237,'zhCN','飞升之路：普通 - 阿克蒙德' FROM `quest_template` WHERE `ID` = 580237 AND `LogTitle` IN ('飞升之路：普通：海加尔山之战','飞升之路：普通 - 阿克蒙德')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580238,'zhCN','飞升之路：普通 - 伊利丹-怒风' FROM `quest_template` WHERE `ID` = 580238 AND `LogTitle` IN ('飞升之路：普通：黑暗神殿','飞升之路：普通 - 伊利丹-怒风')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580239,'zhCN','飞升之路：普通 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580239 AND `LogTitle` IN ('飞升之路：普通：太阳井高地','飞升之路：普通 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580240,'zhCN','飞升之路：英雄 - 马克扎尔王子' FROM `quest_template` WHERE `ID` = 580240 AND `LogTitle` IN ('飞升之路：英雄 - 玛克扎尔王子','飞升之路：英雄 - 马克扎尔王子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580243,'zhCN','飞升之路：英雄 - 瓦斯琪女士' FROM `quest_template` WHERE `ID` = 580243 AND `LogTitle` IN ('飞升之路：英雄 - 瓦丝琪女士','飞升之路：英雄 - 瓦斯琪女士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580245,'zhCN','飞升之路：英雄 - 祖金' FROM `quest_template` WHERE `ID` = 580245 AND `LogTitle` IN ('飞升之路：英雄 - 祖尔金','飞升之路：英雄 - 祖金')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580249,'zhCN','飞升之路：史诗 - 马克扎尔王子' FROM `quest_template` WHERE `ID` = 580249 AND `LogTitle` IN ('飞升之路：史诗 - 玛克扎尔王子','飞升之路：史诗 - 马克扎尔王子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580252,'zhCN','飞升之路：史诗 - 瓦斯琪女士' FROM `quest_template` WHERE `ID` = 580252 AND `LogTitle` IN ('飞升之路：史诗 - 瓦丝琪女士','飞升之路：史诗 - 瓦斯琪女士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580258,'zhCN','飞升之路：史诗 - 马克扎尔王子' FROM `quest_template` WHERE `ID` = 580258 AND `LogTitle` IN ('飞升之路：飞升 - 玛克扎尔王子','飞升之路：史诗 - 马克扎尔王子')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580261,'zhCN','飞升之路：飞升 - 瓦斯琪女士' FROM `quest_template` WHERE `ID` = 580261 AND `LogTitle` IN ('飞升之路：飞升 - 瓦丝琪女士','飞升之路：飞升 - 瓦斯琪女士')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580267,'zhCN','进入法力风暴！' FROM `quest_template` WHERE `ID` = 580267 AND `LogTitle` IN ('飞升之路：进入法力风暴！','进入法力风暴！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580268,'zhCN','秘法风暴检查点' FROM `quest_template` WHERE `ID` = 580268 AND `LogTitle` IN ('飞升之路：法力风暴检查点','秘法风暴检查点')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580269,'zhCN','秘法风暴：50级！' FROM `quest_template` WHERE `ID` = 580269 AND `LogTitle` IN ('飞升之路：法力风暴第 50 层！','秘法风暴：50级！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580270,'zhCN','法力风暴等级100！' FROM `quest_template` WHERE `ID` = 580270 AND `LogTitle` IN ('飞升之路：法力风暴第 100 层！','法力风暴等级100！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580271,'zhCN','法力风暴等级500！' FROM `quest_template` WHERE `ID` = 580271 AND `LogTitle` IN ('飞升之路：法力风暴第 500 层！','法力风暴等级500！')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580273,'zhCN','法力风暴：打断魔棒' FROM `quest_template` WHERE `ID` = 580273 AND `LogTitle` IN ('飞升之路：法力风暴打断法杖','法力风暴：打断魔棒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580274,'zhCN','法力风暴：米尔豪斯机动混合物' FROM `quest_template` WHERE `ID` = 580274 AND `LogTitle` IN ('飞升之路：法力风暴移动施法','法力风暴：米尔豪斯机动混合物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580275,'zhCN','法力风暴：疾跑血清' FROM `quest_template` WHERE `ID` = 580275 AND `LogTitle` IN ('飞升之路：法力风暴疾跑血清','法力风暴：疾跑血清')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580276,'zhCN','法力风暴：升级组件' FROM `quest_template` WHERE `ID` = 580276 AND `LogTitle` IN ('飞升之路：法力风暴升级','法力风暴：升级组件')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580277,'zhCN','无尽法力风暴药水' FROM `quest_template` WHERE `ID` = 580277 AND `LogTitle` IN ('飞升之路：法力风暴治疗','无尽法力风暴药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580278,'zhCN','米尔豪斯魔法逃脱药剂' FROM `quest_template` WHERE `ID` = 580278 AND `LogTitle` IN ('飞升之路：法力风暴防御','米尔豪斯魔法逃脱药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580279,'zhCN','全装法力风暴套组' FROM `quest_template` WHERE `ID` = 580279 AND `LogTitle` IN ('飞升之路：填满激活法力风暴法术','全装法力风暴套组')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580280,'zhCN','法力风暴战术药水组合' FROM `quest_template` WHERE `ID` = 580280 AND `LogTitle` IN ('飞升之路：激活法力风暴法术','法力风暴战术药水组合')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580306,'zhCN','飞升之路白搭模式：基础' FROM `quest_template` WHERE `ID` = 580306 AND `LogTitle` IN ('飞升之路 外卡：基础','飞升之路白搭模式：基础')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580307,'zhCN','飞升之路白搭模式：幸运卷轴' FROM `quest_template` WHERE `ID` = 580307 AND `LogTitle` IN ('飞升之路 外卡：命运卷轴','飞升之路白搭模式：幸运卷轴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580308,'zhCN','飞升之路白搭模式：卷轴回购' FROM `quest_template` WHERE `ID` = 580308 AND `LogTitle` IN ('飞升之路 外卡：卷轴回购','飞升之路白搭模式：卷轴回购')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580309,'zhCN','飞升之路白搭模式：重生' FROM `quest_template` WHERE `ID` = 580309 AND `LogTitle` IN ('飞升之路 外卡：转生','飞升之路白搭模式：重生')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580310,'zhCN','飞升之路白搭模式：快速抽取' FROM `quest_template` WHERE `ID` = 580310 AND `LogTitle` IN ('飞升之路 外卡：快速重掷','飞升之路白搭模式：快速抽取')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 580311,'zhCN','飞升之路白搭模式：快速抽取完整构建' FROM `quest_template` WHERE `ID` = 580311 AND `LogTitle` IN ('飞升之路 外卡：快速重掷完整构筑','飞升之路白搭模式：快速抽取完整构建')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650141,'zhCN','战士之信' FROM `quest_template` WHERE `ID` = 650141 AND `LogTitle` IN ('战士的信件','战士之信')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650142,'zhCN','血法师信函' FROM `quest_template` WHERE `ID` = 650142 AND `LogTitle` IN ('血法师的信件','血法师信函')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650143,'zhCN','时空信函' FROM `quest_template` WHERE `ID` = 650143 AND `LogTitle` IN ('时空信件','时空信函')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650144,'zhCN','低语法典' FROM `quest_template` WHERE `ID` = 650144 AND `LogTitle` IN ('低语之书','低语法典')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650147,'zhCN','黑暗骑士道' FROM `quest_template` WHERE `ID` = 650147 AND `LogTitle` IN ('黑暗骑士精神','黑暗骑士道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650148,'zhCN','亡者法典' FROM `quest_template` WHERE `ID` = 650148 AND `LogTitle` IN ('死亡束缚法典','亡者法典')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650150,'zhCN','守望者的召唤' FROM `quest_template` WHERE `ID` = 650150 AND `LogTitle` IN ('守望者的呼唤','守望者的召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650152,'zhCN','铭文石板' FROM `quest_template` WHERE `ID` = 650152 AND `LogTitle` IN ('铭刻石板','铭文石板')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650154,'zhCN','雷霆召唤' FROM `quest_template` WHERE `ID` = 650154 AND `LogTitle` IN ('雷霆呼唤','雷霆召唤')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650156,'zhCN','神圣誓约' FROM `quest_template` WHERE `ID` = 650156 AND `LogTitle` IN ('神圣誓言','神圣誓约')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650158,'zhCN','剧毒配方' FROM `quest_template` WHERE `ID` = 650158 AND `LogTitle` IN ('毒素配方','剧毒配方')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 650159,'zhCN','审判官法令' FROM `quest_template` WHERE `ID` = 650159 AND `LogTitle` IN ('审判官的命令','审判官法令')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 760000,'zhCN','热血欢迎' FROM `quest_template` WHERE `ID` = 760000 AND `LogTitle` IN ('热血相迎','热血欢迎')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 760001,'zhCN','无锁不成' FROM `quest_template` WHERE `ID` = 760001 AND `LogTitle` IN ('无链无获','无锁不成')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 909042,'zhCN','沙丘之下的污染' FROM `quest_template` WHERE `ID` = 909042 AND `LogTitle` IN ('沙丘下的污秽','沙丘之下的污染')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 967082,'zhCN','联盟远征：烧毁病木林 （高危险）' FROM `quest_template` WHERE `ID` = 967082 AND `LogTitle` IN ('联盟远征：病木林焚毁（高风险）','联盟远征：烧毁病木林 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 967083,'zhCN','联盟远征：血色屠戮 （高危险）' FROM `quest_template` WHERE `ID` = 967083 AND `LogTitle` IN ('联盟远征：血色屠杀（高风险）','联盟远征：血色屠戮 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 967084,'zhCN','联盟远征：冬泉谷危机 （高危险）' FROM `quest_template` WHERE `ID` = 967084 AND `LogTitle` IN ('联盟远征：冬泉重击（高风险）','联盟远征：冬泉谷危机 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 967085,'zhCN','联盟远征：霜刃豹列阵 （高危险）' FROM `quest_template` WHERE `ID` = 967085 AND `LogTitle` IN ('联盟远征：霜刃豹争斗（高风险）','联盟远征：霜刃豹列阵 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 967097,'zhCN','联盟远征：枭首冲击 （高危险）' FROM `quest_template` WHERE `ID` = 967097 AND `LogTitle` IN ('联盟远征：枭兽猛攻（高风险）','联盟远征：枭首冲击 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 967098,'zhCN','联盟远征：大清洗 （高危险）' FROM `quest_template` WHERE `ID` = 967098 AND `LogTitle` IN ('联盟远征：钴蓝清除（高风险）','联盟远征：大清洗 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980019,'zhCN','为了联盟：一堆…… （高危险）' FROM `quest_template` WHERE `ID` = 980019 AND `LogTitle` IN ('为了联盟：一堆……（高风险）','为了联盟：一堆…… （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980204,'zhCN','为了部落：恐怖血统 （高危险）' FROM `quest_template` WHERE `ID` = 980204 AND `LogTitle` IN ('为了部落：恐怖下降（高风险）','为了部落：恐怖血统 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980205,'zhCN','为了部落：馊主意 （高危险）' FROM `quest_template` WHERE `ID` = 980205 AND `LogTitle` IN ('为了部落：糟糕的建议（高风险）','为了部落：馊主意 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980206,'zhCN','为了部落：山脊战争 （高危险）' FROM `quest_template` WHERE `ID` = 980206 AND `LogTitle` IN ('为了部落：山脊之战（高风险）','为了部落：山脊战争 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980207,'zhCN','为了部落：仇恨与恐惧 （高危险）' FROM `quest_template` WHERE `ID` = 980207 AND `LogTitle` IN ('为了部落：仇恨与恐惧（高风险）','为了部落：仇恨与恐惧 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980220,'zhCN','为了部落：进入生态圆顶！ （高危险）' FROM `quest_template` WHERE `ID` = 980220 AND `LogTitle` IN ('为了部落：进入生态穹顶！（高风险）','为了部落：进入生态圆顶！ （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980221,'zhCN','为了部落：击溃破坏者 （高危险）' FROM `quest_template` WHERE `ID` = 980221 AND `LogTitle` IN ('为了部落：击破碎裂者（高风险）','为了部落：击溃破坏者 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980222,'zhCN','为了部落：你的就是我的 （高危险）' FROM `quest_template` WHERE `ID` = 980222 AND `LogTitle` IN ('为了部落：你的就是我的（高风险）','为了部落：你的就是我的 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980223,'zhCN','为了部落：战争锻造 （高危险）' FROM `quest_template` WHERE `ID` = 980223 AND `LogTitle` IN ('为了部落：战争锻造（高风险）','为了部落：战争锻造 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 980231,'zhCN','为了部落：操作飞升 （高危险）' FROM `quest_template` WHERE `ID` = 980231 AND `LogTitle` IN ('为了部落：工作晋升（高风险）','为了部落：操作飞升 （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 982019,'zhCN','对于军团：一堆…… （高危险）' FROM `quest_template` WHERE `ID` = 982019 AND `LogTitle` IN ('为军团效劳：废料堆的……（高风险）','对于军团：一堆…… （高危险）')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 982257,'zhCN','合约问题' FROM `quest_template` WHERE `ID` = 982257 AND `LogTitle` IN ('合同之忧','合约问题')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 982258,'zhCN','流沙中的低语' FROM `quest_template` WHERE `ID` = 982258 AND `LogTitle` IN ('活沙中的低语','流沙中的低语')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 999933,'zhCN','唾沫浸透的报告' FROM `quest_template` WHERE `ID` = 999933 AND `LogTitle` IN ('被唾液浸湿的报告','唾沫浸透的报告')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005030,'zhCN','微妙局势： 铜矿石' FROM `quest_template` WHERE `ID` = 1005030 AND `LogTitle` IN ('微妙的处境：铜矿','微妙局势： 铜矿石')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005053,'zhCN','微妙局势： 铁锭' FROM `quest_template` WHERE `ID` = 1005053 AND `LogTitle` IN ('微妙的处境：铁锭','微妙局势： 铁锭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005092,'zhCN','微妙局势： 奥术水晶' FROM `quest_template` WHERE `ID` = 1005092 AND `LogTitle` IN ('微妙的情况：奥术水晶','微妙局势： 奥术水晶')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005109,'zhCN','微妙局势： 跌打草' FROM `quest_template` WHERE `ID` = 1005109 AND `LogTitle` IN ('微妙的处境：跌打草','微妙局势： 跌打草')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005124,'zhCN','微妙局势： 幽灵菇' FROM `quest_template` WHERE `ID` = 1005124 AND `LogTitle` IN ('微妙的情况：幽灵菇','微妙局势： 幽灵菇')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005161,'zhCN','微妙局势： 重皮' FROM `quest_template` WHERE `ID` = 1005161 AND `LogTitle` IN ('微妙的处境：重皮','微妙局势： 重皮')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005170,'zhCN','微妙局势： 飞蛇鳞片' FROM `quest_template` WHERE `ID` = 1005170 AND `LogTitle` IN ('微妙的情况：变异鳞片','微妙局势： 飞蛇鳞片')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005177,'zhCN','微妙局势： 龟壳' FROM `quest_template` WHERE `ID` = 1005177 AND `LogTitle` IN ('微妙的处境：龟鳞','微妙局势： 龟壳')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005259,'zhCN','微妙局势： 铁网蛛丝' FROM `quest_template` WHERE `ID` = 1005259 AND `LogTitle` IN ('微妙的情况：铁网蛛丝','微妙局势： 铁网蛛丝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005301,'zhCN','物资短缺： 初级法力药水' FROM `quest_template` WHERE `ID` = 1005301 AND `LogTitle` IN ('供应短缺：初级法力药水','物资短缺： 初级法力药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005318,'zhCN','物资短缺： 速游药水' FROM `quest_template` WHERE `ID` = 1005318 AND `LogTitle` IN ('物资短缺：游泳速度药水','物资短缺： 速游药水')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005327,'zhCN','物资短缺： 强效聪颖药剂' FROM `quest_template` WHERE `ID` = 1005327 AND `LogTitle` IN ('物资短缺：强效智力药剂','物资短缺： 强效聪颖药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005348,'zhCN','物资短缺： 劣质青铜胸甲' FROM `quest_template` WHERE `ID` = 1005348 AND `LogTitle` IN ('物资短缺：粗制青铜胸甲','物资短缺： 劣质青铜胸甲')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005359,'zhCN','物资短缺： 铜质重剑' FROM `quest_template` WHERE `ID` = 1005359 AND `LogTitle` IN ('物资短缺：重型铜质阔剑','物资短缺： 铜质重剑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005443,'zhCN','物资短缺： 银触媒' FROM `quest_template` WHERE `ID` = 1005443 AND `LogTitle` IN ('物资短缺：银质触点','物资短缺： 银触媒')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005468,'zhCN','物资短缺： 致密炸药粉' FROM `quest_template` WHERE `ID` = 1005468 AND `LogTitle` IN ('供应短缺：致密炸药粉','物资短缺： 致密炸药粉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005474,'zhCN','物资短缺： 瑟银弹' FROM `quest_template` WHERE `ID` = 1005474 AND `LogTitle` IN ('供应短缺：瑟银弹','物资短缺： 瑟银弹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005552,'zhCN','物资短缺： 蓝色亚麻衬衣' FROM `quest_template` WHERE `ID` = 1005552 AND `LogTitle` IN ('物资短缺：蓝色亚麻衬衫','物资短缺： 蓝色亚麻衬衣')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005585,'zhCN','物资短缺： 白色毛绒裙' FROM `quest_template` WHERE `ID` = 1005585 AND `LogTitle` IN ('物资短缺：白色毛纺连衣裙','物资短缺： 白色毛绒裙')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005646,'zhCN','肉尽其用： 山狗肉排' FROM `quest_template` WHERE `ID` = 1005646 AND `LogTitle` IN ('养家糊口：郊狼牛排','肉尽其用： 山狗肉排')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005647,'zhCN','肉尽其用： 蟹肉蛋糕' FROM `quest_template` WHERE `ID` = 1005647 AND `LogTitle` IN ('维持生计：蟹肉蛋糕','肉尽其用： 蟹肉蛋糕')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005649,'zhCN','肉尽其用： 水煮蚌肉' FROM `quest_template` WHERE `ID` = 1005649 AND `LogTitle` IN ('养家糊口：水煮蛤蜊','肉尽其用： 水煮蚌肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005650,'zhCN','肉尽其用： 地精芥末蘸蚌肉' FROM `quest_template` WHERE `ID` = 1005650 AND `LogTitle` IN ('养家糊口：地精芥末蛤蜊','肉尽其用： 地精芥末蘸蚌肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005653,'zhCN','收尾工作： 绒线绷带' FROM `quest_template` WHERE `ID` = 1005653 AND `LogTitle` IN ('包扎完毕：毛料绷带','收尾工作： 绒线绷带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005654,'zhCN','收尾工作： 厚绒线绷带' FROM `quest_template` WHERE `ID` = 1005654 AND `LogTitle` IN ('包扎完毕：厚毛料绷带','收尾工作： 厚绒线绷带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005655,'zhCN','收尾工作： 丝质绷带' FROM `quest_template` WHERE `ID` = 1005655 AND `LogTitle` IN ('包扎完毕：丝绸绷带','收尾工作： 丝质绷带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005657,'zhCN','收尾工作： 抗毒药剂' FROM `quest_template` WHERE `ID` = 1005657 AND `LogTitle` IN ('包扎完毕：抗毒药剂','收尾工作： 抗毒药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005660,'zhCN','收尾工作： 符文布绷带' FROM `quest_template` WHERE `ID` = 1005660 AND `LogTitle` IN ('包扎收尾：符文布绷带','收尾工作： 符文布绷带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005661,'zhCN','收尾工作： 厚符文布绷带' FROM `quest_template` WHERE `ID` = 1005661 AND `LogTitle` IN ('包扎完毕：厚符文布绷带','收尾工作： 厚符文布绷带')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005664,'zhCN','一线之隔： 新鲜的鼠尾鱼' FROM `quest_template` WHERE `ID` = 1005664 AND `LogTitle` IN ('一线之间：生鼠尾鱼','一线之隔： 新鲜的鼠尾鱼')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1005689,'zhCN','真正的工匠：一些金属锭' FROM `quest_template` WHERE `ID` = 1005689 AND `LogTitle` IN ('真正的工匠：一堆锭','真正的工匠：一些金属锭')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1007453,'zhCN','不当意图：制皮匠的背包' FROM `quest_template` WHERE `ID` = 1007453 AND `LogTitle` IN ('不诚实的意图：制皮工背包','不当意图：制皮匠的背包')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1007496,'zhCN','天然混合物：法能药剂' FROM `quest_template` WHERE `ID` = 1007496 AND `LogTitle` IN ('天然混合：专家药剂','天然混合物：法能药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1007597,'zhCN','天然混合物：特效力量药剂' FROM `quest_template` WHERE `ID` = 1007597 AND `LogTitle` IN ('天然混合：特效力量药剂','天然混合物：特效力量药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1038797,'zhCN','物资短缺： 附魔卷轴：护腕 - 次级力量' FROM `quest_template` WHERE `ID` = 1038797 AND `LogTitle` IN ('供应短缺：附魔护腕 - 次级力量卷轴','物资短缺： 附魔卷轴：护腕 - 次级力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1038884,'zhCN','物资短缺： 附魔卷轴：武器 - 强力智力' FROM `quest_template` WHERE `ID` = 1038884 AND `LogTitle` IN ('供应短缺：附魔武器 - 强效智力卷轴','物资短缺： 附魔卷轴：武器 - 强力智力')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660001,'zhCN','知识腐化' FROM `quest_template` WHERE `ID` = 1660001 AND `LogTitle` IN ('知识腐蚀','知识腐化')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660002,'zhCN','北郡废墟' FROM `quest_template` WHERE `ID` = 1660002 AND `LogTitle` IN ('北郡的废墟','北郡废墟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660003,'zhCN','诅咒姐妹会' FROM `quest_template` WHERE `ID` = 1660003 AND `LogTitle` IN ('被诅咒的姐妹会','诅咒姐妹会')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660004,'zhCN','引发疯狂的话语' FROM `quest_template` WHERE `ID` = 1660004 AND `LogTitle` IN ('牧养疯狂的言语','引发疯狂的话语')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660005,'zhCN','顺流而下的威胁' FROM `quest_template` WHERE `ID` = 1660005 AND `LogTitle` IN ('威胁顺流而下','顺流而下的威胁')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660007,'zhCN','希望之路' FROM `quest_template` WHERE `ID` = 1660007 AND `LogTitle` IN ('一条有希望的路','希望之路')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660008,'zhCN','合适的伪装' FROM `quest_template` WHERE `ID` = 1660008 AND `LogTitle` IN ('合身的伪装','合适的伪装')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660009,'zhCN','光辉陛下' FROM `quest_template` WHERE `ID` = 1660009 AND `LogTitle` IN ('他的辐射陛下','光辉陛下')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660010,'zhCN','破译光辉' FROM `quest_template` WHERE `ID` = 1660010 AND `LogTitle` IN ('破译辐射','破译光辉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660011,'zhCN','浸润众生' FROM `quest_template` WHERE `ID` = 1660011 AND `LogTitle` IN ('浸透民众','浸润众生')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660012,'zhCN','腐臭之路' FROM `quest_template` WHERE `ID` = 1660012 AND `LogTitle` IN ('腐尸之路','腐臭之路')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660013,'zhCN','未归的姐妹' FROM `quest_template` WHERE `ID` = 1660013 AND `LogTitle` IN ('再也没有回来的妹妹','未归的姐妹')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660014,'zhCN','寻觅优质鲜肉' FROM `quest_template` WHERE `ID` = 1660014 AND `LogTitle` IN ('寻找上好的肉','寻觅优质鲜肉')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660015,'zhCN','血肉质变术' FROM `quest_template` WHERE `ID` = 1660015 AND `LogTitle` IN ('血肉转化','血肉质变术')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660016,'zhCN','交融圣宴' FROM `quest_template` WHERE `ID` = 1660016 AND `LogTitle` IN ('圣餐宴会','交融圣宴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660017,'zhCN','花瓣小径' FROM `quest_template` WHERE `ID` = 1660017 AND `LogTitle` IN ('花瓣之路','花瓣小径')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660019,'zhCN','此路不通' FROM `quest_template` WHERE `ID` = 1660019 AND `LogTitle` IN ('道路已封闭','此路不通')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660020,'zhCN','邪恶三重奏' FROM `quest_template` WHERE `ID` = 1660020 AND `LogTitle` IN ('邪恶三灵','邪恶三重奏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660021,'zhCN','愿他重闻世间' FROM `quest_template` WHERE `ID` = 1660021 AND `LogTitle` IN ('让他重闻其声','愿他重闻世间')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660023,'zhCN','以无辜代罪愆' FROM `quest_template` WHERE `ID` = 1660023 AND `LogTitle` IN ('以无辜者换罪人','以无辜代罪愆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660024,'zhCN','心怀善念的怪物' FROM `quest_template` WHERE `ID` = 1660024 AND `LogTitle` IN ('心怀高尚意图的怪物','心怀善念的怪物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660025,'zhCN','不安宁的家族成员' FROM `quest_template` WHERE `ID` = 1660025 AND `LogTitle` IN ('不安息的家族成员','不安宁的家族成员')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660026,'zhCN','不可言说的秘密' FROM `quest_template` WHERE `ID` = 1660026 AND `LogTitle` IN ('难以言说的秘密','不可言说的秘密')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660027,'zhCN','凯恩家族真正的继承人' FROM `quest_template` WHERE `ID` = 1660027 AND `LogTitle` IN ('该隐家族的真正继承人','凯恩家族真正的继承人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660028,'zhCN','贵族传承' FROM `quest_template` WHERE `ID` = 1660028 AND `LogTitle` IN ('高贵的遗产','贵族传承')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660029,'zhCN','沿途结识的伙伴' FROM `quest_template` WHERE `ID` = 1660029 AND `LogTitle` IN ('一路上结交的朋友','沿途结识的伙伴')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660030,'zhCN','死亡与贡品' FROM `quest_template` WHERE `ID` = 1660030 AND `LogTitle` IN ('死亡与献礼','死亡与贡品')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660034,'zhCN','笑里藏杀' FROM `quest_template` WHERE `ID` = 1660034 AND `LogTitle` IN ('笑死','笑里藏杀')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660035,'zhCN','我效忠之人' FROM `quest_template` WHERE `ID` = 1660035 AND `LogTitle` IN ('我向谁奉献','我效忠之人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660036,'zhCN','神谕雕像' FROM `quest_template` WHERE `ID` = 1660036 AND `LogTitle` IN ('神谕神像','神谕雕像')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660037,'zhCN','惶惶人心滋流言' FROM `quest_template` WHERE `ID` = 1660037 AND `LogTitle` IN ('不安引发流言','惶惶人心滋流言')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660038,'zhCN','悲伤至极之人' FROM `quest_template` WHERE `ID` = 1660038 AND `LogTitle` IN ('我们中最悲伤者','悲伤至极之人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660040,'zhCN','躁动脏腑' FROM `quest_template` WHERE `ID` = 1660040 AND `LogTitle` IN ('不安息的内脏','躁动脏腑')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660041,'zhCN','虚掩之门' FROM `quest_template` WHERE `ID` = 1660041 AND `LogTitle` IN ('半掩之门','虚掩之门')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660042,'zhCN','归来' FROM `quest_template` WHERE `ID` = 1660042 AND `LogTitle` IN ('我回来了','归来')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660043,'zhCN','腐肉之争' FROM `quest_template` WHERE `ID` = 1660043 AND `LogTitle` IN ('争抢腐肉','腐肉之争')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660050,'zhCN','药剂师弗雷默' FROM `quest_template` WHERE `ID` = 1660050 AND `LogTitle` IN ('药剂师弗莱默','药剂师弗雷默')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660052,'zhCN','完美声望' FROM `quest_template` WHERE `ID` = 1660052 AND `LogTitle` IN ('一尘不染的声望','完美声望')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660056,'zhCN','阿格利亚的药剂' FROM `quest_template` WHERE `ID` = 1660056 AND `LogTitle` IN ('阿格丽亚的药','阿格利亚的药剂')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660058,'zhCN','虫蛀苹果' FROM `quest_template` WHERE `ID` = 1660058 AND `LogTitle` IN ('虫蛀的苹果','虫蛀苹果')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660061,'zhCN','埃斯格拉莫尔的导师' FROM `quest_template` WHERE `ID` = 1660061 AND `LogTitle` IN ('埃斯格拉莫尔的主人','埃斯格拉莫尔的导师')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660062,'zhCN','希尔萨塔的回响' FROM `quest_template` WHERE `ID` = 1660062 AND `LogTitle` IN ('希尔苏塔的回响','希尔萨塔的回响')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660063,'zhCN','拍卖往事' FROM `quest_template` WHERE `ID` = 1660063 AND `LogTitle` IN ('拍卖过去','拍卖往事')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660064,'zhCN','杜隆塔尔的严峻旱情' FROM `quest_template` WHERE `ID` = 1660064 AND `LogTitle` IN ('杜隆塔尔的严重干旱','杜隆塔尔的严峻旱情')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660066,'zhCN','天际硝烟' FROM `quest_template` WHERE `ID` = 1660066 AND `LogTitle` IN ('地平线上的浓烟','天际硝烟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660068,'zhCN','余烬放逐者' FROM `quest_template` WHERE `ID` = 1660068 AND `LogTitle` IN ('余烬的流放','余烬放逐者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660069,'zhCN','铭记之烟' FROM `quest_template` WHERE `ID` = 1660069 AND `LogTitle` IN ('记忆之烟','铭记之烟')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660071,'zhCN','黑暗预兆' FROM `quest_template` WHERE `ID` = 1660071 AND `LogTitle` IN ('黑暗警告','黑暗预兆')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660073,'zhCN','清剿食腐者' FROM `quest_template` WHERE `ID` = 1660073 AND `LogTitle` IN ('食腐者不得容身','清剿食腐者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660074,'zhCN','泰达希尔蛀虫' FROM `quest_template` WHERE `ID` = 1660074 AND `LogTitle` IN ('泰达希尔的白蚁','泰达希尔蛀虫')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660076,'zhCN','蓬勃发展的产业' FROM `quest_template` WHERE `ID` = 1660076 AND `LogTitle` IN ('日益兴旺的生意','蓬勃发展的产业')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660077,'zhCN','雷酒佳酿' FROM `quest_template` WHERE `ID` = 1660077 AND `LogTitle` IN ('雷酒的啤酒花','雷酒佳酿')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660078,'zhCN','机器人罢工事件' FROM `quest_template` WHERE `ID` = 1660078 AND `LogTitle` IN ('机器人罢工','机器人罢工事件')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660081,'zhCN','审判告解者' FROM `quest_template` WHERE `ID` = 1660081 AND `LogTitle` IN ('审判忏悔者','审判告解者')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660082,'zhCN','众生平等之物' FROM `quest_template` WHERE `ID` = 1660082 AND `LogTitle` IN ('众生平等','众生平等之物')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660084,'zhCN','邪恶一族' FROM `quest_template` WHERE `ID` = 1660084 AND `LogTitle` IN ('邪恶家族','邪恶一族')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660085,'zhCN','艾莉德娜的传家宝' FROM `quest_template` WHERE `ID` = 1660085 AND `LogTitle` IN ('艾莉德娜的遗物','艾莉德娜的传家宝')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1660088,'zhCN','审讯地窖' FROM `quest_template` WHERE `ID` = 1660088 AND `LogTitle` IN ('审判地窖','审讯地窖')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903512,'zhCN','飞升之路: 集合和收藏' FROM `quest_template` WHERE `ID` = 1903512 AND `LogTitle` IN ('飞升之路：收藏与主城','飞升之路: 集合和收藏')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903513,'zhCN','飞升之路: 寻求力量' FROM `quest_template` WHERE `ID` = 1903513 AND `LogTitle` IN ('飞升之路：激活神秘卷轴','飞升之路: 寻求力量')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903520,'zhCN','飞升之路: 升级技能' FROM `quest_template` WHERE `ID` = 1903520 AND `LogTitle` IN ('飞升之路：提升你的法术等级','飞升之路: 升级技能')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903521,'zhCN','飞升之路: 提高你的法术等级' FROM `quest_template` WHERE `ID` = 1903521 AND `LogTitle` IN ('飞升之路：部落的主城！','飞升之路: 提高你的法术等级')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903522,'zhCN','飞升之路: 联盟主城!' FROM `quest_template` WHERE `ID` = 1903522 AND `LogTitle` IN ('飞升之路：联盟的主城！','飞升之路: 联盟主城!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903539,'zhCN','飞升之路：构建自己的梦幻职业' FROM `quest_template` WHERE `ID` = 1903539 AND `LogTitle` IN ('飞升之路：构建你的职业幻想','飞升之路：构建自己的梦幻职业')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903540,'zhCN','P飞升之路：拜访一位旅店老板' FROM `quest_template` WHERE `ID` = 1903540 AND `LogTitle` IN ('飞升之路：拜访旅店老板','P飞升之路：拜访一位旅店老板')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903542,'zhCN','飞升之路：专业' FROM `quest_template` WHERE `ID` = 1903542 AND `LogTitle` IN ('飞升之路：专业的力量','飞升之路：专业')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903546,'zhCN','飞升之路：向飞行管理员报道' FROM `quest_template` WHERE `ID` = 1903546 AND `LogTitle` IN ('飞升之路：向飞行管理员报到','飞升之路：向飞行管理员报道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903547,'zhCN','飞升之路：向飞行管理员报道' FROM `quest_template` WHERE `ID` = 1903547 AND `LogTitle` IN ('飞升之路：向飞行管理员报到','飞升之路：向飞行管理员报道')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903554,'zhCN','飞升之路：学习骑术!' FROM `quest_template` WHERE `ID` = 1903554 AND `LogTitle` IN ('飞升之路：更快的骑术！','飞升之路：学习骑术!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903555,'zhCN','飞升之路：学习骑术!' FROM `quest_template` WHERE `ID` = 1903555 AND `LogTitle` IN ('飞升之路：更快的骑术！','飞升之路：学习骑术!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903556,'zhCN','飞升之路：上马!' FROM `quest_template` WHERE `ID` = 1903556 AND `LogTitle` IN ('飞升之路：上坐骑！','飞升之路：上马!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903557,'zhCN','飞升之路：上马!' FROM `quest_template` WHERE `ID` = 1903557 AND `LogTitle` IN ('飞升之路：上坐骑！','飞升之路：上马!')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903600,'zhCN','飞升之路：每日公告板任务' FROM `quest_template` WHERE `ID` = 1903600 AND `LogTitle` IN ('飞升之路：每日召唤板任务','飞升之路：每日公告板任务')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903601,'zhCN','飞升之路：PvP阶段商人' FROM `quest_template` WHERE `ID` = 1903601 AND `LogTitle` IN ('飞升之路：PvP 进阶商人','飞升之路：PvP阶段商人')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 1903604,'zhCN','飞升之路：PvP阶段供应商' FROM `quest_template` WHERE `ID` = 1903604 AND `LogTitle` IN ('飞升之路：PvP 进阶商人','飞升之路：PvP阶段供应商')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420430,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420430 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420431,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420431 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420432,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420432 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420433,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420433 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420434,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420434 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420435,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420435 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420436,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420436 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420437,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420437 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420438,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420438 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Title`)
SELECT 4420439,'zhCN','飞升之路：新晋骑手' FROM `quest_template` WHERE `ID` = 4420439 AND `LogTitle` IN ('飞升之路：新手骑手','飞升之路：新晋骑手')
ON DUPLICATE KEY UPDATE `Title` = VALUES(`Title`);

UPDATE `quest_template` SET `LogTitle` = '正在冥想的安努' WHERE `ID` = 960 AND `LogTitle` = '安努正在沉思';
UPDATE `quest_template` SET `LogTitle` = '邪铸之死！（高危险）' WHERE `ID` = 1227 AND `LogTitle` = '消灭魔能锻造者！（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：地下城（高危险）' WHERE `ID` = 1228 AND `LogTitle` = '荣誉战斗：地下城（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉之战：祖尔格拉布（高风险）' WHERE `ID` = 1229 AND `LogTitle` = '荣誉战斗：祖尔格拉布（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：熔火之心（高危险）' WHERE `ID` = 1230 AND `LogTitle` = '荣誉战斗：熔火之心（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：奥妮克希亚（高危险）' WHERE `ID` = 1231 AND `LogTitle` = '荣誉战斗：奥妮克希亚（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：黑翼之巢（高危险）' WHERE `ID` = 1232 AND `LogTitle` = '荣誉战斗：黑翼之巢（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：安其拉（高危险）' WHERE `ID` = 1233 AND `LogTitle` = '荣誉战斗：安其拉（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：纳克萨玛斯（高危险）' WHERE `ID` = 1234 AND `LogTitle` = '荣誉战斗：纳克萨玛斯（高风险）';
UPDATE `quest_template` SET `LogTitle` = '哨兵岭的药剂' WHERE `ID` = 1313 AND `LogTitle` = '哨兵岭的药水';
UPDATE `quest_template` SET `LogTitle` = '揭破密码' WHERE `ID` = 1317 AND `LogTitle` = '破译密码';
UPDATE `quest_template` SET `LogTitle` = '苔行蛛精通' WHERE `ID` = 1328 AND `LogTitle` = '苔藓爬行者精通';
UPDATE `quest_template` SET `LogTitle` = '山狮精通' WHERE `ID` = 1330 AND `LogTitle` = '山地狮精通';
UPDATE `quest_template` SET `LogTitle` = '山狮精通 II' WHERE `ID` = 1331 AND `LogTitle` = '山地狮精通 II';
UPDATE `quest_template` SET `LogTitle` = '苔行蛛精通 II' WHERE `ID` = 1332 AND `LogTitle` = '苔藓爬行者精通 II';
UPDATE `quest_template` SET `LogTitle` = '苔行蛛精通 III' WHERE `ID` = 1334 AND `LogTitle` = '苔藓爬行者精通 III';
UPDATE `quest_template` SET `LogTitle` = '山狮精通 III' WHERE `ID` = 1335 AND `LogTitle` = '山地狮精通 III';
UPDATE `quest_template` SET `LogTitle` = '碧蓝矿脉突击' WHERE `ID` = 1337 AND `LogTitle` = '碧蓝矿洞袭击';
UPDATE `quest_template` SET `LogTitle` = '爆炸性开支' WHERE `ID` = 1342 AND `LogTitle` = '爆炸的开销';
UPDATE `quest_template` SET `LogTitle` = '收复奈杉德农场' WHERE `ID` = 1343 AND `LogTitle` = '夺回内桑德农场';
UPDATE `quest_template` SET `LogTitle` = '恐怖野兽' WHERE `ID` = 1344 AND `LogTitle` = '骇人的野兽';
UPDATE `quest_template` SET `LogTitle` = '献给死者的花朵' WHERE `ID` = 1345 AND `LogTitle` = '献给死者的花';
UPDATE `quest_template` SET `LogTitle` = '与死者太近' WHERE `ID` = 1346 AND `LogTitle` = '离死者太近';
UPDATE `quest_template` SET `LogTitle` = '由内而外的腐烂' WHERE `ID` = 1347 AND `LogTitle` = '里外皆腐';
UPDATE `quest_template` SET `LogTitle` = '持续的抱怨' WHERE `ID` = 1349 AND `LogTitle` = '抱怨不休';
UPDATE `quest_template` SET `LogTitle` = '死者所记得的' WHERE `ID` = 1353 AND `LogTitle` = '死者所铭记';
UPDATE `quest_template` SET `LogTitle` = '治疗的痛苦' WHERE `ID` = 1354 AND `LogTitle` = '治愈之痛';
UPDATE `quest_template` SET `LogTitle` = '悲剧性的告别' WHERE `ID` = 1355 AND `LogTitle` = '悲惨的告别';
UPDATE `quest_template` SET `LogTitle` = '银之礼物' WHERE `ID` = 1357 AND `LogTitle` = '白银之礼';
UPDATE `quest_template` SET `LogTitle` = '在死亡的恐惧中' WHERE `ID` = 1377 AND `LogTitle` = '惧于死亡';
UPDATE `quest_template` SET `LogTitle` = '敏感的递送' WHERE `ID` = 1379 AND `LogTitle` = '机密投递';
UPDATE `quest_template` SET `LogTitle` = '最后的怜悯' WHERE `ID` = 1401 AND `LogTitle` = '最后的仁慈';
UPDATE `quest_template` SET `LogTitle` = '回应召唤' WHERE `ID` = 5924 AND `LogTitle` = '响应召唤';
UPDATE `quest_template` SET `LogTitle` = '击败入侵者!' WHERE `ID` = 7788 AND `LogTitle` = '击败入侵者！ (PvP)';
UPDATE `quest_template` SET `LogTitle` = '击败入侵者!' WHERE `ID` = 7871 AND `LogTitle` = '击败入侵者！ (PvP)';
UPDATE `quest_template` SET `LogTitle` = '军备物资' WHERE `ID` = 8378 AND `LogTitle` = '军备之战';
UPDATE `quest_template` SET `LogTitle` = '军备物资' WHERE `ID` = 8379 AND `LogTitle` = '军备之战';
UPDATE `quest_template` SET `LogTitle` = '军备物资' WHERE `ID` = 8382 AND `LogTitle` = '军备之战';
UPDATE `quest_template` SET `LogTitle` = '五枚荣誉徽章换取物资' WHERE `ID` = 8851 AND `LogTitle` = '五部落荣誉徽章';
UPDATE `quest_template` SET `LogTitle` = '公平的补偿' WHERE `ID` = 8931 AND `LogTitle` = '小小的补偿';
UPDATE `quest_template` SET `LogTitle` = '公平的补偿' WHERE `ID` = 8935 AND `LogTitle` = '小小的补偿';
UPDATE `quest_template` SET `LogTitle` = '公平的补偿' WHERE `ID` = 10494 AND `LogTitle` = '小小的补偿';
UPDATE `quest_template` SET `LogTitle` = '公平的补偿' WHERE `ID` = 10495 AND `LogTitle` = '小小的补偿';
UPDATE `quest_template` SET `LogTitle` = '有人说“纪念品”吗?' WHERE `ID` = 11321 AND `LogTitle` = '刚才有人说“纪念品”？';
UPDATE `quest_template` SET `LogTitle` = '有人说“纪念品”吗?' WHERE `ID` = 11413 AND `LogTitle` = '刚才有人说“纪念品”？';
UPDATE `quest_template` SET `LogTitle` = '匕鞘湾潜水' WHERE `ID` = 11443 AND `LogTitle` = '匕鞘湾潜水行动';
UPDATE `quest_template` SET `LogTitle` = '‘鸦腿’丹' WHERE `ID` = 11479 AND `LogTitle` = '“火柴腿”丹';
UPDATE `quest_template` SET `LogTitle` = '‘史酷朵斯’' WHERE `ID` = 11510 AND `LogTitle` = '斯库德';
UPDATE `quest_template` SET `LogTitle` = '解放你的潜能' WHERE `ID` = 11934 AND `LogTitle` = '发掘你的潜力';
UPDATE `quest_template` SET `LogTitle` = '“让火焰来吧!”' WHERE `ID` = 12135 AND `LogTitle` = '“放火过来吧！”';
UPDATE `quest_template` SET `LogTitle` = '“让火焰来吧!”' WHERE `ID` = 12139 AND `LogTitle` = '“放火过来吧！”';
UPDATE `quest_template` SET `LogTitle` = '意外的访客' WHERE `ID` = 12195 AND `LogTitle` = '不速之“客”';
UPDATE `quest_template` SET `LogTitle` = '含泪播种' WHERE `ID` = 12233 AND `LogTitle` = '处理种子';
UPDATE `quest_template` SET `LogTitle` = '冬幕节礼物' WHERE `ID` = 13203 AND `LogTitle` = '冬幕节的礼物';
UPDATE `quest_template` SET `LogTitle` = '被盗物资' WHERE `ID` = 17000 AND `LogTitle` = '被盗的补给品';
UPDATE `quest_template` SET `LogTitle` = '奢华订单' WHERE `ID` = 17001 AND `LogTitle` = '奢华的订单';
UPDATE `quest_template` SET `LogTitle` = '圆滑解决方案' WHERE `ID` = 17003 AND `LogTitle` = '黏滑的溶液';
UPDATE `quest_template` SET `LogTitle` = '最后的纪念' WHERE `ID` = 17005 AND `LogTitle` = '最后的遗物';
UPDATE `quest_template` SET `LogTitle` = '送货到湖畔镇' WHERE `ID` = 17007 AND `LogTitle` = '送往湖畔镇';
UPDATE `quest_template` SET `LogTitle` = '夺回收获' WHERE `ID` = 17008 AND `LogTitle` = '夺回收成';
UPDATE `quest_template` SET `LogTitle` = '水下宝藏' WHERE `ID` = 17009 AND `LogTitle` = '沉没的宝藏';
UPDATE `quest_template` SET `LogTitle` = '河爪种族灭绝' WHERE `ID` = 17011 AND `LogTitle` = '河爪豺狼人灭绝';
UPDATE `quest_template` SET `LogTitle` = '河爪种族灭绝' WHERE `ID` = 17012 AND `LogTitle` = '河爪豺狼人灭绝';
UPDATE `quest_template` SET `LogTitle` = '清理冬泉谷' WHERE `ID` = 17926 AND `LogTitle` = '冬泉清洗';
UPDATE `quest_template` SET `LogTitle` = '枯木和荒芜' WHERE `ID` = 18018 AND `LogTitle` = '木材与枯萎';
UPDATE `quest_template` SET `LogTitle` = '驱散恶魔：驱除碧火' WHERE `ID` = 18019 AND `LogTitle` = '恶魔驱散：驱除碧火';
UPDATE `quest_template` SET `LogTitle` = '瘟疫掠食者成灾' WHERE `ID` = 18030 AND `LogTitle` = '瘟疫的掠食性害虫';
UPDATE `quest_template` SET `LogTitle` = '横扫血色：魔法与力量' WHERE `ID` = 18034 AND `LogTitle` = '血色清扫：魔法与力量';
UPDATE `quest_template` SET `LogTitle` = '干掉血色精英' WHERE `ID` = 18036 AND `LogTitle` = '击溃血色精英';
UPDATE `quest_template` SET `LogTitle` = '奎尔林斯的骚乱' WHERE `ID` = 18044 AND `LogTitle` = '奎尔林斯的不安';
UPDATE `quest_template` SET `LogTitle` = '奎尔林斯的灭亡' WHERE `ID` = 18045 AND `LogTitle` = '地穴爬行者的灭亡';
UPDATE `quest_template` SET `LogTitle` = '该死的饥饿' WHERE `ID` = 18046 AND `LogTitle` = '被诅咒者的饥饿';
UPDATE `quest_template` SET `LogTitle` = '不死的威胁' WHERE `ID` = 18055 AND `LogTitle` = '不朽的威胁';
UPDATE `quest_template` SET `LogTitle` = '粘液化和准备战斗' WHERE `ID` = 18056 AND `LogTitle` = '黏滑备战';
UPDATE `quest_template` SET `LogTitle` = '猩猩战争' WHERE `ID` = 18065 AND `LogTitle` = '大猩猩战争';
UPDATE `quest_template` SET `LogTitle` = '雷加什的阴影' WHERE `ID` = 18090 AND `LogTitle` = '雷加什之影';
UPDATE `quest_template` SET `LogTitle` = '撕裂虫巢' WHERE `ID` = 18104 AND `LogTitle` = '瓦解虫巢';
UPDATE `quest_template` SET `LogTitle` = '暮光之锤的阴影' WHERE `ID` = 18105 AND `LogTitle` = '锤子之影';
UPDATE `quest_template` SET `LogTitle` = '压制雷戈虫巢' WHERE `ID` = 18109 AND `LogTitle` = '肃清雷加虫巢';
UPDATE `quest_template` SET `LogTitle` = '逃跑的那个' WHERE `ID` = 18175 AND `LogTitle` = '逃之夭夭的那只';
UPDATE `quest_template` SET `LogTitle` = '返回莱玛' WHERE `ID` = 18179 AND `LogTitle` = '回到莱玛身边';
UPDATE `quest_template` SET `LogTitle` = '野战医疗：灵纹绷带' WHERE `ID` = 26035 AND `LogTitle` = '战地医师：灵纹绷带';
UPDATE `quest_template` SET `LogTitle` = '調高熱量：魔铁锭' WHERE `ID` = 26053 AND `LogTitle` = '加热：魔铁锭';
UPDATE `quest_template` SET `LogTitle` = '爆破科技' WHERE `ID` = 41715 AND `LogTitle` = '拆除科技';
UPDATE `quest_template` SET `LogTitle` = '守护者的誓言' WHERE `ID` = 49977 AND `LogTitle` = '守护者誓约';
UPDATE `quest_template` SET `LogTitle` = '圣骑士的誓约' WHERE `ID` = 49978 AND `LogTitle` = '圣殿骑士誓言';
UPDATE `quest_template` SET `LogTitle` = '通灵日志' WHERE `ID` = 49982 AND `LogTitle` = '死灵日志';
UPDATE `quest_template` SET `LogTitle` = '烈焰法典' WHERE `ID` = 49983 AND `LogTitle` = '火焰法典';
UPDATE `quest_template` SET `LogTitle` = '禁断论文' WHERE `ID` = 49984 AND `LogTitle` = '禁忌论著';
UPDATE `quest_template` SET `LogTitle` = '工程学手册' WHERE `ID` = 49985 AND `LogTitle` = '工程手册';
UPDATE `quest_template` SET `LogTitle` = '古代石板' WHERE `ID` = 49990 AND `LogTitle` = '古老石板';
UPDATE `quest_template` SET `LogTitle` = '部族卷轴' WHERE `ID` = 49991 AND `LogTitle` = '部落卷轴';
UPDATE `quest_template` SET `LogTitle` = '神圣信函' WHERE `ID` = 49992 AND `LogTitle` = '神圣信件';
UPDATE `quest_template` SET `LogTitle` = '守护者的誓言' WHERE `ID` = 51001 AND `LogTitle` = '守护者誓言';
UPDATE `quest_template` SET `LogTitle` = '圣骑士的誓约' WHERE `ID` = 51002 AND `LogTitle` = '圣殿骑士誓约';
UPDATE `quest_template` SET `LogTitle` = '时空手稿' WHERE `ID` = 51004 AND `LogTitle` = '时光手稿';
UPDATE `quest_template` SET `LogTitle` = '通灵日志' WHERE `ID` = 51005 AND `LogTitle` = '死灵日志';
UPDATE `quest_template` SET `LogTitle` = '禁断论文' WHERE `ID` = 51007 AND `LogTitle` = '禁忌论著';
UPDATE `quest_template` SET `LogTitle` = '工程学手册' WHERE `ID` = 51009 AND `LogTitle` = '工程手册';
UPDATE `quest_template` SET `LogTitle` = '古代石板' WHERE `ID` = 51011 AND `LogTitle` = '古老石板';
UPDATE `quest_template` SET `LogTitle` = '猎人的使命' WHERE `ID` = 51012 AND `LogTitle` = '猎手令状';
UPDATE `quest_template` SET `LogTitle` = '猩红秘术' WHERE `ID` = 52001 AND `LogTitle` = '猩红之术';
UPDATE `quest_template` SET `LogTitle` = '灵魂交汇' WHERE `ID` = 52006 AND `LogTitle` = '灵魂沟通';
UPDATE `quest_template` SET `LogTitle` = '荒野的呼唤' WHERE `ID` = 52009 AND `LogTitle` = '荒野召唤';
UPDATE `quest_template` SET `LogTitle` = '古代铭文' WHERE `ID` = 52010 AND `LogTitle` = '古老符文';
UPDATE `quest_template` SET `LogTitle` = '先祖智慧' WHERE `ID` = 52016 AND `LogTitle` = '祖先智慧';
UPDATE `quest_template` SET `LogTitle` = '愤怒石板' WHERE `ID` = 53000 AND `LogTitle` = '怒火石板';
UPDATE `quest_template` SET `LogTitle` = '深红卷轴' WHERE `ID` = 53001 AND `LogTitle` = '猩红卷轴';
UPDATE `quest_template` SET `LogTitle` = '守护者誓言' WHERE `ID` = 53004 AND `LogTitle` = '守护者誓约';
UPDATE `quest_template` SET `LogTitle` = '灼烧典籍' WHERE `ID` = 53008 AND `LogTitle` = '灼烧之书';
UPDATE `quest_template` SET `LogTitle` = '神圣誓约' WHERE `ID` = 53013 AND `LogTitle` = '神圣誓言';
UPDATE `quest_template` SET `LogTitle` = '灵魂神器' WHERE `ID` = 53016 AND `LogTitle` = '灵魂神像';
UPDATE `quest_template` SET `LogTitle` = '审判官信函' WHERE `ID` = 53017 AND `LogTitle` = '审判官的信件';
UPDATE `quest_template` SET `LogTitle` = '星图' WHERE `ID` = 53201 AND `LogTitle` = '星辰图';
UPDATE `quest_template` SET `LogTitle` = '灼烧典籍' WHERE `ID` = 55100 AND `LogTitle` = '灼烧之书';
UPDATE `quest_template` SET `LogTitle` = '雷霆召唤' WHERE `ID` = 55107 AND `LogTitle` = '雷霆呼唤';
UPDATE `quest_template` SET `LogTitle` = '平原猎人指南' WHERE `ID` = 55110 AND `LogTitle` = '平原猎手指南';
UPDATE `quest_template` SET `LogTitle` = '重生：战场' WHERE `ID` = 80954 AND `LogTitle` = '转生：战场';
UPDATE `quest_template` SET `LogTitle` = '威望：地下城' WHERE `ID` = 80955 AND `LogTitle` = '转生：地下城';
UPDATE `quest_template` SET `LogTitle` = '威望：开放世界' WHERE `ID` = 80956 AND `LogTitle` = '转生：开放世界';
UPDATE `quest_template` SET `LogTitle` = '深入地下城' WHERE `ID` = 81244 AND `LogTitle` = '地下城潜水';
UPDATE `quest_template` SET `LogTitle` = '深入英雄地下城' WHERE `ID` = 81245 AND `LogTitle` = '英雄地下城潜水';
UPDATE `quest_template` SET `LogTitle` = '深入史诗地下城' WHERE `ID` = 81246 AND `LogTitle` = '史诗地下城潜水';
UPDATE `quest_template` SET `LogTitle` = '主城围攻：雷霆崖之战' WHERE `ID` = 81255 AND `LogTitle` = '城市围攻：雷霆崖之战';
UPDATE `quest_template` SET `LogTitle` = '削减数量' WHERE `ID` = 88850 AND `LogTitle` = '削减它们的数量';
UPDATE `quest_template` SET `LogTitle` = '向达斯维船长报告' WHERE `ID` = 88870 AND `LogTitle` = '向暗幕队长复命';
UPDATE `quest_template` SET `LogTitle` = '经典战场 51-60 （胜利）' WHERE `ID` = 90005 AND `LogTitle` = '经典战场 51-59（胜利）';
UPDATE `quest_template` SET `LogTitle` = '经典战场 51-60 （失败）' WHERE `ID` = 90012 AND `LogTitle` = '经典战场 51-59（失败）';
UPDATE `quest_template` SET `LogTitle` = '[随机经典地下城：英雄]' WHERE `ID` = 90189 AND `LogTitle` = '经典随机英雄 60 (首次) [随机经典地下城英雄]';
UPDATE `quest_template` SET `LogTitle` = '经典随机 英雄 60 （第N次） [随机经典地下城英雄]' WHERE `ID` = 90191 AND `LogTitle` = '经典随机英雄 60 (非首次) [随机经典地下城英雄]';
UPDATE `quest_template` SET `LogTitle` = '经典随机 史诗 60 （第1次） [随机经典地下城史诗]' WHERE `ID` = 90209 AND `LogTitle` = '经典随机史诗 60 (首次) [随机经典地下城史诗]';
UPDATE `quest_template` SET `LogTitle` = '经典随机 史诗 60 （第N次） [随机经典地下城史诗]' WHERE `ID` = 90211 AND `LogTitle` = '经典随机史诗 60 (非首次) [随机经典地下城史诗]';
UPDATE `quest_template` SET `LogTitle` = '补给任务' WHERE `ID` = 100073 AND `LogTitle` = '补给行动';
UPDATE `quest_template` SET `LogTitle` = '内部的背叛' WHERE `ID` = 100074 AND `LogTitle` = '内部背叛';
UPDATE `quest_template` SET `LogTitle` = '带领地下城队伍！' WHERE `ID` = 100078 AND `LogTitle` = '领导地下城！';
UPDATE `quest_template` SET `LogTitle` = '狼群之首' WHERE `ID` = 100082 AND `LogTitle` = '群兽之首';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：黑暗之门' WHERE `ID` = 149179 AND `LogTitle` = '飞升之路：黑暗之门';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：试炼与挑战' WHERE `ID` = 149181 AND `LogTitle` = '飞升之路：试炼与挑战';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：试炼与挑战' WHERE `ID` = 149182 AND `LogTitle` = '飞升之路：试炼与挑战';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：神秘附魔品质' WHERE `ID` = 149185 AND `LogTitle` = '飞升之路：神秘附魔品质';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：满载而归' WHERE `ID` = 149186 AND `LogTitle` = '飞升之路：满载';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：激活神秘卷轴' WHERE `ID` = 149187 AND `LogTitle` = '飞升之路：激活神秘卷轴';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：重铸与神秘精华' WHERE `ID` = 149188 AND `LogTitle` = '飞升之路：重铸与神秘萃取物';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：神秘附魔收藏' WHERE `ID` = 149189 AND `LogTitle` = '飞升之路：神秘附魔收藏';
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯的威胁：瑟提斯' WHERE `ID` = 170010 AND `LogTitle` = '对艾泽拉斯的威胁：塞蒂斯';
UPDATE `quest_template` SET `LogTitle` = '艾泽拉斯的威胁：泰拉尔' WHERE `ID` = 170015 AND `LogTitle` = '对艾泽拉斯的威胁：泰拉尔';
UPDATE `quest_template` SET `LogTitle` = '苍白之手的召唤' WHERE `ID` = 175000 AND `LogTitle` = '苍白之境的召唤';
UPDATE `quest_template` SET `LogTitle` = '贵族厅' WHERE `ID` = 175001 AND `LogTitle` = '贵族议会';
UPDATE `quest_template` SET `LogTitle` = '灰空正义' WHERE `ID` = 175003 AND `LogTitle` = '格雷斯基的正义';
UPDATE `quest_template` SET `LogTitle` = '阴谋笔记' WHERE `ID` = 175004 AND `LogTitle` = '阴谋手记';
UPDATE `quest_template` SET `LogTitle` = '信仰理想即是背叛理想' WHERE `ID` = 175005 AND `LogTitle` = '信仰理想，便甘愿背叛它';
UPDATE `quest_template` SET `LogTitle` = '灰空的黑鸦' WHERE `ID` = 175006 AND `LogTitle` = '格雷斯基的黑堡';
UPDATE `quest_template` SET `LogTitle` = '伤口、疤痕与流血' WHERE `ID` = 175007 AND `LogTitle` = '创伤、疤痕与流血';
UPDATE `quest_template` SET `LogTitle` = '日渐短暂' WHERE `ID` = 175008 AND `LogTitle` = '白昼渐短之时';
UPDATE `quest_template` SET `LogTitle` = '援助邓舍尔' WHERE `ID` = 175009 AND `LogTitle` = '驰援邓希尔';
UPDATE `quest_template` SET `LogTitle` = '国王大道之战' WHERE `ID` = 175010 AND `LogTitle` = '王者大道之战';
UPDATE `quest_template` SET `LogTitle` = '援助克雷斯特海恩' WHERE `ID` = 175011 AND `LogTitle` = '驰援克雷斯特海恩';
UPDATE `quest_template` SET `LogTitle` = '圣风悬空修道院' WHERE `ID` = 175012 AND `LogTitle` = '悬空圣风修道院';
UPDATE `quest_template` SET `LogTitle` = '圣风的十字军' WHERE `ID` = 175014 AND `LogTitle` = '圣风十字军';
UPDATE `quest_template` SET `LogTitle` = '污坑净化' WHERE `ID` = 175015 AND `LogTitle` = '肃清污坑';
UPDATE `quest_template` SET `LogTitle` = '污坑 cleansing' WHERE `ID` = 175016 AND `LogTitle` = '净化污坑';
UPDATE `quest_template` SET `LogTitle` = '污秽之王之死' WHERE `ID` = 175017 AND `LogTitle` = '污坑之王必须死';
UPDATE `quest_template` SET `LogTitle` = '路边暴力' WHERE `ID` = 175018 AND `LogTitle` = '路旁的暴行';
UPDATE `quest_template` SET `LogTitle` = '北方之剑' WHERE `ID` = 175019 AND `LogTitle` = '北境之剑';
UPDATE `quest_template` SET `LogTitle` = '从影牙下来' WHERE `ID` = 175020 AND `LogTitle` = '自影井而下';
UPDATE `quest_template` SET `LogTitle` = '钩草疗伤' WHERE `ID` = 175021 AND `LogTitle` = '为伤者采钩草';
UPDATE `quest_template` SET `LogTitle` = '白手套恶作剧' WHERE `ID` = 175022 AND `LogTitle` = '白手套的恶作剧';
UPDATE `quest_template` SET `LogTitle` = '矿井隐藏的秘密' WHERE `ID` = 175023 AND `LogTitle` = '矿洞深处的秘密';
UPDATE `quest_template` SET `LogTitle` = '女巫的援助' WHERE `ID` = 175024 AND `LogTitle` = '女巫之助';
UPDATE `quest_template` SET `LogTitle` = '精灵之尘' WHERE `ID` = 175025 AND `LogTitle` = '妖精之尘';
UPDATE `quest_template` SET `LogTitle` = '安抚内心豺狼人' WHERE `ID` = 175026 AND `LogTitle` = '驯服内心豺狼';
UPDATE `quest_template` SET `LogTitle` = '邓舍尔招牌派' WHERE `ID` = 175028 AND `LogTitle` = '邓希尔招牌馅饼';
UPDATE `quest_template` SET `LogTitle` = '从谷物到面粉' WHERE `ID` = 175029 AND `LogTitle` = '谷粒成粉';
UPDATE `quest_template` SET `LogTitle` = '从田地到餐桌' WHERE `ID` = 175030 AND `LogTitle` = '田间到餐桌';
UPDATE `quest_template` SET `LogTitle` = '甜蜜，甜蜜的耐心' WHERE `ID` = 175031 AND `LogTitle` = '甜蜜的耐心';
UPDATE `quest_template` SET `LogTitle` = '丢失的护身符' WHERE `ID` = 175032 AND `LogTitle` = '遗失的徽章';
UPDATE `quest_template` SET `LogTitle` = '运往天堂的货物' WHERE `ID` = 175033 AND `LogTitle` = '送往天堂的货物';
UPDATE `quest_template` SET `LogTitle` = '熊类肆虐' WHERE `ID` = 175034 AND `LogTitle` = '熊群暴走';
UPDATE `quest_template` SET `LogTitle` = '埃尔德梅恩洞穴' WHERE `ID` = 175036 AND `LogTitle` = '艾尔德梅因洞窟';
UPDATE `quest_template` SET `LogTitle` = '伊尔迪尔力量试炼' WHERE `ID` = 175037 AND `LogTitle` = '艾尔迪尔的力量试炼';
UPDATE `quest_template` SET `LogTitle` = '悬赏人头' WHERE `ID` = 175038 AND `LogTitle` = '人头的代价';
UPDATE `quest_template` SET `LogTitle` = '无谓的死亡，破碎的心' WHERE `ID` = 175040 AND `LogTitle` = '死得无谓，心已破碎';
UPDATE `quest_template` SET `LogTitle` = '没有父母应该埋葬他们的孩子' WHERE `ID` = 175041 AND `LogTitle` = '不该白发人送黑发人';
UPDATE `quest_template` SET `LogTitle` = '下方的噪音' WHERE `ID` = 175042 AND `LogTitle` = '地下异响';
UPDATE `quest_template` SET `LogTitle` = '不惜一切代价' WHERE `ID` = 175043 AND `LogTitle` = '不计任何代价';
UPDATE `quest_template` SET `LogTitle` = '歌唱女巫' WHERE `ID` = 175044 AND `LogTitle` = '歌唱的女巫';
UPDATE `quest_template` SET `LogTitle` = '清理渡口' WHERE `ID` = 175047 AND `LogTitle` = '清剿渡口';
UPDATE `quest_template` SET `LogTitle` = '面纱消逝之处' WHERE `ID` = 175048 AND `LogTitle` = '帷幕渐薄之处';
UPDATE `quest_template` SET `LogTitle` = '鲜血与责任' WHERE `ID` = 175049 AND `LogTitle` = '血与职责';
UPDATE `quest_template` SET `LogTitle` = '牺牲的象征' WHERE `ID` = 175050 AND `LogTitle` = '牺牲的凭证';
UPDATE `quest_template` SET `LogTitle` = '夺回国王大道' WHERE `ID` = 175051 AND `LogTitle` = '夺回王者大道';
UPDATE `quest_template` SET `LogTitle` = '祖拉蒙达之牙' WHERE `ID` = 175052 AND `LogTitle` = '祖拉蒙达之獠';
UPDATE `quest_template` SET `LogTitle` = '巨魔的残酷怜悯' WHERE `ID` = 175053 AND `LogTitle` = '巨魔的残酷仁慈';
UPDATE `quest_template` SET `LogTitle` = '瞭望塔中的庇护' WHERE `ID` = 175055 AND `LogTitle` = '哨塔中的庇护';
UPDATE `quest_template` SET `LogTitle` = '指引霜鬃之手' WHERE `ID` = 175059 AND `LogTitle` = '操纵霜鬃的黑手';
UPDATE `quest_template` SET `LogTitle` = '斯卡伊登村' WHERE `ID` = 175061 AND `LogTitle` = '斯凯德恩村';
UPDATE `quest_template` SET `LogTitle` = '狮鹫开胃菜' WHERE `ID` = 175064 AND `LogTitle` = '狮鹫的开胃菜';
UPDATE `quest_template` SET `LogTitle` = '乘着达尔恩之翼' WHERE `ID` = 175066 AND `LogTitle` = '乘达恩之翼';
UPDATE `quest_template` SET `LogTitle` = '她的黑暗日子' WHERE `ID` = 175067 AND `LogTitle` = '她的至暗时刻';
UPDATE `quest_template` SET `LogTitle` = '鱼人血的代价' WHERE `ID` = 175068 AND `LogTitle` = '以鱼人之血为代价';
UPDATE `quest_template` SET `LogTitle` = '狗头人血的代价' WHERE `ID` = 175070 AND `LogTitle` = '以狗头人之血为代价';
UPDATE `quest_template` SET `LogTitle` = '那个怪物，我丈夫' WHERE `ID` = 175072 AND `LogTitle` = '那个怪物，我的丈夫';
UPDATE `quest_template` SET `LogTitle` = '灰空的奶酪拼盘' WHERE `ID` = 175073 AND `LogTitle` = '格雷斯基的奶酪拼盘';
UPDATE `quest_template` SET `LogTitle` = '风拂牛奶' WHERE `ID` = 175074 AND `LogTitle` = '风袭鲜奶';
UPDATE `quest_template` SET `LogTitle` = '风拂霉菌' WHERE `ID` = 175075 AND `LogTitle` = '风袭霉菌';
UPDATE `quest_template` SET `LogTitle` = '风拂头狼' WHERE `ID` = 175077 AND `LogTitle` = '风袭头狼';
UPDATE `quest_template` SET `LogTitle` = '阿拉塞尔营地' WHERE `ID` = 175078 AND `LogTitle` = '阿拉塞尔的营地';
UPDATE `quest_template` SET `LogTitle` = '宽广慷慨的背脊' WHERE `ID` = 175079 AND `LogTitle` = '宽厚的后背';
UPDATE `quest_template` SET `LogTitle` = '牦牛狩猎' WHERE `ID` = 175082 AND `LogTitle` = '猎取牦牛';
UPDATE `quest_template` SET `LogTitle` = '别向精灵求教' WHERE `ID` = 175083 AND `LogTitle` = '莫向精灵求忠告';
UPDATE `quest_template` SET `LogTitle` = '来自泉水的双耳瓶' WHERE `ID` = 175084 AND `LogTitle` = '泉中陶瓮';
UPDATE `quest_template` SET `LogTitle` = '严酷的教训' WHERE `ID` = 175085 AND `LogTitle` = '残酷的一课';
UPDATE `quest_template` SET `LogTitle` = '凯瑞玻的阴影' WHERE `ID` = 175086 AND `LogTitle` = '凯雷博尔的阴影';
UPDATE `quest_template` SET `LogTitle` = '卡拉波的三人' WHERE `ID` = 175087 AND `LogTitle` = '凯雷博尔三害';
UPDATE `quest_template` SET `LogTitle` = '凯瑞玻的纽带' WHERE `ID` = 175088 AND `LogTitle` = '凯雷博尔的黏合剂';
UPDATE `quest_template` SET `LogTitle` = '暗井伏击' WHERE `ID` = 175089 AND `LogTitle` = '影井伏击';
UPDATE `quest_template` SET `LogTitle` = '及时避免悲剧' WHERE `ID` = 175090 AND `LogTitle` = '及时阻止悲剧';
UPDATE `quest_template` SET `LogTitle` = '号角吹响之时' WHERE `ID` = 175091 AND `LogTitle` = '号角响起之时';
UPDATE `quest_template` SET `LogTitle` = '通知领主' WHERE `ID` = 175093 AND `LogTitle` = '通知参议员';
UPDATE `quest_template` SET `LogTitle` = '潜伏在树林中的危险' WHERE `ID` = 175094 AND `LogTitle` = '林中潜伏的危机';
UPDATE `quest_template` SET `LogTitle` = '贝洛莱特精灵' WHERE `ID` = 175095 AND `LogTitle` = '贝洛莱特妖精';
UPDATE `quest_template` SET `LogTitle` = '不易平息的愤怒' WHERE `ID` = 175096 AND `LogTitle` = '难平的怒火';
UPDATE `quest_template` SET `LogTitle` = '他们只能用生命偿还的债务' WHERE `ID` = 175097 AND `LogTitle` = '以命偿债';
UPDATE `quest_template` SET `LogTitle` = '给树妖的琥珀' WHERE `ID` = 175098 AND `LogTitle` = '树妖的琥珀';
UPDATE `quest_template` SET `LogTitle` = '一切都是分心' WHERE `ID` = 175099 AND `LogTitle` = '全是障眼法';
UPDATE `quest_template` SET `LogTitle` = '艾尔达亚之厅' WHERE `ID` = 175100 AND `LogTitle` = '厄尔达娅之厅';
UPDATE `quest_template` SET `LogTitle` = '大使馆内的邪教' WHERE `ID` = 175101 AND `LogTitle` = '使馆内的教派';
UPDATE `quest_template` SET `LogTitle` = '邪教族长' WHERE `ID` = 175102 AND `LogTitle` = '教派族长';
UPDATE `quest_template` SET `LogTitle` = '新开始的神圣种子' WHERE `ID` = 175103 AND `LogTitle` = '新生的祝福之种';
UPDATE `quest_template` SET `LogTitle` = '我们从森林中获取的东西' WHERE `ID` = 175104 AND `LogTitle` = '取自林间之物';
UPDATE `quest_template` SET `LogTitle` = '桥下的敌人' WHERE `ID` = 175106 AND `LogTitle` = '桥下之敌';
UPDATE `quest_template` SET `LogTitle` = '岩碎之灾' WHERE `ID` = 175107 AND `LogTitle` = '碎岩之劫';
UPDATE `quest_template` SET `LogTitle` = '那些逃离的人' WHERE `ID` = 175108 AND `LogTitle` = '逃亡之人';
UPDATE `quest_template` SET `LogTitle` = '那个命运之夜' WHERE `ID` = 175110 AND `LogTitle` = '那个宿命之夜';
UPDATE `quest_template` SET `LogTitle` = '劳瑞林和泰尔佩里昂' WHERE `ID` = 175111 AND `LogTitle` = '劳瑞林与泰尔佩里昂';
UPDATE `quest_template` SET `LogTitle` = '来自布雷卡格高地的艾尔迪尔' WHERE `ID` = 175112 AND `LogTitle` = '布赖卡格高地的艾尔迪尔';
UPDATE `quest_template` SET `LogTitle` = '布雷卡格高地瞭望塔' WHERE `ID` = 175113 AND `LogTitle` = '布赖卡格高地哨塔';
UPDATE `quest_template` SET `LogTitle` = '酋长赛达恩' WHERE `ID` = 175114 AND `LogTitle` = '赛达恩酋长';
UPDATE `quest_template` SET `LogTitle` = '我噩梦中的女巫' WHERE `ID` = 175116 AND `LogTitle` = '我梦魇中的女巫';
UPDATE `quest_template` SET `LogTitle` = '贝埃尔斯卡达的艾尔迪尔' WHERE `ID` = 175117 AND `LogTitle` = '巴列斯卡达的艾尔迪尔';
UPDATE `quest_template` SET `LogTitle` = '叛逆女巫' WHERE `ID` = 175118 AND `LogTitle` = '叛离的女巫';
UPDATE `quest_template` SET `LogTitle` = '摩根薇娜的沉默者' WHERE `ID` = 175119 AND `LogTitle` = '摩根娜的寂静者';
UPDATE `quest_template` SET `LogTitle` = '渡鸦之死' WHERE `ID` = 175121 AND `LogTitle` = '白嘴鸦必须死';
UPDATE `quest_template` SET `LogTitle` = '塞蕾妮亚的最后一咬' WHERE `ID` = 175122 AND `LogTitle` = '塞伦娅的最后一口';
UPDATE `quest_template` SET `LogTitle` = '死后的忏悔' WHERE `ID` = 175123 AND `LogTitle` = '身后忏悔';
UPDATE `quest_template` SET `LogTitle` = '那场并未发生的刺杀' WHERE `ID` = 175124 AND `LogTitle` = '未遂的暗杀';
UPDATE `quest_template` SET `LogTitle` = '女巫之母的魔法书' WHERE `ID` = 175125 AND `LogTitle` = '巫母的魔典';
UPDATE `quest_template` SET `LogTitle` = '暗影骨渊' WHERE `ID` = 175126 AND `LogTitle` = '影骨深渊';
UPDATE `quest_template` SET `LogTitle` = '羽鳞鱼人' WHERE `ID` = 175129 AND `LogTitle` = '刺鳞鱼人';
UPDATE `quest_template` SET `LogTitle` = '变异鱼人羽刺' WHERE `ID` = 175130 AND `LogTitle` = '变异鱼人棘刺';
UPDATE `quest_template` SET `LogTitle` = '一封加密的信息' WHERE `ID` = 175132 AND `LogTitle` = '加密的讯息';
UPDATE `quest_template` SET `LogTitle` = '毛茸茸的骄傲' WHERE `ID` = 175133 AND `LogTitle` = '牦牛之傲';
UPDATE `quest_template` SET `LogTitle` = '解渴' WHERE `ID` = 175134 AND `LogTitle` = '一解干渴';
UPDATE `quest_template` SET `LogTitle` = '破译密码' WHERE `ID` = 175135 AND `LogTitle` = '破译密文';
UPDATE `quest_template` SET `LogTitle` = '奉将军之命' WHERE `ID` = 175137 AND `LogTitle` = '在将军麾下';
UPDATE `quest_template` SET `LogTitle` = '援助大天线前哨' WHERE `ID` = 175138 AND `LogTitle` = '援助麦坦泰纳前哨';
UPDATE `quest_template` SET `LogTitle` = '深铁中转站的外层水晶' WHERE `ID` = 175139 AND `LogTitle` = '矿道地铁外层水晶';
UPDATE `quest_template` SET `LogTitle` = '大天线车站警报！' WHERE `ID` = 175140 AND `LogTitle` = '麦坦泰纳站警报！';
UPDATE `quest_template` SET `LogTitle` = '警告！击杀！' WHERE `ID` = 175143 AND `LogTitle` = '警告！杀戮！';
UPDATE `quest_template` SET `LogTitle` = '慷慨与责任' WHERE `ID` = 175145 AND `LogTitle` = '慷慨与职责';
UPDATE `quest_template` SET `LogTitle` = '用鲜血染红白雪' WHERE `ID` = 175147 AND `LogTitle` = '让雪地染满他们的血';
UPDATE `quest_template` SET `LogTitle` = '部落干涉' WHERE `ID` = 175151 AND `LogTitle` = '部落插手';
UPDATE `quest_template` SET `LogTitle` = '冬之路' WHERE `ID` = 175152 AND `LogTitle` = '寒冬之路';
UPDATE `quest_template` SET `LogTitle` = '被遗忘的祭坛' WHERE `ID` = 175153 AND `LogTitle` = '几近遗忘的祭坛';
UPDATE `quest_template` SET `LogTitle` = '噬骨巨魔' WHERE `ID` = 175157 AND `LogTitle` = '噬骨者巨魔';
UPDATE `quest_template` SET `LogTitle` = '噬骨巨魔' WHERE `ID` = 175158 AND `LogTitle` = '噬骨者巨魔';
UPDATE `quest_template` SET `LogTitle` = '安祖拉克的亡灵术' WHERE `ID` = 175159 AND `LogTitle` = '安祖拉克之坏死';
UPDATE `quest_template` SET `LogTitle` = '安祖拉克的坏死' WHERE `ID` = 175160 AND `LogTitle` = '安祖拉克之坏死';
UPDATE `quest_template` SET `LogTitle` = '百张嘴待哺' WHERE `ID` = 175161 AND `LogTitle` = '百口待哺';
UPDATE `quest_template` SET `LogTitle` = '一个"智能"蒸汽坦克？' WHERE `ID` = 175162 AND `LogTitle` = '“智能”蒸汽坦克？';
UPDATE `quest_template` SET `LogTitle` = '一切皆循环' WHERE `ID` = 175163 AND `LogTitle` = '凡转动之物皆如此';
UPDATE `quest_template` SET `LogTitle` = '安德拉斯的什一税' WHERE `ID` = 175164 AND `LogTitle` = '安德拉斯特的贡赋';
UPDATE `quest_template` SET `LogTitle` = '旗帜钓鱼' WHERE `ID` = 175165 AND `LogTitle` = '插旗垂钓';
UPDATE `quest_template` SET `LogTitle` = '英雄的葬礼' WHERE `ID` = 175166 AND `LogTitle` = '勇士之葬';
UPDATE `quest_template` SET `LogTitle` = '信仰的飞跃' WHERE `ID` = 175168 AND `LogTitle` = '信仰之跃';
UPDATE `quest_template` SET `LogTitle` = '信仰的飞跃' WHERE `ID` = 175169 AND `LogTitle` = '信仰之跃';
UPDATE `quest_template` SET `LogTitle` = '死者的尊严' WHERE `ID` = 175170 AND `LogTitle` = '逝者的尊严';
UPDATE `quest_template` SET `LogTitle` = '死者的尊严' WHERE `ID` = 175171 AND `LogTitle` = '逝者的尊严';
UPDATE `quest_template` SET `LogTitle` = '葬礼掠夺者' WHERE `ID` = 175172 AND `LogTitle` = '墓地劫掠者';
UPDATE `quest_template` SET `LogTitle` = '葬礼掠夺者' WHERE `ID` = 175173 AND `LogTitle` = '墓地劫掠者';
UPDATE `quest_template` SET `LogTitle` = '百年传统' WHERE `ID` = 175174 AND `LogTitle` = '百年传承';
UPDATE `quest_template` SET `LogTitle` = '百年传统' WHERE `ID` = 175175 AND `LogTitle` = '百年传承';
UPDATE `quest_template` SET `LogTitle` = '霜之 cohort' WHERE `ID` = 175176 AND `LogTitle` = '寒霜之群';
UPDATE `quest_template` SET `LogTitle` = '木材供奉' WHERE `ID` = 175177 AND `LogTitle` = '木柴之祭';
UPDATE `quest_template` SET `LogTitle` = '会众壮大' WHERE `ID` = 175181 AND `LogTitle` = '信众渐增';
UPDATE `quest_template` SET `LogTitle` = '会众壮大' WHERE `ID` = 175182 AND `LogTitle` = '信众渐增';
UPDATE `quest_template` SET `LogTitle` = '督军的核心圈' WHERE `ID` = 175183 AND `LogTitle` = '领主的亲信';
UPDATE `quest_template` SET `LogTitle` = '雪与灰交汇之处' WHERE `ID` = 175184 AND `LogTitle` = '雪与灰之交';
UPDATE `quest_template` SET `LogTitle` = '火焰无心的馈赠' WHERE `ID` = 175185 AND `LogTitle` = '火焰的无心馈赠';
UPDATE `quest_template` SET `LogTitle` = '地狱中的朋友' WHERE `ID` = 175186 AND `LogTitle` = '深渊中的朋友';
UPDATE `quest_template` SET `LogTitle` = '灰烬之荫' WHERE `ID` = 175187 AND `LogTitle` = '灰烬之影';
UPDATE `quest_template` SET `LogTitle` = '残酷者凯瑟瑞克' WHERE `ID` = 175188 AND `LogTitle` = '残暴的凯瑟里克';
UPDATE `quest_template` SET `LogTitle` = '暗影烈焰诞生之地' WHERE `ID` = 175189 AND `LogTitle` = '暗影烈焰之源';
UPDATE `quest_template` SET `LogTitle` = '索尔格里姆的伤口' WHERE `ID` = 175190 AND `LogTitle` = '陶尔格里姆之殇';
UPDATE `quest_template` SET `LogTitle` = '新的险恶号令' WHERE `ID` = 175191 AND `LogTitle` = '阴险的新命令';
UPDATE `quest_template` SET `LogTitle` = '残酷的纪律' WHERE `ID` = 175192 AND `LogTitle` = '残酷纪律';
UPDATE `quest_template` SET `LogTitle` = '棋盘已布' WHERE `ID` = 175195 AND `LogTitle` = '棋局已定';
UPDATE `quest_template` SET `LogTitle` = '背信的野心' WHERE `ID` = 175196 AND `LogTitle` = '奸诈的野心';
UPDATE `quest_template` SET `LogTitle` = '铁枝矿洞中的阴影' WHERE `ID` = 175199 AND `LogTitle` = '铁枝矿洞的阴影';
UPDATE `quest_template` SET `LogTitle` = '超越怜悯的罪孽' WHERE `ID` = 175200 AND `LogTitle` = '罪无可恕';
UPDATE `quest_template` SET `LogTitle` = '矿洞隐藏的秘密' WHERE `ID` = 175201 AND `LogTitle` = '矿洞所藏';
UPDATE `quest_template` SET `LogTitle` = '向灰天汇报' WHERE `ID` = 175202 AND `LogTitle` = '向格雷斯基汇报';
UPDATE `quest_template` SET `LogTitle` = '滔天之罪' WHERE `ID` = 175204 AND `LogTitle` = '枢机之罪';
UPDATE `quest_template` SET `LogTitle` = '冠岩传来的消息' WHERE `ID` = 175205 AND `LogTitle` = '来自克雷斯特海恩的消息';
UPDATE `quest_template` SET `LogTitle` = '各式奶酪' WHERE `ID` = 175206 AND `LogTitle` = '什锦奶酪';
UPDATE `quest_template` SET `LogTitle` = '苍白之触' WHERE `ID` = 175207 AND `LogTitle` = '苍白之境';
UPDATE `quest_template` SET `LogTitle` = '心意转变' WHERE `ID` = 175323 AND `LogTitle` = '回心转意';
UPDATE `quest_template` SET `LogTitle` = '以牙还歌' WHERE `ID` = 175324 AND `LogTitle` = '以牙换歌';
UPDATE `quest_template` SET `LogTitle` = '蒙蔽黑鸦之眼' WHERE `ID` = 175325 AND `LogTitle` = '蒙蔽黑鸦';
UPDATE `quest_template` SET `LogTitle` = '附近的狼群' WHERE `ID` = 175326 AND `LogTitle` = '狼群逼近';
UPDATE `quest_template` SET `LogTitle` = '不过是亡灵法术' WHERE `ID` = 175328 AND `LogTitle` = '不过死灵法术';
UPDATE `quest_template` SET `LogTitle` = '矿藏与炉火之薪' WHERE `ID` = 175330 AND `LogTitle` = '矿脉与燃料';
UPDATE `quest_template` SET `LogTitle` = '歌唱的花朵' WHERE `ID` = 175331 AND `LogTitle` = '歌唱的花';
UPDATE `quest_template` SET `LogTitle` = '附魔小饰品' WHERE `ID` = 175332 AND `LogTitle` = '附魔饰品';
UPDATE `quest_template` SET `LogTitle` = '呆头鸟' WHERE `ID` = 175333 AND `LogTitle` = '骨首之鸟';
UPDATE `quest_template` SET `LogTitle` = '苍白如霜' WHERE `ID` = 175339 AND `LogTitle` = '白如艾尔德弗罗斯特';
UPDATE `quest_template` SET `LogTitle` = '乏味的和平' WHERE `ID` = 175343 AND `LogTitle` = '无聊的和平';
UPDATE `quest_template` SET `LogTitle` = '没有神圣的死者' WHERE `ID` = 175344 AND `LogTitle` = '圣光之下无亡者';
UPDATE `quest_template` SET `LogTitle` = '正义或许盲目，但并非聋哑' WHERE `ID` = 175345 AND `LogTitle` = '正义虽盲却不聋';
UPDATE `quest_template` SET `LogTitle` = '边境上的探子' WHERE `ID` = 175346 AND `LogTitle` = '边境上的眼线';
UPDATE `quest_template` SET `LogTitle` = '暗影矿石' WHERE `ID` = 175347 AND `LogTitle` = '影蚀矿石';
UPDATE `quest_template` SET `LogTitle` = '送往灰天的消息' WHERE `ID` = 175348 AND `LogTitle` = '格雷斯基的消息';
UPDATE `quest_template` SET `LogTitle` = '痒需止痒' WHERE `ID` = 175349 AND `LogTitle` = '止痒良方';
UPDATE `quest_template` SET `LogTitle` = '温和的牛群' WHERE `ID` = 175350 AND `LogTitle` = '温顺的牛群';
UPDATE `quest_template` SET `LogTitle` = '晋升之路：使用你的神秘附魔收藏' WHERE `ID` = 189190 AND `LogTitle` = '飞升之路：使用你的神秘附魔收藏';
UPDATE `quest_template` SET `LogTitle` = '奇袭！' WHERE `ID` = 200000 AND `LogTitle` = '突袭！';
UPDATE `quest_template` SET `LogTitle` = '奇袭！' WHERE `ID` = 200003 AND `LogTitle` = '突然袭击！';
UPDATE `quest_template` SET `LogTitle` = '奇袭！' WHERE `ID` = 200006 AND `LogTitle` = '突袭！';
UPDATE `quest_template` SET `LogTitle` = '奇袭！' WHERE `ID` = 200009 AND `LogTitle` = '突袭！';
UPDATE `quest_template` SET `LogTitle` = '奇袭！' WHERE `ID` = 200012 AND `LogTitle` = '突袭！';
UPDATE `quest_template` SET `LogTitle` = '奇袭！' WHERE `ID` = 200015 AND `LogTitle` = '突袭！';
UPDATE `quest_template` SET `LogTitle` = '鲜血即力量' WHERE `ID` = 200017 AND `LogTitle` = '血即力量';
UPDATE `quest_template` SET `LogTitle` = '鲜血即力量' WHERE `ID` = 200018 AND `LogTitle` = '血即力量';
UPDATE `quest_template` SET `LogTitle` = '鲜血即力量' WHERE `ID` = 200019 AND `LogTitle` = '血即力量';
UPDATE `quest_template` SET `LogTitle` = '鲜血即力量' WHERE `ID` = 200020 AND `LogTitle` = '血即力量';
UPDATE `quest_template` SET `LogTitle` = '走向恶魔之道' WHERE `ID` = 200021 AND `LogTitle` = '步入恶魔之道';
UPDATE `quest_template` SET `LogTitle` = '走向恶魔之道' WHERE `ID` = 200022 AND `LogTitle` = '步入恶魔之道';
UPDATE `quest_template` SET `LogTitle` = '走向恶魔之道' WHERE `ID` = 200023 AND `LogTitle` = '步入恶魔之道';
UPDATE `quest_template` SET `LogTitle` = '“污染”世界' WHERE `ID` = 200024 AND `LogTitle` = '毒害世界';
UPDATE `quest_template` SET `LogTitle` = '“污染”世界' WHERE `ID` = 200025 AND `LogTitle` = '毒害世界';
UPDATE `quest_template` SET `LogTitle` = '“污染”世界' WHERE `ID` = 200026 AND `LogTitle` = '毒害世界';
UPDATE `quest_template` SET `LogTitle` = '医生上线了！' WHERE `ID` = 200027 AND `LogTitle` = '医生来了！';
UPDATE `quest_template` SET `LogTitle` = '谁喊来了巫医？' WHERE `ID` = 200028 AND `LogTitle` = '谁叫了医生？';
UPDATE `quest_template` SET `LogTitle` = '医生上线了！' WHERE `ID` = 200029 AND `LogTitle` = '医生来了！';
UPDATE `quest_template` SET `LogTitle` = '谁喊来了巫医？' WHERE `ID` = 200030 AND `LogTitle` = '谁叫了医生？';
UPDATE `quest_template` SET `LogTitle` = '内心的恶魔' WHERE `ID` = 200034 AND `LogTitle` = '内在的恶魔';
UPDATE `quest_template` SET `LogTitle` = '内心的恶魔' WHERE `ID` = 200035 AND `LogTitle` = '内在的恶魔';
UPDATE `quest_template` SET `LogTitle` = '内心的恶魔' WHERE `ID` = 200036 AND `LogTitle` = '内在的恶魔';
UPDATE `quest_template` SET `LogTitle` = '亡者之召' WHERE `ID` = 200041 AND `LogTitle` = '死亡在召唤';
UPDATE `quest_template` SET `LogTitle` = '召唤亡者' WHERE `ID` = 200042 AND `LogTitle` = '亡者的召唤';
UPDATE `quest_template` SET `LogTitle` = '死亡的召唤' WHERE `ID` = 200043 AND `LogTitle` = '死亡召唤';
UPDATE `quest_template` SET `LogTitle` = '亡者之召' WHERE `ID` = 200044 AND `LogTitle` = '死亡呼唤';
UPDATE `quest_template` SET `LogTitle` = '召唤亡者' WHERE `ID` = 200045 AND `LogTitle` = '亡者召唤';
UPDATE `quest_template` SET `LogTitle` = '亡者之召' WHERE `ID` = 200047 AND `LogTitle` = '死亡在召唤';
UPDATE `quest_template` SET `LogTitle` = '召唤亡者' WHERE `ID` = 200048 AND `LogTitle` = '亡者的召唤';
UPDATE `quest_template` SET `LogTitle` = '亡者之召' WHERE `ID` = 200050 AND `LogTitle` = '死亡在召唤';
UPDATE `quest_template` SET `LogTitle` = '召唤亡者' WHERE `ID` = 200051 AND `LogTitle` = '亡者的召唤';
UPDATE `quest_template` SET `LogTitle` = '亡者之召' WHERE `ID` = 200053 AND `LogTitle` = '死亡在召唤';
UPDATE `quest_template` SET `LogTitle` = '召唤亡者' WHERE `ID` = 200054 AND `LogTitle` = '亡者的召唤';
UPDATE `quest_template` SET `LogTitle` = '开始狩猎' WHERE `ID` = 200055 AND `LogTitle` = '狩猎开始';
UPDATE `quest_template` SET `LogTitle` = '开始狩猎' WHERE `ID` = 200056 AND `LogTitle` = '狩猎开始';
UPDATE `quest_template` SET `LogTitle` = '开始狩猎' WHERE `ID` = 200057 AND `LogTitle` = '狩猎开始';
UPDATE `quest_template` SET `LogTitle` = '丢失的吊坠' WHERE `ID` = 200058 AND `LogTitle` = '遗失的吊坠';
UPDATE `quest_template` SET `LogTitle` = '丢失的吊坠' WHERE `ID` = 200060 AND `LogTitle` = '遗失的项链';
UPDATE `quest_template` SET `LogTitle` = '丢失的吊坠' WHERE `ID` = 200061 AND `LogTitle` = '遗失的吊坠';
UPDATE `quest_template` SET `LogTitle` = '丢失的吊坠' WHERE `ID` = 200062 AND `LogTitle` = '遗失的吊坠';
UPDATE `quest_template` SET `LogTitle` = '丢失的吊坠' WHERE `ID` = 200064 AND `LogTitle` = '遗失的吊坠';
UPDATE `quest_template` SET `LogTitle` = '巧思的巔峰之作！' WHERE `ID` = 200065 AND `LogTitle` = '巧夺天工！';
UPDATE `quest_template` SET `LogTitle` = '巧思的巔峰之作！' WHERE `ID` = 200066 AND `LogTitle` = '巧夺天工！';
UPDATE `quest_template` SET `LogTitle` = '巧思的巔峰之作！' WHERE `ID` = 200067 AND `LogTitle` = '巧夺天工！';
UPDATE `quest_template` SET `LogTitle` = '巧思的巔峰之作！' WHERE `ID` = 200068 AND `LogTitle` = '巧夺天工！';
UPDATE `quest_template` SET `LogTitle` = '巧思的巔峰之作！' WHERE `ID` = 200069 AND `LogTitle` = '巧夺天工！';
UPDATE `quest_template` SET `LogTitle` = '疯狂中！' WHERE `ID` = 200071 AND `LogTitle` = '陷入疯狂！';
UPDATE `quest_template` SET `LogTitle` = '疯狂中！' WHERE `ID` = 200072 AND `LogTitle` = '陷入疯狂！';
UPDATE `quest_template` SET `LogTitle` = '疯狂中！' WHERE `ID` = 200073 AND `LogTitle` = '陷入疯狂！';
UPDATE `quest_template` SET `LogTitle` = '疯狂中！' WHERE `ID` = 200074 AND `LogTitle` = '陷入疯狂！';
UPDATE `quest_template` SET `LogTitle` = '疯狂中！' WHERE `ID` = 200075 AND `LogTitle` = '陷入疯狂！';
UPDATE `quest_template` SET `LogTitle` = '疯狂中！' WHERE `ID` = 200076 AND `LogTitle` = '陷入疯狂！';
UPDATE `quest_template` SET `LogTitle` = '宁静的生活' WHERE `ID` = 200077 AND `LogTitle` = '平静的生活';
UPDATE `quest_template` SET `LogTitle` = '宁静的生活' WHERE `ID` = 200079 AND `LogTitle` = '平静的生活';
UPDATE `quest_template` SET `LogTitle` = '宁静的生活' WHERE `ID` = 200080 AND `LogTitle` = '平静的生活';
UPDATE `quest_template` SET `LogTitle` = '宁静的生活' WHERE `ID` = 200081 AND `LogTitle` = '平静的生活';
UPDATE `quest_template` SET `LogTitle` = '宁静的生活' WHERE `ID` = 200082 AND `LogTitle` = '平静的生活';
UPDATE `quest_template` SET `LogTitle` = '宁静的生活' WHERE `ID` = 200083 AND `LogTitle` = '平静的生活';
UPDATE `quest_template` SET `LogTitle` = '你本身就有用' WHERE `ID` = 200086 AND `LogTitle` = '你自有你的用处';
UPDATE `quest_template` SET `LogTitle` = '为风暴使者而设的任务' WHERE `ID` = 200088 AND `LogTitle` = '风暴使者的任务';
UPDATE `quest_template` SET `LogTitle` = '你本身就有用' WHERE `ID` = 200089 AND `LogTitle` = '发挥你自己的用处';
UPDATE `quest_template` SET `LogTitle` = '为风暴使者而设的任务' WHERE `ID` = 200091 AND `LogTitle` = '风暴使者的工作';
UPDATE `quest_template` SET `LogTitle` = '你本身就有用' WHERE `ID` = 200092 AND `LogTitle` = '你自有你的用处';
UPDATE `quest_template` SET `LogTitle` = '为唤风者而设的任务' WHERE `ID` = 200094 AND `LogTitle` = '风暴使者的任务';
UPDATE `quest_template` SET `LogTitle` = '你本身就有用' WHERE `ID` = 200095 AND `LogTitle` = '你自有你的用处';
UPDATE `quest_template` SET `LogTitle` = '为唤风者而设的任务' WHERE `ID` = 200097 AND `LogTitle` = '风暴使者的任务';
UPDATE `quest_template` SET `LogTitle` = '你本身就有用' WHERE `ID` = 200098 AND `LogTitle` = '你自有你的用处';
UPDATE `quest_template` SET `LogTitle` = '为唤风者而设的任务' WHERE `ID` = 200100 AND `LogTitle` = '风暴使者的任务';
UPDATE `quest_template` SET `LogTitle` = '你本身就有用' WHERE `ID` = 200101 AND `LogTitle` = '你自有你的用处';
UPDATE `quest_template` SET `LogTitle` = '为唤风者而设的任务' WHERE `ID` = 200103 AND `LogTitle` = '风暴使者的任务';
UPDATE `quest_template` SET `LogTitle` = '以力促和' WHERE `ID` = 200114 AND `LogTitle` = '以力量求和平';
UPDATE `quest_template` SET `LogTitle` = '优先防御' WHERE `ID` = 200115 AND `LogTitle` = '防御优先';
UPDATE `quest_template` SET `LogTitle` = '以力促和' WHERE `ID` = 200117 AND `LogTitle` = '以力量求和平';
UPDATE `quest_template` SET `LogTitle` = '以力促和' WHERE `ID` = 200131 AND `LogTitle` = '以力量求和平';
UPDATE `quest_template` SET `LogTitle` = '优先防御' WHERE `ID` = 200132 AND `LogTitle` = '防御优先';
UPDATE `quest_template` SET `LogTitle` = '以力促和' WHERE `ID` = 200134 AND `LogTitle` = '以力量求和平';
UPDATE `quest_template` SET `LogTitle` = '优先防御' WHERE `ID` = 200135 AND `LogTitle` = '防御优先';
UPDATE `quest_template` SET `LogTitle` = '以力促和' WHERE `ID` = 200137 AND `LogTitle` = '以力量求和平';
UPDATE `quest_template` SET `LogTitle` = '优先防御' WHERE `ID` = 200138 AND `LogTitle` = '防御优先';
UPDATE `quest_template` SET `LogTitle` = '以力促和' WHERE `ID` = 200140 AND `LogTitle` = '以力量求和平';
UPDATE `quest_template` SET `LogTitle` = '优先防御' WHERE `ID` = 200141 AND `LogTitle` = '防御优先';
UPDATE `quest_template` SET `LogTitle` = '暗影之地的召唤' WHERE `ID` = 200199 AND `LogTitle` = '暗影界的呼唤';
UPDATE `quest_template` SET `LogTitle` = '开始狩猎' WHERE `ID` = 200255 AND `LogTitle` = '狩猎开始';
UPDATE `quest_template` SET `LogTitle` = '一个小错误' WHERE `ID` = 254000 AND `LogTitle` = '一个小失误';
UPDATE `quest_template` SET `LogTitle` = '我们找到了她！' WHERE `ID` = 254001 AND `LogTitle` = '找到她了！';
UPDATE `quest_template` SET `LogTitle` = '斥候的青睐' WHERE `ID` = 254002 AND `LogTitle` = '斥候的请求';
UPDATE `quest_template` SET `LogTitle` = '真实故事' WHERE `ID` = 254005 AND `LogTitle` = '真相';
UPDATE `quest_template` SET `LogTitle` = '一瓶烈酒' WHERE `ID` = 254006 AND `LogTitle` = '一瓶灵魂';
UPDATE `quest_template` SET `LogTitle` = '寻找治疗方法' WHERE `ID` = 254008 AND `LogTitle` = '寻找解药';
UPDATE `quest_template` SET `LogTitle` = '危险样本' WHERE `ID` = 254009 AND `LogTitle` = '危险的样本';
UPDATE `quest_template` SET `LogTitle` = '女王法令' WHERE `ID` = 254012 AND `LogTitle` = '女王的敕令';
UPDATE `quest_template` SET `LogTitle` = '阿维安娜的玫瑰' WHERE `ID` = 254013 AND `LogTitle` = '阿维安娜之玫瑰';
UPDATE `quest_template` SET `LogTitle` = '转回' WHERE `ID` = 254015 AND `LogTitle` = '逆转';
UPDATE `quest_template` SET `LogTitle` = '卑微的职责' WHERE `ID` = 254053 AND `LogTitle` = '一份卑微的职责';
UPDATE `quest_template` SET `LogTitle` = '巴尔尼尔的安息' WHERE `ID` = 254054 AND `LogTitle` = '巴尼尔家的安息';
UPDATE `quest_template` SET `LogTitle` = '暗色犬的零食' WHERE `ID` = 254055 AND `LogTitle` = '黑暗猎犬的零食';
UPDATE `quest_template` SET `LogTitle` = '战生之地："低牙"' WHERE `ID` = 254059 AND `LogTitle` = '战铸竞技场：“低牙”';
UPDATE `quest_template` SET `LogTitle` = '战生之地："死啸"' WHERE `ID` = 254060 AND `LogTitle` = '战铸竞技场：“死亡尖啸”';
UPDATE `quest_template` SET `LogTitle` = '战生之地："粉碎者"' WHERE `ID` = 254061 AND `LogTitle` = '战铸竞技场：“粉碎者”';
UPDATE `quest_template` SET `LogTitle` = '战生之地："影血"' WHERE `ID` = 254062 AND `LogTitle` = '战铸竞技场：“影血”';
UPDATE `quest_template` SET `LogTitle` = '战生之地：最后一战' WHERE `ID` = 254063 AND `LogTitle` = '战铸竞技场：最后一战';
UPDATE `quest_template` SET `LogTitle` = '自由的本质' WHERE `ID` = 254064 AND `LogTitle` = '自由的本性';
UPDATE `quest_template` SET `LogTitle` = '米内薇娅的遗产' WHERE `ID` = 254067 AND `LogTitle` = '米内维亚的遗产';
UPDATE `quest_template` SET `LogTitle` = '米内薇娅的过去' WHERE `ID` = 254068 AND `LogTitle` = '米内维亚的往事';
UPDATE `quest_template` SET `LogTitle` = '米内薇娅的命运' WHERE `ID` = 254069 AND `LogTitle` = '米内维亚的命运';
UPDATE `quest_template` SET `LogTitle` = '雷鳞威胁' WHERE `ID` = 254080 AND `LogTitle` = '暴鳞的威胁';
UPDATE `quest_template` SET `LogTitle` = '战士燃料' WHERE `ID` = 254084 AND `LogTitle` = '斗士燃料';
UPDATE `quest_template` SET `LogTitle` = '被黑暗夺走' WHERE `ID` = 254087 AND `LogTitle` = '被黑暗所俘';
UPDATE `quest_template` SET `LogTitle` = '阿德尔的农场' WHERE `ID` = 254088 AND `LogTitle` = '阿德尔的农庄';
UPDATE `quest_template` SET `LogTitle` = '阿德尔的农场' WHERE `ID` = 254089 AND `LogTitle` = '阿德尔的农庄';
UPDATE `quest_template` SET `LogTitle` = '愿我们重聚' WHERE `ID` = 254091 AND `LogTitle` = '愿我们重逢';
UPDATE `quest_template` SET `LogTitle` = '高等精灵的腐蚀' WHERE `ID` = 255029 AND `LogTitle` = '上层精灵的腐化';
UPDATE `quest_template` SET `LogTitle` = '无需申报' WHERE `ID` = 255037 AND `LogTitle` = '无可申报';
UPDATE `quest_template` SET `LogTitle` = '水面上的烟雾' WHERE `ID` = 255048 AND `LogTitle` = '水上之烟';
UPDATE `quest_template` SET `LogTitle` = '电池打捞' WHERE `ID` = 255055 AND `LogTitle` = '电池回收';
UPDATE `quest_template` SET `LogTitle` = '至死不渝' WHERE `ID` = 255067 AND `LogTitle` = '直至死亡将我们分离';
UPDATE `quest_template` SET `LogTitle` = '不完整的订单' WHERE `ID` = 255068 AND `LogTitle` = '未完成的订单';
UPDATE `quest_template` SET `LogTitle` = '死亡带来爱' WHERE `ID` = 255069 AND `LogTitle` = '死亡中诞生爱情';
UPDATE `quest_template` SET `LogTitle` = '对抗污秽的耕作' WHERE `ID` = 255070 AND `LogTitle` = '对抗腐蚀的耕作';
UPDATE `quest_template` SET `LogTitle` = '愚者与污秽' WHERE `ID` = 255072 AND `LogTitle` = '愚者与邪恶';
UPDATE `quest_template` SET `LogTitle` = '爬行的同伴' WHERE `ID` = 255073 AND `LogTitle` = '爬行的同床者';
UPDATE `quest_template` SET `LogTitle` = '汇聚之风' WHERE `ID` = 255075 AND `LogTitle` = '风之汇聚';
UPDATE `quest_template` SET `LogTitle` = '不友好的对手' WHERE `ID` = 255076 AND `LogTitle` = '不友善的对手';
UPDATE `quest_template` SET `LogTitle` = '找到节奏' WHERE `ID` = 255079 AND `LogTitle` = '寻找节奏';
UPDATE `quest_template` SET `LogTitle` = '随节拍跳舞' WHERE `ID` = 255080 AND `LogTitle` = '跟着节拍起舞';
UPDATE `quest_template` SET `LogTitle` = '图书交换' WHERE `ID` = 255097 AND `LogTitle` = '换书';
UPDATE `quest_template` SET `LogTitle` = '维斯普斯特斯' WHERE `ID` = 255099 AND `LogTitle` = '维斯普里斯图斯';
UPDATE `quest_template` SET `LogTitle` = '回到塞莱莎' WHERE `ID` = 255100 AND `LogTitle` = '回到赛拉艾莎身边';
UPDATE `quest_template` SET `LogTitle` = '异界科技' WHERE `ID` = 255102 AND `LogTitle` = '另一个世界的科技';
UPDATE `quest_template` SET `LogTitle` = '丢失的机器人' WHERE `ID` = 255105 AND `LogTitle` = '走失的机器人';
UPDATE `quest_template` SET `LogTitle` = '自毁行为' WHERE `ID` = 255106 AND `LogTitle` = '自毁倾向';
UPDATE `quest_template` SET `LogTitle` = '替代盟友' WHERE `ID` = 255111 AND `LogTitle` = '备选盟友';
UPDATE `quest_template` SET `LogTitle` = '过去的错误' WHERE `ID` = 255112 AND `LogTitle` = '旧日错误';
UPDATE `quest_template` SET `LogTitle` = '豺狼人吃的食物' WHERE `ID` = 255113 AND `LogTitle` = '适合豺狼人的食物';
UPDATE `quest_template` SET `LogTitle` = '收复奥尔瑟的磨坊' WHERE `ID` = 255116 AND `LogTitle` = '夺回奥瑟尔磨坊';
UPDATE `quest_template` SET `LogTitle` = '适合活人的水' WHERE `ID` = 255118 AND `LogTitle` = '适合生者的水';
UPDATE `quest_template` SET `LogTitle` = '适合死人的水' WHERE `ID` = 255119 AND `LogTitle` = '适合死者的水';
UPDATE `quest_template` SET `LogTitle` = '异国口味' WHERE `ID` = 255123 AND `LogTitle` = '异域口味';
UPDATE `quest_template` SET `LogTitle` = '贪食者的贪食' WHERE `ID` = 255124 AND `LogTitle` = '暴食者的暴食';
UPDATE `quest_template` SET `LogTitle` = '吞食者的吞食' WHERE `ID` = 255125 AND `LogTitle` = '吞噬者的饕餮';
UPDATE `quest_template` SET `LogTitle` = '好奇心致死' WHERE `ID` = 255126 AND `LogTitle` = '好奇心害死人';
UPDATE `quest_template` SET `LogTitle` = '寻找灵魂' WHERE `ID` = 255127 AND `LogTitle` = '寻觅灵魂';
UPDATE `quest_template` SET `LogTitle` = '缺乏法力' WHERE `ID` = 255128 AND `LogTitle` = '因缺法力';
UPDATE `quest_template` SET `LogTitle` = '给黑暗女士的报告' WHERE `ID` = 255136 AND `LogTitle` = '呈给黑暗女士的报告';
UPDATE `quest_template` SET `LogTitle` = '圣光沐浴的利刃' WHERE `ID` = 255140 AND `LogTitle` = '圣光沐浴的刀锋';
UPDATE `quest_template` SET `LogTitle` = '南海镇的石头' WHERE `ID` = 255141 AND `LogTitle` = '为南海镇采石';
UPDATE `quest_template` SET `LogTitle` = '控制陨石坑' WHERE `ID` = 255143 AND `LogTitle` = '封锁巨坑';
UPDATE `quest_template` SET `LogTitle` = '不受欢迎的 manifestations' WHERE `ID` = 255145 AND `LogTitle` = '不受欢迎的显形';
UPDATE `quest_template` SET `LogTitle` = '苔行蛛精通 IV' WHERE `ID` = 255149 AND `LogTitle` = '苔藓爬行者精通 IV';
UPDATE `quest_template` SET `LogTitle` = '山丘之王' WHERE `ID` = 255150 AND `LogTitle` = '群山之王';
UPDATE `quest_template` SET `LogTitle` = '卑鄙的盗贼' WHERE `ID` = 255151 AND `LogTitle` = '卑劣的窃贼';
UPDATE `quest_template` SET `LogTitle` = '送往米奈希尔的货物' WHERE `ID` = 255153 AND `LogTitle` = '送往米奈希尔';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：外域地下城 [高危险]' WHERE `ID` = 420458 AND `LogTitle` = '荣誉战斗：外域地下城（高风险）';
UPDATE `quest_template` SET `LogTitle` = '荣誉战斗：英雄外域地下城 [高危险]' WHERE `ID` = 420459 AND `LogTitle` = '荣誉战斗：英雄外域地下城（高风险）';
UPDATE `quest_template` SET `LogTitle` = '破冰者冰皮' WHERE `ID` = 500006 AND `LogTitle` = '不破的冰皮';
UPDATE `quest_template` SET `LogTitle` = '盐水中的鲜血' WHERE `ID` = 500008 AND `LogTitle` = '盐水中的血';
UPDATE `quest_template` SET `LogTitle` = '老友记，浑水摸鱼' WHERE `ID` = 500009 AND `LogTitle` = '老友，腥水';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：神秘附魔萃取币' WHERE `ID` = 580134 AND `LogTitle` = '飞升之路：重铸与神秘萃取物';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 收集神秘附魔' WHERE `ID` = 580135 AND `LogTitle` = '飞升之路：神秘附魔收藏';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 藏品拍卖行' WHERE `ID` = 580136 AND `LogTitle` = '飞升之路：外观拍卖';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 幻化' WHERE `ID` = 580137 AND `LogTitle` = '飞升之路：收集幻化外观';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 终极BD' WHERE `ID` = 580138 AND `LogTitle` = '飞升之路：终局构筑';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: PvE等级' WHERE `ID` = 580139 AND `LogTitle` = '飞升之路：PvE 力量';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: PvP等级' WHERE `ID` = 580140 AND `LogTitle` = '飞升之路：PvP 力量';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 装备升级！' WHERE `ID` = 580141 AND `LogTitle` = '飞升之路：装备起来！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 史诗神秘附魔藏品' WHERE `ID` = 580142 AND `LogTitle` = '飞升之路：史诗神秘附魔收藏';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 传说神秘附魔藏品' WHERE `ID` = 580143 AND `LogTitle` = '飞升之路：传说神秘附魔收藏';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 刷副本' WHERE `ID` = 580144 AND `LogTitle` = '飞升之路：地下城潜水';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 英雄副本' WHERE `ID` = 580145 AND `LogTitle` = '飞升之路：英雄地下城';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 弹性团本' WHERE `ID` = 580146 AND `LogTitle` = '飞升之路：普通团队副本';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 大米' WHERE `ID` = 580147 AND `LogTitle` = '飞升之路：史诗地下城';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 大米+' WHERE `ID` = 580148 AND `LogTitle` = '飞升之路：史诗+地下城';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 英雄团本' WHERE `ID` = 580149 AND `LogTitle` = '飞升之路：英雄团队副本';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 飞升团本' WHERE `ID` = 580162 AND `LogTitle` = '飞升之路：飞升团队副本';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 跟竞技场商人谈谈' WHERE `ID` = 580167 AND `LogTitle` = '飞升之路：与竞技场商人交谈';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 多复活 少跑路' WHERE `ID` = 580168 AND `LogTitle` = '飞升之路：少跑路，多复活';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 大师级骑术' WHERE `ID` = 580170 AND `LogTitle` = '飞升之路：史诗骑术';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 双天赋' WHERE `ID` = 580171 AND `LogTitle` = '飞升之路：专精 II';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 虚灵货币' WHERE `ID` = 580172 AND `LogTitle` = '飞升之路：集市代币';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 虚灵商人' WHERE `ID` = 580173 AND `LogTitle` = '飞升之路：虚灵集市';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 贵宾实验传送器' WHERE `ID` = 580174 AND `LogTitle` = '飞升之路：头等实验传送器';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 演习' WHERE `ID` = 580175 AND `LogTitle` = '飞升之路：战争游戏';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 击杀世界BOSS' WHERE `ID` = 580179 AND `LogTitle` = '飞升之路：击倒世界首领';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 完成一次入侵事件' WHERE `ID` = 580181 AND `LogTitle` = '飞升之路：完成一次入侵';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 给一件物品附魔' WHERE `ID` = 580182 AND `LogTitle` = '飞升之路：使用你的神秘附魔收藏';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 重生' WHERE `ID` = 580183 AND `LogTitle` = '飞升之路：转生';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：完整魔咒强化' WHERE `ID` = 580186 AND `LogTitle` = '飞升之路：完全神秘附魔';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：激活传说魔咒' WHERE `ID` = 580187 AND `LogTitle` = '飞升之路：激活一个传说神秘附魔';
UPDATE `quest_template` SET `LogTitle` = '飞升之路 ：激活史诗魔咒' WHERE `ID` = 580188 AND `LogTitle` = '飞升之路：激活史诗神秘附魔';
UPDATE `quest_template` SET `LogTitle` = '飞升之路 ：魔咒专精' WHERE `ID` = 580189 AND `LogTitle` = '飞升之路：神秘附魔专精';
UPDATE `quest_template` SET `LogTitle` = '飞升之路 ：世界铸造魔咒' WHERE `ID` = 580190 AND `LogTitle` = '飞升之路：世界铸造附魔';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：完整魔咒强化' WHERE `ID` = 580193 AND `LogTitle` = '飞升之路：完全神秘附魔';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：魔咒收藏' WHERE `ID` = 580194 AND `LogTitle` = '飞升之路：神秘附魔收藏家';
UPDATE `quest_template` SET `LogTitle` = '飞升之路狂野抽卡：重抽法术' WHERE `ID` = 580195 AND `LogTitle` = '飞升之路 外卡：重掷法术';
UPDATE `quest_template` SET `LogTitle` = '飞升之路狂野抽卡：重抽天赋' WHERE `ID` = 580196 AND `LogTitle` = '飞升之路 外卡：重掷天赋';
UPDATE `quest_template` SET `LogTitle` = '飞升之路狂野抽卡：锁定法术和天赋' WHERE `ID` = 580197 AND `LogTitle` = '飞升之路 外卡：锁定法术和天赋';
UPDATE `quest_template` SET `LogTitle` = '飞升之路狂野抽卡：技能卡包' WHERE `ID` = 580198 AND `LogTitle` = '飞升之路 外卡：技能卡包';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：技能金卡' WHERE `ID` = 580199 AND `LogTitle` = '飞升之路 外卡：金色技能卡';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：暗月奖券' WHERE `ID` = 580200 AND `LogTitle` = '飞升之路 外卡：暗月奖券';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：激活一张技能卡' WHERE `ID` = 580201 AND `LogTitle` = '飞升之路 外卡：激活技能卡';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：击败拉格纳罗斯' WHERE `ID` = 580208 AND `LogTitle` = '飞升之路：普通：熔火之心';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 奥妮克希亚（60）' WHERE `ID` = 580209 AND `LogTitle` = '飞升之路：普通 - 奥妮克希亚（经典旧世）';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 奈法利安' WHERE `ID` = 580210 AND `LogTitle` = '飞升之路：普通：黑翼之巢';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 无疤者奥斯里安' WHERE `ID` = 580211 AND `LogTitle` = '飞升之路：普通：安其拉废墟';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 克苏恩' WHERE `ID` = 580212 AND `LogTitle` = '飞升之路：普通：安其拉神殿';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：英雄 - 奥妮克希亚（60）' WHERE `ID` = 580215 AND `LogTitle` = '飞升之路：英雄 - 奥妮克希亚（经典旧世）';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：史诗 - 奥妮克希亚（60）' WHERE `ID` = 580221 AND `LogTitle` = '飞升之路：史诗 - 奥妮克希亚（经典旧世）';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 马克扎尔王子' WHERE `ID` = 580231 AND `LogTitle` = '飞升之路：普通：卡拉赞';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 屠龙者格鲁尔' WHERE `ID` = 580232 AND `LogTitle` = '飞升之路：普通：格鲁尔的巢穴';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 玛瑟里顿' WHERE `ID` = 580233 AND `LogTitle` = '飞升之路：普通：玛瑟里顿的巢穴';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 瓦斯琪女士' WHERE `ID` = 580234 AND `LogTitle` = '飞升之路：普通：毒蛇神殿';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 凯尔萨斯·逐日者' WHERE `ID` = 580235 AND `LogTitle` = '飞升之路：普通：风暴要塞';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 祖金' WHERE `ID` = 580236 AND `LogTitle` = '飞升之路：普通：祖阿曼';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 阿克蒙德' WHERE `ID` = 580237 AND `LogTitle` = '飞升之路：普通：海加尔山之战';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 伊利丹-怒风' WHERE `ID` = 580238 AND `LogTitle` = '飞升之路：普通：黑暗神殿';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：普通 - 基尔加丹' WHERE `ID` = 580239 AND `LogTitle` = '飞升之路：普通：太阳井高地';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：英雄 - 马克扎尔王子' WHERE `ID` = 580240 AND `LogTitle` = '飞升之路：英雄 - 玛克扎尔王子';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：英雄 - 瓦斯琪女士' WHERE `ID` = 580243 AND `LogTitle` = '飞升之路：英雄 - 瓦丝琪女士';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：英雄 - 祖金' WHERE `ID` = 580245 AND `LogTitle` = '飞升之路：英雄 - 祖尔金';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：史诗 - 马克扎尔王子' WHERE `ID` = 580249 AND `LogTitle` = '飞升之路：史诗 - 玛克扎尔王子';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：史诗 - 瓦斯琪女士' WHERE `ID` = 580252 AND `LogTitle` = '飞升之路：史诗 - 瓦丝琪女士';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：史诗 - 马克扎尔王子' WHERE `ID` = 580258 AND `LogTitle` = '飞升之路：飞升 - 玛克扎尔王子';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：飞升 - 瓦斯琪女士' WHERE `ID` = 580261 AND `LogTitle` = '飞升之路：飞升 - 瓦丝琪女士';
UPDATE `quest_template` SET `LogTitle` = '进入法力风暴！' WHERE `ID` = 580267 AND `LogTitle` = '飞升之路：进入法力风暴！';
UPDATE `quest_template` SET `LogTitle` = '秘法风暴检查点' WHERE `ID` = 580268 AND `LogTitle` = '飞升之路：法力风暴检查点';
UPDATE `quest_template` SET `LogTitle` = '秘法风暴：50级！' WHERE `ID` = 580269 AND `LogTitle` = '飞升之路：法力风暴第 50 层！';
UPDATE `quest_template` SET `LogTitle` = '法力风暴等级100！' WHERE `ID` = 580270 AND `LogTitle` = '飞升之路：法力风暴第 100 层！';
UPDATE `quest_template` SET `LogTitle` = '法力风暴等级500！' WHERE `ID` = 580271 AND `LogTitle` = '飞升之路：法力风暴第 500 层！';
UPDATE `quest_template` SET `LogTitle` = '法力风暴：打断魔棒' WHERE `ID` = 580273 AND `LogTitle` = '飞升之路：法力风暴打断法杖';
UPDATE `quest_template` SET `LogTitle` = '法力风暴：米尔豪斯机动混合物' WHERE `ID` = 580274 AND `LogTitle` = '飞升之路：法力风暴移动施法';
UPDATE `quest_template` SET `LogTitle` = '法力风暴：疾跑血清' WHERE `ID` = 580275 AND `LogTitle` = '飞升之路：法力风暴疾跑血清';
UPDATE `quest_template` SET `LogTitle` = '法力风暴：升级组件' WHERE `ID` = 580276 AND `LogTitle` = '飞升之路：法力风暴升级';
UPDATE `quest_template` SET `LogTitle` = '无尽法力风暴药水' WHERE `ID` = 580277 AND `LogTitle` = '飞升之路：法力风暴治疗';
UPDATE `quest_template` SET `LogTitle` = '米尔豪斯魔法逃脱药剂' WHERE `ID` = 580278 AND `LogTitle` = '飞升之路：法力风暴防御';
UPDATE `quest_template` SET `LogTitle` = '全装法力风暴套组' WHERE `ID` = 580279 AND `LogTitle` = '飞升之路：填满激活法力风暴法术';
UPDATE `quest_template` SET `LogTitle` = '法力风暴战术药水组合' WHERE `ID` = 580280 AND `LogTitle` = '飞升之路：激活法力风暴法术';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：基础' WHERE `ID` = 580306 AND `LogTitle` = '飞升之路 外卡：基础';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：幸运卷轴' WHERE `ID` = 580307 AND `LogTitle` = '飞升之路 外卡：命运卷轴';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：卷轴回购' WHERE `ID` = 580308 AND `LogTitle` = '飞升之路 外卡：卷轴回购';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：重生' WHERE `ID` = 580309 AND `LogTitle` = '飞升之路 外卡：转生';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：快速抽取' WHERE `ID` = 580310 AND `LogTitle` = '飞升之路 外卡：快速重掷';
UPDATE `quest_template` SET `LogTitle` = '飞升之路白搭模式：快速抽取完整构建' WHERE `ID` = 580311 AND `LogTitle` = '飞升之路 外卡：快速重掷完整构筑';
UPDATE `quest_template` SET `LogTitle` = '战士之信' WHERE `ID` = 650141 AND `LogTitle` = '战士的信件';
UPDATE `quest_template` SET `LogTitle` = '血法师信函' WHERE `ID` = 650142 AND `LogTitle` = '血法师的信件';
UPDATE `quest_template` SET `LogTitle` = '时空信函' WHERE `ID` = 650143 AND `LogTitle` = '时空信件';
UPDATE `quest_template` SET `LogTitle` = '低语法典' WHERE `ID` = 650144 AND `LogTitle` = '低语之书';
UPDATE `quest_template` SET `LogTitle` = '黑暗骑士道' WHERE `ID` = 650147 AND `LogTitle` = '黑暗骑士精神';
UPDATE `quest_template` SET `LogTitle` = '亡者法典' WHERE `ID` = 650148 AND `LogTitle` = '死亡束缚法典';
UPDATE `quest_template` SET `LogTitle` = '守望者的召唤' WHERE `ID` = 650150 AND `LogTitle` = '守望者的呼唤';
UPDATE `quest_template` SET `LogTitle` = '铭文石板' WHERE `ID` = 650152 AND `LogTitle` = '铭刻石板';
UPDATE `quest_template` SET `LogTitle` = '雷霆召唤' WHERE `ID` = 650154 AND `LogTitle` = '雷霆呼唤';
UPDATE `quest_template` SET `LogTitle` = '神圣誓约' WHERE `ID` = 650156 AND `LogTitle` = '神圣誓言';
UPDATE `quest_template` SET `LogTitle` = '剧毒配方' WHERE `ID` = 650158 AND `LogTitle` = '毒素配方';
UPDATE `quest_template` SET `LogTitle` = '审判官法令' WHERE `ID` = 650159 AND `LogTitle` = '审判官的命令';
UPDATE `quest_template` SET `LogTitle` = '热血欢迎' WHERE `ID` = 760000 AND `LogTitle` = '热血相迎';
UPDATE `quest_template` SET `LogTitle` = '无锁不成' WHERE `ID` = 760001 AND `LogTitle` = '无链无获';
UPDATE `quest_template` SET `LogTitle` = '沙丘之下的污染' WHERE `ID` = 909042 AND `LogTitle` = '沙丘下的污秽';
UPDATE `quest_template` SET `LogTitle` = '联盟远征：烧毁病木林 （高危险）' WHERE `ID` = 967082 AND `LogTitle` = '联盟远征：病木林焚毁（高风险）';
UPDATE `quest_template` SET `LogTitle` = '联盟远征：血色屠戮 （高危险）' WHERE `ID` = 967083 AND `LogTitle` = '联盟远征：血色屠杀（高风险）';
UPDATE `quest_template` SET `LogTitle` = '联盟远征：冬泉谷危机 （高危险）' WHERE `ID` = 967084 AND `LogTitle` = '联盟远征：冬泉重击（高风险）';
UPDATE `quest_template` SET `LogTitle` = '联盟远征：霜刃豹列阵 （高危险）' WHERE `ID` = 967085 AND `LogTitle` = '联盟远征：霜刃豹争斗（高风险）';
UPDATE `quest_template` SET `LogTitle` = '联盟远征：枭首冲击 （高危险）' WHERE `ID` = 967097 AND `LogTitle` = '联盟远征：枭兽猛攻（高风险）';
UPDATE `quest_template` SET `LogTitle` = '联盟远征：大清洗 （高危险）' WHERE `ID` = 967098 AND `LogTitle` = '联盟远征：钴蓝清除（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了联盟：一堆…… （高危险）' WHERE `ID` = 980019 AND `LogTitle` = '为了联盟：一堆……（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：恐怖血统 （高危险）' WHERE `ID` = 980204 AND `LogTitle` = '为了部落：恐怖下降（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：馊主意 （高危险）' WHERE `ID` = 980205 AND `LogTitle` = '为了部落：糟糕的建议（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：山脊战争 （高危险）' WHERE `ID` = 980206 AND `LogTitle` = '为了部落：山脊之战（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：仇恨与恐惧 （高危险）' WHERE `ID` = 980207 AND `LogTitle` = '为了部落：仇恨与恐惧（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：进入生态圆顶！ （高危险）' WHERE `ID` = 980220 AND `LogTitle` = '为了部落：进入生态穹顶！（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：击溃破坏者 （高危险）' WHERE `ID` = 980221 AND `LogTitle` = '为了部落：击破碎裂者（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：你的就是我的 （高危险）' WHERE `ID` = 980222 AND `LogTitle` = '为了部落：你的就是我的（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：战争锻造 （高危险）' WHERE `ID` = 980223 AND `LogTitle` = '为了部落：战争锻造（高风险）';
UPDATE `quest_template` SET `LogTitle` = '为了部落：操作飞升 （高危险）' WHERE `ID` = 980231 AND `LogTitle` = '为了部落：工作晋升（高风险）';
UPDATE `quest_template` SET `LogTitle` = '对于军团：一堆…… （高危险）' WHERE `ID` = 982019 AND `LogTitle` = '为军团效劳：废料堆的……（高风险）';
UPDATE `quest_template` SET `LogTitle` = '合约问题' WHERE `ID` = 982257 AND `LogTitle` = '合同之忧';
UPDATE `quest_template` SET `LogTitle` = '流沙中的低语' WHERE `ID` = 982258 AND `LogTitle` = '活沙中的低语';
UPDATE `quest_template` SET `LogTitle` = '唾沫浸透的报告' WHERE `ID` = 999933 AND `LogTitle` = '被唾液浸湿的报告';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 铜矿石' WHERE `ID` = 1005030 AND `LogTitle` = '微妙的处境：铜矿';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 铁锭' WHERE `ID` = 1005053 AND `LogTitle` = '微妙的处境：铁锭';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 奥术水晶' WHERE `ID` = 1005092 AND `LogTitle` = '微妙的情况：奥术水晶';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 跌打草' WHERE `ID` = 1005109 AND `LogTitle` = '微妙的处境：跌打草';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 幽灵菇' WHERE `ID` = 1005124 AND `LogTitle` = '微妙的情况：幽灵菇';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 重皮' WHERE `ID` = 1005161 AND `LogTitle` = '微妙的处境：重皮';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 飞蛇鳞片' WHERE `ID` = 1005170 AND `LogTitle` = '微妙的情况：变异鳞片';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 龟壳' WHERE `ID` = 1005177 AND `LogTitle` = '微妙的处境：龟鳞';
UPDATE `quest_template` SET `LogTitle` = '微妙局势： 铁网蛛丝' WHERE `ID` = 1005259 AND `LogTitle` = '微妙的情况：铁网蛛丝';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 初级法力药水' WHERE `ID` = 1005301 AND `LogTitle` = '供应短缺：初级法力药水';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 速游药水' WHERE `ID` = 1005318 AND `LogTitle` = '物资短缺：游泳速度药水';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 强效聪颖药剂' WHERE `ID` = 1005327 AND `LogTitle` = '物资短缺：强效智力药剂';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 劣质青铜胸甲' WHERE `ID` = 1005348 AND `LogTitle` = '物资短缺：粗制青铜胸甲';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 铜质重剑' WHERE `ID` = 1005359 AND `LogTitle` = '物资短缺：重型铜质阔剑';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 银触媒' WHERE `ID` = 1005443 AND `LogTitle` = '物资短缺：银质触点';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 致密炸药粉' WHERE `ID` = 1005468 AND `LogTitle` = '供应短缺：致密炸药粉';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 瑟银弹' WHERE `ID` = 1005474 AND `LogTitle` = '供应短缺：瑟银弹';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 蓝色亚麻衬衣' WHERE `ID` = 1005552 AND `LogTitle` = '物资短缺：蓝色亚麻衬衫';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 白色毛绒裙' WHERE `ID` = 1005585 AND `LogTitle` = '物资短缺：白色毛纺连衣裙';
UPDATE `quest_template` SET `LogTitle` = '肉尽其用： 山狗肉排' WHERE `ID` = 1005646 AND `LogTitle` = '养家糊口：郊狼牛排';
UPDATE `quest_template` SET `LogTitle` = '肉尽其用： 蟹肉蛋糕' WHERE `ID` = 1005647 AND `LogTitle` = '维持生计：蟹肉蛋糕';
UPDATE `quest_template` SET `LogTitle` = '肉尽其用： 水煮蚌肉' WHERE `ID` = 1005649 AND `LogTitle` = '养家糊口：水煮蛤蜊';
UPDATE `quest_template` SET `LogTitle` = '肉尽其用： 地精芥末蘸蚌肉' WHERE `ID` = 1005650 AND `LogTitle` = '养家糊口：地精芥末蛤蜊';
UPDATE `quest_template` SET `LogTitle` = '收尾工作： 绒线绷带' WHERE `ID` = 1005653 AND `LogTitle` = '包扎完毕：毛料绷带';
UPDATE `quest_template` SET `LogTitle` = '收尾工作： 厚绒线绷带' WHERE `ID` = 1005654 AND `LogTitle` = '包扎完毕：厚毛料绷带';
UPDATE `quest_template` SET `LogTitle` = '收尾工作： 丝质绷带' WHERE `ID` = 1005655 AND `LogTitle` = '包扎完毕：丝绸绷带';
UPDATE `quest_template` SET `LogTitle` = '收尾工作： 抗毒药剂' WHERE `ID` = 1005657 AND `LogTitle` = '包扎完毕：抗毒药剂';
UPDATE `quest_template` SET `LogTitle` = '收尾工作： 符文布绷带' WHERE `ID` = 1005660 AND `LogTitle` = '包扎收尾：符文布绷带';
UPDATE `quest_template` SET `LogTitle` = '收尾工作： 厚符文布绷带' WHERE `ID` = 1005661 AND `LogTitle` = '包扎完毕：厚符文布绷带';
UPDATE `quest_template` SET `LogTitle` = '一线之隔： 新鲜的鼠尾鱼' WHERE `ID` = 1005664 AND `LogTitle` = '一线之间：生鼠尾鱼';
UPDATE `quest_template` SET `LogTitle` = '真正的工匠：一些金属锭' WHERE `ID` = 1005689 AND `LogTitle` = '真正的工匠：一堆锭';
UPDATE `quest_template` SET `LogTitle` = '不当意图：制皮匠的背包' WHERE `ID` = 1007453 AND `LogTitle` = '不诚实的意图：制皮工背包';
UPDATE `quest_template` SET `LogTitle` = '天然混合物：法能药剂' WHERE `ID` = 1007496 AND `LogTitle` = '天然混合：专家药剂';
UPDATE `quest_template` SET `LogTitle` = '天然混合物：特效力量药剂' WHERE `ID` = 1007597 AND `LogTitle` = '天然混合：特效力量药剂';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 附魔卷轴：护腕 - 次级力量' WHERE `ID` = 1038797 AND `LogTitle` = '供应短缺：附魔护腕 - 次级力量卷轴';
UPDATE `quest_template` SET `LogTitle` = '物资短缺： 附魔卷轴：武器 - 强力智力' WHERE `ID` = 1038884 AND `LogTitle` = '供应短缺：附魔武器 - 强效智力卷轴';
UPDATE `quest_template` SET `LogTitle` = '知识腐化' WHERE `ID` = 1660001 AND `LogTitle` = '知识腐蚀';
UPDATE `quest_template` SET `LogTitle` = '北郡废墟' WHERE `ID` = 1660002 AND `LogTitle` = '北郡的废墟';
UPDATE `quest_template` SET `LogTitle` = '诅咒姐妹会' WHERE `ID` = 1660003 AND `LogTitle` = '被诅咒的姐妹会';
UPDATE `quest_template` SET `LogTitle` = '引发疯狂的话语' WHERE `ID` = 1660004 AND `LogTitle` = '牧养疯狂的言语';
UPDATE `quest_template` SET `LogTitle` = '顺流而下的威胁' WHERE `ID` = 1660005 AND `LogTitle` = '威胁顺流而下';
UPDATE `quest_template` SET `LogTitle` = '希望之路' WHERE `ID` = 1660007 AND `LogTitle` = '一条有希望的路';
UPDATE `quest_template` SET `LogTitle` = '合适的伪装' WHERE `ID` = 1660008 AND `LogTitle` = '合身的伪装';
UPDATE `quest_template` SET `LogTitle` = '光辉陛下' WHERE `ID` = 1660009 AND `LogTitle` = '他的辐射陛下';
UPDATE `quest_template` SET `LogTitle` = '破译光辉' WHERE `ID` = 1660010 AND `LogTitle` = '破译辐射';
UPDATE `quest_template` SET `LogTitle` = '浸润众生' WHERE `ID` = 1660011 AND `LogTitle` = '浸透民众';
UPDATE `quest_template` SET `LogTitle` = '腐臭之路' WHERE `ID` = 1660012 AND `LogTitle` = '腐尸之路';
UPDATE `quest_template` SET `LogTitle` = '未归的姐妹' WHERE `ID` = 1660013 AND `LogTitle` = '再也没有回来的妹妹';
UPDATE `quest_template` SET `LogTitle` = '寻觅优质鲜肉' WHERE `ID` = 1660014 AND `LogTitle` = '寻找上好的肉';
UPDATE `quest_template` SET `LogTitle` = '血肉质变术' WHERE `ID` = 1660015 AND `LogTitle` = '血肉转化';
UPDATE `quest_template` SET `LogTitle` = '交融圣宴' WHERE `ID` = 1660016 AND `LogTitle` = '圣餐宴会';
UPDATE `quest_template` SET `LogTitle` = '花瓣小径' WHERE `ID` = 1660017 AND `LogTitle` = '花瓣之路';
UPDATE `quest_template` SET `LogTitle` = '此路不通' WHERE `ID` = 1660019 AND `LogTitle` = '道路已封闭';
UPDATE `quest_template` SET `LogTitle` = '邪恶三重奏' WHERE `ID` = 1660020 AND `LogTitle` = '邪恶三灵';
UPDATE `quest_template` SET `LogTitle` = '愿他重闻世间' WHERE `ID` = 1660021 AND `LogTitle` = '让他重闻其声';
UPDATE `quest_template` SET `LogTitle` = '以无辜代罪愆' WHERE `ID` = 1660023 AND `LogTitle` = '以无辜者换罪人';
UPDATE `quest_template` SET `LogTitle` = '心怀善念的怪物' WHERE `ID` = 1660024 AND `LogTitle` = '心怀高尚意图的怪物';
UPDATE `quest_template` SET `LogTitle` = '不安宁的家族成员' WHERE `ID` = 1660025 AND `LogTitle` = '不安息的家族成员';
UPDATE `quest_template` SET `LogTitle` = '不可言说的秘密' WHERE `ID` = 1660026 AND `LogTitle` = '难以言说的秘密';
UPDATE `quest_template` SET `LogTitle` = '凯恩家族真正的继承人' WHERE `ID` = 1660027 AND `LogTitle` = '该隐家族的真正继承人';
UPDATE `quest_template` SET `LogTitle` = '贵族传承' WHERE `ID` = 1660028 AND `LogTitle` = '高贵的遗产';
UPDATE `quest_template` SET `LogTitle` = '沿途结识的伙伴' WHERE `ID` = 1660029 AND `LogTitle` = '一路上结交的朋友';
UPDATE `quest_template` SET `LogTitle` = '死亡与贡品' WHERE `ID` = 1660030 AND `LogTitle` = '死亡与献礼';
UPDATE `quest_template` SET `LogTitle` = '笑里藏杀' WHERE `ID` = 1660034 AND `LogTitle` = '笑死';
UPDATE `quest_template` SET `LogTitle` = '我效忠之人' WHERE `ID` = 1660035 AND `LogTitle` = '我向谁奉献';
UPDATE `quest_template` SET `LogTitle` = '神谕雕像' WHERE `ID` = 1660036 AND `LogTitle` = '神谕神像';
UPDATE `quest_template` SET `LogTitle` = '惶惶人心滋流言' WHERE `ID` = 1660037 AND `LogTitle` = '不安引发流言';
UPDATE `quest_template` SET `LogTitle` = '悲伤至极之人' WHERE `ID` = 1660038 AND `LogTitle` = '我们中最悲伤者';
UPDATE `quest_template` SET `LogTitle` = '躁动脏腑' WHERE `ID` = 1660040 AND `LogTitle` = '不安息的内脏';
UPDATE `quest_template` SET `LogTitle` = '虚掩之门' WHERE `ID` = 1660041 AND `LogTitle` = '半掩之门';
UPDATE `quest_template` SET `LogTitle` = '归来' WHERE `ID` = 1660042 AND `LogTitle` = '我回来了';
UPDATE `quest_template` SET `LogTitle` = '腐肉之争' WHERE `ID` = 1660043 AND `LogTitle` = '争抢腐肉';
UPDATE `quest_template` SET `LogTitle` = '药剂师弗雷默' WHERE `ID` = 1660050 AND `LogTitle` = '药剂师弗莱默';
UPDATE `quest_template` SET `LogTitle` = '完美声望' WHERE `ID` = 1660052 AND `LogTitle` = '一尘不染的声望';
UPDATE `quest_template` SET `LogTitle` = '阿格利亚的药剂' WHERE `ID` = 1660056 AND `LogTitle` = '阿格丽亚的药';
UPDATE `quest_template` SET `LogTitle` = '虫蛀苹果' WHERE `ID` = 1660058 AND `LogTitle` = '虫蛀的苹果';
UPDATE `quest_template` SET `LogTitle` = '埃斯格拉莫尔的导师' WHERE `ID` = 1660061 AND `LogTitle` = '埃斯格拉莫尔的主人';
UPDATE `quest_template` SET `LogTitle` = '希尔萨塔的回响' WHERE `ID` = 1660062 AND `LogTitle` = '希尔苏塔的回响';
UPDATE `quest_template` SET `LogTitle` = '拍卖往事' WHERE `ID` = 1660063 AND `LogTitle` = '拍卖过去';
UPDATE `quest_template` SET `LogTitle` = '杜隆塔尔的严峻旱情' WHERE `ID` = 1660064 AND `LogTitle` = '杜隆塔尔的严重干旱';
UPDATE `quest_template` SET `LogTitle` = '天际硝烟' WHERE `ID` = 1660066 AND `LogTitle` = '地平线上的浓烟';
UPDATE `quest_template` SET `LogTitle` = '余烬放逐者' WHERE `ID` = 1660068 AND `LogTitle` = '余烬的流放';
UPDATE `quest_template` SET `LogTitle` = '铭记之烟' WHERE `ID` = 1660069 AND `LogTitle` = '记忆之烟';
UPDATE `quest_template` SET `LogTitle` = '黑暗预兆' WHERE `ID` = 1660071 AND `LogTitle` = '黑暗警告';
UPDATE `quest_template` SET `LogTitle` = '清剿食腐者' WHERE `ID` = 1660073 AND `LogTitle` = '食腐者不得容身';
UPDATE `quest_template` SET `LogTitle` = '泰达希尔蛀虫' WHERE `ID` = 1660074 AND `LogTitle` = '泰达希尔的白蚁';
UPDATE `quest_template` SET `LogTitle` = '蓬勃发展的产业' WHERE `ID` = 1660076 AND `LogTitle` = '日益兴旺的生意';
UPDATE `quest_template` SET `LogTitle` = '雷酒佳酿' WHERE `ID` = 1660077 AND `LogTitle` = '雷酒的啤酒花';
UPDATE `quest_template` SET `LogTitle` = '机器人罢工事件' WHERE `ID` = 1660078 AND `LogTitle` = '机器人罢工';
UPDATE `quest_template` SET `LogTitle` = '审判告解者' WHERE `ID` = 1660081 AND `LogTitle` = '审判忏悔者';
UPDATE `quest_template` SET `LogTitle` = '众生平等之物' WHERE `ID` = 1660082 AND `LogTitle` = '众生平等';
UPDATE `quest_template` SET `LogTitle` = '邪恶一族' WHERE `ID` = 1660084 AND `LogTitle` = '邪恶家族';
UPDATE `quest_template` SET `LogTitle` = '艾莉德娜的传家宝' WHERE `ID` = 1660085 AND `LogTitle` = '艾莉德娜的遗物';
UPDATE `quest_template` SET `LogTitle` = '审讯地窖' WHERE `ID` = 1660088 AND `LogTitle` = '审判地窖';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 集合和收藏' WHERE `ID` = 1903512 AND `LogTitle` = '飞升之路：收藏与主城';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 寻求力量' WHERE `ID` = 1903513 AND `LogTitle` = '飞升之路：激活神秘卷轴';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 升级技能' WHERE `ID` = 1903520 AND `LogTitle` = '飞升之路：提升你的法术等级';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 提高你的法术等级' WHERE `ID` = 1903521 AND `LogTitle` = '飞升之路：部落的主城！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路: 联盟主城!' WHERE `ID` = 1903522 AND `LogTitle` = '飞升之路：联盟的主城！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：构建自己的梦幻职业' WHERE `ID` = 1903539 AND `LogTitle` = '飞升之路：构建你的职业幻想';
UPDATE `quest_template` SET `LogTitle` = 'P飞升之路：拜访一位旅店老板' WHERE `ID` = 1903540 AND `LogTitle` = '飞升之路：拜访旅店老板';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：专业' WHERE `ID` = 1903542 AND `LogTitle` = '飞升之路：专业的力量';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：向飞行管理员报道' WHERE `ID` = 1903546 AND `LogTitle` = '飞升之路：向飞行管理员报到';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：向飞行管理员报道' WHERE `ID` = 1903547 AND `LogTitle` = '飞升之路：向飞行管理员报到';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：学习骑术!' WHERE `ID` = 1903554 AND `LogTitle` = '飞升之路：更快的骑术！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：学习骑术!' WHERE `ID` = 1903555 AND `LogTitle` = '飞升之路：更快的骑术！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：上马!' WHERE `ID` = 1903556 AND `LogTitle` = '飞升之路：上坐骑！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：上马!' WHERE `ID` = 1903557 AND `LogTitle` = '飞升之路：上坐骑！';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：每日公告板任务' WHERE `ID` = 1903600 AND `LogTitle` = '飞升之路：每日召唤板任务';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：PvP阶段商人' WHERE `ID` = 1903601 AND `LogTitle` = '飞升之路：PvP 进阶商人';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：PvP阶段供应商' WHERE `ID` = 1903604 AND `LogTitle` = '飞升之路：PvP 进阶商人';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420430 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420431 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420432 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420433 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420434 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420435 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420436 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420437 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420438 AND `LogTitle` = '飞升之路：新手骑手';
UPDATE `quest_template` SET `LogTitle` = '飞升之路：新晋骑手' WHERE `ID` = 4420439 AND `LogTitle` = '飞升之路：新手骑手';

COMMIT;
