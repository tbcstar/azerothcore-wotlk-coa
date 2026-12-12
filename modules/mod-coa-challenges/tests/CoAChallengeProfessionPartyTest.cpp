/*
 * mod-coa-challenges: host-side unit tests for CoAChallengesProfessionParty.h. Registered with
 * the core unit_tests target through ACORE_MODULE_TEST_SOURCES (see mod-coa-challenges.cmake).
 */
#include "CoAChallengesProfessionParty.h"

#include <gtest/gtest.h>

using namespace CoAChallenges;

TEST(CoAChallengesProfessionParty, SameInstanceOnly)
{
    EXPECT_TRUE(SameProfessionPartyInstance(0, 0, 0, 0));
    EXPECT_TRUE(SameProfessionPartyInstance(530, 7, 530, 7));
    EXPECT_FALSE(SameProfessionPartyInstance(530, 7, 530, 8));
    EXPECT_FALSE(SameProfessionPartyInstance(530, 7, 571, 7));
}

TEST(CoAChallengesProfessionParty, RadiusBoundaries)
{
    EXPECT_TRUE(WithinProfessionPartyRadius(0.0f, 30.0f));
    EXPECT_TRUE(WithinProfessionPartyRadius(30.0f, 30.0f));
    EXPECT_FALSE(WithinProfessionPartyRadius(30.1f, 30.0f));
    EXPECT_FALSE(WithinProfessionPartyRadius(5.0f, 0.0f));
    EXPECT_FALSE(WithinProfessionPartyRadius(5.0f, -10.0f));
    EXPECT_FALSE(WithinProfessionPartyRadius(-1.0f, 30.0f));
}

TEST(CoAChallengesProfessionParty, CooldownWindow)
{
    EXPECT_TRUE(ProfessionPartyCooldownElapsed(1000, -1, 4000));
    EXPECT_TRUE(ProfessionPartyCooldownElapsed(1000, 1000, 0));
    EXPECT_FALSE(ProfessionPartyCooldownElapsed(4999, 1000, 4000));
    EXPECT_TRUE(ProfessionPartyCooldownElapsed(5000, 1000, 4000));
    EXPECT_TRUE(ProfessionPartyCooldownElapsed(100000, 90000, 4000));
}
