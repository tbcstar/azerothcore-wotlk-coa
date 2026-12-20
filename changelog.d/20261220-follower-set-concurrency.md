---
area: server
type: fixed
audience: admins
title: Map update threads no longer tear a unit's follower set
---
A follower is updated on the thread of the map it moves through, which is not necessarily the map or the thread of its target, and the world thread detaches followers while the target leaves the world or is destroyed. Those threads modified the target's follower set without synchronisation, so its bucket chain tore and the process died reading a null node (the 2026-12-20 crashes in MotionMaster::DirectExpire on a MapUpdater worker). The set now has one lock for registration, removal and detach, a follower keeps its target in an atomic pointer, and a unit that is being destroyed refuses late registrations. The `MapUpdate.Threads` setting can stay above one.
