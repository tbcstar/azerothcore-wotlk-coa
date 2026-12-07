-- CoA starter guild 「机器人服务中心」: move every rndbot character into it and pin 「王大宝」 as guild master.
--
-- BACKUP PATH ONLY. The primary path is the C++ startup self-heal
-- (CoA.StarterGuild.MigrateExisting = 1), which reads the account prefix from the configuration through
-- the login database and never hardcodes a database name.
-- This file joins `acore_auth`.`account` by the default schema name; on a realm whose auth database is named
-- differently, edit that join to the real name BEFORE running the file, otherwise the updater fails on this
-- revision and the later statements never run. Do not enable the self-heal and run this file together.
--
-- Idempotent: every statement is a no-op when the guild row does not exist yet, so the automatic
-- updater can apply this file before the worldserver created the guild; start the worldserver once
-- afterwards and re-run this file manually (the updater applies a revision only once).
--
-- Rollback: this file rewrites `guild_member` and `guild` in place and keeps no automatic snapshot.
-- Take one first when the run must be reversible:
--   CREATE TABLE `coa_starter_guild_member_backup` AS SELECT * FROM `guild_member`;
--   CREATE TABLE `coa_starter_guild_guild_backup` AS SELECT * FROM `guild`;
-- Restore it with the server stopped:
--   DELETE FROM `guild_member`;
--   INSERT INTO `guild_member` (`guildid`, `guid`, `rank`, `pnote`, `offnote`)
--     SELECT `guildid`, `guid`, `rank`, `pnote`, `offnote` FROM `coa_starter_guild_member_backup`;
--   UPDATE `guild` JOIN `coa_starter_guild_guild_backup` ON `coa_starter_guild_guild_backup`.`guildid` = `guild`.`guildid`
--     SET `guild`.`leaderguid` = `coa_starter_guild_guild_backup`.`leaderguid`;
--   DROP TABLE `coa_starter_guild_member_backup`;
--   DROP TABLE `coa_starter_guild_guild_backup`;

-- 1. Drop guild_member rows whose guild no longer exists (disbanded or emptied guilds).
DELETE FROM `guild_member`
WHERE NOT EXISTS
(
    SELECT 1
    FROM `guild`
    WHERE `guild`.`guildid` = `guild_member`.`guildid`
);

-- 2. Take the leader out of every other guild, so step 5 can insert her rank-0 row.
DELETE FROM `guild_member`
WHERE `guid` = (SELECT `guid` FROM `characters` WHERE `name` = '王大宝' LIMIT 1)
    AND `guildid` <> (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1);

-- 3. Take every rndbot character out of every other guild.
DELETE FROM `guild_member`
WHERE `guildid` <> (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1)
    AND `guid` IN (SELECT `characters`.`guid` FROM `characters`
        JOIN `acore_auth`.`account` ON `acore_auth`.`account`.`id` = `characters`.`account`
        WHERE `acore_auth`.`account`.`username` LIKE 'rndbot%' AND `characters`.`deleteInfos_Name` IS NULL);

-- 4. Put every bot without a guild row into the starter guild, as the lowest existing rank.
INSERT INTO `guild_member` (`guildid`, `guid`, `rank`, `pnote`, `offnote`)
SELECT (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1), `characters`.`guid`,
    (
        SELECT `guild_rank`.`rid`
        FROM `guild_rank`
        WHERE `guild_rank`.`guildid` = (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1)
        ORDER BY `guild_rank`.`rid` DESC
        LIMIT 1
    ),
    '', ''
FROM `characters`
JOIN `acore_auth`.`account` ON `acore_auth`.`account`.`id` = `characters`.`account`
WHERE `acore_auth`.`account`.`username` LIKE 'rndbot%' AND `characters`.`deleteInfos_Name` IS NULL
    AND EXISTS (SELECT 1 FROM `guild` WHERE `name` = '机器人服务中心')
    AND EXISTS (SELECT 1 FROM `guild_rank` WHERE `guild_rank`.`guildid` = (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1))
    AND NOT EXISTS (SELECT 1 FROM `guild_member` WHERE `guild_member`.`guid` = `characters`.`guid`);

-- 5. Drop a leader row that carries a non-zero rank inside the starter guild.
DELETE FROM `guild_member`
WHERE `guid` = (SELECT `guid` FROM `characters` WHERE `name` = '王大宝' LIMIT 1)
    AND `guildid` = (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1)
    AND `rank` <> 0;

-- 6. Insert the leader as the only rank-0 row of the starter guild.
INSERT INTO `guild_member` (`guildid`, `guid`, `rank`, `pnote`, `offnote`)
SELECT (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1), `characters`.`guid`, 0, '', ''
FROM `characters`
WHERE `characters`.`name` = '王大宝'
    AND EXISTS (SELECT 1 FROM `guild` WHERE `name` = '机器人服务中心')
    AND NOT EXISTS (SELECT 1 FROM `guild_member` WHERE `guild_member`.`guid` = `characters`.`guid`);

-- 7. Demote any other rank-0 member of the starter guild, so only the leader keeps guild master.
UPDATE `guild_member` SET `rank` = 1
WHERE `guildid` = (SELECT `guildid` FROM `guild` WHERE `name` = '机器人服务中心' ORDER BY `guildid` LIMIT 1)
    AND `rank` = 0
    AND `guid` <> (SELECT `guid` FROM `characters` WHERE `name` = '王大宝' LIMIT 1);

-- 8. Point guild.leaderguid at the leader; skipped when the character does not exist on this realm.
UPDATE `guild` SET `leaderguid` = (SELECT `guid` FROM `characters` WHERE `name` = '王大宝' LIMIT 1)
WHERE `name` = '机器人服务中心'
    AND EXISTS (SELECT 1 FROM `characters` WHERE `name` = '王大宝');
