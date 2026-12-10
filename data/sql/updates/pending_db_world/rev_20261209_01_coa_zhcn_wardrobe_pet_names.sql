-- CoA: 衣柜宠物 creature_template.name 以 ItemTranslator 为准统一同义不同译。
-- 英文原名桥：patch-M Creature.dbc（仅 entry 50~400 区间可信，该区间是 CoA 自定义宠物；
--  entry > 400 在 patch-M 中是原版魔兽生物、英文桥错位，故本批只覆盖 entry 50~360）。
-- 权威译文源：ItemTranslator data/NPC_Name_Map.lua（英文 -> 中文）。
-- 每条 guard 用旧中文名，幂等；后续若再改动不会覆盖。
-- 已剔除 3 处 ItemTranslator 自身错译，保留服务端原译：
--   entry 96  Aquasteel Golem   水钢魔像   (IT 误译「奥金魔像」，奥金=Arcanite，Aquasteel=水钢)
--   entry 148 Earthshaper Golem 塑地魔像   (IT 误译「塑地者戈隆」，戈隆=Gronn，Golem=魔像)
--   entry 155 Earthwarden Golem 大地守望魔像 (IT 误译「大地守护者戈隆」，同上)
-- Counts: 55 unique guarded statements.
START TRANSACTION;

UPDATE `creature_template` SET `name` = '闪光碎片' WHERE `entry` = 50 AND `name` = '闪耀碎片';
UPDATE `creature_template` SET `name` = '玄武岩粉碎者' WHERE `entry` = 51 AND `name` = '玄武岩破坏者';
UPDATE `creature_template` SET `name` = '银傀儡' WHERE `entry` = 64 AND `name` = '白银魔像';
UPDATE `creature_template` SET `name` = '咒波元素' WHERE `entry` = 76 AND `name` = '法术浪元素';
UPDATE `creature_template` SET `name` = '光耀守望者' WHERE `entry` = 84 AND `name` = '明亮守望者';
UPDATE `creature_template` SET `name` = '腐朽的真菌巨兽' WHERE `entry` = 85 AND `name` = '腐朽真菌兽';
UPDATE `creature_template` SET `name` = '赭色孢芽' WHERE `entry` = 86 AND `name` = '赭色孢子虫';
UPDATE `creature_template` SET `name` = '闪耀守护者' WHERE `entry` = 88 AND `name` = '闪光守护者';
UPDATE `creature_template` SET `name` = '贤者帽' WHERE `entry` = 91 AND `name` = '贤者菇帽';
UPDATE `creature_template` SET `name` = '森林铸魔像' WHERE `entry` = 101 AND `name` = '林铸魔像';
UPDATE `creature_template` SET `name` = '烬石魔像' WHERE `entry` = 104 AND `name` = '余烬石魔像';
UPDATE `creature_template` SET `name` = '紫色铁砧魔像' WHERE `entry` = 110 AND `name` = '紫罗兰铁砧魔像';
UPDATE `creature_template` SET `name` = '休眠的蓝铁魔像' WHERE `entry` = 143 AND `name` = '蛰伏蓝铁魔像';
UPDATE `creature_template` SET `name` = '罪恶碎片守卫' WHERE `entry` = 146 AND `name` = '罪晶守卫';
UPDATE `creature_template` SET `name` = '龙形魔像' WHERE `entry` = 156 AND `name` = '龙族魔像';
UPDATE `creature_template` SET `name` = '邪咒石像' WHERE `entry` = 158 AND `name` = '受咒石守卫';
UPDATE `creature_template` SET `name` = '金色魔像' WHERE `entry` = 159 AND `name` = '黄金魔像';
UPDATE `creature_template` SET `name` = '翠绿漩涡' WHERE `entry` = 164 AND `name` = '碧绿漩涡';
UPDATE `creature_template` SET `name` = '暗影泥潭' WHERE `entry` = 166 AND `name` = '淤泥之影';
UPDATE `creature_template` SET `name` = '藏红花蒸汽' WHERE `entry` = 168 AND `name` = '藏红蒸汽';
UPDATE `creature_template` SET `name` = '苍穹领主斯特拉托斯' WHERE `entry` = 169 AND `name` = '斯特拉托斯，天空领主';
UPDATE `creature_template` SET `name` = '涡轮隆，空中指挥官' WHERE `entry` = 170 AND `name` = '图布隆，空军指挥官';
UPDATE `creature_template` SET `name` = '蓝框微风' WHERE `entry` = 172 AND `name` = '蓝影和风';
UPDATE `creature_template` SET `name` = '泰拉·暴风' WHERE `entry` = 173 AND `name` = '大地风暴';
UPDATE `creature_template` SET `name` = '红玉风缚' WHERE `entry` = 174 AND `name` = '红宝石风桎梏';
UPDATE `creature_template` SET `name` = '金缚之风' WHERE `entry` = 175 AND `name` = '金缚疾风';
UPDATE `creature_template` SET `name` = '缚咒镣铐' WHERE `entry` = 176 AND `name` = '法术束缚者';
UPDATE `creature_template` SET `name` = '绯红缚风者' WHERE `entry` = 177 AND `name` = '绯红缚疾风';
UPDATE `creature_template` SET `name` = '风暴撕裂者，混沌君主' WHERE `entry` = 178 AND `name` = '裂暴者，混沌至尊';
UPDATE `creature_template` SET `name` = '西罗库斯，唤尘者' WHERE `entry` = 179 AND `name` = '西洛克，携尘者';
UPDATE `creature_template` SET `name` = '蓝云狂风' WHERE `entry` = 180 AND `name` = '蓝云疾风';
UPDATE `creature_template` SET `name` = '蓝云微风' WHERE `entry` = 181 AND `name` = '蓝云和风';
UPDATE `creature_template` SET `name` = '海洋风缚' WHERE `entry` = 182 AND `name` = '海洋风桎梏';
UPDATE `creature_template` SET `name` = '绯红泥沼' WHERE `entry` = 183 AND `name` = '绯红淤泥';
UPDATE `creature_template` SET `name` = '暗影软泥怪' WHERE `entry` = 184 AND `name` = '暗影软泥';
UPDATE `creature_template` SET `name` = '海蓝宝石软泥怪' WHERE `entry` = 185 AND `name` = '碧蓝软泥';
UPDATE `creature_template` SET `name` = '绿缚之风' WHERE `entry` = 186 AND `name` = '绿缚阵风';
UPDATE `creature_template` SET `name` = '琥珀焰缚' WHERE `entry` = 187 AND `name` = '琥珀焰束缚体';
UPDATE `creature_template` SET `name` = '红焰束缚' WHERE `entry` = 188 AND `name` = '红焰束缚体';
UPDATE `creature_template` SET `name` = '紫晶热缚' WHERE `entry` = 189 AND `name` = '紫水晶热束缚体';
UPDATE `creature_template` SET `name` = '翡翠火缚' WHERE `entry` = 191 AND `name` = '翡翠焰束缚体';
UPDATE `creature_template` SET `name` = '蓝火束缚' WHERE `entry` = 194 AND `name` = '蓝火花束缚体';
UPDATE `creature_template` SET `name` = '琥珀辉释' WHERE `entry` = 195 AND `name` = '琥珀辉无缚体';
UPDATE `creature_template` SET `name` = '猩焰释放者' WHERE `entry` = 214 AND `name` = '猩红焰无缚体';
UPDATE `creature_template` SET `name` = '蔚蓝烈焰无缚者' WHERE `entry` = 216 AND `name` = '湛蓝焰无缚体';
UPDATE `creature_template` SET `name` = '紫晶辉释' WHERE `entry` = 231 AND `name` = '紫水晶热无缚体';
UPDATE `creature_template` SET `name` = '格林斯帕克·解缚者' WHERE `entry` = 236 AND `name` = '绿火花无缚体';
UPDATE `creature_template` SET `name` = '金色地狱火领主' WHERE `entry` = 245 AND `name` = '黄金炼狱领主';
UPDATE `creature_template` SET `name` = '天蓝炼狱领主' WHERE `entry` = 254 AND `name` = '湛蓝炼狱领主';
UPDATE `creature_template` SET `name` = '翡翠炼狱领主' WHERE `entry` = 256 AND `name` = '翠玉炼狱领主';
UPDATE `creature_template` SET `name` = '邪能之水哨兵' WHERE `entry` = 310 AND `name` = '邪能水哨兵';
UPDATE `creature_template` SET `name` = '绯红潮汐元素' WHERE `entry` = 316 AND `name` = '赤潮元素';
UPDATE `creature_template` SET `name` = '薰衣草奥术束缚者' WHERE `entry` = 355 AND `name` = '薰衣草奥术束缚体';
UPDATE `creature_template` SET `name` = '洋流守护者' WHERE `entry` = 357 AND `name` = '海流守卫';
UPDATE `creature_template` SET `name` = '石水束缚者' WHERE `entry` = 360 AND `name` = '石水束缚体';

COMMIT;
