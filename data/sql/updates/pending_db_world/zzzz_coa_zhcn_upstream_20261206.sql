-- Chinese text for the 2026-12-06 upstream merge (28 commits, 63a99409d4..6e65d3be31): the Guardian shield
-- tooltips, the Witch Hunter Shadowstorm / Desecrate descriptions, Edrim Skysong's stage-0 gossip, the
-- Kaldros Naga Witch, the Soggoth void rifts and the Sun Cleric bundle rename. Upstream wrote all of it in
-- English, so every statement keeps the English source in its guard: a rerun does nothing, and a later
-- upstream rewording leaves the row alone instead of overwriting Chinese with a stale translation.
-- Counts: coa_client_spell_description 30 rows in 9 statements, npc_text 1 row, creature_template 1 row,
-- gameobject_template 2 rows, item_template 1 conditional row (a database that still names the sword in the
-- bundle description).
START TRANSACTION;

-- ---------------------------------------------------------------------------
-- 1. Guardian client tooltips (rev_20261204_00_guardian_client_text_alignment,
--    rev_20261204_43_guardian_little_drummer_text): the shield abilities and
--    the two passive auras were realigned with their server values, so the
--    English text is new. Tokens and color codes are kept verbatim.
-- ---------------------------------------------------------------------------
UPDATE `coa_client_spell_description` SET `Description` = '使 |cFFFFFFFF冲撞|r 的冷却时间缩短 $/1000;s1 秒，并使其暴击几率提高 $s2%。'
    WHERE `ID` = 504383 AND `Description` = 'Reduces the cooldown of |cFFFFFFFFRam|r by $/1000;s1 sec and increases its critical strike chance by $s2%.';
UPDATE `coa_client_spell_description` SET `Description` = '施放 |cFFFFFFFF冲撞|r 后，你的下 3 次近战攻击将额外造成 ${$520651s1+$AP*0.1} 点魔法伤害，持续 $520651d。'
    WHERE `ID` = 520650 AND `Description` = 'Casting |cFFFFFFFFRam|r now causes your next 3 melee attacks to deal an additional ${$520651s1+$AP*0.1} Magic damage for $520651d.';
UPDATE `coa_client_spell_description` SET `Description` = '用盾牌冲撞一名敌人，造成 ${$m1+0+$AP*0.42} 点物理伤害，伤害随你的格挡值提高，并使目标的护甲降低 ${$807184m1}%，持续 $807184d，最多叠加 $807184u 次。'
    WHERE `ID` IN (573204, 573205, 573206, 573207, 573208, 573209, 573210, 573211, 802284) AND `Description` = 'Ram an enemy with your shield, dealing ${$m1+0+$AP*0.42} Physical damage, scaling with your block value, and reduces the target''s Armor by ${$807184m1}% for $807184d, stacking up to $807184u times.';
UPDATE `coa_client_spell_description` SET `Description` = '用盾牌猛击一名敌人，造成 ${$m1+0+$AP*0.4} 点物理伤害。'
    WHERE `ID` IN (573286, 573292, 800311, 802439, 802440, 802441, 802442, 802443) AND `Description` = 'Slam an enemy with your shield, dealing ${$m1+0+$AP*0.4} Physical damage.';
UPDATE `coa_client_spell_description` SET `Description` = '每 $T1 秒你散发一次 |cffffffff战争之音|r，对 $572612a1 码内的所有敌人造成 ${$572612m1+$572612ppl1+$AP*0.127449} 点魔法伤害。持续 $d。\r\n\r\n效果结束时，眩晕 $572329a1 码内的所有敌人，持续 $572329d。\r\n\r\n@ext:不会与 |cffffffff投身战斗|r 共同生效。:ext@'
    WHERE `ID` = 803956 AND `Description` = 'Every $T1 sec you emanate |cffffffffSounds of War|r, dealing ${$572612m1+$572612ppl1+$AP*0.127449} Magic damage to all enemies within $572612a1 yds. Lasts $d.\r\n\r\nUpon expiration, stun all enemies within $572329a1 yds for $572329d.\r\n\r\n@ext:Does not work with |cffffffffInto The Fray|r.:ext@';
UPDATE `coa_client_spell_description` SET `Description` = '散发一道光环，持续 $d，使小队和团队成员的护甲值提高 $s1。\r\n\r\n不与类似效果叠加。'
    WHERE `ID` = 807460 AND `Description` = 'Emanate an aura for $d that increases the Armor of party and raid members by $s1.\r\n\r\nDoes not stack with similar effects.';
UPDATE `coa_client_spell_description` SET `Description` = '你 $a1 码范围内的盟友现在获得 $s1% 几率抵抗疾病。'
    WHERE `ID` = 706636 AND `Description` = 'Allies within $a1 yds of you now gain $s1% chance to resist diseases.';

-- ---------------------------------------------------------------------------
-- 2. Witch Hunter descriptions (rev_20261205_01 and rev_20261205_03): the
--    Shadowstorm / Desecrate rebalance rewrote the Pommel Smash description,
--    the Shadowstorm damage figure and the strike descriptions; the Night King
--    file then lowered the same Shadowstorm figure a second time, so the guard
--    here is its final wording.
-- ---------------------------------------------------------------------------
UPDATE `coa_client_spell_description` SET `Description` = '|Cffffffff剑柄猛击|r 造成的伤害现在有 $h% 的几率触发一次 |cffffffff暗影风暴|r。\r\n\r\n施放 |cffffffff亵渎|r 会触发 |cffffffff暗影风暴|r（冷却 3 秒）。@s:520278:0@'
    WHERE `ID` = 520277 AND `Description` = 'Damage dealt by |CffffffffPommel Smash|r now has a $h% chance to trigger a |cffffffffShadowstorm|r.\r\n\r\nCasting |cffffffffDesecrate|r triggers |cffffffffShadowstorm|r (3 sec cooldown).@s:520278:0@';
UPDATE `coa_client_spell_description` SET `Description` = '对 $a1 码内的敌人造成 ${$m1*$<scalingbp>*0.8+$SP*0.24+$AP*0.08} 点暗影伤害，并为你恢复所造成伤害的 25%。'
    WHERE `ID` = 520278 AND `Description` = 'Deals ${$m1*$<scalingbp>*0.8+$SP*0.24+$AP*0.08} Shadow damage to enemies within $a1 yds and heals you for 25% of the damage dealt.';
UPDATE `coa_client_spell_description` SET `Description` = '对 $a1 码内的敌人造成 ${$m1*$<scalingbp>+$SP*0.3+$AP*.1} 点暗影伤害，并为你恢复所造成伤害的 25%。'
    WHERE `ID` = 520278 AND `Description` = 'Deals ${$m1*$<scalingbp>+$SP*0.3+$AP*.1} Shadow damage to enemies within $a1 yds and heals you for 25% of the damage dealt.';
UPDATE `coa_client_spell_description` SET `Description` = '打击一名敌人，造成 $s2% 武器伤害外加 ${$m1+0} 点伤害，伤害随你的招架等级提高，并为你恢复所造成伤害的 70%。'
    WHERE `ID` IN (802280, 680612, 680613, 680614, 680615) AND `Description` = 'Strike an enemy, dealing $s2% Weapon Damage plus ${$m1+0}, scaling with your parry rating, and healing you for 70% of the damage dealt.';
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff夜刃|r 现在会消耗 |cffffffff暗影烙印|r，使造成的伤害提高 30%。'
    WHERE `ID` = 707067 AND `Description` = '|cffffffffNoctis Blade|r now consumes |cffffffffShadow Brand|r to deal 30% increased damage.';

-- ---------------------------------------------------------------------------
-- 3. Edrim Skysong at release stage 0 (rev_20261205_30): the keeper of the
--    Mythic Keystones turns the player away until the keystones wake up.
-- ---------------------------------------------------------------------------
UPDATE `npc_text` SET `text0_0` = '你好，$n。我是埃德里姆·天歌，神话钥石的看守者。$B$B钥石仍在沉睡，它们开启的试炼还没有为你准备好。我暂时没有你要找的东西：没有钥石，没有升级，也没有神话商品。$B$B等钥石苏醒后再来找我，我很乐意与你交易。'
    WHERE `ID` = 9416001 AND `text0_0` = 'Greetings, $n. I am Edrim Skysong, keeper of the Mythic Keystones.$B$BThe keystones are still asleep, and the trials they open are not ready for you yet. I do not have what you seek yet: no keystones, no upgrades and no Mythic wares.$B$BReturn to me once the keystones awaken, and I will gladly trade with you.';

-- ---------------------------------------------------------------------------
-- 4. World boss adds (rev_20261205_02, rev_20261206_00): the Naga Witches that
--    stand around Kaldros Depthbreaker, and the void rifts Soggoth opens.
-- ---------------------------------------------------------------------------
UPDATE `creature_template` SET `name` = '纳迦女巫'
    WHERE `entry` = 978084 AND `name` = 'Naga Witch';
UPDATE `gameobject_template` SET `name` = '虚空裂隙'
    WHERE `entry` = 978100 AND `name` = 'Void Rift';
UPDATE `gameobject_template` SET `name` = '小型虚空裂隙'
    WHERE `entry` = 978101 AND `name` = 'Small Void Rift';

-- ---------------------------------------------------------------------------
-- 5. Sun Cleric bundle (rev_20261205_01): the bundle description lists the
--    sword by name, and this database carries the Chinese list. The upstream
--    REPLACE already handles an English description, so this row only moves the
--    Chinese name and leaves an English list to that statement.
-- ---------------------------------------------------------------------------
UPDATE `item_template` SET `description` = REPLACE(`description`, '- 星界权威', '- 无私持有者之刃')
    WHERE `entry` = 2615025 AND `description` LIKE '%星界权威%';

COMMIT;
