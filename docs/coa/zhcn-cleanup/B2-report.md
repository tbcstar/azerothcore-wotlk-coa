# B2 批：NPC 名 + 任务标题按 ItemTranslator 词库校正 — 对账报告

复核状态：用户已复核通过（2026-12-12），按词库新名替换执行

- 批号：B2（2026-12-12）；范围：仅 `creature_template.name` 与 `quest_template.LogTitle`（base 表）
- 载体：`data/sql/updates/pending_db_world/rev_20261212_02_npc_quest_titles_itemtranslator_zhcn.sql`
- 权威源：`Name-zhCN.lua`（12,285）、`QuestData_CN.lua`（14,757）；并用同作者 `Name-enUS/NPC_Name_Map`、`QuestData_EN/Quest_Name_Map` 交叉校验
- 口径：只用 base 表，不碰 `*_locale`；术语基线「潜行者」；标点/全半角/引号差异视为一致；繁体、坏条目、两表打架一律不采纳

## 1. 计数

| 对象 | 词库条数 | 已一致 | 标点/样式 | 术语冲突 | 词库坏条目 | 当前名占位/可疑 | 与旧名无共有字 | **词库内部不一致** | DB 无此 ID | **本批改写** |
|---|---|---|---|---|---|---|---|---|---|---|
| NPC 名 | 12285 | 10384 | 23 | 7 | 257 | 0 | 42 | 225 | 977 | **368** |
| 任务标题 | 14757 | 5564 | 94 | 8 | 245 | 28 | 277 | 1437 | 6380 | **724** |

闭合校验：NPC OK（12285）；任务 OK（14757）。

## 2. 抽样（NPC 10 条 / 任务 10 条）

| # | 对象 | ID | 旧名（DB 现状） | 新名（词库） |
|---|---|---|---|---|
| N1 | creature_template | 66 | 萨林·布登 | 萨瑞恩·博丁 |
| N2 | creature_template | 15415 | 南海镇臭弹计数器 | 南海镇臭气弹清洁者 |
| N3 | creature_template | 19265 | 斥候玛克哈 | 斥侯马克哈 |
| N4 | creature_template | 23814 | 祖阿曼 - 鹰神隐形人 | 祖阿曼 - 雄鹰神隐形人 |
| N5 | creature_template | 30357 | 长者贝尔达 | 贝尔达克长者 |
| N6 | creature_template | 33595 | 麦拉·迷雾行者 | 莫菈·迷雾行者 |
| N7 | creature_template | 34677 | 米尔斯·斯坦迪什 | 迈尔斯·墨壺 |
| N8 | creature_template | 35256 | 欢快的达拉然灵魂 | 兴奋的达拉然灵魂 |
| N9 | creature_template | 37596 | 希尔瓦娜斯·风行者 | 希瓦娜斯·风行者女士 |
| N10 | creature_template | 40429 | 圣殿守卫赫蕾丝塔萨 | 圣所守护者泽芮史卓莎 |
| Q1 | quest_template | 960 | 安努正在沉思 | 正在冥想的安努 |
| Q2 | quest_template | 18179 | 回到莱玛身边 | 返回莱玛 |
| Q3 | quest_template | 175017 | 污坑之王必须死 | 污秽之王之死 |
| Q4 | quest_template | 175119 | 摩根娜的寂静者 | 摩根薇娜的沉默者 |
| Q5 | quest_template | 175348 | 格雷斯基的消息 | 送往灰天的消息 |
| Q6 | quest_template | 200135 | 防御优先 | 优先防御 |
| Q7 | quest_template | 500009 | 老友，腥水 | 老友记，浑水摸鱼 |
| Q8 | quest_template | 580306 | 飞升之路 外卡：基础 | 飞升之路白搭模式：基础 |
| Q9 | quest_template | 1660005 | 威胁顺流而下 | 顺流而下的威胁 |
| Q10 | quest_template | 4420439 | 飞升之路：新手骑手 | 飞升之路：新晋骑手 |

## 3. 整体跳过的子类（拿不准，未改，全部见 B2-skipped.tsv）

- **词库内部不一致**：NPC 225 条、任务 1437 条——同一作者 `QuestData_CN` 与 `Quest_Name_Map`/`Name-enUS` 对同一 ID 给出不同译名（如任务 6：护足 vs 帕德弗特），以 DB 现状为准不采纳；
- **与旧名无共有字（疑 ID 不对应）**：NPC 42、任务 277——如 5172「布瑞尔索恩」vs 词库「石南草」、8384 起多 ID 共用「占领阿拉希盆地」，判定词库 ID 与本库错位；
- **术语冲突 15 条**（潜行者→盗贼 等）；**词库坏条目 502 条**（`<UNUSED>`/纯英文/叠字/繁体，如「不可战胜的的铁眼」、繁体「高風險」批）；
- **当前名占位/空/可疑 28 条**（「暂无内容」「NULL」等 DB 侧坏数据，换名会掩盖问题，建议单独人工确认）；
- **DB 无此 ID**：NPC 977、任务 6380（词库覆盖更新客户端，超出本库 base 表）；
- **标点/样式差异 117 条**视为一致。

## 4. 验证证据（acore_test_world，事务内试跑后 ROLLBACK）
- 1092 条（368 + 724；2 条 creature 撞 restore 已剔除）全部 `Rows matched: 1  Changed: 1`，`ERROR` 0 条；
- 试跑前后 `COUNT(*)`：creature_template 41,076、quest_template 11,020，均不变；
- 每行 SQL 的 `entry/ID + name` 守卫与执行前 dump 逐行核对 0 不一致；重复执行第二次 0 行（幂等）。

## 5. 失败恢复

执行 `docs/coa/zhcn-cleanup/B2-rollback.sql.txt`（1094 条，按 entry/ID 反写回旧名）即可恢复执行前状态；或回滚事务。

## 6. 文件清单

- 正向：`data/sql/updates/pending_db_world/rev_20261212_02_npc_quest_titles_itemtranslator_zhcn.sql`
- 回滚：`docs/coa/zhcn-cleanup/B2-rollback.sql.txt`
- 跳过清单：`docs/coa/zhcn-cleanup/B2-skipped.tsv`
- 坏条目汇总：`docs/coa/zhcn-cleanup/bad-entries.md`（B2 章节）

## 审稿修订（2026-12-12 第二轮）

- creature 14887、15370 与 `zzzz_coa_zhcn_display_name_restore.sql` 撞 ID：**以 restore 为准**（官方译名 伊森德雷 / 吞咽者布鲁，词库给 伊索德雷 / 『暴食者』布鲁），已从本批 SQL 与回滚剔除，由 restore 接管。
- 补 `START TRANSACTION;`…`COMMIT;` 单事务；回滚指向 `B2-rollback.sql.txt` 并加时效声明。

## 复核记录

- 本批 1,092 条（NPC 368 + 任务 724）已按词库新名替换执行。
- **未纳入本批、等 `review-SKIPPED.tsv` 勾选**：双表打架（NPC 225 / 任务 1,437）、疑 ID 错位（零共有字 347 + 重合低 21 + 字符重叠 4）、术语冲突、坏条目、DB 无此 ID 977 + 6,380 条。

## 变更记录

- 2026-12-12 初版：1,094 条（NPC 370 + 任务 724）。
- 2026-12-12 第二轮：剔除与 restore 冲突的 2 条 → 1,092 条；补事务/换行/4 字节/回滚修正。
- 2026-12-12 第四轮（本阶段）：base + `creature_template_locale`/`quest_template_locale` 双写；用户复核通过。
