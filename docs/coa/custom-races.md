# 自定义种族移植（CoA Custom）

本文件记录「把 CoA Custom 的额外可玩种族移植到本仓库」的路线、已完成内容、数据与部署方式，以及对外部
仓库的评估结论。阶段编号沿用项目板：M1 核心层 → M2 种族数据 → M3 客户端接入 → M4 Esteria 五族 →
M5 收尾回归。

## 路线

- 服务端代码基线：`ilusixn/azerothcore-wotlk-coa` 分支 `coa-custom-2.0.1-own.7-core-source`（GPL-2.0，保留署名）。
- 种族 mask：不扩位，沿用作者别名 `1u << ((race - 1) & 31)`；128 位方案作废（见提交历史）。
- 数据来源：`D:\DSH-source\CoA Custom Races`（V2.0.6 服务端包 `CoA-Custom-V2.0.6-Server` 与客户端文件
  `CoA-Custom/files`）。
- 授权：作者发布包的服务端代码按 GPL-2.0 使用并署名；客户端与资产按作者发布包用于本项目（不再分发）。

## M1 核心层（已完成）

| 内容 | 位置 | 状态 |
|---|---|---|
| race bit 全部改为别名写法 | `bf6f8028c7`（8 文件） | 已提交 |
| `CoACustomRaces.Enable` 关闭时忽略 >`RACE_DRAENEI` 的 ChrRaces 行 | `RaceMgr.cpp`、提交 `6887c7d111` | 已提交 |
| 开关统一读取 + 建号拦截 | `src/server/shared/CoACustomRaces.h`、`src/server/coa/CoACustomRaces.cpp` | 已提交 |
| 配置文件 | `src/server/coa/conf/coa_custom_races.conf.dist`（默认 0） | 已提交 |

行为：开关为 0（默认，配置缺失时也是 0）时服务端与上游一致，只有原版 10 个种族可建；`RaceMgr` 不加载
额外 ChrRaces 行，建号钩子也拒绝额外种族。开关为 1 时才使用包内 DBC/SQL 的额外种族。

## M2 种族数据（P1：14 高等精灵、12 赞达拉巨魔、20/29 熊猫人）

数据不是手写，而是由 `apps/coa-custom-races/export_race_sql.py` 从 V2.0.6 世界库 dump 的
`<table>_add` / `<table>_del` 覆盖层中抽取、改写成纯表 SQL 生成，见该目录 README。

生成结果（`data/sql/custom/coa_custom_races/p1_races.sql`，gitignored）：

| 表 | 行数 | 说明 |
|---|---|---|
| `playercreateinfo` | 128 | 4 种族 × 32 职业；14 号按包内 1.8.2 规则改用种族 4 的出生点 |
| `playercreateinfo_action` | 450 | 起始动作条 |
| `playercreateinfo_item` | 66 | 起始物品 |
| `player_race_stats` | 4 | 属性修正 |
| `ascension_custom_class_race` | 84 | 每族 21 个可用自定义职业 |
| `playercreateinfo_skills` / `playercreateinfo_spell_custom` | 0 | 未包含，原因见下 |

本地验证：临时 MySQL 8.0.29（端口 3399）建 `acore_world`，导入本仓库 `data/sql/base/db_world` 的 6 张
基础表（62 行原版 playercreateinfo），再执行生成 SQL：

- 12/14/20/29 各 32 个职业行、4 条属性行、21 条职业可用行；原版 1-11 种族行数 62 → 62 不变。
- 14 号种族 6 个职业的出生点已切到种族 4（泰达希尔 141），模板没有的职业保留覆盖层原出生点——与包的
  `12_race_starts_1.8.2.sql` 行为一致。

未包含的部分（明确缺口）：**种族天赋与语言/武器技能**。dump 里这两张表是种族 mask 键，别名下同一 bit
被 4 个种族共用（例：12 号与 44/76/108），无法归属到单一 P1 种族；包内 `racial combo` 行来自未随包发布的
生成脚本。补齐需要作者原始 world 库或实机核对，见「待人类决策」。

## 部署步骤（服务端）

1. 备份 `Data/dbc`。
2. 把包内 `CoA-Custom/files/dbc/*.dbc` 复制到服务端 `Data/dbc`（ChrRaces、CharBaseInfo、CharSections、
   SkillLineAbility、SkillRaceClassInfo、CreatureDisplayInfo 等一整套必须同源替换，不能只换一张）。
3. 应用 `data/sql/custom/coa_custom_races/p1_races.sql`。
4. `configs/modules/coa_custom_races.conf` 里把 `CoACustomRaces.Enable` 设为 1。
5. 启动后确认日志出现 `CoA Custom Races: extra playable races enabled`。

## 客户端接入（M3，未开始）

包内 `CoA-Custom/files/client`：`patch-retail-*.mpq`、`patch-T.MPQ`、`patch-ZE*.MPQ`、`dinput8.dll`；
`CoA-Custom/files/client_root`：`CoACustomRace.exe`、`EsteriaAppearance.dll`（32 位）与
`Esteria*.bin` 目录、`Vulkan/`、`presets/`。客户端工作区见 `D:\DSH-source\CoA-Client`。

注意：`EsteriaAppearance.dll` 是 32 位，本项目的 CoA64 客户端是 64 位，M4 需要 64 位实现
（见下方评估的 `wowdecomp` Esteria 分支，客户端源码已把该 DLL 移植进引擎）。

## 外部仓库评估

### Medviten 256 位（服务端 `azerothcore-wotlk-256-bit` + 客户端 `wowdecomp-256-bit` `retail-races`）

- 客户端分支是同一套 `wowdecomp` 客户端源码（`Engine/`、`WoW/`、`waystone.ico`），带
  `docs/retail-races-plan.md`；**仓库没有 LICENSE**（默认保留所有权利），不能直接拷代码。
- 服务端是 GPL-2.0，`RaceMask.h` 为 8×uint32，DBC 字段加宽、DB 用 4×BIGINT、包用 8 个 uint32 chunk，
  基线是 Playerbot 版 AzerothCore，不是 CoA。
- 结论：真正区分 66-125 必须 core+client+DBC+DB+包全链路加宽，**代价高、当前不切换**；作为未来升级路径
  记录，前置条件是拿到客户端分支许可或自行在 CoA64 里实现同样的字段/协议，再移植服务端 GPL 实现。
- 另：客户端分支在 `retail-races` 上主要覆盖 Retail 种族（ChrCustomization 表）与零售外观，不是 256 位
  本身；256 位主要体现在服务端 fork。

### `STRHercules/EsteriaWoW`（服务端）

- 默认分支 `main` 含 `modules/mod-custom-server`（含 `src`）、`mod-esteria-crates`、`mod-wxl-dbc` 等；
  `wowdecomp` 的 `docs/retail-race-customization-plan.md`、`docs/TWOFORMS.md` 记录了其服务端协议：
  `extraAppearance BIGINT`、建号 `HRC1` 尾包、角色列表 `HXE1/HXE2` 尾包、单位/对象 padding 64 位、
  `CMSG/SMSG_ESTERIA_RETAIL_LOOK` 0x523/0x524。
- 与 `ilusixn` own.7 比：own.7 直接面向本包的种族（含 66-74 与 `src/server/coa/EsteriaRacials/`），
  更适合当 M4 主基线；EsteriaWoW 的 `mod-custom-server` 是外观系统的**参考实现**，可在补
  `extraAppearance`/retail look 时对照，但两边 CoA 版本需对齐，不能整体替换。
- 结论：**有 M4 所需服务端代码**；主基线仍用 own.7，EsteriaWoW 作为外观协议参考。

### `STRHercules/wowdecomp` 分支 `Esteria`（客户端，本地 `D:\DSH-source\wowdecomp`）

- 客户端已把 `EsteriaAppearance.dll` 的能力移植进引擎：`WoW/Common/ComponentCore/EsteriaAppearance.cpp`
  （约 100KB）、`RetailRace.cpp`、`UprightUndead.cpp`，Glue 侧 `CharacterCreation.cpp`、
  `CharacterSelection.cpp`；协议含建号/角色列表尾包、单位 padding、EA_* 循环命令。
- 这是 M4 客户端侧的**现成实现**（64 位、与我们的客户端同源），但仓库**没有 LICENSE**，需人类确认
  许可后才能基于它改；未确认前只作参考阅读。

### 本地其他目录

- `D:\DSH-source\CustomRacesCoa`（分支 `feat/coa64-206-our-client`）：2.0.6 客户端树 + `races-extras`
  的 25 个服务端覆盖文件与 `races-core.patch`；客户端为 CoA64 专有许可。
- `D:\DSH-source\Custom-Race-3.3.5a`：另一份客户端+服务端 SQL/示例核心代码，无 LICENSE，参考用。

## 待实机验证

- 服务端加载包内 DBC 后的 ChrRaces/CharBaseInfo 行是否齐全（本机未部署 DBC）。
- 建号全流程：客户端种族列表出现 14/12/20/29、建号成功、出生点/起始物品/动作条正确。
- 开关为 0 时额外种族不可建、原版种族行为不变。
- 种族天赋/语言技能（P1 尚未导入）。

## 待人类决策

1. P1 种族天赋补齐方式：使用作者原始 world 库中的 `racial combo` 行，还是按实机截图/天赋表在本地重建。
2. `STRHercules/wowdecomp`（Esteria 客户端源码）与 `Medviten/wowdecomp-256-bit` 无 LICENSE，是否申请
   书面许可后再基于其代码实现 M4/M5。
3. 客户端发行方式：包内 `CoACustomRace.exe` + 32 位 `EsteriaAppearance.dll` 只适合 32 位客户端，
   CoA64 需要自建 64 位运行时（见 M4 评估）。
