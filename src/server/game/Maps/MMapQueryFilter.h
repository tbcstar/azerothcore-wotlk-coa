/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#ifndef MMAP_QUERY_FILTER_H
#define MMAP_QUERY_FILTER_H

#include "DetourNavMeshQuery.h"
#include "MapDefines.h"

// The one navmesh query filter the server's own users share: ground only unless water is allowed, with steep ground, magma and slime excluded.
// Bot movement and the debug probe read it from here on purpose. A second copy of these flags would let the probe report a path that the bots
// cannot walk, which is exactly the confusion this header exists to prevent.
namespace MMapQueryFilter
{
    inline void Configure(dtQueryFilter& filter, bool allowWater)
    {
        filter.setIncludeFlags(allowWater ? (NAV_GROUND | NAV_WATER) : NAV_GROUND);
        filter.setExcludeFlags(NAV_GROUND_STEEP | NAV_MAGMA | NAV_SLIME);
        filter.setAreaCost(NAV_WATER, 25.0f);
    }
}

#endif // MMAP_QUERY_FILTER_H