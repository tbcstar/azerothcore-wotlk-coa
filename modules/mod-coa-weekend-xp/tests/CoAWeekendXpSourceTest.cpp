#include "CoAWeekendXpMgr.h"
#include "PlayerProfessionXP.h"

#include <gtest/gtest.h>

#include <limits>

using CoAWeekendXp::ScaleAmount;
using CoAWeekendXp::Settings;
using CoAWeekendXp::SourceEnabled;

namespace
{
    uint8 XP(PlayerXPSource source)
    {
        return uint8(source);
    }
}

TEST(CoAWeekendXpSourceTest, ProfessionSourcesFollowTheProfessionSwitch)
{
    Settings settings;

    EXPECT_TRUE(settings.Profession);
    EXPECT_TRUE(SourceEnabled(settings, XP(PlayerXPSource::XPSOURCE_PROFESSION)));
    EXPECT_TRUE(SourceEnabled(settings, XP(PlayerXPSource::XPSOURCE_PROFESSION_SKILL)));

    settings.Profession = false;
    EXPECT_FALSE(SourceEnabled(settings, XP(PlayerXPSource::XPSOURCE_PROFESSION)));
    EXPECT_FALSE(SourceEnabled(settings, XP(PlayerXPSource::XPSOURCE_PROFESSION_SKILL)));
}

TEST(CoAWeekendXpSourceTest, OtherKeepsBattlegroundAndNotProfession)
{
    Settings settings;
    settings.Profession = false;
    settings.Other = true;

    EXPECT_TRUE(SourceEnabled(settings, XP(PlayerXPSource::XPSOURCE_BATTLEGROUND)));
    EXPECT_FALSE(SourceEnabled(settings, XP(PlayerXPSource::XPSOURCE_PROFESSION)));
}

TEST(CoAWeekendXpMultiplierTest, ProfessionAwardIsMultiplied)
{
    EXPECT_EQ(ScaleAmount(195, 2.0f), 390u);
    EXPECT_EQ(ScaleAmount(1, 2.0f), 2u);
    EXPECT_EQ(ScaleAmount(0, 2.0f), 0u);
    EXPECT_EQ(ScaleAmount(100, 1.0f), 100u);
    EXPECT_EQ(ScaleAmount(100, 0.5f), 100u);
    EXPECT_EQ(ScaleAmount(std::numeric_limits<uint32>::max(), 2.0f), std::numeric_limits<uint32>::max());
}

TEST(CoAWeekendXpMultiplierTest, ProfessionAwardPassesThroughTheWeekendMultiplier)
{
    uint32 const awarded = PlayerProfessionXP::Award(97.5);
    EXPECT_EQ(awarded, 97u);
    EXPECT_EQ(ScaleAmount(awarded, 2.0f), 194u);
}
