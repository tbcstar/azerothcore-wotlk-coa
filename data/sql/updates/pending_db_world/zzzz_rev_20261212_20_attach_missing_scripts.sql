-- 修复启动日志 "Script named 'xxx' is not assigned in the database." 数据债 (creature 类型).
-- 来源: C:\Users\yuan\Downloads\Errors.log 启动段 (2026-12-12 18:47), 20,373 行, 共 79 个未挂载脚本名.
-- 告警点: src/server/game/Scripting/ScriptMgr.cpp:1028 (AddALScripts, sObjectMgr->GetScriptId 返回 0).
-- 类型判定: 每条都已在仓库定位到 RegisterCreatureAI / RegisterCreatureAIWithFactory 调用, 且仓库基线
--   data/sql/base/db_world/creature_template.sql 中该 entry 的 ScriptName 恰好等于脚本类名;
--   因此 entry 与类型来自仓库数据, 不是推测.
-- 守卫: 仅当 entry 存在、name 与基线一致且 ScriptName 为空时写入, 不覆盖任何已有指派.
--   若某条 0 rows affected, 说明线上该行与基线不符(entry 不存在/已改名/ScriptName 非空):
--   先看文末校验 SELECT 的输出人工确认, 不要放宽条件重跑.
-- 范围: 仅 creature 类型 54 条. 另有 1 条 creature、2 条 item 无法从仓库定位 entry, 22 条 spell 类型
--   不使用 creature_template.ScriptName, 均未写入本文件, 见文末 TODO 段.
-- 回滚: UPDATE `creature_template` SET `ScriptName` = '' WHERE `entry` IN (12435, 13020, 12017, 11983, 14601, 11981, 14020, 10162, 11583, 12118, 11982, 12259, 12057, 12056, 12264, 11988, 12098, 14517, 14507, 14510, 11382, 14509, 11380, 14515, 14987, 14986, 15112, 14834, 15082, 10184, 15340, 15370, 15514, 15348, 15339, 15341, 15589, 15727, 15726, 15334, 15725, 15728, 15509, 15516, 15263, 15275, 15276, 15984, 15517, 6109, 14887, 14889, 14888, 14890)
--   AND `ScriptName` IN ('boss_arlokk', 'boss_azuregos', 'boss_baron_geddon', 'boss_broodlord', 'boss_buru', 'boss_chromaggus', 'boss_cthun', 'boss_ebonroc', 'boss_emeriss', 'boss_eye_of_cthun', 'boss_firemaw', 'boss_flamegor', 'boss_garr', 'boss_gehennas', 'boss_golemagg', 'boss_grilek', 'boss_hakkar', 'boss_huhuran', 'boss_jeklik', 'boss_jindo', 'boss_kurinnaxx', 'boss_lethon', 'boss_lucifron', 'boss_magmadar', 'boss_mandokir', 'boss_marli', 'boss_moam', 'boss_nefarian', 'boss_onyxia', 'boss_ossirian', 'boss_ouro', 'boss_rajaxx', 'boss_razorgore', 'boss_sartura', 'boss_shazzrah', 'boss_skeram', 'boss_sulfuron', 'boss_taerar', 'boss_thekal', 'boss_vaelastrasz', 'boss_veklor', 'boss_veknilash', 'boss_venoxis', 'boss_victor_nefarius', 'boss_ysondre', 'npc_brain_wash_totem', 'npc_buru_egg', 'npc_claw_tentacle', 'npc_eye_tentacle', 'npc_giant_claw_tentacle', 'npc_giant_eye_tentacle', 'npc_healing_ward', 'npc_sartura_royal_guard', 'npc_shade_of_jindo'); 只回滚本文件挂上的行.

START TRANSACTION;

-- ============================================================
-- BlackwingLair (src/server/scripts/EasternKingdoms/BlackrockMountain/BlackwingLair)
-- ============================================================
-- boss_broodlord | RegisterCreatureAIWithFactory | boss_broodlord_lashlayer.cpp:235 | Errors.log:19369 | entry 12017 '勒什雷尔' | 基线 ScriptName='boss_broodlord'
UPDATE `creature_template`
SET `ScriptName` = 'boss_broodlord'
WHERE `entry` = 12017
  AND `name` = '勒什雷尔'
  AND `ScriptName` = '';
-- boss_chromaggus | RegisterCreatureAIWithFactory | boss_chromaggus.cpp:324 | Errors.log:19373 | entry 14020 '克洛玛古斯' | 基线 ScriptName='boss_chromaggus'
UPDATE `creature_template`
SET `ScriptName` = 'boss_chromaggus'
WHERE `entry` = 14020
  AND `name` = '克洛玛古斯'
  AND `ScriptName` = '';
-- boss_ebonroc | RegisterCreatureAIWithFactory | boss_ebonroc.cpp:100 | Errors.log:19371 | entry 14601 '埃博诺克' | 基线 ScriptName='boss_ebonroc'
UPDATE `creature_template`
SET `ScriptName` = 'boss_ebonroc'
WHERE `entry` = 14601
  AND `name` = '埃博诺克'
  AND `ScriptName` = '';
-- boss_firemaw | RegisterCreatureAIWithFactory | boss_firemaw.cpp:89 | Errors.log:19370 | entry 11983 '费尔默' | 基线 ScriptName='boss_firemaw'
UPDATE `creature_template`
SET `ScriptName` = 'boss_firemaw'
WHERE `entry` = 11983
  AND `name` = '费尔默'
  AND `ScriptName` = '';
-- boss_flamegor | RegisterCreatureAIWithFactory | boss_flamegor.cpp:95 | Errors.log:19372 | entry 11981 '弗莱格尔' | 基线 ScriptName='boss_flamegor'
UPDATE `creature_template`
SET `ScriptName` = 'boss_flamegor'
WHERE `entry` = 11981
  AND `name` = '弗莱格尔'
  AND `ScriptName` = '';
-- boss_nefarian | RegisterCreatureAI | boss_nefarian.cpp:1190 | Errors.log:19375 | entry 11583 '奈法利安' | 基线 ScriptName='boss_nefarian'
UPDATE `creature_template`
SET `ScriptName` = 'boss_nefarian'
WHERE `entry` = 11583
  AND `name` = '奈法利安'
  AND `ScriptName` = '';
-- boss_razorgore | RegisterCreatureAIWithFactory | boss_razorgore.cpp:295 | Errors.log:19367 | entry 12435 '狂野的拉佐格尔' | 基线 ScriptName='boss_razorgore'
UPDATE `creature_template`
SET `ScriptName` = 'boss_razorgore'
WHERE `entry` = 12435
  AND `name` = '狂野的拉佐格尔'
  AND `ScriptName` = '';
-- boss_vaelastrasz | RegisterCreatureAIWithFactory | boss_vaelastrasz.cpp:313 | Errors.log:19368 | entry 13020 '堕落的瓦拉斯塔兹' | 基线 ScriptName='boss_vaelastrasz'
UPDATE `creature_template`
SET `ScriptName` = 'boss_vaelastrasz'
WHERE `entry` = 13020
  AND `name` = '堕落的瓦拉斯塔兹'
  AND `ScriptName` = '';
-- boss_victor_nefarius | RegisterCreatureAIWithFactory | boss_nefarian.cpp:1189 | Errors.log:19374 | entry 10162 '维克多·奈法里奥斯' | 基线 ScriptName='boss_victor_nefarius'
UPDATE `creature_template`
SET `ScriptName` = 'boss_victor_nefarius'
WHERE `entry` = 10162
  AND `name` = '维克多·奈法里奥斯'
  AND `ScriptName` = '';

-- ============================================================
-- Kalimdor (src/server/scripts/Kalimdor)
-- ============================================================
-- boss_azuregos | None | boss_azuregos.cpp:223 | Errors.log:19416 | entry 6109 '艾索雷葛斯' | 基线 ScriptName='boss_azuregos'
UPDATE `creature_template`
SET `ScriptName` = 'boss_azuregos'
WHERE `entry` = 6109
  AND `name` = '艾索雷葛斯'
  AND `ScriptName` = '';

-- ============================================================
-- MoltenCore (src/server/scripts/EasternKingdoms/BlackrockMountain/MoltenCore)
-- ============================================================
-- boss_baron_geddon | RegisterCreatureAIWithFactory | boss_baron_geddon.cpp:207 | Errors.log:19380 | entry 12056 '迦顿男爵' | 基线 ScriptName='boss_baron_geddon'
UPDATE `creature_template`
SET `ScriptName` = 'boss_baron_geddon'
WHERE `entry` = 12056
  AND `name` = '迦顿男爵'
  AND `ScriptName` = '';
-- boss_garr | RegisterCreatureAIWithFactory | boss_garr.cpp:261 | Errors.log:19379 | entry 12057 '加尔' | 基线 ScriptName='boss_garr'
UPDATE `creature_template`
SET `ScriptName` = 'boss_garr'
WHERE `entry` = 12057
  AND `name` = '加尔'
  AND `ScriptName` = '';
-- boss_gehennas | RegisterCreatureAIWithFactory | boss_gehennas.cpp:163 | Errors.log:19378 | entry 12259 '基赫纳斯' | 基线 ScriptName='boss_gehennas'
UPDATE `creature_template`
SET `ScriptName` = 'boss_gehennas'
WHERE `entry` = 12259
  AND `name` = '基赫纳斯'
  AND `ScriptName` = '';
-- boss_golemagg | RegisterCreatureAIWithFactory | boss_golemagg.cpp:215 | Errors.log:19382 | entry 11988 '焚化者古雷曼格' | 基线 ScriptName='boss_golemagg'
UPDATE `creature_template`
SET `ScriptName` = 'boss_golemagg'
WHERE `entry` = 11988
  AND `name` = '焚化者古雷曼格'
  AND `ScriptName` = '';
-- boss_lucifron | RegisterCreatureAIWithFactory | boss_lucifron.cpp:76 | Errors.log:19376 | entry 12118 '鲁西弗隆' | 基线 ScriptName='boss_lucifron'
UPDATE `creature_template`
SET `ScriptName` = 'boss_lucifron'
WHERE `entry` = 12118
  AND `name` = '鲁西弗隆'
  AND `ScriptName` = '';
-- boss_magmadar | RegisterCreatureAIWithFactory | boss_magmadar.cpp:150 | Errors.log:19377 | entry 11982 '玛格曼达' | 基线 ScriptName='boss_magmadar'
UPDATE `creature_template`
SET `ScriptName` = 'boss_magmadar'
WHERE `entry` = 11982
  AND `name` = '玛格曼达'
  AND `ScriptName` = '';
-- boss_shazzrah | RegisterCreatureAIWithFactory | boss_shazzrah.cpp:164 | Errors.log:19381 | entry 12264 '沙斯拉尔' | 基线 ScriptName='boss_shazzrah'
UPDATE `creature_template`
SET `ScriptName` = 'boss_shazzrah'
WHERE `entry` = 12264
  AND `name` = '沙斯拉尔'
  AND `ScriptName` = '';
-- boss_sulfuron | RegisterCreatureAIWithFactory | boss_sulfuron_harbinger.cpp:182 | Errors.log:19383 | entry 12098 '萨弗隆先驱者' | 基线 ScriptName='boss_sulfuron'
UPDATE `creature_template`
SET `ScriptName` = 'boss_sulfuron'
WHERE `entry` = 12098
  AND `name` = '萨弗隆先驱者'
  AND `ScriptName` = '';

-- ============================================================
-- OnyxiasLair (src/server/scripts/Kalimdor/OnyxiasLair)
-- ============================================================
-- boss_onyxia | RegisterCreatureAIWithFactory | boss_onyxia.cpp:638 | Errors.log:19396 | entry 10184 '奥妮克希亚' | 基线 ScriptName='boss_onyxia'
UPDATE `creature_template`
SET `ScriptName` = 'boss_onyxia'
WHERE `entry` = 10184
  AND `name` = '奥妮克希亚'
  AND `ScriptName` = '';

-- ============================================================
-- RuinsOfAhnQiraj (src/server/scripts/Kalimdor/RuinsOfAhnQiraj)
-- ============================================================
-- boss_buru | RegisterCreatureAIWithFactory | boss_buru.cpp:269 | Errors.log:19398 | entry 15370 '吞咽者布鲁' | 基线 ScriptName='boss_buru'
UPDATE `creature_template`
SET `ScriptName` = 'boss_buru'
WHERE `entry` = 15370
  AND `name` = '吞咽者布鲁'
  AND `ScriptName` = '';
-- boss_kurinnaxx | RegisterCreatureAIWithFactory | boss_kurinnaxx.cpp:129 | Errors.log:19400 | entry 15348 '库林纳克斯' | 基线 ScriptName='boss_kurinnaxx'
UPDATE `creature_template`
SET `ScriptName` = 'boss_kurinnaxx'
WHERE `entry` = 15348
  AND `name` = '库林纳克斯'
  AND `ScriptName` = '';
-- boss_moam | RegisterCreatureAIWithFactory | boss_moam.cpp:203 | Errors.log:19397 | entry 15340 '莫阿姆' | 基线 ScriptName='boss_moam'
UPDATE `creature_template`
SET `ScriptName` = 'boss_moam'
WHERE `entry` = 15340
  AND `name` = '莫阿姆'
  AND `ScriptName` = '';
-- boss_ossirian | RegisterCreatureAIWithFactory | boss_ossirian.cpp:495 | Errors.log:19401 | entry 15339 '无疤者奥斯里安' | 基线 ScriptName='boss_ossirian'
UPDATE `creature_template`
SET `ScriptName` = 'boss_ossirian'
WHERE `entry` = 15339
  AND `name` = '无疤者奥斯里安'
  AND `ScriptName` = '';
-- boss_rajaxx | RegisterCreatureAIWithFactory | boss_rajaxx.cpp:382 | Errors.log:19402 | entry 15341 '拉贾克斯将军' | 基线 ScriptName='boss_rajaxx'
UPDATE `creature_template`
SET `ScriptName` = 'boss_rajaxx'
WHERE `entry` = 15341
  AND `name` = '拉贾克斯将军'
  AND `ScriptName` = '';
-- npc_buru_egg | RegisterCreatureAIWithFactory | boss_buru.cpp:270 | Errors.log:19399 | entry 15514 '布鲁的卵' | 基线 ScriptName='npc_buru_egg'
UPDATE `creature_template`
SET `ScriptName` = 'npc_buru_egg'
WHERE `entry` = 15514
  AND `name` = '布鲁的卵'
  AND `ScriptName` = '';

-- ============================================================
-- TempleOfAhnQiraj (src/server/scripts/Kalimdor/TempleOfAhnQiraj)
-- ============================================================
-- boss_cthun | RegisterCreatureAIWithFactory | boss_cthun.cpp:929 | Errors.log:19404 | entry 15727 '克苏恩' | 基线 ScriptName='boss_cthun'
UPDATE `creature_template`
SET `ScriptName` = 'boss_cthun'
WHERE `entry` = 15727
  AND `name` = '克苏恩'
  AND `ScriptName` = '';
-- boss_eye_of_cthun | RegisterCreatureAIWithFactory | boss_cthun.cpp:928 | Errors.log:19403 | entry 15589 '克苏恩之眼' | 基线 ScriptName='boss_eye_of_cthun'
UPDATE `creature_template`
SET `ScriptName` = 'boss_eye_of_cthun'
WHERE `entry` = 15589
  AND `name` = '克苏恩之眼'
  AND `ScriptName` = '';
-- boss_huhuran | RegisterCreatureAIWithFactory | boss_huhuran.cpp:184 | Errors.log:19409 | entry 15509 '哈霍兰公主' | 基线 ScriptName='boss_huhuran'
UPDATE `creature_template`
SET `ScriptName` = 'boss_huhuran'
WHERE `entry` = 15509
  AND `name` = '哈霍兰公主'
  AND `ScriptName` = '';
-- boss_ouro | RegisterCreatureAIWithFactory | boss_ouro.cpp:392 | Errors.log:19415 | entry 15517 '奥罗' | 基线 ScriptName='boss_ouro'
UPDATE `creature_template`
SET `ScriptName` = 'boss_ouro'
WHERE `entry` = 15517
  AND `name` = '奥罗'
  AND `ScriptName` = '';
-- boss_sartura | RegisterCreatureAIWithFactory | boss_sartura.cpp:238 | Errors.log:19410 | entry 15516 '沙尔图拉' | 基线 ScriptName='boss_sartura'
UPDATE `creature_template`
SET `ScriptName` = 'boss_sartura'
WHERE `entry` = 15516
  AND `name` = '沙尔图拉'
  AND `ScriptName` = '';
-- boss_skeram | RegisterCreatureAIWithFactory | boss_skeram.cpp:264 | Errors.log:19411 | entry 15263 '预言者斯克拉姆' | 基线 ScriptName='boss_skeram'
UPDATE `creature_template`
SET `ScriptName` = 'boss_skeram'
WHERE `entry` = 15263
  AND `name` = '预言者斯克拉姆'
  AND `ScriptName` = '';
-- boss_veklor | RegisterCreatureAIWithFactory | boss_twinemperors.cpp:486 | Errors.log:19413 | entry 15276 '维克洛尔大帝' | 基线 ScriptName='boss_veklor'
UPDATE `creature_template`
SET `ScriptName` = 'boss_veklor'
WHERE `entry` = 15276
  AND `name` = '维克洛尔大帝'
  AND `ScriptName` = '';
-- boss_veknilash | RegisterCreatureAIWithFactory | boss_twinemperors.cpp:485 | Errors.log:19412 | entry 15275 '维克尼拉斯大帝' | 基线 ScriptName='boss_veknilash'
UPDATE `creature_template`
SET `ScriptName` = 'boss_veknilash'
WHERE `entry` = 15275
  AND `name` = '维克尼拉斯大帝'
  AND `ScriptName` = '';
-- npc_claw_tentacle | RegisterCreatureAIWithFactory | boss_cthun.cpp:931 | Errors.log:19407 | entry 15725 '利爪触须' | 基线 ScriptName='npc_claw_tentacle'
UPDATE `creature_template`
SET `ScriptName` = 'npc_claw_tentacle'
WHERE `entry` = 15725
  AND `name` = '利爪触须'
  AND `ScriptName` = '';
-- npc_eye_tentacle | RegisterCreatureAIWithFactory | boss_cthun.cpp:930 | Errors.log:19405 | entry 15726 '眼球触须' | 基线 ScriptName='npc_eye_tentacle'
UPDATE `creature_template`
SET `ScriptName` = 'npc_eye_tentacle'
WHERE `entry` = 15726
  AND `name` = '眼球触须'
  AND `ScriptName` = '';
-- npc_giant_claw_tentacle | RegisterCreatureAIWithFactory | boss_cthun.cpp:932 | Errors.log:19408 | entry 15728 '巨钩触须' | 基线 ScriptName='npc_giant_claw_tentacle'
UPDATE `creature_template`
SET `ScriptName` = 'npc_giant_claw_tentacle'
WHERE `entry` = 15728
  AND `name` = '巨钩触须'
  AND `ScriptName` = '';
-- npc_giant_eye_tentacle | RegisterCreatureAIWithFactory | boss_cthun.cpp:933 | Errors.log:19406 | entry 15334 '巨眼触须' | 基线 ScriptName='npc_giant_eye_tentacle'
UPDATE `creature_template`
SET `ScriptName` = 'npc_giant_eye_tentacle'
WHERE `entry` = 15334
  AND `name` = '巨眼触须'
  AND `ScriptName` = '';
-- npc_sartura_royal_guard | RegisterCreatureAIWithFactory | boss_sartura.cpp:239 | Errors.log:19414 | entry 15984 '沙尔图拉的皇家卫兵' | 基线 ScriptName='npc_sartura_royal_guard'
UPDATE `creature_template`
SET `ScriptName` = 'npc_sartura_royal_guard'
WHERE `entry` = 15984
  AND `name` = '沙尔图拉的皇家卫兵'
  AND `ScriptName` = '';

-- ============================================================
-- World (src/server/scripts/World)
-- ============================================================
-- boss_emeriss | None | boss_emerald_dragons.cpp:853 | Errors.log:19418 | entry 14889 '艾莫莉丝' | 基线 ScriptName='boss_emeriss'
UPDATE `creature_template`
SET `ScriptName` = 'boss_emeriss'
WHERE `entry` = 14889
  AND `name` = '艾莫莉丝'
  AND `ScriptName` = '';
-- boss_lethon | None | boss_emerald_dragons.cpp:854 | Errors.log:19419 | entry 14888 '莱索恩' | 基线 ScriptName='boss_lethon'
UPDATE `creature_template`
SET `ScriptName` = 'boss_lethon'
WHERE `entry` = 14888
  AND `name` = '莱索恩'
  AND `ScriptName` = '';
-- boss_taerar | None | boss_emerald_dragons.cpp:852 | Errors.log:19420 | entry 14890 '泰拉尔' | 基线 ScriptName='boss_taerar'
UPDATE `creature_template`
SET `ScriptName` = 'boss_taerar'
WHERE `entry` = 14890
  AND `name` = '泰拉尔'
  AND `ScriptName` = '';
-- boss_ysondre | None | boss_emerald_dragons.cpp:851 | Errors.log:19417 | entry 14887 '伊森德雷' | 基线 ScriptName='boss_ysondre'
UPDATE `creature_template`
SET `ScriptName` = 'boss_ysondre'
WHERE `entry` = 14887
  AND `name` = '伊森德雷'
  AND `ScriptName` = '';

-- ============================================================
-- ZulGurub (src/server/scripts/EasternKingdoms/ZulGurub)
-- ============================================================
-- boss_arlokk | None | boss_arlokk.cpp:456 | Errors.log:19390 | entry 14515 '高阶祭司娅尔罗' | 基线 ScriptName='boss_arlokk'
UPDATE `creature_template`
SET `ScriptName` = 'boss_arlokk'
WHERE `entry` = 14515
  AND `name` = '高阶祭司娅尔罗'
  AND `ScriptName` = '';
-- boss_grilek | None | boss_grilek.cpp:138 | Errors.log:19395 | entry 15082 '格里雷克' | 基线 ScriptName='boss_grilek'
UPDATE `creature_template`
SET `ScriptName` = 'boss_grilek'
WHERE `entry` = 15082
  AND `name` = '格里雷克'
  AND `ScriptName` = '';
-- boss_hakkar | None | boss_hakkar.cpp:414 | Errors.log:19394 | entry 14834 '哈卡' | 基线 ScriptName='boss_hakkar'
UPDATE `creature_template`
SET `ScriptName` = 'boss_hakkar'
WHERE `entry` = 14834
  AND `name` = '哈卡'
  AND `ScriptName` = '';
-- boss_jeklik | RegisterCreatureAI | boss_jeklik.cpp:434 | Errors.log:19384 | entry 14517 '高阶祭司耶克里克' | 基线 ScriptName='boss_jeklik'
UPDATE `creature_template`
SET `ScriptName` = 'boss_jeklik'
WHERE `entry` = 14517
  AND `name` = '高阶祭司耶克里克'
  AND `ScriptName` = '';
-- boss_jindo | RegisterCreatureAIWithFactory | boss_jindo.cpp:300 | Errors.log:19389 | entry 11380 '妖术师金度' | 基线 ScriptName='boss_jindo'
UPDATE `creature_template`
SET `ScriptName` = 'boss_jindo'
WHERE `entry` = 11380
  AND `name` = '妖术师金度'
  AND `ScriptName` = '';
-- boss_mandokir | None | boss_mandokir.cpp:796 | Errors.log:19387 | entry 11382 '血领主曼多基尔' | 基线 ScriptName='boss_mandokir'
UPDATE `creature_template`
SET `ScriptName` = 'boss_mandokir'
WHERE `entry` = 11382
  AND `name` = '血领主曼多基尔'
  AND `ScriptName` = '';
-- boss_marli | RegisterCreatureAI | boss_marli.cpp:353 | Errors.log:19386 | entry 14510 '高阶祭司玛尔里' | 基线 ScriptName='boss_marli'
UPDATE `creature_template`
SET `ScriptName` = 'boss_marli'
WHERE `entry` = 14510
  AND `name` = '高阶祭司玛尔里'
  AND `ScriptName` = '';
-- boss_thekal | RegisterCreatureAI | boss_thekal.cpp:541 | Errors.log:19388 | entry 14509 '高阶祭司塞卡尔' | 基线 ScriptName='boss_thekal'
UPDATE `creature_template`
SET `ScriptName` = 'boss_thekal'
WHERE `entry` = 14509
  AND `name` = '高阶祭司塞卡尔'
  AND `ScriptName` = '';
-- boss_venoxis | RegisterCreatureAI | boss_venoxis.cpp:168 | Errors.log:19385 | entry 14507 '高阶祭司温诺希斯' | 基线 ScriptName='boss_venoxis'
UPDATE `creature_template`
SET `ScriptName` = 'boss_venoxis'
WHERE `entry` = 14507
  AND `name` = '高阶祭司温诺希斯'
  AND `ScriptName` = '';
-- npc_brain_wash_totem | RegisterCreatureAIWithFactory | boss_jindo.cpp:303 | Errors.log:19393 | entry 15112 '洗脑图腾' | 基线 ScriptName='npc_brain_wash_totem'
UPDATE `creature_template`
SET `ScriptName` = 'npc_brain_wash_totem'
WHERE `entry` = 15112
  AND `name` = '洗脑图腾'
  AND `ScriptName` = '';
-- npc_healing_ward | RegisterCreatureAIWithFactory | boss_jindo.cpp:301 | Errors.log:19391 | entry 14987 '强力治疗结界' | 基线 ScriptName='npc_healing_ward'
UPDATE `creature_template`
SET `ScriptName` = 'npc_healing_ward'
WHERE `entry` = 14987
  AND `name` = '强力治疗结界'
  AND `ScriptName` = '';
-- npc_shade_of_jindo | RegisterCreatureAIWithFactory | boss_jindo.cpp:302 | Errors.log:19392 | entry 14986 '金度之影' | 基线 ScriptName='npc_shade_of_jindo'
UPDATE `creature_template`
SET `ScriptName` = 'npc_shade_of_jindo'
WHERE `entry` = 14986
  AND `name` = '金度之影'
  AND `ScriptName` = '';

COMMIT;

-- 只读校验: 54 条都应显示对应脚本名; 仍为空的行就是需要人工核验的行.
SELECT `entry`, `name`, `AIName`, `ScriptName`
FROM `creature_template`
WHERE `entry` IN (12435, 13020, 12017, 11983, 14601, 11981, 14020, 10162, 11583, 12118, 11982, 12259, 12057, 12056, 12264, 11988, 12098, 14517, 14507, 14510, 11382, 14509, 11380, 14515, 14987, 14986, 15112, 14834, 15082, 10184, 15340, 15370, 15514, 15348, 15339, 15341, 15589, 15727, 15726, 15334, 15725, 15728, 15509, 15516, 15263, 15275, 15276, 15984, 15517, 6109, 14887, 14889, 14888, 14890)
ORDER BY `entry`;

-- ============================================================
-- TODO: 本文件未覆盖的 25 个脚本名 (需另行处理)
-- ============================================================
-- creature 1 条, 仓库基线 creature_template 中无对应 entry:
--   npc_ascension_training_book (RegisterCreatureAI, src/server/coa/AscensionCompat.cpp:12456, new at :13113)
--   -> 先按线上 creature 数据确认应挂到哪个 entry, 再补 creature_template.ScriptName.
-- item 2 条, 挂载表为 item_template.ScriptName (不属于本次 creature/gameobject/instance 三类):
--   item_coa_class_bundle (ItemScript, src/server/coa/AscensionClassBundleStore.cpp:190)
--   item_ascension_manastorm_cache (ItemScript, src/server/coa/AscensionManastorm.cpp:1998)
--   -> item entry 未定位, 且 item 模板挂载需单独评审.
-- spell 22 条, 挂载表为 spell_script_names(spell_id, ScriptName), 不是 creature_template:
--   仓库基线能对上 spell_id 的 5 条:
--     spell_blazing_hippogryph -> spell_id 74856
--     spell_gen_proc_above_75 -> spell_id 64441, 64579
--     spell_kaelthas_burn -> spell_id 36720
--     spell_pal_beacon_of_light -> spell_id 53563
--     spell_x53_touring_rocket -> spell_id 75973
--   仓库基线里没有 spell_id 的 17 条 (需从 DBC/法术数据确认 spell_id):
--     AscensionTaming::spell_ascension_pet_lowest_health_allies, spell_coa_bouncing_saw_blade, spell_dru_eclipse,
--     spell_dummyfix_druid_nourish, spell_dummysystem_healing_divine_favor_spent, spell_mage_empowered_fire,
--     spell_mage_magic_absorption, spell_pal_swift_retribution, spell_race_chosen_identity,
--     spell_race_pounce, spell_race_scaled_bleed, spell_race_tidal_mend,
--     spell_race_visage, spell_race_visage_form, spell_race_wing_buffet,
--     spell_rog_cut_to_the_chase, spell_rog_quick_recovery
