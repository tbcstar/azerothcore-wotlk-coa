-- 2026-12-23: put Temporal Restoration 680456 and Greater Toxic Pheromones 712459 back into Chinese.
-- rev_20261211_11 replaced the 680456 coa_client_spell_description row with English on 12-11, so the
-- guarded Chinese UPDATEs in rev_20261212_08 (guard: old Chinese text / NULL ToolTip) matched nothing;
-- the 712459 guard expected an older wording that was already gone. Re-apply the same translations
-- against the English values the table holds now. Guards keep the English source, so a rerun or a
-- later rewording is left alone.
START TRANSACTION;

UPDATE `coa_client_spell_description` SET `Description` = '以恢复魔法环绕自身，持续 $d，使你在战斗中保留 $s2% 的法力恢复速度，并使你的法力恢复速度提高相当于精神 $s1% 的数值。' WHERE `ID` = 680456 AND `Description` = 'Surround yourself with restorative magic for $d, allows $s2% of your mana regeneration to continue during combat and increases your mana regeneration by $s1% of your Spirit.';
UPDATE `coa_client_spell_description` SET `ToolTip` = '$?s574312[${$s2*(100+$574312s1)/100}][$s2]% 的法力恢复速度在战斗中继续生效。法力恢复速度提高相当于精神 $?s574312[${$s1*(100+$574312s1)/100}][$s1]% 的数值。' WHERE `ID` = 680456 AND `ToolTip` = '$?s574312[${$s2*(100+$574312s1)/100}][$s2]% of your mana regeneration continues in combat. Mana regeneration increased by $?s574312[${$s1*(100+$574312s1)/100}][$s1]% of your Spirit.';

UPDATE `coa_client_spell_description` SET `Description` = '使 $a1 码内所有小队与团队成员的法术强度提高 $s1，持续 $d。' WHERE `ID` = 712459 AND `Description` = 'Increase the spell power of all party and raid members within $a1 yds by $s1 for $d.';

COMMIT;
