-- Hanhua (zhCN): Ranger quiver and Quills client descriptions pulled from upstream on 2026-12-17.
-- Why: coa_client_spell_description is served to the enUS client, so the rows keep the reworked damage formulas
--      and only the English prose becomes Chinese; every ${...} expression, $token and |cffffffff...|r tag is kept.

START TRANSACTION;

-- The 2026-12-15 file rewrites both rows, so the guard matches its new Description and a stale Chinese row
-- from the earlier pull is rewritten too.
UPDATE `coa_client_spell_description` SET `Description` = '远程技能会射出一支毒箭，在 $500104d 内造成 ${($500104d*1000/$500104t1)*($500104m1+$500104ppl1+$RAP*0.03)} 点自然伤害，最多叠加 $500104u 次。\n\r\n同一时间只能激活 1 个 |cffffffff箭袋|r。\r\n\r\n@ext:与其他 |cffffffff箭袋|r共享冷却时间。:ext@' WHERE `ID` = 800260 AND `Description` = 'Ranged abilities fire a poisoned arrow, dealing ${($500104d*1000/$500104t1)*($500104m1+$500104ppl1+$RAP*0.03)} Nature damage over $500104d, stacks $500104u times.\n\r\nOnly 1 |cffffffffQuiver|r may be active at a time. \r\n\r\n@ext:Shares a cooldown with other |cffffffffQuivers|r.:ext@';
UPDATE `coa_client_spell_description` SET `Description` = '|cffffffff猛击|r、|cffffffff侧击|r与|cffffffff箭刺|r造成的伤害现在会撕裂敌人，使其在 $801472d 内流血，流血总量为 ${(($801472d*1000/$801472t1)+1)*($801472m1+$801472ppl1+$RAP*0.045)} 点自然伤害，最多叠加 $801472u 次。\r\n\r\n|cffffffff箭刺|r造成的伤害现在会将你的持续伤害效果扩散至 $560965a 码内的 $560965i 名敌人，并使其持续时间延长 $/1000;561161s1 秒。' WHERE `ID` = 800077 AND `Description` = 'Damage dealt by |cffffffffWild Strike|r, |cffffffffFlank|r and |cffffffffQuills|r will now tear into enemies, causing them to bleed for ${(($801472d*1000/$801472t1)+1)*($801472m1+$801472ppl1+$RAP*0.045)} Nature damage over $801472d, stacking $801472u times.\r\n\r\nDamage dealt by |cffffffffQuills|r now spreads your periodic effects to $560965i enemies within $560965a yds and extends their duration by $/1000;561161s1 sec.';

COMMIT;
