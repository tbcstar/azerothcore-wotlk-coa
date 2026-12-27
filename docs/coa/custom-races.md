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
| 配置文件 | `src/server/coa/conf/coa_custom_races.conf.dist`（2026-12-14 起默认 1，常开） | 已提交 |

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
4. `configs/modules/coa_custom_races.conf` 里确认 `CoACustomRaces.Enable = 1`（代码默认已是 1）。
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

## 剩余种族移植（P2/P3/P4）

包内 `1_world.sql` 只是某个时点的覆盖层：它只有 12..32 的行走数据，47 以上的种族由后续补丁
用「克隆另一个种族的行」加上，再由 `*_race_starts_*.sql` 挪出生点。因此 P2 起改用
`apps/coa-custom-races/export_race_batch.py`：按 `apply.sh` 的数字顺序重放包 SQL
（`_add/_del`、`DELETE ... WHERE race IN`、`INSERT ... SELECT <race>, ... FROM t WHERE race=<donor>`、
`SELECT DISTINCT class, <race>`），再套用出生点模板，只输出选中种族的最终行。批次定义、出生点模板、
行数与图标清单固定在 `apps/coa-custom-races/batches/<批>.json`，`--manifest` 在行数不符时返回非零。

### 两个必须先知道的结论

1. **`ascension_custom_class_race` 的列顺序是 `(class, race)`**（包内 `1_world.sql` 自己建的
   覆盖层表就是这么声明），每族应有 21 行自定义职业权限（class 12–32）。早先 `export_race_sql.py`
   把第 0 列当种族读，生成的 84 行里 race 列是 9..31、每族只有 4 行；工具修好后已重新生成，
   现在 race 列只在 12/14/20/29、每族 21 行。按旧文件导入过数据库的环境需要重导 `p1_races.sql`：
   旧文件的 `DELETE ... WHERE race = 12/14/20/29` 覆盖不到它插入的 9..31，重导会撞主键；现在
   DELETE 的种族集合由实际插入的行推导。其余四张表的列顺序与 P1 一致，P1 的行与原样重放逐行相同。
2. 包内用克隆方式加种族时只会带过来「供体种族能玩的职业」，而客户端 `CharBaseInfo` 给每个种族
   30 个职业。为避免「列表里能选、建号失败」，导出器用 `--char-base-info` 补齐缺失职业的起始行：
   位置取该种族的出生点模板（模板也没有的职业退到模板最低职业行），动作条与起始物品取任意一个
   会玩该职业的原版种族。

### 验证环境（临时 MySQL 8.0.29，127.0.0.1:3399）

导入本仓库 base 的 `playercreateinfo`(62 行)/`action`/`item`/`player_race_stats` 后执行 P2+P3+P4：
原版 1–11 仍 62 行；16 个种族每个 32 职业行、1 行属性、21 行自定义职业权限、起始 position 非 0；
重复执行两遍行数不变（幂等）；死骑起点保持 map 609。生成物在
`data/sql/custom/coa_custom_races/{p2,p3,p4}_races.sql`（gitignored，属包数据不随仓库分发）。

### 生成器缺陷修复（2026-12-01）

三个导出器已修，重新生成 P1–P4 全部 SQL：

1. 三份 racial SQL 不再写 `USE acore_world;`（导入自定义库名时会切到生产库，报 1044）。
2. `export_racial_sql.py` 抽取 `spell_dbc` 行时按匹配括号截断，包内语句末的 `;` 不再漏进
   VALUES（旧 `p2_racial.sql` 第 17 行的 `);,`）。
3. 空 `IN ()` 不再生成：`playercreateinfo_skills` 的 DELETE 只按实际写入的 mask 出，并改成
   `INSERT IGNORE`（`raceMask = 0` 的全种族武器行库里已有）。
4. P1 的 `ascension_custom_class_race` 恢复 `(class, race)`，每族 21 行、class 只在 12–32。
5. 所有 `*_races.sql` 的 DELETE 覆盖实际插入的种族，重复导入幂等。
6. 导出器内部用到的表名容器改成有序元组：跳过行的注释块原来按 `set` 迭代顺序输出，同输入
   重生成会得到不同字节（不同 `PYTHONHASHSEED`），现在 8 个文件跨哈希种子逐字节一致。
7. `spell_dbc` 的 float 列必须写**语义值**，不能写 IEEE-754 位模式：包内部分行把 `1.0f` 写成
   `1065353216`（`0x3F800000`），`EffectChainAmplitude_1..3`、`EffectBonusMultiplier_1..3`
   落库会被 MySQL 截断成 `1065350000`（≈1.065e9）。导出器目前把包内 `spell_dbc` tuple 逐字节
   转发、不做类型转换（`REPLACE INTO spell_dbc VALUES`），生成后需按列类型把 float 列的位
   模式改回语义值（`struct.unpack('<f', struct.pack('<I', v))`）。已知残留：`p2_racial.sql`
   4 行、`p7_105_goblin_racial.sql` 7 行（gitignored 包数据，未修）；
   `updates/pending_db_world/rev_20261015_05_sun_cleric_bless_mana.sql` 同样有 3 处（同行，
   他人提交，未动）。

批次清单 `batches/p1.json`…`p4.json` 增加 `expected_race_rows`（每族行数），`--manifest`
在行数或每族行数不符时返回非零；`apps/coa-custom-races/test_export_sql.py` 用合成 dump 回归
上述约束（含两种哈希种子下输出一致），`export_racial_sql.py --allow-missing` 用于 105 这种
不在 `CoaCustomRacials.h` 的种族。

验证（临时 MySQL 8.0.29 `127.0.0.1:3399`，scratch 库，不碰 `acore_test_world`）：
导入本仓库 base 6 张表（含 234 列 `spell_dbc`）后按 p1→p4 顺序执行 8 个文件两遍：

- 第二遍与第一遍所有计数一致（幂等）；原版 1–11 的行数与行 CRC 不变（含 class_race 的 124 行）；
- 20 个可移植种族每个 21 行 class 12–32、32/33 行 `playercreateinfo`、1 行属性；
- `playercreateinfo_skills` 的 `raceMask = 0` 行 57 → 57（INSERT IGNORE 生效），P1 每族技能 6 行；
- 生成物无 `USE`、无空 `IN ()`、无 `);,`；三个旧缺陷均已复现为失败、修复后通过。


### P2：狼人 13、黑铁矮人 48、玛格汉兽人 49、虚空精灵 59、光铸德莱尼 62、夜之子 63

| 表 | 行数 |
|---|---|
| playercreateinfo | 193 |
| playercreateinfo_action | 693 |
| playercreateinfo_item | 128 |
| player_race_stats | 6 |
| ascension_custom_class_race | 126 |

出生点：13 北郡（模板 1）、48 寒脊山谷（模板 3）、49 试炼谷（模板 2）、59 幽影谷（模板 4）、
62 幽影谷（模板 11，1.8.2 覆盖 1.4 的 4；包内覆盖层已把 race 11 自己挪到泰达希尔，所以模板 11 的坐标就是幽影谷）、
63 永歌森林（模板 10，1.8.2 覆盖 1.4 的 5）。
图标：`CoA_Race_Worgen`、`CoA_Race_DarkIronDwarf`、`CoA_Race_MagHarOrc`、`CoA_Race_VoidElf`、
`CoA_Race_LightforgedDraenei`、`CoA_Race_Nightborne`（测试客户端已在 patch-T 里，未改动）。

进游戏看什么：

1. 建号界面滚到六族，图标是种族专属图（不是默认圆问号）。
2. 每族建一个角色：出生地分别为 北郡 / 寒脊山谷 / 试炼谷 / 幽影谷 / 幽影谷 / 永歌森林。
3. 新建角色动作条有技能、背包有起始物品；登录后 `CoaRacialSync` 学会该族天赋。
4. 任选一个自定义职业（class 12–32）建号不报「角色创建失败」。


### P3：机械侏儒 67、暗堕者 80/81、吉尔哥布林（挣脱者）105

| 表 | 行数 |
|---|---|
| playercreateinfo | 128 |
| playercreateinfo_action | 465 |
| playercreateinfo_item | 94 |
| player_race_stats | 4 |
| ascension_custom_class_race | 84 |

出生点：67 寒脊山谷（模板 3）、81 永歌森林（模板 10）；80 与 105 包内没有 start 补丁，沿用克隆来源
（80 来自联盟 1 → 北郡，105 来自兽人 2 → 试炼谷）。属性：67 取自侏儒 7、80/81 取自亡灵 10、
105 取自地精 9。图标：`CoA_Race_Mechagnome`、`CoA_Race_Darkfallen`（80/81 共用）、
`CoA_Race_Unshackled`（105，测试客户端原来缺，本批补进 patch）。

进游戏看什么：

1. 建号界面出现三族，105 的图标就是挣脱者图标（不是默认圆问号）。
2. 机械侏儒在寒脊山谷、暗堕者 80 在北郡 / 81 在永歌森林、吉尔哥布林在试炼谷。
3. 105 登录后学 6 条天赋（15001051–15001056）：Current Rider（战斗外 +50% 游泳）、Deepwater Mind、
   Gillbreather、Brine Mending（水下每秒 1% 最大生命）、Brineborn Cascade（弹跳治疗/伤害，2 分钟 CD）、
   以及 Current Rider 的游泳速度光环。三条脚本天赋在 `race_racials.cpp` 里实现，绑定见
   `data/sql/updates/pending_db_world/rev_20261203_00_coa_custom_races_105_gilgoblin_racial.sql`。
4. 暗堕者 80/81 的模型/贴图来自包内 patch-ZES，若种族预览是空白，说明该 patch 没进测试客户端。


### P4（M4 最后一档）：至高岭牛头人 66、土灵 68/69、哈拉尼尔 70/71、狐人 74

| 表 | 行数 |
|---|---|
| playercreateinfo | 192 |
| playercreateinfo_action | 697 |
| playercreateinfo_item | 146 |
| player_race_stats | 6 |
| ascension_custom_class_race | 126 |

出生点：66 血蹄村（模板 6）、68 寒脊山谷（模板 3）、69 血蹄村（模板 6）、70 血蹄村（模板 6）、
71 幽影谷（模板 4）、74 试炼谷（模板 2），都来自 `6_race_starts_1.4.sql`。图标：
`CoA_Race_HighmountainTauren`、`CoA_Race_Earthen`（68/69 共用）、`CoA_Race_Haranir`（70/71 共用）、
`CoA_Race_Vulpera`。

进游戏看什么：

1. 六族都能建号，出生地见上；土灵/哈拉尼尔的联盟与部落两个 id 分别出生在对应阵营的起始点。
2. 外观走 Esteria 模型（服务端 M4 线协议已移植）：登录后角色不会变成默认模型；正式服形态
   （retail form）要等 64 位 Esteria 客户端路径，本轮只保证数据与建号。
3. 狐人 74 用 Esteria 狐人模型，不是旧版 19；19 仍隐藏。

### P5 部署命令（测试机 10.10.10.253，需有人类凭据）

```bash
# 1) 编译 + 安装（build 目录与 prefix 以 CMakeCache 为准：grep -E "CMAKE_(INSTALL_PREFIX|BUILD_TYPE)" CMakeCache.txt）
cd /home/wow/acore/build && cmake --build . -- -j"$(nproc)" && cmake --install .

# 2) 导入 P5 的 SQL：p5_racial_scripts / p5_110690_two_forms 仍在
#    data/sql/custom/coa_custom_races/（gitignored），先 scp 到 /tmp 再导；
#    105 的两份随仓库进了 pending_db_world，worldserver 启动时由 DB updater 自动应用
#    （Updates.EnableDatabases=7 + Updates.AutoSetup=1；DELETE+INSERT，幂等，重复应用无副作用）
mysql -u<admin> -p acore_test_world < /tmp/p5_racial_scripts.sql
mysql -u<admin> -p acore_test_world < /tmp/p5_110690_two_forms.sql

# 3) 重启 worldserver 后校验（日志与库两条线都要对）
grep -E "Loaded [0-9]+ spell script names|is not registered|does not exist in Spell.dbc" Server.log | tail -5
mysql -u<admin> -p acore_test_world -e "SELECT COUNT(*) AS bindings FROM spell_script_names WHERE ScriptName LIKE 'spell_gilgoblin%'; SELECT COUNT(*) AS rows_105 FROM spell_dbc WHERE ID BETWEEN 15001051 AND 15001058; SELECT COUNT(*) AS lang_rows FROM playercreateinfo_skills WHERE raceMask = 256;"
```
                    - 预期：`Loaded 9476 spell script names`（现 9473 + 3 条吉尔哥布林），无 `is not registered`；
                    bindings = 3、rows_105 = 8、lang_rows = 1。

### 已知缺口

- 105 吉尔哥布林：已映射 `{105, {15001051–15001056}}`，三条脚本天赋由 `race_racials.cpp` 里的
  `spell_gilgoblin_current_rider` / `_brine_mending` / `_brineborn_cascade` 实现；spell_dbc 8 条 +
  3 条绑定已随仓库落地为
  `data/sql/updates/pending_db_world/rev_20261203_00_coa_custom_races_105_gilgoblin_racial.sql`，
  重启 worldserver 由 DB updater 应用（幂等）。
  语言同样落地为
  `data/sql/updates/pending_db_world/rev_20261203_01_coa_custom_races_105_gilgoblin_language.sql`，
  往 `playercreateinfo_skills` 写 mask 256（`1 << ((105-1) & 31)`） → Orcish 109；
  种族技能页签刻意不加（`CoaRacialSync` 会剥掉原版种族技能线，天赋法术直接进法术书）。
- 语言/武器技能行走 `playercreateinfo_skills` 的别名 mask，P1 起就是跳过状态，未变。
- 72/77 天裔按包内说明默认隐藏，未移植。

## 天裔 72/77（Skyborne）核查（2026-12-01，只读）

结论先说：**是半成品——DBC 与服务端数据都在，模型/图标没随包发布，种族天赋也没映射**。
作者自己的说明只有 `RACES.md` 的一格 "Shipped hidden"，没有写原因；`INSTALL-GUIDE.txt`、
`PATCH-NOTES-V2.0.6.txt` 完全没提 72/77；`race-selection.csv` 的 note 是「默认隐藏」。
（`MY-RACES-PLAN.md` 是我们自己的分档笔记，不是作者文档，别当证据。）

### 有的（数据层完整）

| 项 | 情况 |
|---|---|
| `ChrRaces.dbc` | 72 = "Windshaper Skyborne"（Horde，file `SkyborneHorde`）、77 = "High Order Skyborne"（Alliance，file `Skyborne`）；display 977477/977478、977479/977480；flags=13（与已移植的 80/81 相同，不是隐藏位） |
| `CharBaseInfo.dbc` | 72/77 各 30 个职业（patch-T 版与包内最新版都有） |
| `CharSections` / `CharStartOutfit` / `UICameraAppearanceChrRaces` | 72/77 都有行 |
| 服务端起始数据 | 包 SQL 把 72 从兽人 2、77 从联盟 1 克隆：各 10 职业行、42/41 动作、20/13 物品、1 行属性、21 行自定义职业；**没有** start 模板补丁（所以 72 落试炼谷、77 落北郡） |

### 缺的（所以没法真玩）

1. **模型**：display 977477 → CreatureModelData 901295 → `custom\skyborne\runtime\male\7478487.m2`
   （女 `custom\skyborne\runtime\female\7478494.m2`）。对包内 100 个 client MPQ 与测试客户端逐个
   `SFileOpenFileEx` 直查（不依赖 listfile）：**全部不存在**；`EsteriaAppearanceGeometry.bin` 里引用的
   `custom\skyborne\expanded\...` 也不存在。
2. **图标/立绘**：`Interface\Icons\CoA_Race_Skyborne.blp`、
   `UI-CharacterCreate-Skyborne{,Horde}{Male,Female}.blp`（作者 staged glue 里有引用）包内与客户端都没有。
3. **天赋**：`src/server/shared/CoaCustomRacials.h` 没有 72/77 条目；包内 SQL 虽然有
   `110760 Skyborne Wings`、`110761 Skyborne Glide` 的 spell_dbc 行，但没有任何种族映射会学它们
   （且 110760/110761 在 managed 列表里，会被 `CoaRacialSync` 清掉）。
4. 作者侧证据：`Esteria-RaceGuide/RetroPorter/docs/SKYBORNE.md` 记录 Forever beta 的 Skyborne
   （RaceID 95/96、ChrModel 218/219）在 2026-09-28 完成转换（1,219 文件：6 M2 / 6 SKIN / 106 ANIM /
   1,101 BLP），但输出写在作者本地 `G:\RetroPorterWork\skyborne\output\...`，**没有打进发布包**。

### 「隐藏」到底是谁在隐藏

包内最新 lua 有隐藏面板：默认隐藏清单是 `Nerubian|#120|Lost One|#125|Mo'arg|#119`，另可写
`CoAHiddenRaces.txt` / CVar `coaHiddenRaces`。**72/77 不在这份清单里**；而我们现在装的 lua 是 patch-T 版，
连隐藏面板都没有。所以严格说：包里没有把 72/77 从列表里屏蔽的代码，它们在列表里会出现，
只是模型加载不到。作者写的 "Shipped hidden" 更接近「这批资源没发出去、按隐藏处理」。

### 强行开启会怎样（风险从高到低）

1. 模型缺失：建号预览/角色身体空白，可能是黑模型或直接崩（包内故障排查就是为这类「没有身体模型」准备
   的，作者还给 Drakonid/Grummle 做过「服务器把无身形角色切回男性」的兜底）。
2. 零天赋：种族没有天赋映射，`CoaRacialSync` 还会把借来的原版种族技能清掉。
3. 只有 10 个职业能建：客户端列 30 个，其余 20 个点下去会被服务端拒绝（要像 P2–P4 那样补职业行）。
4. 无图标/立绘：列表里只有名字（默认图标），不影响功能。
5. 出生点固定为试炼谷/北郡（没有 start 模板）。

要做完需要：把 RetroPorter 的 `custom\skyborne\` 资源并进客户端补丁、补图标与立绘、给 `CoaCustomRacials.h`
加 72/77 的两条天赋映射、再按 P2–P4 的流程补职业行。**本轮不动它**。

## 建号只保留 CoA 自定义职业（客户端 + 服务端）

- 客户端：见 `CoA-Client/docs/build-record.md`「第三批」——`CharacterCreate.lua` 里把
  `VANILLA_CLASS_IDS` 置空、`CanCreateWCR()` 返回 false（切换按钮随之消失、列表恒为 21 个 CoA 职业），
  另加 `CharCreateSwapClassesButton:Hide()` 兜底。
- 服务端：`CoACustomRaces.AllowVanillaClasses`（`configs/modules/coa_custom_races.conf`，默认 0）。
  在 `CoACustomRaces.Enable = 1` 时，`AccountScript::CanAccountCreateCharacter` 对 class < 12（原版 1–9、
  死骑 6、英雄 10）返回 false，`CharacterHandler` 回 `CHAR_CREATE_DISABLED`；class ≥ 12 的 CoA 自定义职业不受影响。
  这个钩子**没有 RBAC 跳过权限**，比核心的 `CharacterCreating.Disabled.ClassMask = 0x5FF`
  更硬（后者可被 `RBAC_PERM_SKIP_CHECK_CHARACTER_CREATION_CLASSMASK` 绕过）。
  影响范围只有「建号」：已有原版职业角色照常登录，玩家机器人（直接写库）不受影响。
  想恢复双列表：把 `CoACustomRaces.AllowVanillaClasses` 设为 1。

## 9 地精 / 19 狐人 / 55 艾瑞达 的启用条件与数据落点（2026-12-14）

三族按客户端 `ChrRaces.dbc` 的阵营启用：9、19 部落，55 部落（`FactionID 2 / TeamID 1`，与熊猫人 20 相同），
起始点统一取试炼谷模板 `1/14 (-618.5180053710938, -4251.669921875, 38.71799850463867, 0)`，死亡骑士仍落
`609/4298` 黑锋要塞点。20/29 熊猫人同时按客户端改正阵营：20 部落（出生改试炼谷）、29 联盟（出生改艾尔文森林）。

### 开关语义（`configs/modules/coa_custom_races.conf`）

| 配置 | 9 / 19 / 20 / 29 / 55 | 说明 |
|---|---|---|
| `CoACustomRaces.Enable = 1`（默认，2026-12-14 起常开） | 都能建 | 放行任意种族；本补丁的 SQL、任务 mask、天赋映射开始生效 |
| `CoACustomRaces.Enable = 0`（显式关闭） | **都建不了** | `RaceMgr` 丢弃 >`RACE_DRAENEI` 的 ChrRaces 行，`CanAccountCreateCharacter` 只放行 `IsStockRace`；客户端列表里能点到，服务端回 `CHAR_CREATE_DISABLED` |
| `Enable = 1` + `AllowVanillaClasses = 0`（默认） | 只能建 12–32 号 CoA 职业 | 原版 1–11（含死骑 6、英雄 10）被拒，`CHAR_CREATE_DISABLED` |
| `Enable = 1` + `AllowVanillaClasses = 1` | 种族 × 全部 32 职业 | 需 `playercreateinfo` 有对应 (race, class) 行；12 族已补 32 个职业 |

建号硬门槛仍是 `playercreateinfo` 的 (race, class) 行（缺失即 `CHAR_CREATE_ERROR`），见 `Player::Create`。
`Enable = 0` 时数据库改动是惰性的，不会让三族意外出现在可建列表里。

### 数据落点（stage 2 之后）

| 表 | 9 | 19 | 55 | 来源 |
|---|---|---|---|---|
| `chrraces_dbc` | 客户端原值 | 客户端原值 | 客户端原值 | 不需要行；补丁只对齐 20/29 |
| `playercreateinfo` | 32 职业 | 32 职业 | 32 职业 | 作者包 `1_world.sql` 导出；55 由 9/19 模板手写（作者包没有 55 的建号行） |
| `playercreateinfo_action` | 113 | 113 | 113 | 作者包导出；55 于 stage 2 从兽人模板（24 行）扩到与 9 相同的 113 行模板 |
| `playercreateinfo_item` | 32 职业 | 32 职业 | 64 | 作者包只给 9/19 的 4 个职业；其余职业按仓库 `rev_20261206_20` 的隐藏新手包 `777989`/`977028` 补齐 |
| `player_race_stats` | `-5/2/0/3/0` | `-5/2/0/3/0` | `1/-3/0/0/2` | 作者包导出（同亡灵体型）；55 按德莱尼体型（11/62 同线） |
| `playercreateinfo_skills` | 作者行 | 作者行 | 派生 | 作者 dump 的 `raceMask` 行（stage 2 原样搬入）；作者无数据的族按 base 表同构派生 |
| `playercreateinfo_spell_custom` | `20589` | `20589` | — | 作者 dump 的 `racial combo` 行 |
| `spell_dbc` | — | — | `110740`–`110744` | 作者 `mod-custom-races/data/coa-custom/racials.sql:145-149` |
| `ascension_custom_class_race` | 21 | 21 | 21 | 12–32 号自定义职业 |

落盘文件：`zzzz_rev_20261214_01_…`（stage 1：建号/属性/职业行/任务 mask）与
`zzzz_rev_20261214_02_…`（stage 2：作者源天赋、语言/熟练、动作条、新手包），两者都是单事务幂等。
20/29 的阵营值另在 `rev_20261208_60_coa_pandaren_faction_team_fix.sql` 按客户端改正。

### 语言行与 `spell_custom` 的口径（253 复核）

- **语言行每族 1 条是对的**，stock 族的「2 条」是「语言 + `<Race> - Racial` 技能线」：
  客户端 `SkillLineAbility.dbc` 对 mask `256`/`262144`/`524288`/`268435456`/`32768`
  分别只有 2/0/0/0/0 条行，即移植族没有种族技能线可写。多写一条会得到一个客户端
  显示不出来的技能。语言一律按阵营：部落 `109` Orcish，联盟 `98` Common。
- 作者包（`rev_20261204_10`）按「20=联盟、29=部落」写过语言行，stage 2 先 DEL 掉这两条
  反向行再写正确行（`zzzz_rev_20261214_02` section B）。
- **`playercreateinfo_spell_custom` 对 20/29 是 0 行，符合设计**：stock race 1 的 78 行是
  `Local live baseline 20260903 class NN: general`（12–32 号自定义职业的基线法术，raceMask=1），
  不是种族天赋；全族基线由 `raceMask=0` 的 536 行提供，移植族同样吃这条路径。移植族的
  种族天赋由 `CoaCustomRacials.h` 映射、`CoaRacialSync` 在登录时发放（`PLAYERHOOK_ON_LOGIN`，
  `CoaRacialSync.cpp:49-70`）。
- `CharBaseInfo` 是**客户端 DBC**（`.agents/docs/systems/ascension-character-creation.md`），
  服务端不做建号校验（`src/server` 无 `CharBaseInfo` 引用），所以它不在 world 库表里、也没有
  「补齐 7 张表」这一说。
- 服务器 `data/dbc/SkillRaceClassInfo.dbc` 的职业/种族位对 9/19/20/29/55 全是 `0xFFFFFFFF`，
  语言与武器熟练行会真的被 `Player::LearnDefaultSkill` 学会（`Player.cpp:13212-13223`）。

`acore_test_world` 实测（2026-12-14，三个补丁都是二次执行同值，幂等）：

| 项 | 9 地精 | 19 狐人 | 20 熊猫人（部落） | 29 熊猫人（联盟） | 55 艾瑞达 |
|---|---|---|---|---|---|
| `chrraces_dbc` | 客户端原值 | 客户端原值 | FactionID 2 / BaseLanguage 1 / Alliance 1 | 1 / 7 / 0 | 客户端原值 |
| `playercreateinfo` | 31 杜隆塔尔 (1,14) + DK | 同左 | 同左 | 31 艾尔文 (0,12) + DK | 31 杜隆塔尔 + DK |
| `player_race_stats` | `-5/2/0/3/0` | `-5/2/0/3/0` | `5/-4/1/-4/2` | `5/-4/1/-4/2` | `1/-3/0/0/2` |
| `playercreateinfo_skills`（按位展开） | `109`+`125`+2 武器 | `109`+`315`+3 武器 | `109`+5 武器 | `98`+5 武器 | `109`+5 武器 |
| `playercreateinfo_action` / `_item` | 113 / 84 | 113 / 84 | 120 / 50 | 120 / 50 | 113 / 64 |

作者包给 9/12/19 的 `playercreateinfo_skills` 用了**复合 raceMask**（`262400` = 9\|19、
`264192` = 12\|19、`276736` = 12\|13\|14\|19），原样搬入后按位展开会让 9 号也吃到 19 号的武器行、
让 12 号吃到 19 号的 `Troll - Racial`。**这是作者数据本身的形状：一个 raceMask 行被多个种族共享，
展开后跨族共享武器/种族技能行，属已知副作用，不是 bug**，不要当缺陷重新排查。

### 数据来源映射表（26 族，2026-12-14 核对）

「作者源」列给出该族建号数据的出处；「天赋来源」列给出种族技能/法术的出处。作者包路径统一缩写：
`PKG` = `D:\DSH-source\CoA Custom Races\CoA-Custom-V2.0.7-Server\CoA-Custom\files\sql\1_world.sql`，
`MOD` = `D:\DSH-source\mod-custom-races\data\coa-custom\racials.sql`，
`SEL` = `D:\DSH-source\CoA Custom Races\race-selection.csv`（作者自己的种族清单）。

| 族 | 名称 | 阵营 | 建号数据（PKG） | 天赋来源 | 状态 |
|---|---|---|---|---|---|
| 1–8、10–11 | 原版 | 客户端 | 仓库 base 表 | 仓库 base 表 | 完整 |
| 9 | 地精 Goblin | 部落 | PKG（32 职业 / 113 动作条 / 20 物品 / 属性 / 21 职业行） | MOD 无该族；PKG 只有 `20589 Escape Artist` | 建号完整；**无 racial 法术**（客户端 `SkillLineAbility` 对该位也只有 2 条语言行） |
| 12 | 赞达拉巨魔 | 部落 | PKG | `SEL`：4 个，`Spell.dbc 抽取`；正文行在 PKG `playercreateinfo_spell_custom` | 完整（天赋由 `CoaCustomRacials.h` 映射） |
| 13 | 狼人 Worgen | 联盟 | PKG | PKG + MOD | 完整 |
| 14 | 高等精灵 | 联盟 | PKG | PKG + MOD | 完整 |
| 19 | 狐人（旧版） | 部落 | PKG（32 / 113 / 20 / 属性 / 21） | PKG 只有 `20589` 与语言行；`SEL` 记 7 个但源为「Spell.dbc 抽取」 | 建号完整；**天赋取同族 74 的 `110640/110645–110650`**（`rev_20261204_17` 已有 `spell_dbc` 行） |
| 20 | 熊猫人（部落） | 部落 | PKG（作者按联盟写，已在 stage 1 改正） | 作者 dump 的 20/29 两行阵营是反的，**未搬** | 建号完整；语言按客户端阵营派生 |
| 29 | 熊猫人（联盟） | 联盟 | 同上（作者按部落写） | 同上 | 同上 |
| 48 | 黑铁矮人 | 联盟 | PKG（>32 号，导出时受别名限制） | 无 | 建号完整；语言/熟练为派生 |
| 49 | 玛格汉兽人 | 部落 | PKG | 无 | 同上 |
| 55 | 艾瑞达 Eredar | 部落 | **作者源也无建号行**（`SEL` 只登记阵营与 5 个天赋位），按 9/19 模板手写 | `MOD:145-149` 5 条 `spell_dbc` | 建号完整；天赋于 stage 2 首次落地 |
| 59 | 虚空精灵 | 联盟 | PKG | PKG | 完整 |
| 62 | 光铸德莱尼 | 联盟 | PKG | PKG | 完整 |
| 63 | 夜之子 | 部落 | PKG | PKG | 完整 |
| 66 | 至高岭牛头人 | 部落 | PKG | PKG | 完整 |
| 67 | 机械侏儒 | 联盟 | PKG | PKG | 完整 |
| 68 | 土灵（联盟） | 联盟 | PKG（4 个职业的起始物品） | PKG | 建号完整；物品与语言按 stage 2 补齐 |

`SEL` 的 `racial_src` 列对每一族都写「Spell.dbc 抽取」，`racial_count` 列给出该族天赋数（9=0、12=4、
19=7、20/29=10、55=5）；因此「作者源」在天赋这一维实际是 `MOD`（Esteria/CoA Custom 1.9 的种族包），
`PKG` 只负责建号与 `racial combo` 类创造期法术。

### 任务与天赋

- 任务：`CoACustomRaces::QuestRaceMask` 加 9/19/55 → `ORC|TROLL`，并把 20/29 随阵营互换
  （20 → `ORC|TROLL`、29 → `HUMAN`）。不补这一步，三族只带自己的别名 bit，任何 stock 起始任务都拒收。
- 天赋：55 的 `110740–110744` 由 stage 2 从作者 `MOD` 搬入 `spell_dbc`，`CoaCustomRacials.h` 的原条目与
  `AllowedSpellIds()` 白名单都已存在，登录时由 `CoaRacialSync` 学习。19 仍是与 74 同族的那一套
  `110640/110645–110650`（作者包对 19 只给 `20589`，与 `SEL` 记的 7 个不符）。9 号没有 racial 法术可用：
  作者源没有，客户端 DBC 对该位也只有语言行——这是**已知缺口**，不是本轮的省略。
- 语言/武器熟练：作者 dump 的 `playercreateinfo_skills` 行按 `raceMask` 别名给出（9→256、19→262144、
  13→4096、14→8192、9/19 共用 262400），stage 2 原样搬入；作者没有的族（20/29/48/49/55/59/62/63）按 base
  表同构派生。66/67/68 的别名位与人类/矮人/暗夜精灵冲突，**不写 mask 行**，只能走 `CoaRacialSync` 兜底。

## 2026-12-27：v2.0.8 新种族 P9 撤回（用户决定不移植）

- 用户决定：不再移植 v2.0.8 的 5 个新种族——无面者 87、真菌人 93、龙人 98/100、虚灵 109（"Ethereal 和 虚灵" 同指 109）。
- 撤回内容：`patch-ZZZZZ.mpq` 恢复为 P9 之前版本（787,141,054 B，sha256 85C8DDB5…，11,705 成员，不再含 v2.0.8 的 7 张合并 DBC、345 个种族资源与 230 个装备外观模型）；253 `acore_test_world` 删掉这 5 族的 playercreateinfo/action/item、player_race_stats、ascension_custom_class_race 行以及 21 条 spell_dbc、4 条 spell_script_names；253 worldserver 二进制恢复到 P9 前（md5 9fc8c6f1…，2026-12-23 版），源码与 `CoaCustomRacials.h` 回到 P9 前，删掉 `drakonid_racials.cpp`/`EsteriaRaceIds.h`；本地仓库 P9 改动已回退（stash `p9-new-races-rollback-20261227`），`p9_races.sql`/`p9_racial.sql` 移到 `.tmp-race208/removed_p9_sql/`。
- 回滚前存档：`/home/wow/backup/p9-rollback-20261227/*.sql`（被删的库行）、`.tmp-race208/work/patch-ZZZZZ.p9b-work.mpq`（被撤下的客户端包）。
- 同轮并入的通用文件（x64\ 的 4 个 Esteria*.bin 与 EsteriaQiraji/Saberon.bin、Data\Retail\Assets\EquipmentFitting 的 23 个文件）没有从 5 族专用内容里拆出，属于 v2.0.8 通用资源，保留。
