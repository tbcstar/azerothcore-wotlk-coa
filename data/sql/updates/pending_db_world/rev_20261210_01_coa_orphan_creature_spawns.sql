-- 线上刷怪有 40 行指向不存在的 creature 模板：300046（37 行）、9100001（2 行）、899720（1 行）。
-- 这些 entry 在本仓库任何 SQL 与 base 数据里都不存在，行也就永远生成不出生物，
-- 每次加载世界都会报 "Creature::Create(): creature template (guidlow: N, entry: M) does not exist."，
-- 线上 Errors.log 共 941 条。
-- 处理原则：先把这些行原样备份到 creature_orphan_backup_20261210（含线上真实坐标，是本轮唯一可得的
-- 现场数据；仓库里的 base 行不能用来自动恢复，guid 与线上是否同源无法从日志证明），再删除。
-- 回滚：INSERT INTO `creature` SELECT * FROM `creature_orphan_backup_20261210`;
-- 若日后确认 300046 应该是存在的生物，应当改这条 SQL：补 creature_template 行并删掉下面的 DELETE。
-- 只动日志实际报出过的 guid，不做全库清理；creature_addon / game_event_creature / pool_creature
-- 里针对这些 guid 的附属行保持原样（生物不存在时不会被读到，回滚时还能复用）。

CREATE TABLE IF NOT EXISTS `creature_orphan_backup_20261210` LIKE `creature`;

INSERT IGNORE INTO `creature_orphan_backup_20261210`
SELECT * FROM `creature`
 WHERE `guid` IN (430, 431, 432, 433, 434, 435, 899, 900, 901, 921, 922, 923, 924, 925, 926,
                  927, 928, 929, 930, 931, 932, 933, 934, 935, 936, 937, 938, 939, 940, 941,
                  942, 943, 1077, 1078, 1079, 1080, 1081, 116319, 116320, 121623)
   AND `id` NOT IN (SELECT `entry` FROM `creature_template`);

DELETE FROM `creature`
 WHERE `guid` IN (430, 431, 432, 433, 434, 435, 899, 900, 901, 921, 922, 923, 924, 925, 926,
                  927, 928, 929, 930, 931, 932, 933, 934, 935, 936, 937, 938, 939, 940, 941,
                  942, 943, 1077, 1078, 1079, 1080, 1081, 116319, 116320, 121623)
   AND NOT EXISTS (SELECT 1 FROM `creature_template` WHERE `entry` = `creature`.`id`);
