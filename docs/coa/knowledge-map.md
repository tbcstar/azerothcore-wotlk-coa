# 仓库外素材与历史报告定位（D:\DSH-source）

本仓库只保有服务端代码与文档；客户端补丁、DBC 合并件、汉化包、历次调查证据都存放在 `D:\DSH-source`。
本页是这些素材的索引：按场景找到该读的入口文件，再按需读取，不整块载入。

## 纪律

- `D:\DSH-source` 在仓库之外，不受本仓库 `.editorconfig` 与 `tools/verify_all.py` 约束；产物默认**未安装**。
- 交付件的“未写 `D:\Game`、未动 253、未 push”状态每轮都要重新核对，不能沿用上一轮报告的结论。
- 253 只读访问：`ssh -o BatchMode=yes wow@10.10.10.253`。MySQL 账号在 `/home/wow/acore/world-client.cnf`，
  连到的库是 `acore_test_*`，没有线上 `acore_characters`。

## 场景速查

| 场景 | 入口 |
|---|---|
| 移植或更新自定义种族包 | `.tmp-racepack\v11\REPORT.md` |
| 取最新客户端容器 | `.tmp-racepack\v13\patch-ZZZZZ.mpq` |
| 同步服务器 DBC | `.tmp-srvdbc-v10\REPORT.md`、`deliverables\server-dbc-v13\` |
| 上游客户端更新后重打 | `.tmp-refresh-20261218am\REPORT.md` |
| 汉化与术语 | `.tmp-spell-i18n\REPORT.md`、`.tmp-spell-i18n\glossary.md` |
| 汉化总说明 | `CoA-Launcher\汉化与CoA适配说明.md` |
| 客户端 64 位与崩溃 | `.tmp-crash64-rca\REPORT-crash64-rca.md` |
| 客户端计划与裁决 | `CustomRacesCoa\client\docs\`、`CustomRacesCoa\docs\` |
| 仓库与模块审计 | `.tmp-repaudit\REPORT.md`、`.tmp-sm-audit\SM-AUDIT-20261217.md` |
| 253 部署与观察 | `.agents/docs/deploy-253.md`、`.tmp-botgear-prod\deploy-and-observe.md` |
| 机器人背景战场 | `bot-bg-acceptance-runbook.md`、`_coa_bot_patches\` |
| 发行内容与版本说明 | `CoA Custom Races\RACES.md`、`CoA Custom Races\RACE-SELECTION.md` |
| 移植工具脚本 | `CustomRacesCoa\Tools\coa\gen_client_dbc_patch.py` |
| MPQ 工具依赖 | `CoA-Client\build-stormlib\Release\StormLib.dll` |
| 项目长期记忆 | `.dshwolf\memory.md` |

结论要点：

- 种族包合并规则：以上游 `patch-M.MPQ` 的同名 DBC 为基，自研行与文本追加到 string block 末尾；v10 乱码
  根因是把上游新增行插入后**重建了 string block**。
- `v13` 容器 760,216,486 B、sha256 `1FA4E1D5…A28F`；v12 与 v13 没有独立报告，以 v11 规则加每轮
  `12_pack.txt`、`07_pack.txt` 为准。
- 服务器侧六表，`AscensionItemPower.cpp:19` 直接读 ItemAddon。
- `CharSections`、`HDCharSections`、`CharHairGeosets`、`CharStartOutfit`、`CharacterFacialHairStyles`、
  `ChrRaces` 属另行处理的历史缺口，不随增量重打纳入。
- `mpq2.py` 默认的 `.tmp-mpq-tool\bld\StormLib.dll` 已不存在，必须用 `CoA-Client` 里那份。

## 目录用途

| 目录 | 体量 | 用途 |
|---|---|---|
| `CoA-Client` | 107 GB | 客户端工作区，`.tmp-*` 为历次实验与工具链 |
| `azerothcore-wotlk-coa` | 80 GB | 本仓库，含构建产物与临时目录 |
| `CoA Custom Races` | 24 GB | 作者发布的种族包与服务端覆盖层 |
| `.tmp-racepack` | 14 GB | `v1`→`v13` 客户端容器与服务器合并件版本链 |
| `CoA离线数据集` | 13 GB | Exiles 离线库基线（怪物头像、副本地图） |
| `CustomRacesCoa` | 6 GB | 客户端源码、`Tools\coa` 脚本族、计划与裁决 |
| `deliverables` | 1.3 GB | 已交付的服务器 DBC（`server-dbc-v7`→`v13`） |
| `.tmp-refresh-*` | 1.2–1.6 GB | 上游客户端增量审计的证据与脚本 |
| `.tmp-srvdbc-v10` | 0.7 GB | 服务器 DBC 偏差检测与逐行比对 |
| `_bundles` | 2.6 GB | 仓库 bundle 与 253/仓库内容差异清单 |
| `RaceForge Studio` | 0.1 GB | 种族建模用的工具发布目录 |

## 稳定事实

- 客户端补丁以 MPQ 叠加：`patch-ZZZZZ.mpq` 按字母序大于 `M`、`S`、`I`、`CB`、`CU`，同名成员以它为准。
- 判断“某种族是否存在”必须解客户端 `ChrRaces.dbc`；服务端 `chrraces_dbc` 可能只保留少数行。
- 种族外观合法性要查 `CharSections.dbc` 的 `VariationIndex` 与 `ColorIndex` 上限，不能只看存档里的值。
- 角色模型与贴图分散在多个补丁，例如地精女性在 `patch-Q.MPQ` 的 `Character\Goblin\Female\`，缺一不可。

## 维护

新增一轮交付或调查时，在本页补一行指向新入口；报告本体留在 `D:\DSH-source` 各自目录，不复制进仓库。
