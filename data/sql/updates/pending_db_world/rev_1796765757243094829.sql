--
-- CoA channel-owner strings (35481 Nobody / 35482 Unknown).
--
-- The first revision of this file wrote the localized rows into `acore_string_locale`
-- (an AzerothCore table this fork does not carry), so a world DB update aborted with
-- "Table 'acore_world.acore_string_locale' doesn't exist" and blocked server startup.
-- `acore_string` keeps the locales inline instead (see data/sql/base/db_world/acore_string.sql);
-- this revision only touches that table, so it applies on every schema that has acore_string.
--
DELETE FROM `acore_string` WHERE `entry` IN (35481, 35482);
INSERT INTO `acore_string` (`entry`, `content_default`, `locale_zhCN`) VALUES
(35481, 'Nobody', '无人'),
(35482, 'Unknown', '未知');
