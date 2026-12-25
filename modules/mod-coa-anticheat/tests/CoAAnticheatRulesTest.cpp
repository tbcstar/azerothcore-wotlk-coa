#include "CoAAnticheatRules.h"

#include <gtest/gtest.h>

TEST(CoAAnticheatRulesTest, AllowedDistanceAddsToleranceAndLatency)
{
    double const base = CoAAnticheat::Rules::AllowedDistance(7.0, 1000, 0.0, 0, 0.0);
    EXPECT_NEAR(base, 7.0, 0.001);

    double const tolerant = CoAAnticheat::Rules::AllowedDistance(7.0, 1000, 0.35, 0, 0.0);
    EXPECT_NEAR(tolerant, 9.45, 0.001);

    double const lagged = CoAAnticheat::Rules::AllowedDistance(7.0, 1000, 0.0, 200, 0.0);
    EXPECT_NEAR(lagged, 8.4, 0.001);
}

TEST(CoAAnticheatRulesTest, AllowedDistanceFloorSurvivesShortWindows)
{
    double const tiny = CoAAnticheat::Rules::AllowedDistance(7.0, 0, 0.5, 400, 3.0);
    EXPECT_NEAR(tiny, 5.8, 0.001);

    double const negative = CoAAnticheat::Rules::AllowedDistance(-5.0, 1000, -1.0, 0, 0.0);
    EXPECT_NEAR(negative, 0.0, 0.001);
}

TEST(CoAAnticheatRulesTest, ClientTimeRegressionNeedsATolerance)
{
    EXPECT_FALSE(CoAAnticheat::Rules::IsClientTimeRegression(0, 1000, 2000));
    EXPECT_FALSE(CoAAnticheat::Rules::IsClientTimeRegression(1000, 500, 2000));
    EXPECT_TRUE(CoAAnticheat::Rules::IsClientTimeRegression(5000, 1000, 2000));
    EXPECT_FALSE(CoAAnticheat::Rules::IsClientTimeRegression(5000, 3000, 2000));
}

TEST(CoAAnticheatRulesTest, ExceedsRateScalesWithWindow)
{
    EXPECT_TRUE(CoAAnticheat::Rules::ExceedsRate(10, 1000, 8));
    EXPECT_FALSE(CoAAnticheat::Rules::ExceedsRate(8, 1000, 8));
    EXPECT_FALSE(CoAAnticheat::Rules::ExceedsRate(9, 2000, 8));
    EXPECT_TRUE(CoAAnticheat::Rules::ExceedsRate(18, 2000, 8));
    EXPECT_FALSE(CoAAnticheat::Rules::ExceedsRate(100, 0, 8));
}

TEST(CoAAnticheatRulesTest, VerticalClimbRequiresRiseAndLowHorizontalTravel)
{
    EXPECT_TRUE(CoAAnticheat::Rules::IsVerticalClimb(3.0, 0.5, 2.5, 0.6));
    EXPECT_FALSE(CoAAnticheat::Rules::IsVerticalClimb(3.0, 2.0, 2.5, 0.6));
    EXPECT_FALSE(CoAAnticheat::Rules::IsVerticalClimb(1.0, 0.0, 2.5, 0.6));
    EXPECT_FALSE(CoAAnticheat::Rules::IsVerticalClimb(3.0, 0.5, 2.5, -1.0));
}

TEST(CoAAnticheatRulesTest, VerticalRatioSeparatesJumpFromWalk)
{
    EXPECT_NEAR(CoAAnticheat::Rules::VerticalRatio(0.0, 5.0), 0.0, 0.001);
    EXPECT_NEAR(CoAAnticheat::Rules::VerticalRatio(2.0, 0.0), 1.0, 0.001);
    EXPECT_NEAR(CoAAnticheat::Rules::VerticalRatio(3.0, 4.0), 0.6, 0.001);
}

TEST(CoAAnticheatRulesTest, DistanceHelpersAreExact)
{
    EXPECT_NEAR(CoAAnticheat::Rules::HorizontalDistance(0.0f, 0.0f, 3.0f, 4.0f), 5.0f, 0.001f);
    EXPECT_NEAR(CoAAnticheat::Rules::Distance3D(0.0f, 0.0f, 0.0f, 2.0f, 3.0f, 6.0f), 7.0f, 0.001f);
    EXPECT_NEAR(CoAAnticheat::Rules::Distance3D(1.0f, 1.0f, 1.0f, 1.0f, 1.0f, 1.0f), 0.0f, 0.001f);
}

TEST(CoAAnticheatRulesTest, DoorCrossDetectsClosedDoorTraversal)
{
    // Door at origin with orientation 0: its plane is the X axis, width along Y.
    auto const through = CoAAnticheat::Rules::CheckDoorCross(-2.0f, 0.5f, 0.0f, 2.0f, 0.5f, 0.0f,
                                                             0.0f, 0.0f, 0.0f, 0.0f, 2.0f, 1.0f, 4.5f);
    EXPECT_TRUE(through.crossed);
    EXPECT_NEAR(through.lateral, 0.5f, 0.001f);
    EXPECT_NEAR(through.crossZ, 0.0f, 0.001f);

    // Same side: no crossing.
    EXPECT_FALSE(CoAAnticheat::Rules::CheckDoorCross(-2.0f, 0.5f, 0.0f, -1.0f, 0.5f, 0.0f,
                                                     0.0f, 0.0f, 0.0f, 0.0f, 2.0f, 1.0f, 4.5f).crossed);
    // Outside the door width.
    EXPECT_FALSE(CoAAnticheat::Rules::CheckDoorCross(-2.0f, 3.0f, 0.0f, 2.0f, 3.0f, 0.0f,
                                                     0.0f, 0.0f, 0.0f, 0.0f, 2.0f, 1.0f, 4.5f).crossed);
    // Above the door frame.
    EXPECT_FALSE(CoAAnticheat::Rules::CheckDoorCross(-2.0f, 0.5f, 6.0f, 2.0f, 0.5f, 6.0f,
                                                     0.0f, 0.0f, 0.0f, 0.0f, 2.0f, 1.0f, 4.5f).crossed);
    // Below the door base.
    EXPECT_FALSE(CoAAnticheat::Rules::CheckDoorCross(-2.0f, 0.5f, -2.0f, 2.0f, 0.5f, -2.0f,
                                                     0.0f, 0.0f, 0.0f, 0.0f, 2.0f, 1.0f, 4.5f).crossed);
}

TEST(CoAAnticheatRulesTest, ClosedDoorCrossingRequiresClosedAtStartAndNotRecentlyOpened)
{
    EXPECT_TRUE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(true, false));
    EXPECT_FALSE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(true, true));
    EXPECT_FALSE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(false, false));
    EXPECT_FALSE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(false, true));
}
