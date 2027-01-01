-- 2027 年春节焰火：2 月 5 日至 2 月 13 日放假期间，每天晚上演出。
-- 参照 PR #29738：使用同样的 10 个焰火控制器，北京时间每天 17:55 开启、次日 05:30 结束，
-- 控制器会在北京时间 18:00 至 05:00 的每个整点开始约 12 分钟的演出。
-- FROM_UNIXTIME 使用 UTC 时间戳，让以上时刻不受服务器本地时区影响。
-- 事件 222 独立于春节活动（event 7）和焰火表演（event 72）；2 月 13 日晚场是最后一场。
DELETE FROM `game_event` WHERE `eventEntry` = 222;
INSERT INTO `game_event` (`eventEntry`, `start_time`, `end_time`, `occurence`, `length`, `holiday`, `holidayStage`, `description`, `world_event`, `announce`) VALUES
(222, FROM_UNIXTIME(1801821300), FROM_UNIXTIME(1802554200), 1440, 695, 0, 0, '春节焰火', 0, 2);
DELETE FROM `game_event_gameobject` WHERE `eventEntry` = 222;
INSERT INTO `game_event_gameobject` (`eventEntry`, `guid`) VALUES
(222, 64630),
(222, 64634),
(222, 64640),
(222, 64641),
(222, 64645),
(222, 64650),
(222, 64651),
(222, 64660),
(222, 64664),
(222, 64670);
