-- Chinese text for player-visible world content that the exported world database still had in English
-- (quests, creature names and titles, gameobject names, item names). Every statement keeps the English
-- source in its guard, so a rerun does nothing and a later rewording is left alone instead of overwritten.
-- Counts: 2 unique guarded statements.
START TRANSACTION;

-- Item names and descriptions.
UPDATE `item_template` SET `name` = '咧嘴诗人的细剑' WHERE `entry` = 42757 AND `name` = 'Grinning Bard''s Épée';
UPDATE `item_template` SET `name` = '格鲁尼尔的奇妙麦芽酒' WHERE `entry` = 772724 AND `name` = 'Grunir''s Marvelous Malt';

COMMIT;
