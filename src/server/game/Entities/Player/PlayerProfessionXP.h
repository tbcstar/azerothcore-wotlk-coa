/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef PLAYER_PROFESSION_XP_H
#define PLAYER_PROFESSION_XP_H

#include "Define.h"

#include <algorithm>
#include <limits>

namespace PlayerProfessionXP
{
    enum class Difficulty : uint8
    {
        Gray,
        Green,
        Yellow,
        Orange
    };

    inline Difficulty DifficultyFor(uint32 current, uint32 gray, uint32 green, uint32 yellow)
    {
        if (current >= gray)
            return Difficulty::Gray;
        if (current >= green)
            return Difficulty::Green;
        if (current >= yellow)
            return Difficulty::Yellow;
        return Difficulty::Orange;
    }

    inline bool ShouldReward(Difficulty difficulty, bool skillIncreased, double grayRate = 0.0)
    {
        if (!skillIncreased)
            return false;

        return difficulty != Difficulty::Gray || grayRate > 0.0;
    }

    inline double DifficultyRate(Difficulty difficulty, double gray, double green, double yellow, double orange)
    {
        switch (difficulty)
        {
            case Difficulty::Gray:
                return gray;
            case Difficulty::Green:
                return green;
            case Difficulty::Yellow:
                return yellow;
            case Difficulty::Orange:
            default:
                return orange;
        }
    }

    inline uint32 Award(double amount)
    {
        if (amount <= 0.0)
            return 0;

        double const capped = std::min(amount, double(std::numeric_limits<uint32>::max()));
        return std::max<uint32>(1u, static_cast<uint32>(capped));
    }
}

#endif
