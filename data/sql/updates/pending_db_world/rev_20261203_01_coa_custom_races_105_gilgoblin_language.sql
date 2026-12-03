-- Gilgoblin (Unshackled, race 105) language skill line.
--
-- The CoA client keeps every ported race on a vanilla race id in `playercreateinfo_skills`
-- through the mask `1 << ((race - 1) & 31)` (ObjectMgr.cpp:4737 and DBCStores.cpp:1016 both mask
-- the race id that way). For race 105 that bit is 8, i.e. raceMask 256 - the same bit vanilla
-- Goblin (race 9) would use, and race 9 is not playable in this client.
--
-- 105 is a Horde race, so the language is Orcish (109). The language skills have
-- RaceMask/ClassMask 0xFFFFFFFF in SkillRaceClassInfo.dbc (patch-T.MPQ), so the client accepts the
-- pair for any class. The rank column is unused for SKILL_RANGE_LANGUAGE
-- (Player::LearnDefaultSkill -> SetSkill(skillId, 0, 300, 300), Player.cpp:12903).
--
-- Apply order: this file, then restart worldserver. Existing characters keep their skills, so the
-- row only reaches characters created after the restart.

START TRANSACTION;

DELETE FROM `playercreateinfo_skills` WHERE `raceMask` = 256 AND `classMask` = 0 AND `skill` = 109;
INSERT INTO `playercreateinfo_skills` (`raceMask`, `classMask`, `skill`, `rank`, `comment`) VALUES
    (256, 0, 109, 0, 'Language: Orcish (CoA race 105)');

COMMIT;
