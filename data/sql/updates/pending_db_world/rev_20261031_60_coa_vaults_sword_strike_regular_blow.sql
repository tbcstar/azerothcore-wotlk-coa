-- 审判宝库（地图 936）：审判官拷打者的"剑击"（256918）应与"凶猛打击"一样按普通攻击伤害结算。
-- 它在 Spell.dbc 里是固定 54-71，在英雄与史诗难度下从未参与缩放，所以 60 级坦克在飞升的史诗日志里
-- 只受到 17 点伤害，而普通攻击是 479。该脚本只在 936、937 两张地图生效。
DELETE FROM `spell_script_names` WHERE `spell_id` IN (975011, 256918) AND `ScriptName` IN ('spell_coa_custom_dungeon_fierce_blow', 'spell_coa_custom_dungeon_regular_blow');
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(975011, 'spell_coa_custom_dungeon_regular_blow'),
(256918, 'spell_coa_custom_dungeon_regular_blow');
