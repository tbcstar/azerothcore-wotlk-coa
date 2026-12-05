-- Write failures (MySQL 1213 deadlock and 1062 duplicate key) left rows behind in the mail and pet tables. Remove the
-- rows that can no longer be delivered and the spell rows of pets that no longer exist. Each statement keeps its
-- original-value guard, so running the file a second time changes nothing. The mail statements repeat what World.cpp
-- already cleans at startup; they stay here for a realm that is repaired while it runs.

-- A mail item row without its mail can never be opened again.
DELETE `mi` FROM `mail_items` AS `mi`
LEFT JOIN `mail` AS `m` ON `m`.`id` = `mi`.`mail_id`
WHERE `m`.`id` IS NULL;

-- A mail item row without its item instance points at an attachment that no longer exists.
DELETE `mi` FROM `mail_items` AS `mi`
LEFT JOIN `item_instance` AS `ii` ON `ii`.`guid` = `mi`.`item_guid`
WHERE `ii`.`guid` IS NULL;

-- A mail that claims attachments but has no mail item row opens empty; drop the flag so both sides agree again.
UPDATE `mail` AS `m`
LEFT JOIN `mail_items` AS `mi` ON `mi`.`mail_id` = `m`.`id`
SET `m`.`has_items` = 0
WHERE `m`.`has_items` <> 0 AND `mi`.`mail_id` IS NULL;

-- Spell rows of a pet that was deleted before its spells were written.
DELETE `ps` FROM `pet_spell` AS `ps`
LEFT JOIN `character_pet` AS `cp` ON `cp`.`id` = `ps`.`guid`
WHERE `cp`.`id` IS NULL;

-- A duplicated spell row kept its inactive copy. pet_spell is keyed by (guid, spell), so this only repairs a table
-- whose primary key was lost.
DELETE `dup` FROM `pet_spell` AS `dup`
INNER JOIN `pet_spell` AS `keep` ON `keep`.`guid` = `dup`.`guid`
    AND `keep`.`spell` = `dup`.`spell`
    AND `keep`.`active` = 1
WHERE `dup`.`active` = 0;
