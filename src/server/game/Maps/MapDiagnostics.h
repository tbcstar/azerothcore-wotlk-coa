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

#ifndef _MAP_DIAGNOSTICS_H_INCLUDED
#define _MAP_DIAGNOSTICS_H_INCLUDED

#include "GameTime.h"
#include <atomic>

// Rate limit for diagnostics that can repeat on every map update. Each call site owns its own
// budget, so a state that keeps recurring shows up in the log instead of disappearing behind a
// flood, and a healthy server writes nothing at all.
inline bool MapDiagnosticDue(std::atomic<long long>& lastReportSeconds, long long intervalSeconds = 60)
{
    long long const now = GameTime::GetGameTime().count();
    long long last = lastReportSeconds.load(std::memory_order_relaxed);
    if (now - last < intervalSeconds)
    {
        return false;
    }

    return lastReportSeconds.compare_exchange_strong(last, now, std::memory_order_relaxed);
}

#endif //_MAP_DIAGNOSTICS_H_INCLUDED