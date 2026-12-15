---
area: server
type: fixed
audience: admins
title: Item and money saves take the character row before the inventory rows
---

Item moves, mail attachments, auctions, guild vaults, prestige hand-ins and companion gear and
trade saves wrote `character_inventory` before the `characters` row, while `Player::SaveToDB`
writes the character row first. Two saves of the same character could therefore each hold what
the other was waiting for, and the server logged `Deadlock found when trying to get lock` and
rolled one of them back. Those paths now write the character row first, the order a normal
character save uses.