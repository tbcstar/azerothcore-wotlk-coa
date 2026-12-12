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

#include "LFGMgr.h"
#include "Player.h"
#include "gtest/gtest.h"

TEST(LFGTeleportRecoveryTest, FarTeleportIsPendingOnlyBeforeWorldportAck)
{
    EXPECT_FALSE(Player::IsFarTeleportPending(false, false));
    EXPECT_FALSE(Player::IsFarTeleportPending(false, true));
    EXPECT_TRUE(Player::IsFarTeleportPending(true, false));
    EXPECT_FALSE(Player::IsFarTeleportPending(true, true));
}

TEST(LFGTeleportRecoveryTest, EmptySelectedDungeonsKeepTheProposalDungeon)
{
    lfg::LfgDungeonSet selected;
    EXPECT_EQ(lfg::LFGMgr::ResolveProposalDungeonEntry(selected, 1234u), 1234u);
}

TEST(LFGTeleportRecoveryTest, SelectedDungeonsKeepTheProposalDungeonOrUseTheirFirstEntry)
{
    lfg::LfgDungeonSet selected = { 7u, 9u };
    EXPECT_EQ(lfg::LFGMgr::ResolveProposalDungeonEntry(selected, 7u), 7u);
    EXPECT_EQ(lfg::LFGMgr::ResolveProposalDungeonEntry(selected, 11u), 7u);

    lfg::LfgDungeonSet single = { 9u };
    EXPECT_EQ(lfg::LFGMgr::ResolveProposalDungeonEntry(single, 9u), 9u);
}

TEST(LFGTeleportRecoveryTest, EntryPointTeleportFallsBackToHomebindWithoutAValidEntryPoint)
{
    WorldLocation const joinPos(530u, 10.0f, 20.0f, 30.0f, 3.5f);

    WorldLocation fromEntryPoint = Player::ResolveEntryPointTeleportDestination(joinPos, 1u, 2.0f, 3.0f, 4.0f, 5.0f);
    EXPECT_EQ(fromEntryPoint.GetMapId(), 530u);
    EXPECT_FLOAT_EQ(fromEntryPoint.GetPositionX(), 10.0f);
    EXPECT_FLOAT_EQ(fromEntryPoint.GetPositionY(), 20.0f);
    EXPECT_FLOAT_EQ(fromEntryPoint.GetPositionZ(), 30.0f);
    EXPECT_FLOAT_EQ(fromEntryPoint.GetOrientation(), 3.5f);

    WorldLocation const invalid;
    WorldLocation fromHomebind = Player::ResolveEntryPointTeleportDestination(invalid, 1u, 2.0f, 3.0f, 4.0f, 5.0f);
    EXPECT_EQ(fromHomebind.GetMapId(), 1u);
    EXPECT_FLOAT_EQ(fromHomebind.GetPositionX(), 2.0f);
    EXPECT_FLOAT_EQ(fromHomebind.GetPositionY(), 3.0f);
    EXPECT_FLOAT_EQ(fromHomebind.GetPositionZ(), 4.0f);
    EXPECT_FLOAT_EQ(fromHomebind.GetOrientation(), 5.0f);
}

TEST(LFGTeleportRecoveryTest, EntryPointResolutionIsRepeatableUntilATeleportConsumesIt)
{
    WorldLocation joinPos(530u, 10.0f, 20.0f, 30.0f, 3.5f);

    for (int attempt = 0; attempt < 2; ++attempt)
    {
        WorldLocation destination = Player::ResolveEntryPointTeleportDestination(joinPos, 1u, 2.0f, 3.0f, 4.0f, 5.0f);
        EXPECT_EQ(destination.GetMapId(), 530u);
        EXPECT_FLOAT_EQ(destination.GetPositionX(), 10.0f);
    }

    EXPECT_EQ(joinPos.GetMapId(), 530u);
}
