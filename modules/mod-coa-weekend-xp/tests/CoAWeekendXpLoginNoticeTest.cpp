#include "CoAWeekendXpMgr.h"

#include <gtest/gtest.h>

#include <string>
#include <vector>

using CoAWeekendXp::DefaultLoginNoticeText;
using CoAWeekendXp::LoginNoticeApplies;
using CoAWeekendXp::LoginNoticeSessions;
using CoAWeekendXp::Mgr;
using CoAWeekendXp::Settings;

namespace
{
    Settings Weekend()
    {
        Settings settings;
        settings.Enabled = true;
        settings.Multiplier = 2.0f;
        settings.LoginNotice = true;
        settings.Schedule.Configure(std::vector<uint8>{ 6, 0 }, 0, 24);
        return settings;
    }

    constexpr uint8 Saturday = 6;
    constexpr uint8 Friday = 5;
    constexpr uint8 Monday = 1;
    constexpr uint8 Noon = 12;
}

TEST(CoAWeekendXpLoginNoticeTest, NoticeAppliesInsideTheOpenWindow)
{
    Settings const settings = Weekend();

    EXPECT_TRUE(LoginNoticeApplies(settings, false, Saturday, Noon));
    EXPECT_TRUE(LoginNoticeApplies(settings, false, 0, Noon));
}

TEST(CoAWeekendXpLoginNoticeTest, NoticeStaysSilentOutsideTheWindow)
{
    Settings const settings = Weekend();

    EXPECT_FALSE(LoginNoticeApplies(settings, false, Monday, Noon));
    EXPECT_FALSE(LoginNoticeApplies(settings, false, Friday, Noon));
}

TEST(CoAWeekendXpLoginNoticeTest, NoticeStaysSilentWhenTheBonusCannotPay)
{
    Settings disabled = Weekend();
    disabled.Enabled = false;
    EXPECT_FALSE(LoginNoticeApplies(disabled, false, Saturday, Noon));

    Settings switchedOff = Weekend();
    switchedOff.LoginNotice = false;
    EXPECT_FALSE(LoginNoticeApplies(switchedOff, false, Saturday, Noon));

    Settings flat = Weekend();
    flat.Multiplier = 1.0f;
    EXPECT_FALSE(LoginNoticeApplies(flat, false, Saturday, Noon));

    Settings noDays = Weekend();
    noDays.Schedule.Configure(std::vector<uint8>{}, 0, 24);
    EXPECT_FALSE(LoginNoticeApplies(noDays, false, Saturday, Noon));
}

TEST(CoAWeekendXpLoginNoticeTest, BotsNeverReceiveTheNotice)
{
    Settings const settings = Weekend();

    EXPECT_FALSE(LoginNoticeApplies(settings, true, Saturday, Noon));

    Settings botsGetExperienceToo = Weekend();
    botsGetExperienceToo.ApplyToBots = true;
    EXPECT_FALSE(LoginNoticeApplies(botsGetExperienceToo, true, Saturday, Noon));
}

TEST(CoAWeekendXpLoginNoticeTest, OneNoticePerLogin)
{
    LoginNoticeSessions sessions;

    EXPECT_TRUE(sessions.Claim(1));
    EXPECT_FALSE(sessions.Claim(1));
    EXPECT_TRUE(sessions.Claim(2));
    EXPECT_EQ(sessions.Size(), 2u);

    sessions.Release(1);
    EXPECT_TRUE(sessions.Claim(1));
    EXPECT_EQ(sessions.Size(), 2u);

    sessions.Clear();
    EXPECT_EQ(sessions.Size(), 0u);
}

TEST(CoAWeekendXpLoginNoticeTest, NameIsReplaced)
{
    std::string const expanded = Mgr::ExpandText(DefaultLoginNoticeText, 2.0f, 3600, "阿尔萨斯");

    EXPECT_EQ(expanded, "阿尔萨斯，你好，周末啦，已为你开启了双倍经验，祝你玩得愉快！");
    EXPECT_EQ(expanded.find('{'), std::string::npos);
}

TEST(CoAWeekendXpLoginNoticeTest, TextKeepsTheOtherPlaceholders)
{
    std::string const expanded = Mgr::ExpandText("{name} x{rate} {time} {name}", 2.0f, 3600, "阿尔萨斯");

    EXPECT_NE(expanded.find("阿尔萨斯 x2.0 1 小时 0 分钟 阿尔萨斯"), std::string::npos);
}
