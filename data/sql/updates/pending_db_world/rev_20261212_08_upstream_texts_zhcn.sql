-- 批次 08：上游合并带出的玩家可见英文文本中文化（4 条，独立批次）
-- 来源：origin/main 上游合并新增/缺失的中文行（详见 docs/coa/zhcn-cleanup/B4-upstream-report.md）
--   712459 coa_client_spell_description.Description（毒素术士 Greater Toxic Pheromones）
--   680456 coa_client_spell_description.Description + ToolTip（时空法师 Temporal Restoration）
--   194109/194112 gameobject_template.name + gameobject_template_locale.zhCN（时光沙漏仪式）
-- 排除：spell_dbc 30758 Name_Lang_enUS='aedm' 判上游笔误/占位，DB 无该行，不写入
-- 规则：只改文本；单事务；守卫当前值；占位符 $a1/$s1/$d/$s2/${...}/$?s574312[...] 原样保留
-- 回滚：rev_20261212_08_upstream_texts_zhcn-rollback.sql.txt
-- 注意：若后续仍执行 zz_coa_spell_descriptions.sql（旧译文文件），它按文件名字典序排在 08 之后会覆盖本批，
--       需清理该文件或在其后重跑本批。

START TRANSACTION;

-- 712459 Description：旧译写死 62 且写成单体，改为团队范围并保留占位符
UPDATE `coa_client_spell_description` SET `Description` = '使 $a1 码内所有小队与团队成员的法术强度提高 $s1，持续 $d。' WHERE `ID` = 712459 AND `Description` = '与一名盟友缔结魔法法令，使其法术强度提高 62。';

-- 680456 Description：旧译写死 30 秒/25%，改为占位符
UPDATE `coa_client_spell_description` SET `Description` = '以恢复魔法环绕自身，持续 $d，使你在战斗中保留 $s2% 的法力恢复速度，并使你的法力恢复速度提高相当于精神 $s1% 的数值。' WHERE `ID` = 680456 AND `Description` = '以恢复魔法环绕自身，持续30 分钟，使你在战斗中保持25%的法力恢复速度，并使你的法力恢复速度提高相当于精神25%的数值。';

-- 680456 ToolTip：旧值缺失（NULL），补与描述同源的占位符文本
UPDATE `coa_client_spell_description` SET `ToolTip` = '$?s574312[${$s2*(100+$574312s1)/100}][$s2]% 的法力恢复速度在战斗中继续生效。法力恢复速度提高相当于精神 $?s574312[${$s1*(100+$574312s1)/100}][$s1]% 的数值。' WHERE `ID` = 680456 AND `ToolTip` IS NULL;

-- 194109 / 194112 世界物体名：Chromatic Orb/Hourglass → 多彩宝珠/多彩沙漏
UPDATE `gameobject_template` SET `name` = '多彩宝珠' WHERE `entry` = 194109 AND `name` = '时间仪式沙漏';
UPDATE `gameobject_template` SET `name` = '多彩沙漏' WHERE `entry` = 194112 AND `name` = '时间沙漏';

-- locale 双写（原无 zhCN 行）：no-op DELETE 后插入
DELETE FROM `gameobject_template_locale` WHERE 1 = 0;

INSERT INTO `gameobject_template_locale`
(`entry`, `locale`, `name`, `castBarCaption`)
VALUES
(194109, 'zhCN', '多彩宝珠', NULL),
(194112, 'zhCN', '多彩沙漏', NULL)
ON DUPLICATE KEY UPDATE
`name` = VALUES(`name`);

COMMIT;
