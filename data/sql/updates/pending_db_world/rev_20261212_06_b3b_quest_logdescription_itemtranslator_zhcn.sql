-- 来源: ItemTranslator 词库（扩大采纳授权，2026-12-12 用户裁决）
-- 批次: B3b（任务 Objectives/LogDescription）；共 23 条；单事务；base+locale(zhCN) 双写
START TRANSACTION;
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 363,'zhCN','和暗影牧师萨维斯谈一谈。' FROM `quest_template` WHERE `ID` = 363 AND `LogDescription` IN ('在通往丧钟镇的路上击败暗影蝠。','和暗影牧师萨维斯谈一谈。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '和暗影牧师萨维斯谈一谈。' WHERE `ID` = 363 AND `LogDescription` = '在通往丧钟镇的路上击败暗影蝠。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 708,'zhCN','把遗失的货物交给军需官朗格尔斯。' FROM `quest_template` WHERE `ID` = 708 AND `LogDescription` IN ('把这个黑盒子带到铁炉堡的军事大厅去。','把遗失的货物交给军需官朗格尔斯。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '把遗失的货物交给军需官朗格尔斯。' WHERE `ID` = 708 AND `LogDescription` = '把这个黑盒子带到铁炉堡的军事大厅去。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 1227,'zhCN','召集每一位英雄！  邪铸的数量与日俱增，现在是时候让他们精简队伍了……' FROM `quest_template` WHERE `ID` = 1227 AND `LogDescription` IN ('杀死魔能锻造者！','召集每一位英雄！  邪铸的数量与日俱增，现在是时候让他们精简队伍了……')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '召集每一位英雄！  邪铸的数量与日俱增，现在是时候让他们精简队伍了……' WHERE `ID` = 1227 AND `LogDescription` = '杀死魔能锻造者！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 1434,'zhCN','杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃覆命。' FROM `quest_template` WHERE `ID` = 1434 AND `LogDescription` IN ('杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃复命。','杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃覆命。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃覆命。' WHERE `ID` = 1434 AND `LogDescription` = '杀死7只怨怒潜行者、7只怨怒魔仆、7只怨怒背叛者和7只怨怒唤魔者，然后向凄凉之地的塔卡塔·钢刃复命。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 4421,'zhCN','杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处覆命。' FROM `quest_template` WHERE `ID` = 4421 AND `LogDescription` IN ('杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处复命。','杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处覆命。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处覆命。' WHERE `ID` = 4421 AND `LogDescription` = '杀掉11个碧火魔仆、9个碧火巡影者、9个碧火潜行者和萨瓦瑟拉斯。任务完成之后回到费伍德森林的艾瑞丹·蓝风处复命。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 10534,'zhCN','圣光引领你回到我这，<玩家>，你的训练才刚要开始。' FROM `quest_template` WHERE `ID` = 10534 AND `LogDescription` IN ('埃索达的凯德莫斯要你回去与他会面。','圣光引领你回到我这，<玩家>，你的训练才刚要开始。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '圣光引领你回到我这，<玩家>，你的训练才刚要开始。' WHERE `ID` = 10534 AND `LogDescription` = '埃索达的凯德莫斯要你回去与他会面。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 254000,'zhCN','哦，全部炸掉！真糟糕……真糟糕……嘿，你！对，就是你你想要一份工作?好啊我有一个好了，冷静点，冷静点……  Soiwasmakingabotanditriedtomakeitsmart……等等，别走！我……我慢点，对不起。  我做了一个机器人智能自动安全卫士，简称妮莉莎什么，你以为我会到处叫它Iasg?不可能，尼莉莎是我的骄傲和喜悦，她将改变我们对科技的认识。她可能是比你我都优秀的战略家。有了妮莉莎守护你的家园，即使是一队协同作战的冒险者也不会有任何机会！  至少……这就是我的想法……  妮莉莎叛变了。她离开了，谁知道去了哪里，但她的能力……嗯，这真的不太好。我是说，我给了她控制机器人的能力，而且……听着，这本不该发生的，好吗?听着，她袭击了附近的霜鬃巨魔，好像没有完成任务，但也许她留下了什么。' FROM `quest_template` WHERE `ID` = 254000 AND `LogDescription` IN ('在霜鬃营地中搜寻线索。','哦，全部炸掉！真糟糕……真糟糕……嘿，你！对，就是你你想要一份工作?好啊我有一个好了，冷静点，冷静点……  Soiwasmakingabotanditriedtomakeitsmart……等等，别走！我……我慢点，对不起。  我做了一个机器人智能自动安全卫士，简称妮莉莎什么，你以为我会到处叫它Iasg?不可能，尼莉莎是我的骄傲和喜悦，她将改变我们对科技的认识。她可能是比你我都优秀的战略家。有了妮莉莎守护你的家园，即使是一队协同作战的冒险者也不会有任何机会！  至少……这就是我的想法……  妮莉莎叛变了。她离开了，谁知道去了哪里，但她的能力……嗯，这真的不太好。我是说，我给了她控制机器人的能力，而且……听着，这本不该发生的，好吗?听着，她袭击了附近的霜鬃巨魔，好像没有完成任务，但也许她留下了什么。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '哦，全部炸掉！真糟糕……真糟糕……嘿，你！对，就是你你想要一份工作?好啊我有一个好了，冷静点，冷静点……  Soiwasmakingabotanditriedtomakeitsmart……等等，别走！我……我慢点，对不起。  我做了一个机器人智能自动安全卫士，简称妮莉莎什么，你以为我会到处叫它Iasg?不可能，尼莉莎是我的骄傲和喜悦，她将改变我们对科技的认识。她可能是比你我都优秀的战略家。有了妮莉莎守护你的家园，即使是一队协同作战的冒险者也不会有任何机会！  至少……这就是我的想法……  妮莉莎叛变了。她离开了，谁知道去了哪里，但她的能力……嗯，这真的不太好。我是说，我给了她控制机器人的能力，而且……听着，这本不该发生的，好吗?听着，她袭击了附近的霜鬃巨魔，好像没有完成任务，但也许她留下了什么。' WHERE `ID` = 254000 AND `LogDescription` = '在霜鬃营地中搜寻线索。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 254001,'zhCN','好吧，我知道了！她还没走多远，就在烈酒村的南端。你应该赶在她离开之前，而且……你可能必须摧毁她，但尽量不要损坏内部组件。我只需要搞清楚发生了什么，再做一些调整，一切都会好起来的，我发誓！  但她现在仍然是个危险人物，所以快去干掉她剩下的我……稍后再想办法。' FROM `quest_template` WHERE `ID` = 254001 AND `LogDescription` IN ('在布伦纳尔村西南方搜寻奈尔丽莎。','好吧，我知道了！她还没走多远，就在烈酒村的南端。你应该赶在她离开之前，而且……你可能必须摧毁她，但尽量不要损坏内部组件。我只需要搞清楚发生了什么，再做一些调整，一切都会好起来的，我发誓！  但她现在仍然是个危险人物，所以快去干掉她剩下的我……稍后再想办法。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '好吧，我知道了！她还没走多远，就在烈酒村的南端。你应该赶在她离开之前，而且……你可能必须摧毁她，但尽量不要损坏内部组件。我只需要搞清楚发生了什么，再做一些调整，一切都会好起来的，我发誓！  但她现在仍然是个危险人物，所以快去干掉她剩下的我……稍后再想办法。' WHERE `ID` = 254001 AND `LogDescription` = '在布伦纳尔村西南方搜寻奈尔丽莎。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 254005,'zhCN','老米尔辛斯现在会说话了。对她来说，俊康哥哥已经死了很久很久了……自从他把老米尔辛斯赶走后，就更死了。她不应该为他哀悼，但有些智慧不会从年龄……  你的金属生命是作为工具被制造出来的，是吗?锤子，剑，刀，更多的零件，在老米尔辛斯的人看来就像魔法，但仍然只是工具，对吗?工具应该物尽其用。但金属人不是工具。  金属是有生命的。是金属，但有生命。造物主没有告诉你这些吧?也许是不知道吧?  她是个傻瓜。  灵魂不是工具。告诉她这一点。如果她不说出真相，你将一无所获。让她说出来，当她说出来的时候，告诉她，老米尔辛斯需要更多的金属造物。' FROM `quest_template` WHERE `ID` = 254005 AND `LogDescription` IN ('在塞尔萨玛的斯托拉格旅店找到埃弗瑞·齿轮火花。','老米尔辛斯现在会说话了。对她来说，俊康哥哥已经死了很久很久了……自从他把老米尔辛斯赶走后，就更死了。她不应该为他哀悼，但有些智慧不会从年龄……  你的金属生命是作为工具被制造出来的，是吗?锤子，剑，刀，更多的零件，在老米尔辛斯的人看来就像魔法，但仍然只是工具，对吗?工具应该物尽其用。但金属人不是工具。  金属是有生命的。是金属，但有生命。造物主没有告诉你这些吧?也许是不知道吧?  她是个傻瓜。  灵魂不是工具。告诉她这一点。如果她不说出真相，你将一无所获。让她说出来，当她说出来的时候，告诉她，老米尔辛斯需要更多的金属造物。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '老米尔辛斯现在会说话了。对她来说，俊康哥哥已经死了很久很久了……自从他把老米尔辛斯赶走后，就更死了。她不应该为他哀悼，但有些智慧不会从年龄……  你的金属生命是作为工具被制造出来的，是吗?锤子，剑，刀，更多的零件，在老米尔辛斯的人看来就像魔法，但仍然只是工具，对吗?工具应该物尽其用。但金属人不是工具。  金属是有生命的。是金属，但有生命。造物主没有告诉你这些吧?也许是不知道吧?  她是个傻瓜。  灵魂不是工具。告诉她这一点。如果她不说出真相，你将一无所获。让她说出来，当她说出来的时候，告诉她，老米尔辛斯需要更多的金属造物。' WHERE `ID` = 254005 AND `LogDescription` = '在塞尔萨玛的斯托拉格旅店找到埃弗瑞·齿轮火花。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 254013,'zhCN','拥有知识，是的，是的，是的！让皮肤不是绿色的，而是稀有的阿维安娜的玫瑰，非常稀有，只有一朵，不多不少！鹰身人从未解除过诅咒，从未对阿维安娜的玫瑰使用过魔法。但你已经有一朵了，是的，是的，是的！  你带着闪闪发光的东西，粉碎叛乱，帮助你，是的，是的，是的！魔法需要其他材料，亮闪闪的石头，黄色的，非常闪亮，非常非常闪亮，在南边的地方。找到，用花，解除诅咒。' FROM `quest_template` WHERE `ID` = 254013 AND `LogDescription` IN ('把你学到的信息带给奥格瑞玛的沙卡里。','拥有知识，是的，是的，是的！让皮肤不是绿色的，而是稀有的阿维安娜的玫瑰，非常稀有，只有一朵，不多不少！鹰身人从未解除过诅咒，从未对阿维安娜的玫瑰使用过魔法。但你已经有一朵了，是的，是的，是的！  你带着闪闪发光的东西，粉碎叛乱，帮助你，是的，是的，是的！魔法需要其他材料，亮闪闪的石头，黄色的，非常闪亮，非常非常闪亮，在南边的地方。找到，用花，解除诅咒。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '拥有知识，是的，是的，是的！让皮肤不是绿色的，而是稀有的阿维安娜的玫瑰，非常稀有，只有一朵，不多不少！鹰身人从未解除过诅咒，从未对阿维安娜的玫瑰使用过魔法。但你已经有一朵了，是的，是的，是的！  你带着闪闪发光的东西，粉碎叛乱，帮助你，是的，是的，是的！魔法需要其他材料，亮闪闪的石头，黄色的，非常闪亮，非常非常闪亮，在南边的地方。找到，用花，解除诅咒。' WHERE `ID` = 254013 AND `LogDescription` = '把你学到的信息带给奥格瑞玛的沙卡里。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 254015,'zhCN','好吧，我相信我对这些东西的特性，已经了解得差不多了。我只有一次机会，所以最好能成功没有你，我不可能做到这一点，所以，你至少应该坚持下去。' FROM `quest_template` WHERE `ID` = 254015 AND `LogDescription` IN ('观察萨卡里配制解药。','好吧，我相信我对这些东西的特性，已经了解得差不多了。我只有一次机会，所以最好能成功没有你，我不可能做到这一点，所以，你至少应该坚持下去。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '好吧，我相信我对这些东西的特性，已经了解得差不多了。我只有一次机会，所以最好能成功没有你，我不可能做到这一点，所以，你至少应该坚持下去。' WHERE `ID` = 254015 AND `LogDescription` = '观察萨卡里配制解药。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580148,'zhCN','在任何大米+副本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580148 AND `LogDescription` IN ('完成任意史诗+地下城。','在任何大米+副本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '在任何大米+副本中击败最终BOSS' WHERE `ID` = 580148 AND `LogDescription` = '完成任意史诗+地下城。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580172,'zhCN','获得一枚虚灵货币（Bazaar tokens）' FROM `quest_template` WHERE `ID` = 580172 AND `LogDescription` IN ('从拍卖行购买任意数量的集市代币。','获得一枚虚灵货币（Bazaar tokens）')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '获得一枚虚灵货币（Bazaar tokens）' WHERE `ID` = 580172 AND `LogDescription` = '从拍卖行购买任意数量的集市代币。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580184,'zhCN','与位于沙塔斯城中心的基厄拉斯对话。  你可以通过黑暗之门进入外域，找到前往沙特拉斯城的路。' FROM `quest_template` WHERE `ID` = 580184 AND `LogDescription` IN ('完成任意英雄地下城','与位于沙塔斯城中心的基厄拉斯对话。  你可以通过黑暗之门进入外域，找到前往沙特拉斯城的路。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '与位于沙塔斯城中心的基厄拉斯对话。  你可以通过黑暗之门进入外域，找到前往沙特拉斯城的路。' WHERE `ID` = 580184 AND `LogDescription` = '完成任意英雄地下城';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580267,'zhCN','击败升腾者 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580267 AND `LogDescription` IN ('从地下城查找器菜单进入法力风暴。','击败升腾者 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 基尔加丹' WHERE `ID` = 580267 AND `LogDescription` = '从地下城查找器菜单进入法力风暴。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580274,'zhCN','击败升腾者 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580274 AND `LogDescription` IN ('从 科格斯沃斯 处购买米尔豪斯机动合剂。','击败升腾者 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 基尔加丹' WHERE `ID` = 580274 AND `LogDescription` = '从 科格斯沃斯 处购买米尔豪斯机动合剂。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580275,'zhCN','击败升腾者 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580275 AND `LogDescription` IN ('从 科格斯沃斯 处购买疾跑血清！','击败升腾者 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 基尔加丹' WHERE `ID` = 580275 AND `LogDescription` = '从 科格斯沃斯 处购买疾跑血清！';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580276,'zhCN','击败升腾者 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580276 AND `LogDescription` IN ('与 科格斯沃斯 交谈并购买丰盛治疗升级','击败升腾者 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 基尔加丹' WHERE `ID` = 580276 AND `LogDescription` = '与 科格斯沃斯 交谈并购买丰盛治疗升级';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 580280,'zhCN','击败升腾者 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580280 AND `LogDescription` IN ('将你的打断法杖放入你的激活法力风暴法术槽位。','击败升腾者 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 基尔加丹' WHERE `ID` = 580280 AND `LogDescription` = '将你的打断法杖放入你的激活法力风暴法术槽位。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 1005170,'zhCN','英雄们请注意！  我们需要你帮助完成制皮匠公会最近下达的订单。我们的剥皮匠在工作时，遭到了动物保护主义者的拦截，看来在这一切平息之前，我们无法完成任何订单。英雄，这就是你的用武之地……不管你立场如何，我们都有订单要完成，我相信他们不敢阻止你。我们的制皮匠需要6份飞蛇鳞片。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1005170 AND `LogDescription` IN ('收集 6 个变异鳞片。','英雄们请注意！  我们需要你帮助完成制皮匠公会最近下达的订单。我们的剥皮匠在工作时，遭到了动物保护主义者的拦截，看来在这一切平息之前，我们无法完成任何订单。英雄，这就是你的用武之地……不管你立场如何，我们都有订单要完成，我相信他们不敢阻止你。我们的制皮匠需要6份飞蛇鳞片。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '英雄们请注意！  我们需要你帮助完成制皮匠公会最近下达的订单。我们的剥皮匠在工作时，遭到了动物保护主义者的拦截，看来在这一切平息之前，我们无法完成任何订单。英雄，这就是你的用武之地……不管你立场如何，我们都有订单要完成，我相信他们不敢阻止你。我们的制皮匠需要6份飞蛇鳞片。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1005170 AND `LogDescription` = '收集 6 个变异鳞片。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 1903547,'zhCN','和飞行管理员对话并飞往西部荒野（Westfall）' FROM `quest_template` WHERE `ID` = 1903547 AND `LogDescription` IN ('前往贸易区的东角，然后沿坡道向上，与 邓加尔·长饮 交谈。','和飞行管理员对话并飞往西部荒野（Westfall）')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '和飞行管理员对话并飞往西部荒野（Westfall）' WHERE `ID` = 1903547 AND `LogDescription` = '前往贸易区的东角，然后沿坡道向上，与 邓加尔·长饮 交谈。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 1903556,'zhCN','在奥格瑞玛（Orgrimmar）的荣誉谷（Valley of Honor）寻找Ogunaro Wolfrunner来购买一匹坐骑!' FROM `quest_template` WHERE `ID` = 1903556 AND `LogDescription` IN ('在户外任意地方施放你的坐骑法术以骑乘。','在奥格瑞玛（Orgrimmar）的荣誉谷（Valley of Honor）寻找Ogunaro Wolfrunner来购买一匹坐骑!')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '在奥格瑞玛（Orgrimmar）的荣誉谷（Valley of Honor）寻找Ogunaro Wolfrunner来购买一匹坐骑!' WHERE `ID` = 1903556 AND `LogDescription` = '在户外任意地方施放你的坐骑法术以骑乘。';
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Details`) SELECT 1903557,'zhCN','与与埃尔文森林（Elwynn Forest）中的Eastvale Logging camp的Katie Hunter对话来购买一匹坐骑!' FROM `quest_template` WHERE `ID` = 1903557 AND `LogDescription` IN ('在户外任意地方施放你的坐骑法术以骑乘。','与与埃尔文森林（Elwynn Forest）中的Eastvale Logging camp的Katie Hunter对话来购买一匹坐骑!')
ON DUPLICATE KEY UPDATE `Details` = VALUES(`Details`);
UPDATE `quest_template` SET `LogDescription` = '与与埃尔文森林（Elwynn Forest）中的Eastvale Logging camp的Katie Hunter对话来购买一匹坐骑!' WHERE `ID` = 1903557 AND `LogDescription` = '在户外任意地方施放你的坐骑法术以骑乘。';
COMMIT;
