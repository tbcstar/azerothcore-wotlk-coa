-- Hanhua (zhCN): Winter Veil vanity vests and the Greench Heart Shrink tooltip pulled from upstream on 2026-12-17.
-- Why: the client is enUS, so item names and spell_dbc text are written to enUS + zhCN with the locale mask;
--      locale rows are rebuilt and base rows change only while they still hold the English value.
-- The loot tables, item_dbc and the bazaar cache keep their English labels: they are internal, not player text.

START TRANSACTION;

UPDATE `item_template` SET `name` = '红色圣诞祭袍' WHERE `entry` = 9426003 AND `name` = 'Red Christmas Vestments';
DELETE FROM `item_template_locale` WHERE `ID` = 9426003 AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Description`, `Name`) SELECT `entry`, 'zhCN', `description`, '红色圣诞祭袍' FROM `item_template` WHERE `entry` = 9426003 AND `name` = '红色圣诞祭袍';
UPDATE `item_template` SET `name` = '绿色圣诞祭袍' WHERE `entry` = 9426004 AND `name` = 'Green Christmas Vestments';
DELETE FROM `item_template_locale` WHERE `ID` = 9426004 AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Description`, `Name`) SELECT `entry`, 'zhCN', `description`, '绿色圣诞祭袍' FROM `item_template` WHERE `entry` = 9426004 AND `name` = '绿色圣诞祭袍';

-- Heart Shrink: upstream added a third effect (Physical damage every $t3 sec), so the retained Chinese
-- text is rewritten for both the current English value and the Chinese value written by the 12-16 pull.
UPDATE `spell_dbc` SET `AuraDescription_Lang_enUS` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。', `AuraDescription_Lang_zhCN` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 9426002 AND `AuraDescription_Lang_enUS` = 'Size reduced and damage taken increased by $s2%.';
UPDATE `spell_dbc` SET `AuraDescription_Lang_enUS` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。', `AuraDescription_Lang_zhCN` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。', `AuraDescription_Lang_Mask` = `AuraDescription_Lang_Mask` | 16 WHERE `ID` = 9426002 AND `AuraDescription_Lang_enUS` = '体型缩小，受到的伤害提高 $s2%。';
UPDATE `coa_client_spell_description` SET `ToolTip` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。' WHERE `ID` = 9426002 AND `ToolTip` = 'Size reduced, damage taken increased by $s2% and taking $s3% of maximum health as Physical damage every $t3 sec.';
UPDATE `coa_client_spell_description` SET `ToolTip` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。' WHERE `ID` = 9426002 AND `ToolTip` = '体型缩小，受到的伤害提高 $s2%。';
UPDATE `coa_client_spell_description` SET `ToolTip` = '体型缩小，受到的伤害提高 $s2%，并且每 $t3 秒受到相当于最大生命值 $s3% 的物理伤害。' WHERE `ID` = 9426002 AND `ToolTip` = 'Size reduced and damage taken increased by $s2%.';

COMMIT;
