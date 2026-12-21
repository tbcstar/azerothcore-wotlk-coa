-- rev_20260930_99_ASC_northshire_revamp.sql 在 2026-10-11 被改动，更新器于是在已有数据库上重放了它，
-- 其第 4 节又把地图 409 的所有 spawnMask 重置为 1；而 rev_20261001_13_molten_core_restore_spawn_masks.sql
-- 没有改动，不会第二次执行。于是凡在该改动之前创建的数据库，熔火之心在英雄、史诗和飞升难度下都是空的。
-- 换用新文件名，让更新器在所有库上都重跑这次恢复；全新安装不受影响。

UPDATE `creature` SET `spawnMask` = 15 WHERE `map` = 409;
UPDATE `gameobject` SET `spawnMask` = 15 WHERE `map` = 409;
