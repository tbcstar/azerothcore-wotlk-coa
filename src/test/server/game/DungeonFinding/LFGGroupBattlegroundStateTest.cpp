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
#include "gtest/gtest.h"

TEST(LFGGroupBattlegroundStateTest, IdlePlayerDoesNotBlock)
{
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, false, false, false));
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, false, false, true));
}

TEST(LFGGroupBattlegroundStateTest, PlayerInBattlegroundBlocks)
{
    EXPECT_TRUE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, true, false, false));
    EXPECT_TRUE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, true, false, true));
    EXPECT_TRUE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, true, true, true));
}

TEST(LFGGroupBattlegroundStateTest, PlayerInQueueBlocksUnlessQueueSharingIsAllowed)
{
    EXPECT_TRUE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, false, true, false));
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(false, false, true, true));
}

TEST(LFGGroupBattlegroundStateTest, BotMemberNeverBlocks)
{
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(true, false, true, false));
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(true, true, true, false));
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(true, false, true, true));
    EXPECT_FALSE(lfg::LFGMgr::MemberBlocksLfgForBattlegroundState(true, true, false, true));
}
