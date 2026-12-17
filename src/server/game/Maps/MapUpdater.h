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

#ifndef _MAP_UPDATER_H_INCLUDED
#define _MAP_UPDATER_H_INCLUDED

#include "Define.h"
#include "PCQueue.h"
#include <condition_variable>
#include <mutex>
#include <unordered_set>
#include <thread>
#include <atomic>

class Map;
class UpdateRequest;

class MapUpdater
{
public:
    // Default of Map.UpdateWaitLimitMs, the upper bound of the wait in MapMgr::Update for the map
    // updates it scheduled. Exceeding it means one map update needs longer than the whole world
    // tick, so the delayed updates are skipped for this tick and retried on the next one instead
    // of stalling the world thread for as long as that map needs.
    static constexpr uint32 MAP_UPDATE_WAIT_LIMIT_DEFAULT_MS = 250;

    MapUpdater();
    ~MapUpdater() = default;

    void schedule_task(UpdateRequest* request);
    // Schedules the update unless this map already has one in flight; a map that is still being
    // updated must not be queued again, the timespan would then be applied twice.
    bool try_schedule_update(Map& map, uint32 diff, uint32 s_diff);
    void schedule_map_preload(uint32 mapid);
    void schedule_lfg_update(uint32 diff);
    void wait();
    // Waits at most maxMs for the pending requests; false means they are still running.
    bool wait(uint32 maxMs);
    void activate(std::size_t num_threads);
    void deactivate();
    bool activated();
    void update_finished();
    void map_update_finished(Map const& map);
    // True while an update scheduled for this map is still queued or running on a worker thread.
    // The map must not be unloaded or deleted while this is true: the teardown would pull the
    // objects out from under that update (RemoveFromGrid() then asserts IsInGrid(), Object.h:376).
    bool IsUpdateInFlight(Map const& map) const;

private:
    void WorkerThread();
    ProducerConsumerQueue<UpdateRequest*> _queue;
    std::atomic<int> pending_requests;  // Use std::atomic for pending_requests to avoid lock contention
    std::atomic<bool> _cancelationToken;  // Atomic flag for cancellation to avoid race conditions
    std::vector<std::thread> _workerThreads;
    std::mutex _lock; // Mutex and condition variable for synchronization
    std::condition_variable _condition;
    mutable std::mutex _inFlightLock;
    std::unordered_set<Map const*> _inFlightMaps;
};

#endif //_MAP_UPDATER_H_INCLUDED
