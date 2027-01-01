-- Backfill the DisenchantID of the 97 level-60 epic Bloodforged items that
-- rev_20261208_12892 missed after item_template names were localized to Chinese:
-- that migration guarded on name LIKE 'Bloodforged %', so it matched no rows.
-- Identify Bloodforged items structurally through coa_bloodforged_catalogue instead
-- of the localized name. Keep the same epic DisenchantID brackets by item level as
-- the original migration; all 97 affected items are item level 61-74 and get 65.
-- Excludes gold-sold items and placeholders, matching the original migration.
START TRANSACTION;

UPDATE `item_template` AS `it`
INNER JOIN `coa_bloodforged_catalogue` AS `c` ON `c`.`entry` = `it`.`entry`
SET `it`.`DisenchantID` = CASE
    WHEN `it`.`ItemLevel` BETWEEN 61 AND 92 THEN 65
    ELSE `it`.`DisenchantID`
END
WHERE `it`.`entry` >= 6000000
    AND `it`.`DisenchantID` = 0
    AND `it`.`Quality` = 4
    AND `it`.`ItemLevel` BETWEEN 61 AND 92
    AND `it`.`RequiredDisenchantSkill` >= 0
    AND `it`.`class` IN (2, 4)
    AND `it`.`InventoryType` NOT IN (0, 4, 18, 19)
    AND `it`.`startquest` = 0
    AND `it`.`ScalingStatDistribution` = 0
    AND NOT EXISTS (
        SELECT 1 FROM `npc_vendor` AS `nv`
        WHERE `nv`.`item` = `it`.`entry` AND `nv`.`ExtendedCost` = 0
    )
    AND NOT EXISTS (
        SELECT 1 FROM `game_event_npc_vendor` AS `gnv`
        WHERE `gnv`.`item` = `it`.`entry` AND `gnv`.`ExtendedCost` = 0
    );

COMMIT;
