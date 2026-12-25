#include "CoAAnticheatRules.h"

#include <gtest/gtest.h>

#include <cmath>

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

namespace
{
// Door at the origin facing +X: its plane is the YZ plane, width runs along Y, base at z = 0.
constexpr float DoorX = 0.0f;
constexpr float DoorY = 0.0f;
constexpr float DoorZ = 0.0f;
constexpr float DoorOrientation = 0.0f;
constexpr float DoorHalfWidth = 2.0f;
constexpr float DoorBelow = 1.0f;
constexpr float DoorAbove = 4.5f;
constexpr float DoorInsidePlane = 0.75f;

CoAAnticheat::Rules::DoorCross CrossDoor(float fromX, float fromY, float fromZ, float toX, float toY, float toZ,
                                         float orientation = DoorOrientation)
{
    return CoAAnticheat::Rules::CheckDoorCross(fromX, fromY, fromZ, toX, toY, toZ, DoorX, DoorY, DoorZ,
                                               orientation, DoorHalfWidth, DoorBelow, DoorAbove,
                                               DoorInsidePlane);
}
}

TEST(CoAAnticheatRulesTest, DoorCrossDetectsClosedDoorTraversal)
{
    auto const through = CrossDoor(-2.0f, 0.5f, 0.0f, 2.0f, 0.5f, 0.0f);
    EXPECT_TRUE(through.crossed);
    EXPECT_FALSE(through.startsInside);
    EXPECT_NEAR(through.lateral, 0.5f, 0.001f);
    EXPECT_NEAR(through.crossZ, 0.0f, 0.001f);

    // Same side: no crossing.
    EXPECT_FALSE(CrossDoor(-2.0f, 0.5f, 0.0f, -1.0f, 0.5f, 0.0f).crossed);
    // Outside the door width.
    EXPECT_FALSE(CrossDoor(-2.0f, 3.0f, 0.0f, 2.0f, 3.0f, 0.0f).crossed);
    // Above the door frame.
    EXPECT_FALSE(CrossDoor(-2.0f, 0.5f, 6.0f, 2.0f, 0.5f, 6.0f).crossed);
    // Below the door base.
    EXPECT_FALSE(CrossDoor(-2.0f, 0.5f, -2.0f, 2.0f, 0.5f, -2.0f).crossed);
}

TEST(CoAAnticheatRulesTest, DoorCrossHandlesDiagonalDoorOrientation)
{
    // A door rotated 45 degrees must be crossed only along its own facing axis.
    float const diagonal = 0.785398163f;
    float const nx = std::cos(diagonal);
    float const ny = std::sin(diagonal);
    float const wx = -ny;
    float const wy = nx;

    // Walking along the door normal passes through the doorway.
    auto const through = CrossDoor(-2.0f * nx + 1.0f * wx, -2.0f * ny + 1.0f * wy, 0.0f,
                                   2.0f * nx + 1.0f * wx, 2.0f * ny + 1.0f * wy, 0.0f, diagonal);
    EXPECT_TRUE(through.crossed);
    EXPECT_NEAR(through.lateral, 1.0, 0.001);

    // Walking past the doorway inside the wall does not cross its plane.
    auto const past = CrossDoor(-3.0f * wx + 3.0f * nx, -3.0f * wy + 3.0f * ny, 0.0f,
                                3.0f * wx + 3.0f * nx, 3.0f * wy + 3.0f * ny, 0.0f, diagonal);
    EXPECT_FALSE(past.crossed);
}

TEST(CoAAnticheatRulesTest, DoorCrossKeepsBoundaryCrossingsInsideTheDoorway)
{
    // Exactly on the width and height boundaries still counts: the player is inside the doorway volume.
    auto const lateralEdge = CrossDoor(-2.0f, 2.0f, 0.0f, 2.0f, 2.0f, 0.0f);
    EXPECT_TRUE(lateralEdge.crossed);
    EXPECT_NEAR(lateralEdge.lateral, 2.0, 0.001);

    auto const heightEdge = CrossDoor(-2.0f, 0.0f, 4.5f, 2.0f, 0.0f, 4.5f);
    EXPECT_TRUE(heightEdge.crossed);
    EXPECT_NEAR(heightEdge.crossZ, 4.5, 0.001);

    EXPECT_FALSE(CrossDoor(-2.0f, 2.01f, 0.0f, 2.0f, 2.01f, 0.0f).crossed);
    EXPECT_FALSE(CrossDoor(-2.0f, 0.0f, 4.51f, 2.0f, 0.0f, 4.51f).crossed);
}

TEST(CoAAnticheatRulesTest, DoorCrossFlagsSegmentsLeavingAnOccupiedDoorway)
{
    // The door closed on a player standing 0.4 yards inside the doorway: walking out is not a traversal cheat.
    auto const leaving = CrossDoor(0.4f, 0.5f, 1.0f, -2.0f, 0.5f, 1.0f);
    EXPECT_TRUE(leaving.crossed);
    EXPECT_TRUE(leaving.startsInside);
    EXPECT_NEAR(leaving.fromSide, 0.4, 0.001);
    EXPECT_LT(leaving.toSide, 0.0);

    // A player who starts outside the doorway volume is a genuine traversal.
    auto const genuine = CrossDoor(-2.0f, 0.5f, 1.0f, 2.0f, 0.5f, 1.0f);
    EXPECT_TRUE(genuine.crossed);
    EXPECT_FALSE(genuine.startsInside);

    // Standing beside the door (outside its width) is not inside the doorway either.
    auto const beside = CrossDoor(0.4f, 2.5f, 1.0f, -2.0f, 2.5f, 1.0f);
    EXPECT_FALSE(beside.crossed);
    EXPECT_FALSE(beside.startsInside);

    // Inside the plane but above the door frame does not count as an occupied doorway.
    auto const above = CrossDoor(0.4f, 0.5f, 6.0f, -2.0f, 0.5f, 6.0f);
    EXPECT_FALSE(above.crossed);
    EXPECT_FALSE(above.startsInside);
}

TEST(CoAAnticheatRulesTest, DoorCrossStopsAtTheDoorPlaneWithoutLosingTheStep)
{
    // A client may report its previous position exactly on the door plane; the step that leaves it still traverses.
    auto const fromPlane = CrossDoor(0.0f, 0.5f, 1.0f, 1.5f, 0.5f, 1.0f);
    EXPECT_TRUE(fromPlane.crossed);
    EXPECT_FALSE(fromPlane.startsInside);
    EXPECT_NEAR(fromPlane.crossZ, 1.0, 0.001);

    auto const toPlane = CrossDoor(-1.5f, 0.5f, 1.0f, 0.0f, 0.5f, 1.0f);
    EXPECT_TRUE(toPlane.crossed);

    // Sliding inside the plane is neither a crossing nor an occupied-doorway escape.
    auto const inPlane = CrossDoor(0.0f, -1.0f, 1.0f, 0.0f, 1.0f, 1.0f);
    EXPECT_FALSE(inPlane.crossed);
}

TEST(CoAAnticheatRulesTest, ClosedDoorCrossingRequiresClosedAtStartAndNotRecentlyOpened)
{
    EXPECT_TRUE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(true, false));
    EXPECT_FALSE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(true, true));
    EXPECT_FALSE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(false, false));
    EXPECT_FALSE(CoAAnticheat::Rules::ClosedDoorCrossingFlags(false, true));
}
