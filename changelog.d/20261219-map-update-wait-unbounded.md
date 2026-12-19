---
area: server
type: fixed
audience: admins
title: A world tick no longer continues while map updates are still running
---
When the map wait limit expired, the world thread returned from MapMgr::Update with map updates still running on worker threads. Session handlers and world scripts, including the playerbot manager's teleport handling, then modified the same map objects and crashed the process on grid assertions or follower-set corruption. The world thread now waits for every scheduled map update to finish before continuing, and the Map.UpdateWaitLimitMs setting is removed.
