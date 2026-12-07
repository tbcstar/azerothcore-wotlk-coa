# 22 号 twin 补丁：状态与验证

## 它是什么
把起始动作条上指向**原版法术**的按钮改成 CoA **孪生法术**（id = 1100000 + 原版 id），与 V1.1 素材一致。

- `59752` 亡灵意志 → `1159752`
- `133` 火球术 → `1100133`
- `20572` 血性狂暴 → `1120572`
- 共 **143 处**，覆盖 race 20/29/48/49/59/62/63/66/67/74/105
- 定位键 `(race, class, button, type)`，结构：`START TRANSACTION` → `DELETE ... IN (143 组)` → `INSERT ... VALUES` → `COMMIT`

## 启用状态
已提交 `f51af5ae10`（未 push），文件在：

```
data/sql/updates/pending_db_world/rev_20261206_22_coa_custom_races_v11_start_actions_twins.sql
```

放在 `pending_db_world` 即等于启用：worldserver 启动时 DB updater 会按
`20 → 21 → 22 → 23 → 24` 的顺序自动应用（22 必须晚于 21，它改的正是 21 写入的行）。

## 应用后验证
```sql
-- 期望 143
SELECT COUNT(*) FROM acore_world.playercreateinfo_action
WHERE race IN (20,29,48,49,59,62,63,66,67,74,105) AND action >= 1100000;

-- 抽查某个按钮
SELECT race, class, button, action FROM acore_world.playercreateinfo_action
WHERE race = 48 AND class = 2 ORDER BY button;
```

## 关闭办法
删掉该文件、重跑一次 `rev_20261206_21`（或把动作值 UPDATE 回原版 id），重启 worldserver。

## 不启用会怎样
这些族新建角色的动作栏里是原版法术：能按，但伤害/耗蓝走 3.3.5 老数值，与 CoA 职业体系不一致。
