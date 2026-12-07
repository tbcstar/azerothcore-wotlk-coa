-- Chinese text for the 2026-12-07 upstream merge (13 commits, 8c9f01a522): the Tinker client tooltips that the
-- merge wrote in English (Air Strike, the summon damage passive, the five Shield Beacon ranks) and the Mechsuit
-- aura description. Every statement keeps the English source in its guard: a rerun does nothing, and a later
-- upstream rewording leaves the row alone instead of overwriting Chinese with a stale translation. Rows that
-- the older bulk file data/sql/updates/pending_db_world/zz_coa_spell_descriptions.sql already fills in Chinese
-- keep that text on a fresh install, because its statements apply before this file and no longer match the
-- English guard.
-- Counts: coa_client_spell_description 8 rows in 8 statements (Air Strike 1, summon damage passive 1,
-- Shield Beacon ranks 5, Mechsuit aura 1).
START TRANSACTION;

-- ---------------------------------------------------------------------------
-- 1. Tinker Air Strike (rev_20261206_20_tinker_client_texts): the damage now
--    scales through $806763 instead of a hardcoded number.
-- ---------------------------------------------------------------------------
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff空袭|r现在会创造一个|cFFFFFFFF坠毁点|r，造成 ${$806763m1+$806763ppl1+$spn*0.11+$AP*.1} 点火焰伤害，每 $806763t1 秒一次，持续 $806763d。'
    WHERE `ID` = 806762 AND `Description` = '|cffffffffAir Strike|r now creates a |cFFFFFFFFCrash Site|r, dealing ${$806763m1+$806763ppl1+$spn*0.11+$AP*.1} Fire damage every $806763t1 sec for $806763d.';

-- ---------------------------------------------------------------------------
-- 2. Tinker summon damage passive (rev_20261206_20_tinker_client_texts).
-- ---------------------------------------------------------------------------
UPDATE `coa_client_spell_description` SET `Description` = '你的召唤物造成的伤害现在有 $h% 的几率使你的攻击强度和法术强度提高 ${$503549m1+$503549ppl1} 点，持续 $503549d，可叠加 $503549u 次。'
    WHERE `ID` = 503534 AND `Description` = 'Damage dealt by your summons now has a $h% chance to increase your attack power and spell power by ${$503549m1+$503549ppl1} for $503549d, stacking $503549u times.';

-- ---------------------------------------------------------------------------
-- 3. Engineer Shield Beacon ranks 1-5 (rev_20261206_20_tinker_client_texts):
--    each rank differs only in the armor aura it multiplies, so every row keeps
--    its own armor aura reference.
-- ---------------------------------------------------------------------------
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff3 层充能，15 秒充能时间|r\r\n投下一个持续 $d 的护盾信标，在 $706829a 码范围内展开力场，使附近盟友的护甲值提高 ${$803804m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为 $706829a 码内的盟友施加护盾，吸收 ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} 点伤害，数值随该盟友的耐力提升。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'
    WHERE `ID` = 803799 AND `Description` = '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803804m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@';
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff3 层充能，15 秒充能时间|r\r\n投下一个持续 $d 的护盾信标，在 $706829a 码范围内展开力场，使附近盟友的护甲值提高 ${$803805m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为 $706829a 码内的盟友施加护盾，吸收 ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} 点伤害，数值随该盟友的耐力提升。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'
    WHERE `ID` = 803800 AND `Description` = '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803805m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@';
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff3 层充能，15 秒充能时间|r\r\n投下一个持续 $d 的护盾信标，在 $706829a 码范围内展开力场，使附近盟友的护甲值提高 ${$803806m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为 $706829a 码内的盟友施加护盾，吸收 ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} 点伤害，数值随该盟友的耐力提升。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'
    WHERE `ID` = 803801 AND `Description` = '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803806m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@';
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff3 层充能，15 秒充能时间|r\r\n投下一个持续 $d 的护盾信标，在 $706829a 码范围内展开力场，使附近盟友的护甲值提高 ${$803807m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为 $706829a 码内的盟友施加护盾，吸收 ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} 点伤害，数值随该盟友的耐力提升。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'
    WHERE `ID` = 803802 AND `Description` = '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803807m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@';
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff3 层充能，15 秒充能时间|r\r\n投下一个持续 $d 的护盾信标，在 $706829a 码范围内展开力场，使附近盟友的护甲值提高 ${$803808m1}。$?s524834[\r\n\r\n|cffffffff过载|r：为 $706829a 码内的盟友施加护盾，吸收 ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} 点伤害，数值随该盟友的耐力提升。][]\r\n\r\n@ext:与其他|cffffffff信标|r共享冷却时间:ext@'
    WHERE `ID` = 803803 AND `Description` = '|cffffffff3 Charges, 15 sec recharge|r\r\nThrow down a shield beacon for $d which projects a force field in a $706829a yd radius, increasing the Armor of nearby allies by ${$803808m1}.$?s524834[\r\n\r\n|cffffffffOvercharge|r: Applies a shield to allies within $706829a yds, absorbing ${$560709m1*$<scalingbp>+$STA*1+$bh*1.5} damage, scaling with the ally''s Stamina.][]\r\n\r\n@ext:Shares a cooldown with other |cffffffffBeacons|r:ext@';

-- ---------------------------------------------------------------------------
-- 4. Tinker Mechsuit aura (rev_20261207_01_tinker_mechsuit_aura_client_text):
--    the drain reads as 5 Scrap every second; the remaining text was already
--    the stock English tooltip, tokens kept verbatim.
-- ---------------------------------------------------------------------------
UPDATE `coa_client_spell_description` SET `Description` = '启动你的|cFFFFFFFF机甲|r，每秒消耗 5 点|cffc7c7c7废料|r，使造成的所有伤害提高 $801385s3%，护甲值提高 ${$801385m1+$801385ppl1}，移动速度提高 $803329s1%$?s681001[，并使受到的所有伤害降低 $801385s2%][]。\r\n\r\n若在激活期间耗尽|cffc7c7c7废料|r，你将被弹出|cffffffff机甲|r。\r\n\r\n激活期间，你的|cffffffff废料射击|r会变为|cffffffff加特林机枪|r。@ext:@s:500213:0@:ext@'
    WHERE `ID` = 803451 AND `Description` = 'Activate your |cFFFFFFFFMechsuit|r, draining 5 |cffc7c7c7Scrap|r every sec, increasing all damage dealt by $801385s3%, your armor by ${$801385m1+$801385ppl1}, and your movement speed by $803329s1%$?s681001[, reducing all damage taken by $801385s2%][].\r\n\r\nIf you run out of |cffc7c7c7Scrap|r while active, you are ejected from the |cffffffffMechsuit|r.\r\n\r\nWhile active, your |cffffffffScrap Shot|r is transformed into |cffffffffGatling Gun|r.@ext:@s:500213:0@:ext@';

COMMIT;
