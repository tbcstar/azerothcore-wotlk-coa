-- O'mrogg's heads: scripted head conversations
UPDATE `creature_template` SET `ScriptName` = 'npc_omrogg_heads' WHERE `entry` IN (19523, 19524);

DELETE FROM `creature_text` WHERE `CreatureID` IN (19523, 19524);
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(19523, 0, 0, '毁灭！', 14, 0, 100, 0, 0, 10306, 14046, 0, 'O\'mrogg Left Head Aggro 1'),
(19523, 1, 0, '嘿！', 14, 0, 100, 0, 0, 10307, 16917, 0, 'O\'mrogg Left Head Aggro 1 Reply'),
(19523, 2, 0, '如果你对我好，我就让你活下来。', 14, 0, 100, 0, 0, 10308, 14048, 0, 'O\'mrogg Left Head Aggro 2'),
(19523, 3, 0, '我们饿了！', 14, 0, 100, 0, 0, 10309, 16918, 0, 'O\'mrogg Left Head Aggro 3'),
(19523, 4, 0, '我不喜欢这个……', 14, 0, 100, 0, 0, 10300, 14043, 0, 'O\'mrogg Left Head Beatdown 1'),
(19523, 5, 0, '我们杀他的朋友！', 14, 0, 100, 0, 0, 10301, 14045, 0, 'O\'mrogg Left Head Beatdown 1 Reply'),
(19523, 6, 0, '我们杀别人！', 14, 0, 100, 0, 0, 10302, 16895, 0, 'O\'mrogg Left Head Beatdown 2'),
(19523, 7, 0, '你留在这里，我去杀别人！', 14, 0, 100, 0, 0, 10303, 16898, 0, 'O\'mrogg Left Head Beatdown 3'),
(19523, 8, 0, '我不喜欢这一个……', 14, 0, 100, 0, 0, 10304, 16900, 0, 'O\'mrogg Left Head Beatdown 3 Reply'),
(19523, 9, 0, '我们先杀别人吧！', 14, 0, 100, 0, 0, 10305, 16902, 0, 'O\'mrogg Left Head Beatdown 4 Reply'),
(19523, 10, 0, '哈哈哈。', 14, 0, 100, 0, 0, 10310, 16922, 0, 'O\'mrogg Left Head Kill 2'),
(19523, 11, 0, '嘿！', 14, 0, 100, 0, 0, 10311, 16924, 0, 'O\'mrogg Left Head Death'),
(19524, 0, 0, '你为什么就不能让我来说话？', 14, 0, 100, 0, 0, 10317, 14047, 0, 'O\'mrogg Right Head Aggro 1 Reply'),
(19524, 1, 0, '不，我们不会让你活下来。', 14, 0, 100, 0, 0, 10318, 16916, 0, 'O\'mrogg Right Head Aggro 2 Reply'),
(19524, 2, 0, '你总是饿。所以我们才这么胖！', 14, 0, 100, 0, 0, 10319, 16919, 0, 'O\'mrogg Right Head Aggro 3 Reply'),
(19524, 3, 0, '嘿，你这蠢货！', 14, 0, 100, 0, 0, 10312, 14044, 0, 'O\'mrogg Right Head Beatdown 1 Reply'),
(19524, 4, 0, '我还没完呢，白痴！', 14, 0, 100, 0, 0, 10313, 16896, 0, 'O\'mrogg Right Head Beatdown 2 Reply'),
(19524, 5, 0, '你急什么，白痴！', 14, 0, 100, 0, 0, 10314, 16899, 0, 'O\'mrogg Right Head Beatdown 3 Reply'),
(19524, 6, 0, '你在干什么？', 14, 0, 100, 0, 0, 10315, 16901, 0, 'O\'mrogg Right Head Beatdown 4'),
(19524, 7, 0, '这一点都不有趣！', 14, 0, 100, 0, 0, 10316, 16903, 0, 'O\'mrogg Right Head Beatdown 4 Reply'),
(19524, 8, 0, '你这蠢货！', 14, 0, 100, 0, 0, 10320, 16921, 0, 'O\'mrogg Right Head Kill 1'),
(19524, 9, 0, '烦了？他都快死了！', 14, 0, 100, 0, 0, 10321, 16923, 0, 'O\'mrogg Right Head Kill 2 Reply'),
(19524, 10, 0, '我累了。你去杀下一个！', 14, 0, 100, 0, 0, 10322, 16925, 0, 'O\'mrogg Right Head Death');

DELETE FROM `creature_text_locale` WHERE `CreatureID` IN (19523, 19524);
