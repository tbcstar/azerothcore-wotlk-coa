-- Hanhua (zhCN): the player-visible text the 2026-12-21 upstream merge (1bb8766a05) brings in.
-- Why: every spell, creature, quest and item it touches already carries Chinese in
-- coa_client_spell_description / *_locale (58 ids inspected on 253), so the Carnivorous Clam gameobject and its
-- Storm Brine item are the only gaps. The clam's name shows on the high-risk spawns' tooltip; the item's name
-- reaches the client through item_template_locale, which has no row for stock items.
-- Every statement guards on the value it replaces, so a database that already carries Chinese, or one where a
-- later upstream change rewrote the text, is left untouched.

START TRANSACTION;

UPDATE `gameobject_template` SET `name` = '食肉蚌' WHERE `entry` = 395798 AND `name` = 'Carnivorous Clam';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 395798 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`)
SELECT `entry`, 'zhCN', `name` FROM `gameobject_template` WHERE `entry` = 395798 AND `name` = '食肉蚌';

UPDATE `item_template` SET `name` = '风暴盐水' WHERE `entry` = 1303712 AND `name` = 'Storm Brine';
DELETE FROM `item_template_locale` WHERE `ID` = 1303712 AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Description`, `Name`)
SELECT `entry`, 'zhCN', `description`, `name` FROM `item_template`
 WHERE `entry` = 1303712 AND `name` = '风暴盐水';

COMMIT;