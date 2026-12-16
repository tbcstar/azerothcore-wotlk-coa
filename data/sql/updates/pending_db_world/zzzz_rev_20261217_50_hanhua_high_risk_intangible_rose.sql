-- Hanhua (zhCN): the Intangible Rose gameobject pulled from upstream on 2026-12-17.
-- Why: the object name is shown on hover, so base and locale rows are written; the spawn Comment and the
--      recipe Note stay English because only operators read them.

START TRANSACTION;

UPDATE `gameobject_template` SET `name` = '空灵玫瑰' WHERE `entry` IN (394922, 395812) AND `name` = 'Intangible Rose';
DELETE FROM `gameobject_template_locale` WHERE `entry` IN (394922, 395812) AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (394922, 'zhCN', '空灵玫瑰'), (395812, 'zhCN', '空灵玫瑰');

COMMIT;
