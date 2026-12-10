-- Chronomancer (class 22) client text corrections approved by the owner (Q-ch-19 A, Q-ch-13 B, Q-ch-18 A and Q-ch-23 C,
-- 2026-12-09). Each text is the Spell.dbc string with only the words below changed; ToolTip NULL keeps the client's own.
-- Q-ch-19 T1 Decomposition 802597 (ADR 0021): one instance deals $s1 and the aura lasts 10 instances without haste.
-- Q-ch-19 T2 Flux Emitter 804435, Singularity Core 804438: the base duration is 5 sec (DurationIndex 28).
-- Q-ch-19 T3 Aeon of Protection 806292: the shield adds the level term of Protection 560374 (59 at level 60).
-- Q-ch-19 T4 Aeon of Renewal 806290 (ADR 0017): every Renewal tick heals $s1% of the Epoch heal.
-- Q-ch-19 T5 Null Orbs 572723 (ADR 0022): critical hits are multiplied by 1 + the spell critical chance, up to x2.
-- Q-ch-19 T6 Infinite Shield 520457, 520458: the heal carries the class factor of 887010 (both texts of 520458, plus
-- 520457 Description and ally-buff ToolTip per owner alignment 2026-12-09); the coefficient is 0.25.
-- Q-ch-19 T7 Rapid Acceleration 570149 (ADR 0034): the instant heal is 12% (15% x the class factor).
-- Q-ch-19 T9 Gravity Bomb 801281: the Dark Star sentence is removed (its $s2 is 0).
-- Q-ch-19 T10 Frayed 510237: the silence lasts $d (4 sec).
-- Q-ch-19 T11 Infinite Keeper 806312: the damage formula is well formed (+ $SP*0.12).
-- Q-ch-19 T12 Arc Collision 524853: the aura text names Arcane Damage, as its description.
-- Q-ch-19 T13 Crystal Cannon 560134: the aura text names 2 wand attacks, as Wand Mastery 806216.
-- Q-ch-19 T14 Hasten 801304, The Bieko Effect 707312: the cooldowns named are the ones talent 706099 names.
-- Q-ch-19 T15 Mass Babify 520855: the cast takes 1 sec, so it is no longer instant.
-- Q-ch-19 T16 Slipstream 707565-707567: the new location is within 20 yds (RangeIndex 3, text of 707555).
-- Q-ch-19 T18 Rippling Oblivion 560386: the damage radius is that of 560387 ($560387a, 20 yds).
-- Q-ch-13 B Wonders of Time 560541: only direct healing grants Endless Sands.
-- Q-ch-18 A Discovery 704197: the bonus hit shows $806201m1 (63 at level 60 with a wand equipped) and the effective
-- Spirit term ($SPI) the server reads, and names the weapon damage it carries, in its description and its buff tooltip.
-- Q-ch-23 C Timerend 801291, 501831-501835, 572578 (ADR 0041): the damage adds 0.19 x spell power per tick.
DELETE FROM `coa_client_spell_description` WHERE `ID` IN (501831, 501832, 501833, 501834, 501835, 510237, 520457, 520458, 520855, 524853, 560134, 560386, 560541, 570149, 572578, 572723, 704197, 707312, 707565, 707566, 707567, 801281, 801291, 801304, 802597, 804435, 804438, 806290, 806292, 806312);
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`) VALUES
(501831, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(501832, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(501833, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(501834, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(501835, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(510237, '停止敌人的时间线，打断其法术施放，持续 $d。\r\n\r\n成功打断敌人后，还会使其沉默 $d。', NULL),
(520457, '为一名盟友施加拥有 10 层充能的|cFFFFFFFF永恒护盾|r，持续 $d。每次其受到伤害时，会为其恢复 ${($520458m1+$520458ppl1+$SP*.25)*((100+$887010ppl3)/100)} 点生命值，并消耗 1 层充能。\r\n\r\n每 1 秒只能触发一次，且同一时间只能影响 1 个目标。', '你受到伤害时，将恢复 ${($520458m1+$520458ppl1+$SP*.25)*((100+$887010ppl3)/100)} 点生命值。'),
(520458, '你受到伤害时，将恢复 ${($m1+0+$SP*.25)*((100+$887010ppl3)/100)} 点生命值。', '你受到伤害时，将恢复 ${($m1+$ppl1+$SP*.25)*((100+$887010ppl3)/100)} 点生命值。'),
(520855, '将所有敌人变成婴儿，使其无法行动，持续 $d（对玩家为 8 秒），造成伤害会中断此效果。 \r\n\r\n被变成婴儿期间，敌人将快速恢复生命值。 \r\n\r\n效果受|cffffffff还童术|r相关加成影响。', NULL),
(524853, '|cffd480ff扭曲法术|r\r\n在敌人周围制造一场时间风暴，使其和最多 $i 个附近敌人在 $d 内反复受到 ${($d*1000/$T1)*($m1+0+$SP*0.12)} 点奥术伤害。 \r\n\r\n每消耗一个|cffffffff回响碎片|r，持续时间增加 $/1000;807711s1 秒。', '对 $a1 码内的敌人造成 ${$w1} 点奥术伤害。'),
(560134, '', '发射 2 次魔杖攻击'),
(560386, '|cFFFFFFFF时光涟漪|r对 $560387a 码范围内的敌人造成 ${$560387m1+$560387ppl1+$SP*0.385} 点周期性伤害，每 $560388t 秒一次。', NULL),
(560541, '使所有小队和团队成员的法术急速提高 $s1%。\n\n不与类似效果叠加。\r\n\r\n此外，所有直接治疗现在有 $h% 的几率使你获得|cffffffff无尽之沙|r。@s:806728:0@', NULL),
(570149, '使|cffffffff加速恢复|r的治疗加成效果提高 $s1%。\r\n\r\n你的|cffffffff加速恢复|r会立即治疗目标，恢复相当于周期性效果总量 12% 的生命值。', NULL),
(572578, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(572723, '|cffffffff多彩碎片|r和|cffffffff异常尖刺|r的暴击伤害提高，提高量等于你的法术暴击几率，最高不超过 100%。', '|cffffffff多彩碎片|r和|cffffffff异常尖刺|r的暴击伤害提高，提高量等于你的法术暴击几率，最高不超过 100%。'),
(704197, '达到 3 层时，你的下一次|cFFFFFFFF时光魔杖|r或|cFFFFFFFF工艺师的魔杖|r额外造成一次相当于武器伤害加上 ${$806201m1+$spa*0.212+$SPI*0.25+$RAP*0.1} 点的奥术伤害，伤害受精神加成。', '达到 3 层时，你的下一次|cFFFFFFFF时光魔杖|r或|cFFFFFFFF工艺师的魔杖|r额外造成一次相当于武器伤害加上 ${1+$floor($806201ppl1)+$spa*0.212+$SPI*0.25+$RAP*0.1} 点的奥术伤害，伤害受精神加成。'),
(707312, '当|cfffffff加速|r激活时，|cffffffff维度分歧|r、|cffffffff时光异常|r和|cffffffff时光专注|r的冷却时间每 2 秒减少 10%。', NULL),
(707565, '选定一个敌人并将其送入另一个维度，持续 $d，使其被放逐并免疫伤害。\r\n\r\n在持续时间结束前再次激活此技能，可在 20 码范围内为该敌人选择一个新的位置。', NULL),
(707566, '在目标身上的|cffffffff滑流|r持续时间结束前再次激活此技能，可在 20 码范围内为该敌人选择一个新的位置。', NULL),
(707567, '在目标身上的|cffffffff滑流|r持续时间结束前再次激活此技能，可在 20 码范围内为该敌人选择一个新的位置。', NULL),
(801281, '在目标身上放置一颗重力炸弹。$d 后，炸弹爆炸，对 $801254a1 码半径内的敌人造成 ${($801282m1+$801282ppl1+$SP*1.2+$RAP*0.3)} 点多彩伤害。\r\n\r\n在爆炸即将发生时，$801254a2 码范围内的所有敌人会被传送至初始目标所在位置。', NULL),
(801291, '撕裂时间之布，在 $d 内造成 ${($d*1000/$t1)*($m1+0+$SP*0.19)} 点多彩伤害。\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', NULL),
(801304, '加速一位盟友，使其移动速度和急速提高 $s1%$?s706107[，并使其在造成伤害时有 $803382h% 的几率额外造成一次相当于 $803382s1% 伤害的打击][]。持续 $d。$?s706099[\r\n\r\n激活时，|cffffffff维度分歧|r、|cffffffff时光异常|r和|cffffffff时光专注|r的冷却时间每 $712371t1 秒减少 $707312s1%。][]', NULL),
(802597, '$?s92120[|cffd480ff扭曲法术|r\r\n][]分解一名敌人，在 $d 内分 10 次造成 $s1 点多彩伤害（急速会提高次数）。该伤害起初较慢，接近满持续时间时会加速。$?s92120[ \r\n\r\n每消耗一个|cffffffff回响碎片|r，伤害提高 $804455s1%。][]\r\n\r\n@ext:急速不会缩短持续时间，但会增加总伤害次数。:ext@', '在 $d 内分 10 次造成 $s1 点伤害（急速会提高次数）。'),
(804435, '|cFFC49A6C连续体法术|r\r\n强化魔杖攻击，使其在 5 秒内影响最多 ${$m1-1} 个额外附近的敌人，每消耗一个|cffffffff回响碎片|r延长 $/1000;804455s2 秒。 \r\n\r\n受影响的攻击每击中一个额外敌人，造成的伤害降低。\r\n\r\n同一时间只能激活 1 个|cFFC49A6C连续体|r法术。', NULL),
(804438, '|cFFC49A6C连续体法术|r\r\n强化你的魔杖攻击，在 5 秒内额外造成 $804437s2% 远程武器伤害加上 ${$804437m1+$SP*0.25+$RAP*0.12} 点奥术伤害，每消耗一个|cffffffff回响碎片|r延长 $/1000;804455s2 秒。\r\n\r\n同一时间只能激活 1 个|cFFC49A6C连续体|r法术。', NULL),
(806290, '使|cffffffff纪元|r的治疗效果降低 $s2%，暴击几率提高 $s3%，并且|cffffffff纪元|r现在会在 $560355d 内每秒额外恢复相当于治疗量 $s1% 的生命值。\r\n\r\n@ext:与其他|cffffffff纪元|r技能共享冷却时间。此技能造成的治疗无法暴击。:ext@', '使|cffffffff纪元|r的治疗效果降低 ${$w2}%，暴击几率提高 ${$w3}%，并使纪元在 $560355d 内每秒额外恢复相当于治疗量 $s1% 的生命值。'),
(806292, '使|cffffffff纪元|r的施法时间提高 $s2%，治疗效果提高 $s3%，并且|cffffffff纪元|r现在会施加一个伤害吸收护盾，护盾值相当于治疗量的 $s1% 加上 ${$560374ppl1}，持续 $560374d。\r\n\r\n@ext:与其他|cffffffff纪元|r技能共享冷却时间。:ext@', '使|cffffffff纪元|r的施法时间提高 ${$w2}%，治疗效果提高 ${$w3}%，并使其施加一个伤害吸收护盾，护盾值相当于治疗量的 ${$w1}% 加上 ${$560374ppl1}，持续 $560374d。'),
(806312, '对受到你的|cffffffff瓦解|r影响的敌人使用|cffffffff时光撕裂|r，现在会使敌人爆发出一阵沙尘漩涡，每 $806313t1 秒对 $806313a1 码范围内的最多 $806313i 个敌人造成 ${$806313m1+$806313ppl1+$SP*0.12} 点多彩伤害，持续 $806313d。', NULL);
