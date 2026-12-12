# B1 批：物品名按 ItemTranslator 词库校正 — 对账报告

复核状态：用户已复核通过（2026-12-12），按新译名替换旧译名执行

- 批号：B1（2026-12-12）；范围：仅 `item_template.name`（base 表），不含描述/法术/NPC/任务/成就
- 载体：`data/sql/updates/pending_db_world/rev_20261212_01_item_names_itemtranslator_zhcn.sql`（新文件，未改历史迁移）
- 权威源：ItemTranslator 物品 EN→ZH 唯一键 190,438 条；entry 由 `patch-M.MPQ DBFilesClient\ItemAddon.dbc`（英文名→entry）唯一化
- 术语基线：采用 DB 现状（潜行者等）；B1 物品名范围内未出现术语冲突（0 条）

## 1. 计数

| 项目 | 条数 |
|---|---|
| 载体 SQL 语句总数 | 26,430 |
| 其中已一致（SQL 旧译 = 词库译名） | 5,535 |
| 可改写候选 | 12,821 |
| 同 entry 重复合并 | 66 |
| **本批实际改写** | **12,740** |
| 词库无此英文（跳过，清单见 B1-missing-translator.tsv） | 2,818 |
| 英文重名无法定位 entry（跳过） | 2,727 |
| 当前 DB 名已是词库译名（跳过） | 2,311 |
| 词库坏条目（跳过，见 bad-entries.md） | 208 |
| 当前 DB 名可疑（跳过） | 5 |
| 英文不在 ItemAddon（无法定位 entry） | 5 |

校验（互斥闭合，26,430 = 5,535 + 12,821 + 2,818 + 2,727 + 2,311 + 208 + 5 + 5）：
- 12,821 条候选中含 4 条“英文重名但凭当前名唯一化”的改写，已计入改写数，不重复相加；
- 另 66 条为同 entry 重复语句，合并后改写数 12,755；再剔除 15 条与 `zzzz_coa_zhcn_display_name_restore.sql` 撞 ID 的条目，本批实际 12,740。

## 2. 抽样 20 条（人工复核用）

| # | entry | 英文（ItemAddon） | 旧译文（DB 现状） | 新译文（词库） |
|---|---|---|---|---|
| 1 | 11 | Felstone | 魔石 | 邪能石 |
| 2 | 57997 | Sigil of Takk the Leaper | 跳跃者塔克的符记 | 跳跃者塔克徽记 |
| 3 | 68963 | Ruthless Gladiator's Scaled Bracers | 无情角斗士鳞制护腕 | 无情角斗士的鳞甲护腕 |
| 4 | 80082 | Beastmaster's Whistle: Firetail Scorpid | 兽王哨笛：火尾蝎 | 兽王哨：火尾蝎 |
| 5 | 86846 | Red Tiger Bracers | 红色猛虎护腕 | 赤虎护腕 |
| 6 | 99965 | Mystic Sigil Knife | 秘法符记之刀 | 神秘印记之刃 |
| 7 | 118402 | Greatstaff of Infinite Knowledge | 无尽知识巨杖 | 无尽知识大杖 |
| 8 | 174855 | Bow of Calamity | 灾难之弓 | 灾厄之弓 |
| 9 | 263032 | Deranged Harlequin's Masque | 疯狂丑角的假面 | 疯狂小丑面具 |
| 10 | 394890 | Scribe's Noble Wristwraps | 书记官的贵族腕套 | 书记员的高贵护腕 |
| 11 | 455423 | Worldforged Scroll: Demonic Explosive Shot | 世铸卷轴：恶魔的爆炸射击 | 世界锻造卷轴：恶魔爆炸射击 |
| 12 | 499153 | Burning Remnant - Purple | 燃烧残迹 - 紫 | 燃烧残渣 - 紫色 |
| 13 | 574498 | Dream Raider's Shadowflame Greathammer | 梦掠者的影焰巨锤 | 掠梦者的暗影烈焰巨锤 |
| 14 | 774102 | Cache of Ravenous Madness | 贪婪疯狂藏匣 | 贪婪疯狂之储藏箱 |
| 15 | 1176354 | Mystic Scroll: Brutal Immolate | 秘法卷轴：残暴献祭 | 秘法卷轴：残忍献祭 |
| 16 | 1177948 | Mystic Scroll: Hasty Innervate | 秘法卷轴：急速激活 | 秘法卷轴：迅捷激活 |
| 17 | 1179150 | Vicious War Bear (Horde) | 恶毒战争熊（部落） | 凶残战争熊（部落） |
| 18 | 1204165 | Deep Gold Twisted Pendant | 深处金扭曲吊坠 | 深金旋绕吊坠 |
| 19 | 5522738 | Souleater (Backsheath) | 噬魂者（背鞘） | 噬魂者（背部鞘） |
| 20 | 8388602 | Converted Carrot Carbine (Gold) | 改造胡萝卜卡宾枪（金） | 改装胡萝卜卡宾枪（黄金） |

## 3. 验证证据（测试库 acore_test_world，事务内试跑后 ROLLBACK）

- 事务内 12,740 条 UPDATE 全部 `Rows matched: 1  Changed: 1`，`ERROR` 0 条（整批 `START TRANSACTION`…`COMMIT`）；
- 试跑前后 `SELECT COUNT(*), COUNT(DISTINCT entry) FROM item_template` 均为 `568,941 / 568,941`；
- ROLLBACK 后抽验 entry 11/13/404/406/424 仍为旧名（魔石 / 魔生者仪典：魔生者 / 恶魔卷轴：中队指挥官维沙克斯 / 魔铸附魔祭坛 / 撤退之石：联盟要塞），确认未落库；
- 守卫取“当前 DB 中文名”而非旧英文：因为本库 base 名已是上一代汉化结果，按英文守卫会 0 命中；每条守卫与 dump 逐行核对 0 不一致；重复执行第二次将匹配 0 行（幂等）。

## 4. 若中途失败如何恢复到执行前

执行 `docs/coa/zhcn-cleanup/B1-rollback.sql.txt`（12,740 条，按 entry 把新译名反写回旧中文名，同样守卫幂等），即可回到执行前状态；或直接回滚事务/还原执行前备份。

## 5. 文件清单

- 正向：`data/sql/updates/pending_db_world/rev_20261212_01_item_names_itemtranslator_zhcn.sql`
- 回滚：`docs/coa/zhcn-cleanup/B1-rollback.sql.txt`（不放 pending 目录，避免被自动应用）
- 词库缺条目：`docs/coa/zhcn-cleanup/B1-missing-translator.tsv`（2,818）
- 坏条目/冲突：`docs/coa/zhcn-cleanup/bad-entries.md`


## 审稿修订（2026-12-12 第二轮）

- 与 `zzzz_coa_zhcn_display_name_restore.sql` 撞 15 个 item ID，**以 restore 为准**（restore 为手工维护、与官方译名一致；词库在这 15 条给出 伊索德雷/《暴食者》布鲁/神话恩赐/灵能工具 等异名），已从本批 SQL 剔除并同步从回滚剔除，后续由 restore 接管。条目：414010、2104921/22/23/25/26/27/28/29/30/31/32/35、8263501、8263511。
- 全文件补 `START TRANSACTION;`…`COMMIT;`；不含字面换行、无 4 字节字符（最高码位 U+FF1B）。
- 回滚指向修正为 `B1-rollback.sql.txt`，并加时效声明。

## 复核记录

- 本批 12,740 条已按 ItemTranslator 新译名替换旧译名，不再逐条确认。
- **未纳入本批、等 `review-SKIPPED.tsv` 勾选**：词库无英文对照 2,818 条、英文重名 2,727 条、DB 无此 ID 16,589 条、已一致 5,535 条。

## 变更记录

- 2026-12-12 初版：12,755 条（base）。
- 2026-12-12 第二轮：剔除与 `zzzz_coa_zhcn_display_name_restore.sql` 冲突的 15 条 → 12,740 条。
- 2026-12-12 第三轮：补 `START TRANSACTION`/`COMMIT`、去字面换行与 4 字节字符、修正回滚文件名。
- 2026-12-12 第四轮（本阶段）：base + `item_template_locale.zhCN` 双写；用户复核通过，按新译名替换执行。
