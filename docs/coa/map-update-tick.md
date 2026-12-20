# Map update tick

What one world tick does to map objects, which bounds keep it short, and how to measure a change to it.
The code is `src/server/game/Maps/Map.cpp`, `Map.h`, `MapUpdater.cpp` and `MapMgr.cpp`.

## The rotation

`MapMgr::Update` (`src/server/game/Maps/MapMgr.cpp:441`) advances four timers and runs at most one update step per
tick. Step 0 updates world maps, step 1 battlegrounds and arenas, step 2 dungeons. `i_timer[3]`, fed by
`MapUpdateInterval` (10 ms in `worldserver.conf.dist`), is the rotation gate: when it has passed, the step counter
resets to 0 (`src/server/game/Maps/MapMgr.cpp:599`). The step's map timespan is its own timer's content, so every
map is updated once per rotation, and the rotation is one `MapUpdateInterval`, not one tick.

Only the step that updates a given map carries a non-zero `t_diff` into it. The other steps call
`Map::Update(0, s_diff)`, which keeps sessions and private world systems alive but does no object sweep.

## Waiting for the map workers

The world thread does not update the maps itself; it schedules them on the `MapUpdater` workers and waits
(`src/server/game/Maps/MapMgr.cpp:520` for the simulated path, `:562` for the normal one) until every scheduled or
nested request has finished (`MapUpdater::wait`, `src/server/game/Maps/MapUpdater.cpp:125`). The wait is
unconditional: session handlers and world scripts such as the playerbot manager's teleport handling run on the world
thread and modify map objects, so they must never run concurrently with a map update on a worker thread. A bounded
wait (removed `Map.UpdateWaitLimitMs`) left slow map updates running while the world thread continued, and the two
threads then aborted the process in grid assertions or follower-set corruption.

`MapUpdater::try_schedule_update` (`src/server/game/Maps/MapUpdater.cpp:144`) refuses to schedule a map that
already has an update in flight, because scheduling it again would apply its timespan twice. In that case the
step's `DelayedUpdate`s are skipped and the step is retried on the next tick with everything it has accumulated
(`src/server/game/Maps/MapMgr.cpp:566`).

The wait serialises the world thread with the workers, not the workers with each other: `MapUpdate.Threads` may be
above one, and maps update concurrently. A follower moves on the thread of its own map, while its target may be
updated by another worker or detached by the world thread when it leaves the world, so every mutation of a unit's
follower set takes `AbstractFollower::SetLock()`: registering in `AbstractFollower::SetTarget`, unregistering there
and in `Unit::RemoveFollowerLocked`, and the detach in `Unit::RemoveAllFollowers` and `Unit::~Unit`, which also
refuses further registrations. Without it the set's bucket chain tears under a concurrent erase and the process
dies inside `std::_Hashtable::_M_erase` on a worker thread.

## What one full map update does

`Map::Update` (`src/server/game/Maps/Map.cpp:448`) on the tick that carries `t_diff`:

1. `_mapCollisionData` dynamic tree update.
2. The updatable-object list recheck timer advances on `s_diff`, the wall clock, not on `t_diff`
   (`src/server/game/Maps/Map.cpp:456`). `t_diff` is only one step of the rotation, so advancing the timer with it
   tied the recheck interval to the rotation length instead of to `UPDATABLE_OBJECT_LIST_RECHECK_TIMER`
   (`src/server/game/Maps/Map.h:100`).
3. Player cell marking: `resetMarkedCells()` once per cycle (`src/server/game/Maps/Map.cpp:494`) and then
   `MarkNearbyCellsOf` for the players of one frame, `playerIndex % MAP_CELL_MARK_FRAMES == _cellMarkFrame`
   (`:511`). `MAP_CELL_MARK_FRAMES` (`src/server/game/Maps/Map.h:106`) spreads the per-player scan over three full
   ticks. The cell set is complete when the last frame is done, and only then is pruning allowed (`:528`, `:535`).
   A player whose cells were not marked yet keeps its objects because pruning is not allowed until the cycle ends.
4. `Map::UpdateNonPlayerObjects` (`src/server/game/Maps/Map.cpp:575`): private world systems every tick; updatable
   objects round-robin, bounded by `MAP_UPDATE_OBJECT_BUDGET_MS` (`src/server/game/Maps/Map.h:105`, 4 ms per full
   tick, 0 disables the bound, checked at `:652`). The cursor carries over, so an object skipped by the budget is
   visited on the next full tick with the `t_diff` it accumulated (`_pendingUpdateDiff`, `:603` and `:625`), and it
   is removed only after `_notNeededCheck >= 2` (`:637`), so a skipped round cannot prune a live object.

## Bounds

| Bound | Where | Meaning |
|---|---|---|
| `UPDATABLE_OBJECT_LIST_RECHECK_TIMER` | `src/server/game/Maps/Map.h:100` | Wall-clock interval of the cell-mark / prune cycle. |
| `MAP_CELL_MARK_FRAMES` | `src/server/game/Maps/Map.h:106` | Full ticks the per-player cell mark cycle is split over. |
| `MAP_UPDATE_OBJECT_BUDGET_MS` | `src/server/game/Maps/Map.h:105` | Per-tick budget of the updatable-object round-robin; 0 disables it. |

## Measuring

- From outside the process: sample `/proc/<pid>/task/<tid>/stat` for the world thread and the map worker threads and
  report the share of `S` samples, the length of each `S` run (median, p90, p99, max), the tick period and how many
  workers are runnable at once. A healthy run returns the world thread to `R` every tick with every `S` run well
  below a tick.
- `.server info` on the console prints the average, median, p95, p99 and max of the last 500 world updates.
- `MinRecordUpdateTimeDiff` in `worldserver.conf` logs any world update over that threshold; lower it to see the
  distribution, and put it back afterwards.
- `CoaBots.Perf` (`etc/modules/mod_coa_playerbots.conf`) writes per-phase histograms; the `core_*` and `map_*` phases
  need `COA_WORLD_PROCESSING_OBSERVER` at build time.
- Do not measure by reducing the number of players or bots: that changes the workload, not the cost.

## Writing new per-tick work

Any new per-tick work must be bounded by a budget the tick can stop at, or carried to the next tick by a cursor, the
way the updatable-object budget and the cell-mark frames do. Work that scales with the number of players belongs in
the frame split, with a pruning decision taken only when the cycle is complete.
