-- CoA custom races, All custom race V1.1: race creature models plus the Gilgoblin totem models.
--
-- creature_model_info binds the two creature display ids that each V1.1 race adds. Those DisplayIDs
-- must exist in CreatureDisplayInfo.dbc, CreatureModelData.dbc and CreatureDisplayInfoExtra.dbc on
-- both client and server (see .tmp-assets11/build/SERVER-DEPLOY.md).
-- player_totem_model gives race 105 (Gilgoblin) its four totem display ids.
--
-- Source: the 13 single-race packages; Worgen, Zandalari-Troll and Vulpera-Esteria carry no
-- creature_model_info rows.

START TRANSACTION;

-- creature_model_info: 20 row(s)
DELETE FROM `creature_model_info` WHERE `DisplayID` IN (15475, 15476, 977437, 977438, 977445, 977446, 977451, 977452, 977453, 977454, 977463, 977464, 977465, 977466, 977481, 977482, 977483, 977484, 990952, 990953);
INSERT INTO `creature_model_info` (`DisplayID`, `BoundingRadius`, `CombatReach`, `Gender`, `DisplayID_Other_Gender`, `VerifiedBuild`) VALUES
(15475, 0.383, 1.5, 1, 0, 0),
(15476, 0.383, 1.5, 0, 0, 0),
(977437, 0.306, 1.5, 0, 0, NULL),
(977438, 0.208, 1.5, 1, 0, NULL),
(977445, 0.383, 1.5, 0, 0, NULL),
(977446, 0.383, 1.5, 1, 0, NULL),
(977451, 0, 0, 0, 0, NULL),
(977452, 1, 1.5, 1, 0, NULL),
(977453, 0.389, 1.5, 0, 0, NULL),
(977454, 0.306, 1.5, 1, 0, NULL),
(977463, 0.347, 1.5, 0, 0, NULL),
(977464, 0, 0, 1, 0, NULL),
(977465, 0, 0, 0, 0, NULL),
(977466, 0, 0, 1, 0, NULL),
(977481, 0, 0, 0, 0, NULL),
(977482, 0, 0, 1, 0, NULL),
(977483, 0.9747, 4.05, 0, 0, NULL),
(977484, 0, 0, 1, 0, NULL),
(990952, 0, 0, 0, 990953, NULL),
(990953, 0, 0, 1, 990952, NULL);

-- player_totem_model: 4 row(s)
DELETE FROM `player_totem_model` WHERE `RaceID` IN (105);
INSERT INTO `player_totem_model` (`TotemID`, `RaceID`, `ModelID`) VALUES
(1, 105, 30758),
(2, 105, 30757),
(3, 105, 30759),
(4, 105, 30756);

COMMIT;
