-- Entropic Embrace (race 59 Eredar): the passive 110520 procs the triggered aura 110521.
-- 253 spell_dbc already carries 110521 (rev_20261203_03), but the client v7 Spell.dbc has
-- no row for 110521 and nothing registers it with the client spell patch stream, so the
-- +5% damage/healing buff is active on the server while the player sees no buff at all.
-- Publishing the id through coa_client_spell_description makes BuildSpellPatchRows stream
-- the 110521 spell_dbc row at login (RequiresRegistration = false) with this text.
DELETE FROM `coa_client_spell_description` WHERE `ID` = 110521;
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`) VALUES
(110521, '造成的伤害和治疗提高 5%，持续 12 秒。', '造成的伤害和治疗提高 5%。');
