-- Hanhua overlay for the player-visible English text added by the upstream merge 7c4111fe47
-- (upstream 1d3f92cb30, Fort Airheart quests #15747) in rev_20261213_13868_coa_fort_airheart_restore.sql:
-- 7 creature_template names + 1 subname, 2 creature_text lines, 3 quest_template rows
-- (title / objective / details / completion log / area text) and 3 quest_offer_reward rows.
--
-- Every base write is an UPDATE guarded by the English value this patch translates: a row whose
-- text already differs (localised earlier, or changed by a later upstream merge) is left alone,
-- so re-running the file is a no-op. Each localised row is rebuilt for 'zhCN' only (DELETE by
-- key, then INSERT), so no other locale is touched and the file owns exactly these keys.
-- Placeholders ($B, $N) are kept verbatim. creature names come from the ItemTranslator NPC_Name_Map;
-- the subname and the quest / dialogue texts are manual translations (人工).
--
-- Counts: creature_template 8 fields on 7 rows, creature_text 2 rows, quest_template 13 fields on
-- 3 rows, quest_offer_reward 3 rows = 26 base fields, plus 7 + 2 + 3 + 3 zhCN locale rows.

START TRANSACTION;

-- ---------------------------------------------------------------------------
-- 1. creature_template: the seven Fort Airheart NPCs (name, and Dieter Holdston's
--    subname). Base name is guarded by the English value, zhCN gets Name/Title.
-- ---------------------------------------------------------------------------
UPDATE `creature_template` SET `name` = '塞拉摩士兵' WHERE `entry` = 255230 AND `name` = 'Theramore Soldier';
DELETE FROM `creature_template_locale` WHERE `entry` = 255230 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (255230, 'zhCN', '塞拉摩士兵');

UPDATE `creature_template` SET `name` = '塞拉摩治疗者' WHERE `entry` = 255231 AND `name` = 'Theramore Mender';
DELETE FROM `creature_template_locale` WHERE `entry` = 255231 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (255231, 'zhCN', '塞拉摩治疗者');

UPDATE `creature_template` SET `name` = '迪特·霍尔德斯顿' WHERE `entry` = 255232 AND `name` = 'Dieter Holdston';
UPDATE `creature_template` SET `subname` = '塞拉摩铁匠' WHERE `entry` = 255232 AND `subname` = 'Theramore Smith';
DELETE FROM `creature_template_locale` WHERE `entry` = 255232 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (255232, 'zhCN', '迪特·霍尔德斯顿', '塞拉摩铁匠');

UPDATE `creature_template` SET `name` = '法伦船长' WHERE `entry` = 255233 AND `name` = 'Captain Farran';
DELETE FROM `creature_template_locale` WHERE `entry` = 255233 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (255233, 'zhCN', '法伦船长');

UPDATE `creature_template` SET `name` = '维克托林·纽伯里' WHERE `entry` = 255283 AND `name` = 'Viktorin Newbery';
DELETE FROM `creature_template_locale` WHERE `entry` = 255283 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (255283, 'zhCN', '维克托林·纽伯里');

UPDATE `creature_template` SET `name` = '索斯莱努·铁牙' WHERE `entry` = 255296 AND `name` = 'Soslenu Irontusks';
DELETE FROM `creature_template_locale` WHERE `entry` = 255296 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (255296, 'zhCN', '索斯莱努·铁牙');

UPDATE `creature_template` SET `name` = '豪西斯·铁牙' WHERE `entry` = 255297 AND `name` = 'Hausisse Irontusks';
DELETE FROM `creature_template_locale` WHERE `entry` = 255297 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (255297, 'zhCN', '豪西斯·铁牙');

-- ---------------------------------------------------------------------------
-- 2. creature_text (Viktorin Newbery, escort start / escort end) + zhCN locale
--    rows (creature_text_locale: CreatureID, GroupID, ID, Locale, Text).
-- ---------------------------------------------------------------------------
UPDATE `creature_text` SET `Text` = '谢谢你。跟紧我——要是法伦的人看见我从这里走出去，他们是不会手软的。' WHERE `CreatureID` = 255283 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Thank you. Stay close - if Farran''s men see me walk out of here, they will not hesitate.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 255283 AND `GroupID` = 0 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (255283, 0, 0, 'zhCN', '谢谢你。跟紧我——要是法伦的人看见我从这里走出去，他们是不会手软的。');
UPDATE `creature_text` SET `Text` = '就送到这里吧。我要去塞拉摩，把一切都告诉普罗德摩尔女士。' WHERE `CreatureID` = 255283 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'This is far enough. I will make for Theramore and tell Lady Proudmoore everything.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 255283 AND `GroupID` = 1 AND `ID` = 0 AND `Locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `Locale`, `Text`) VALUES (255283, 1, 0, 'zhCN', '就送到这里吧。我要去塞拉摩，把一切都告诉普罗德摩尔女士。');

-- ---------------------------------------------------------------------------
-- 3. quest_template: 255022 血债血偿 / 255023 戴林的遗产 / 255024 叛徒中的叛徒.
--    Each text field is its own guarded UPDATE. zhCN locale row: Title <- LogTitle,
--    Details <- QuestDescription, Objectives <- LogDescription, EndText <- AreaDescription,
--    CompletedText <- QuestCompletionLog (ObjectMgr LoadQuestTemplateLocales mapping).
-- ---------------------------------------------------------------------------
UPDATE `quest_template` SET `LogTitle` = '血债血偿' WHERE `ID` = 255022 AND `LogTitle` = 'Blood Must Have Blood';
UPDATE `quest_template` SET `LogDescription` = '在艾尔哈特要塞击杀塞拉摩水兵和塞拉摩治疗者' WHERE `ID` = 255022 AND `LogDescription` = 'Slay Theramore Marines and Theramore Menders at Fort Airheart';
UPDATE `quest_template` SET `QuestDescription` = '山顶上那座人类要塞离我们太近，一直让我们如芒在背。大酋长萨尔曾下令不要招惹他们，我们也确实没有动他们，而他们同样没有来犯。$B$B可就在昨天，我的女儿被人类的刀刃砍倒——虽然她活了下来，却全靠她自己坚强的意志。她不是战士，当时只是在为我们的晚饭采集食物。$B$B只要他们还一心想着流血，我们大酋长期盼的和平就不会到来。我相信他也会明白这一点。' WHERE `ID` = 255022 AND `QuestDescription` = 'The human fort atop the mountain has long been too close for comfort. Warchief Thrall ordered us to leave them alone, and leave them alone we have, as they had done the same in kind.$B$BBut yesterday my daughter was cut down by human blade, and though she lives, it is only by the strength of her will. She is not a warrior, she was only gathering food for our dinner.$B$BThe peace our warchief wishes will not happen while they seek bloodshed, I am sure he too will understand.';
UPDATE `quest_template` SET `QuestCompletionLog` = '返回贫瘠之地的陶拉祖营地，找索斯莱努·铁牙。' WHERE `ID` = 255022 AND `QuestCompletionLog` = 'Return to Soslenu Irontusks at Camp Taurajo in the Barrens.';
DELETE FROM `quest_template_locale` WHERE `ID` = 255022 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`) VALUES (255022, 'zhCN', '血债血偿', '山顶上那座人类要塞离我们太近，一直让我们如芒在背。大酋长萨尔曾下令不要招惹他们，我们也确实没有动他们，而他们同样没有来犯。$B$B可就在昨天，我的女儿被人类的刀刃砍倒——虽然她活了下来，却全靠她自己坚强的意志。她不是战士，当时只是在为我们的晚饭采集食物。$B$B只要他们还一心想着流血，我们大酋长期盼的和平就不会到来。我相信他也会明白这一点。', '在艾尔哈特要塞击杀塞拉摩水兵和塞拉摩治疗者', '返回贫瘠之地的陶拉祖营地，找索斯莱努·铁牙。');

UPDATE `quest_template` SET `LogTitle` = '戴林的遗产' WHERE `ID` = 255023 AND `LogTitle` = 'Daelin''s Legacy';
UPDATE `quest_template` SET `LogDescription` = '在艾尔哈特要塞击杀法伦船长。' WHERE `ID` = 255023 AND `LogDescription` = 'Kill Captain Farran at Fort Airheart.';
UPDATE `quest_template` SET `QuestDescription` = '你……求你……听我说……$B$B他们把我扔在这里等死的时候……说是法伦船长……下令他们进攻的……$B$B……想要战争……跟陶拉祖……$B$B<这名牛头人似乎伤势很重，说话十分吃力，但听起来，你应该去杀掉这个法伦船长。>' WHERE `ID` = 255023 AND `QuestDescription` = 'You...please, listen...$B$BWhen they left me for dead...they said Captain Farran...ordered them to attack...$B$B...Wants war...with Taurajo...$B$B<The Tauren seems to be struggling to talk through her injuries, but it sounds like you should kill this Captain Farran.>';
UPDATE `quest_template` SET `QuestCompletionLog` = '返回贫瘠之地的陶拉祖营地，找豪西斯·铁牙。' WHERE `ID` = 255023 AND `QuestCompletionLog` = 'Return to Hausisse Irontusks at Camp Taurajo in the Barrens.';
DELETE FROM `quest_template_locale` WHERE `ID` = 255023 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `CompletedText`) VALUES (255023, 'zhCN', '戴林的遗产', '你……求你……听我说……$B$B他们把我扔在这里等死的时候……说是法伦船长……下令他们进攻的……$B$B……想要战争……跟陶拉祖……$B$B<这名牛头人似乎伤势很重，说话十分吃力，但听起来，你应该去杀掉这个法伦船长。>', '在艾尔哈特要塞击杀法伦船长。', '返回贫瘠之地的陶拉祖营地，找豪西斯·铁牙。');

UPDATE `quest_template` SET `LogTitle` = '叛徒中的叛徒' WHERE `ID` = 255024 AND `LogTitle` = 'Traitor Amongst Traitors';
UPDATE `quest_template` SET `LogDescription` = '护送维克托林·纽伯里离开艾尔哈特要塞' WHERE `ID` = 255024 AND `LogDescription` = 'Escort Viktorin Newbery out of Fort Airheart';
UPDATE `quest_template` SET `QuestDescription` = '等等！$B$B<出乎意料的是，这个人类说起兽人语来竟相当流利。>$B$B在你动手之前，至少听我把话说完，我不是你的敌人。我们中没有人应该是，与部落开战是普罗德摩尔女士最不愿看到的事。我们的命令是维持和平，可我们的船长原本是戴林的人，看起来，他对自己昔日的大海军上将的忠诚，仍胜过对普罗德摩尔女士的忠诚……$B$B倒也不能只怪他一个，是我自己非要站出来反对他，所以我才被当成了叛徒。我知道你没有任何理由相信我，但我希望你能让我离开这里，好让我把这一切都禀报给普罗德摩尔女士。她渴望与你们的人民和睦相处，而我至少是真心相信她的理想的……看来，也只有我一个了。' WHERE `ID` = 255024 AND `QuestDescription` = 'Wait!$B$B<The human, surprisingly, seems to speak mostly fluent orcish.>$B$BBefore you kill me, at least hear me out, I''m not your enemy. None of us are supposed to be, war with the Horde is the last thing Lady Proudmoore wants. Our orders were to keep the peace, but our captain was originally one of Daelin''s men, seems like he''s still more loyal to his old Grand Admiral than he is to Lady Proudmoore...$B$BNot that I can blame only him, I was the only one who spoke up against him, so I''ve been deemed a traitor. I know you don''t have any reason to trust me, but I''d like to get out of here so I can report all this to Lady Proudmoore. She wants peace with your people, and I at least believe in her ideals...seems like I''m the only one.';
UPDATE `quest_template` SET `AreaDescription` = '帮助维克托林·纽伯里逃离艾尔哈特要塞' WHERE `ID` = 255024 AND `AreaDescription` = 'Help Viktorin Newbery escape Fort Airheart';
UPDATE `quest_template` SET `QuestCompletionLog` = '到贫瘠之地与维克托林·纽伯里交谈。' WHERE `ID` = 255024 AND `QuestCompletionLog` = 'Speak to Viktorin Newbery in the Barrens.';
DELETE FROM `quest_template_locale` WHERE `ID` = 255024 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`, `Objectives`, `EndText`, `CompletedText`) VALUES (255024, 'zhCN', '叛徒中的叛徒', '等等！$B$B<出乎意料的是，这个人类说起兽人语来竟相当流利。>$B$B在你动手之前，至少听我把话说完，我不是你的敌人。我们中没有人应该是，与部落开战是普罗德摩尔女士最不愿看到的事。我们的命令是维持和平，可我们的船长原本是戴林的人，看起来，他对自己昔日的大海军上将的忠诚，仍胜过对普罗德摩尔女士的忠诚……$B$B倒也不能只怪他一个，是我自己非要站出来反对他，所以我才被当成了叛徒。我知道你没有任何理由相信我，但我希望你能让我离开这里，好让我把这一切都禀报给普罗德摩尔女士。她渴望与你们的人民和睦相处，而我至少是真心相信她的理想的……看来，也只有我一个了。', '护送维克托林·纽伯里离开艾尔哈特要塞', '帮助维克托林·纽伯里逃离艾尔哈特要塞', '到贫瘠之地与维克托林·纽伯里交谈。');

-- ---------------------------------------------------------------------------
-- 4. quest_offer_reward.RewardText + zhCN rows in quest_offer_reward_locale.
-- ---------------------------------------------------------------------------
UPDATE `quest_offer_reward` SET `RewardText` = '那么，这件事就算完了。我女儿流的血已经得到了偿还，那些人类以后再想从那座山上下来，可得好好掂量掂量了。$B$B拿着这个吧，这是铁牙一族的谢意。' WHERE `ID` = 255022 AND `RewardText` = 'Then it is done. My daughter''s blood has been answered, and the humans will think twice before they come down from that mountain again.$B$BTake this, with the thanks of the Irontusks.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 255022 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (255022, 'zhCN', '那么，这件事就算完了。我女儿流的血已经得到了偿还，那些人类以后再想从那座山上下来，可得好好掂量掂量了。$B$B拿着这个吧，这是铁牙一族的谢意。');
UPDATE `quest_offer_reward` SET `RewardText` = '法伦……死了？那么，大酋长想要的和平，或许还能再多维持一阵子。$B$B谢谢你，$N。你先歇着吧——我这就去。' WHERE `ID` = 255023 AND `RewardText` = 'Farran... is dead? Then perhaps the peace the Warchief wants can hold a while longer.$B$BThank you, $N. Rest now - I will.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 255023 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (255023, 'zhCN', '法伦……死了？那么，大酋长想要的和平，或许还能再多维持一阵子。$B$B谢谢你，$N。你先歇着吧——我这就去。');
UPDATE `quest_offer_reward` SET `RewardText` = '我们逃出来了。我不会忘记这一切的，$N。$B$B普罗德摩尔女士会知道艾尔哈特要塞的真相——还有她的船长的真面目。' WHERE `ID` = 255024 AND `RewardText` = 'We made it out. I will not forget this, $N.$B$BLady Proudmoore will hear the truth about Fort Airheart - and about her captain.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 255024 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (255024, 'zhCN', '我们逃出来了。我不会忘记这一切的，$N。$B$B普罗德摩尔女士会知道艾尔哈特要塞的真相——还有她的船长的真面目。');

COMMIT;
