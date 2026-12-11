---
area: game
type: fixed
audience: admins
title: Profession skill-ups award experience, and the checks that explain a missing reward
---

Profession experience is paid once per skill-up, and gray actions pay nothing
unless `Rate.XP.Profession.Gray` is set, so a "profession gives no experience"
report is checked in this order:

1. `Rate.XP.Profession` is not 0.
2. `Rate.XP.Profession.BaseFraction` is not 0.
3. The per-profession rate is not 0 (Lockpicking is 0 on purpose).
4. The character is not at max level; `Player::GiveXP` drops any award at max level.
5. The action was not gray, or `Rate.XP.Profession.Gray` is above 0: gray
   actions award 0 by default and are scaled by that rate when it is positive,
   while `SkillChance.Grey` still decides whether gray actions can raise the
   skill at all.

Fishing follows the same rule: a successful catch pays only when that catch
also raised the skill, so a capped fishing skill pays nothing; its per-catch
weight is `Rate.XP.Profession.Fishing` (default 1.0).

Smelting is a mining craft and pays by `Rate.XP.Profession.Smelting`, whose
default is now 1.0 instead of 0: one ore pays mining experience when it is
harvested and smelting experience when it becomes a bar, and the two together
stay at 1.47x a mining orange skill-up. The craft path is the same chain as
gathering: `Spell::DoCreateItem` calls `Player::UpdateCraftSkill`, which only
rewards when `UpdateSkillPro` actually raised the skill, and the award then
goes through `Rate.XP.Global` and the weekend experience module.
