-- 审判宝库（地图 936）：欺诈者的虚空耀斑（256927，英雄/史诗为 256928）是
-- TARGET_UNIT_CONE_ENEMY_24 锥形，核心按 24 度计算。但它的视觉锥面宽得多，站在锥面里的玩家反而没被击中；
-- 飞升的日志里它会命中分散队伍中的大部分人。改为 60 度，与显示一致。
DELETE FROM `spell_cone` WHERE `ID` IN (256927, 256928);
INSERT INTO `spell_cone` (`ID`, `ConeDegrees`) VALUES
(256927, 60),
(256928, 60);
