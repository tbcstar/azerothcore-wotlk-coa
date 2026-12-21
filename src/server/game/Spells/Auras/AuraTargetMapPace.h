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

#ifndef AURA_TARGET_MAP_PACE_H
#define AURA_TARGET_MAP_PACE_H

#include <algorithm>
#include <atomic>
#include <cstddef>
#include <cstdint>

// Every aura looks for its targets again twice a second, and at thousands of bots that is a third of the whole map
// update. Around bots no player can see, the same work is done less often. Pure, for the tests.
namespace AuraTargetMapPace
{
constexpr std::int32_t NORMAL = 500;            // milliseconds, for everyone
constexpr std::uint32_t REFRESH = 1000;         // how often each bot is told whether a player may see it
constexpr float UNSEEN_RANGE = 150.0f;          // yards, at least
constexpr float UNSEEN_MARGIN = 50.0f;          // beyond the visibility range of the map
constexpr std::int32_t SHORT_AURA = 10000;      // an aura this short would be over before a late target gets it

// A bot alone: in the open world, no player in its group, none near it.
inline bool Unseen(bool headlessBot, bool openWorld, bool playerInGroup, bool playerNear)
{
    return headlessBot && openWorld && !playerInGroup && !playerNear;
}

// An aura whose timing decides nothing in a fight.
inline bool CanWait(bool onUnit, bool enemyArea, bool periodic, bool channeled, bool scriptPicksTargets,
    std::int32_t maxDuration)
{
    return onUnit && !enemyArea && !periodic && !channeled && !scriptPicksTargets &&
        (maxDuration < 0 || maxDuration >= SHORT_AURA);
}

// The next interval. unseen is the configured one, 0 when the aura must keep the normal pace. The first is drawn
// between both, then each aura keeps its own, up to a fifth longer: they do not all fall on the same update.
inline std::int32_t Next(std::int32_t unseen, bool alreadySlow, std::uint64_t sequence)
{
    if (unseen <= NORMAL)
        return NORMAL;

    std::uint32_t const spread = static_cast<std::uint32_t>(sequence) * 2654435761u >> 16;
    if (!alreadySlow)
        return NORMAL + static_cast<std::int32_t>(spread % static_cast<std::uint32_t>(unseen - NORMAL + 1));
    return unseen + static_cast<std::int32_t>(spread % static_cast<std::uint32_t>(unseen / 5 + 1));
}

// Aura.OwnerFastPath and Aura.OwnerFastPath.Check, read again once a second by MapMgr::Update.
inline std::atomic<bool> ownerFastPath{true};
inline std::atomic<bool> ownerFastPathCheck{false};

// An aura without any area effect has one possible target, its owner. Once it is there with all its effects, and as long
// as no script has a say in it, the whole search can only answer "nothing to do". At the least doubt: search.
struct OwnerState
{
    bool onUnit = false;              // not a ground effect
    bool scriptPicksTargets = false;
    std::uint8_t effects = 0;         // the effects of the aura
    std::uint8_t plainEffects = 0;    // those that apply to the owner only
    std::size_t applications = 0;
    bool onOwner = false;             // the one application is on the owner
    bool beingRemoved = false;        // that application is on its way out
    std::uint8_t appliedEffects = 0;  // its effects
    bool ownerInWorld = false;        // and not being removed from it
};

inline bool OwnerServed(OwnerState const& s)
{
    return s.onUnit && !s.scriptPicksTargets && s.effects && s.plainEffects == s.effects && s.applications == 1 &&
        s.onOwner && !s.beingRemoved && s.appliedEffects == s.effects && s.ownerInWorld;
}

// A player came: what is left to wait is never more than the normal pace.
inline std::int32_t Remaining(std::int32_t left, bool unseen)
{
    return unseen ? left : std::min(left, NORMAL);
}
}

#endif
