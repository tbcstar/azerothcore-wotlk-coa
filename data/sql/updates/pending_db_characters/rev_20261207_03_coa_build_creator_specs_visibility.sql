-- 修复 Hero Architect（游戏内「原型」面板）预设构建在列表中不可见 / 不在满级页签的问题。
--
-- 预设构建由 rev_20261126_01_coa_build_creator_coa_specs.sql 写入：
--   entry 1001-1070、owner_account = 0、author = 'Sidekick'、category = 1（Leveling）、flags = 0。
--
-- 线上职业分布已确认：角色 class 全部落在 12-32（21 职业），没有任何 class = 10。
-- 因此本文件【不】修改 class：客户端默认职业筛选 = 玩家自己职业（AddOn buildcreator.lua
-- ApplyDefaultClassFilter），预设的 class 12-32 本来就与真实职业一一对应，改成 10 反而会把
-- 预设从所有真实职业的筛选里踢出去。
--
-- 本文件只做两件事：
--   1. flags |= 1（Footer: AscensionBuildCreatorRules.h FEATURED_FLAG = 1）：打上 Featured，
--      玩家在筛选里勾「精选」时任何职业都能看到这批预设，作为跨职业兜底。
--   2. category 1(Leveling) -> 2(Level60PvE)：这批是满级专精预设，应落在满级 PvE 页签。
--      Level60PvE 是客户端在 MaxPlayerLevel = 60 的服务器上会请求的分类
--      （AddOn buildcreator.lua:49-50 tinsert(BuildCategories, Enum.BuildCategory.Level60PvE)，
--      服务端 AscensionBuildCreatorRules.h 的 CATEGORIES[2] = "Level60PvE"），
--      且库里已有 203 条 category = 2 的真实构建，不是空分类。
--
-- 分档依据（coa_build_creator_spell 每行 level 的最大值，逐条统计）：
--   1001-1064、1067-1070：max(level) <= 59（其中 51 有 56 条、48 有 5 条、57 有 4 条、
--                          50 有 2 条、1 有 1 条）  共 68 条
--   1065、1066：max(level) = 60                        共 2 条
--   说明：level 是「该法术自身的等级」（例：entry 1063 的 52 条法术 level 全为 1），不是
--   「构筑适用的角色等级」的证据在于：线上目录里 category = 1 的 121 条历史构建中有 89 条
--   max(level) 也是 60，category = 2 的 186 条则 100% 是 60。所以按 <= 59 / = 60 硬切会把
--   68 条满级专精留在「练级」页，达不到修复目的；本文件统一落到 Level60PvE(2)，两条
--   max(level) = 60 的也同页。若确实要按字面分档，见文件末尾的备选语句。
--
-- 幂等：两条 UPDATE 都带 `entry BETWEEN 1001 AND 1070 AND owner_account = 0`，重复执行结果不变。
-- 只命中服务端自有预设：玩家自建构建的 entry 由 NextEntry++ 从加载时 max(entry)+1 起分配
-- （AscensionBuildCreator.cpp:57/178/582），必然大于 1070，且 owner_account = 玩家账号（>= 1）。
-- 应用后需重启 worldserver（LoadCatalog 只在启动时执行一次，AscensionBuildCreator.cpp:798）。

-- 1. 打上 Featured 标记（跨职业兜底：筛选项「精选」）
UPDATE `coa_build_creator`
SET `flags` = `flags` | 1
WHERE `entry` BETWEEN 1001 AND 1070 AND `owner_account` = 0;

-- 2. 从「练级」页移到满级 PvE 页（70 条：68 条 max(level) <= 59 + 2 条 max(level) = 60）
UPDATE `coa_build_creator`
SET `category` = 2
WHERE `entry` BETWEEN 1001 AND 1070 AND `owner_account` = 0;

-- 备选（按 level 字面分档，与上面的第 2 条二选一，不要同时执行）：
-- 68 条 max(level) <= 59 留在 Leveling(1)，2 条 max(level) = 60 移到 Level60PvE(2)：
-- UPDATE `coa_build_creator`
-- SET `category` = 1
-- WHERE ((`entry` BETWEEN 1001 AND 1064) OR (`entry` BETWEEN 1067 AND 1070))
--   AND `owner_account` = 0;
-- UPDATE `coa_build_creator`
-- SET `category` = 2
-- WHERE `entry` IN (1065, 1066) AND `owner_account` = 0;

-- 备选（本服 MaxPlayerLevel = 70 时）：满级 PvE 页签是 CATEGORIES[5] = "Level70PvE"
-- （AddOn buildcreator.lua:54-55 只在 GetMaxLevel() == 70 时请求它），把第 2 条改成 category = 5。
-- 备选（本服是 WildCard 模式时）：客户端没有「练级」页，满级页签是
-- CATEGORIES[10] = "BuildDraftEndGamePvE"（buildcreator.lua:43-44），把第 2 条改成 category = 10。
