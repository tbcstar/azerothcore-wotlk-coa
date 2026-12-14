-- CoA: clear the stormbringer (class 16) bots off the disk.
--
-- Why this file exists. A class 16 bot keeps three storm spells on its own body:
--   573436  Torrential Wrath  20 s proc aura, the proc summons creature 310603
--   524954  Torrential Wrath  passive proc aura, also summons creature 310603
--   801859  Stormcloud        the lightning visual the summon carries
-- The summon is TEMPSUMMON_TIMED_DESPAWN, so nothing is left in the world; the auras are not. They are
-- ordinary permanent rows in `character_aura`, and because the world logs a bot out with `SaveToDB`,
-- `Player::_SaveAuras` writes whatever is left on the bot straight back to disk on every despawn. The
-- next login re-procs the aura, summons a fresh cloud, and the lightning comes back.
--
-- What is on realm 253 today (measured 2026-12-14): 194 class 16 characters, 134 of them on a bot
-- account, and those characters carry 164 `character_aura` rows in total across 38 spells. The three
-- storm spells were already down to 0 rows and `coa_bot_role` held no class 16 row, because class 16
-- has been out of every roster and spawn path for a while. So on that realm both DELETEs below match
-- nothing; the file is the safety net for a realm that still carries rows written before the engine fix.
--
-- The engine side now stops the bleeding, no SQL needed for it:
--   * BotMgr::DespawnBot / BotMgr::ReleaseBotToPool / BotMgr::LogoutAllBots strip 573436, 524954 and
--     801859 (and the proc spells 573437, 573438, 573451) before `SaveToDB` runs;
--   * AscensionStormbringerDrown `573436` only re-applies itself to a player that is still in the
--     world, so a despawn no longer re-summons the cloud;
--   * class 16 is excluded from every roster and spawn path (`CoaBots.ExcludedBotClasses = "16"`).
-- This file repairs the rows those paths already wrote.
--
-- What it touches: class 16 rows in the bot roster `coa_bot_role`, and `573436` / `524954` / `801859`
-- rows in `character_aura` for class 16 characters that belong to an account the bot module registered
-- in `coa_bot_accounts`. It never deletes a `characters` row, never deletes a `coa_bot_accounts` row,
-- and never touches an account that is not a bot account, so a human stormbringer keeps their auras.
--
-- Idempotent: both statements are DELETEs keyed on data. A second run matches no row and changes
-- nothing; the roster DELETE also covers bots the configuration stopped spawning.
--
-- One transaction: the two DELETEs commit together, and a failure in either one (most likely a
-- missing `coa_bot_accounts` on an old database) leaves both untouched.
--
-- Rollback: DELETE is not undoable in place, so snapshot first, with the worldserver stopped:
--   CREATE TABLE `coa_bot_role_backup_20261214` AS SELECT * FROM `coa_bot_role`;
--   CREATE TABLE `coa_bot_aura_backup_20261214` AS SELECT `a`.* FROM `character_aura` AS `a`
--     INNER JOIN `characters` AS `c` ON `c`.`guid` = `a`.`guid`
--     WHERE `c`.`class` = 16 AND `a`.`spell` IN (573436, 524954, 801859);
-- To restore:
--   INSERT INTO `coa_bot_role` SELECT * FROM `coa_bot_role_backup_20261214`;
--   INSERT INTO `character_aura` SELECT * FROM `coa_bot_aura_backup_20261214`;
-- and then drop both backup tables. Restoring is only worth it for a bot that must be brought back.
--
-- Run it with every class 16 bot offline (worldserver stopped is simplest). A bot that is online at
-- the time of the run writes its auras back on logout, so the delete would be undone for that bot.

START TRANSACTION;

-- 1. Roster. `coa_bot_role` only ever holds bot characters, so the class alone identifies the row.
DELETE `r`
FROM `coa_bot_role` AS `r`
INNER JOIN `characters` AS `c` ON `c`.`guid` = `r`.`guid`
WHERE `c`.`class` = 16;

-- 2. Auras. Restricted to registered bot accounts, so a human stormbringer is never touched.
DELETE `a`
FROM `character_aura` AS `a`
INNER JOIN `characters` AS `c` ON `c`.`guid` = `a`.`guid`
WHERE `c`.`class` = 16
    AND `a`.`spell` IN (573436, 524954, 801859)
    AND `c`.`account` IN (SELECT `accountId` FROM `coa_bot_accounts`);

COMMIT;
