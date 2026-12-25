-- Chief Ukorz Sandscalp (7267) and Ruuzlu (7797): the Ascension kit rows cast Cleave (384916, on Normal 15496) at a
-- random attacker, so they hit players behind them. In live combat logs from 2026-08-11 and 2026-08-14 all 23 casts were
-- at the creature's current target. The Ascension kit row now uses the current target (2), like the other bosses with
-- this Cleave.
--
-- smart_scripts is always rewritten as a full block (`.agents/docs/sql-guidelines.md`: every row of the
-- (entryorguid, source_type) pair, with the DELETE matching both columns). A partial UPDATE would have been silently
-- reverted the next time rev_20261004_90_dungeon_boss_smart_scripts.sql's block for these two creatures is replayed.

DELETE FROM `smart_scripts` WHERE `entryorguid` = 7267 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(7267, 0, 0, 1, 4, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 2, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - On Aggro - Say line 2'),
(7267, 0, 1, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 11, 7366, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - On Aggro - Cast Berserker Stance'),
(7267, 0, 2, 0, 0, 0, 100, 16, 3000, 8000, 7000, 11000, 0, 0, 11, 15496, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - In Combat - Cast Cleave'),
(7267, 0, 3, 4, 2, 0, 100, 1, 0, 30, 0, 0, 0, 0, 11, 8269, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - Between Health 0-30% - Cast Frenzy'),
(7267, 0, 4, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - Between Health 0-30% - Say Line 1'),
(7267, 0, 5, 0, 5, 0, 100, 0, 5000, 5000, 0, 0, 0, 0, 1, 3, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - On Kill - Say line 3'),
(7267, 0, 9000, 0, 0, 0, 100, 0, 4700, 5200, 5100, 5600, 0, 0, 11, 384916, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - Ascension kit - In Combat (first 4.7-5.2 s, then every 5.1-5.6 s) - Cast ''Cleave'''),
(7267, 0, 9001, 0, 0, 0, 100, 0, 8000, 12000, 12000, 16000, 0, 0, 11, 11837, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Chief Ukorz Sandscalp - Ascension kit - In Combat (first 8-12 s, then every 12-16 s) - Cast ''Wide Slash''');

DELETE FROM `smart_scripts` WHERE `entryorguid` = 7797 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(7797, 0, 0, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 0, 11, 7366, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Ruuzlu - On Aggro - Cast Berserker Stance'),
(7797, 0, 1, 0, 0, 0, 100, 16, 3000, 8000, 7000, 11000, 0, 0, 11, 15496, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Ruuzlu - In Combat - Cast Cleave'),
(7797, 0, 2, 0, 12, 0, 100, 16, 0, 20, 7000, 11000, 0, 0, 11, 38959, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Ruuzlu - Target Between Health 0-20% - Cast Execute'),
(7797, 0, 9000, 0, 0, 0, 100, 0, 4900, 5400, 5000, 5500, 0, 0, 11, 384916, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Ruuzlu - Ascension kit - In Combat (first 4.9-5.4 s, then every 5-5.5 s) - Cast ''Cleave'''),
(7797, 0, 9001, 0, 0, 0, 100, 0, 6000, 9000, 30000, 32000, 0, 0, 11, 7160, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0.0, 0.0, 0.0, 0.0, 'Ruuzlu - Ascension kit - In Combat (first 6-9 s, then every 30-32 s) - Cast ''Execute''');
