-- Hanhua overlay for the English text upstream 609b3416 (fishing events, PR #15650) writes into acore_world.
-- The merge adds no player-visible row: its 13 pending files write only numeric columns of creature_template,
-- creature_template_resistance, creature_display_preset, coa_dungeon_health, smart_scripts, conditions,
-- gameobject_loot_template, spell_script_names and coa_fishing_event. The one English string it does publish is
-- the GM help of `.fishingevent force`; rev_1796238088498566200_coa_fishing_event_rewards.sql replaces the text
-- from rev_1796147286578680800_coa_fishing_event.sql, so the guarded value below is the final one.
--
-- command has no locale columns, so a guarded UPDATE on the English value is the whole overlay; on an already
-- translated row the guard fails and the statement is a no-op.
--
-- The player-visible lines of the event ("You earned {} {}.", "That fish does not live in these waters.",
-- "You hooked a giant fish: {}!", "{} was pulled from the water!", "A {} appears nearby!") are C++ literals in
-- src/server/coa/CoAFishingEvents.cpp and cannot be localised from SQL.

START TRANSACTION;

UPDATE `command` SET `help` = '用法：.fishingevent force giant|hostile|pool #编号 [#持续秒数] [#代币] [#符文]\n为你的下一次开放水域渔获设置一次钓鱼事件。敌对与鱼群事件需要 #持续秒数。#代币 与 #符文 用于设置奖励；两者都设置时随机发放其中一种。'
WHERE `name` = 'fishingevent force'
    AND `help` = 'Syntax: .fishingevent force giant|hostile|pool #entry [#durationSeconds] [#tokens] [#runes]\nArms a fishing event for your next open-water catch. Hostile and pool events need #durationSeconds. #tokens and #runes set the reward; when both are set, one of them is paid at random.';

COMMIT;
