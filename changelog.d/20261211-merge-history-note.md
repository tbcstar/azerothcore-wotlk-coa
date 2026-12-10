---
area: server
type: changed
audience: admins
title: History note: 864007e9ec is a tool-produced empty merge commit, not a real merge
---
Commit 864007e9ec is a tool-produced empty merge commit: its tree is identical to d1aa5a17a1 and it only adds an extra merge record. The real merge was d1aa5a17a1 (ort, automatic). Do not treat 864007e9ec as a merge base when reading history, and do not rebase the unpublished commits just to remove it.
