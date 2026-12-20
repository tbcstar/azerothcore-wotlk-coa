# 机器人模块与上游同步

机器人（bot）功能由两个外部模块提供，核心侧不直接携带机器人的源码。`modules/` 全部被忽略
（`.gitignore:8`），所以模块的版本必须单独固定；只同步核心、不同步模块，就等于只同步了一半。

## 固定的版本（2026-12-21 记录）

| 组件 | 仓库 / 分支 | 提交 | 上游 |
| --- | --- | --- | --- |
| 核心 | `tbcstar/azerothcore-wotlk-coa` @ `main` | `bf3b6fce00` | `Zyth45/azerothcore-wotlk-coa` @ `coa-bots-3.5.2` |
| 机器人模块 | `tbcstar/mod-playerbots` @ `coa` | `b753d897` | `Zyth45/mod-playerbots` @ `coa`（`e93c5b3d`，Changelog 3.5.2） |
| 副本指令模块 | `tbcstar/mod-dungeon-clear` @ `coa` | `ac7ca4f` | `Zyth45/mod-dungeon-clear` @ `coa`（`373e974`） |

两个模块的 `upstream` 远端已经指向上面的 `Zyth45/*` 仓库。核心的上游分支用 `bots-upstream` 远端追踪
（`git remote get-url bots-upstream`）；该分支的提交只有在能连到 GitHub 时才能取到，取到后把 sha 补进上表。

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