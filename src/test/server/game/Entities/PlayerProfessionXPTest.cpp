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

#include "IntegrationTestFixture.h"
#include "PlayerProfessionXP.h"

namespace
{
    constexpr uint32 Gray = 100;
    constexpr uint32 Green = 50;
    constexpr uint32 Yellow = 25;

    class ProfessionXPLevelCapTest : public IntegrationTestFixture
    {
    protected:
        void SetUp() override
        {
            IntegrationTestFixture::SetUp();
            ON_CALL(*GetWorldMock(), getIntConfig(CONFIG_MAX_PLAYER_LEVEL)).WillByDefault(Return(80));
            player = CreateTestPlayer(1);
            player->SetUInt32Value(PLAYER_NEXT_LEVEL_XP, 10000);
            player->SetUInt32Value(PLAYER_XP, 0);
        }

        TestPlayer* player = nullptr;
    };
}

TEST(PlayerProfessionXPTest, DifficultyFollowsTheSkillColorThresholds)
{
    using PlayerProfessionXP::Difficulty;
    using PlayerProfessionXP::DifficultyFor;

    EXPECT_EQ(DifficultyFor(100, Gray, Green, Yellow), Difficulty::Gray);
    EXPECT_EQ(DifficultyFor(99, Gray, Green, Yellow), Difficulty::Green);
    EXPECT_EQ(DifficultyFor(50, Gray, Green, Yellow), Difficulty::Green);
    EXPECT_EQ(DifficultyFor(49, Gray, Green, Yellow), Difficulty::Yellow);
    EXPECT_EQ(DifficultyFor(25, Gray, Green, Yellow), Difficulty::Yellow);
    EXPECT_EQ(DifficultyFor(24, Gray, Green, Yellow), Difficulty::Orange);
}

TEST(PlayerProfessionXPTest, GrayNodeNeverRewardsByDefault)
{
    using PlayerProfessionXP::Difficulty;
    using PlayerProfessionXP::ShouldReward;

    EXPECT_FALSE(ShouldReward(Difficulty::Gray, true));
    EXPECT_FALSE(ShouldReward(Difficulty::Gray, true, 0.0));
    EXPECT_FALSE(ShouldReward(Difficulty::Gray, false, 2.0));
}

TEST(PlayerProfessionXPTest, GrayRateTurnsGrayRewardsOn)
{
    using PlayerProfessionXP::Difficulty;
    using PlayerProfessionXP::ShouldReward;

    EXPECT_TRUE(ShouldReward(Difficulty::Gray, true, 0.5));
    EXPECT_TRUE(ShouldReward(Difficulty::Gray, true, 2.0));
}

TEST(PlayerProfessionXPTest, GrayRateScalesTheGrayAward)
{
    using PlayerProfessionXP::Award;
    using PlayerProfessionXP::Difficulty;
    using PlayerProfessionXP::DifficultyRate;

    double const baseReward = 97.5;
    double const grayOff = DifficultyRate(Difficulty::Gray, 0.0, 0.95, 1.0, 1.05);
    double const grayOn = DifficultyRate(Difficulty::Gray, 2.0, 0.95, 1.0, 1.05);

    EXPECT_EQ(Award(baseReward * grayOff), 0u);
    EXPECT_EQ(Award(baseReward * grayOn), 195u);
    EXPECT_EQ(DifficultyRate(Difficulty::Green, 2.0, 0.95, 1.0, 1.05), 0.95);
    EXPECT_EQ(DifficultyRate(Difficulty::Yellow, 2.0, 0.95, 1.0, 1.05), 1.0);
    EXPECT_EQ(DifficultyRate(Difficulty::Orange, 2.0, 0.95, 1.0, 1.05), 1.05);
}

TEST(PlayerProfessionXPTest, NoSkillUpNeverRewards)
{
    using PlayerProfessionXP::Difficulty;
    using PlayerProfessionXP::ShouldReward;

    EXPECT_FALSE(ShouldReward(Difficulty::Green, false));
    EXPECT_FALSE(ShouldReward(Difficulty::Yellow, false));
    EXPECT_FALSE(ShouldReward(Difficulty::Orange, false));
}

TEST(PlayerProfessionXPTest, RepeatedGatherOnOneNodeRewardsOnlyTheSkillUp)
{
    using PlayerProfessionXP::DifficultyFor;
    using PlayerProfessionXP::ShouldReward;

    uint32 const skillValue = 40;
    PlayerProfessionXP::Difficulty const difficulty = DifficultyFor(skillValue, Gray, Green, Yellow);

    EXPECT_TRUE(ShouldReward(difficulty, true));
    EXPECT_FALSE(ShouldReward(difficulty, false));
    EXPECT_FALSE(ShouldReward(difficulty, false));
}

TEST(PlayerProfessionXPTest, AwardKeepsAtLeastOnePointAndTruncates)
{
    using PlayerProfessionXP::Award;

    EXPECT_EQ(Award(0.0), 0u);
    EXPECT_EQ(Award(-1.0), 0u);
    EXPECT_EQ(Award(0.5), 1u);
    EXPECT_EQ(Award(97.5), 97u);
    EXPECT_EQ(Award(1000.0), 1000u);
}

TEST_F(ProfessionXPLevelCapTest, MaxLevelCharacterReceivesNoProfessionExperience)
{
    player->SetLevel(80);

    player->GiveXP(500, nullptr, 1.0f, false, XPSOURCE_PROFESSION);

    EXPECT_EQ(player->GetLevel(), 80);
    EXPECT_EQ(player->GetUInt32Value(PLAYER_XP), 0u);
    EXPECT_EQ(player->GetUInt32Value(PLAYER_NEXT_LEVEL_XP), 10000u);
}
