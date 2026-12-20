# 机器人模块与上游同步

机器人（bot）功能由两个外部模块提供，核心侧不直接携带机器人的源码。`modules/` 全部被忽略
（`.gitignore:8`），所以模块的版本必须单独固定；只同步核心、不同步模块，就等于只同步了一半。

## 固定的版本（2026-12-21 记录）

| 组件 | 仓库 / 分支 | 提交 | 上游 |
| --- | --- | --- | --- |
| 核心 | `tbcstar/azerothcore-wotlk-coa` @ `main` | `c8ae839296` | `Zyth45/azerothcore-wotlk-coa` @ `coa-bots-3.5.2`（`b75bb5e857`） |
| 机器人模块 | `tbcstar/mod-playerbots` @ `coa` | `59fc2953` | `Zyth45/mod-playerbots` @ `coa`（`e93c5b3d`，Changelog 3.5.2） |
| 副本指令模块 | `tbcstar/mod-dungeon-clear` @ `coa` | `ac7ca4f` | `Zyth45/mod-dungeon-clear` @ `coa`（`373e974`） |

两个模块的 `upstream` 远端已经指向上面的 `Zyth45/*` 仓库。核心的上游分支用 `bots-upstream` 远端追踪，
`git fetch bots-upstream coa-bots-3.5.2` 后比对即可。

`mod-coa-playerbots`（`tbcstar/mod-coa-playerbots` @ `master`，最后提交 `c58a616`）于 2026-12-21 因使用效果
不佳移除，本地检出保存在 `D:\DSH-source\disabled-modules\20261221\mod-coa-playerbots`。它原有的
`CoaBots.*` 配置项（含 `etc/modules/mod_coa_playerbots.conf`）随之失效。

## 构建与运行时前提

- 配置必须带 `-DMODULES=static`，否则 `modules/` 里存在的模块不会被编译进 worldserver。
- `modules/CMakeLists.txt` 在检测到 `mod-playerbots` 时给 `database` 与 `game-interface` 加 `MOD_PLAYERBOTS`
  与 `COA_CORE_COMPANION_LOOT_HEADER`；`mod-playerbots.cmake` 在 MSVC 下把 2073 个源文件拆到
  `modules-playerbots` 静态库，规避 COFF 4 GB 上限。这两个文件是核心与模块的契约，改动需要一起验证。
- 运行 worldserver 前：`etc/modules/playerbots.conf` 必须存在（从 `modules/mod-playerbots/conf/
  playerbots.conf.dist` 安装），并配好 `PlayerbotsDatabaseInfo`；模块 SQL 由 `UpdateFetcher` 从
  `modules/mod-playerbots/data/sql/` 自动应用，因此 `acore_playerbots` 库要先建好。
- `mod-dungeon-clear` 的 conf 通过 `AC_ADD_CONFIG_FILE` 自动安装为 `etc/modules/mod_dungeon_clear.conf.dist`。
- 253 的同步与部署流程见 [deploy-253](../../.agents/docs/deploy-253.md)。

## 同步上游

```bash
# 模块：合并上游最新提交（本地 fork 只包含自己的本地化/修复提交，始终领先上游、不落后）
git -C modules/mod-playerbots fetch upstream && git -C modules/mod-playerbots merge upstream/coa
git -C modules/mod-dungeon-clear fetch upstream && git -C modules/mod-dungeon-clear merge upstream/coa

# 核心：取回上游 3.5.2 机器人分支后比对，只吸收核心相关差异
git fetch bots-upstream coa-bots-3.5.2
git diff --stat bots-upstream/coa-bots-3.5.2..main -- src/ apps/ data/sql/ tools/
```

模块合并后重新构建（`-DMODULES=static`），单元测试与 `build` 阶段通过才算可发布；核心是否跟随
`coa-bots-3.5.2`，以该分支相对 `main` 的核心侧差异为准：若只包含模块目录、构建脚本或 `modules/` 内的内容，
不需要改核心；出现 `src/server/**` 的实际修复时，按常规缺陷流程先复现再吸收。

## coa-bots-3.5.2 分支评估（2026-12-21）

以 `main` 的 `bf3b6fce00` 为基：分支 `ahead 238 / behind 650`，即分支基线停在 11 月下旬、`main` 之后又走了
650 个提交，**不能整体合并**。分支相对 `main` 的差异共 222 个文件（`modules/` 168、`src/` 40、`data/sql/` 6、
`apps/` 2、`deps/` 3、`conf/` 1、根文件 2）：它把机器人模块源码放在核心仓库里，而本仓库用独立模块仓库，
模块只经 `upstream` 同步。

分支里值得单独拿的核心修复（都比较小，与模块无关）：

- `fix(CoA/Pyromancer): Pyroclasm (520019) reads its target only in the target hook`（`567ff42389`）：把
  `AscensionPyromancerAbilities.cpp` 的 `if (GetHitUnit())` 改成 `if (IsInTargetHook() && GetHitUnit())`。
  `main` 的同文件 `:567` 仍是旧写法，而同一函数的 520868 分支在 `:544` 已有守卫，说明该修复未进 `main`：
  `OnEffectHit` 里 `GetHitUnit()` 拿不到目标，每次施法都会记一条日志。
- `fix(CoA/Tinker): Laser Beam reads its target only in the target hook`（`c49a683dda`）：
  `AscensionTinkerAbilities.cpp` 里 `PetCast(player,GetHitUnit(),805459)` 的调用同样加守卫；`main` 的
  `AscensionTinkerAbilities.cpp:429` 已核对，仍是旧写法。
- `Auras that can only be on their owner skip the target search`（`b75bb5e857`）、`Auras around bots no player
  can see look for their targets less often`（`3ea431ef40`）、`Unseen bots: skip a player without a session`
  （`3e71af4831`）：新增 `src/server/game/Spells/Auras/AuraTargetMapPace.h` 并改动 `SpellAuras`、
  `SpellAuraEffects`、`Spell.cpp` 与 `Player.h` 的热点；`main` 没有该文件。属性能改动，且与 `main` 分叉 650
  个提交，需单独评估后手工移植，不能直接 cherry-pick。
- `Random Battleground: leave Akhen City Ruins out of the draw`（`584e0ae5cc`，`InRandom = 0`）与 `main` 的
  `rev_20261209_41_akhen_city_ruins_random_weight.sql`（`RandomWeight = 13`，让它进随机关）意图相反：那是策略
  冲突，不是缺陷。
- `Manastorm.Enable = 1` / 重复 `WeeklyCacheLockout` 等 `.conf.dist` 整理（`c53f3788ec`、`b50b3f0edc`）：`main`
  的 `src/server/coa/conf/coa.conf.dist` 没有这些文本，不适用。