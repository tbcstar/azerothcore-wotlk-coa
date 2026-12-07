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
}
}

#endif
