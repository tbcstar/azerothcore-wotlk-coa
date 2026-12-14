-- Hanhua overlay for the one English player-visible text that merge 0d00223396 (today's 'Merge remote-tracking
-- branch upstream/main', 48 new pending_db_world files) refers to.
--
-- Scope check: the 48 files touch 53 entity ids (gameobject, creature, item, quest, spell). 51 of them already
-- carry Chinese names in the database (e.g. gameobject 1345086 = 负载之戒, gameobject 994300 = 高风险战利品,
-- quest 654 = 塔纳利斯的样本); creature 161714 is a credit dummy ([KC] name, never shown) and 2386401 is a
-- timed action list, not an entity. The only English player text left is the High-Risk aura tooltip of spell
-- 1004019: rev_20261213_20_high_risk_spoils_high_risk_only.sql conditions the gameobject 994300 event on aura
-- 1004019, and that aura's coa_client_spell_description row (last written in English by
-- rev_20261208_03_coa_ruleset_scaling_tooltips.sql) is what players read in game.
--
-- coa_client_spell_description has no locale columns, so a guarded UPDATE on the English values is the whole
-- overlay; on an already translated row the guard fails and the statement is a no-op. The $s1% placeholder is
-- kept verbatim, as are the \r\n line breaks.

START TRANSACTION;

UPDATE `coa_client_spell_description`
SET `Description` = '高风险模式已启用。在开放世界中击杀生物或玩家所获得的经验值提高 $s1%。\r\n\r\n使你可以从开放世界中拾取新的制造材料与血铸装备，并与隐藏宝箱和野兽巢穴互动。\r\n\r\n在高风险模式下无法使用飞行坐骑。',
    `ToolTip` = '高风险模式已启用。在开放世界中击杀生物或玩家所获得的经验值提高 $s1%。\r\n\r\n使你可以从开放世界中拾取新的制造材料与血铸装备，并与隐藏宝箱和野兽巢穴互动。\r\n\r\n在高风险模式下无法使用飞行坐骑。'
WHERE `ID` = 1004019
    AND `Description` = 'High-Risk mode is enabled. Experience for killing Creatures or Players in the Open World increased by $s1%.\r\n\r\nAllows you to loot new materials and Bloodforged equipment from the open world, and allows you to interact with Hidden Caches and Beast Nests.\r\n\r\nYou cannot use flying mounts in High-Risk.'
    AND `ToolTip` = 'High-Risk mode is enabled. Experience for killing Creatures or Players in the Open World increased by $s1%.\r\n\r\nAllows you to loot new materials and Bloodforged equipment from the open world, and allows you to interact with Hidden Caches and Beast Nests.\r\n\r\nYou cannot use flying mounts in High-Risk.';

COMMIT;
