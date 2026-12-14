# 自定义种族起始落点收敛（Custom race starter landings）

本文件记录「移植族残留的第二个出生点」这件事的来龙去脉、收敛清单与验证方式。只讲数据：作者源怎么定义
出生点、现库里哪些行偏离、为什么偏离、怎么收敛、253 上验到了什么。改动本身在
`data/sql/updates/pending_db_world/zzzz_rev_20261214_03_coa_custom_race_starter_landings.sql`。

## 结论

九个移植族里有 **14 行**起始点偏离本族主落点。它们不是「按职业定制的出生点」，而是早期整族复制时
模板族还没有那个职业、`JOIN ... t.class = p.class` 匹配不到而留下的旧值（联盟模板留下人类起点，牛头人
模板留下兽人起点）。收敛后每族只剩一个落点，行数不变，死亡骑士行不动，重跑 0 行受影响。

## 作者源模型：一族一落点

`CoA Custom Races\CoA-Custom-V2.0.7-Server\CoA-Custom\files\sql\12_race_starts_1.8.2.sql`（全文 25 行）
是唯一的出生点规则文件。它建一张临时映射表，再按职业把模板族的整行起点抄过来：

```sql
CREATE TEMPORARY TABLE `coa_race_start` (
  `race` TINYINT UNSIGNED NOT NULL PRIMARY KEY,
  `template` TINYINT UNSIGNED NOT NULL
);
INSERT INTO `coa_race_start` (`race`, `template`) VALUES
(97,4),(14,4),(59,4),(61,4),(62,11),(48,3),(67,3),(68,3),(60,10),(63,10),(81,10),(66,6),(17,6);

UPDATE `playercreateinfo` p
  JOIN `coa_race_start` r ON r.race = p.race
  JOIN `playercreateinfo` t ON t.race = r.template AND t.class = p.class AND t.map <> 609
SET p.map = t.map, p.zone = t.zone, p.position_x = t.position_x, p.position_y = t.position_y,
    p.position_z = t.position_z, p.orientation = t.orientation
WHERE p.map <> 609;
```

更早的引导脚本则是整族复制，例如 `3_races_1.5.sql:210`
`INSERT INTO playercreateinfo SELECT 66,class,map,zone,position_x,position_y,position_z,orientation FROM playercreateinfo WHERE race=2`，
`20_allraces_v12.sql` 同款。**任何作者文件都没有给同一族的不同职业不同出生点。**

## 残留是怎么来的

映射表的 `UPDATE` 是按职业 join 模板族的。如果模板族当时缺这个职业（没有对应 `playercreateinfo` 行），
join 不命中，这一行就保留整族复制时抄来的旧起点。本次收敛前 night elf 模板（race 4）刚好缺
class 2 / 7 / 9 —— 直到 `b765c4477f`（`rev_20261214_01_coa_stock_races_all_classes.sql`）才补上，
而 race 14 的 class 2 / 7 / 9 至今仍站在人类起点，三条完全对得上。其余八族同理。

## 收敛清单（9 族 14 行）

落点格式为 `map/zone/position_x/position_y/position_z/orientation`。

| race | 模板 | 残留职业 | 收敛前落点 | 收敛后落点（本族主组） |
|---|---|---|---|---|
| 14 | 4 Night Elf | 2, 7, 9 | `0/12/-8949.95/-132.493/83.5312/0`（人类） | `1/141/10311.3/832.463/1326.41/5.69632` |
| 48 | 3 Dwarf | 7, 8 | `0/12/-8949.95/-132.493/83.5312/0`（人类） | `0/1/-6240.32/331.033/382.758/6.17716` |
| 59 | 4 Night Elf | 8 | `0/12/-8949.95/-132.493/83.5312/0`（人类） | `1/141/10311.3/832.463/1326.41/5.69632` |
| 66 | 6 Tauren | 2 | `1/14/-618.518/-4251.67/38.718/0`（兽人） | `1/215/-2917.58/-257.98/52.9968/0` |
| 67 | 3 Dwarf | 7, 8 | `0/12/-8949.95/-132.493/83.5312/0`（人类） | `0/1/-6240.32/331.033/382.758/6.17716` |
| 68 | 3 Dwarf | 7, 8 | `0/12/-8949.95/-132.493/83.5312/0`（人类） | `0/1/-6240.32/331.033/382.758/6.17716` |
| 69 | 6 Tauren | 2 | `1/14/-618.518/-4251.67/38.718/0`（兽人） | `1/215/-2917.58/-257.98/52.9968/0` |
| 70 | 6 Tauren | 2 | `1/14/-618.518/-4251.67/38.718/0`（兽人） | `1/215/-2917.58/-257.98/52.9968/0` |
| 71 | 4 Night Elf | 8 | `0/12/-8949.95/-132.493/83.5312/0`（人类） | `1/141/10311.3/832.463/1326.41/5.69632` |

补丁只 `UPDATE` 已存在的 `(race, class)` 行，`WHERE` 逐个族限定并带 `AND map <> 609`，从不插入、
从不删除，所以不会重开或误删任何组合，也不会碰死亡骑士行。

### 数字口径（为什么有人说是 10 行）

- **14 行**：`map <> 609` 且不排除任何职业时，偏离本族主落点的行数。
- **10 行**：把 class 7（萨满）一起过滤掉的口径下的行数 —— 14/7、48/7、67/7、68/7 这四行被过滤。
- 现有核验 SQL（按「客户端 CharBaseInfo × 现库」比对老族）用的就是带 class 过滤的口径，所以显示 10。
- **race 7（侏儒）另有 3 行**（class 4/8/9 的整数截断坐标 `-6240/331/383`）同样偏离主落点，但它们已由
  `rev_20261214_01_coa_stock_races_all_classes.sql`（`b765c4477f`）归一，本笔不碰，避免把侏儒坐标写回旧值。

## 253 验证（`acore_test_world`）

流程：备份 → 打 `rev_20261214_01`（老族补全）→ 记录基线 → 打本笔 → 核验 → 再打一次验幂等 → 还原。

| 检查 | 结果 |
|---|---|
| 行数 | 935 → 961（老族补全）→ 961（本笔，**不变**） |
| 偏离主落点的行 | 14 → **0** |
| 九族落点 | 每族 `COUNT(*) = 10`、`COUNT(DISTINCT 落点) = 1`（`map <> 609 AND class < 12`） |
| 老族覆盖 | 1,2,3,4,5,6,7,8,10,11 各 **32/32** |
| 「客户端组合 × 现库」比对 | 老族 0 行不符（含 class 全量口径 0 行） |
| 每族行数 | 收敛前后 **完全一致**（含 `map <> 609` 口径；30 个族、每族 31 行，race 59 因多一行 class 33 为 32 行） |
| 死亡骑士行 | 校验和不变 |
| 幂等 | 再打一次：`Query OK, 0 rows affected`（9 条 UPDATE 全部 0），14 行校验和不变 |
| 还原 | 备份回滚后 935 行 |

## 现状基线（本笔不涉及）

- **race 9 / 19 / 55 未启用**：`playercreateinfo`、`playercreateinfo_action`、`player_race_stats`、
  `playercreateinfo_item` 等七张建号表全部 0 行，任何组合都无法建号。这是现状基线，不是本笔要补的缺口。
- **race 20 / 29 的建号数据是齐的**：`playercreateinfo` 各 32 行（31 职业 + 死亡骑士，DK 两族坐标不同）、
  `playercreateinfo_action` 各 120 行、`player_race_stats` 各 1 行、`playercreateinfo_item` 各 50 行。
  已知缺口：`playercreateinfo_skills` 各只有 1 条语言行（stock 族是 2 条），
  `playercreateinfo_spell_custom` 各 0 行（stock race 1 有 78 行）。这两处由 race-enable 跟进，本笔不动。
- 说明（不执行）：模板族职业补齐之后，重放作者源 `12_race_starts_1.8.2.sql` 的 `UPDATE ... JOIN` 也会得到
  同样的收敛结果。本笔不重放 —— 那是一条全表 UPDATE，收益相同而风险更大，只改这 14 行即可。

## 核验 SQL

```sql
-- 1) 现在还有几族有多个落点（正常结果：只有 race 7 与上述九族之一类，收敛后应为空）
SELECT race,
       COUNT(*) AS rows_n,
       COUNT(DISTINCT CONCAT_WS('|', map, zone, position_x, position_y, position_z, orientation)) AS starts_n
FROM playercreateinfo
WHERE map <> 609 AND class < 12
GROUP BY race
HAVING starts_n > 1
ORDER BY race;

-- 2) 每行是否站在本族主落点上（正常结果：0 行）
SELECT p.race, p.class
FROM playercreateinfo p
JOIN (
  SELECT race, map, zone, position_x, position_y, position_z, orientation FROM (
    SELECT race, map, zone, position_x, position_y, position_z, orientation,
           ROW_NUMBER() OVER (PARTITION BY race ORDER BY cnt DESC, map, zone) rn
    FROM (
      SELECT race, map, zone, position_x, position_y, position_z, orientation,
             COUNT(*) OVER (PARTITION BY race, map, zone, position_x, position_y, position_z, orientation) cnt
      FROM playercreateinfo WHERE map <> 609) x) y
  WHERE rn = 1) c ON c.race = p.race
WHERE p.map <> 609 AND NOT (
      p.map <=> c.map AND p.zone <=> c.zone AND p.position_x <=> c.position_x
  AND p.position_y <=> c.position_y AND p.position_z <=> c.position_z
  AND p.orientation <=> c.orientation)
ORDER BY p.race, p.class;
```
