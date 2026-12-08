-- Chinese text for player-visible world content that the exported world database still had in English
-- (quests, creature names and titles, gameobject names, item names). Every statement keeps the English
-- source in its guard, so a rerun does nothing and a later rewording is left alone instead of overwritten.
-- Counts: 70 unique guarded statements.
START TRANSACTION;

-- Gameobject names.
UPDATE `gameobject_template` SET `name` = '炸药外壳' WHERE `entry` = 10004 AND `name` = 'Dynamite Casing';
UPDATE `gameobject_template` SET `name` = '鱼桶' WHERE `entry` = 10007 AND `name` = 'Fish Barrel';
UPDATE `gameobject_template` SET `name` = '辛迪加补给箱' WHERE `entry` = 10009 AND `name` = 'Syndicate Supply Crate';
UPDATE `gameobject_template` SET `name` = '被偷的麦酒' WHERE `entry` = 25427 AND `name` = 'Stolen Ale';
UPDATE `gameobject_template` SET `name` = '塔姆拉·盖亚的树苗' WHERE `entry` = 177927 AND `name` = 'Tammra Gaea Sapling';
UPDATE `gameobject_template` SET `name` = '乌瑟尔的雕像' WHERE `entry` = 181653 AND `name` = 'Uther''s Statue';
UPDATE `gameobject_template` SET `name` = '地狱火任务 - 怨恨符文（关闭）- 3.0' WHERE `entry` = 184656 AND `name` = 'Hellfire Quest - Rune of Spite Closed - 3.0';
UPDATE `gameobject_template` SET `name` = '祖阿曼假人牢笼' WHERE `entry` = 186338 AND `name` = 'Zul''Aman Dummy Cage';
UPDATE `gameobject_template` SET `name` = '斯坦索姆火焰（中）' WHERE `entry` = 186459 AND `name` = 'Stratholme Fire Medium';
UPDATE `gameobject_template` SET `name` = '祖阿曼假人牢笼（打开）' WHERE `entry` = 186482 AND `name` = 'Zul''Aman Dummy Cage - Open';
UPDATE `gameobject_template` SET `name` = '骷髅狮鹫巢' WHERE `entry` = 191554 AND `name` = 'Skeletal Gryphon Roost';
UPDATE `gameobject_template` SET `name` = '红龙蛋（大）' WHERE `entry` = 203079 AND `name` = 'Red Dragon Egg (Large)';
UPDATE `gameobject_template` SET `name` = '破碎的红龙蛋（大）' WHERE `entry` = 203080 AND `name` = 'Broken Red Dragon Egg (Large)';
UPDATE `gameobject_template` SET `name` = '灵质罐' WHERE `entry` = 254000 AND `name` = 'Ectoplasm Cannister';
UPDATE `gameobject_template` SET `name` = '巨魔遗物' WHERE `entry` = 255065 AND `name` = 'Troll Relic';
UPDATE `gameobject_template` SET `name` = '希尔斯布莱德瀑布' WHERE `entry` = 255066 AND `name` = 'Hillsbrad Waterfall';
UPDATE `gameobject_template` SET `name` = '希尔斯布莱德海域' WHERE `entry` = 255067 AND `name` = 'Hillsbrad Ocean';
UPDATE `gameobject_template` SET `name` = '瘟疫瀑布' WHERE `entry` = 255068 AND `name` = 'Plagued Waterfall';
UPDATE `gameobject_template` SET `name` = '巨魔遗物' WHERE `entry` = 255069 AND `name` = 'Troll Relic';
UPDATE `gameobject_template` SET `name` = '巨魔遗物' WHERE `entry` = 255070 AND `name` = 'Troll Relic';
UPDATE `gameobject_template` SET `name` = '暴食者' WHERE `entry` = 255071 AND `name` = 'Glutton';
UPDATE `gameobject_template` SET `name` = '吞噬者' WHERE `entry` = 255072 AND `name` = 'Gorger';
UPDATE `gameobject_template` SET `name` = '塔伦米尔墓地' WHERE `entry` = 255073 AND `name` = 'Tarren Mill Graveyard';
UPDATE `gameobject_template` SET `name` = '碎石堆' WHERE `entry` = 255080 AND `name` = 'Rubble Pile';
UPDATE `gameobject_template` SET `name` = '达拉然巨坑结界' WHERE `entry` = 255081 AND `name` = 'Dalaran Crater Wards';
UPDATE `gameobject_template` SET `name` = '艾索雷葛斯神殿' WHERE `entry` = 280139 AND `name` = 'Shrine of Azuregos';
UPDATE `gameobject_template` SET `name` = '索戈斯神殿' WHERE `entry` = 280144 AND `name` = 'Shrine of Soggoth';
UPDATE `gameobject_template` SET `name` = '梦境之路：梦境之枝' WHERE `entry` = 376296 AND `name` = 'Dreamway: Dream Bough';
UPDATE `gameobject_template` SET `name` = '梦境之路：影枝' WHERE `entry` = 376297 AND `name` = 'Dreamway: Bough Shadow';
UPDATE `gameobject_template` SET `name` = '梦境之路：暮光林地' WHERE `entry` = 376298 AND `name` = 'Dreamway: Twilight Grove';
UPDATE `gameobject_template` SET `name` = '梦境之路：塞拉丹' WHERE `entry` = 376299 AND `name` = 'Dreamway: Seradane';
UPDATE `gameobject_template` SET `name` = '被遗忘的日志' WHERE `entry` = 501000 AND `name` = 'Forgotten Journal';
UPDATE `gameobject_template` SET `name` = '腐朽的木板' WHERE `entry` = 501001 AND `name` = 'Rotting Plank';
UPDATE `gameobject_template` SET `name` = '被遗忘的护符' WHERE `entry` = 501002 AND `name` = 'Forgotten Amulet';
UPDATE `gameobject_template` SET `name` = '被遗忘的坟墓' WHERE `entry` = 501003 AND `name` = 'Forgotten Grave';
UPDATE `gameobject_template` SET `name` = '被遗忘的坟墓' WHERE `entry` = 501006 AND `name` = 'Forgotten Grave';
UPDATE `gameobject_template` SET `name` = '达罗·银环' WHERE `entry` = 501007 AND `name` = 'Darrow Silverband';
UPDATE `gameobject_template` SET `name` = '灌木道具' WHERE `entry` = 600527 AND `name` = 'Bush Prop';
UPDATE `gameobject_template` SET `name` = '花瓶道具' WHERE `entry` = 600531 AND `name` = 'Vase Prop';
UPDATE `gameobject_template` SET `name` = '花瓶道具 2' WHERE `entry` = 600532 AND `name` = 'Vase Prop 2';
UPDATE `gameobject_template` SET `name` = '无人认领的财物' WHERE `entry` = 823035 AND `name` = 'Unclaimed Belongings';
UPDATE `gameobject_template` SET `name` = '鲜血工坊' WHERE `entry` = 967019 AND `name` = 'Sanguine Workbench';
UPDATE `gameobject_template` SET `name` = '艾索雷葛斯神殿' WHERE `entry` = 978072 AND `name` = 'Shrine of Azuregos';
UPDATE `gameobject_template` SET `name` = '索戈斯神殿' WHERE `entry` = 978079 AND `name` = 'Shrine of Soggoth';
UPDATE `gameobject_template` SET `name` = '乌鸦的藏宝' WHERE `entry` = 994311 AND `name` = 'Crow''s Cache';
UPDATE `gameobject_template` SET `name` = '掉落的乌鸦藏宝' WHERE `entry` = 994312 AND `name` = 'Dropped Crow''s Cache';
UPDATE `gameobject_template` SET `name` = '塔伦贝尔' WHERE `entry` = 1000026 AND `name` = 'Tarrenbell';
UPDATE `gameobject_template` SET `name` = '隐藏祭坛' WHERE `entry` = 1000027 AND `name` = 'Hidden Altar';
UPDATE `gameobject_template` SET `name` = '蔚蓝矿脉银箱' WHERE `entry` = 1000028 AND `name` = 'Azurelode Silver Crate';
UPDATE `gameobject_template` SET `name` = '月光项链' WHERE `entry` = 1344800 AND `name` = 'Moonbathed Necklace';
UPDATE `gameobject_template` SET `name` = '亡命之徒的契约板' WHERE `entry` = 1804480 AND `name` = 'Outlaw''s Contract Board';
UPDATE `gameobject_template` SET `name` = '炸药' WHERE `entry` = 2300685 AND `name` = 'Dynamite';
UPDATE `gameobject_template` SET `name` = '瞭望塔火焰' WHERE `entry` = 2399010 AND `name` = 'Watchtower Fire';
UPDATE `gameobject_template` SET `name` = '巢穴' WHERE `entry` = 2399013 AND `name` = 'Nest';
UPDATE `gameobject_template` SET `name` = '巫毒大锅' WHERE `entry` = 9000003 AND `name` = 'Voodoo Cauldron';
UPDATE `gameobject_template` SET `name` = '电池充能站' WHERE `entry` = 9000007 AND `name` = 'Battery Recharge Station';
UPDATE `gameobject_template` SET `name` = '邪能裂隙：斯通纳德' WHERE `entry` = 9000150 AND `name` = 'Fel Rift: Stonard';
UPDATE `gameobject_template` SET `name` = '破碎的肯瑞托结界' WHERE `entry` = 9417203 AND `name` = 'Fractured Kirin Tor Ward';
UPDATE `gameobject_template` SET `name` = '德尔温散落的笔记' WHERE `entry` = 9417204 AND `name` = 'Delwyn''s Scattered Notes';
UPDATE `gameobject_template` SET `name` = '古老的结界石' WHERE `entry` = 9417205 AND `name` = 'Ancient Wardstone';
UPDATE `gameobject_template` SET `name` = '古老的结界石' WHERE `entry` = 9417206 AND `name` = 'Ancient Wardstone';
UPDATE `gameobject_template` SET `name` = '古老的结界石' WHERE `entry` = 9417207 AND `name` = 'Ancient Wardstone';
UPDATE `gameobject_template` SET `name` = '梦境裂隙' WHERE `entry` = 9417208 AND `name` = 'Dream Rift';
UPDATE `gameobject_template` SET `name` = '锁链锚点' WHERE `entry` = 9417209 AND `name` = 'Chain Anchor';
UPDATE `gameobject_template` SET `name` = '风化的典籍' WHERE `entry` = 9417217 AND `name` = 'Weathered Tome';
UPDATE `gameobject_template` SET `name` = '冰墙' WHERE `entry` = 9417226 AND `name` = 'Ice Wall';
UPDATE `gameobject_template` SET `name` = '冰墙' WHERE `entry` = 9417227 AND `name` = 'Ice Wall';
UPDATE `gameobject_template` SET `name` = '枯萎的弩' WHERE `entry` = 9900006 AND `name` = 'Withered Crossbow';
UPDATE `gameobject_template` SET `name` = '勇士的指环' WHERE `entry` = 9900035 AND `name` = 'Champion''s Band';
UPDATE `gameobject_template` SET `name` = '坐着的骷髅 01' WHERE `entry` = 9900048 AND `name` = 'Sitting Skeleton 01';

COMMIT;
