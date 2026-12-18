---
area: server
type: fixed
audience: admins
title: A teleport edge case no longer aborts the whole worldserver
---
A player whose near-teleport acknowledgement arrives after a far teleport already removed it from the world hit a grid assertion that killed the process. That case is now skipped and logged instead, and the player is linked back in when it re-enters the world.