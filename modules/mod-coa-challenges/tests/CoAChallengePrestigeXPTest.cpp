/*
 * mod-coa-challenges: unit tests for the prestige experience-bonus source
 * policy in CoAChallengesPrestigeXP.h.
 */
#include "CoAChallengesPrestigeXP.h"

#include <gtest/gtest.h>

using namespace CoAChallenges;

TEST(CoAChallengePrestigeXP, ProfessionSourcesUseTheProfessionBonus)
{
    EXPECT_EQ(PrestigeBonusPercentForSource(XPSOURCE_PROFESSION, 300, 0), 0u);
    EXPECT_EQ(PrestigeBonusPercentForSource(XPSOURCE_PROFESSION_SKILL, 300, 0), 0u);
    EXPECT_EQ(PrestigeBonusPercentForSource(XPSOURCE_PROFESSION, 300, 150), 150u);
    EXPECT_EQ(PrestigeBonusPercentForSource(XPSOURCE_PROFESSION_SKILL, 300, 150), 150u);
    EXPECT_TRUE(IsProfessionXPSource(XPSOURCE_PROFESSION));
    EXPECT_TRUE(IsProfessionXPSource(XPSOURCE_PROFESSION_SKILL));
}

TEST(CoAChallengePrestigeXP, OnlyZeroProfessionBonusSkipsTheMultiply)
{
    EXPECT_TRUE(PrestigeBonusSkipsSource(XPSOURCE_PROFESSION, 0));
    EXPECT_TRUE(PrestigeBonusSkipsSource(XPSOURCE_PROFESSION_SKILL, 0));
    EXPECT_FALSE(PrestigeBonusSkipsSource(XPSOURCE_PROFESSION, 300));
    EXPECT_FALSE(PrestigeBonusSkipsSource(XPSOURCE_PROFESSION, 100));
    EXPECT_FALSE(PrestigeBonusSkipsSource(XPSOURCE_KILL, 0));
    EXPECT_FALSE(PrestigeBonusSkipsSource(XPSOURCE_QUEST, 0));
}

TEST(CoAChallengePrestigeXP, OtherSourcesKeepThePrestigePercent)
{
    uint8 const sources[] = {XPSOURCE_KILL, XPSOURCE_QUEST, XPSOURCE_QUEST_DF, XPSOURCE_EXPLORE,
        XPSOURCE_BATTLEGROUND};
    for (uint8 const source : sources)
    {
        EXPECT_FALSE(IsProfessionXPSource(source));
        EXPECT_EQ(PrestigeBonusPercentForSource(source, 300, 0), 300u);
        EXPECT_EQ(PrestigeBonusPercentForSource(source, 300, 150), 300u);
        EXPECT_EQ(PrestigeBonusPercentForSource(source, 0, 150), 0u);
    }
}
