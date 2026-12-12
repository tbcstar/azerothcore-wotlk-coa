# WF 覆盖批（Worldforged 为主，仅影响 B1 的 13 条，2026-12-12 用户裁决）

复核状态：待用户复核；用户已裁决「WF 为主，但只做会影响 B1 的那 13 条」。

- 来源：`D:\DSH-source\Worldforged-data-CN\data\item_names_zhCN.csv`（WF 物品名 13,979 行）。
- 范围：`item_template.name` + `item_template_locale.Name`（zhCN）双写，**必须在 `rev_20261212_01`（B1）之后执行**；守卫值 = B1 译文。
- 总量：**13 条**，均为「世界锻造/铸造卷轴」系列：WF 统一为「世界铸造卷轴：xxx」，B1（IT）为旧译「世界锻造卷轴：xxx」。
- 未采纳：WF 全量覆盖会改 10,938 条物品名，其中绝大多数与 B1 无关或会推翻已复核结果——**不采纳**，理由：会推翻用户已复核的 B1 与 IT 口径，且 WF 覆盖面有限（仅 13,979 行）。
- 未处理：地图名 310 条（`AreaTable.dbc`，不在 SQL 范围；中文包只填本地化列、英文客户端无 AreaTable.dbc，无可信对齐）。
- 回滚：`rev_20261212_07_wf_cover_b1_items_zhcn-rollback.sql.txt`（回到 B1/IT 译文）。

## 13 条明细

| # | entry | 英文原文 | B1（IT）译文 | WF 译文（本批写入） | 覆盖前 DB |
|---|---|---|---|---|---|
| 1 | 100369 | Worldforged Scroll: Flameburst | 世界锻造卷轴：烈焰爆 | 世界铸造卷轴：烈焰爆发 | 世铸卷轴：烈焰爆发 |
| 2 | 131059 | Worldforged Scroll: Faerie Blink | 天铸卷轴：精灵闪现 | 世界铸造卷轴：精灵闪现 | 世铸卷轴：精灵闪跃 |
| 3 | 132418 | Worldforged Scroll: Saber Slash | 创世卷轴：军刀斩击 | 世界铸造卷轴：军刀猛刺 | 世铸卷轴：军刀斩击 |
| 4 | 132426 | Worldforged Scroll: Screams of the Past | 创世卷轴：往昔尖啸 | 世界铸造卷轴：往日尖啸 | 世铸卷轴：往昔尖啸 |
| 5 | 132599 | Worldforged Scroll: Earthborer Acid | 世界锻造卷轴：掘地者酸液 | 世界铸造卷轴：地噬酸液 | 世铸卷轴：钻地酸液 |
| 6 | 132626 | Worldforged Scroll: Troll Sweat | 世界锻造卷轴：巨魔汗液 | 世界铸造卷轴：巨魔之汗 | 世铸卷轴：巨魔的汗水 |
| 7 | 132636 | Worldforged Scroll: Water Geyser | 世界锻造卷轴：喷泉 | 世界铸造卷轴：喷泉 | 世铸卷轴：水柱 |
| 8 | 132637 | Worldforged Scroll: Disciple of Arugal | 世界锻造卷轴：阿鲁高之信徒 | 世界铸造卷轴：阿鲁高的信徒 | 世铸卷轴：阿鲁高的门徒 |
| 9 | 132690 | Worldforged Scroll: Veil Of Shadows | 世界锻造卷轴：暗影帷幕 | 世界铸造卷轴：暗影帷幕 | 世铸卷轴：暗影面纱 |
| 10 | 132693 | Worldforged Scroll: Firefall | 世界锻造卷轴：火陨 | 世界铸造卷轴：火焰星落 | 世铸卷轴：火落 |
| 11 | 132698 | Worldforged Scroll: Maggot Trap | 世界锻造卷轴：蛆虫陷阱 | 世界铸造卷轴：蛆虫陷阱 | 世铸卷轴：蛆虫陷阱 |
| 12 | 132704 | Worldforged Scroll: Silence in the Library | 创世卷轴：图书馆的寂静 | 世界铸造卷轴：图书馆肃静 | 世铸卷轴：图书馆的寂静 |
| 13 | 134869 | Worldforged Scroll: Primal Tide | 世界锻造卷轴：原始潮汐 | 世界铸造卷轴：源生之潮 | 世铸卷轴：原始之潮 |

验证（10.10.10.253 acore_test_world）：在 13 行上预置 B1 译文 → 执行后 base 与 locale 均为 WF 值 → 复跑 0 变化 → 回滚回到 IT 值 → 复原为原 DB 值，全部通过。

变更记录：2026-12-12 新建。
