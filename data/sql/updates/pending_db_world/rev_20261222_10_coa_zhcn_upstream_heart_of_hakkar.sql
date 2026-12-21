-- Chinese text for the content pulled from upstream on 2026-12-21: the Heart of Hakkar tier quests
-- (208183, 308183, 408183, 508183) and the Mythic Shadow Bolt Volley description. Every statement keeps the
-- English source in its guard, so a rerun does nothing and a later rewording is left alone. The texts follow
-- the Normal quest 8183, whose Chinese wording is already in the database.
START TRANSACTION;

-- Titles keep the difficulty prefix the other CoA quests use.
UPDATE `quest_template` SET `LogTitle` = '飞升：哈卡之心' WHERE `ID` = 208183 AND `LogTitle` = 'Ascended: The Heart of Hakkar';
UPDATE `quest_template` SET `LogTitle` = '英雄：哈卡之心' WHERE `ID` = 308183 AND `LogTitle` = 'Heroic: The Heart of Hakkar';
UPDATE `quest_template` SET `LogTitle` = '史诗：哈卡之心' WHERE `ID` = 408183 AND `LogTitle` = 'Mythic: The Heart of Hakkar';
UPDATE `quest_template` SET `LogTitle` = '血铸：哈卡之心' WHERE `ID` = 508183 AND `LogTitle` = 'Bloodforged: The Heart of Hakkar';

-- Objectives and descriptions are the Normal quest's wording.
UPDATE `quest_template` SET `LogDescription` = '把哈卡之心交给尤亚姆巴岛上的莫托尔。' WHERE `ID` IN (208183, 308183, 408183, 508183) AND `LogDescription` = 'Bring the Heart of Hakkar to Molthor on Yojamba Isle.';
UPDATE `quest_template` SET `QuestDescription` = '哈卡之心熊熊燃烧着。虽然夺魂者已经被击败，但是他邪恶的力量依然在被诅咒的躯体之中涌动。' WHERE `ID` IN (208183, 308183, 408183, 508183) AND `QuestDescription` = 'The Heart of Hakkar burns from within.  Although the Soulflayer is defeated, the kernel of his power yet remains in this cursed organ.';

-- Turn-in and completion texts are the Normal quest's wording.
UPDATE `quest_offer_reward` SET `RewardText` = '啊，哈卡之心。这说明夺魂者已经被干掉了！我们的世界终于被拯救了！$B$B$N，你对于我们 的贡献简直是再造之恩。你是这世界的英雄！' WHERE `ID` IN (208183, 308183, 408183, 508183) AND `RewardText` = 'Ah, the Heart of Hakkar.  So the Soulflayer has been slain!  Our world is saved!$B$B$N, your service to us cannot be overstated.  You truly are a hero of this realm!';
UPDATE `quest_request_items` SET `CompletionText` = '$N，一种邪灵的臭味环绕着你。你是否已经被夺魂者诅咒了？' WHERE `ID` IN (208183, 308183, 408183, 508183) AND `CompletionText` = '$N, the reek of an evil soul surrounds you.  Have you been cursed by the Soulflayer?';

-- Mythic Shadow Bolt Volley keeps its English source and gains the zhCN tooltip the other CoA spells carry.
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '向所有人投掷暗影箭，造成 1700 点暗影伤害。' WHERE `ID` = 9985194 AND `Description_Lang_enUS` = 'Hurls shadow bolts at everyone, inflicting 1700 Shadow damage.';

COMMIT;
