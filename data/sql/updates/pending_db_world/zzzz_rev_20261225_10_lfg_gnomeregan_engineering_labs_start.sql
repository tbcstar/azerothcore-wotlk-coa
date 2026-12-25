-- Gnomeregan - Engineering Labs (Crowd Pummeler 9-60, Normal only): a Dungeon Finder group starts in the labs instead
-- of at the front door (#16629). The point is the reporter's, approved by the maintainer on 2026-12-25.
--
-- The row itself is owned by rev_20261129_10_lfg_start_points_same_map.sql, which DELETE + INSERTs dungeonId 1037
-- together with the other same-map difficulty tiers. This file only moves the start point, so the zhCN label that
-- file records stays in place instead of being reverted by a second owner of the row.

UPDATE `lfg_dungeon_template`
   SET `position_x` = -664.274, `position_y` = 385.02136, `position_z` = -273.06302, `orientation` = 2.28182
 WHERE `dungeonId` = 1037;
