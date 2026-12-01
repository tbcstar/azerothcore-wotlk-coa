# 自定义种族移植（CoA Custom）

本文件记录「把 CoA Custom 的额外可玩种族移植到本仓库」的路线、已完成内容、数据与部署方式，以及对外部
仓库的评估结论。阶段编号沿用项目板：M1 核心层 → M2 种族数据 → M3 客户端接入 → M4 Esteria 五族 →
M5 收尾回归。

## 路线

- 服务端代码基线：`ilusixn/azerothcore-wotlk-coa` 分支 `coa-custom-2.0.1-own.7-core-source`（GPL-2.0，保留署名），
  实际文件以包内 2.0.6 覆盖层（`CoA-Custom-V2.0.6-Server` 与 `CustomRacesCoa-coa-custom-2.0.6/races-extras`）为准。
- 种族 mask：不扩位，沿用作者别名 `1u << ((race - 1) & 31)`；128 位方案作废（见提交历史）。
- 数据来源：`D:\DSH-source\CoA Custom Races`（V2.0.6 服务端包与客户端文件）。
- 授权：作者发布包的服务端代码按 GPL-2.0 使用并署名；客户端与资产按作者发布包用于本项目（不再分发）；
  Esteria 外观代码与客户端实现已获准移植（2026-12-01 用户确认），CoA64 客户端自建。

## M1 核心层（已完成）

| 内容 | 位置 | 状态 |
|---|---|---|
| race bit 全部改为别名写法 | `bf6f8028c7`（8 文件） | 已提交 |
| `CoACustomRaces.Enable` 关闭时忽略 >`RACE_DRAENEI` 的 ChrRaces 行 | `RaceMgr.cpp`、提交 `6887c7d111` | 已提交 |
| 开关统一读取 + 建号拦截 | `src/server/shared/CoACustomRaces.h`、`src/server/coa/CoACustomRaces.cpp` | 已提交 `0fd69c4df6` |
| 配置文件 | `src/server/coa/conf/coa_custom_races.conf.dist`（默认 0） | 已提交 |

## M2 种族数据（P1：14 高等精灵、12 赞达拉巨魔、20/29 熊猫人）

### 建号数据

由 `apps/coa-custom-races/export_race_sql.py` 从 V2.0.6 世界库 dump 的 `<table>_add` / `<table>_del`
覆盖层抽取，改写成本仓库的纯表 SQL。生成结果 `data/sql/custom/coa_custom_races/p1_races.sql`（gitignored）：

| 表 | 行数 | 说明 |
|---|---|---|
| `playercreateinfo` | 128 | 4 种族 × 32 职业；14 号按包内 1.8.2 规则改用种族 4 的出生点 |
| `playercreateinfo_action` | 450 | 起始动作条 |
| `playercreateinfo_item` | 66 | 起始物品 |
| `player_race_stats` | 4 | 属性修正 |
| `ascension_custom_class_race` | 84 | 每族 21 个可用自定义职业 |

本地验证：临时 MySQL 8.0.29 导入本仓库 base 表后执行，原版 1–11 种族行数 62 → 62 不变。

### 种族天赋与技能（2026-12-01 第二批）

关键发现：包内种族天赋**不是**通过 `playercreateinfo_spell_custom` 发放，而是由作者的生成表
`src/server/shared/CoaCustomRacials.h`（race → 天赋 spell id）在登录时学习，并由
`src/server/coa/EsteriaRacials/CoaRacialSync.cpp` 清理借用的原版种族天赋。已按作者实现移植：

- `CoaCustomRacials.h`：66 个新增种族的天赋表 + 管理员天赋 spell 清单 + 原版种族技能线判定。
- `CoaRacialSync.cpp`：登录时只保留本族天赋、清除其它族天赋与原版种族技能线（含 12 个原版种族技能）。
- `apps/coa-custom-races/export_racial_sql.py`：从 `CoaCustomRacials.h` 读天赋 id，从包内 SQL 抽
  `spell_dbc` 行，并生成起始技能行；输出 `p1_racial.sql`。
- 生成结果（临时 MySQL 8.0.29 验证通过，需 `--default-character-set=utf8mb4`）：
  - P1 天赋 spell 14 条：12 号 Regeneratin'/City of Gold/Pterrordax Swoop/Embrace of the Loa；
    14 号 Quel'dorei Meditation/Swiftness of the Rangers/Bow Specialization/Enchanting Specialization；
    20/29 号 Quaking Palm/Epicurean/Gourmand/Bouncy/Inner Peace。
  - 语言/种族技能：14 号 Thalassian + Blood Elf - Racial；12 号 Troll + Troll - Racial；
    20 号 Common；29 号 Orcish（包内在这些 bit 上的行是别的同 bit 种族的残留，如 Draenei/Tauren，
    不能直接照搬，故按种族语义给出最小集）。
  - 全种族武器技能 5 行（包内 1.7.1 的 `raceMask = 0` 方案，修复自定义种族猎人没有远程武器/Auto Shot）。

已知缺口：Zandalari 的 `110560 Regeneratin'` 与 `110563 Embrace of the Loa` 需要脚本，而脚本在
`race_racials.cpp` 中依赖未随包发布的 `race_racials_generated.h`（含 GameTele/GO/物品常量与 Loa 列表），
当前只学得会法术、缺少两段脚本行为，**待补**。

### 为什么不用作者原始 world 库

已核查本机所有可得的 world 库：`D:\DSH-source\acore_world.sql` / `acore_worldUS.sql`（Navicat dump，
794/791MB）只有原版 1–11 种族；包内 `1_world.sql` 是 `_add/_del` 覆盖层，不是完整库；仓库内
`data/coa-world/acore_world.7z` 也是原版 CoA 库。天赋数据实际在作者代码生成表里（见上），因此该结论
不影响 P1 收尾；如果后续要逐字节对齐作者的 `playercreateinfo_skills` 行，仍需要 repack 的
`acore_world` 数据目录。

## 部署步骤（服务端）

1. 备份 `Data/dbc`。
2. 把包内 `CoA-Custom/files/dbc/*.dbc` 复制到服务端 `Data/dbc`（整套同源替换，不能只换一张）。
3. 应用 `data/sql/custom/coa_custom_races/p1_races.sql` 与 `p1_racial.sql`（客户端用 utf8mb4 连接）。
4. `configs/modules/coa_custom_races.conf` 里把 `CoACustomRaces.Enable` 设为 1。
5. 启动后确认日志出现 `CoA Custom Races: extra playable races enabled`。

## M3 客户端接入

包内 `CoA-Custom/files/client`：`patch-retail-*.mpq`、`patch-T.MPQ`、`patch-ZE*.MPQ`、`dinput8.dll`；
`client_root`：`CoACustomRace.exe`（32 位）、`EsteriaAppearance.dll`（32 位）、`Esteria*.bin`、`Vulkan/`、`presets/`。
客户端工作区 `D:\DSH-source\CoA-Client` 已建立并提交；自建 CoA64 方案、最小补丁子集与还原方法见该目录
`docs/client-plan.md`（2026-12-01 更新：x64 SQL、Esteria 数据表、32 位 DLL 由自建 64 位运行时替代）。

自建 CoA64（2026-12-01）：用 wowdecomp `Esteria` 源在 `D:\DSH-source\CoA-Client` 构建出 `dist/CoA64.exe`
（SHA256 `53DFEC2D7FC8A124E568759CE8B3DE4F6E585234F9459245A6B1289F1A51531C`，构建参数与坑见该目录
`docs/build-record.md`）。冒烟启动能到 DBC/扩展/Vulkan 初始化，随后 `0xC0000374` 退出，未到登录界面；
实机建号需可登录服务端与匹配补丁集，步骤见 `docs/verification-checklist.md`。

## M4 Esteria 五族（服务端起步）

已移植到 `src/server/shared/` 的线协议头（与客户端逐字节同源）：

- `BodyShapeWire.h`：身体滑条 49 字节 payload，建号 `BSH1` 尾包、角色列表 `BSE1` 尾段（48 槽）。
- `RetailLookWire.h`：Retail 外观 132 字节 payload（版本/种族/性别/数量 + 64 个 u16 choice），
  建号 `RLK1`、角色列表 `RLE1`、世界内 `SMSG_ESTERIA_RETAIL_LOOK`；Two Forms 用版本 2。
- 编译期 `static_assert` 固定 49/132 字节与 magic（在 `CoACustomRaces.cpp`）。

服务端外观持久化（作者 1.9.5 x64 SQL，`16_1.9.5_x64.sql`）：`character_body_shape(guid, binary(49))`、
`character_retail_look(guid, binary(132))`、`character_form_look(guid, binary(132))`；`characters.extraAppearance` 列。
迁移文件 `data/sql/updates/pending_db_characters/rev_20261201_00_coa_custom_races_appearance.sql`（幂等，已验证）。

已移植：`CharacterDatabase` 的 12 条语句、`Player` 的 `LoadBodyShape/LoadRetailLook/LoadFormLook`、
`SendBodyShapeTo/SendRetailLookTo`、`ToggleRetailForm/GetActiveRetailForm`（Two Forms 落库并回发），
登录时由 `CoaAppearancePersistence` 读取三张表；`SMSG_ESTERIA_BODY_SHAPE`(0x575)/`SMSG_ESTERIA_RETAIL_LOOK`(0x576)/
`CMSG_ESTERIA_FORM_LOOK`(0x525)/`SMSG_ESTERIA_FORM_LOOK_ACK`(0x577) 已加。

已移植并编译通过：

- 建号/自定义/转种族的 `RLK1`（Retail 外观）与 `BSH1`（身体滑条）尾包解析（`CharacterRetailLook::ReadTail`/
  `CharacterBodyShape::ReadTail`），带种族/性别一致性校验；建号数据在 `Player::Create` 写入并在 `SaveToDB`
  时落库，自定义/转种族在各自事务里写 `character_retail_look`/`character_body_shape`。
- 角色列表尾段：`HXE1`（extraAppearance 低 8 位）、`HXE2`（Haranir uint64）、`BSE1`、`RLE1`、`RLP1`
  （Two Forms 的停放形态）；`CHAR_SEL_ENUM*` 已增选 `c.extraAppearance`。
- `extraAppearance` 登录读取（`CHAR_SEL_EXTENDED_APPEARANCE`）后写入单位/对象 padding
  （强袭/土灵第 6 字节、Haranir uint64），`CHAR_UPD_EXTENDED_APPEARANCE` 在保存时写入。
- 外观广播：登录时向 200 码内玩家推送，Two Forms 切换后向自己+周围玩家重发。

剩余：Haranir 建号 `HRC1` 尾包（uint64 外观）未解析，新角色要等落库后下次登录生效；客户端（自建 CoA64）
尚未实机验证这些尾包/尾段的顺序与显示。

## 外部仓库评估（结论）

- `Medviten/wowdecomp-256-bit` `retail-races`：同一套 wowdecomp/CoA64 客户端源码，**无 LICENSE**；
  服务端 `azerothcore-wotlk-256-bit` 为 GPL-2.0 的 8×uint32 RaceMask 实现。真 256 位需全链路加宽，
  代价高，当前不切换；记为未来升级路径。
- `STRHercules/EsteriaWoW`：有 `modules/mod-custom-server`（服务端外观）、`mod-esteria-*`、`mod-wxl-dbc`；
  与 wowdecomp 文档中的协议一致，作 M4 协议参考；主基线仍用 own.7。
- `STRHercules/wowdecomp` 分支 `Esteria`（本地 `D:\DSH-source\wowdecomp`）：客户端已把 32 位 DLL 能力移植进
  引擎（`EsteriaAppearance.{h,cpp}`、`RetailRace.cpp`），是 CoA64 自建 64 位运行时的唯一可行来源。
- 本地 `CustomRacesCoa`（2.0.6 客户端树 + 25 个服务端覆盖文件，CoA64 专有许可）与
  `Custom-Race-3.3.5a`（含 1.9.5 x64 SQL 与完整包 SQL 副本，参考用）。

## 待实机验证

- 服务端加载包内 DBC 后 ChrRaces/CharBaseInfo 行齐全；建号 14/12/20/29 全流程；开关 0/1 行为。
- 登录后 `CoaRacialSync` 实际学到 P1 天赋并清掉原版种族技能线。
- 客户端（自建 CoA64 + 最小补丁子集）建号/登录/换装/重登。

## 待人类决策

1. Zandalari 两段脚本：是否由我们依据 `spell_dbc` 与客户端数据重写 `race_racials_generated.h` 所需常量，
   还是等作者发布生成头文件。
2. M4 的 `character_*` 表与 `extraAppearance` 列是否允许进入 `data/sql/updates/pending_db_characters`
   （仓库有 SQL 变更授权规则）。
