#ifndef MOD_COA_ANTICHEAT_RULES_H
#define MOD_COA_ANTICHEAT_RULES_H

#include <algorithm>
#include <cmath>
#include <cstdint>

namespace CoAAnticheat
{
namespace Rules
{
inline float HorizontalDistance(float x1, float y1, float x2, float y2)
{
    return static_cast<float>(std::hypot(static_cast<double>(x2) - x1, static_cast<double>(y2) - y1));
}

inline float Distance3D(float x1, float y1, float z1, float x2, float y2, float z2)
{
    double const dx = static_cast<double>(x2) - x1;
    double const dy = static_cast<double>(y2) - y1;
    double const dz = static_cast<double>(z2) - z1;
    return static_cast<float>(std::sqrt(dx * dx + dy * dy + dz * dz));
}

inline double AllowedDistance(double speed, std::uint32_t windowMs, double tolerance, std::uint32_t latencyMs,
                              double floorYards)
{
    double const seconds = static_cast<double>(windowMs) / 1000.0;
    double const lagSeconds = static_cast<double>(latencyMs) / 1000.0;
    double const safeSpeed = std::max(speed, 0.0);
    double const safeTolerance = std::max(tolerance, 0.0);
    return safeSpeed * seconds * (1.0 + safeTolerance) + safeSpeed * lagSeconds + std::max(floorYards, 0.0);
}

inline bool IsClientTimeRegression(std::uint32_t lastClientMs, std::uint32_t clientMs, std::uint32_t toleranceMs)
{
    return lastClientMs != 0 && clientMs + toleranceMs < lastClientMs;
}

inline double VerticalRatio(double dz, double horizontal)
{
    double const vertical = std::fabs(dz);
    double const sideways = std::fabs(horizontal);
    if (vertical <= 0.0)
        return 0.0;
    return vertical / std::sqrt(vertical * vertical + sideways * sideways);
}

inline bool IsVerticalClimb(double dz, double horizontal, double minRise, double maxHorizontalRatio)
{
    if (dz < std::max(minRise, 0.0))
        return false;
    return std::fabs(horizontal) <= dz * std::max(maxHorizontalRatio, 0.0);
}

inline bool ExceedsRate(std::uint32_t count, std::uint32_t windowMs, std::uint32_t limitPerSecond)
{
    if (windowMs == 0)
        return false;
    return static_cast<std::uint64_t>(count) * 1000u > static_cast<std::uint64_t>(limitPerSecond) * windowMs;
}

struct DoorCross
{
    bool crossed{false};
    bool startsInside{false};
    double fromSide{0.0};
    double toSide{0.0};
    double lateral{0.0};
    double crossZ{0.0};
    double directDistance{0.0};
};

inline DoorCross CheckDoorCross(float fromX, float fromY, float fromZ, float toX, float toY, float toZ,
                                float doorX, float doorY, float doorZ, float doorOrientation, float halfWidth,
                                float belowDoor, float aboveDoor, float insidePlane)
{
    DoorCross result;
    result.directDistance = Distance3D(fromX, fromY, fromZ, toX, toY, toZ);

    double const normalX = std::cos(static_cast<double>(doorOrientation));
    double const normalY = std::sin(static_cast<double>(doorOrientation));
    double const widthX = -normalY;
    double const widthY = normalX;
    double const fromSide = (static_cast<double>(fromX) - doorX) * normalX +
                            (static_cast<double>(fromY) - doorY) * normalY;
    double const toSide = (static_cast<double>(toX) - doorX) * normalX +
                          (static_cast<double>(toY) - doorY) * normalY;
    result.fromSide = fromSide;
    result.toSide = toSide;

    double const fromLateral = (static_cast<double>(fromX) - doorX) * widthX +
                               (static_cast<double>(fromY) - doorY) * widthY;
    double const safeHalfWidth = std::max(halfWidth, 0.0f);
    double const zMin = static_cast<double>(doorZ) - std::max(belowDoor, 0.0f);
    double const zMax = static_cast<double>(doorZ) + std::max(aboveDoor, 0.0f);

    // A door that closes (or is scripted shut) while a player stands in the doorway leaves them inside it.
    // Walking out of a doorway the player already occupied is not a traversal cheat, so the caller can skip it.
    double const safeInsidePlane = std::max(insidePlane, 0.0f);
    result.startsInside = std::fabs(fromSide) > 0.05 && std::fabs(fromSide) <= safeInsidePlane &&
                          std::fabs(fromLateral) <= safeHalfWidth && fromZ >= zMin && fromZ <= zMax;

    double t = 0.0;
    if (fromSide == 0.0 && toSide == 0.0)
        return result;

    if (fromSide == 0.0)
        t = 0.0;
    else if (toSide == 0.0)
        t = 1.0;
    else
    {
        if ((fromSide > 0.0) == (toSide > 0.0))
            return result;

        t = fromSide / (fromSide - toSide);
        if (t <= 0.0 || t >= 1.0)
            return result;
    }

    double const crossX = static_cast<double>(fromX) + (static_cast<double>(toX) - fromX) * t;
    double const crossY = static_cast<double>(fromY) + (static_cast<double>(toY) - fromY) * t;
    result.crossZ = static_cast<double>(fromZ) + (static_cast<double>(toZ) - fromZ) * t;
    result.lateral = (crossX - doorX) * widthX + (crossY - doorY) * widthY;

    if (std::fabs(result.lateral) > safeHalfWidth)
        return result;
    if (result.crossZ < zMin || result.crossZ > zMax)
        return result;

    result.crossed = true;
    return result;
}

inline bool ClosedDoorCrossingFlags(bool doorClosedAtSegmentStart, bool recentlyOpened)
{
    return doorClosedAtSegmentStart && !recentlyOpened;
}
}
}

#endif
