# 随访：Worldforged 为主的影响预演 + 上游 4 条英文清单（2026-12-12）

## 一、Worldforged 为主：影响预演（未出 SQL，待用户裁决）

前置：WF 物品对照 13,979 行（item_id,name_en,name_zhCN）。「WF 为主」= 同名物品用 WF 中文名覆盖现有译文。

| 口径 | 数量 |
|---|---|
| WF 与当前 DB 不一致（若全量覆盖会改的物品名） | **10,938** 条 |
| WF 与当前 DB 一致 | 3,041 条 |
| B1（IT 口径 12,740 条）中 WF 有该物品且译名不同（会翻掉 IT） | **13** 条 |
| B1 中 WF 没有该物品（保留 IT 结果，不受影响） | 12,727 条 |
| B1 中 WF 与 IT 一致 | 0 条 |
| WF 地图名条目总数（zone_names_zhCN.csv） | 310 条 |
| 地图名与现 AreaTable 中文完全同名（已一致，下界） | 209 条 |
| 地图名其余（改？无法判定：无 enUS AreaTable 可对齐） | 101 条 |

- 物品结论：WF 全量覆盖会改动 10,938 条物品名；对已复核的 B1 只翻掉 13 条（全部是「世界锻造/世界铸造卷轴」系列：WF 统一用「世界铸造卷轴：xxx」+ 部分技能名不同，IT 为旧译「世界锻造卷轴：xxx」）。若用户接受这 13 条的变化，可用独立「WF 覆盖批次」做，且 12,727 条 B1 结果原样保留，不推翻 B1。
- 地图名结论：310 条属客户端 AreaTable.dbc，不在 SQL 范围；与现中文完全同名仅 209 条，其余无法安全对齐（ascension-live 的 common.MPQ 无 AreaTable.dbc，中文包 AreaTable.dbc 只有本地化列=中文、无 enUS 名称可供 ID 对齐），因此**地图名改动数无法给出可信下界**，若做需在客户端改包批里逐条人工核对，建议本轮不做。

### 20 条物品三方对照（原文 / IT / WF / 现 DB）

| # | ID | 英文原文（WF name_en） | IT 译文 | WF 译文（拟用） | 当前 DB |
|---|---|---|---|---|---|
| 1 | 100369 | Worldforged Scroll: Flameburst | (词库无) | 世界铸造卷轴：烈焰爆发 | 世铸卷轴：烈焰爆发 |
| 2 | 131059 | Worldforged Scroll: Faerie Blink | (词库无) | 世界铸造卷轴：精灵闪现 | 世铸卷轴：精灵闪跃 |
| 3 | 132418 | Worldforged Scroll: Saber Slash | (词库无) | 世界铸造卷轴：军刀猛刺 | 世铸卷轴：军刀斩击 |
| 4 | 132426 | Worldforged Scroll: Screams of the Past | (词库无) | 世界铸造卷轴：往日尖啸 | 世铸卷轴：往昔尖啸 |
| 5 | 132599 | Worldforged Scroll: Earthborer Acid | (词库无) | 世界铸造卷轴：地噬酸液 | 世铸卷轴：钻地酸液 |
| 6 | 132626 | Worldforged Scroll: Troll Sweat | (词库无) | 世界铸造卷轴：巨魔之汗 | 世铸卷轴：巨魔的汗水 |
| 7 | 132636 | Worldforged Scroll: Water Geyser | (词库无) | 世界铸造卷轴：喷泉 | 世铸卷轴：水柱 |
| 8 | 132637 | Worldforged Scroll: Disciple of Arugal | (词库无) | 世界铸造卷轴：阿鲁高的信徒 | 世铸卷轴：阿鲁高的门徒 |
| 9 | 132690 | Worldforged Scroll: Veil Of Shadows | (词库无) | 世界铸造卷轴：暗影帷幕 | 世铸卷轴：暗影面纱 |
| 10 | 132693 | Worldforged Scroll: Firefall | (词库无) | 世界铸造卷轴：火焰星落 | 世铸卷轴：火落 |
| 11 | 132698 | Worldforged Scroll: Maggot Trap | (词库无) | 世界铸造卷轴：蛆虫陷阱 | 世铸卷轴：蛆虫陷阱 |
| 12 | 132704 | Worldforged Scroll: Silence in the Library | (词库无) | 世界铸造卷轴：图书馆肃静 | 世铸卷轴：图书馆的寂静 |
| 13 | 134869 | Worldforged Scroll: Primal Tide | (词库无) | 世界铸造卷轴：源生之潮 | 世铸卷轴：原始之潮 |
| 14 | 100369 | Worldforged Scroll: Flameburst | (词库无) | 世界铸造卷轴：烈焰爆发 | 世铸卷轴：烈焰爆发 |
| 15 | 131059 | Worldforged Scroll: Faerie Blink | (词库无) | 世界铸造卷轴：精灵闪现 | 世铸卷轴：精灵闪跃 |
| 16 | 132418 | Worldforged Scroll: Saber Slash | (词库无) | 世界铸造卷轴：军刀猛刺 | 世铸卷轴：军刀斩击 |
| 17 | 132426 | Worldforged Scroll: Screams of the Past | (词库无) | 世界铸造卷轴：往日尖啸 | 世铸卷轴：往昔尖啸 |
| 18 | 132599 | Worldforged Scroll: Earthborer Acid | (词库无) | 世界铸造卷轴：地噬酸液 | 世铸卷轴：钻地酸液 |
| 19 | 132626 | Worldforged Scroll: Troll Sweat | (词库无) | 世界铸造卷轴：巨魔之汗 | 世铸卷轴：巨魔的汗水 |
| 20 | 132636 | Worldforged Scroll: Water Geyser | (词库无) | 世界铸造卷轴：喷泉 | 世铸卷轴：水柱 |

### 20 条 WF 地图名抽样（供人工判断；现译无法自动对齐）

| # | wma_id | 英文 | WF 中文 |
|---|---|---|---|
| 1 | 4 | Durotar | 杜隆塔尔 |
| 2 | 9 | Mulgore | 莫高雷 |
| 3 | 11 | The Barrens | 贫瘠之地 |
| 4 | 13 | Kalimdor | 卡利姆多 |
| 5 | 14 | Eastern Kingdoms | 东部王国 |
| 6 | 15 | Alterac Mountains | 奥特兰克山脉 |
| 7 | 16 | Arathi Highlands | 阿拉希高地 |
| 8 | 17 | Badlands | 荒芜之地 |
| 9 | 19 | Blasted Lands | 诅咒之地 |
| 10 | 20 | Tirisfal Glades | 提瑞斯法林地 |
| 11 | 21 | Silverpine Forest | 银松森林 |
| 12 | 22 | Western Plaguelands | 西瘟疫之地 |
| 13 | 23 | Eastern Plaguelands | 东瘟疫之地 |
| 14 | 24 | Hillsbrad Foothills | 希尔斯布莱德丘陵 |
| 15 | 26 | The Hinterlands | 辛特兰 |
| 16 | 27 | Dun Morogh | 丹莫罗 |
| 17 | 28 | Searing Gorge | 灼热峡谷 |
| 18 | 29 | Burning Steppes | 燃烧平原 |
| 19 | 30 | Elwynn Forest | 艾尔文森林 |
| 20 | 32 | Deadwind Pass | 逆风小径 |

## 二、上游 4 条英文（合并内容，交人工定；不自行翻译）

| # | 类型 | ID | 字段 | 英文原文 | 现有译文 | 三词库匹配 | 建议 | 游戏内界面 |
|---|---|---|---|---|---|---|---|---|
| 1 | coa_client_spell_description | 712459 | Description | Increase the spell power of all party and raid members within $a1 yds by $s1 for $d. | 与一名盟友缔结魔法法令，使其法术强度提高 62。 | 无 | 待人工——旧译是单体且数值写死，新语义为团队范围 | 法术书·毒素术士 Greater Toxic Pheromones 提示 |
| 2 | coa_client_spell_description | 680456 | Description + ToolTip | Surround yourself with restorative magic for $d, allows $s2% of your mana regeneration to continue during combat and increases your mana regeneration by $s1% of your Spirit. / ToolTip: "$?s574312[${$s2*(100+$574312s1)/100}][$s2]% of your mana regeneration continues in combat. Mana regeneration increased by $?s574312[${$s1*(100+$574312s1)/100}][$s1]% of your Spirit." | 以恢复魔法环绕自身，持续30 分钟，使你在战斗中保持25%的法力恢复速度，并使你的法力恢复速度提高相当于精神25%的数值。 | 无 | 待人工——旧译把 $d/$s1/$s2 解算成 30 秒/25%，新行仍用占位符 | 法术书/buff·时空法师 Temporal Restoration（Infinite Guard 加成） |
| 3 | gameobject_template（2 行） | 194109 / 194112 | name | Chromatic Orb / Chromatic Hourglass | 时间仪式沙漏 / 时间沙漏 | 无 | 保留现有中文名（仅悬停名；若要贴英文需人工定为「多彩宝珠/多彩沙漏」） | 世界物体·时光沙漏仪式物体与完成体悬停名 |
| 4 | spell_dbc | 30758 | Name_Lang_enUS | aedm | 无（新增行，DB 现无此 ID） | 无 | 留英文占位，人工确认 aedm 是否笔误/内部标记 | 客户端 spell_dbc 行（Rexxar 系列），法术书/工具提示回退用 |

说明：4 条均来自上游合并且不带中文；IT/WF/LC 三词库匹配均为 0（LC 仅 785 条 UI 词），按约束不自行翻译。gameobject 两项只有 name 字段、无其他中文承载。

## 三、裁决执行结果（2026-12-12）

- 采纳：WF 覆盖批**只做影响 B1 的 13 条**（
ev_20261212_07_wf_cover_b1_items_zhcn.sql，base+locale 双写，守卫 B1 译文，独立回滚）。
- 未采纳：WF 全量覆盖 10,938 条——会推翻已复核的 B1 与 IT 口径，且 WF 仅 13,979 行、覆盖面有限。
- 未处理：地图名 310 条——AreaTable.dbc 属客户端，中文包只填本地化列、英文客户端无 AreaTable.dbc，无可信对齐，建议客户端改包批逐条人工核对。
- 上游 4 条英文：等用户裁决，未动。

变更记录：2026-12-12 新建（WF 预演 + 上游 4 条清单，均未落 SQL）；同日修订：补齐地图同名下界、样本 IT 列改为查 IT 词库；补「裁决执行结果」节（13 条 WF 覆盖批）。

## 四、2026-12-12 用户裁决二：WF 全量覆盖（覆盖上一节）

- 裁决：WF 为主，**10,938 条全量覆盖**，不再限于 13 条；已在 
ev_20261212_07_wf_full_overwrite_zhcn.sql 落地（守卫只按 entry、备份表 + 独立回滚）。
- 旧 13 条文件（
ev_20261212_07_wf_cover_b1_items_zhcn.sql）已删除，避免重复。
- B1 的 12,727 条 WF 没有、保持 IT 结果；13 条冲突以 WF 为准。
- 地图名 310 条仍不做（客户端 AreaTable，无可信对齐）。
- 上游 4 条英文：用户裁决「全部改」，按拟译表（见本文件第五节）先审后落 SQL。

## 五、上游 4 条拟译表（lead 授权的拟译，非词库来源，待用户复核；尚未落 SQL）

| # | ID | 字段 | 英文原文 | 现译 | 拟译 | 理由 | 游戏内界面 |
|---|---|---|---|---|---|---|---|
| 1 | 712459 | Description | Increase the spell power of all party and raid members within $a1 yds by $s1 for $d. | 与一名盟友缔结魔法法令，使其法术强度提高 62。 | 使 $a1 码内所有小队与团队成员的法术强度提高 $s1，持续 $d。 | 旧译把团队范围写成单体、且把 $s1/$d 解算成 62；新译保留占位符，语义按英文改为小队/团队范围 | 法术书 · 毒素术士（Greater Toxic Pheromones）被动提示 |
| 2a | 680456 | Description | Surround yourself with restorative magic for $d, allows $s2% of your mana regeneration to continue during combat and increases your mana regeneration by $s1% of your Spirit. | 以恢复魔法环绕自身，持续30 分钟，使你在战斗中保持25%的法力恢复速度，并使你的法力恢复速度提高相当于精神25%的数值。 | 以恢复魔法环绕自身，持续 $d，使你在战斗中保留 $s2% 的法力恢复速度，并使你的法力恢复速度提高相当于精神 $s1% 的数值。 | 旧译把 $d/$s1/$s2 解算成 30 秒/25%/35%；新译仅保留占位符与原有句式 | 法术书 · 时空法师 Temporal Restoration（含 Infinite Guard 加成） |
| 2b | 680456 | ToolTip | $?s574312[${$s2*(100+$574312s1)/100}][$s2]% of your mana regeneration continues in combat. Mana regeneration increased by $?s574312[${$s1*(100+$574312s1)/100}][$s1]% of your Spirit. | （同上，数值写死） | $?s574312[${$s2*(100+$574312s1)/100}][$s2]% 的法力恢复速度在战斗中继续生效。法力恢复速度提高相当于精神 $?s574312[${$s1*(100+$574312s1)/100}][$s1]% 的数值。 | 占位符、条件分支与算式一字不动，仅翻译外层文字 | 同上，法术书/增益提示 |
| 3a | 194109 | gameobject_template.name | Chromatic Orb | 时间仪式沙漏 | 多彩宝珠 | 按用户指定「多彩宝珠/多彩沙漏」；Chromatic=多彩，Orb=宝珠 | 世界物体悬停名 · 时光沙漏仪式 |
| 3b | 194112 | gameobject_template.name | Chromatic Hourglass | 时间沙漏 | 多彩沙漏 | 同上，Hourglass=沙漏 | 世界物体悬停名 · 时光沙漏仪式完成体 |
| 4 | 30758 | spell_dbc.Name_Lang_enUS | aedm | 无（DB 新增行，无中文） | （留空） | aedm 不构成英文词，判为上游笔误/占位；不造译名，建议上游修数据 | 客户端 spell_dbc 行（Rexxar 系列），无对应中文法术书文本 |

- 硬要求核对：712459 保留 $a1/$s1/$d；680456 保留 $d/$s1/$s2 与 $?s574312[${$s2*(100+$574312s1)/100}][$s2] 形式，未写死任何数值。
- 4 条均为 lead 授权拟译，非 IT/WF/LC 词库来源；用户 2026-12-12 复核通过，已落 `rev_20261212_08_upstream_texts_zhcn.sql`（5 字段 + 2 locale 行，30758 不写），详见 `B4-upstream-report.md`。
- 更正：680456 现译实际为「持续30 分钟…保持25%」（旧表误写 30 秒钟/35%），守卫已按实际值生成。
