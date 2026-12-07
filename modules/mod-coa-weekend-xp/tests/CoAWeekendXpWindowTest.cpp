#include "CoAWeekendXpWindow.h"

#include <gtest/gtest.h>

using CoAWeekendXp::MinutesPerWeek;
using CoAWeekendXp::Window;
using CoAWeekendXp::WindowHours;
using CoAWeekendXp::WeeklyMinute;

namespace
{
    Window MakeWindow(std::vector<uint8_t> const& days, uint8_t startHour, uint8_t endHour)
    {
        Window window;
        window.Configure(days, startHour, endHour);
        return window;
    }

    // 0 = Sunday, 6 = Saturday, matching tm_wday.
    constexpr uint8_t Sunday = 0;
    constexpr uint8_t Monday = 1;
    constexpr uint8_t Tuesday = 2;
    constexpr uint8_t Wednesday = 3;
    constexpr uint8_t Thursday = 4;
    constexpr uint8_t Friday = 5;
    constexpr uint8_t Saturday = 6;
}

TEST(CoAWeekendXpWindowTest, WindowHoursHandlesFullDayAndMidnightWraps)
{
    EXPECT_EQ(WindowHours(0, 24), 24);
    EXPECT_EQ(WindowHours(0, 0), 24);
    EXPECT_EQ(WindowHours(22, 6), 8);
    EXPECT_EQ(WindowHours(9, 24), 15);
    EXPECT_EQ(WindowHours(23, 0), 1);
    EXPECT_EQ(WindowHours(22, 24), 2);
}

TEST(CoAWeekendXpWindowTest, WholeWeekendAllDayCoversBothDaysOnly)
{
    Window const window = MakeWindow({ Saturday, Sunday }, 0, 24);

    EXPECT_FALSE(window.Empty());
    EXPECT_EQ(window.DaysMask(), (1u << Saturday) | (1u << Sunday));
    EXPECT_EQ(window.Intervals().size(), 2u);

    for (uint8_t hour = 0; hour < 24; ++hour)
    {
        EXPECT_TRUE(window.Contains(Saturday, hour)) << "Saturday hour " << int(hour);
        EXPECT_TRUE(window.Contains(Sunday, hour)) << "Sunday hour " << int(hour);
        EXPECT_FALSE(window.Contains(Friday, hour)) << "Friday hour " << int(hour);
        EXPECT_FALSE(window.Contains(Monday, hour)) << "Monday hour " << int(hour);
    }

    EXPECT_TRUE(window.ContainsMinute(WeeklyMinute(Sunday, 0, 0)));
    EXPECT_TRUE(window.ContainsMinute(WeeklyMinute(Saturday, 23, 59)));
    EXPECT_FALSE(window.ContainsMinute(WeeklyMinute(Monday, 0, 0)));
    EXPECT_FALSE(window.ContainsMinute(WeeklyMinute(Friday, 23, 59)));
}

TEST(CoAWeekendXpWindowTest, SpanningMidnightSpillsIntoTheNextDay)
{
    // Saturday and Sunday, 22:00 to 06:00 the following morning.
    Window const window = MakeWindow({ Saturday, Sunday }, 22, 6);

    EXPECT_EQ(window.Intervals().size(), 3u);
    for (auto const& interval : window.Intervals())
    {
        EXPECT_LT(interval.Begin, interval.End);
        EXPECT_LE(interval.End, MinutesPerWeek);
    }

    EXPECT_FALSE(window.Contains(Saturday, 21));
    EXPECT_TRUE(window.Contains(Saturday, 22));
    EXPECT_TRUE(window.Contains(Saturday, 23));

    // Sunday 00:00-06:00 comes from Saturday's window, not from Sunday's own start hour.
    EXPECT_TRUE(window.Contains(Sunday, 0));
    EXPECT_TRUE(window.Contains(Sunday, 5));
    EXPECT_FALSE(window.Contains(Sunday, 6));
    EXPECT_FALSE(window.Contains(Sunday, 21));
    EXPECT_TRUE(window.Contains(Sunday, 22));
    EXPECT_TRUE(window.Contains(Sunday, 23));

    // Sunday's window spills past the week boundary into Monday 00:00-06:00.
    EXPECT_TRUE(window.ContainsMinute(WeeklyMinute(Monday, 5, 59)));
    EXPECT_FALSE(window.ContainsMinute(WeeklyMinute(Monday, 6, 0)));
}

TEST(CoAWeekendXpWindowTest, RemainingMinutesStopAtTheWindowEdge)
{
    Window const window = MakeWindow({ Saturday, Sunday }, 22, 6);

    // Sunday 23:00 with a 22:00-06:00 window leaves seven hours of the Sunday interval.
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Sunday, 23, 0)), 7u * 60u);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Sunday, 22, 0)), 8u * 60u);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Sunday, 3, 30)), 150u);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Sunday, 12, 0)), 0u);

    // Friday 12:00 waits until Saturday 22:00.
    EXPECT_EQ(window.MinutesUntilStart(WeeklyMinute(Friday, 12, 0)), 34u * 60u);
    EXPECT_EQ(window.MinutesUntilStart(WeeklyMinute(Sunday, 22, 0)), 0u);
}

TEST(CoAWeekendXpWindowTest, RemainingMinutesContinueAcrossTheWeekBoundary)
{
    Window const window = MakeWindow({ Saturday, Sunday }, 22, 6);

    // Saturday's window is split at the week boundary, but Sunday 00:00-06:00 belongs to the same
    // run of boosted time, so the remaining minutes must not stop at week minute 10080.
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Saturday, 23, 30)), 390u);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Saturday, 22, 0)), 480u);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Sunday, 0, 0)), 360u);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Sunday, 5, 59)), 1u);
}

TEST(CoAWeekendXpWindowTest, WindowCrossingMidnightActivatesAnUnlistedDay)
{
    // Saturday is listed, Sunday is not; the 22:00-06:00 window still boosts Sunday 00:00-06:00.
    Window const window = MakeWindow({ Saturday }, 22, 6);

    EXPECT_EQ(window.Intervals().size(), 2u);
    EXPECT_TRUE(window.Contains(Saturday, 23));
    EXPECT_TRUE(window.Contains(Sunday, 3));
    EXPECT_FALSE(window.Contains(Sunday, 6));
    EXPECT_FALSE(window.Contains(Sunday, 22));
    EXPECT_EQ(window.DaysMask(), 1u << Saturday);
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Saturday, 23, 30)), 390u);
}

TEST(CoAWeekendXpWindowTest, FullWeekIsAlwaysActive)
{
    Window const window = MakeWindow({ Sunday, Monday, Tuesday, Wednesday, Thursday, Friday, Saturday }, 0, 24);

    EXPECT_EQ(window.Intervals().size(), 1u);
    EXPECT_EQ(window.Intervals()[0].Begin, 0u);
    EXPECT_EQ(window.Intervals()[0].End, MinutesPerWeek);

    for (uint8_t day = 0; day < 7; ++day)
    {
        EXPECT_TRUE(window.Contains(day, 0));
        EXPECT_TRUE(window.Contains(day, 12));
        EXPECT_TRUE(window.Contains(day, 23));
    }

    EXPECT_EQ(window.MinutesUntilEnd(5000), MinutesPerWeek);
}

TEST(CoAWeekendXpWindowTest, SingleWeekdayNineToFive)
{
    Window const window = MakeWindow({ Monday }, 9, 17);

    EXPECT_TRUE(window.Contains(Monday, 9));
    EXPECT_TRUE(window.Contains(Monday, 16));
    EXPECT_FALSE(window.Contains(Monday, 17));
    EXPECT_FALSE(window.Contains(Monday, 8));
    EXPECT_FALSE(window.Contains(Sunday, 9));
    EXPECT_EQ(window.Intervals().size(), 1u);
    EXPECT_EQ(window.Intervals()[0].Begin, WeeklyMinute(Monday, 9, 0));
    EXPECT_EQ(window.Intervals()[0].End, WeeklyMinute(Monday, 17, 0));
}

TEST(CoAWeekendXpWindowTest, EmptyOrInvalidDaysNeverActivate)
{
    Window const empty = MakeWindow({}, 0, 24);
    EXPECT_TRUE(empty.Empty());
    EXPECT_FALSE(empty.Contains(Saturday, 12));
    EXPECT_EQ(empty.MinutesUntilStart(WeeklyMinute(Monday, 12, 0)), 0u);
    EXPECT_EQ(empty.MinutesUntilEnd(WeeklyMinute(Monday, 12, 0)), 0u);

    Window const invalid = MakeWindow({ 7, 200 }, 0, 24);
    EXPECT_TRUE(invalid.Empty());
}

TEST(CoAWeekendXpWindowTest, DuplicateDaysDoNotDuplicateIntervals)
{
    Window const window = MakeWindow({ Saturday, Saturday, Sunday, Saturday }, 0, 24);

    EXPECT_EQ(window.Intervals().size(), 2u);
    EXPECT_EQ(window.DaysMask(), (1u << Saturday) | (1u << Sunday));
}

TEST(CoAWeekendXpWindowTest, WeeklyMinuteWrapsOutsideTheCycle)
{
    Window const window = MakeWindow({ Saturday }, 0, 24);

    EXPECT_TRUE(window.ContainsMinute(WeeklyMinute(Saturday, 0, 0) + MinutesPerWeek));
    EXPECT_EQ(window.MinutesUntilEnd(WeeklyMinute(Saturday, 0, 0) + MinutesPerWeek), 24u * 60u);
}
