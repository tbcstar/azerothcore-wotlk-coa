-- Chinese text for the 2026-11-30 upstream merge: the Cultist Twilight Shieldtoss tooltip
-- (coa_client_spell_description 704889) and the Felsworn "Fel Rift: Stonard" gameobject name.
-- The tooltip keeps every ${...}, $s1, $850002d and |cffXXXXXXXX|r token of the English record
-- verbatim; only the wording is Chinese, so the client still resolves the values from its own
-- Spell.dbc. The gameobject row keeps the English name as a guard (idempotent).
START TRANSACTION;

DELETE FROM `coa_client_spell_description` WHERE `ID` = 704889;
INSERT INTO `coa_client_spell_description` (`ID`, `Description`, `ToolTip`) VALUES
(704889,
'|cFFFFFFFF暮光掷盾|r 造成的第一段伤害现在会为你提供护盾，护盾量为该伤害的 $s1%，持续 $850002d。',
'|cFFFFFFFF暮光掷盾|r 造成的伤害现在会为你提供护盾，护盾量为该伤害的 ${$w1}%，持续 $850002d。');

UPDATE `gameobject_template` SET `name` = '邪能裂隙：斯通纳德'
    WHERE `entry` = 9000150 AND `name` = 'Fel Rift: Stonard';

COMMIT;
