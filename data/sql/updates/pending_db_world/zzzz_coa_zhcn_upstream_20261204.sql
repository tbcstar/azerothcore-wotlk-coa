-- Chinese text for the 2026-12-04 upstream merge (14 commits, a86d2f6354..164d19f9b5): quest batches
-- 36/37/38 re-authored the Engrym (Pale Reach) and Elwynn request/reward texts, and delisting Astral
-- Authority shortened the Lost Weapon Cache description from 123 to 122 possible items. The quest rows
-- are guarded by their English source, so a rerun does nothing and a later upstream rewording leaves the
-- row alone. The cache description keeps its Chinese wording and only changes the count, and it mirrors
-- the upstream pool condition, so a database that still sells the token (123 possible items) is left alone.
-- Counts: quest_request_items 7 rows, quest_offer_reward 8 rows, item_template 1 row.
START TRANSACTION;

-- ---------------------------------------------------------------------------
-- 1. Engrym chain (rev_20261203_12): request and reward texts re-authored
--    upstream, so the previous Chinese no longer applies.
-- ---------------------------------------------------------------------------
UPDATE `quest_request_items` SET `CompletionText` = '<这个矮人火炭般的眼睛带着惊恐朝你瞥了过来。>'
    WHERE `ID` = 175186 AND `CompletionText` = '<The dwarf''s ember-like eyes cast a frightened glance in your direction.>';
UPDATE `quest_request_items` SET `CompletionText` = '那些雪人，都死了吗？'
    WHERE `ID` = 175187 AND `CompletionText` = 'Are they dead?';
UPDATE `quest_request_items` SET `CompletionText` = '你拿到戒指了吗？'
    WHERE `ID` = 175188 AND `CompletionText` = 'Do you have the ring?';

UPDATE `quest_offer_reward` SET `RewardText` = '你不是……<恩格里姆火炭般的眼睛带着狂热而多疑的神情盯住了你。>$B$B你不是公会的人。$B$B那就是山地人队长法里格纳派你来的了。$B$B这地方的情况已经变得复杂得很了。'
    WHERE `ID` = 175186 AND `RewardText` = 'You aren''t... <Engrym''s ember-like eyes fix you with a feverish, paranoid gaze.>$B$BYou aren''t one of the Guild.$B$BMountaineer Captain Farignar sent you, then.$B$BThings have gotten complicated around here.';
UPDATE `quest_offer_reward` SET `RewardText` = '单打独斗，灰影雪人个个都是难缠的对手；可一旦成群结队地作战，他们几乎无人能敌。$B$B你闯进他们的巢穴、还能活着走出来，这份能耐可比你以为的要了不起得多。'
    WHERE `ID` = 175187 AND `RewardText` = 'Individually, the Ashenshade yetis are formidable foes. But when they fight as a pack, they are nigh unbeatable.$B$BThere is more merit than you realize in having ventured into their den and made it out with your life.';
UPDATE `quest_offer_reward` SET `RewardText` = '这么说，你把他杀了。$B$B<恩格里姆的目光陡然亮起，像有人拨动了篝火里的余烬。>$B$B而且戒指也到手了。好！'
    WHERE `ID` = 175188 AND `RewardText` = 'So, you killed him.$B$B<Engrym''s gaze flares up like embers being stirred in a bonfire.>$B$BAnd you have his ring. Good!';

-- ---------------------------------------------------------------------------
-- 2. Elwynn chain (rev_20261203_20): the Kitta Firewind mineral tests, the
--    inn mole and the Melika Bandit Bastion rumor.
-- ---------------------------------------------------------------------------
UPDATE `quest_request_items` SET `CompletionText` = '贾斯珀洛德矿洞的碎片？泰奥克里特斯提起过类似的东西。你带在身上了吗，$N？'
    WHERE `ID` = 254106 AND `CompletionText` = 'A fragment from the Jasperlode Mine? Theocritus mentioned something of the sort. Do you have it with you, $N?';
UPDATE `quest_request_items` SET `CompletionText` = '你测试过那块碎片了吗，$N？我得在迪菲亚察觉之前，摸清这种矿物到底能做些什么。'
    WHERE `ID` = 254107 AND `CompletionText` = 'Did you test the fragment, $N? I need to know what that mineral can do before the Defias find out.';
UPDATE `quest_request_items` SET `CompletionText` = '你和狮王之傲旅店里干活的人都谈过了吗？那里有人在给迪菲亚递消息，我想知道是谁。'
    WHERE `ID` = 254108 AND `CompletionText` = 'Have you spoken with the people working at the Lion''s Pride Inn yet? Someone in there has been feeding the Defias, and I want to know who.';
UPDATE `quest_request_items` SET `CompletionText` = '哦，你回来了。你……真去了东边那个营地？他们管那儿叫强盗堡垒，我记得是。'
    WHERE `ID` = 100071 AND `CompletionText` = 'Oh, you''re back. Did you... go out to that camp east of here? The Bandit Bastion, I think they call it.';

UPDATE `quest_offer_reward` SET `RewardText` = '原来迪菲亚挖的就是这个东西。看上去平平无奇……可我已经能感觉到，里面有东西在躁动。$B$B一个小小的附魔，就能看出它对魔法会有什么反应。退后一点，$N。'
    WHERE `ID` = 254106 AND `RewardText` = 'So this is what the Defias are digging for. It looks ordinary enough... and yet I can already feel something stirring in it.$B$BA small enchantment should tell us how it reacts to magic. Stand back a little, $N.';
UPDATE `quest_offer_reward` SET `RewardText` = '仅凭一块碎片就这么不稳定？那迪菲亚挖它可不是为了换钱。$B$B一旦他们学会驾驭它，艾尔文森林里就没有人是安全的了。干得好，$N。至少眼下，我们还领先他们一步。'
    WHERE `ID` = 254107 AND `RewardText` = 'That unstable, from a single fragment? Then the Defias are not mining this for coin.$B$BIf they learn to harness it, no one in Elwynn will be safe. Good work, $N. We are one step ahead of them, for now.';
UPDATE `quest_offer_reward` SET `RewardText` = '原来内鬼就是他。那些烧焦的文件终究没有说错。$B$B我会让他为传给迪菲亚的每一个字付出代价。你为闪金镇做了一件大好事，$N。'
    WHERE `ID` = 254108 AND `RewardText` = 'So that is our mole. The charred documents were right after all.$B$BI will see to it that this one answers for every word passed to the Defias. You have done Goldshire a great service, $N.';
UPDATE `quest_offer_reward` SET `RewardText` = '你真的去了那儿？我……谢谢你，$N。$B$B也许现在，旅人们又能安心赶路了，酒馆也不会再这么冷清下去了。'
    WHERE `ID` = 100071 AND `RewardText` = 'You really went out there? I... thank you, $N.$B$BMaybe now travelers will feel safe on the roads again, and the taproom won''t be so quiet anymore.';
UPDATE `quest_offer_reward` SET `RewardText` = '给我的报告？让我看看。$B$B……这可不是什么好消息，$N。迪菲亚一天比一天猖狂。我会确保它落到该看的人手里。你把它直接送到暴风城，做得很好。'
    WHERE `ID` = 254041 AND `RewardText` = 'A report for me? Let me see it.$B$B... This is troubling news, $N. The Defias grow bolder by the day. I will see that this reaches the right hands. You did well to bring it straight to Stormwind.';

-- ---------------------------------------------------------------------------
-- 3. Lost Weapon Cache (item 8950001, rev_20261204_01): the Astral Authority
--    token leaves the cache pool, so the English "One of 123 possible items"
--    becomes 122. This database carries the Chinese wording instead, which the
--    upstream REPLACE cannot see, so only the count is rewritten here.
-- ---------------------------------------------------------------------------
UPDATE `item_template`
SET `description` = REPLACE(`description`, '共 123 种', '共 122 种')
WHERE `entry` = 8950001
  AND `description` LIKE '%共 123 种%'
  AND NOT EXISTS (SELECT 1 FROM `ethereal_bazaar_cache_pool` WHERE `cache_item` = 8950001 AND `reward_item` = 106562);

COMMIT;
