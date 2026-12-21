-- 随机战场不再抽取阿肯城废墟（BattlemasterList 836）：机器人在那里还没有可用战术。它自己的队列保持开放（Enabled = 1）。
UPDATE `coa_ctf_battleground` SET `InRandom` = 0 WHERE `BattlemasterListId` = 836;
