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

#include "AbstractFollower.h"
#include "Unit.h"

std::mutex& AbstractFollower::SetLock()
{
    static std::mutex lock;
    return lock;
}

void AbstractFollower::SetTarget(Unit* unit)
{
    // The follower is updated on the thread of the map it moves through, which need not be the map or
    // the thread of its target. Registration and unregistration hold SetLock(), like the target's own
    // detach path, so a detach never runs between the two halves of a retarget. A target that is
    // closing its set refuses the registration and the follower stays detached.
    std::lock_guard<std::mutex> guard(SetLock());

    Unit* previous = _target.load(std::memory_order_relaxed);
    if (previous == unit)
        return;

    if (previous)
        previous->RemoveFollowerLocked(this);

    if (unit && !unit->TryAddFollowerLocked(this))
        unit = nullptr;

    _target.store(unit, std::memory_order_release);
}
