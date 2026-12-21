-- CoA 机器人 3.0.1：部落中枢的返回点指向该中枢唯一的部落传送台。
-- zz_manastorm_unique_horde_teleport_pad.sql 在该处只保留一个传送台（guid 6901700）并删除 6901539；
-- 随后应用的 zzzz_rev_20261112_01_manastorm_horde_hub_return.sql 又把 team 1 指回 6901539，
-- 玛纳风暴的数据存储因此找不到有效的中枢返回点而加载失败。本文件在两者之后运行；可重复执行。
UPDATE `manastorm_hub_return` `r`
JOIN `gameobject` `g` ON `g`.`guid` = 6901700 AND `g`.`id` = 20832
SET `r`.`gameobject_guid` = 6901700
WHERE `r`.`team_id` = 1
  AND NOT EXISTS (SELECT 1 FROM `gameobject` `p` WHERE `p`.`guid` = `r`.`gameobject_guid` AND `p`.`id` = 20832);
