#ifndef COA_MYTHIC_PLUS_COIN_RULES_H
#define COA_MYTHIC_PLUS_COIN_RULES_H

#include <algorithm>
#include <cmath>
#include <cstdint>

namespace CoAMythicPlusCoins
{
    struct Rules
    {
        uint32_t coinsPerLevel = 50;
        bool softQuadraticEnable = true;
        uint32_t quadraticStartLevel = 10;
        double quadraticFactor = 0.5;
        uint32_t roundToNearest = 5;
        double timeoutMultiplier = 0.60;
        double timeMult1 = 1.00;
        double timeMult2 = 1.15;
        double timeMult3 = 1.30;
        double timeMult4 = 1.45;
    };

    inline uint32_t CalculateMythicCoinBase(Rules const& rules, uint32_t level)
    {
        double const linear = double(rules.coinsPerLevel) * double(level);
        double const over = rules.softQuadraticEnable && level > rules.quadraticStartLevel
            ? double(level - rules.quadraticStartLevel) : 0.0;
        double const base = linear + rules.quadraticFactor * over * over;
        if (rules.roundToNearest > 1)
            return uint32_t(std::max<int64_t>(0, std::llround(base / double(rules.roundToNearest)) * int64_t(rules.roundToNearest)));
        return uint32_t(std::max<int64_t>(0, std::llround(base)));
    }

    inline double CalculateMythicCoinTimeMultiplier(Rules const& rules, bool timed, double remainingRatio)
    {
        if (!timed)
            return rules.timeoutMultiplier;
        if (remainingRatio >= 0.55)
            return rules.timeMult4;
        if (remainingRatio >= 0.40)
            return rules.timeMult3;
        if (remainingRatio >= 0.20)
            return rules.timeMult2;
        return rules.timeMult1;
    }

    inline uint32_t CalculateMythicCoinRunTotal(Rules const& rules, uint32_t level, bool timed, double remainingRatio)
    {
        double const coins = double(CalculateMythicCoinBase(rules, level))
            * CalculateMythicCoinTimeMultiplier(rules, timed, remainingRatio);
        return uint32_t(std::max<int64_t>(0, std::llround(coins)));
    }

    inline uint32_t CalculateMythicFirstClear(uint32_t level, uint32_t base, uint32_t perLevel)
    {
        return base + perLevel * level;
    }
}

#endif
