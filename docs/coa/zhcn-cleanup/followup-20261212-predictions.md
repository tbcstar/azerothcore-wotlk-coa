# 随访阶段报告（2026-12-12）：locale 双写完成 + 扩大授权/新词库/上游汉化 预演

本文件只含**预演与盘点**，除 A 项（已提交 `7f315fb729`）外未改任何 SQL。

## 0. A 项：base + locale 双写（已提交）

| 项目 | 条数 |
|---|---|
| base 写入（物品名/NPC/任务标题/任务目标描述） | 12,740 + 368 + 724 + 1,661 = 15,493 |
| locale 已有行更新（ON DUPLICATE） | 7,377（B1 6,247 / NPC 350 / 任务标题 24 / B3 756） |
| locale 新建行 | 8,116（B1 6,493 / NPC 18 / 任务标题 700 / B3 905） |
| locale 未回填 | 0（四张 locale 表均有 zhCN 行，按「有则更新、无则插入」处理；无表级缺失） |

验证：测试库执行→回滚→复跑幂等全部通过；八组 base/locale 对账 0 差异；codestyle 8 项全过；单事务、`$B` 仅 B3 使用 932 处、无 CRLF。

## 1. C 项：扩大授权后的增量预演（未落 SQL）

| 类别 | 分布 | 条数 | 处置 |
|---|---|---|---|
| 双表打架 | NPC 225 / 任务标题 1,437 | 1,662 | 主表（Quest_Name_Map / NPC 主名表）优先，次源(QuestData_CN/Name-*)冲突登记 |
| 疑 ID 错位 | creature 45 / 任务 327 | 372 | 按 ID 替换；review-SKIPPED.tsv 标「已按授权替换，请抽查」 |
| 术语冲突 | 盗贼→潜行者 12 / 石颚→石腭 1 / 其它变体 5 | 18 | 按基线归一化后使用 |
| 当前名占位/可疑 | 物品 4 | 4 | 词库有值即替换 |

合计 **+2056 条**：B1 +4（物品占位）、B2 +2,024（NPC 277 + 任务标题 1,750，其中 277=225+45+7）、B3 +28（描述 21+3+4）。
仍排除：1,987 条「任务标题译名不可信关联」、5,545 条词库缺/英文重名、783 条词库缺条目、712 条坏条目、6,380 条 DB 无 ID、103 条数值不一致、1 条词库内容缺失。
术语归一化清单：盗贼→潜行者（12）、石颚→石腭（1）、食人妖→巨魔等变体（5）。

## 2. D 项：Worldforged-data-CN 盘点与交叉

| 文件 | 对象.字段 | 索引 | 条数 | 有英文对照 |
|---|---|---|---|---|
| data/item_names_zhCN.csv | 物品名（item_id ↔ name_en ↔ name_zhCN） | item_id | 13,979 行 / 1,886 个英文名 | 有 |
| data/exiles_wf_ladder.csv | Exiles 升级链（name/tier/item_id） | 名称+item_id | 13,953 | 有 name（英文） |
| data/wf_pins_union.csv / wf_items_union.csv | 拾取点位 | item_id | 5,703 点位 | item_name 英文 |
| data/zone_names_zhCN.csv | 地图名（wma_id ↔ name_zhCN） | wma_id | 310 | 有 |
| data/atlas_pickup_notes_zhCN.csv | 社区地图备注/物件名 | marker_index | 1,009 | 有 |
| data/lootsmith/*.json、provenance/*.csv | 地图标记与来源溯源 | 混合 | — | 部分 |

与 ItemTranslator 交叉（物品名，按英文名匹配）：两份都有 **12,092** 个英文名，其中**一致 3,539 / 不一致 10,291**；只有 WF 的英文名 149 个；只有 IT 的英文名 188,575 个。
与当前 DB（item_template.name）对比：WF 覆盖的 13,979 个 ID 全部存在，其中与 DB **一致 3,041 / 不一致 10,938**。
可补齐 IT 空白（5,545 条缺口）的能力：按中文名命中 7 条、按英文名命中 72 条 —— **价值低，不能作为主要缺口来源**。

### 20 条抽样（原文 / IT 译 / WF 译 / 当前 DB）

| itemID | 英文原文 | ItemTranslator | Worldforged | 当前 DB |
|---|---|---|---|---|
| 100369 | Worldforged Scroll: Flameburst | 世界锻造卷轴：烈焰爆 | 世界铸造卷轴：烈焰爆发 | 世铸卷轴：烈焰爆发 |
| 415123 | Blood Soaked Spike | 血浸尖刺 | 浸血尖刺 | 浸血尖刺 |
| 515398 | Silithid Ritual Robe | 其拉仪式长袍 | 异种虫仪式长袍 | 异种虫仪式长袍 |
| 1378243 | Pauldrons of the Ancient Prophet | 上古先知肩甲 | 远古先知肩铠 | 远古先知肩铠 |
| 1378948 | Drumstick | 鸡腿 | 鼓槌 | 鼓槌 |
| 1379638 | Duskbat Crossbow | 暮蝠弩 | 暮蝠之弩 | 暮蝠弩 |
| 1380525 | Ravenridge Shotgun | 鸦脊霰弹枪 | 鸦岭霰弹枪 | 渡鸦岭散弹枪 |
| 1381216 | Emberscale Greatsword | 烬鳞巨剑 | 灰鳞巨剑 | 烬鳞巨剑 |
| 1382092 | Principles of Cryomancy - Ultimate Edition, Version 2 | 冰霜魔法原理 - 终极版，第二版 | 冰霜法术原理：终极版第二版 | 冰术原理 - 终极版 第二版 |
| 1382808 | Bones to Gnaw | 啃骨 | 供啃咬的骨头 | 可啃的骨头 |
| 1383497 | Dwarven Drinking Pants | 矮人饮酒短裤 | 矮人饮酒裤 | 矮人饮酒长裤 |
| 1384401 | Infested Pauldrons | 虫群肩甲 | 感染肩甲 | 被寄生的肩铠 |
| 1385097 | Dalaran Mage Garb | 达拉然法师长袍 | 达拉然法师服装 | 达拉然法师装束 |
| 1385806 | Everstill Claymore | 永望重剑 | 永恒双剑 | 永静双刃剑 |
| 1386691 | Axe Swingers | 挥斧者 | 挥斧手 | 挥斧者 |
| 1387395 | Lunar Tome | 月之典籍 | 月球宝典 | 月之典籍 |
| 1388297 | Crocolisk Hunter's Bow | 鳄鱼猎手之弓 | 鳄鱼猎人之弓 | 鳄鱼猎手之弓 |
| 1388997 | Arlithrien Moon Orb | 阿利瑟瑞恩月亮宝珠 | 阿里斯瑞恩月之宝珠 | 阿利斯瑞恩月珠 |
| 1392428 | Bracers of the Bound Storm | 缚雷护腕 | 束缚风暴护腕 | 缚风之暴护腕 |
| 1393154 | Bench Breaker | 长凳破坏者 | 板凳破坏者 | 破凳者 |

判断建议（不拍板）：**仍以 ItemTranslator 为主**——覆盖 190,438 英文键（WF 仅 12,092），且用户已定其为权威；WF 与 DB 不一致率 78%，译文风格偏「世界铸造卷轴：…」长前缀，且其 README 自述「部分条目仍待逐条校对」。WF 只建议用于：IT 未覆盖的 Worldforged/世界掉落物品（需先按 item_id 与 name_en 双向校验），以及地图名（310 条，可独立采用）。请用户确认。

## 3. E 项：LootCollector-zhCN 盘点

- 结构：`LootCollector/locales/zhCN.lua`（54 KB，**785 条** UI 译文，键=英文界面原文）、`Modules/*.lua`、`LootCollector_StarterDB/db.lua`（194 KB，纯英文初始库）。
- 定位：**插件界面汉化词表**，不含物品名/NPC 名/首领名；StarterDB 无中文。
- 四方比对因此退化为三方（IT/WF/DB）：LC 对物品名、NPC 名**贡献 0 条**，无法补 IT 缺口，也不参与优先级。可用价值仅在 Interface/AddOn 界面文本（另属客户端题）。

## 4. F 项：上游新拉取提交的汉化预演（优先项，未落 SQL）

范围：主仓合并提交 `b886586b6a`（`Merge remote-tracking branch 'upstream/main'`，含 24 个上游提交），相对第一父 `fc1b7a85b2`：52 文件、+15,785 行；其中 `data/sql` 36 个新文件、`src/server` 16 个文件。主仓另有他人未提交改动（`.gitignore`、`.tmp-build-pvp.bat` 等），未计入。

玩家可见英文：**4 条**（其余新增 SQL 均为数值/坐标/掉落，`item_template` 53 处均为价格/绑定等非文本列）

| # | 承载点 | 英文原文 | 词库匹配 |
|---|---|---|---|
| 1 | coa_client_spell_description.Description (712459) | Surround yourself with restorative magic for $d, allows $s2% of your mana regeneration to continue during combat and increases your mana regeneration by $s1% of your Spirit. | 无（IT/WF/LC 均无该新法术） |
| 2 | coa_client_spell_description.ToolTip (712459) | $?s574312[${$s2*(100+$574312s1)/100}][$s2]% of your mana regeneration continues in combat. Mana regeneration increased by $?s574312[${$s1*(100+$574312s1)/100}][$s1]% of your Spirit. | 无 |
| 3 | gameobject_template.name | Chromatic Hourglass | 无 |
| 4 | spell_dbc.Name_Lang_enUS | aedm | 无（疑内部占位，非玩家可见） |

预演结论：新增玩家可见英文 **4**、词库可匹配 **0**、不可匹配 **4**；`src/server` 新增硬编码字符串 6 条均为 GM 命令帮助（按要求排除）。建议本批**暂不出 SQL**，等用户决定这 4 条（2 条为 venomancer 新法术）是否人工/延后。

## 5. 待用户确认

1. C 项 +2,056 条是否按 B2（NPC/任务标题）+ B3（描述）两批落 SQL（含 372 条「已按授权替换，请抽查」标记）。
2. D 项优先级：是否确认「IT 为主、WF 仅补 IT 未覆盖的 Worldforged 物品 + 地图名」。
3. F 项 4 条英文文本的处置（人工译名 / 等词库 / 暂不处理）。

## 变更记录
- 2026-12-12：新增本阶段报告；A 项已提交 `7f315fb729`；C/D/E/F 均为预演/盘点，未改 SQL。
