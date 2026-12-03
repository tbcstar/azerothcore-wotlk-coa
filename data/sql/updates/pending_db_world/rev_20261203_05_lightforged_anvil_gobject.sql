-- Forge of Light 召唤的铁砧：用独立 entry（9100105 光铸熔炉）而不是共享的原版铁砧 1744。
-- 模型沿用原版熔炉 Doodad_Tradeskill_Forge_01（displayId 233，与 189626 相同）。
-- 幂等：先删 template/addon 再插入。
DELETE FROM `gameobject_template_addon` WHERE `entry` = 9100105;
DELETE FROM `gameobject_template` WHERE `entry` = 9100105;
INSERT INTO `gameobject_template` (entry,type,displayId,name,IconName,castBarCaption,unk1,size,Data0,Data1,Data2,Data3,Data4,Data5,Data6,Data7,Data8,Data9,Data10,Data11,Data12,Data13,Data14,Data15,Data16,Data17,Data18,Data19,Data20,Data21,Data22,Data23,AIName,ScriptName,VerifiedBuild) VALUES
(9100105,8,233,'光铸熔炉','','','',1.0,1,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'','',NULL);
INSERT INTO `gameobject_template_addon` (entry,faction,flags,mingold,maxgold,artkit0,artkit1,artkit2,artkit3) VALUES
(9100105,0,0,0,0,0,0,0,0);
