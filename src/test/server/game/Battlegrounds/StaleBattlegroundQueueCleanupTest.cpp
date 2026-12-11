/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "BattlegroundMgr.h"
#include "DBCStructure.h"
#include "gtest/gtest.h"

namespace
{
    MapEntry MakeMapEntry(uint32 mapId, uint32 mapType)
    {
        MapEntry entry{};
        entry.MapID = mapId;
        entry.map_type = mapType;
        return entry;
    }
}

// Leaving towards a battleground instance is the invitation flow assigning the id, never stale.
TEST(StaleBattlegroundQueueCleanupTest, BattlegroundDestinationIsNeverCleaned)
{
    MapEntry const destination = MakeMapEntry(30, MAP_BATTLEGROUND);
    EXPECT_FALSE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(&destination, false, false, true));
    EXPECT_FALSE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(&destination, true, true, true));
}

// A world-map player without an assigned instance id is simply waiting in queue.
TEST(StaleBattlegroundQueueCleanupTest, QueueOnlyStateIsLeftAlone)
{
    MapEntry const destination = MakeMapEntry(0, MAP_COMMON);
    EXPECT_FALSE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(&destination, false, false, false));
}

// The reported bug: a world-map player still carries an assigned battleground id.
TEST(StaleBattlegroundQueueCleanupTest, WorldMapPlayerWithStaleBattlegroundIdIsCleaned)
{
    MapEntry const destination = MakeMapEntry(0, MAP_COMMON);
    EXPECT_TRUE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(&destination, false, false, true));
}

// Still linked to a live battleground map: the canonical exit path settles it, do not pre-clear.
TEST(StaleBattlegroundQueueCleanupTest, LiveBattlegroundMapExitIsLeftToCanonicalPath)
{
    MapEntry const destination = MakeMapEntry(0, MAP_COMMON);
    EXPECT_FALSE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(&destination, true, true, true));
}

// The instance was destroyed while the player was still linked to its map.
TEST(StaleBattlegroundQueueCleanupTest, BattlegroundMapWithoutLiveInstanceIsCleaned)
{
    MapEntry const destination = MakeMapEntry(1, MAP_COMMON);
    EXPECT_TRUE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(&destination, true, false, true));
}

TEST(StaleBattlegroundQueueCleanupTest, MissingDestinationEntryIsIgnored)
{
    EXPECT_FALSE(BattlegroundMgr::ShouldClearStaleBattlegroundStateOnTeleport(nullptr, false, false, true));
}
