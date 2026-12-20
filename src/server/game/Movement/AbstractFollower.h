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

#ifndef ACORE_ABSTRACTFOLLOWER_H
#define ACORE_ABSTRACTFOLLOWER_H

#include <atomic>
#include <mutex>

class Unit;

class AbstractFollower
{
public:
    explicit AbstractFollower(Unit* target = nullptr) { SetTarget(target); }
    virtual ~AbstractFollower() { SetTarget(nullptr); }

    // Guards every mutation of a target's follower set, whichever thread performs it.
    static std::mutex& SetLock();

    void SetTarget(Unit* unit);
    [[nodiscard]] Unit* GetTarget() const { return _target.load(std::memory_order_acquire); }

private:
    friend class Unit;

    // The target detaches its followers while it leaves the world or is destroyed, on whatever thread
    // does that; the follower must stop referring to the target without calling back into it.
    void DetachFromTarget() { _target.store(nullptr, std::memory_order_release); }

    std::atomic<Unit*> _target{nullptr};
};

#endif
