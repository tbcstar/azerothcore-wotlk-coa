/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "AuraTargetMapPace.h"
#include "Define.h"
#include "gtest/gtest.h"
#include <set>

using namespace AuraTargetMapPace;

TEST(AuraTargetMapPaceTest, OnlyABotNobodyCanSee)
{
    EXPECT_TRUE(Unseen(true, true, false, false));
    EXPECT_FALSE(Unseen(false, true, false, false));
    EXPECT_FALSE(Unseen(true, false, false, false));
    EXPECT_FALSE(Unseen(true, true, true, false));
    EXPECT_FALSE(Unseen(true, true, false, true));
}

TEST(AuraTargetMapPaceTest, OnlyAurasThatDecideNothingInAFight)
{
    EXPECT_TRUE(CanWait(true, false, false, false, false, -1));
    EXPECT_TRUE(CanWait(true, false, false, false, false, 1800000));
    EXPECT_FALSE(CanWait(false, false, false, false, false, -1));
    EXPECT_FALSE(CanWait(true, true, false, false, false, -1));
    EXPECT_FALSE(CanWait(true, false, true, false, false, -1));
    EXPECT_FALSE(CanWait(true, false, false, true, false, -1));
    EXPECT_FALSE(CanWait(true, false, false, false, true, -1));
    EXPECT_FALSE(CanWait(true, false, false, false, false, 6000));
}

TEST(AuraTargetMapPaceTest, OffKeepsTheNormalPace)
{
    for (uint64 sequence = 0; sequence < 1000; ++sequence)
    {
        EXPECT_EQ(Next(0, false, sequence), NORMAL);
        EXPECT_EQ(Next(0, true, sequence), NORMAL);
    }
}

TEST(AuraTargetMapPaceTest, SlowPaceIsBoundedAndSpread)
{
    std::set<int32> first;
    std::set<int32> later;
    for (uint64 sequence = 0; sequence < 1000; ++sequence)
    {
        int32 const start = Next(2500, false, sequence);
        EXPECT_GE(start, NORMAL);
        EXPECT_LE(start, 2500);
        first.insert(start);

        int32 const next = Next(2500, true, sequence);
        EXPECT_GE(next, 2500);
        EXPECT_LE(next, 3000);
        later.insert(next);
    }
    EXPECT_GT(first.size(), 300u);
    EXPECT_GT(later.size(), 200u);
}

TEST(AuraTargetMapPaceTest, APlayerComingEndsTheWait)
{
    EXPECT_EQ(Remaining(2800, true), 2800);
    EXPECT_EQ(Remaining(2800, false), NORMAL);
    EXPECT_EQ(Remaining(120, false), 120);
}

TEST(AuraTargetMapPaceTest, OwnerServedNeedsEveryCondition)
{
    OwnerState served;
    served.onUnit = true;
    served.effects = 0x3;
    served.plainEffects = 0x3;
    served.applications = 1;
    served.onOwner = true;
    served.appliedEffects = 0x3;
    served.ownerInWorld = true;
    EXPECT_TRUE(OwnerServed(served));

    auto without = [&served](auto change)
    {
        OwnerState state = served;
        change(state);
        return OwnerServed(state);
    };
    EXPECT_FALSE(without([](OwnerState& s) { s.onUnit = false; }));              // ground effect
    EXPECT_FALSE(without([](OwnerState& s) { s.scriptPicksTargets = true; }));
    EXPECT_FALSE(without([](OwnerState& s) { s.plainEffects = 0x1; }));          // one effect is an area
    EXPECT_FALSE(without([](OwnerState& s) { s.applications = 0; }));            // not applied yet
    EXPECT_FALSE(without([](OwnerState& s) { s.applications = 2; }));
    EXPECT_FALSE(without([](OwnerState& s) { s.onOwner = false; }));
    EXPECT_FALSE(without([](OwnerState& s) { s.beingRemoved = true; }));
    EXPECT_FALSE(without([](OwnerState& s) { s.appliedEffects = 0x1; }));        // an effect is missing
    EXPECT_FALSE(without([](OwnerState& s) { s.appliedEffects = 0x7; }));        // or one too many
    EXPECT_FALSE(without([](OwnerState& s) { s.ownerInWorld = false; }));
    EXPECT_FALSE(without([](OwnerState& s) { s.effects = s.plainEffects = s.appliedEffects = 0; }));
}
