-- Align the names of the 21 Conquest of Azeroth class bundles with the class names in
-- `ascension_custom_class.name`, and use one uniform "职业捆绑包" suffix without spaces.
-- The old names are guarded exactly, so rerunning this update is a no-op.

START TRANSACTION;

UPDATE `item_template` SET `name` = '死灵法师职业捆绑包' WHERE `entry` = 2615021 AND `name` = '死灵法师职业捆';

UPDATE `item_template` SET `name` = '炎术师职业捆绑包' WHERE `entry` = 2615022 AND `name` = '烈焰术士职业捆';

UPDATE `item_template` SET `name` = '邪教徒职业捆绑包' WHERE `entry` = 2615023 AND `name` = '教徒职业捆';

UPDATE `item_template` SET `name` = '唤星者职业捆绑包' WHERE `entry` = 2615024 AND `name` = '唤星者 职业捆绑包';

UPDATE `item_template` SET `name` = '太阳祭司职业捆绑包' WHERE `entry` = 2615025 AND `name` = '太阳祭司职业捆';

UPDATE `item_template` SET `name` = '工匠职业捆绑包' WHERE `entry` = 2615026 AND `name` = '修补匠职业捆';

UPDATE `item_template` SET `name` = '符文大师职业捆绑包' WHERE `entry` = 2615027 AND `name` = '符文大师 职业捆绑包';

UPDATE `item_template` SET `name` = '仪祭师职业捆绑包' WHERE `entry` = 2615028 AND `name` = '原初者职业捆';

UPDATE `item_template` SET `name` = '死神职业捆绑包' WHERE `entry` = 2615029 AND `name` = '收割者职业捆';

UPDATE `item_template` SET `name` = '剧毒术士职业捆绑包' WHERE `entry` = 2615030 AND `name` = '毒术师职业捆';

UPDATE `item_template` SET `name` = '时光术士职业捆绑包' WHERE `entry` = 2615031 AND `name` = '时序法师 职业捆绑包';

UPDATE `item_template` SET `name` = '血法师职业捆绑包' WHERE `entry` = 2615032 AND `name` = '血法师职业捆';

UPDATE `item_template` SET `name` = '守护者职业捆绑包' WHERE `entry` = 2615033 AND `name` = '守卫职业捆';

UPDATE `item_template` SET `name` = '风暴使者职业捆绑包' WHERE `entry` = 2615034 AND `name` = '风暴使者职业捆';

UPDATE `item_template` SET `name` = '恶魔猎手职业捆绑包' WHERE `entry` = 2615035 AND `name` = '魔誓者 职业捆绑包';

UPDATE `item_template` SET `name` = '野蛮人职业捆绑包' WHERE `entry` = 2615036 AND `name` = '野蛮人 职业捆绑包';

UPDATE `item_template` SET `name` = '巫医职业捆绑包' WHERE `entry` = 2615037 AND `name` = '女巫医生职业捆';

UPDATE `item_template` SET `name` = '猎魔人职业捆绑包' WHERE `entry` = 2615038 AND `name` = '女巫猎人职业捆';

UPDATE `item_template` SET `name` = '克索诺斯骑士职业捆绑包' WHERE `entry` = 2615039 AND `name` = '克索诺斯骑士 职业捆绑包';

UPDATE `item_template` SET `name` = '圣殿骑士职业捆绑包' WHERE `entry` = 2615040 AND `name` = '圣殿骑士职业捆';

UPDATE `item_template` SET `name` = '游侠职业捆绑包' WHERE `entry` = 2615041 AND `name` = '游侠职业捆';

COMMIT;
