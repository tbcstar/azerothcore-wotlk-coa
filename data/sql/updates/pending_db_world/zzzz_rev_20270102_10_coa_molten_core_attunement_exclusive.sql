-- Molten Core attunement (Alliance 7848 / Horde 7487) could be completed once on each side.
-- Both versions are offered and turned in by the same NPC (14387) and grant the same rewards.
-- High Elf (14) and Void Elf (59) borrow the Blood Elf quest-race bit, so both AllowableRaces masks pass
-- for those Alliance races. Keep the two versions mutually exclusive at the quest level and map them
-- across faction changes so the completed side cannot be repeated after changing faction.
-- 8748 is unused by any other quest's positive ExclusiveGroup.
UPDATE `quest_template_addon`
SET `ExclusiveGroup` = 8748
WHERE `ID` IN (7487, 7848);

DELETE FROM `player_factionchange_quests`
WHERE `alliance_id` = 7848 AND `horde_id` = 7487;
INSERT INTO `player_factionchange_quests` (`alliance_id`, `horde_id`)
VALUES (7848, 7487);
