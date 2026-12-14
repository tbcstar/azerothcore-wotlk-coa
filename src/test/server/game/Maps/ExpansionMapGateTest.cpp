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

#include "DBCStructure.h"
#include "SharedDefines.h"
#include "gtest/gtest.h"

namespace
{
    MapEntry MakeMapEntry(uint32 mapId, uint32 mapType, uint32 expansion)
    {
        MapEntry entry{};
        entry.MapID = mapId;
        entry.map_type = mapType;
        entry.expansionID = expansion;
        return entry;
    }
}

// Expansion instances keep the original protection: 574 Utgarde Keep is WotLK content.
TEST(ExpansionMapGateTest, WotlkInstanceIsBlockedForNarrowerClient)
{
    MapEntry const utgardeKeep = MakeMapEntry(574, MAP_INSTANCE, EXPANSION_WRATH_OF_THE_LICH_KING);
    EXPECT_TRUE(utgardeKeep.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_TRUE(utgardeKeep.RequiresExpansionBeyond(EXPANSION_THE_BURNING_CRUSADE));
    EXPECT_FALSE(utgardeKeep.RequiresExpansionBeyond(EXPANSION_WRATH_OF_THE_LICH_KING));
}

TEST(ExpansionMapGateTest, TbcInstanceIsBlockedForVanillaClient)
{
    MapEntry const hellfireRamparts = MakeMapEntry(543, MAP_INSTANCE, EXPANSION_THE_BURNING_CRUSADE);
    EXPECT_TRUE(hellfireRamparts.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(hellfireRamparts.RequiresExpansionBeyond(EXPANSION_THE_BURNING_CRUSADE));
}

// The expansion continents are the other half of the gate: a narrower client cannot render them.
TEST(ExpansionMapGateTest, ExpansionContinentsAreBlockedForNarrowerClient)
{
    MapEntry const outland = MakeMapEntry(530, MAP_COMMON, EXPANSION_THE_BURNING_CRUSADE);
    MapEntry const northrend = MakeMapEntry(571, MAP_COMMON, EXPANSION_WRATH_OF_THE_LICH_KING);
    EXPECT_TRUE(outland.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(outland.RequiresExpansionBeyond(EXPANSION_THE_BURNING_CRUSADE));
    EXPECT_TRUE(northrend.RequiresExpansionBeyond(EXPANSION_THE_BURNING_CRUSADE));
    EXPECT_FALSE(northrend.RequiresExpansionBeyond(EXPANSION_WRATH_OF_THE_LICH_KING));
}

TEST(ExpansionMapGateTest, VanillaContinentsAreNeverGated)
{
    MapEntry const kalimdor = MakeMapEntry(1, MAP_COMMON, EXPANSION_CLASSIC);
    MapEntry const easternKingdoms = MakeMapEntry(0, MAP_COMMON, EXPANSION_CLASSIC);
    EXPECT_FALSE(kalimdor.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(easternKingdoms.RequiresExpansionBeyond(EXPANSION_CLASSIC));
}

// Auxiliary world maps carrying a later expansion id but no content a narrower client lacks.
TEST(ExpansionMapGateTest, AuxiliaryWotlkWorldMapsStayReachable)
{
    MapEntry const moakiTransport = MakeMapEntry(620, MAP_COMMON, EXPANSION_WRATH_OF_THE_LICH_KING);
    MapEntry const housingHuman = MakeMapEntry(850, MAP_COMMON, EXPANSION_WRATH_OF_THE_LICH_KING);
    MapEntry const newnerub = MakeMapEntry(901, MAP_COMMON, EXPANSION_WRATH_OF_THE_LICH_KING);
    MapEntry const ebonHold = MakeMapEntry(609, MAP_COMMON, EXPANSION_WRATH_OF_THE_LICH_KING);
    EXPECT_FALSE(moakiTransport.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(housingHuman.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(newnerub.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(ebonHold.RequiresExpansionBeyond(EXPANSION_CLASSIC));
}

TEST(ExpansionMapGateTest, BattlegroundsStayBlockedLikeInstances)
{
    MapEntry const isleOfConquest = MakeMapEntry(628, MAP_BATTLEGROUND, EXPANSION_WRATH_OF_THE_LICH_KING);
    MapEntry const nagrandArena = MakeMapEntry(559, MAP_ARENA, EXPANSION_THE_BURNING_CRUSADE);
    EXPECT_TRUE(isleOfConquest.RequiresExpansionBeyond(EXPANSION_THE_BURNING_CRUSADE));
    EXPECT_TRUE(nagrandArena.RequiresExpansionBeyond(EXPANSION_CLASSIC));
    EXPECT_FALSE(isleOfConquest.RequiresExpansionBeyond(EXPANSION_WRATH_OF_THE_LICH_KING));
}