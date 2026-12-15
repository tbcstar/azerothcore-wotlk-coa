---
area: server
type: fixed
audience: admins
title: Invalid-mail cleanup no longer deadlocks the database at startup
---

A fresh start cleared stale mail with three statements on the database worker pool, and two of
them scanned `mail` and `mail_items` with LEFT JOINs pointing in opposite directions, so they
could each hold the rows the other wanted and InnoDB aborted one with `Deadlock found when
trying to get lock`. The cleanups now run in one transaction, in order, on one connection, and a
deadlocked transaction is retried as a whole.