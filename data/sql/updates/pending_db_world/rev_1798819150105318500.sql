-- The idle spirit must stay invisible until the escort morphs it
UPDATE `creature_template_model` SET `Probability` = 0 WHERE `CreatureID` = 22916 AND `Idx` = 0;

DELETE FROM `creature_text` WHERE `CreatureID` = 22916 AND `GroupID` BETWEEN 1 AND 5;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(22916, 1, 0, '一个阴暗而险恶的幽魂正在侵袭翡翠梦境。它的力量正迅速向我们的世界中蔓延，$n。我们必须对抗它，这也是我不能亲自陪伴你们作战的原因。', 12, 0, 100, 1, 0, 0, 20559, 0, 'Clintar Dreamwalker\'s Spirit - SAY_START'),
(22916, 2, 0, '翡翠梦境永远都不会属于你！', 12, 0, 100, 0, 0, 0, 20568, 0, 'Clintar Dreamwalker\'s Spirit - SAY_AGGRO'),
(22916, 2, 1, '滚出这里！', 12, 0, 100, 0, 0, 0, 20567, 0, 'Clintar Dreamwalker\'s Spirit - SAY_AGGRO'),
(22916, 3, 0, '这是第一件圣物，不过还有两个。跟着我，$n。', 12, 0, 100, 0, 0, 0, 20563, 0, 'Clintar Dreamwalker\'s Spirit - SAY_RELIC_1'),
(22916, 4, 0, '我已经拿到了第二件圣物。休息一会，然后我们继续去最后一个净化之匣那里。', 12, 0, 100, 0, 0, 0, 20564, 0, 'Clintar Dreamwalker\'s Spirit - SAY_RELIC_2'),
(22916, 5, 0, '我们已经得到了全部三件圣物，不过我的能量正在迅速消失。我们必须立刻回到梦境卫士鲁罗萨那里去！他会告诉你接下来该怎么做。', 12, 0, 100, 0, 0, 0, 20596, 0, 'Clintar Dreamwalker\'s Spirit - SAY_RELIC_3');

DELETE FROM `spell_script_names` WHERE `spell_id` = 39601 AND `ScriptName` = 'spell_grasp_of_the_emerald_dream';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(39601, 'spell_grasp_of_the_emerald_dream');

-- Clintar Dreamwalker: the spawned spirit is started by Grasp of the Emerald Dream, so no spirit is summoned on quest accept
DELETE FROM `smart_scripts` WHERE `entryorguid` = 22834 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(22834, 0, 0, 0, 20, 0, 100, 512, 10964, 0, 0, 0, 0, 0, 80, 2283400, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Clintar Dreamwalker - On Quest \'Waking the Sleeper\' Finished - Run Script'),
(22834, 0, 1, 0, 19, 0, 100, 0, 10965, 0, 0, 0, 0, 0, 69, 3, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 7459.47, -3122.79, 439.485, 5.84588, 'Clintar Dreamwalker - On Quest \'No Mere Dream\' Taken - Move To Position'),
(22834, 0, 2, 3, 34, 0, 100, 512, 8, 3, 0, 0, 0, 0, 90, 3, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Clintar Dreamwalker - On Reached Point 3 - Set Flag Standstate Sleep'),
(22834, 0, 3, 0, 61, 0, 100, 512, 0, 0, 0, 0, 0, 0, 22, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Clintar Dreamwalker - On Reached Point 3 - Set Event Phase 0');
