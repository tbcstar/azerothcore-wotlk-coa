---
area: game
type: fixed
audience: admins
title: Profession skill-ups award experience, and the checks that explain a missing reward
---

Profession experience is paid once per skill-up and never for gray actions, so a
"profession gives no experience" report is checked in this order:

1. `Rate.XP.Profession` is not 0.
2. `Rate.XP.Profession.BaseFraction` is not 0.
3. The per-profession rate is not 0 (Smelting and Lockpicking are 0 on purpose).
4. The character is not at max level; `Player::GiveXP` drops any award at max level.
5. The action was not gray: gray actions award 0 and `Rate.XP.Profession.Gray` no
   longer applies, while `SkillChance.Grey` still decides whether gray actions can
   raise the skill at all.
