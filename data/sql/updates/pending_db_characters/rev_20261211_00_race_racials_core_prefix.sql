-- Move the Esteria racial settings source into the "core." namespace that
-- Player::_LoadCharacterSettings and Player::_SavePlayerSettings treat as
-- mandatory gameplay state. Rows left under the old source name would stop
-- being read, which would re-grant the Vulpera saddlebag once per character;
-- renaming them keeps the flag and makes the grant one-shot.
--
-- Idempotent: a second run finds no 'race_racials' rows and does nothing.
-- Rows that already exist under the new name win; the old duplicate is dropped
-- because the table's primary key is (guid, source).

DELETE `old_settings`
FROM `character_settings` `old_settings`
INNER JOIN `character_settings` `new_settings`
    ON `new_settings`.`guid` = `old_settings`.`guid`
    AND `new_settings`.`source` = 'core.race_racials'
WHERE `old_settings`.`source` = 'race_racials';

UPDATE `character_settings`
SET `source` = 'core.race_racials'
WHERE `source` = 'race_racials';
