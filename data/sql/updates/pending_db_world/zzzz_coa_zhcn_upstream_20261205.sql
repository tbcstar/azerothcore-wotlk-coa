-- Chinese text for the 2026-12-05 upstream merge (commit 34ecc654c6, HEAD^1..HEAD^2): the Elwynn mineral
-- chain gained the progress and reward windows that the quests had left empty, and upstream wrote the new
-- lines in English. Every row keeps the English source in its guard, so a rerun does nothing and a later
-- upstream rewording leaves the row alone. Counts: quest_request_items 2 rows, quest_offer_reward 4 rows.
START TRANSACTION;

-- ---------------------------------------------------------------------------
-- 1. Elwynn mineral chain (rev_20261203_40): the completion texts of Agent
--    Serina Vale's hand-off to Theocritus and to Dawn Brightstar.
-- ---------------------------------------------------------------------------
UPDATE `quest_request_items` SET `CompletionText` = '塞琳娜派你来的？那你一定带了东西给我。让我看看，$N。'
    WHERE `ID` = 254095 AND `CompletionText` = 'Agent Vale sent you? Then you must have something for me. Let me see it, $N.';
UPDATE `quest_request_items` SET `CompletionText` = '泰奥克里特斯让你带样本过来？搬运时小心点，$N。我们这里调制的有些东西，洒了可不会原谅人。'
    WHERE `ID` = 254098 AND `CompletionText` = 'Theocritus sent you with samples? Careful how you carry them, $N. Some of what we mix in here does not forgive spills.';

-- ---------------------------------------------------------------------------
-- 2. The same chain's reward texts: Agent Vale sends the player to the tower,
--    Theocritus examines the fragment, Dawn Brightstar mixes the sample and
--    Theocritus delivers the verdict.
-- ---------------------------------------------------------------------------
UPDATE `quest_offer_reward` SET `RewardText` = '很好，你一个人来的。在这外面，除了迪菲亚没人会听，而他们正忙着挖东西。$B$B他们一直从贾斯珀洛德矿洞里往外运东西。不是金子，也不是铜。我需要知道那是什么，$N。'
    WHERE `ID` = 254038 AND `RewardText` = 'Good, you came alone. Out here no one listens but the Defias, and they are busy digging.$B$BThey have been hauling something out of the Jasperlode Mine. Not gold, not copper. I need to know what it is, $N.';
UPDATE `quest_offer_reward` SET `RewardText` = '奇怪。我从没见过这样的矿石，而我见过的矿物可不少。$B$B我把它靠近结界时，它会轻微嗡鸣。在我多说之前，我想看看它和活物混合后会有什么反应。'
    WHERE `ID` = 254095 AND `RewardText` = 'Curious. I have never seen a mineral quite like this, and I have seen a great many.$B$BIt hums faintly when I hold it near the wards. Before I say more, I want to see how it behaves when mixed with something living.';
UPDATE `quest_offer_reward` SET `RewardText` = '蜘蛛腿和一瓶满满的液体……泰奥克里特斯就喜欢他那些小实验。$B$B好了，混合完毕，也沉淀了。现在它看起来就像普通的水。总得有人尝一口，$N，而恐怕站在我面前的就是那个人。'
    WHERE `ID` = 254098 AND `RewardText` = 'Spider legs and a filled vial... Theocritus does like his little experiments.$B$BThere, mixed and settled. It looks like plain water now. Someone will have to taste it, $N, and I am afraid that someone is standing in front of me.';
UPDATE `quest_offer_reward` SET `RewardText` = '什么反应都没有？不发烧，也没有幻象？$B$B那么这种矿物少量接触是无害的。对你来说是好消息，$N，对我们来说却是怪事。迪菲亚可不会为了一点无害的东西拿命去冒险。'
    WHERE `ID` = 254099 AND `RewardText` = 'Nothing at all? No fever, no visions?$B$BThen in small amounts the mineral is harmless. That is good news for you, $N, and strange news for us. The Defias are not risking their necks for something harmless.';

COMMIT;
