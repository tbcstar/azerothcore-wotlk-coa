-- CoA Custom Races: spell scripts of the exported racial spells that have no binding.
--
-- race_racials.cpp registers these SpellScripts, but no spell_script_names row exists for
-- them in base/db_world/spell_script_names.sql or in any earlier update, so ScriptMgr logs
-- "Script named 'spell_race_*' is not assigned in the database." at startup and the spells
-- run without their scripted effects.
--
-- The remaining exported racial scripts stay unbound on purpose: spell_race_scaled_bleed,
-- spell_race_tidal_mend, spell_race_pounce, spell_race_wing_buffet, spell_race_visage,
-- spell_race_visage_form and spell_race_chosen_identity have no spell of their own in
-- spell_dbc (they only exist as C++ helpers of another spell), so there is no id to bind.

START TRANSACTION;

-- racial spell scripts of the exported spells (race_racials.cpp)
DELETE FROM `spell_script_names`
WHERE (`spell_id`, `ScriptName`) IN (
 (110500, 'spell_race_scaled_damage'),
 (110504, 'spell_race_cantrips'),
 (110524, 'spell_race_spatial_rift'),
 (110540, 'spell_race_lights_judgment'),
 (110547, 'spell_race_forge_of_light'),
 (110560, 'spell_race_regeneratin'),
 (110563, 'spell_race_embrace_of_the_loa'),
 (110580, 'spell_race_fireblood'),
 (110584, 'spell_race_mole_machine'),
 (110690, 'spell_race_two_forms'),
 (14000571, 'spell_race_rocket_jump'));

INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
 (110500, 'spell_race_scaled_damage'),
 (110504, 'spell_race_cantrips'),
 (110524, 'spell_race_spatial_rift'),
 (110540, 'spell_race_lights_judgment'),
 (110547, 'spell_race_forge_of_light'),
 (110560, 'spell_race_regeneratin'),
 (110563, 'spell_race_embrace_of_the_loa'),
 (110580, 'spell_race_fireblood'),
 (110584, 'spell_race_mole_machine'),
 (110690, 'spell_race_two_forms'),
 (14000571, 'spell_race_rocket_jump');

COMMIT;
