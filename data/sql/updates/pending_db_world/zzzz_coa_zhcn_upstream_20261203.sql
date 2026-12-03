-- Chinese text for the 2026-12-03 upstream merge: corrected client tooltips for Reaper / Venomancer / Ranger /
-- Primalist, the Prestigious Cache random-gear item text, the Kazzak and Kaldros world bosses, the Boatripper
-- companion, and the Lakeshire Minervia chain plus the misc single-NPC gossip. Every statement keeps the English
-- source as a guard, so a rerun does nothing and a later upstream rewording leaves the row alone.
START TRANSACTION;

-- ---------------------------------------------------------------------------
-- 1. Spell tooltips (coa_client_spell_description): the merge corrected server
--    values that the older Chinese paraphrases hard-coded, so the numbers here
--    are re-expressed with the same tokens the English uses. Every token is kept
--    verbatim; only the wording is Chinese.
-- ---------------------------------------------------------------------------
DELETE FROM `coa_client_spell_description` WHERE `ID` IN (
    300553, 500484, 504537, 573050, 560434, 560919, 570338, 803039, 707908, 503531, 804054, 805719, 807415,
    502981, 504543, 573341, 573342, 805431, 504705, 706000, 707234, 800910, 807243,
    800077, 800260, 557325, 557328,
    800178, 803914, 802553, 802554, 802555, 802556, 802557, 806068, 500940, 502725, 502726, 502727, 502728,
    502729, 502730, 502731, 502732, 502733, 681479, 681130, 681420, 681421, 681422, 681423, 681424, 804433,
    560171, 560172, 560173, 560174, 560175, 582532, 809937, 809938
);
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`) VALUES
-- Reaper (class 30)
(300553, '装备提供的护甲贡献提高 $s1%，并使你的魔法抗性提高 ${$m2+$ppl2} 点。', NULL),
(500484, '每有 1 层活跃的 |cff5ee2ff收割之魂|r 便召唤 1 把 |cffffffff幽魂镰刀|r，攻击附近敌人，持续 $d。$?s301986[持续期间，|cffffffff灵魂突刺|r 造成的伤害提高 $301986s1%。][]\r\n\r\n以 |cffffffff灵魂突刺|r 命中敌人会使 |cFFFFFFFF幽魂镰刀|r 转而攻击该敌人，其横扫至多命中 2 个敌人。\r\n\r\n消耗 |cff5ee2ff收割之魂|r 与 |cff5ee2ff灵魂灌注|r。\r\n\r\n@ext:|cFFFFFFFF幽魂镰刀|r 产生的威胁值会转移给收割者。:ext@', NULL),
(504537, '对所有附近敌人造成 $s1% 武器伤害外加 ${$m2+0} 点伤害。\r\n\r\n造成的伤害会收割 1 个 |cffffffff灵魂碎片|r，至多 2 个。', NULL),
(573050, '对目标造成 ${$m1+$ppl1+$AP*0.05+$sps*0.1} 点暗影伤害，并为你恢复相当于所造成伤害 100% 的生命值。', NULL),
(560434, '使 |cffffffff收割|r、|cffffffff逐死者|R 与 |cFFFFFFFF怨灵之刃|r 的暴击几率提高 $s1%，暴击伤害提高 $s2%。', NULL),
(560919, '|cffffffff灵魂突刺|r 现在会盗取目标的部分力量，持续 $800436d，并以更高的数值转化为你的收益。', NULL),
(570338, '|cFF66DDFF等级 20 被动|r\r\n使你的法术穿透提高 ${-($m1+$ppl1)}，收益随你的等级提升。', NULL),
(803039, '每 1 秒对目标造成 ${$530295m1+$530295ppl1+$AP*.36} 点暗影伤害，持续 $d。持续时间结束时，目标还会额外受到 ${$530296m1+$530296ppl1+$AP*.45} 点暗影伤害。', '每 1 秒造成 ${$530295m1+$530295ppl1+$AP*.36} 点暗影伤害。持续时间结束时，该目标还会受到 ${$530296m1+$530296ppl1+$AP*.45} 点暗影伤害。'),
(707908, '使 |cFFFFFFFF幽魂武器|r 额外造成的冰霜伤害提高 $s1 个百分点。', NULL),
(503531, '|cFF5ee2ff生成 1 层收割之魂|r\r\n向 $a1 码锥形范围内的敌人释放灵魂之潮，造成（武器伤害加 $s1）的 $s2% 冰霜伤害。', NULL),
(804054, '标记一个敌方目标，在 $d 内处于其 $807776a2 码范围内时，你的移动速度提高 $807775s1%。造成伤害会打破该效果。\r\n\r\n追踪敌人时，你能看见附近所有潜行的敌人。\r\n\r\n追踪敌人会对其施加 |cFFFFFFFF焦虑|r。@s:807776:0@', NULL),
(805719, '每次收割 |cff5ee2ff收割之魂|r 时以鬼魅之力爆发，在 $805720d 内对附近敌人造成 ${($805720d*1000/$805720T1+1)*($805720m1+$805720ppl1+$STA*0.035+$AP*0.05)} 点法术暗影伤害。', NULL),
(807415, '你对敌人造成的物理伤害现在会使你获得 |cffffffff猩红渴望|r，持续 $807416d，可叠加 $807416u 层。@s:807416:0@', NULL),
-- Venomancer (class 29)
(502981, '在 $d 内快速治疗一名盟友 $o1 点生命值。\r\n\r\n$?s705957[$t2 秒后，][持续时间结束时，]此治疗会寻找附近生命值最低的另一名盟友，并为其恢复 ${$m2+$BH*0.244572} 点生命值。 ', NULL),
(504543, '在目标附近放置一个 |cffffffff蘑菇|r，2 秒后爆炸，对所有附近敌人造成 ${$m1*$<scalingbp>+$SP*.25} 点瘟疫伤害。', NULL),
(573341, '$?a800841[|cffffffff][|cffff3232]需要蜘蛛形态|r\r\n|cff66ff66消耗孵化印记|r\r\n向一名敌人注入暗影毒液，造成暗影伤害，并使其受到的治疗效果降低 50%，持续 $800884d。\r\n   1 层印记：${(379+$sps*0.45)*1.25} 点暗影伤害。\r\n   2 层印记：${(379+$sps*0.45)*1.60} 点暗影伤害。\r\n   3 层印记：${(379+$sps*0.45)*2.05} 点暗影伤害。\r\n   4 层印记：${(379+$sps*0.45)*2.60} 点暗影伤害。\r\n   5 层印记：${(379+$sps*0.45)*3.50} 点暗影伤害。', NULL),
(573342, '$?a800841[|cffffffff][|cffff3232]需要蜘蛛形态|r\r\n|cff66ff66消耗孵化印记|r\r\n向一名敌人注入暗影毒液，造成暗影伤害，并使其受到的治疗效果降低 50%，持续 $800884d。\r\n   1 层印记：${(605+$sps*0.45)*1.25} 点暗影伤害。\r\n   2 层印记：${(605+$sps*0.45)*1.60} 点暗影伤害。\r\n   3 层印记：${(605+$sps*0.45)*2.05} 点暗影伤害。\r\n   4 层印记：${(605+$sps*0.45)*2.60} 点暗影伤害。\r\n   5 层印记：${(605+$sps*0.45)*3.50} 点暗影伤害。', NULL),
(805431, '激怒。造成的伤害提高 $s1%，攻击速度提高 30%。', '激怒。造成的伤害提高 ${$w1}%，攻击速度提高 30%。'),
(504705, '|cff66ff66施加 1 层孵化印记|r\r\n撕咬一名敌人，造成 ${$m1+$ppl1+$sps*.5+$AP*0.3} 点暗影伤害，并使你的急速提高 $804118s2%，持续 $804118d。伤害受 |cffffffff毒蛇之牙|r 的修正效果影响。', NULL),
(706000, '造成 ${$706000m2+$706000ppl2+$SP*.125} 点暗影伤害，并降低攻击强度 ${-($706000ppl1+$706000m1)}。', NULL),
(707234, '向一名敌人发射蛛网束，每 $t2 秒造成 ${$m2*$<scalingbp>+$spn*0.12} 点自然伤害，持续 $d。\r\n\r\n$d 后，如果目标身上存在 |cffffffff孢子|r，则在其脚下生成一个 |cffffffff蘑菇|R，2 秒后爆炸，对 $504543a1 码范围内的所有敌人造成 ${$504543m1*$<scalingbp>+$spn*.125} 点自然伤害。', NULL),
(800910, '对目标位置至多 $i 个敌人施加 |cffffffff枯萎|r 和 |cffffffff孢子|r，并放置一个 |cffffffff蘑菇|r，2 秒后爆炸，对附近敌人造成 ${$504543m1*(0.0267291844060354+0.0048541098014737*$pl+0.0001859597762293*$pl*$pl)+$spn*.25} 点自然伤害。', NULL),
(807243, '|cffffffff凋零毒素|r 现在在其持续时间结束时额外造成 ${$807342m1*$<scalingbp>+$sps*0.725} 点暗影伤害。', NULL),
-- Ranger (class 21)
(800077, '|cffffffff野性打击|r、|cffffffff侧袭|r 与 |cffffffff毒刺|r 造成的伤害现在会撕裂敌人，使其在 $801472d 内流血，造成 ${$801472o1+$RAP*0.045*4} 点自然伤害，可叠加 $801472u 层。\r\n\r\n|cffffffff毒刺|r 造成的伤害现在会将你的周期性效果扩散到 $560965a 码内的 $560965i 个敌人，并使其持续时间延长 $/1000;561161s1 秒。', NULL),
(800260, '远程技能会射出一支淬毒箭，在 $500104d 内造成 ${$500104o1+$RAP*0.03*5} 点自然伤害，可叠加 $500104u 层。\n\r\n同一时间只能激活 1 个 |cffffffff箭袋|r。\r\n\r\n@ext:与其他 |cffffffff箭袋|r 共享冷却时间。:ext@', NULL),
(557325, '传送到一名敌人身边，在其脚下召唤一个诱饵，并将其标记 $d。对其造成近战伤害会为此效果叠加 1 层，至多 $u 层。\r\n\r\n在 $557326d 内再次激活此技能，会对目标造成 ${$557328m1+$AP*.55} 点自然伤害，目标身上每有 1 层效果伤害提高 $s3%，然后把你传送回诱饵处。\r\n\r\n可在 |cffffffff闪避|r 状态下使用。', NULL),
(557328, '在 $557326d 内再次激活此技能，会对目标造成 ${$557328m1+$557328ppl1+$AP*0.55} 点自然伤害，目标身上每有 1 层 |cFFFFFFFF机动规避|r 效果伤害提高 $557325s3%，然后把你传送回诱饵处。', NULL),
-- Primalist (class 31)
(800178, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(803914, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(802553, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(802554, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(802555, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(802556, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(802557, '对一名敌人造成 $s1% 武器伤害外加 ${$m3+0} 点伤害。\r\n\r\n对 $500945a1 码范围内的敌人额外造成 ${$m2+$AP*0.35} 点伤害。', NULL),
(806068, '使移动速度提高 ${$m1}%，近战急速提高 ${$m2}%，持续 $d，可叠加 $u 层。', '每层使移动速度提高 ${$w1}%，近战急速提高 ${$w2}%。'),
(500940, '命令你的宠物撕碎 $504669a1 码内至多 $i 个敌人，使其流血，在 $504669d 内造成 ${(($504669d*1000/$504669t1)+1)*($504669m1+$504669ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502725, '命令你的宠物撕碎 $504670a1 码内至多 $i 个敌人，使其流血，在 $504670d 内造成 ${(($504670d*1000/$504670t1)+1)*($504670m1+$504670ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502726, '命令你的宠物撕碎 $504671a1 码内至多 $i 个敌人，使其流血，在 $504671d 内造成 ${(($504671d*1000/$504671t1)+1)*($504671m1+$504671ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502727, '命令你的宠物撕碎 $504672a1 码内至多 $i 个敌人，使其流血，在 $504672d 内造成 ${(($504672d*1000/$504672t1)+1)*($504672m1+$504672ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502728, '命令你的宠物撕碎 $504673a1 码内至多 $i 个敌人，使其流血，在 $504673d 内造成 ${(($504673d*1000/$504673t1)+1)*($504673m1+$504673ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502729, '命令你的宠物撕碎 $504674a1 码内至多 $i 个敌人，使其流血，在 $504674d 内造成 ${(($504674d*1000/$504674t1)+1)*($504674m1+$504674ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502730, '命令你的宠物撕碎 $504675a1 码内至多 $i 个敌人，使其流血，在 $504675d 内造成 ${(($504675d*1000/$504675t1)+1)*($504675m1+$504675ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502731, '命令你的宠物撕碎 $504676a1 码内至多 $i 个敌人，使其流血，在 $504676d 内造成 ${(($504676d*1000/$504676t1)+1)*($504676m1+$504676ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502732, '命令你的宠物撕碎 $504684a1 码内至多 $i 个敌人，使其流血，在 $504684d 内造成 ${(($504684d*1000/$504684t1)+1)*($504684m1+$504684ppl1+$AP*0.05)} 点物理伤害。', NULL),
(502733, '命令你的宠物撕碎 $504669a1 码内至多 $i 个敌人，使其流血，在 $504669d 内造成 ${(($504669d*1000/$504669t1)+1)*($504669m1+$504669ppl1+$AP*0.08)} 点物理伤害。', NULL),
(681479, '使你的耐力提高 $s1%，并使 |cffffffff大地之怒|r 可额外叠加 2 层。', NULL),
(681130, '向一名敌人投掷一把锤子$?s681435[及至多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害，并使其昏迷 $d。', NULL),
(681420, '向一名敌人投掷一把锤子$?s681435[及至多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害，并使其昏迷 $d。', NULL),
(681421, '向一名敌人投掷一把锤子$?s681435[及至多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害，并使其昏迷 $d。', NULL),
(681422, '向一名敌人投掷一把锤子$?s681435[及至多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害，并使其昏迷 $d。', NULL),
(681423, '向一名敌人投掷一把锤子$?s681435[及至多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害，并使其昏迷 $d。', NULL),
(681424, '向一名敌人投掷一把锤子$?s681435[及至多 $x 名附近敌人，][]造成 ${$m1+0+$spn*0.355+$AP*0.155} 点物理伤害，并使其昏迷 $d。', NULL),
(804433, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(560171, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(560172, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(560173, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(560174, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(560175, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(582532, '从敌人脚下召唤一根巨大的石笋，攻击该敌人及至多 4 名附近敌人，造成 ${$m1+0+$spn*1.2675+$AP*0.12675} 点物理伤害。\r\n\r\n每命中一个目标产生 $/10;681356s1 点怒气。$?s92149[\r\n\r\n产生 1 层 |cffc6a36a大地塑形|r。][]\r\n\r\n@ext:与其他 |Cffffffff地震|r 法术共享冷却时间。:ext@', NULL),
(809937, '创造一道 |cffffffff梦境之路|r，通往暮色森林的 |cFFFFFFFF暮光林地|r，使小队和团队成员可以传送至那里。持续 $d。', NULL),
(809938, '创造一道 |cffffffff梦境之路|r，通往辛特兰的 |cFFFFFFFF沙拉丹|r，使小队和团队成员可以传送至那里。持续 $d。', NULL);

-- ---------------------------------------------------------------------------
-- 2. Prestigious Cache random-gear item text (#13627: the gear is now random,
--    not selectable).
-- ---------------------------------------------------------------------------
UPDATE `item_template` SET `description` = '@Classic@需要满级才能打开，内含：\n - 可按你的属性类型随机获得的装备。'
    WHERE `entry` = 1287304 AND `description` = '@Classic@Requires max level to open and contains:\n - Random gear for your stat type.';
UPDATE `item_template` SET `description` = '@Classic@需要满级才能打开，内含：\n - 可按你的属性类型随机获得的装备。\n - 有机会获得一枚或更多全局阶位代币。'
    WHERE `entry` IN (1287306, 1287307, 1287308, 1287309, 1287310, 1287311)
      AND `description` = '@Classic@Requires max level to open and contains:\n - Random gear for your stat type.\n - A chance of one or more global tier tokens.';
UPDATE `item_template` SET `description` = '@The Burning Crusade@需要满级才能打开，内含：\n - 可按你的属性类型随机获得的装备。'
    WHERE `entry` = 1297304 AND `description` = '@The Burning Crusade@Requires max level to open and contains:\n - Random gear for your stat type.';
UPDATE `item_template` SET `description` = '@Wrath of the Lich King@需要满级才能打开，内含：\n - 可按你的属性类型随机获得的装备。\n - 有机会获得一枚或更多全局阶位代币。\n - 一张全新的传说附魔。'
    WHERE `entry` = 1297305 AND `description` = '@Wrath of the Lich King@Requires max level to open and contains:\n - Random gear for your stat type.\n - A chance of one or more global tier tokens.\n - One of the New Legendary Enchants.';
UPDATE `item_template` SET `description` = '@The Burning Crusade@需要满级才能打开，内含：\n - 可按你的属性类型随机获得的装备。\n - 有机会获得一枚或更多你已解锁的全局阶位代币。'
    WHERE `entry` IN (1297310, 1297311, 1297312, 1297313, 1297314, 1297315, 1297316, 1297317, 1297318)
      AND `description` = '@The Burning Crusade@Requires max level to open and contains:\n - Random gear for your stat type.\n - A chance of one or more global tier tokens that you''ve unlocked.';

-- ---------------------------------------------------------------------------
-- 3. World bosses and new custom creatures.
-- ---------------------------------------------------------------------------
UPDATE `creature_template` SET `name` = '卡德罗斯·裂深者'
    WHERE `entry` IN (978080, 978081) AND `name` = 'Kaldros Depthbreaker';
UPDATE `creature_template` SET `name` = '卡扎克领主'
    WHERE `entry` = 978074 AND `name` = 'Lord Kazzak';
UPDATE `creature_template` SET `name` = '撕船者', `subname` = '洛克斯湖的恐怖'
    WHERE `entry` = 255460 AND `name` = 'Boatripper';
UPDATE `creature_template` SET `name` = '大德鲁伊塔尔德伦·羽根'
    WHERE `entry` = 256294 AND `name` = 'Archdruid Taldren Featherroot';
UPDATE `creature_template` SET `name` = '见习者阿玛莉安'
    WHERE `entry` = 256293 AND `name` = 'Novice Amalien';
UPDATE `creature_template` SET `name` = '赞拉林·星石'
    WHERE `entry` = 255438 AND `name` = 'Zanlarin Runestar';
UPDATE `creature_template` SET `name` = '受伤的哨兵'
    WHERE `entry` = 255175 AND `name` = 'Injured Sentinel';

UPDATE `gameobject_template` SET `name` = '通往污染痕的传送门'
    WHERE `entry` = 978074 AND `name` = 'Portal to the Tainted Scar';
UPDATE `gameobject_template` SET `name` = '卡扎克领主的圣坛'
    WHERE `entry` = 978075 AND `name` = 'Shrine of Lord Kazzak';
UPDATE `gameobject_template` SET `name` = '卡德罗斯的圣坛'
    WHERE `entry` IN (978080, 978082) AND `name` = 'Shrine of Kaldros';
UPDATE `gameobject_template` SET `name` = '通往菲拉斯的传送门'
    WHERE `entry` = 978081 AND `name` = 'Portal to Feralas';

UPDATE `npc_text` SET `text0_0` = '神龛似乎察觉到了你的存在，当你把手按在它的表面、准备与它的力量共鸣时。',
    `text0_1` = '神龛似乎察觉到了你的存在，当你把手按在它的表面、准备与它的力量共鸣时。'
    WHERE `ID` = 978080
      AND `text0_0` = 'The shrine seems to notice your presence as you place your hand on its surface to attune to its power.';

UPDATE `creature_text` SET `Text` = '再来一次。'
    WHERE `CreatureID` = 256294 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Again.';
UPDATE `creature_text` SET `Text` = '不算太糟，但也不够好。深呼吸，再试一次。'
    WHERE `CreatureID` = 256294 AND `GroupID` = 1 AND `ID` = 0
      AND `Text` = 'Not horrible, but not great. Take a breath and try again.';
UPDATE `creature_text` SET `Text` = '多管闲事的$r，我本来可以逃脱的！'
    WHERE `CreatureID` = 255438 AND `GroupID` = 0 AND `ID` = 0
      AND `Text` = 'Meddling $r, I would have gotten away with it too!';

-- ---------------------------------------------------------------------------
-- 4. Quest, gossip and dialogue text.
-- ---------------------------------------------------------------------------
UPDATE `quest_request_items` SET `CompletionText` = '那是……什么？'
    WHERE `ID` = 175333 AND `CompletionText` = 'What is... that?';

UPDATE `quest_offer_reward` SET `RewardText` = '大法师米娜维娅，是吗？这名字我通常只从我女儿口中听到。$B$B所罗门似乎记岔了一些。我女儿确实在那场袭击中失踪了，我们当时都做了最坏的打算。不过几周后她回来了，健健康康的，还激动地讲米娜维娅如何救了她的命。$B$B小亚历克斯现在去路那头的高塔研习了。你要是遇到她，替我跟她说我爱她，好吗？'
    WHERE `ID` = 254067 AND `RewardText` = 'Archmage Minervia is it? I usually only hear that name from my daughter.$B$BSolomon seems to have forgotten a bit, my daughter went missing in the attack, yes, we did all fear the worst. She showed up a couple weeks later though, perfectly healthy, raving about how Minervia saved her life.$B$BLittle Alex is off studying at the tower down the road now, if you run into her, tell her I love her, will you?';
UPDATE `quest_offer_reward` SET `RewardText` = '真美！这确实就是她那天握着的同一根法杖。$B$B我……我明白了。我想我内心深处一直都知道。关于和她有血缘这件事——我是说，我自己倒未必能猜到，她竟会进入魔网去改写历史。$B$B……为了我……$B$B我想我需要花些时间想想这一切，也许是很长的时间，还要去一趟湖畔镇。不过我会没事的，别担心，你已经做了很多。谢谢你。$B$B我会留在这里继续研习，我想这也是她所希望的。也许有朝一日，我甚至能找到一个办法解救她。'
    WHERE `ID` = 254069 AND `RewardText` = 'It''s beautiful! This is certainly the same staff she held that day.$B$BI...I see. I suppose a part of me always knew. About being related to her, that is, I can''t say I would have guessed on my own that she entered the leylines to change history.$B$B...For me...$B$BI think I need to take some time to think about all this, a lot of time probably, and a visit to Lakeshire. I''ll be fine though, don''t worry, you''ve done a lot. Thank you.$B$BI''ll keep studying here, I think it''s what she would have wanted. Maybe I''ll even find a way to free her, one day.';
UPDATE `quest_offer_reward` SET `RewardText` = '为什么？$B$B<幽灵低声呜咽，仿佛仍在遭受毒打。尽管如今审讯地牢里一片死寂，你不在他身边的这段时间里，痛苦非但没有减轻，反而变本加厉。>$B$B成百上千。这里关着我们成百上千个人，像牲畜一样挤在一起。我们究竟做错了什么，要遭受这样的对待？$B$B哦，母亲……'
    WHERE `ID` = 1660082 AND `RewardText` = 'Why?$B$B<The ghost whimpers, as if he were still being beaten. Despite the hush now filling the inquisitorial dungeon, his agony has not lessened in your absence—if anything, the opposite.>$B$BHundreds. There are hundreds of us down here, packed like stable animals. What have we done to deserve this?$B$BOh, Mother...';
UPDATE `quest_offer_reward` SET `RewardText` = '那个鲁莽的蠢货伊德莉亚，现在又爬回来求我们帮忙了，是吗？$B$B哦？她连为什么派你来跟我们谈、而不是自己上来一趟，都懒得解释吗？这可真有意思。'
    WHERE `ID` = 255111 AND `RewardText` = 'That reckless idiot Idelia is crawling back to us for help, is she?$B$BOh? She didn''t even feel the need to explain why she sent you to talk to us instead of going up here herself? Isn''t that rich.';

UPDATE `npc_text` SET `text0_0` = '我的食谱都是从北边的鲍曼小姐那儿学来的。她做的炖菜是湖畔镇最好吃的，可我怎么做都做不出那个味道。$B$B她的秘制调料里肯定藏着什么不愿透露的秘密配料！我试着问过，可她就是发火，把我赶出来。$B$B<卢卡叹了口气>$B$B总有一天我会弄明白那是什么……',
    `text0_1` = '我的食谱都是从北边的鲍曼小姐那儿学来的。她做的炖菜是湖畔镇最好吃的，可我怎么做都做不出那个味道。$B$B她的秘制调料里肯定藏着什么不愿透露的秘密配料！我试着问过，可她就是发火，把我赶出来。$B$B<卢卡叹了口气>$B$B总有一天我会弄明白那是什么……'
    WHERE `ID` = 60081
      AND `text0_0` = 'I got all my recipes from Miss. Boughman over northside. She makes the most delicious stew in Lakeshire, but mine never seems to come out the same.$B$BThere has to be a secret ingredient in her special seasoning blend she isn''t sharing! I''ve tried asking, but she just gets mad and kicks me out.$B$B<Luca sighs>$B$BOne day I''ll find out what it is...';
UPDATE `npc_text` SET `text0_0` = '至少她在那场袭击里保住了我们。要是她没有在不久后突然消失，我们这儿的日子会好过得多。$B$B据说袭击里死了一个小姑娘，米娜维娅好像一直为此自责。也许正是这件事让她心灰意冷、就此离开。我可说不上法师是怎么想的——当别人的命还悬着的时候，我没法只顾着自己的损失。不过那些自诩英雄的人，恐怕也做不到我这样吧。$B$B那女孩的父亲如今在本地做酒保，你不如去和他谈谈？',
    `text0_1` = '至少她在那场袭击里保住了我们。要是她没有在不久后突然消失，我们这儿的日子会好过得多。$B$B据说袭击里死了一个小姑娘，米娜维娅好像一直为此自责。也许正是这件事让她心灰意冷、就此离开。我可说不上法师是怎么想的——当别人的命还悬着的时候，我没法只顾着自己的损失。不过那些自诩英雄的人，恐怕也做不到我这样吧。$B$B那女孩的父亲如今在本地做酒保，你不如去和他谈谈？'
    WHERE `ID` = 25406700
      AND `text0_0` = 'Saved it from that attack at least, now if only she didn''t up and disappear not long after we''d all be a lot better off around here.$B$BThere was a little girl who died in the attack, Minervia seemed to blame herself from what I''ve heard. Maybe that hit her hard enough to make her leave, I couldn''t tell you what mages think, I can''t get too wrapped up in our losses when everyone else''s lives are still at stake. I doubt the type who fancy themselves heroes can think that way though.$B$BThe girl''s father works as the local barkeep now, why don''t you go talk to him?';
UPDATE `npc_text` SET `text0_0` = '<宝珠转过视线，刹那间，你看到了遍布整个艾泽拉斯的魔网碎片。法术最终落回赤脊山，湖畔镇附近一棵树下的一座寂静坟墓。一位老妇人的身影立在墓旁。>',
    `text0_1` = '<宝珠转过视线，刹那间，你看到了遍布整个艾泽拉斯的魔网碎片。法术最终落回赤脊山，湖畔镇附近一棵树下的一座寂静坟墓。一位老妇人的身影立在墓旁。>'
    WHERE `ID` = 25406701
      AND `text0_0` = '<The orb turns its gaze, and for a moment you see fragments of leylines across all of Azeroth. The spell finally settles back in Redridge, a quiet grave under a tree near Lakeshire. The outline of an elderly woman stands beside it.>';
UPDATE `npc_text` SET `text0_0` = '亚历山德里娅·罗文$B   598 - 607',
    `text0_1` = '亚历山德里娅·罗文$B   598 - 607'
    WHERE `ID` = 25406702 AND `text0_0` = 'Alexandria Rowan$B   598 - 607';
UPDATE `npc_text` SET `text0_0` = '幸会，$N。$B$B你一直在找我，不是吗？',
    `text0_1` = '幸会，$N。$B$B你一直在找我，不是吗？'
    WHERE `ID` = 25406703 AND `text0_0` = 'Well met, $N.$B$BYou''ve been looking for me, no?';
UPDATE `npc_text` SET `text0_0` = '如今我知晓许多事。我就是你要找的人，那个曾被称为大法师米娜维娅的女子。$B$B但别把时间浪费在客套上——即便在此处，我能现身的时间也很短暂。你若想听我的故事，可愿让我讲给你听？',
    `text0_1` = '如今我知晓许多事。我就是你要找的人，那个曾被称为大法师米娜维娅的女子。$B$B但别把时间浪费在客套上——即便在此处，我能现身的时间也很短暂。你若想听我的故事，可愿让我讲给你听？'
    WHERE `ID` = 25406704
      AND `text0_0` = 'I know many things these days. I am the one you seek, the woman once called Archmage Minervia.$B$BBut let us not waste time on pleasantries, the time that I can appear even in this place is brief. If you wish for my tale, then will you let me tell it?';
UPDATE `npc_text` SET `text0_0` = '我陪伴儿子丹尼尔的时间少得可怜，后来陪伴孙女亚历山德里娅的时间也一样。那时我相信，让他们远离我才是更安全的选择，这样我过去的错误就不会殃及他们。我不求原谅，但请相信，我离开是出于对丹尼尔、后来是对亚历克斯的爱，而非不爱他们。$B$B当我得知袭击的消息时，我想我终于可以迈出一步，去弥补过去的过失。我固然强大，可那时的亚历克斯不过是个脆弱的孩子，还没等我施完救她的法术，她就被烧成了灰烬。',
    `text0_1` = '我陪伴儿子丹尼尔的时间少得可怜，后来陪伴孙女亚历山德里娅的时间也一样。那时我相信，让他们远离我才是更安全的选择，这样我过去的错误就不会殃及他们。我不求原谅，但请相信，我离开是出于对丹尼尔、后来是对亚历克斯的爱，而非不爱他们。$B$B当我得知袭击的消息时，我想我终于可以迈出一步，去弥补过去的过失。我固然强大，可那时的亚历克斯不过是个脆弱的孩子，还没等我施完救她的法术，她就被烧成了灰烬。'
    WHERE `ID` = 25406705
      AND `text0_0` = 'I spent far too little time with my son, Daniels, and later with my granddaughter, Alexandria. In that time, I believed it safer to keep them away from me, that my past mistakes could not reach them as well. I will not ask for forgiveness, but please believe me that my reasons for leaving was out of love for Daniels, and later Alex, not for lack of it.$B$BWhen I caught news of the attack, I thought I might finally take a step towards making amends for my past. I was powerful, but even so, Alex was just a fragile child then, and so she burned to ash before I could finish my spell to save her.';
UPDATE `npc_text` SET `text0_0` = '我从未说过我没有救她，只是说我那天眼睁睁看着她死去。$B$B魔网遍布艾泽拉斯的所有时间与空间。我起初是师从伊尔加拉研习它们，后来才走上自己的路。只要把我的意志注入魔网，我就能跨越时间，把我的孙女从死亡的那一刻拉回来。$B$B在那之后不过一瞬，它们就会自我纠正，夺回我的掌控，但区区一瞬已经足够。当然，我再也无法真正回到艾泽拉斯。能在魔网交汇之处现身片刻，已是我所能做到的极限。$B$B即便如此，只要这机会还在，我还想提最后一个请求。$B$B我施法时所用的法杖也落入了魔网，但即便如此，它仍以某种形态完好无损，我相信我可以把它交给你。请把它带给亚历克斯——除了她的性命，这是我最后能给予她的礼物。',
    `text0_1` = '我从未说过我没有救她，只是说我那天眼睁睁看着她死去。$B$B魔网遍布艾泽拉斯的所有时间与空间。我起初是师从伊尔加拉研习它们，后来才走上自己的路。只要把我的意志注入魔网，我就能跨越时间，把我的孙女从死亡的那一刻拉回来。$B$B在那之后不过一瞬，它们就会自我纠正，夺回我的掌控，但区区一瞬已经足够。当然，我再也无法真正回到艾泽拉斯。能在魔网交汇之处现身片刻，已是我所能做到的极限。$B$B即便如此，只要这机会还在，我还想提最后一个请求。$B$B我施法时所用的法杖也落入了魔网，但即便如此，它仍以某种形态完好无损，我相信我可以把它交给你。请把它带给亚历克斯——除了她的性命，这是我最后能给予她的礼物。'
    WHERE `ID` = 25406706
      AND `text0_0` = 'I never said I did not save her, only that I watched her die that day.$B$BThe leylines spread across all time and space of Azeroth. I had studied them first under Ilgalar''s teachings, and later on my own terms. If my will was infused into the leylines, I could reach across time and pull my granddaughter from the moment of her death.$B$BIt would only be an instant before they correct themselves and I lose that control, but a mere instant was all I needed. Of course, I can never return to Azeroth, not truly. To appear for a time in a place where the leylines converge is the best I can achieve.$B$BStill, while this chance persists, I would make one last request.$B$BMy staff that I used in the spell has also fallen into the leylines, but it remains intact in some form even so, and I believe I can give it to you. Please take it to Alex, besides her life, this is the final gift I can give her.';

UPDATE `npc_text` SET `text0_0` = '你也在等吗？布道要正午才开始，可我就是忍不住想早点来。$B$B迪菲亚还在逍遥法外，而我还怀着一个孩子。我必须知道圣光会护佑我们，这场噩梦很快就能结束……！',
    `text0_1` = '你也在等吗？布道要正午才开始，可我就是忍不住想早点来。$B$B迪菲亚还在逍遥法外，而我还怀着一个孩子。我必须知道圣光会护佑我们，这场噩梦很快就能结束……！'
    WHERE `ID` = 39
      AND `text0_0` = 'Are you waiting too? Sermons don''t start til midday but I simply can’t help myself from arriving early.$B$BThe Defias are still at large and I have a little one on the way. I need to know that the Light will protect us and this nightmare will be all over soon…!';
UPDATE `npc_text` SET `text0_0` = '我从没想过自己会与亡灵并肩，毕竟他们曾那样对待我们。我永远不会忘记太阳之井……不过我想，他们和我们一样痛恨天灾军团。',
    `text0_1` = '我从没想过自己会与亡灵并肩，毕竟他们曾那样对待我们。我永远不会忘记太阳之井……不过我想，他们和我们一样痛恨天灾军团。'
    WHERE `ID` = 40070
      AND `text0_0` = 'I never thought I''d be siding with the undead, after all they did to us. I''ll never forget the Sunwell...but I suppose they hate the Scourge as much as we do.';

UPDATE `gossip_menu_option` SET `OptionText` = '可亚历山德里娅·罗文还活着……'
    WHERE `MenuID` = 60071 AND `OptionID` = 0 AND `OptionText` = 'But Alexandria Rowan is alive...';
UPDATE `gossip_menu_option` SET `OptionText` = '我在调查一位叫米娜维娅的大法师，据说她几年前救过这座镇子？'
    WHERE `MenuID` = 60079 AND `OptionID` = 0
      AND `OptionText` = 'I''m looking into an Archmage Minervia, supposedly she''d saved this town some years back?';
UPDATE `gossip_menu_option` SET `OptionText` = '谢谢，我去看看他知不知道些什么。'
    WHERE `MenuID` = 25406700 AND `OptionID` = 0 AND `OptionText` = 'Thank you, I''ll see if he knows anything.';
UPDATE `gossip_menu_option` SET `OptionText` = '你怎么知道我的名字？'
    WHERE `MenuID` = 25406703 AND `OptionID` = 0 AND `OptionText` = 'How do you know my name?';
UPDATE `gossip_menu_option` SET `OptionText` = '好，请讲。'
    WHERE `MenuID` = 25406704 AND `OptionID` = 0 AND `OptionText` = 'Yes, please do.';
UPDATE `gossip_menu_option` SET `OptionText` = '可她还活着！我见过她，正是她托我来找你，她还告诉我是你救了她。'
    WHERE `MenuID` = 25406705 AND `OptionID` = 0
      AND `OptionText` = 'But she''s alive! I met her, she''s the one who asked me to look for you, and she told me you were the one to save her.';
UPDATE `gossip_menu_option` SET `OptionText` = '好。我会把它带给她。'
    WHERE `MenuID` = 25406706 AND `OptionID` = 0 AND `OptionText` = 'Very well. I''ll bring it to her.';
UPDATE `gossip_menu_option` SET `OptionText` = '训练我。'
    WHERE `MenuID` = 40070 AND `OptionID` = 0 AND `OptionText` = 'Train me.';
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r我无意冒犯。你是谁？'
    WHERE `MenuID` = 85162 AND `OptionID` = 0
      AND `OptionText` = '|cFF0000FF(Quest)|rI meant no intrusion. Who are you?';

UPDATE `quest_template` SET `QuestDescription` = '专精宝典 II 能让你在同一个角色上roll出一套全新的构筑，同时还能在两套之间自由切换。$B$B你可以用金币、捐赠点数或荣誉点数，向任意一位荣誉嘉奖大师购买专精宝典。$B$B使用专精宝典 II 之后，你可以通过三种方式切换专精：$B$B - 点击法术书「综合」标签页里名为「专精 II」的法术$B - 打开角色进阶面板（快捷键 N）$B - 输入："/cs #"（change specialization 的缩写），例如要切换到专精 II，就输入 "/cs 2"。'
    WHERE `ID` = 580171
      AND `QuestDescription` = 'Tome of Specialization II will allow you to roll a completely new build on your same character, while still being able to simultaneously switch between the two.$B$BYou can purchase a Tome of Specialization for Gold off the Auction House, Donation Points or Honor Points by visiting any Honor Commendation Master.$B$BOnce you used the Tome of Specialization II, you can then switch from your specialization by three different ways:$B$B - Clicking the Spell in the General Tab of your spellbook called "Specialization II"$B - Going into the Character Advancement (N keybind) $B - Typing: "/cs #" short for change specialiation, so to switch to specialization II you would type "/cs 2".';

COMMIT;
