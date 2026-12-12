# B2b NPC 名与任务标题（ItemTranslator 扩大采纳，用户 2026-12-12 裁决）

复核状态：用户已授权扩大采纳（2026-12-12），本批为 IT 词库口径替换，**抽样请抽查**；「双表打架」以主表为准、「疑 ID 错位」按 ID 覆盖并在 review-SKIPPED.tsv 标「已按授权替换，请抽查」。

- 来源：ItemTranslator 词库（`Quest_Name_Map`/`Name-*` 主表优先，`QuestData_CN`/`Name-enUS` 为辅）；ID 按当前 DB 行取。
- 范围：`creature_template.name`、`quest_template.LogTitle` 的 base 值 + 对应 locale `zhCN`（`creature_template_locale.Name`、`quest_template_locale.Title`）同源双写。
- 总量：**2018 条** = creature 271 + quest 标题 1747；locale 已有 zhCN 行 2,005 条（ON DUPLICATE KEY UPDATE），本批新建 18 条（creature 2 + 标题 16）；未回填 0。
- 排除：术语归一经替换后与现值相同 11 条（盗贼→潜行者等，见 B2-report 例外），坏条目/缺条目/ID 不可信按 review-SKIPPED.tsv。
- 守卫：base 用当前 DB 中文名；locale 的 INSERT..SELECT 以 base 旧值/新值为条件，先 locale 后 base；重复执行第二次 0 行。
- 回滚：`docs/coa/zhcn-cleanup/B2b-rollback.sql.txt`（base 与 locale 同时回滚；locale 原无行则删除）。
- 抽样 20 条：

| # | 类别 | 表 | ID | 旧译文（现库） | 新译文（词库） |
|---|---|---|---|---|---|
| 1 | 双表打架 | creature_template | 261 | 卫兵托马斯 | 卫兵拖马斯 |
| 2 | 双表打架 | creature_template | 18408 | 监护者莫布吉尔 | 监护者埃欧罗 |
| 3 | 双表打架 | creature_template | 33548 | 安妮拉·索隆 | 安妮拉·修伦 |
| 4 | 双表打架 | quest_template | 9257 | 埃提耶什，守护者的传说之杖 | 阿泰丝，守护者之杖 |
| 5 | 双表打架 | quest_template | 10561 | 时光守护者：崇敬 | 时光守望者的崇敬 |
| 6 | 双表打架 | quest_template | 11319 | 暗魂守护者的种子 | 黑魂看守者种子 |
| 7 | 双表打架 | quest_template | 11519 | 失落的古神之盾 | 失落的阿萨瑞特之盾 |
| 8 | 双表打架 | quest_template | 11675 | 死亡的解脱 | 合宜的死 |
| 9 | 双表打架 | quest_template | 11972 | 埃霍恩的碎片 | 艾胡恩裂片 |
| 10 | 双表打架 | quest_template | 12178 | 给克雷娜送货 | 交货给克莲娜 |
| 11 | 双表打架 | quest_template | 12444 | 黑水伐木场的战斗 | 黑河前哨战 |
| 12 | 双表打架 | quest_template | 12669 | 当前为止，一切很糟 | 目前为止一切都很糟 |
| 13 | 双表打架 | quest_template | 12889 | 原型机控制台 | 标准控制台 |
| 14 | 双表打架 | quest_template | 13087 | 诺森德的厨师 | 北方厨艺 |
| 15 | 双表打架 | quest_template | 13331 | 盲目的联盟 | 别让联盟重见天日 |
| 16 | 双表打架 | quest_template | 14032 | 清剿狗头人营地 | 清理狗头人营地 |
| 17 | 双表打架 | quest_template | 24614 | 为大酋长准备的礼物 | 给大酋长的礼物 |
| 18 | 疑ID错位(零共有字) | creature_template | 38558 | 内线米查尔 | 渗透者敏加 |
| 19 | 疑ID错位(零共有字) | quest_template | 11574 | 危在旦夕 | 千钧一发 |
| 20 | 疑ID错位(零共有字) | quest_template | 12683 | 燃烧的唾液 | 十万火急 |

变更记录：
- 2026-12-12 新建。用户裁决扩大授权后生成；「疑 ID 错位」25 条任务标题为按 ID 覆盖，请抽查是否误配。
