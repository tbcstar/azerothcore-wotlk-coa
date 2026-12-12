-- ============================================================================
-- B3 任务目标描述：base quest_template.LogDescription + locale quest_template_locale.Objectives(zhCN) 同源双写
-- 批号：B3 / 2026-12-12；来源：ItemTranslator QuestData_CN.lua 每条第 3 段（14,730 条）
-- 守卫：base 用【当前 DB 原文】；locale 写入 SELECT 以 base 旧值为条件；重复执行第二次 0 行
-- 数量：1661 条；locale 已有 zhCN 行 756 条，无行 905 条
-- 断行：文本内一律用 $B（与库内规则一致），文件中禁止字面换行
-- 未动：QuestCompletionLog / ObjectiveText1-4（词库无对应语义，本批不写）
-- 跳过：5101,18055,1903512,1903520,1903569（库值含裸 CR/LF，无法用行内字面量守卫）
-- 回滚：docs/coa/zhcn-cleanup/B3-rollback.sql.txt
-- ============================================================================

-- 先写 locale（守卫用 base 当前旧值），再改 base；重复执行第二次 0 行
START TRANSACTION;

DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1,'zhCN','与坎瑞萨德交谈，回复你的天赋、武器、与坐骑。' FROM `quest_template` WHERE `ID` = 1 AND `LogDescription` IN ('与坎瑞萨德交谈，恢复你的天赋、武器、与坐骑。','与坎瑞萨德交谈，回复你的天赋、武器、与坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12,'zhCN','哨兵岭的格里安·斯托曼要求你杀死15名迪菲亚捕兽者和15名迪菲亚走私者，然后回去向他报告。' FROM `quest_template` WHERE `ID` = 12 AND `LogDescription` IN ('哨兵岭的格里安·斯托曼要求你消灭15名迪菲亚捕兽者和15名迪菲亚走私者，然后回去向他报告。','哨兵岭的格里安·斯托曼要求你杀死15名迪菲亚捕兽者和15名迪菲亚走私者，然后回去向他报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13,'zhCN','哨兵岭的格里安·斯托曼要求你杀死15名迪菲亚抢劫者和15名迪菲亚强夺者，然后回去向他报告。' FROM `quest_template` WHERE `ID` = 13 AND `LogDescription` IN ('哨兵岭的格里安·斯托曼要求你消灭15名迪菲亚抢劫者和15名迪菲亚强夺者，然后回去向他报告。','哨兵岭的格里安·斯托曼要求你杀死15名迪菲亚抢劫者和15名迪菲亚强夺者，然后回去向他报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14,'zhCN','哨兵岭的格里安·斯托曼要求你杀死15个迪菲亚路霸、5个迪菲亚巡路者和5个迪菲亚拳匪，然后回去向他报告。' FROM `quest_template` WHERE `ID` = 14 AND `LogDescription` IN ('哨兵岭的格里安·斯托曼要求你消灭15个迪菲亚路霸、5个迪菲亚巡路者和5个迪菲亚拳匪，然后回去向他报告。','哨兵岭的格里安·斯托曼要求你杀死15个迪菲亚路霸、5个迪菲亚巡路者和5个迪菲亚拳匪，然后回去向他报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 24,'zhCN','将萨杜布拉的头颅交给灰谷碎木哨岗的塞娜尼·雷心。' FROM `quest_template` WHERE `ID` = 24 AND `LogDescription` IN ('将萨杜布拉的头颅交给灰谷碎木哨岗的的塞娜尼·雷心。','将萨杜布拉的头颅交给灰谷碎木哨岗的塞娜尼·雷心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 33,'zhCN','给北郡修道院外的伊根·派特斯金纳带回8块硬狼肉。' FROM `quest_template` WHERE `ID` = 33 AND `LogDescription` IN ('将8块硬狼肉带给北郡修道院外的伊根·皮剥者。','给北郡修道院外的伊根·派特斯金纳带回8块硬狼肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 124,'zhCN','杀掉10只赤脊山蛮兵和8只赤脊山秘法师，然后向弗纳·奥斯古覆命。' FROM `quest_template` WHERE `ID` = 124 AND `LogDescription` IN ('杀掉10只赤脊山蛮兵和8只赤脊山秘法师，然后向弗纳·奥斯古复命。','杀掉10只赤脊山蛮兵和8只赤脊山秘法师，然后向弗纳·奥斯古覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 128,'zhCN','杀死15名黑石勇士，并向湖畔镇的卫兵豪维覆命。' FROM `quest_template` WHERE `ID` = 128 AND `LogDescription` IN ('杀死15名黑石勇士，并向湖畔镇的卫兵豪维复命。','杀死15名黑石勇士，并向湖畔镇的卫兵豪维覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 169,'zhCN','杀死加塞尔佐格并把他的头颅割下，向湖畔镇的所罗门镇长覆命。' FROM `quest_template` WHERE `ID` = 169 AND `LogDescription` IN ('杀死加塞尔佐格并把他的头颅割下，向湖畔镇的所罗门镇长复命。','杀死加塞尔佐格并把他的头颅割下，向湖畔镇的所罗门镇长覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 170,'zhCN','巴尔林·霜锤让你去杀死6个石颚穴居人和6个壮实的石颚怪。' FROM `quest_template` WHERE `ID` = 170 AND `LogDescription` IN ('巴尔林·霜锤让你去杀死6个石腭穴居人和6个壮实的石腭穴居人。','巴尔林·霜锤让你去杀死6个石颚穴居人和6个壮实的石颚怪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 180,'zhCN','杀死范高雷并将他的手掌割下，向湖畔镇的所罗门镇长覆命。' FROM `quest_template` WHERE `ID` = 180 AND `LogDescription` IN ('杀死范高雷并将他的手掌割下，向湖畔镇的所罗门镇长复命。','杀死范高雷并将他的手掌割下，向湖畔镇的所罗门镇长覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 194,'zhCN','赫米特·奈辛瓦里二世要求你杀死10只荆棘谷迅猛龙。' FROM `quest_template` WHERE `ID` = 194 AND `LogDescription` IN ('赫米特·奈辛瓦里要求你杀死10只荆棘谷迅猛龙。','赫米特·奈辛瓦里二世要求你杀死10只荆棘谷迅猛龙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 195,'zhCN','赫米特·奈辛瓦里二世要求你杀死10只鞭尾迅猛龙。' FROM `quest_template` WHERE `ID` = 195 AND `LogDescription` IN ('赫米特·奈辛瓦里要求你杀死10只鞭尾迅猛龙。','赫米特·奈辛瓦里二世要求你杀死10只鞭尾迅猛龙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 196,'zhCN','赫米特·奈辛瓦里二世要求你杀死10只丛林捕猎者。' FROM `quest_template` WHERE `ID` = 196 AND `LogDescription` IN ('赫米特·奈辛瓦里要求你杀死10只丛林捕猎者。','赫米特·奈辛瓦里二世要求你杀死10只丛林捕猎者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 197,'zhCN','赫米特·奈辛瓦里二世要求你杀死荆棘谷中最危险最狡猾的迅猛龙泰希斯。' FROM `quest_template` WHERE `ID` = 197 AND `LogDescription` IN ('赫米特·奈辛瓦里要求你杀死荆棘谷中最危险最狡猾的迅猛龙泰希斯。','赫米特·奈辛瓦里二世要求你杀死荆棘谷中最危险最狡猾的迅猛龙泰希斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 203,'zhCN','杀死15名库尔森丛林战士，然后向反抗军营地的尤瓦中士覆命。' FROM `quest_template` WHERE `ID` = 203 AND `LogDescription` IN ('杀死15名库尔森丛林战士，然后向反抗军营地的尤瓦中士复命。','杀死15名库尔森丛林战士，然后向反抗军营地的尤瓦中士覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 208,'zhCN','赫米特·奈辛瓦里二世要求你将虎王邦加拉什的头带回来给他。' FROM `quest_template` WHERE `ID` = 208 AND `LogDescription` IN ('赫米特·奈辛瓦里要求你将虎王邦加拉什的头带回来给他。','赫米特·奈辛瓦里二世要求你将虎王邦加拉什的头带回来给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 216,'zhCN','杀死8个蓟皮复仇者和8个蓟皮萨满祭司。他们大部分都位于佐拉姆海岸东部的蓟皮村里。任务完成后回到灰谷佐拉姆加前哨站的卡拉恩·阿玛卡那里覆命。' FROM `quest_template` WHERE `ID` = 216 AND `LogDescription` IN ('杀死8个蓟皮复仇者和8个蓟皮萨满祭司。他们大部分都位于佐拉姆海岸东部的蓟皮村里。任务完成后回到灰谷佐拉姆加前哨站的卡拉恩·阿玛卡那里复命。','杀死8个蓟皮复仇者和8个蓟皮萨满祭司。他们大部分都位于佐拉姆海岸东部的蓟皮村里。任务完成后回到灰谷佐拉姆加前哨站的卡拉恩·阿玛卡那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 233,'zhCN','把这一摞信件送给塔林·锐眼。' FROM `quest_template` WHERE `ID` = 233 AND `LogDescription` IN ('把这一摞信件送给寒脊山谷的塔林·锐眼。','把这一摞信件送给塔林·锐眼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 246,'zhCN','杀死10个混血赤脊山豺狼人和6个赤脊山偷猎者，然后向湖畔镇的菲尔顿副队长覆命。' FROM `quest_template` WHERE `ID` = 246 AND `LogDescription` IN ('杀死10个混血赤脊山豺狼人和6个赤脊山偷猎者，然后向湖畔镇的菲尔顿副队长复命。','杀死10个混血赤脊山豺狼人和6个赤脊山偷猎者，然后向湖畔镇的菲尔顿副队长覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 261,'zhCN','杀掉30个亡灵劫掠者，然后向尼耶尔前哨站的安东修士覆命。' FROM `quest_template` WHERE `ID` = 261 AND `LogDescription` IN ('杀掉30个亡灵劫掠者，然后向尼耶尔前哨站的安东修士复命。','杀掉30个亡灵劫掠者，然后向尼耶尔前哨站的安东修士覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 275,'zhCN','杀死8只沼泽爬行者，然后向湿地的绿色守卫者雷希耶尔覆命。' FROM `quest_template` WHERE `ID` = 275 AND `LogDescription` IN ('杀死8只沼泽爬行者，然后向湿地的绿色守卫者雷希耶尔复命。','杀死8只沼泽爬行者，然后向湿地的绿色守卫者雷希耶尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 276,'zhCN','杀死15名藓皮豺狼人和10名混血藓皮豺狼人，然后向湿地的绿色守卫者雷希耶尔覆命。' FROM `quest_template` WHERE `ID` = 276 AND `LogDescription` IN ('杀死15名藓皮豺狼人和10名混血藓皮豺狼人，然后向湿地的绿色守卫者雷希耶尔复命。','杀死15名藓皮豺狼人和10名混血藓皮豺狼人，然后向湿地的绿色守卫者雷希耶尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 295,'zhCN','奥莫尔·铁衣要求你杀死10只杂斑刺喉龙和10只杂斑锯齿龙，然后回到维尔加挖掘场向他覆命。' FROM `quest_template` WHERE `ID` = 295 AND `LogDescription` IN ('奥莫尔·铁衣要求你杀死10只杂斑刺喉龙和10只杂斑锯齿龙，然后回到维尔加挖掘场向他复命。','奥莫尔·铁衣要求你杀死10只杂斑刺喉龙和10只杂斑锯齿龙，然后回到维尔加挖掘场向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 296,'zhCN','维尔加挖掘场的奥莫尔·铁衣要求你杀死萨尔图斯，并在任务完成之后带着它的一只爪子向他覆命。' FROM `quest_template` WHERE `ID` = 296 AND `LogDescription` IN ('维尔加挖掘场的奥莫尔·铁衣要求你杀死萨尔图斯，并在任务完成之后带着它的一只爪子向他复命。','维尔加挖掘场的奥莫尔·铁衣要求你杀死萨尔图斯，并在任务完成之后带着它的一只爪子向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 306,'zhCN','把麦琳的信件交给塔雷尔·石纹覆命。' FROM `quest_template` WHERE `ID` = 306 AND `LogDescription` IN ('把麦琳的信件交给塔雷尔·石纹复命。','把麦琳的信件交给塔雷尔·石纹覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 307,'zhCN','到银泉矿洞去收集4套矿工装备，然后向巡山人卡尔·雷矛覆命。' FROM `quest_template` WHERE `ID` = 307 AND `LogDescription` IN ('到银泉矿洞去收集4套矿工装备，然后向巡山人卡尔·雷矛复命。','到银泉矿洞去收集4套矿工装备，然后向巡山人卡尔·雷矛覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 325,'zhCN','现在你已经得到了强大的武器，去向暮色森林的斯温覆命吧。' FROM `quest_template` WHERE `ID` = 325 AND `LogDescription` IN ('现在你已经得到了强大的武器，去向暮色森林的斯温复命吧。','现在你已经得到了强大的武器，去向暮色森林的斯温覆命吧。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 432,'zhCN','在古博拉采掘场里替工头乔尼·石眉杀死6个石颚击颅者。' FROM `quest_template` WHERE `ID` = 432 AND `LogDescription` IN ('在古博拉采掘场里替工头乔尼·石眉杀死6个石腭击颅者。','在古博拉采掘场里替工头乔尼·石眉杀死6个石颚击颅者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 433,'zhCN','在古博拉采掘场里替参议员梅尔·圣石杀死10个石颚断骨者。' FROM `quest_template` WHERE `ID` = 433 AND `LogDescription` IN ('在古博拉采掘场里替参议员梅尔·圣石杀死10个石腭断骨者。','在古博拉采掘场里替参议员梅尔·圣石杀死10个石颚断骨者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 448,'zhCN','向瑟伯切尔的高级执行官哈德瑞克覆命。' FROM `quest_template` WHERE `ID` = 448 AND `LogDescription` IN ('向瑟伯切尔的高级执行官哈德瑞克复命。','向瑟伯切尔的高级执行官哈德瑞克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 483,'zhCN','找回四件唤醒圣物，把它们交给多兰纳尔的阿斯瑞达斯·熊皮。' FROM `quest_template` WHERE `ID` = 483 AND `LogDescription` IN ('寻回四件唤醒圣物,把它们带给多兰纳尔的阿斯瑞达斯·熊皮。','找回四件唤醒圣物，把它们交给多兰纳尔的阿斯瑞达斯·熊皮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 558,'zhCN','到塞拉摩去，为你看护的孩子拿到一份珍娜．普劳德摩尔的亲笔签名。' FROM `quest_template` WHERE `ID` = 558 AND `LogDescription` IN ('到塞拉摩去，为你看护的孩子拿到一份珍娜?普劳德摩尔的亲笔签名。','到塞拉摩去，为你看护的孩子拿到一份珍娜．普劳德摩尔的亲笔签名。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 574,'zhCN','杀掉10名库尔森特种兵和6名库尔森精神医师。$B$B然后向反抗军营地的多伦上尉覆命。' FROM `quest_template` WHERE `ID` = 574 AND `LogDescription` IN ('杀掉10名库尔森特种兵和6名库尔森精神医师。$B$B然后向反抗军营地的多伦上尉复命。','杀掉10名库尔森特种兵和6名库尔森精神医师。$B$B然后向反抗军营地的多伦上尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 583,'zhCN','与赫米特·奈辛瓦里二世谈一谈。' FROM `quest_template` WHERE `ID` = 583 AND `LogDescription` IN ('与赫米特·奈辛瓦里谈一谈。','与赫米特·奈辛瓦里二世谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 606,'zhCN','给藏宝海湾的“病鬼”菲利普带回5块薄雾谷猩猩的内脏。' FROM `quest_template` WHERE `ID` = 606 AND `LogDescription` IN ('给藏宝海湾的“病鬼”菲利普带回5块迷雾谷猩猩的内脏。','给藏宝海湾的“病鬼”菲利普带回5块薄雾谷猩猩的内脏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 623,'zhCN','给塞拉摩的海盗格罗伊带去一束海蛇草。' FROM `quest_template` WHERE `ID` = 623 AND `LogDescription` IN ('给塞拉摩的水手格罗伊带去一束海蛇草。','给塞拉摩的海盗格罗伊带去一束海蛇草。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 636,'zhCN','找到密斯赖尔水晶裂片。' FROM `quest_template` WHERE `ID` = 636 AND `LogDescription` IN ('找到密斯莱尔水晶碎块。','找到密斯赖尔水晶裂片。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 648,'zhCN','护送OOX-17/TN到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。' FROM `quest_template` WHERE `ID` = 648 AND `LogDescription` IN ('将OOX-17/TN护送到热砂港，然后向藏宝海湾的奥格索普·奥布诺提斯报告。','护送OOX-17/TN到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 678,'zhCN','杀死10个石拳蛮兵和4个石拳法师，然后向落锤村哨所的杜拉姆法尔覆命。' FROM `quest_template` WHERE `ID` = 678 AND `LogDescription` IN ('杀死10个石拳蛮兵和4个石拳法师，然后向落锤村哨所的杜拉姆法尔复命。','杀死10个石拳蛮兵和4个石拳法师，然后向落锤村哨所的杜拉姆法尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 679,'zhCN','杀死7个石拳萨满祭司和3个石拳领主，然后向落锤村哨所的杜拉姆法尔覆命。' FROM `quest_template` WHERE `ID` = 679 AND `LogDescription` IN ('杀死7个石拳萨满祭司和3个石拳领主，然后向落锤村哨所的杜拉姆法尔复命。','杀死7个石拳萨满祭司和3个石拳领主，然后向落锤村哨所的杜拉姆法尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 681,'zhCN','杀掉6个辛迪加雇佣兵和10个辛迪加路霸，然后回到避难谷地去向尼艾丝队长覆命。' FROM `quest_template` WHERE `ID` = 681 AND `LogDescription` IN ('杀掉6个辛迪加雇佣兵和10个辛迪加路霸，然后回到避难谷地去向尼艾丝队长复命。','杀掉6个辛迪加雇佣兵和10个辛迪加路霸，然后回到避难谷地去向尼艾丝队长覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 745,'zhCN','杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向贝恩·血蹄覆命。' FROM `quest_template` WHERE `ID` = 745 AND `LogDescription` IN ('杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向贝恩·血蹄复命。','杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向贝恩·血蹄覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 784,'zhCN','杀死10个库尔提拉斯水手和8个库尔提拉斯水兵，再把本尼迪克上尉干掉，然后回剃刀岭向加索克覆命。' FROM `quest_template` WHERE `ID` = 784 AND `LogDescription` IN ('杀死10个库尔提拉斯水手和8个库尔提拉斯水兵，再把本尼迪克上尉干掉，然后回剃刀岭向加索克复命。','杀死10个库尔提拉斯水手和8个库尔提拉斯水兵，再把本尼迪克上尉干掉，然后回剃刀岭向加索克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 787,'zhCN','与高内克谈一谈。卡尔图克在你的地图上标出了他的位置，并告诉你高内克居住在西边的大兽穴中。' FROM `quest_template` WHERE `ID` = 787 AND `LogDescription` IN ('向大兽穴里的高内克报到。','与高内克谈一谈。卡尔图克在你的地图上标出了他的位置，并告诉你高内克居住在西边的大兽穴中。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 831,'zhCN','把普罗德摩尔将军的命令交给奥格瑞玛城中的沃金，他就在萨尔的大厅里。' FROM `quest_template` WHERE `ID` = 831 AND `LogDescription` IN ('把普罗德摩尔将军的命令交给奥格瑞玛城中的纳兹格雷尔，他就在萨尔的大厅里。','把普罗德摩尔将军的命令交给奥格瑞玛城中的沃金，他就在萨尔的大厅里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 836,'zhCN','护送OOX-09/HL到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。' FROM `quest_template` WHERE `ID` = 836 AND `LogDescription` IN ('将OOX-09/HL护送到被遗忘的海岸上的码头，然后向藏宝海湾的奥格索普·奥布诺提斯报告。','护送OOX-09/HL到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 871,'zhCN','在钢鬃野猪人的营地里杀掉8个寻水者、8个织棘者和3个猎手，然后向十字路口的索克覆命。' FROM `quest_template` WHERE `ID` = 871 AND `LogDescription` IN ('在钢鬃野猪人的营地里杀掉8个寻水者、8个织棘者和3个猎手，然后向十字路口的索克复命。','在钢鬃野猪人的营地里杀掉8个寻水者、8个织棘者和3个猎手，然后向十字路口的索克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 878,'zhCN','杀掉6个刺背寻水者、12个刺背织棘者和12个刺背地卜师，然后到陶拉祖营地的碎牙那里覆命。' FROM `quest_template` WHERE `ID` = 878 AND `LogDescription` IN ('杀掉6个刺背寻水者、12个刺背织棘者和12个刺背地卜师，然后到陶拉祖营地的碎牙那里复命。','杀掉6个刺背寻水者、12个刺背织棘者和12个刺背地卜师，然后到陶拉祖营地的碎牙那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 924,'zhCN','取一块有瑕疵的能量石。在能量石失去魔法之前把它带到火焰祭坛去，然后向雅克塞罗斯覆命。' FROM `quest_template` WHERE `ID` = 924 AND `LogDescription` IN ('取一块有瑕疵的能量石。在能量石失去魔法之前把它带到火焰祭坛去，然后向雅克塞罗斯复命。','取一块有瑕疵的能量石。在能量石失去魔法之前把它带到火焰祭坛去，然后向雅克塞罗斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1000,'zhCN','与雷霆崖长者高地的大德鲁伊哈缪尔·符文图腾谈一谈关于议会号召部落成员探索卡林多大陆的事情。' FROM `quest_template` WHERE `ID` = 1000 AND `LogDescription` IN ('与雷霆崖长者高地的大德鲁伊哈缪尔·符文图腾谈一谈关于议会号召部落成员探索卡利姆多大陆的事情。','与雷霆崖长者高地的大德鲁伊哈缪尔·符文图腾谈一谈关于议会号召部落成员探索卡林多大陆的事情。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1012,'zhCN','杀死这些德鲁伊：坦尼尔·黑木、尤希尔·唤月和玛沃里斯·裂云，然后向慰藉之林中的凯尼斯·静风覆命。' FROM `quest_template` WHERE `ID` = 1012 AND `LogDescription` IN ('杀死这些德鲁伊：坦尼尔·黑木、尤希尔·唤月和玛沃里斯·裂云，然后向慰藉之林中的凯尼斯·静风复命。','杀死这些德鲁伊：坦尼尔·黑木、尤希尔·唤月和玛沃里斯·裂云，然后向慰藉之林中的凯尼斯·静风覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1015,'zhCN','与达纳苏斯塞纳里奥区的大德鲁范达尔·鹿盔谈一谈关于议会号召联盟成员探索卡林多大陆的事情。' FROM `quest_template` WHERE `ID` = 1015 AND `LogDescription` IN ('与达纳苏斯塞纳里奥区的大德鲁范达尔·鹿盔谈一谈关于议会号召联盟成员探索卡利姆多大陆的事情。','与达纳苏斯塞纳里奥区的大德鲁范达尔·鹿盔谈一谈关于议会号召联盟成员探索卡林多大陆的事情。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1022,'zhCN','到狼嚎谷去，研究一下麦尔莎迪丝之书，然后向林歌神殿的哨兵梅丽瑞亚·霜影覆命。' FROM `quest_template` WHERE `ID` = 1022 AND `LogDescription` IN ('到狼嚎谷去，研究一下麦尔莎迪丝之书，然后向艾森娜神殿的哨兵梅丽瑞亚·霜影复命。','到狼嚎谷去，研究一下麦尔莎迪丝之书，然后向林歌神殿的哨兵梅丽瑞亚·霜影覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1025,'zhCN','杀掉污林部族里的1个污林卫兵、2个污林巨熊、10个污林萨满祭司和12个污林战士，然后回到阿斯特兰纳向莱恩·狼行者覆命。' FROM `quest_template` WHERE `ID` = 1025 AND `LogDescription` IN ('杀掉污林部族里的1个污林卫兵、2个污林巨熊、10个污林萨满祭司和12个污林战士，然后回到阿斯特兰纳向莱恩·狼行者复命。','杀掉污林部族里的1个污林卫兵、2个污林巨熊、10个污林萨满祭司和12个污林战士，然后回到阿斯特兰纳向莱恩·狼行者覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1032,'zhCN','收集16支萨特的角，把它们交给林歌神殿的伊莉亚娜。' FROM `quest_template` WHERE `ID` = 1032 AND `LogDescription` IN ('收集16支萨特的角，把它们交给艾森娜神殿的伊莉亚娜。','收集16支萨特的角，把它们交给林歌神殿的伊莉亚娜。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1045,'zhCN','杀死兰恩·血牙和4个血牙保镖，然后向密斯特拉湖附近的克罗尔格覆命。' FROM `quest_template` WHERE `ID` = 1045 AND `LogDescription` IN ('杀死兰恩·血牙和4个血牙保镖，然后向密斯特拉湖附近的克罗格复命。','杀死兰恩·血牙和4个血牙保镖，然后向密斯特拉湖附近的克罗尔格覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1053,'zhCN','杀死大检察官怀特迈恩，血色十字军指挥官莫格莱尼，十字军的勇士赫洛德和驯犬者洛克希并向南海镇的莱雷恩覆命。' FROM `quest_template` WHERE `ID` = 1053 AND `LogDescription` IN ('杀死大检察官怀特迈恩，血色十字军指挥官莫格莱尼，十字军的勇士赫洛德和驯犬者洛克希并向南海镇的莱雷恩复命。','杀死大检察官怀特迈恩，血色十字军指挥官莫格莱尼，十字军的勇士赫洛德和驯犬者洛克希并向南海镇的莱雷恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1062,'zhCN','杀死15个风险投资公司樵夫，然后向石爪山与贫瘠之地交界处的希雷斯·碎石覆命。' FROM `quest_template` WHERE `ID` = 1062 AND `LogDescription` IN ('杀死15个风险投资公司樵夫，然后向石爪山与贫瘠之地交界处的希雷斯·碎石复命。','杀死15个风险投资公司樵夫，然后向石爪山与贫瘠之地交界处的希雷斯·碎石覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1068,'zhCN','杀死伐木机XT:4和XT:9，然后向石爪山与贫瘠之地交界处的希雷斯·碎石覆命。' FROM `quest_template` WHERE `ID` = 1068 AND `LogDescription` IN ('杀死伐木机XT:4和XT:9，然后向石爪山与贫瘠之地交界处的希雷斯·碎石复命。','杀死伐木机XT:4和XT:9，然后向石爪山与贫瘠之地交界处的希雷斯·碎石覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1071,'zhCN','杀掉10名风险投资公司樵夫和10名风险投资公司砍树工，然后向石爪山的加克希姆·尘链覆命。' FROM `quest_template` WHERE `ID` = 1071 AND `LogDescription` IN ('杀掉10名风险投资公司樵夫和10名风险投资公司砍树工，然后向石爪山的加克希姆·尘链复命。','杀掉10名风险投资公司樵夫和10名风险投资公司砍树工，然后向石爪山的加克希姆·尘链覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1082,'zhCN','向灰谷的哨兵塞恩希尔覆命。' FROM `quest_template` WHERE `ID` = 1082 AND `LogDescription` IN ('向灰谷的哨兵塞恩希尔复命。','向灰谷的哨兵塞恩希尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1086,'zhCN','把剧毒粮草带到风险投资公司的空港去，然后向药剂师扎玛覆命。' FROM `quest_template` WHERE `ID` = 1086 AND `LogDescription` IN ('把剧毒粮草带到风险投资公司的空港去，然后向药剂师扎玛复命。','把剧毒粮草带到风险投资公司的空港去，然后向药剂师扎玛覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1125,'zhCN','在南风村释放8个被折磨的德鲁伊和8个被折磨的哨兵的灵魂，然后向希利苏斯勇士之墓的莱耶·星击覆命。' FROM `quest_template` WHERE `ID` = 1125 AND `LogDescription` IN ('在南风村释放8个被折磨的德鲁伊和8个被折磨的哨兵的灵魂，然后向希利苏斯勇士之墓的莱耶·星击复命。','在南风村释放8个被折磨的德鲁伊和8个被折磨的哨兵的灵魂，然后向希利苏斯勇士之墓的莱耶·星击覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1127,'zhCN','收集12份赞吉尔的药剂，把它们交给藏宝海湾的克兰克．菲兹巴布。' FROM `quest_template` WHERE `ID` = 1127 AND `LogDescription` IN ('收集12份赞吉尔的药剂，把它们交给藏宝海湾的克兰克?菲兹巴布。','收集12份赞吉尔的药剂，把它们交给藏宝海湾的克兰克．菲兹巴布。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1147,'zhCN','杀掉5只异种搜寻者、5只异种筑巢蝎和5只异种侵略者，然后向千针石林的摩克塔·克林覆命。' FROM `quest_template` WHERE `ID` = 1147 AND `LogDescription` IN ('杀掉5只异种搜寻者、5只异种筑巢蝎和5只异种侵略者，然后向千针石林的摩克塔·克林复命。','杀掉5只异种搜寻者、5只异种筑巢蝎和5只异种侵略者，然后向千针石林的摩克塔·克林覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1203,'zhCN','将刺脊的剑交给尘泥沼泽的“沼泽之眼”加尔。' FROM `quest_template` WHERE `ID` = 1203 AND `LogDescription` IN ('给尘泥沼泽的加尔找一把月光剑。','将刺脊的剑交给尘泥沼泽的“沼泽之眼”加尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1219,'zhCN','把间谍的报告交给塞拉摩的艾登中尉。' FROM `quest_template` WHERE `ID` = 1219 AND `LogDescription` IN ('把间谍的报告交给塞拉摩的某个上尉。','把间谍的报告交给塞拉摩的艾登中尉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1288,'zhCN','把维米斯的报告带给吉安娜．普罗德摩尔，她在塞拉摩.' FROM `quest_template` WHERE `ID` = 1288 AND `LogDescription` IN ('把维米斯的报告带给吉安娜?普罗德摩尔，她在塞拉摩.','把维米斯的报告带给吉安娜．普罗德摩尔，她在塞拉摩.')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1302,'zhCN','与塞拉摩城堡中的书记员伦德瑞谈一谈。' FROM `quest_template` WHERE `ID` = 1302 AND `LogDescription` IN ('和塞拉摩的书记员伦德瑞谈一谈。','与塞拉摩城堡中的书记员伦德瑞谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1313,'zhCN','从西部荒野的迪菲亚营地中找回被偷的药剂。' FROM `quest_template` WHERE `ID` = 1313 AND `LogDescription` IN ('从西部荒野的迪菲亚营地中找回被盗的药水。','从西部荒野的迪菲亚营地中找回被偷的药剂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1314,'zhCN','在玛塞斯特拉废墟外找到哨兵塞莱丝·月刃。' FROM `quest_template` WHERE `ID` = 1314 AND `LogDescription` IN ('在玛塞斯特拉废墟外寻找哨兵赛莱丝·月刃。','在玛塞斯特拉废墟外找到哨兵塞莱丝·月刃。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1315,'zhCN','在艾瑟雷安让死者安息。' FROM `quest_template` WHERE `ID` = 1315 AND `LogDescription` IN ('让阿米斯阿兰的亡者安息。','在艾瑟雷安让死者安息。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1316,'zhCN','消灭主宰之刃中的教徒。' FROM `quest_template` WHERE `ID` = 1316 AND `LogDescription` IN ('消灭主宰之刃的邪教徒。','消灭主宰之刃中的教徒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1317,'zhCN','从暮光信徒和暮光暴徒处收集10份暮光杂记。' FROM `quest_template` WHERE `ID` = 1317 AND `LogDescription` IN ('从暮光门徒和暮光暴徒身上收集 10 份暮光杂记。','从暮光信徒和暮光暴徒处收集10份暮光杂记。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1327,'zhCN','在希尔斯布莱德丘陵击杀10只灰熊。' FROM `quest_template` WHERE `ID` = 1327 AND `LogDescription` IN ('在希尔斯布莱德丘陵杀死10只灰熊。','在希尔斯布莱德丘陵击杀10只灰熊。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1328,'zhCN','在希尔斯布莱德丘陵击杀10只森林苔行蛛。' FROM `quest_template` WHERE `ID` = 1328 AND `LogDescription` IN ('在希尔斯布莱德丘陵杀死10只森林苔藓爬行者。','在希尔斯布莱德丘陵击杀10只森林苔行蛛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1329,'zhCN','在希尔斯布莱德丘陵击杀10只凶暴灰熊。' FROM `quest_template` WHERE `ID` = 1329 AND `LogDescription` IN ('在希尔斯布莱德丘陵杀死10只凶恶的灰熊。','在希尔斯布莱德丘陵击杀10只凶暴灰熊。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1330,'zhCN','在希尔斯布莱德丘陵为猎人维尔丹杀死10只饥饿的山狮。' FROM `quest_template` WHERE `ID` = 1330 AND `LogDescription` IN ('在希尔斯布莱德丘陵为猎手维丹杀死10只饥饿的山地狮。','在希尔斯布莱德丘陵为猎人维尔丹杀死10只饥饿的山狮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1331,'zhCN','在希尔斯布莱德丘陵为猎人维尔丹杀死10只野性山狮。' FROM `quest_template` WHERE `ID` = 1331 AND `LogDescription` IN ('在希尔斯布莱德丘陵为猎手维丹杀死10只野性山地狮。','在希尔斯布莱德丘陵为猎人维尔丹杀死10只野性山狮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1332,'zhCN','在希尔斯布莱德丘陵击杀10只巨型苔行蛛。' FROM `quest_template` WHERE `ID` = 1332 AND `LogDescription` IN ('在希尔斯布莱德丘陵杀死10只巨型苔藓爬行者。','在希尔斯布莱德丘陵击杀10只巨型苔行蛛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1333,'zhCN','在希尔斯布莱德丘陵击杀10只年长灰熊。' FROM `quest_template` WHERE `ID` = 1333 AND `LogDescription` IN ('在希尔斯布莱德丘陵杀死10只老灰熊。','在希尔斯布莱德丘陵击杀10只年长灰熊。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1334,'zhCN','在希尔斯布莱德丘陵击杀10只年长苔行蛛。' FROM `quest_template` WHERE `ID` = 1334 AND `LogDescription` IN ('在希尔斯布莱德丘陵杀死10只老年苔藓爬行者。','在希尔斯布莱德丘陵击杀10只年长苔行蛛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1335,'zhCN','在希尔斯布莱德丘陵为猎人维尔丹杀死10只山狮。' FROM `quest_template` WHERE `ID` = 1335 AND `LogDescription` IN ('在希尔斯布莱德丘陵为猎手维丹杀死10只山地狮。','在希尔斯布莱德丘陵为猎人维尔丹杀死10只山狮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1336,'zhCN','在希尔斯布莱德丘陵北部山区击杀老灰背。' FROM `quest_template` WHERE `ID` = 1336 AND `LogDescription` IN ('在希尔斯布莱德丘陵北部的群山中杀死老灰背。','在希尔斯布莱德丘陵北部山区击杀老灰背。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1337,'zhCN','在希尔斯布莱德丘陵的碧蓝矿脉击杀15名被遗忘者战斗员。' FROM `quest_template` WHERE `ID` = 1337 AND `LogDescription` IN ('在希尔斯布莱德丘陵的碧蓝矿洞杀死15名被遗忘者战士。','在希尔斯布莱德丘陵的碧蓝矿脉击杀15名被遗忘者战斗员。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1342,'zhCN','克林克需要从湖中残骸里捞出新的炸药外壳。打捞10个外壳并带回来。' FROM `quest_template` WHERE `ID` = 1342 AND `LogDescription` IN ('克林克需要从湖底残骸里打捞新的炸药外壳。打捞 10 个外壳带回来。','克林克需要从湖中残骸里捞出新的炸药外壳。打捞10个外壳并带回来。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1343,'zhCN','在奈杉德农场杀死8个泥鼻豺狼人和5个泥鼻萨满。' FROM `quest_template` WHERE `ID` = 1343 AND `LogDescription` IN ('在内桑德农庄击杀 8 名泥鼻豺狼人和 5 名泥鼻萨满。','在奈杉德农场杀死8个泥鼻豺狼人和5个泥鼻萨满。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1344,'zhCN','杀死5只野生狮鹫、库尔德罗斯和格兰尼斯塔德，它们守卫着敦霍尔德城堡后面通往辛特兰的通道。' FROM `quest_template` WHERE `ID` = 1344 AND `LogDescription` IN ('击杀守着敦霍尔德城堡后方通往辛特兰山道的 5 只野生狮鹫，以及库德罗斯和格拉尼斯塔德。','杀死5只野生狮鹫、库尔德罗斯和格兰尼斯塔德，它们守卫着敦霍尔德城堡后面通往辛特兰的通道。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1345,'zhCN','为西部海岸附近的罗梅诺·利文斯顿收集8朵塔伦贝尔花。' FROM `quest_template` WHERE `ID` = 1345 AND `LogDescription` IN ('为西部海岸附近的罗梅诺·利文斯顿采集8朵塔伦钟花。','为西部海岸附近的罗梅诺·利文斯顿收集8朵塔伦贝尔花。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1346,'zhCN','与奈杉德农场附近的罗梅诺·利文斯顿交谈。' FROM `quest_template` WHERE `ID` = 1346 AND `LogDescription` IN ('与内桑德农庄附近的罗梅诺·利文斯顿交谈。','与奈杉德农场附近的罗梅诺·利文斯顿交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1347,'zhCN','从奥特兰克山脉达德雷德羊圈周围的桶里收集8条鲜鱼。' FROM `quest_template` WHERE `ID` = 1347 AND `LogDescription` IN ('从奥特兰克山脉丹德雷德农场周围的木桶中收集8条鲜鱼。','从奥特兰克山脉达德雷德羊圈周围的桶里收集8条鲜鱼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1349,'zhCN','将这捆鲜鱼送到塔伦米尔的西蕾妮娅·菲尼克斯费尔那里。' FROM `quest_template` WHERE `ID` = 1349 AND `LogDescription` IN ('把一捆鲜鱼送到塔伦米尔的西雷妮娅·菲尼克斯费尔那里。','将这捆鲜鱼送到塔伦米尔的西蕾妮娅·菲尼克斯费尔那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1350,'zhCN','从阿拉希高地的燃烧流放者那里收集8个炽热火花。' FROM `quest_template` WHERE `ID` = 1350 AND `LogDescription` IN ('在阿拉希高地从燃烧的流放者身上收集8个火焰之魂。','从阿拉希高地的燃烧流放者那里收集8个炽热火花。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1353,'zhCN','与奈杉德农场的朱丽叶·利文斯顿交谈。' FROM `quest_template` WHERE `ID` = 1353 AND `LogDescription` IN ('与内桑德农庄的朱丽叶·利文斯顿交谈。','与奈杉德农场的朱丽叶·利文斯顿交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1354,'zhCN','从斯坦布莱德的辛迪加补给箱中收集3个急救包。' FROM `quest_template` WHERE `ID` = 1354 AND `LogDescription` IN ('从斯特兰布拉德的辛迪加补给箱中取回3个急救包。','从斯坦布莱德的辛迪加补给箱中收集3个急救包。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1356,'zhCN','将罗梅诺的信送到隐藏的洞穴。' FROM `quest_template` WHERE `ID` = 1356 AND `LogDescription` IN ('把罗梅诺的信送到隐蔽的洞穴。','将罗梅诺的信送到隐藏的洞穴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1357,'zhCN','从碧蓝矿脉收集10块碧蓝银矿，然后返回找朱丽叶·利文斯顿。' FROM `quest_template` WHERE `ID` = 1357 AND `LogDescription` IN ('从碧蓝矿洞收集10块碧蓝矿银，然后回到朱丽叶·利文斯顿身边。','从碧蓝矿脉收集10块碧蓝银矿，然后返回找朱丽叶·利文斯顿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1376,'zhCN','进入塔楼，与顶层的灵魂撕裂者阿斯特丽亚交谈。' FROM `quest_template` WHERE `ID` = 1376 AND `LogDescription` IN ('进入塔中，在顶层与灵魂切割者阿斯特里娅交谈。','进入塔楼，与顶层的灵魂撕裂者阿斯特丽亚交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1377,'zhCN','与塔内的魔导师晨辉、暗影法师克蕾娜、暗影法师沃曼和贝加蒙特·莱斯特恩交谈。' FROM `quest_template` WHERE `ID` = 1377 AND `LogDescription` IN ('与塔内的魔导师莫宁莱尔、暗影法师克雷娜、暗影法师沃曼和伯加蒙特·莱斯特恩交谈。','与塔内的魔导师晨辉、暗影法师克蕾娜、暗影法师沃曼和贝加蒙特·莱斯特恩交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1378,'zhCN','再次登上塔楼，告诉灵魂撕裂者阿斯特丽亚你在贝加蒙特·莱斯特恩那里的成功。' FROM `quest_template` WHERE `ID` = 1378 AND `LogDescription` IN ('再次登上塔顶，向灵魂切割者阿斯特里娅汇报你与伯格蒙特·莱斯特恩的成果。','再次登上塔楼，告诉灵魂撕裂者阿斯特丽亚你在贝加蒙特·莱斯特恩那里的成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1379,'zhCN','将阿斯特丽亚的报告送到她在幽暗城的秘密联系人那里。' FROM `quest_template` WHERE `ID` = 1379 AND `LogDescription` IN ('把阿斯特里娅的报告送到她在幽暗城的秘密联络人手中。','将阿斯特丽亚的报告送到她在幽暗城的秘密联系人那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1400,'zhCN','将朱丽叶的信送到隐藏的洞穴。' FROM `quest_template` WHERE `ID` = 1400 AND `LogDescription` IN ('把朱丽叶的信送到那个隐蔽的洞穴。','将朱丽叶的信送到隐藏的洞穴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1401,'zhCN','杀死罗梅诺·利文斯顿，然后返回找朱丽叶·利文斯顿。' FROM `quest_template` WHERE `ID` = 1401 AND `LogDescription` IN ('杀死罗梅诺·利文斯顿，然后回到朱丽叶·利文斯顿身边。','杀死罗梅诺·利文斯顿，然后返回找朱丽叶·利文斯顿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1420,'zhCN','把尼卡的报告交给斯通纳德的赫格拉姆。' FROM `quest_template` WHERE `ID` = 1420 AND `LogDescription` IN ('把尼卡的报告带给斯通纳德的赫格拉姆。','把尼卡的报告交给斯通纳德的赫格拉姆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1463,'zhCN','向坎纳甘·地鸣要另一个大地灵契。' FROM `quest_template` WHERE `ID` = 1463 AND `LogDescription` IN ('向坎纳甘·地鸣要另一瓶大地灵契。','向坎纳甘·地鸣要另一个大地灵契。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1488,'zhCN','杀掉魔王阿兹雷索克和祖格卡，然后向凄凉之地的塔卡塔·钢刃覆命。' FROM `quest_template` WHERE `ID` = 1488 AND `LogDescription` IN ('杀掉魔王阿兹雷索克和祖格卡，然后向凄凉之地的塔卡塔·钢刃复命。','杀掉魔王阿兹雷索克和祖格卡，然后向凄凉之地的塔卡塔·钢刃覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1690,'zhCN','去加基森的东面杀掉10个废土窃贼和10个废土强盗，然后向总工程师比格维兹覆命。' FROM `quest_template` WHERE `ID` = 1690 AND `LogDescription` IN ('去加基森的东面杀掉10个废土窃贼和10个废土强盗，然后向总工程师比格维兹复命。','去加基森的东面杀掉10个废土窃贼和10个废土强盗，然后向总工程师比格维兹覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1950,'zhCN','找到提尔斯保险箱的解封咒语，然后向提尔斯覆命。' FROM `quest_template` WHERE `ID` = 1950 AND `LogDescription` IN ('找到提尔斯保险箱的解封咒语，然后向提尔斯复命。','找到提尔斯保险箱的解封咒语，然后向提尔斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2000,'zhCN','去找杜洛塔的洛卡·刃影谈话。' FROM `quest_template` WHERE `ID` = 2000 AND `LogDescription` IN ('去找杜隆塔尔的洛卡·刃影谈一谈。','去找杜洛塔的洛卡·刃影谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2018,'zhCN','杀死监督者格里比，把他的哨子交给杜洛塔的洛卡·刃影。' FROM `quest_template` WHERE `ID` = 2018 AND `LogDescription` IN ('杀死监工格里比，把他的哨子交给杜隆塔尔的洛卡·刃影。','杀死监督者格里比，把他的哨子交给杜洛塔的洛卡·刃影。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2019,'zhCN','向奥格玛暗影裂口的瑟祖克覆命。' FROM `quest_template` WHERE `ID` = 2019 AND `LogDescription` IN ('向奥格瑞玛暗影裂口的瑟祖克复命。','向奥格玛暗影裂口的瑟祖克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2339,'zhCN','从奥达曼找回项链上的所有三块宝石和能量源，然后把它们交给卡加斯的加卡尔。$B$B红宝石被藏在暗影矮人层层设防的地区。$B$B黄宝石藏在石颚怪活动地区的一个瓮中。$B$B蓝宝石在格瑞姆洛克手中，他是石颚怪的领袖。$B$B能量源可能在奥达曼的某个最强生物的手中。' FROM `quest_template` WHERE `ID` = 2339 AND `LogDescription` IN ('从奥达曼找回项链上的所有三块宝石和能量源，然后把它们交给卡加斯的加卡尔。$B$B红宝石被藏在暗影矮人层层设防的地区。$B$B黄宝石藏在石腭怪活动地区的一个瓮中。$B$B蓝宝石在格瑞姆洛克手中，他是石腭怪的领袖。$B$B能量源可能在奥达曼的某个最强生物的手中。','从奥达曼找回项链上的所有三块宝石和能量源，然后把它们交给卡加斯的加卡尔。$B$B红宝石被藏在暗影矮人层层设防的地区。$B$B黄宝石藏在石颚怪活动地区的一个瓮中。$B$B蓝宝石在格瑞姆洛克手中，他是石颚怪的领袖。$B$B能量源可能在奥达曼的某个最强生物的手中。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2609,'zhCN','给道克·米希匹克斯带去一束普通野花、一只铅瓶，一根青铜管，最后还要一卷淡绿色丝线。伊提斯综合症可不会不治而愈，年轻的$g先生:小姐;。' FROM `quest_template` WHERE `ID` = 2609 AND `LogDescription` IN ('给道克·米希匹克斯带去一束普通野花、一只铅瓶，一根青铜管，最后还要一卷淡绿色丝线。伊提斯综合症可不会不治而愈，年轻的$g先生:小姐。','给道克·米希匹克斯带去一束普通野花、一只铅瓶，一根青铜管，最后还要一卷淡绿色丝线。伊提斯综合症可不会不治而愈，年轻的$g先生:小姐;。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2767,'zhCN','护送OOX-22/FE到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。' FROM `quest_template` WHERE `ID` = 2767 AND `LogDescription` IN ('将OOX-22/FE护送到被遗忘的海岸上的码头，然后向藏宝海湾的奥格索普·奥布诺提斯报告。','护送OOX-22/FE到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 2927,'zhCN','与卡拉诺斯的奥齐·电环谈一谈。' FROM `quest_template` WHERE `ID` = 2927 AND `LogDescription` IN ('与丹莫罗中卡拉诺斯的奥齐·电环谈一谈。','与卡拉诺斯的奥齐·电环谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 3000,'zhCN','与铁炉堡的蒂萨·热炉谈一谈。' FROM `quest_template` WHERE `ID` = 3000 AND `LogDescription` IN ('和铁炉堡的蒂萨·热炉谈一谈。','与铁炉堡的蒂萨·热炉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 3121,'zhCN','将皱缩头颅交给菲拉斯拉瑞斯小亭的瑟拉希·火刃。' FROM `quest_template` WHERE `ID` = 3121 AND `LogDescription` IN ('将皱缩的头颅交给菲拉斯的夏拉什·火刃。','将皱缩头颅交给菲拉斯拉瑞斯小亭的瑟拉希·火刃。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 3123,'zhCN','去杀掉10头铁鬃熊或是长牙奔跑者，然后使用灵魂精华容器捕获它们的灵魂。$B$B将灵魂精华容器和10个野兽灵魂精华交给菲拉斯的巫医尤克里。' FROM `quest_template` WHERE `ID` = 3123 AND `LogDescription` IN ('到辛特兰去杀掉10头枭兽，然后使用灵魂精华容器捕获它们的灵魂。$B$B将灵魂精华容器和10个枭兽灵魂精华交给菲拉斯的巫医尤克里。','去杀掉10头铁鬃熊或是长牙奔跑者，然后使用灵魂精华容器捕获它们的灵魂。$B$B将灵魂精华容器和10个野兽灵魂精华交给菲拉斯的巫医尤克里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 3372,'zhCN','到北方去找到被暮光之锤守卫着的神秘的古器，然后把它带到熔渣之池的苏塔纳祭坛上。' FROM `quest_template` WHERE `ID` = 3372 AND `LogDescription` IN ('到北方去找到被暮光之锤守卫着的神秘的古器。','到北方去找到被暮光之锤守卫着的神秘的古器，然后把它带到熔渣之池的苏塔纳祭坛上。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 3633,'zhCN','如果你想要对地精工程学有更多了解，就把工程学教材交给塔纳利斯的加基森的尼克斯·斯普克斯宾。' FROM `quest_template` WHERE `ID` = 3633 AND `LogDescription` IN ('如果你想要对地精工程学有更多了解，就把工程学教材交给加基森的尼克斯·斯普克斯宾。','如果你想要对地精工程学有更多了解，就把工程学教材交给塔纳利斯的加基森的尼克斯·斯普克斯宾。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 3909,'zhCN','去菲拉斯找格雷甘·山酒。从他那里问到获取视灵药剂的方法，然后向冬泉谷的多诺瓦·雪山覆命。' FROM `quest_template` WHERE `ID` = 3909 AND `LogDescription` IN ('去菲拉斯找格雷甘·山酒。从他那里问到获取视灵药剂的方法，然后向冬泉谷的多诺瓦·雪山复命。','去菲拉斯找格雷甘·山酒。从他那里问到获取视灵药剂的方法，然后向冬泉谷的多诺瓦·雪山覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4081,'zhCN','到黑石深渊去消灭那些邪恶的侵略者！$B$B军官高图斯要你去杀死15个铁怒卫士、10个铁怒狱卒和5个铁怒步兵。完成任务之后回去向他覆命。' FROM `quest_template` WHERE `ID` = 4081 AND `LogDescription` IN ('到黑石深渊去消灭那些邪恶的侵略者！$B$B军官高图斯要你去杀死15个铁怒卫士、10个铁怒狱卒和5个铁怒步兵。完成任务之后回去向他复命。','到黑石深渊去消灭那些邪恶的侵略者！$B$B军官高图斯要你去杀死15个铁怒卫士、10个铁怒狱卒和5个铁怒步兵。完成任务之后回去向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4082,'zhCN','到黑石深渊去消灭那些邪恶的侵略者！$B$B高图斯军阀要你杀死10个铁怒医师,、10个铁怒士兵和10个铁怒军官。完成任务之后回去向他覆命。' FROM `quest_template` WHERE `ID` = 4082 AND `LogDescription` IN ('到黑石深渊去消灭那些邪恶的侵略者！$B$B高图斯军阀要你杀死10个铁怒医师,、10个铁怒士兵和10个铁怒军官。完成任务之后回去向他复命。','到黑石深渊去消灭那些邪恶的侵略者！$B$B高图斯军阀要你杀死10个铁怒医师,、10个铁怒士兵和10个铁怒军官。完成任务之后回去向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4132,'zhCN','到黑石深渊去杀掉安格弗将军！当任务完成之后向军官高图斯覆命。' FROM `quest_template` WHERE `ID` = 4132 AND `LogDescription` IN ('到黑石深渊去杀掉安格弗将军！当任务完成之后向军官高图斯复命。','到黑石深渊去杀掉安格弗将军！当任务完成之后向军官高图斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4143,'zhCN','收集5份阿塔莱之雾的样本，然后向安戈洛环形山的穆尔金覆命。' FROM `quest_template` WHERE `ID` = 4143 AND `LogDescription` IN ('收集5份阿塔莱之雾的样本，然后向安戈洛环形山的穆尔金复命。','收集5份阿塔莱之雾的样本，然后向安戈洛环形山的穆尔金覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4262,'zhCN','杀掉征服者派隆，然后向加琳达覆命。$B$B加琳达告诉过你，派隆守在采矿场中，也许你应该去那里找找。' FROM `quest_template` WHERE `ID` = 4262 AND `LogDescription` IN ('杀掉征服者派隆，然后向加琳达复命。$B$B加琳达告诉过你，派隆守在采矿场中，也许你应该去那里找找。','杀掉征服者派隆，然后向加琳达覆命。$B$B加琳达告诉过你，派隆守在采矿场中，也许你应该去那里找找。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4286,'zhCN','到黑石深渊去找到20个黑铁挎包。当你完成任务之后，回到奥拉留斯那里覆命。你认为黑石深渊里的黑铁矮人应该会有这些黑铁挎包。' FROM `quest_template` WHERE `ID` = 4286 AND `LogDescription` IN ('到黑石深渊去找到20个黑铁挎包。当你完成任务之后，回到奥拉留斯那里复命。你认为黑石深渊里的黑铁矮人应该会有这些黑铁挎包。','到黑石深渊去找到20个黑铁挎包。当你完成任务之后，回到奥拉留斯那里覆命。你认为黑石深渊里的黑铁矮人应该会有这些黑铁挎包。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4322,'zhCN','帮助温德索尔元帅拿回他的装备并救出他的朋友。当你成功之后就回去向麦克斯韦尔元帅覆命。' FROM `quest_template` WHERE `ID` = 4322 AND `LogDescription` IN ('帮助温德索尔元帅拿回他的装备并救出他的朋友。当你成功之后就回去向麦克斯韦尔元帅复命。','帮助温德索尔元帅拿回他的装备并救出他的朋友。当你成功之后就回去向麦克斯韦尔元帅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4621,'zhCN','杀死藏宝海湾的舰队指挥官卡拉·海角和大财主里维加兹，然后回到荆棘谷海边的红雾号上去，向舰队指挥官菲尔拉伦覆命。' FROM `quest_template` WHERE `ID` = 4621 AND `LogDescription` IN ('杀死藏宝海湾的舰队指挥官卡拉·海角和大财主里维加兹，然后回到荆棘谷海边的红雾号上去，向舰队指挥官菲尔拉伦复命。','杀死藏宝海湾的舰队指挥官卡拉·海角和大财主里维加兹，然后回到荆棘谷海边的红雾号上去，向舰队指挥官菲尔拉伦覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4841,'zhCN','杀掉12个加拉克斥候、10个加拉克争斗者和6个加拉克逐风者，然后向乱风岗的峭壁卫兵图林·长角覆命。' FROM `quest_template` WHERE `ID` = 4841 AND `LogDescription` IN ('杀掉12个加拉克斥候、10个加拉克争斗者和6个加拉克逐风者，然后向乱风岗的峭壁卫兵图林·长角复命。','杀掉12个加拉克斥候、10个加拉克争斗者和6个加拉克逐风者，然后向乱风岗的峭壁卫兵图林·长角覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4906,'zhCN','费伍德森林的艾瑞丹·蓝风要你去杀掉8个碧火唤魔者、8个碧火背叛者、8个碧火欺诈者和萨瓦里克。任务完成之后回到艾瑞丹那里覆命。' FROM `quest_template` WHERE `ID` = 4906 AND `LogDescription` IN ('费伍德森林的艾瑞丹·蓝风要你去杀掉8个碧火唤魔者、8个碧火背叛者、8个碧火欺诈者和萨瓦里克。任务完成之后回到艾瑞丹那里复命。','费伍德森林的艾瑞丹·蓝风要你去杀掉8个碧火唤魔者、8个碧火背叛者、8个碧火欺诈者和萨瓦里克。任务完成之后回到艾瑞丹那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5081,'zhCN','到黑石塔去消灭指挥官沃恩、欧莫克大王和维姆萨拉克。完成任务之后回到麦克斯韦尔元帅处覆命。' FROM `quest_template` WHERE `ID` = 5081 AND `LogDescription` IN ('到黑石塔去消灭指挥官沃恩、欧莫克大王和维姆萨拉克。完成任务之后回到麦克斯韦尔元帅处复命。','到黑石塔去消灭指挥官沃恩、欧莫克大王和维姆萨拉克。完成任务之后回到麦克斯韦尔元帅处覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5092,'zhCN','杀掉悔恨岭中的10个骷髅剥皮者和10个被奴役的食尸鬼。$B$B然后向西瘟疫之地冰风岗的指挥官阿什拉姆·瓦罗菲斯特覆命。' FROM `quest_template` WHERE `ID` = 5092 AND `LogDescription` IN ('杀掉悔恨岭中的10个骷髅剥皮者和10个被奴役的食尸鬼。$B$B然后向西瘟疫之地冰风岗的指挥官阿什拉姆·瓦罗菲斯特复命。','杀掉悔恨岭中的10个骷髅剥皮者和10个被奴役的食尸鬼。$B$B然后向西瘟疫之地冰风岗的指挥官阿什拉姆·瓦罗菲斯特覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5102,'zhCN','到黑石塔去杀掉达基萨斯将军，完成任务之后就回到麦克斯韦尔元帅那里覆命。' FROM `quest_template` WHERE `ID` = 5102 AND `LogDescription` IN ('到黑石塔去杀掉达基萨斯将军，完成任务之后就回到麦克斯韦尔元帅那里复命。','到黑石塔去杀掉达基萨斯将军，完成任务之后就回到麦克斯韦尔元帅那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5155,'zhCN','到加德纳尔去杀掉4个加德纳尔恶犬、4个加德纳尔守护者、6个加德纳尔精兵和6个加德纳尔祭司，然后向费伍德森林的格雷塔·苔蹄覆命。' FROM `quest_template` WHERE `ID` = 5155 AND `LogDescription` IN ('到加德纳尔去杀掉4个加德纳尔恶犬、4个加德纳尔守护者、6个加德纳尔精兵和6个加德纳尔祭司，然后向费伍德森林的格雷塔·苔蹄复命。','到加德纳尔去杀掉4个加德纳尔恶犬、4个加德纳尔守护者、6个加德纳尔精兵和6个加德纳尔祭司，然后向费伍德森林的格雷塔·苔蹄覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5156,'zhCN','杀掉2个热能野兽和2个热能恐兽，并探索碎痕谷。然后查看凹坑中是否仍然充满了堕落的恶臭之水，完成这些任务之后，向费伍德森林中的塔诺恩·红羽覆命。' FROM `quest_template` WHERE `ID` = 5156 AND `LogDescription` IN ('杀掉2个热能野兽和2个热能恐兽，并探索碎痕谷。然后查看凹坑中是否仍然充满了堕落的恶臭之水，完成这些任务之后，向费伍德森林中的塔诺恩·红羽复命。','杀掉2个热能野兽和2个热能恐兽，并探索碎痕谷。然后查看凹坑中是否仍然充满了堕落的恶臭之水，完成这些任务之后，向费伍德森林中的塔诺恩·红羽覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5165,'zhCN','使用净化过的月亮井水熄灭暗影堡内部的四座火盆的火焰，从而破除其保护效果，然后向翡翠圣地的格雷塔·苔蹄覆命。' FROM `quest_template` WHERE `ID` = 5165 AND `LogDescription` IN ('使用净化过的月亮井水熄灭暗影堡内部的四座火盆的火焰，从而破除其保护效果，然后向翡翠圣地的格雷塔·苔蹄复命。','使用净化过的月亮井水熄灭暗影堡内部的四座火盆的火焰，从而破除其保护效果，然后向翡翠圣地的格雷塔·苔蹄覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5241,'zhCN','找到卡林·雷德帕斯。' FROM `quest_template` WHERE `ID` = 5241 AND `LogDescription` IN ('找到卡林·瑞德巴思。','找到卡林·雷德帕斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5243,'zhCN','到北方的斯坦索姆去，寻找散落在城市中的补给箱，并收集5瓶斯坦索姆圣水。当你找到足够的圣水之后就回去向莱尼德·巴萨罗梅覆命。' FROM `quest_template` WHERE `ID` = 5243 AND `LogDescription` IN ('到北方的斯坦索姆去，寻找散落在城市中的补给箱，并收集5瓶斯坦索姆圣水。当你找到足够的圣水之后就回去向莱尼德·巴萨罗梅复命。','到北方的斯坦索姆去，寻找散落在城市中的补给箱，并收集5瓶斯坦索姆圣水。当你找到足够的圣水之后就回去向莱尼德·巴萨罗梅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5529,'zhCN','杀掉20只瘟疫龙崽，然后向圣光之愿礼拜堂的贝蒂娜·比格辛克覆命。' FROM `quest_template` WHERE `ID` = 5529 AND `LogDescription` IN ('杀掉20只瘟疫龙崽，然后向圣光之愿礼拜堂的贝蒂娜·比格辛克复命。','杀掉20只瘟疫龙崽，然后向圣光之愿礼拜堂的贝蒂娜·比格辛克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5535,'zhCN','杀掉6个上层精灵的幻影和6个上层精灵鬼巫，然后向艾萨拉的罗哈图覆命。' FROM `quest_template` WHERE `ID` = 5535 AND `LogDescription` IN ('杀掉6个上层精灵的幻影和6个上层精灵鬼巫，然后向艾萨拉的罗哈图复命。','杀掉6个上层精灵的幻影和6个上层精灵鬼巫，然后向艾萨拉的罗哈图覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5536,'zhCN','杀掉6个哈达尔萨特、2个哈达尔欺诈者和2个哈达尔魔仆，然后向灰谷与艾萨拉交界处的罗哈图覆命。' FROM `quest_template` WHERE `ID` = 5536 AND `LogDescription` IN ('杀掉6个哈达尔萨特、2个哈达尔欺诈者和2个哈达尔魔仆，然后向灰谷与艾萨拉交界处的罗哈图复命。','杀掉6个哈达尔萨特、2个哈达尔欺诈者和2个哈达尔魔仆，然后向灰谷与艾萨拉交界处的罗哈图覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5542,'zhCN','杀掉20条瘟疫幼犬、5条瘟疫犬和5条狂怒的瘟疫犬。任务完成之后向提里奥·弗丁覆命。' FROM `quest_template` WHERE `ID` = 5542 AND `LogDescription` IN ('杀掉20条瘟疫幼犬、5条瘟疫犬和5条狂怒的瘟疫犬。任务完成之后向提里奥·弗丁复命。','杀掉20条瘟疫幼犬、5条瘟疫犬和5条狂怒的瘟疫犬。任务完成之后向提里奥·弗丁覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5543,'zhCN','杀死30只瘟疫蝙蝠，然后向提里奥·弗丁覆命。' FROM `quest_template` WHERE `ID` = 5543 AND `LogDescription` IN ('杀死30只瘟疫蝙蝠，然后向提里奥·弗丁复命。','杀死30只瘟疫蝙蝠，然后向提里奥·弗丁覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5621,'zhCN','找到哨兵莎恩雅并使用次级治疗术（等级 2）来治疗她。然后对她施放真言术：韧，最后向多兰纳尔的劳尔娜·晨光覆命。' FROM `quest_template` WHERE `ID` = 5621 AND `LogDescription` IN ('找到哨兵莎恩雅并使用次级治疗术（等级 2）来治疗她。然后对她施放真言术：韧，最后向多兰纳尔的劳尔娜·晨光复命。','找到哨兵莎恩雅并使用次级治疗术（等级 2）来治疗她。然后对她施放真言术：韧，最后向多兰纳尔的劳尔娜·晨光覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5624,'zhCN','找到卫兵罗伯兹并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向闪金镇的女牧师洁塞塔覆命。' FROM `quest_template` WHERE `ID` = 5624 AND `LogDescription` IN ('找到卫兵罗伯兹并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向闪金镇的女牧师洁塞塔复命。','找到卫兵罗伯兹并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向闪金镇的女牧师洁塞塔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5625,'zhCN','找到巡山人多尔夫并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向卡拉诺斯的马克萨恩·安沃尔覆命。' FROM `quest_template` WHERE `ID` = 5625 AND `LogDescription` IN ('找到巡山人多尔夫并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向卡拉诺斯的马克萨恩·安沃尔复命。','找到巡山人多尔夫并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向卡拉诺斯的马克萨恩·安沃尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5640,'zhCN','与暴风城的高阶牧师劳瑞娜谈一谈.' FROM `quest_template` WHERE `ID` = 5640 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈一谈.')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5648,'zhCN','找到步兵科雅，用次级治疗术（等级 2）治疗她，然后为她加上真言术：韧，最后向剃刀岭的泰金覆命。' FROM `quest_template` WHERE `ID` = 5648 AND `LogDescription` IN ('找到步兵科雅，用次级治疗术（等级 2）治疗她，然后为她加上真言术：韧，最后向剃刀岭的泰金复命。','找到步兵科雅，用次级治疗术（等级 2）治疗她，然后为她加上真言术：韧，最后向剃刀岭的泰金覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5650,'zhCN','找到亡灵士兵科尔并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向布瑞尔的黑暗牧师贝里尔覆命。' FROM `quest_template` WHERE `ID` = 5650 AND `LogDescription` IN ('找到亡灵士兵科尔并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向布瑞尔的黑暗牧师贝里尔复命。','找到亡灵士兵科尔并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向布瑞尔的黑暗牧师贝里尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5653,'zhCN','与奥格玛的乌尔库谈话。' FROM `quest_template` WHERE `ID` = 5653 AND `LogDescription` IN ('与奥格瑞玛的乌尔库谈一谈。','与奥格玛的乌尔库谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5669,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5669 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5670,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5670 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5671,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5671 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5686,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5686 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5687,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5687 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5689,'zhCN','与奥格玛的乌尔库谈话。' FROM `quest_template` WHERE `ID` = 5689 AND `LogDescription` IN ('与奥格瑞玛的乌尔库谈一谈。','与奥格玛的乌尔库谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5692,'zhCN','与幽暗城的艾萨莱斯特谈话。' FROM `quest_template` WHERE `ID` = 5692 AND `LogDescription` IN ('与幽暗城的艾萨莱斯特谈一谈。','与幽暗城的艾萨莱斯特谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5693,'zhCN','与幽暗城的艾萨莱斯特谈话。' FROM `quest_template` WHERE `ID` = 5693 AND `LogDescription` IN ('与幽暗城的艾萨莱斯特谈一谈。','与幽暗城的艾萨莱斯特谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5699,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5699 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5700,'zhCN','与暴风城的高阶牧师劳瑞娜谈话。' FROM `quest_template` WHERE `ID` = 5700 AND `LogDescription` IN ('与暴风城的高阶牧师劳瑞娜谈一谈。','与暴风城的高阶牧师劳瑞娜谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5705,'zhCN','与幽暗城的艾萨莱斯特谈话。' FROM `quest_template` WHERE `ID` = 5705 AND `LogDescription` IN ('与幽暗城的艾萨莱斯特谈一谈。','与幽暗城的艾萨莱斯特谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5706,'zhCN','与幽暗城的艾萨莱斯特谈话。' FROM `quest_template` WHERE `ID` = 5706 AND `LogDescription` IN ('与幽暗城的艾萨莱斯特谈一谈。','与幽暗城的艾萨莱斯特谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5708,'zhCN','与幽暗城的艾萨莱斯特谈话。' FROM `quest_template` WHERE `ID` = 5708 AND `LogDescription` IN ('与幽暗城的艾萨莱斯特谈一谈。','与幽暗城的艾萨莱斯特谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5709,'zhCN','与幽暗城的艾萨莱斯特谈话。' FROM `quest_template` WHERE `ID` = 5709 AND `LogDescription` IN ('与幽暗城的艾萨莱斯特谈一谈。','与幽暗城的艾萨莱斯特谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5711,'zhCN','与奥格玛的乌尔库谈话。' FROM `quest_template` WHERE `ID` = 5711 AND `LogDescription` IN ('与奥格瑞玛的乌尔库谈一谈。','与奥格玛的乌尔库谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5712,'zhCN','与奥格玛的乌尔库谈话。' FROM `quest_template` WHERE `ID` = 5712 AND `LogDescription` IN ('与奥格瑞玛的乌尔库谈一谈。','与奥格玛的乌尔库谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5723,'zhCN','在奥格瑞玛找到怒焰裂谷，杀掉8个怒焰穴居人和8个怒焰萨满祭司，然后向雷霆崖的拉哈罗覆命。' FROM `quest_template` WHERE `ID` = 5723 AND `LogDescription` IN ('在奥格瑞玛找到怒焰裂谷，杀掉8个怒焰穴居人和8个怒焰萨满祭司，然后向雷霆崖的拉哈罗复命。','在奥格瑞玛找到怒焰裂谷，杀掉8个怒焰穴居人和8个怒焰萨满祭司，然后向雷霆崖的拉哈罗覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5841,'zhCN','带上寒脊山谷礼品票给尤里·碎盔。' FROM `quest_template` WHERE `ID` = 5841 AND `LogDescription` IN ('将寒脊山谷礼品券交给尤里·碎盔。','带上寒脊山谷礼品票给尤里·碎盔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5842,'zhCN','带上幽影谷礼品票给奥雷希尔．语风。' FROM `quest_template` WHERE `ID` = 5842 AND `LogDescription` IN ('将幽影谷礼品券交给奥雷希尔·语风。','带上幽影谷礼品票给奥雷希尔．语风。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5843,'zhCN','带上试炼谷礼品票给玛卡尔。' FROM `quest_template` WHERE `ID` = 5843 AND `LogDescription` IN ('将试炼谷礼品券交给玛卡尔。','带上试炼谷礼品票给玛卡尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5844,'zhCN','带上纳拉其营地礼物票给沃恩·星眼。' FROM `quest_template` WHERE `ID` = 5844 AND `LogDescription` IN ('将纳拉其营地礼品券交给沃恩·星眼。','带上纳拉其营地礼物票给沃恩·星眼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5845,'zhCN','到东瘟疫之地东北部的北谷去，找到失落荣耀的象征。完成目标之后向提里奥·弗丁覆命。' FROM `quest_template` WHERE `ID` = 5845 AND `LogDescription` IN ('到东瘟疫之地东北部的北谷去，找到失落荣耀的象征。完成目标之后向提里奥·弗丁复命。','到东瘟疫之地东北部的北谷去，找到失落荣耀的象征。完成目标之后向提里奥·弗丁覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5847,'zhCN','带上丧钟镇礼物票给克莱尔·韦洛。' FROM `quest_template` WHERE `ID` = 5847 AND `LogDescription` IN ('将丧钟镇礼品券交给克莱尔·韦洛。','带上丧钟镇礼物票给克莱尔·韦洛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 5924,'zhCN','与达纳苏斯塞纳里奥区的玛斯雷·驭熊者谈话。' FROM `quest_template` WHERE `ID` = 5924 AND `LogDescription` IN ('与达纳苏斯塞纳里奥区的玛斯雷·驭熊者谈一谈。','与达纳苏斯塞纳里奥区的玛斯雷·驭熊者谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6023,'zhCN','杀掉猎人莱德雷和骑士杜尔根，然后向西瘟疫之地的科尔斯塔·迪普沙东覆命。' FROM `quest_template` WHERE `ID` = 6023 AND `LogDescription` IN ('杀掉猎人莱德雷和骑士杜尔根，然后向西瘟疫之地的科尔斯塔·迪普沙东复命。','杀掉猎人莱德雷和骑士杜尔根，然后向西瘟疫之地的科尔斯塔·迪普沙东覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6071,'zhCN','与泰达希尔的多兰纳尔的达扎拉谈一谈。' FROM `quest_template` WHERE `ID` = 6071 AND `LogDescription` IN ('与多兰纳尔的达扎拉谈一谈。','与泰达希尔的多兰纳尔的达扎拉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6072,'zhCN','与泰达希尔的多兰纳尔的达扎拉谈一谈。' FROM `quest_template` WHERE `ID` = 6072 AND `LogDescription` IN ('与多兰纳尔的达扎拉谈一谈。','与泰达希尔的多兰纳尔的达扎拉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6073,'zhCN','与泰达希尔的多兰纳尔的达扎拉谈一谈。' FROM `quest_template` WHERE `ID` = 6073 AND `LogDescription` IN ('与多兰纳尔的达扎拉谈一谈。','与泰达希尔的多兰纳尔的达扎拉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6075,'zhCN','与丹莫罗的卡拉诺斯的格瑞夫谈一谈。' FROM `quest_template` WHERE `ID` = 6075 AND `LogDescription` IN ('与卡拉诺斯的格瑞夫谈一谈。','与丹莫罗的卡拉诺斯的格瑞夫谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6076,'zhCN','与丹莫罗的卡拉诺斯的格瑞夫谈一谈。' FROM `quest_template` WHERE `ID` = 6076 AND `LogDescription` IN ('与卡拉诺斯的格瑞夫谈一谈。','与丹莫罗的卡拉诺斯的格瑞夫谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6136,'zhCN','找到东瘟疫之地北方荒原中的淤血虫并消灭它。任务完成之后，向纳萨诺斯·凋零者覆命。' FROM `quest_template` WHERE `ID` = 6136 AND `LogDescription` IN ('找到东瘟疫之地北方荒原中的淤血虫并消灭它。任务完成之后，向纳萨诺斯·凋零者复命。','找到东瘟疫之地北方荒原中的淤血虫并消灭它。任务完成之后，向纳萨诺斯·凋零者覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6148,'zhCN','血色十字军正在从提尔之手到斯坦索姆的路上巡逻，你可以在巡逻队中找到圣者德米提雅和她的随从，找到并杀死她。如果你成功了，就回到纳萨诺斯·凋零者那里去覆命。' FROM `quest_template` WHERE `ID` = 6148 AND `LogDescription` IN ('血色十字军正在从提尔之手到斯坦索姆的路上巡逻，你可以在巡逻队中找到圣者德米提雅和她的随从，找到并杀死她。如果你成功了，就回到纳萨诺斯·凋零者那里去复命。','血色十字军正在从提尔之手到斯坦索姆的路上巡逻，你可以在巡逻队中找到圣者德米提雅和她的随从，找到并杀死她。如果你成功了，就回到纳萨诺斯·凋零者那里去覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6187,'zhCN','组织一支部队，然后到东瘟疫之地去。向纳萨诺斯·凋零者和任何敢于保护他的部落成员发起攻击。$B$B你要倾尽全力，<玩家>。部落会不惜一切代价保护他们的游侠领主。' FROM `quest_template` WHERE `ID` = 6187 AND `LogDescription` IN ('组织一支部队，然后到东瘟疫之地去。向纳萨诺斯·凋零者和任何敢于保护他的部落成员发起攻击。$B$B你要倾尽全力，$N。部落会不惜一切代价保护他们的游侠领主。','组织一支部队，然后到东瘟疫之地去。向纳萨诺斯·凋零者和任何敢于保护他的部落成员发起攻击。$B$B你要倾尽全力，<玩家>。部落会不惜一切代价保护他们的游侠领主。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6523,'zhCN','护送卡雅·扁蹄回到阿帕拉耶营地，然后到石爪山东南边界附近的玛卡巴·扁蹄那里去覆命。' FROM `quest_template` WHERE `ID` = 6523 AND `LogDescription` IN ('护送卡雅·扁蹄回到阿帕拉耶营地，然后到石爪山东南边界附近的玛卡巴·扁蹄那里去复命。','护送卡雅·扁蹄回到阿帕拉耶营地，然后到石爪山东南边界附近的玛卡巴·扁蹄那里去覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6548,'zhCN','杀掉8个恐怖图腾恶徒和6个恐怖图腾佣兵，然后向石爪山脉东南边界处的玛卡巴·扁蹄覆命。' FROM `quest_template` WHERE `ID` = 6548 AND `LogDescription` IN ('杀掉8个恐怖图腾恶徒和6个恐怖图腾佣兵，然后向石爪山脉东南边界处的玛卡巴·扁蹄复命。','杀掉8个恐怖图腾恶徒和6个恐怖图腾佣兵，然后向石爪山脉东南边界处的玛卡巴·扁蹄覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6565,'zhCN','杀掉黑暗深渊里的洛古斯·杰特，然后向灰谷的耶努萨克雷覆命。' FROM `quest_template` WHERE `ID` = 6565 AND `LogDescription` IN ('杀掉黑暗深渊里的洛古斯·杰特，然后向灰谷的耶努萨克雷复命。','杀掉黑暗深渊里的洛古斯·杰特，然后向灰谷的耶努萨克雷覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6569,'zhCN','到黑石塔去收集20颗黑色龙人的眼球，完成任务之后回到巫女麦兰达那里。像' FROM `quest_template` WHERE `ID` = 6569 AND `LogDescription` IN ('到黑石塔去收集20颗黑色龙人的眼球，完成任务之后回到巫女麦兰达那里。','到黑石塔去收集20颗黑色龙人的眼球，完成任务之后回到巫女麦兰达那里。像')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6609,'zhCN','到卡林多大陆的塞拉摩去。从那里向南方出发，找到一座岛屿。纳特·帕格就在岛上等待着你的到来！' FROM `quest_template` WHERE `ID` = 6609 AND `LogDescription` IN ('到卡利姆多大陆的塞拉摩去。从那里向南方出发，找到一座岛屿。纳特·帕格就在岛上等待着你的到来！','到卡林多大陆的塞拉摩去。从那里向南方出发，找到一座岛屿。纳特·帕格就在岛上等待着你的到来！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6626,'zhCN','杀掉8个剃刀沼泽护卫者、8个剃刀沼泽织棘者和8个亡首教徒，然后向剃刀高地入口处的麦雷姆·月歌覆命。' FROM `quest_template` WHERE `ID` = 6626 AND `LogDescription` IN ('杀掉8个剃刀沼泽护卫者、8个剃刀沼泽织棘者和8个亡首教徒，然后向剃刀高地入口处的麦雷姆·月歌复命。','杀掉8个剃刀沼泽护卫者、8个剃刀沼泽织棘者和8个亡首教徒，然后向剃刀高地入口处的麦雷姆·月歌覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6629,'zhCN','杀掉格鲁迪格·暗云和6个恐怖图腾蛮兵，然后向石爪山东南面的玛卡巴·扁蹄覆命。' FROM `quest_template` WHERE `ID` = 6629 AND `LogDescription` IN ('杀掉格鲁迪格·暗云和6个恐怖图腾蛮兵，然后向石爪山东南面的玛卡巴·扁蹄复命。','杀掉格鲁迪格·暗云和6个恐怖图腾蛮兵，然后向石爪山东南面的玛卡巴·扁蹄覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6721,'zhCN','与泰达希尔的多兰纳尔的达扎拉谈一谈。' FROM `quest_template` WHERE `ID` = 6721 AND `LogDescription` IN ('与多兰纳尔的达扎拉谈一谈。','与泰达希尔的多兰纳尔的达扎拉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 6722,'zhCN','与泰达希尔的多兰纳尔的达扎拉谈一谈。' FROM `quest_template` WHERE `ID` = 6722 AND `LogDescription` IN ('与多兰纳尔的达扎拉谈一谈。','与泰达希尔的多兰纳尔的达扎拉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7029,'zhCN','在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向葬影村的瓦克·战痕覆命。' FROM `quest_template` WHERE `ID` = 7029 AND `LogDescription` IN ('在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向葬影村的瓦克·战痕复命。','在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向葬影村的瓦克·战痕覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7041,'zhCN','在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向尼耶尔前哨站的塔琳德莉亚覆命。' FROM `quest_template` WHERE `ID` = 7041 AND `LogDescription` IN ('在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向尼耶尔前哨站的塔琳德莉亚复命。','在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向尼耶尔前哨站的塔琳德莉亚覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7042,'zhCN','转至奥特兰克山脉雪域寻找失踪的烟林牧场密探。' FROM `quest_template` WHERE `ID` = 7042 AND `LogDescription` IN ('前往奥特兰克山脉雪域寻找失踪的烟林牧场密探。','转至奥特兰克山脉雪域寻找失踪的烟林牧场密探。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7064,'zhCN','杀死瑟莱德丝公主，然后回到凄凉之地葬影村附近的瑟琳德拉那里覆命。' FROM `quest_template` WHERE `ID` = 7064 AND `LogDescription` IN ('杀死瑟莱德丝公主，然后回到凄凉之地葬影村附近的瑟琳德拉那里复命。','杀死瑟莱德丝公主，然后回到凄凉之地葬影村附近的瑟琳德拉那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7065,'zhCN','杀死瑟莱德丝公主，然后回到凄凉之地尼耶尔前哨站的守护者玛兰迪斯那里覆命。' FROM `quest_template` WHERE `ID` = 7065 AND `LogDescription` IN ('杀死瑟莱德丝公主，然后回到凄凉之地尼耶尔前哨站的守护者玛兰迪斯那里复命。','杀死瑟莱德丝公主，然后回到凄凉之地尼耶尔前哨站的守护者玛兰迪斯那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7081,'zhCN','占领一座墓地，然后向丹巴达尔的诺雷格·雷矛中尉覆命。' FROM `quest_template` WHERE `ID` = 7081 AND `LogDescription` IN ('占领一座墓地，然后向丹巴达尔的诺雷格·雷矛中尉复命。','占领一座墓地，然后向丹巴达尔的诺雷格·雷矛中尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7082,'zhCN','占领一座墓地，然后向霜狼村的亚斯拉覆命。' FROM `quest_template` WHERE `ID` = 7082 AND `LogDescription` IN ('占领一座墓地，然后向霜狼村的亚斯拉复命。','占领一座墓地，然后向霜狼村的亚斯拉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7101,'zhCN','占领敌方的某座哨塔，然后向霜狼村的提卡·血牙覆命。' FROM `quest_template` WHERE `ID` = 7101 AND `LogDescription` IN ('占领敌方的某座哨塔，然后向霜狼村的提卡·血牙复命。','占领敌方的某座哨塔，然后向霜狼村的提卡·血牙覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7102,'zhCN','摧毁敌方的某座哨塔或者碉堡中的旗帜，然后向丹巴达尔的杜尔根·雷矛覆命。' FROM `quest_template` WHERE `ID` = 7102 AND `LogDescription` IN ('摧毁敌方的某座哨塔或者碉堡中的旗帜，然后向丹巴达尔的杜尔根·雷矛复命。','摧毁敌方的某座哨塔或者碉堡中的旗帜，然后向丹巴达尔的杜尔根·雷矛覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7122,'zhCN','占领一座还没有被雷矛部族控制的矿洞，然后向丹巴达尔的雷矛军需官覆命。' FROM `quest_template` WHERE `ID` = 7122 AND `LogDescription` IN ('占领一座还没有被雷矛部族控制的矿洞，然后向丹巴达尔的雷矛军需官复命。','占领一座还没有被雷矛部族控制的矿洞，然后向丹巴达尔的雷矛军需官覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7181,'zhCN','血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向拉格隆德覆命。' FROM `quest_template` WHERE `ID` = 7181 AND `LogDescription` IN ('血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向拉格隆德复命。','血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向拉格隆德覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7202,'zhCN','血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向哈格丁中尉覆命。' FROM `quest_template` WHERE `ID` = 7202 AND `LogDescription` IN ('血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向哈格丁中尉复命。','血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向哈格丁中尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7222,'zhCN','与霜狼要塞里的沃加谈话。' FROM `quest_template` WHERE `ID` = 7222 AND `LogDescription` IN ('与霜狼要塞里的沃加谈一谈。','与霜狼要塞里的沃加谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7281,'zhCN','深入雷矛部族的领地，杀掉指挥官卡尔·菲利普。任务完成之后向指挥官刘易斯·菲利普覆命。' FROM `quest_template` WHERE `ID` = 7281 AND `LogDescription` IN ('深入雷矛部族的领地，杀掉指挥官卡尔·菲利普。任务完成之后向指挥官刘易斯·菲利普复命。','深入雷矛部族的领地，杀掉指挥官卡尔·菲利普。任务完成之后向指挥官刘易斯·菲利普覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7282,'zhCN','深入霜狼氏族的领地，杀掉指挥官刘易斯·菲利普。任务完成之后，回到指挥官卡尔·菲利普处覆命。' FROM `quest_template` WHERE `ID` = 7282 AND `LogDescription` IN ('深入霜狼氏族的领地，杀掉指挥官刘易斯·菲利普。任务完成之后，回到指挥官卡尔·菲利普处复命。','深入霜狼氏族的领地，杀掉指挥官刘易斯·菲利普。任务完成之后，回到指挥官卡尔·菲利普处覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7301,'zhCN','到霜狼氏族的领地中去搜寻空军指挥官斯里多尔、空军指挥官维波里和空军指挥官艾克曼。任务完成之后向指挥官杜菲覆命。' FROM `quest_template` WHERE `ID` = 7301 AND `LogDescription` IN ('到霜狼氏族的领地中去搜寻空军指挥官斯里多尔、空军指挥官维波里和空军指挥官艾克曼。任务完成之后向指挥官杜菲复命。','到霜狼氏族的领地中去搜寻空军指挥官斯里多尔、空军指挥官维波里和空军指挥官艾克曼。任务完成之后向指挥官杜菲覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7302,'zhCN','找到空军指挥官古斯、空军指挥官杰斯托和空军指挥官穆维里克。任务完成之后向挥官穆法特覆命。' FROM `quest_template` WHERE `ID` = 7302 AND `LogDescription` IN ('找到空军指挥官古斯、空军指挥官杰斯托和空军指挥官穆维里克。任务完成之后向挥官穆法特复命。','找到空军指挥官古斯、空军指挥官杰斯托和空军指挥官穆维里克。任务完成之后向挥官穆法特覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7365,'zhCN','你被指派去杀死奥特兰克山谷中的巨魔玩家。$B$B杀死一个巨魔，将暗矛巨魔蟑螂油交给丹巴达尔的亚斯拉玛尼斯。' FROM `quest_template` WHERE `ID` = 7365 AND `LogDescription` IN ('你被指派去杀死奥特兰克山谷中的巨魔玩家。$B$$杀死一个巨魔，将暗矛巨魔魔精交给丹巴达尔的亚斯拉玛尼斯。','你被指派去杀死奥特兰克山谷中的巨魔玩家。$B$B杀死一个巨魔，将暗矛巨魔蟑螂油交给丹巴达尔的亚斯拉玛尼斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7366,'zhCN','你被指派去杀死奥特兰克山谷中的被遗忘者玩家。$B$B杀死一个被遗忘者，然后把一颗被遗忘者的心脏交给指挥官卡尔·菲利普（他一般在伐木场和矿井之间徘徊）。' FROM `quest_template` WHERE `ID` = 7366 AND `LogDescription` IN ('你被指派去杀死奥特兰克山谷中的被遗忘者玩家。$B$B杀死一个被遗忘者，然后把一枚被遗忘者的精华交给指挥官卡尔·菲利普（他一般在伐木场和矿井之间徘徊）。','你被指派去杀死奥特兰克山谷中的被遗忘者玩家。$B$B杀死一个被遗忘者，然后把一颗被遗忘者的心脏交给指挥官卡尔·菲利普（他一般在伐木场和矿井之间徘徊）。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7367,'zhCN','找到霜狼爆破专家并干掉他。完成任务之后向雷矛爆破专家覆命。' FROM `quest_template` WHERE `ID` = 7367 AND `LogDescription` IN ('找到霜狼爆破专家并干掉他。完成任务之后向雷矛爆破专家复命。','找到霜狼爆破专家并干掉他。完成任务之后向雷矛爆破专家覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7368,'zhCN','找到雷矛爆破专家并干掉他。完成任务之后向霜狼爆破专家覆命。' FROM `quest_template` WHERE `ID` = 7368 AND `LogDescription` IN ('找到雷矛爆破专家并干掉他。完成任务之后向霜狼爆破专家复命。','找到雷矛爆破专家并干掉他。完成任务之后向霜狼爆破专家覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7561,'zhCN','把风吻之刃交给大领主德米提恩。' FROM `quest_template` WHERE `ID` = 7561 AND `LogDescription` IN ('把风吻之刃交给德米提恩。','把风吻之刃交给大领主德米提恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7583,'zhCN','在腐烂之痕中找到一个末日守卫指挥官。$B$B对其使用光芒水晶监牢。你要做好承受疯狂攻击的准备，那个恶魔会拚命挣扎试图逃脱。$B$B如果你成功了，就把被囚禁的末日守卫交给腐烂之痕的戴奥。' FROM `quest_template` WHERE `ID` = 7583 AND `LogDescription` IN ('在腐烂之痕中找到一个末日守卫指挥官。$B$B对其使用光芒水晶监牢。你要做好承受疯狂攻击的准备，那个恶魔会拼命挣扎试图逃脱。$B$B如果你成功了，就把被囚禁的末日守卫交给腐烂之痕的戴奥。','在腐烂之痕中找到一个末日守卫指挥官。$B$B对其使用光芒水晶监牢。你要做好承受疯狂攻击的准备，那个恶魔会拚命挣扎试图逃脱。$B$B如果你成功了，就把被囚禁的末日守卫交给腐烂之痕的戴奥。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7632,'zhCN','找到远古石叶的主人。祝你好运，<玩家>。这个世界是很大的。' FROM `quest_template` WHERE `ID` = 7632 AND `LogDescription` IN ('找到远古石叶的主人。祝你好运，$N。这个世界是很大的。','找到远古石叶的主人。祝你好运，<玩家>。这个世界是很大的。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7640,'zhCN','使用驱魔香炉召唤恐惧谷中的灵魂。当你杀掉25个恐惧谷的灵魂之后，回到暴风城教堂区的格雷森·沙东布瑞克公爵那里覆命。' FROM `quest_template` WHERE `ID` = 7640 AND `LogDescription` IN ('使用驱魔香炉召唤恐惧谷中的灵魂。当你杀掉25个恐惧谷的灵魂之后，回到暴风城教堂区的格雷森·沙东布瑞克公爵那里复命。','使用驱魔香炉召唤恐惧谷中的灵魂。当你杀掉25个恐惧谷的灵魂之后，回到暴风城教堂区的格雷森·沙东布瑞克公爵那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7702,'zhCN','在大熔炉的熔渣之池深处，你可以发现黑铁矮人的休息区。$B$B到休息区去偷走20个黑铁枕头。当你完成任务后就回到灼热峡谷的艾沃奈斯那里覆命。' FROM `quest_template` WHERE `ID` = 7702 AND `LogDescription` IN ('在大熔炉的熔渣之池深处，你可以发现黑铁矮人的休息区。$B$B到休息区去偷走20只黑铁枕头。当你完成任务后就回到灼热峡谷的艾沃奈斯那里复命。','在大熔炉的熔渣之池深处，你可以发现黑铁矮人的休息区。$B$B到休息区去偷走20个黑铁枕头。当你完成任务后就回到灼热峡谷的艾沃奈斯那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7724,'zhCN','汉瑟尔·重拳要你杀死灼热峡谷中的20只巨型熔岩蜘蛛。你可以在灼热峡谷的高地和熔岩池里找到巨型熔岩蜘蛛。$B$B当你杀死足够的巨型熔岩蜘蛛之后，回到汉瑟尔·重拳那里覆命。' FROM `quest_template` WHERE `ID` = 7724 AND `LogDescription` IN ('汉瑟尔·重拳要你杀死灼热峡谷中的20只巨型熔岩蜘蛛。你可以在灼热峡谷的高地和熔岩池里找到巨型熔岩蜘蛛。$B$B当你杀死足够的巨型熔岩蜘蛛之后，回到汉瑟尔·重拳那里复命。','汉瑟尔·重拳要你杀死灼热峡谷中的20只巨型熔岩蜘蛛。你可以在灼热峡谷的高地和熔岩池里找到巨型熔岩蜘蛛。$B$B当你杀死足够的巨型熔岩蜘蛛之后，回到汉瑟尔·重拳那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7782,'zhCN','回到暴风城的英雄谷跟元帅Afrasiabi谈谈。' FROM `quest_template` WHERE `ID` = 7782 AND `LogDescription` IN ('回到暴风城的英雄谷，与艾法希比元帅谈一谈。','回到暴风城的英雄谷跟元帅Afrasiabi谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7788,'zhCN','进入战歌峡谷并击败部落小队，取得战歌峡谷荣誉奖章后向银翼树林哨兵轻歌回覆。' FROM `quest_template` WHERE `ID` = 7788 AND `LogDescription` IN ('进入战歌峡谷抵御部落小队的攻击，获得一枚银翼功勋奖章，然后向银翼树林中的哨兵艾蒂亚·轻歌回复。','进入战歌峡谷并击败部落小队，取得战歌峡谷荣誉奖章后向银翼树林哨兵轻歌回覆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7815,'zhCN','辛特兰恶齿村的‘垂钓者’卡图姆要你去杀掉10只海水钳嘴龟。完成任务之后回到他那里去覆命。' FROM `quest_template` WHERE `ID` = 7815 AND `LogDescription` IN ('辛特兰恶齿村的钓鱼者卡图姆要你去杀掉10只海水钳嘴龟。完成任务之后回到他那里去复命。','辛特兰恶齿村的‘垂钓者’卡图姆要你去杀掉10只海水钳嘴龟。完成任务之后回到他那里去覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7828,'zhCN','辛特兰恶齿村的猎人马克霍尔要求你去杀掉5头银鬃潜猎者和5头银鬃嗥狼。完成任务之后就回到他那里覆命。马克霍尔说过那些狼都躲在辛特兰的野外。' FROM `quest_template` WHERE `ID` = 7828 AND `LogDescription` IN ('辛特兰恶齿村的猎户马克霍尔要求你去杀掉5头银鬃捕猎者和5头银鬃嗥狼。完成任务之后就回到他那里复命。$B$B马克霍尔说过那些狼都躲在辛特兰的野外。','辛特兰恶齿村的猎人马克霍尔要求你去杀掉5头银鬃潜猎者和5头银鬃嗥狼。完成任务之后就回到他那里覆命。马克霍尔说过那些狼都躲在辛特兰的野外。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7829,'zhCN','辛特兰恶齿村的猎人马克霍尔要求你去杀掉10头野蛮的枭兽。完成任务之后就回到他那里覆命。马克霍尔说过那些野蛮的枭兽都躲在辛特兰的野外。' FROM `quest_template` WHERE `ID` = 7829 AND `LogDescription` IN ('辛特兰恶齿村的猎户马克霍尔要求你去杀掉10头野蛮的枭兽。完成任务之后就回到他那里复命。$B$B马克霍尔说过那些野蛮的枭兽都躲在辛特兰的野外。','辛特兰恶齿村的猎人马克霍尔要求你去杀掉10头野蛮的枭兽。完成任务之后就回到他那里覆命。马克霍尔说过那些野蛮的枭兽都躲在辛特兰的野外。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7842,'zhCN','辛特兰恶齿村的奥索·莫吉克要你从辛特兰的狮鹫兽身上收集1根细长的狮鹫兽羽毛。任务完成之后回到他那里去覆命。在辛特兰各处都有狮鹫兽出没。' FROM `quest_template` WHERE `ID` = 7842 AND `LogDescription` IN ('辛特兰恶齿村的奥索·莫吉克要你从辛特兰的狮鹫身上收集1根细长的狮鹫羽毛。任务完成之后回到他那里去复命。$B$B在辛特兰各处都有狮鹫出没。','辛特兰恶齿村的奥索·莫吉克要你从辛特兰的狮鹫兽身上收集1根细长的狮鹫兽羽毛。任务完成之后回到他那里去覆命。在辛特兰各处都有狮鹫兽出没。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7843,'zhCN','辛特兰恶齿村的奥索·莫吉克要你去辛特兰西部的鹰巢山，把给蛮锤部族的警告插在城镇中心的水井旁边。任务完成之后回到他那里去覆命。$B$B当心那些愤怒的蛮锤矮人以及野蛮的联盟成员。' FROM `quest_template` WHERE `ID` = 7843 AND `LogDescription` IN ('辛特兰恶齿村的奥索·莫吉克要你去辛特兰西部的鹰巢山，把给蛮锤部族的警告插在城镇中心的水井旁边。任务完成之后回到他那里去复命。$B$B当心那些愤怒的蛮锤矮人以及野蛮的联盟成员。','辛特兰恶齿村的奥索·莫吉克要你去辛特兰西部的鹰巢山，把给蛮锤部族的警告插在城镇中心的水井旁边。任务完成之后回到他那里去覆命。$B$B当心那些愤怒的蛮锤矮人以及野蛮的联盟成员。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7844,'zhCN','辛特兰恶齿村的秘法师雅尔金要你去杀掉6个邪枝割颅者和2个邪枝预卜者。任务完成之后回到他那里去覆命。秘法师雅尔金说过，你可以在辛特兰东北部的沙尔瓦萨和亚戈瓦萨神庙附近找到那些食人妖。' FROM `quest_template` WHERE `ID` = 7844 AND `LogDescription` IN ('辛特兰恶齿村的秘法师雅尔金要你去杀掉6个邪枝割颅者和2个邪枝占卜者。任务完成之后回到他那里去复命。$B$B秘法师雅尔金说过，你可以在辛特兰东北部的沙尔瓦萨和亚戈瓦萨神庙附近找到那些巨魔。','辛特兰恶齿村的秘法师雅尔金要你去杀掉6个邪枝割颅者和2个邪枝预卜者。任务完成之后回到他那里去覆命。秘法师雅尔金说过，你可以在辛特兰东北部的沙尔瓦萨和亚戈瓦萨神庙附近找到那些食人妖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7861,'zhCN','你必须杀掉邪恶祭司海克斯和5名邪枝精英守卫。任务完成之后回到辛特兰的恶齿村，向断齿族长报告。你可以在辛特兰的邪枝食人妖城市辛萨罗的顶部找到他们。' FROM `quest_template` WHERE `ID` = 7861 AND `LogDescription` IN ('你必须杀掉邪恶祭司海克斯和5名邪枝精英守卫。任务完成之后回到辛特兰的恶齿村，向断齿族长报告。$B$B你可以在辛特兰的邪枝巨魔城市辛萨罗的顶部找到他们。','你必须杀掉邪恶祭司海克斯和5名邪枝精英守卫。任务完成之后回到辛特兰的恶齿村，向断齿族长报告。你可以在辛特兰的邪枝食人妖城市辛萨罗的顶部找到他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 7871,'zhCN','进入战歌峡谷并击败部落小队，取得战歌峡谷荣誉奖章后向银翼树林哨兵轻歌回覆。' FROM `quest_template` WHERE `ID` = 7871 AND `LogDescription` IN ('进入战歌峡谷抵御部落小队的攻击，获得一枚银翼功勋奖章，然后向银翼树林中的哨兵艾蒂亚·轻歌回复。','进入战歌峡谷并击败部落小队，取得战歌峡谷荣誉奖章后向银翼树林哨兵轻歌回覆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8080,'zhCN','获得阿拉希盆地战斗的胜利，获取一个阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。' FROM `quest_template` WHERE `ID` = 8080 AND `LogDescription` IN ('获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。','获得阿拉希盆地战斗的胜利，获取一个阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8105,'zhCN','进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅覆命。' FROM `quest_template` WHERE `ID` = 8105 AND `LogDescription` IN ('进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅复命。','进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8115,'zhCN','同时控制阿拉希盆地中的五座基地，然后向避难谷地的奥斯莱特元帅覆命。' FROM `quest_template` WHERE `ID` = 8115 AND `LogDescription` IN ('同时控制阿拉希盆地中的五座基地，然后向避难谷地的奥斯莱特元帅复命。','同时控制阿拉希盆地中的五座基地，然后向避难谷地的奥斯莱特元帅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8120,'zhCN','进攻阿拉希盆地的矿洞、伐木场、铁匠铺和兽栏，然后向落锤镇的屠杀者杜维尔覆命。' FROM `quest_template` WHERE `ID` = 8120 AND `LogDescription` IN ('进攻阿拉希盆地的矿洞、伐木场、铁匠铺和兽栏，然后向落锤镇的屠杀者杜维尔复命。','进攻阿拉希盆地的矿洞、伐木场、铁匠铺和兽栏，然后向落锤镇的屠杀者杜维尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8121,'zhCN','同时占据阿拉希盆地中的四座基地，然后向落锤镇的屠杀者杜维尔覆命。' FROM `quest_template` WHERE `ID` = 8121 AND `LogDescription` IN ('同时占据阿拉希盆地中的四座基地，然后向落锤镇的屠杀者杜维尔复命。','同时占据阿拉希盆地中的四座基地，然后向落锤镇的屠杀者杜维尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8122,'zhCN','同时占据阿拉希盆地中的五座基地，然后向落锤镇的屠杀者杜维尔覆命。' FROM `quest_template` WHERE `ID` = 8122 AND `LogDescription` IN ('同时占据阿拉希盆地中的五座基地，然后向落锤镇的屠杀者杜维尔复命。','同时占据阿拉希盆地中的五座基地，然后向落锤镇的屠杀者杜维尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8152,'zhCN','艾萨拉的傲丁克谈话。' FROM `quest_template` WHERE `ID` = 8152 AND `LogDescription` IN ('跟艾萨拉的奥汀克谈一谈。','艾萨拉的傲丁克谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8154,'zhCN','获得阿拉希盆地战斗的胜利，获取一只阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。' FROM `quest_template` WHERE `ID` = 8154 AND `LogDescription` IN ('获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。','获得阿拉希盆地战斗的胜利，获取一只阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8156,'zhCN','获得阿拉希盆地战斗的胜利，获取一个阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。' FROM `quest_template` WHERE `ID` = 8156 AND `LogDescription` IN ('获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。','获得阿拉希盆地战斗的胜利，获取一个阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8286,'zhCN','前往塔纳利斯的时光之穴寻找诺兹多姆的子嗣，阿纳克洛斯。$B$B完成任务后回到希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯那儿。' FROM `quest_template` WHERE `ID` = 8286 AND `LogDescription` IN ('前往塔纳利斯的时光之穴寻找诺兹多姆的子嗣，阿纳克洛斯。','前往塔纳利斯的时光之穴寻找诺兹多姆的子嗣，阿纳克洛斯。$B$B完成任务后回到希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯那儿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8288,'zhCN','带着勒西雷尔的头颅回到希利苏斯，到塞纳里奥城堡的流沙之地找巴里斯托尔斯。' FROM `quest_template` WHERE `ID` = 8288 AND `LogDescription` IN ('到黑石山中的奈法利安巢穴去，杀死勒什雷尔，并带回它的头颅。$B$B将勒什雷尔的头颅交给希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯。','带着勒西雷尔的头颅回到希利苏斯，到塞纳里奥城堡的流沙之地找巴里斯托尔斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8299,'zhCN','进入阿拉希盆地，获得一箱阿拉希资源木箱，然后将它交给落锤镇的亡灵哨兵莫提斯。' FROM `quest_template` WHERE `ID` = 8299 AND `LogDescription` IN ('进入阿拉希盆地，获得一箱阿拉希资源箱，然后将它交给落锤镇的亡灵哨兵莫提斯。','进入阿拉希盆地，获得一箱阿拉希资源木箱，然后将它交给落锤镇的亡灵哨兵莫提斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8301,'zhCN','希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯想要你杀死亚什虫巢、佐拉虫巢和雷戈虫巢中的异种虫类。从死去的虫子尸体上收集异种蝎壳碎片。当你收集到200块异种蝎壳碎片时，回到巴里斯托尔斯那儿去。$B$B作为一名诺兹多姆的特使，只有你和你的副官可以从异种虫类的尸体上拾取异种蝎壳碎片。请注意保持你的包裹空间足够多。' FROM `quest_template` WHERE `ID` = 8301 AND `LogDescription` IN ('为流沙守望者巴里斯托尔斯收集200块异种蝎壳碎片。','希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯想要你杀死亚什虫巢、佐拉虫巢和雷戈虫巢中的异种虫类。从死去的虫子尸体上收集异种蝎壳碎片。当你收集到200块异种蝎壳碎片时，回到巴里斯托尔斯那儿去。$B$B作为一名诺兹多姆的特使，只有你和你的副官可以从异种虫类的尸体上拾取异种蝎壳碎片。请注意保持你的包裹空间足够多。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8306,'zhCN','希利苏斯塞纳里奥要塞的指挥官玛尔利斯想要你找到他心爱的纳塔莉亚。你收集到的信息表明纳塔莉亚·玛尔利斯可能在南面的雷戈虫巢。$B$B在你赶往虫巢之前，记得去铜须营地拜访一下那儿的矮人，他们或许会给你提些建议。$B$B<玩家>，记住指挥官的话：做你应该做的……' FROM `quest_template` WHERE `ID` = 8306 AND `LogDescription` IN ('希利苏斯塞纳里奥要塞的指挥官玛尔利斯想要你找到他心爱的纳塔莉亚。你收集到的信息表明纳塔莉亚·玛尔利斯可能在南面的雷戈虫巢。$B$B在你赶往虫巢之前，记得去铜须营地拜访一下那儿的矮人，他们或许会给你提些建议。$B$B$N，记住指挥官的话：做你应该做的……','希利苏斯塞纳里奥要塞的指挥官玛尔利斯想要你找到他心爱的纳塔莉亚。你收集到的信息表明纳塔莉亚·玛尔利斯可能在南面的雷戈虫巢。$B$B在你赶往虫巢之前，记得去铜须营地拜访一下那儿的矮人，他们或许会给你提些建议。$B$B<玩家>，记住指挥官的话：做你应该做的……')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8315,'zhCN','希利苏斯塞纳里奥要塞的地质学家拉克斯班想让你从其拉虫人使者那里取回水晶分解装置。$B$B你已经奉命将召唤雕文带往塞纳里奥要塞以南的格拉卡洛之骨处，将它们从沙中引出。一旦其拉虫人使者露面，就杀死它，获得水晶分解装置。成功之后回到地质学家拉克斯班那儿去。$B$B你必须召集一支强大的军队来完成这项任务，<玩家>！' FROM `quest_template` WHERE `ID` = 8315 AND `LogDescription` IN ('希利苏斯塞纳里奥要塞的地质学家拉克斯班想让你从其拉虫人使者那里取回水晶分解装置。$B$B你已经奉命将召唤雕文带往塞纳里奥要塞以南的格拉卡洛之骨处，将它们从沙中引出。一旦其拉虫人使者露面，就杀死它，获得水晶分解装置。成功之后回到地质学家拉克斯班那儿去。$B$B你必须召集一支强大的军队来完成这项任务，$N！','希利苏斯塞纳里奥要塞的地质学家拉克斯班想让你从其拉虫人使者那里取回水晶分解装置。$B$B你已经奉命将召唤雕文带往塞纳里奥要塞以南的格拉卡洛之骨处，将它们从沙中引出。一旦其拉虫人使者露面，就杀死它，获得水晶分解装置。成功之后回到地质学家拉克斯班那儿去。$B$B你必须召集一支强大的军队来完成这项任务，<玩家>！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8320,'zhCN','杀死10个暮光地王，然后向塞纳里奥要塞的霍姆·蛮鬃覆命。' FROM `quest_template` WHERE `ID` = 8320 AND `LogDescription` IN ('杀死10个暮光地王，然后向塞纳里奥要塞的霍姆·蛮鬃复命。','杀死10个暮光地王，然后向塞纳里奥要塞的霍姆·蛮鬃覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8325,'zhCN','杀死8只法力浮龙。它们位于法师塔和阳台附近的燃烧水晶周围。完成任务之后向逐日岛太阳之塔内的魔导师艾洛娜覆命。' FROM `quest_template` WHERE `ID` = 8325 AND `LogDescription` IN ('杀死8只法力浮龙。它们位于法师塔和阳台附近的燃烧水晶周围。','杀死8只法力浮龙。它们位于法师塔和阳台附近的燃烧水晶周围。完成任务之后向逐日岛太阳之塔内的魔导师艾洛娜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8326,'zhCN','杀死一些魔泉山猫和魔泉山猫幼崽，并从它们身上收集8个山猫的项圈。完成之后向逐日岛的魔导师艾洛娜覆命。' FROM `quest_template` WHERE `ID` = 8326 AND `LogDescription` IN ('杀死一些魔泉山猫和魔泉山猫幼崽，并从它们身上收集8个山猫的项圈。完成之后向逐日岛的魔导师艾洛娜复命。','杀死一些魔泉山猫和魔泉山猫幼崽，并从它们身上收集8个山猫的项圈。完成之后向逐日岛的魔导师艾洛娜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8329,'zhCN','和杰斯赛尼斯·击日者 - 战士训练师谈谈，他就在逐日者之岛的日尖塔里面。' FROM `quest_template` WHERE `ID` = 8329 AND `LogDescription` IN ('与位于逐日岛上太阳之塔内的战士职业训练师耶泰尼斯·射日者交谈。','和杰斯赛尼斯·击日者 - 战士训练师谈谈，他就在逐日者之岛的日尖塔里面。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8334,'zhCN','杀死7只树人嫩苗和7只凶猛的树人嫩苗，然后向逐日岛的兰萨恩·派雷隆覆命。' FROM `quest_template` WHERE `ID` = 8334 AND `LogDescription` IN ('杀死7只树人嫩苗和7只凶猛的树人嫩苗，然后向逐日岛的兰萨恩·派雷隆复命。','杀死7只树人嫩苗和7只凶猛的树人嫩苗，然后向逐日岛的兰萨恩·派雷隆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8335,'zhCN','杀死8只奥术怨灵和2只被污染的奥术怨灵，以及放逐者菲伦德雷，他们位于法瑟林学院。将菲伦德雷的头颅交给逐日岛的兰萨恩·派雷隆。' FROM `quest_template` WHERE `ID` = 8335 AND `LogDescription` IN ('杀死8只奥术怨灵和2只被污染的奥术怨灵，以及放逐者菲伦德雷，他们位于法瑟林学院。将菲伦德雷的徽记交给逐日岛的兰萨恩·派雷隆。','杀死8只奥术怨灵和2只被污染的奥术怨灵，以及放逐者菲伦德雷，他们位于法瑟林学院。将菲伦德雷的头颅交给逐日岛的兰萨恩·派雷隆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8345,'zhCN','阅读达斯雷玛的神龛上的铭文之后，向逐日岛太阳之塔上的护井者索兰尼亚覆命。' FROM `quest_template` WHERE `ID` = 8345 AND `LogDescription` IN ('阅读达斯雷玛的神龛上的铭文之后，向逐日岛太阳之塔上的护井者索兰尼亚复命。','阅读达斯雷玛的神龛上的铭文之后，向逐日岛太阳之塔上的护井者索兰尼亚覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8348,'zhCN','将深渊徽记交给塞纳里奥要塞的霍姆·蛮鬃。' FROM `quest_template` WHERE `ID` = 8348 AND `LogDescription` IN ('将深渊徽记交给塞纳里奥要塞中的鲍尔·蛮鬃。','将深渊徽记交给塞纳里奥要塞的霍姆·蛮鬃。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8361,'zhCN','在希利苏斯塞纳里奥城堡的鲍尔·蛮鬃希望你能摧毁深渊圣殿骑士并且将深渊羽饰作为行动证明带回去给他。' FROM `quest_template` WHERE `ID` = 8361 AND `LogDescription` IN ('希利苏斯塞纳里奥要塞的鲍尔·蛮鬃要求你击败一名深渊圣殿骑士，并将一个深渊纹章带回来作为证明。','在希利苏斯塞纳里奥城堡的鲍尔·蛮鬃希望你能摧毁深渊圣殿骑士并且将深渊羽饰作为行动证明带回去给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8409,'zhCN','向提瑞斯法林地的黑暗召唤者雅恩卡覆命。' FROM `quest_template` WHERE `ID` = 8409 AND `LogDescription` IN ('向提瑞斯法林地的黑暗召唤者雅恩卡复命。','向提瑞斯法林地的黑暗召唤者雅恩卡覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8468,'zhCN','将泰里斯的头颅交给永歌森林鹰翼广场的坎雷中士。' FROM `quest_template` WHERE `ID` = 8468 AND `LogDescription` IN ('将泰里斯的徽记交给永歌森林鹰翼广场的坎雷中士。','将泰里斯的头颅交给永歌森林鹰翼广场的坎雷中士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8473,'zhCN','在焦痕谷一带杀死10名枯萎的护卫者，然后向永歌森林焦痕谷西北方的高塔内的拉莉亚娜·河风覆命。' FROM `quest_template` WHERE `ID` = 8473 AND `LogDescription` IN ('在焦痕谷一带杀死10名枯萎的护卫者，然后向永歌森林焦痕谷西北方的高塔内的拉莉亚娜·河风复命。','在焦痕谷一带杀死10名枯萎的护卫者，然后向永歌森林焦痕谷西北方的高塔内的拉莉亚娜·河风覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8475,'zhCN','杀死8个瘟疫骨骸，然后向永歌森林死亡之痕的游侠杰拉覆命。' FROM `quest_template` WHERE `ID` = 8475 AND `LogDescription` IN ('杀死8个瘟疫骨骸，然后向永歌森林死亡之痕的游侠杰拉复命。','杀死8个瘟疫骨骸，然后向永歌森林死亡之痕的游侠杰拉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8479,'zhCN','被囚禁在托尔瓦萨的巨魔俘虏文亚什要求你把祖玛洛什酋长的头颅交给他。祖玛洛什酋长居住在艾伦达尔湖对岸的塞布瓦萨。' FROM `quest_template` WHERE `ID` = 8479 AND `LogDescription` IN ('被囚禁在托尔瓦萨的巨魔俘虏文亚什要求你把祖玛洛什酋长的徽记交给他。祖玛洛什酋长居住在艾伦达尔湖对岸的塞布瓦萨。','被囚禁在托尔瓦萨的巨魔俘虏文亚什要求你把祖玛洛什酋长的头颅交给他。祖玛洛什酋长居住在艾伦达尔湖对岸的塞布瓦萨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8483,'zhCN','将安威瓦尔德的头颅交给永歌森林鹰翼广场的艾尔杜·炙痕。' FROM `quest_template` WHERE `ID` = 8483 AND `LogDescription` IN ('将安威瓦尔德的徽记交给永歌森林鹰翼广场的艾尔杜·炙痕。','将安威瓦尔德的头颅交给永歌森林鹰翼广场的艾尔杜·炙痕。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8489,'zhCN','把完整奥金转换器带给牧地看守者维兰妮雅。' FROM `quest_template` WHERE `ID` = 8489 AND `LogDescription` IN ('将奥能转换器带给Ley-Keeper Velania。','把完整奥金转换器带给牧地看守者维兰妮雅。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8492,'zhCN','带20个铜锭给铁炉堡军事区的石眉中尉。' FROM `quest_template` WHERE `ID` = 8492 AND `LogDescription` IN ('把20块铜锭交给铁炉堡军事区的布罗恩·石眉。','带20个铜锭给铁炉堡军事区的石眉中尉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8494,'zhCN','带20个铁锭给铁炉堡军事区的卡恩斯下士。' FROM `quest_template` WHERE `ID` = 8494 AND `LogDescription` IN ('把20块铁锭交给丹莫罗飞机场的卡恩斯下士。','带20个铁锭给铁炉堡军事区的卡恩斯下士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8498,'zhCN','拿到暮光作战命令然后带给希利苏斯塞纳里奥要塞的指挥官玛尔利斯。' FROM `quest_template` WHERE `ID` = 8498 AND `LogDescription` IN ('拿到暮光作战命令，把它交给希利苏斯塞纳里奥要塞的指挥官玛尔利斯。','拿到暮光作战命令然后带给希利苏斯塞纳里奥要塞的指挥官玛尔利斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8499,'zhCN','把20块瑟银锭交给丹莫洛飞机场的达米。' FROM `quest_template` WHERE `ID` = 8499 AND `LogDescription` IN ('把20块瑟银锭交给铁炉堡军事区的达米。','把20块瑟银锭交给丹莫洛飞机场的达米。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8501,'zhCN','击杀30只亚什毒蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 XII才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8501 AND `LogDescription` IN ('击杀30只亚什毒蝎，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 XII才能完成这个任务。','击杀30只亚什毒蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 XII才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8502,'zhCN','击杀30只亚什工蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 III才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8502 AND `LogDescription` IN ('击杀30只亚什工蝎，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 III才能完成这个任务。','击杀30只亚什工蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 III才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8503,'zhCN','把20棵荆棘藻交给丹莫罗飞机场的列兵德拉里格。' FROM `quest_template` WHERE `ID` = 8503 AND `LogDescription` IN ('把20棵荆棘藻交给铁炉堡军事区的列兵德拉里格。','把20棵荆棘藻交给丹莫罗飞机场的列兵德拉里格。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8505,'zhCN','带20朵紫莲花给铁炉堡军事区的夜歌大师。' FROM `quest_template` WHERE `ID` = 8505 AND `LogDescription` IN ('把20朵紫莲花交给铁炉堡军事区的艾文·夜歌。','带20朵紫莲花给铁炉堡军事区的夜歌大师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8509,'zhCN','带20份阿萨斯之泪给铁炉堡军事区的士官长戈麦恩。' FROM `quest_template` WHERE `ID` = 8509 AND `LogDescription` IN ('把20棵阿尔萨斯之泪交给铁炉堡军事区的士官长戈麦恩。','带20份阿萨斯之泪给铁炉堡军事区的士官长戈麦恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8512,'zhCN','带10张轻皮给丹莫洛飞机场的波尼．碎石。' FROM `quest_template` WHERE `ID` = 8512 AND `LogDescription` IN ('带10张轻皮给丹莫洛飞机场的波尼?碎石。','带10张轻皮给丹莫洛飞机场的波尼．碎石。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8513,'zhCN','带10张中皮给铁炉堡军事区的士兵波特。' FROM `quest_template` WHERE `ID` = 8513 AND `LogDescription` IN ('把10块中皮交给铁炉堡军事区的下士波特。','带10张中皮给铁炉堡军事区的士兵波特。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8515,'zhCN','带10张厚皮给铁炉堡军事区的玛塔·钢轴。' FROM `quest_template` WHERE `ID` = 8515 AND `LogDescription` IN ('把10块厚皮交给铁炉堡军事区的玛塔·钢轴。','带10张厚皮给铁炉堡军事区的玛塔·钢轴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8520,'zhCN','带20个丝质绷带给铁炉堡军事区的护士斯通菲尔德。' FROM `quest_template` WHERE `ID` = 8520 AND `LogDescription` IN ('把20卷丝质绷带交给铁炉堡军事区的女护士斯通菲尔德。','带20个丝质绷带给铁炉堡军事区的护士斯通菲尔德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8524,'zhCN','把20条彩鳍鱼交给丹莫罗飞机场的美食家斯里克。' FROM `quest_template` WHERE `ID` = 8524 AND `LogDescription` IN ('把20条彩鳍鱼交给铁炉堡军事区的美食家斯里克。','把20条彩鳍鱼交给丹莫罗飞机场的美食家斯里克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8535,'zhCN','设法召唤并击杀深渊公爵，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。' FROM `quest_template` WHERE `ID` = 8535 AND `LogDescription` IN ('设法召唤并击杀深渊公爵，然后向塞纳里奥要塞的唤风者梅恩·长角复命。','设法召唤并击杀深渊公爵，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8537,'zhCN','设法召唤并击杀微风公爵，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。' FROM `quest_template` WHERE `ID` = 8537 AND `LogDescription` IN ('设法召唤并击杀微风公爵，然后向塞纳里奥要塞的唤风者梅恩·长角复命。','设法召唤并击杀微风公爵，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8538,'zhCN','设法召唤并击杀四个深渊圣殿骑士，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。' FROM `quest_template` WHERE `ID` = 8538 AND `LogDescription` IN ('设法召唤并击杀四个深渊圣殿骑士，然后向塞纳里奥要塞的唤风者梅恩·长角复命。','设法召唤并击杀四个深渊圣殿骑士，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8539,'zhCN','击杀30只佐拉雌蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 V才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8539 AND `LogDescription` IN ('击杀30只佐拉雌蝎，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 V才能完成这个任务。','击杀30只佐拉雌蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 V才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8545,'zhCN','带20个秘银锭给奥格玛精神谷的资深士官克拉恩。' FROM `quest_template` WHERE `ID` = 8545 AND `LogDescription` IN ('把20块秘银锭交给奥格瑞玛精神谷的军士长克拉恩。','带20个秘银锭给奥格玛精神谷的资深士官克拉恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8547,'zhCN','将逐日者之岛礼品券带到逐日者之岛的日尖塔给玛希拉·晨星。' FROM `quest_template` WHERE `ID` = 8547 AND `LogDescription` IN ('将鹰翼广场礼品券交给鹰翼广场的玛希尔拉·晨星。','将逐日者之岛礼品券带到逐日者之岛的日尖塔给玛希拉·晨星。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8563,'zhCN','和术士训练师 - 召唤者泰利拉谈谈 - 他就在逐日者之岛的日尖塔里面。' FROM `quest_template` WHERE `ID` = 8563 AND `LogDescription` IN ('与逐日岛太阳之塔内的术士训练师召唤者泰里拉伦谈一谈。','和术士训练师 - 召唤者泰利拉谈谈 - 他就在逐日者之岛的日尖塔里面。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8580,'zhCN','带20朵火焰花给奥格玛精神谷的蝙蝠骑士比雷凯基。' FROM `quest_template` WHERE `ID` = 8580 AND `LogDescription` IN ('把20份火焰花交给奥格瑞玛精神谷的蝙蝠骑士比雷凯基。','带20朵火焰花给奥格玛精神谷的蝙蝠骑士比雷凯基。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8582,'zhCN','带20朵紫莲花给奥格玛精神谷的药剂师耶泽尔。' FROM `quest_template` WHERE `ID` = 8582 AND `LogDescription` IN ('把20份紫莲花交给交给奥格瑞玛精神谷的药剂师耶泽尔。','带20朵紫莲花给奥格玛精神谷的药剂师耶泽尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8588,'zhCN','带10张重皮给奥格玛精神谷的剥皮师亚曼尼。' FROM `quest_template` WHERE `ID` = 8588 AND `LogDescription` IN ('把10块重皮交给奥格瑞玛精神谷的剥皮师亚曼尼。','带10张重皮给奥格玛精神谷的剥皮师亚曼尼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8590,'zhCN','带10张厚皮给奥格玛精神谷的乌玛拉中士。' FROM `quest_template` WHERE `ID` = 8590 AND `LogDescription` IN ('把10块厚皮交给奥格瑞玛精神谷的乌玛拉中士。','带10张厚皮给奥格玛精神谷的乌玛拉中士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8600,'zhCN','带10张硬甲皮给奥格玛精神谷的塞拉图斯。' FROM `quest_template` WHERE `ID` = 8600 AND `LogDescription` IN ('把10块硬甲皮交给奥格瑞玛精神谷的塞拉图斯。','带10张硬甲皮给奥格玛精神谷的塞拉图斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8609,'zhCN','带20个符文布绷带给奥格玛精神谷的尼根·陶蹄。' FROM `quest_template` WHERE `ID` = 8609 AND `LogDescription` IN ('把20卷符文布绷带交给奥格瑞玛精神谷的尼根·陶蹄。','带20个符文布绷带给奥格玛精神谷的尼根·陶蹄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8611,'zhCN','带20块瘦狼排给奥格玛精神谷的血卫士拉尔塔。' FROM `quest_template` WHERE `ID` = 8611 AND `LogDescription` IN ('把20块瘦狼排交给奥格瑞玛精神谷的血卫士拉尔塔。','带20块瘦狼排给奥格玛精神谷的血卫士拉尔塔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8613,'zhCN','带20条有斑点的黄尾鱼给奥格玛精神谷的渔夫林度。' FROM `quest_template` WHERE `ID` = 8613 AND `LogDescription` IN ('把20条斑点黄尾鱼交给奥格瑞玛精神谷的渔夫林度。','带20条有斑点的黄尾鱼给奥格玛精神谷的渔夫林度。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8615,'zhCN','带20条烤鲑鱼给奥格玛精神谷的图拉·利爪。' FROM `quest_template` WHERE `ID` = 8615 AND `LogDescription` IN ('把20份烤鲑鱼交给奥格瑞玛精神谷的图拉·利爪。','带20条烤鲑鱼给奥格玛精神谷的图拉·利爪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8625,'zhCN','把其拉命令腕轮、2个死亡塑像、5个岩石甲虫和5个青铜甲虫交给安其拉的安多葛斯。你必须首先在诺兹多姆的子嗣中达到中立声望才可以完成这个任务。' FROM `quest_template` WHERE `ID` = 8625 AND `LogDescription` IN ('把其拉命令腕轮、2个重生塑像、5个银质甲虫和5个象牙甲虫交给安其拉的安多葛斯。你必须首先在诺兹多姆的子嗣中达到中立声望才可以完成这个任务。','把其拉命令腕轮、2个死亡塑像、5个岩石甲虫和5个青铜甲虫交给安其拉的安多葛斯。你必须首先在诺兹多姆的子嗣中达到中立声望才可以完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8699,'zhCN','将1枚其拉将领戒指、2个碧蓝雕像、5个黄金甲虫和5个陶土甲虫交给唤风者耶萨德拉。' FROM `quest_template` WHERE `ID` = 8699 AND `LogDescription` IN ('将1枚其拉将领戒指、2个碧蓝雕像、5个黄金甲虫和5个陶土甲虫交给唤风者耶萨德拉。你必须在塞纳里奥议会中达到尊敬声望才能完成这个任务。','将1枚其拉将领戒指、2个碧蓝雕像、5个黄金甲虫和5个陶土甲虫交给唤风者耶萨德拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8701,'zhCN','将1枚其拉葬礼戒指、2个玛瑙雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。' FROM `quest_template` WHERE `ID` = 8701 AND `LogDescription` IN ('将1枚其拉典礼戒指、2个玛瑙雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。你必须在塞纳里奥议会中达到尊敬声望才能完成这个任务。','将1枚其拉葬礼戒指、2个玛瑙雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8702,'zhCN','将1枚其拉葬礼戒指、2个翠玉雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。' FROM `quest_template` WHERE `ID` = 8702 AND `LogDescription` IN ('将1枚其拉典礼戒指、2个翠玉雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。你必须在塞纳里奥议会中达到尊敬声望才能完成这个任务。','将1枚其拉葬礼戒指、2个翠玉雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8705,'zhCN','将1件其拉装饰刀柄、2个柔光雕像、5个青铜甲虫和5个象牙甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8705 AND `LogDescription` IN ('将1件其拉尖刺护裙、2个雪白雕像、5个水晶甲虫和5个岩石甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。','将1件其拉装饰刀柄、2个柔光雕像、5个青铜甲虫和5个象牙甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8707,'zhCN','将1件其拉装饰刀柄、2个黑曜石雕像、5个银质甲虫和5个白骨甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8707 AND `LogDescription` IN ('将1件其拉装饰护裙、2个黑曜石雕像、5个银质甲虫和5个白骨甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。','将1件其拉装饰刀柄、2个黑曜石雕像、5个银质甲虫和5个白骨甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8710,'zhCN','将1件其拉装饰刀柄、2个玛瑙雕像、5个黄金甲虫和5个陶土甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8710 AND `LogDescription` IN ('将1件其拉装饰护裙、2个玛瑙雕像、5个黄金甲虫和5个陶土甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。','将1件其拉装饰刀柄、2个玛瑙雕像、5个黄金甲虫和5个陶土甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8712,'zhCN','将1件其拉尖刺刀柄、2个碧蓝雕像、5个银质甲虫和5个白骨甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8712 AND `LogDescription` IN ('将1件其拉尖刺护裙、2个碧蓝雕像、5个银质甲虫和5个白骨甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。','将1件其拉尖刺刀柄、2个碧蓝雕像、5个银质甲虫和5个白骨甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8771,'zhCN','击杀30只亚什沙行者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 II才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8771 AND `LogDescription` IN ('击杀30只亚什沙行者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 II才能完成这个任务。','击杀30只亚什沙行者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 II才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8772,'zhCN','击杀30只佐拉守卫，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 VI才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8772 AND `LogDescription` IN ('击杀30只佐拉守卫，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 VI才能完成这个任务。','击杀30只佐拉守卫，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 VI才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8774,'zhCN','击杀30只雷戈伏击者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 VIII才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8774 AND `LogDescription` IN ('击杀30只雷戈伏击者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 VIII才能完成这个任务。','击杀30只雷戈伏击者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 VIII才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8776,'zhCN','击杀30只雷戈制奴者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 X才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8776 AND `LogDescription` IN ('击杀30只雷戈制奴者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 X才能完成这个任务。','击杀30只雷戈制奴者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 X才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8777,'zhCN','击杀30只雷戈掘洞者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 XI才能完成这个任务。' FROM `quest_template` WHERE `ID` = 8777 AND `LogDescription` IN ('击杀30只雷戈掘洞者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 XI才能完成这个任务。','击杀30只雷戈掘洞者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 XI才能完成这个任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8856,'zhCN','带4个纯水之球，4个特强抗毒药剂和4条烤鲑鱼带到希利苏斯给塞纳里奥城堡旅店的卡兰德拉斯。' FROM `quest_template` WHERE `ID` = 8856 AND `LogDescription` IN ('把4份纯水之球、4份特效抗毒药剂和4份烤鲑鱼交给希利苏斯塞纳里奥要塞的卡兰德拉斯。','带4个纯水之球，4个特强抗毒药剂和4条烤鲑鱼带到希利苏斯给塞纳里奥城堡旅店的卡兰德拉斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8892,'zhCN','杀死5名失心者暴徒和5名失心者无赖，然后向永歌森林的游侠戴戈利恩覆命。' FROM `quest_template` WHERE `ID` = 8892 AND `LogDescription` IN ('杀死5名失心者暴徒和5名失心者无赖，然后向永歌森林的游侠戴戈利恩复命。','杀死5名失心者暴徒和5名失心者无赖，然后向永歌森林的游侠戴戈利恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8894,'zhCN','杀死6只法力蛇和6只以太魔，然后向永歌森林达斯维瑟广场的看守者维林森覆命。' FROM `quest_template` WHERE `ID` = 8894 AND `LogDescription` IN ('杀死6只法力蛇和6只以太魔，然后向永歌森林达斯维瑟广场的看守者维林森复命。','杀死6只法力蛇和6只以太魔，然后向永歌森林达斯维瑟广场的看守者维林森覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8896,'zhCN','找到并杀死北部圣所的勘察员安维瓦德，再向永歌森林的艾尔顿·桑布兰德回报。' FROM `quest_template` WHERE `ID` = 8896 AND `LogDescription` IN ('找到并杀死位于北部圣殿中的Prospector Anvilward，向永歌森林中的Aeldon Sunbrand复命。','找到并杀死北部圣所的勘察员安维瓦德，再向永歌森林的艾尔顿·桑布兰德回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8949,'zhCN','在厄运之槌和黑石塔的食人魔身上收集25串食人魔珠串，然后回去向厄运之槌图书馆内的法尔林·树影覆命。' FROM `quest_template` WHERE `ID` = 8949 AND `LogDescription` IN ('在厄运之槌和黑石塔的食人魔身上收集25串食人魔珠串，然后回去向厄运之槌图书馆内的法尔林·树影复命。','在厄运之槌和黑石塔的食人魔身上收集25串食人魔珠串，然后回去向厄运之槌图书馆内的法尔林·树影覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8954,'zhCN','带上一双光铸战靴、一条光铸腿铠和一副光铸肩铠，回去向铁炉堡的德莉亚娜覆命。' FROM `quest_template` WHERE `ID` = 8954 AND `LogDescription` IN ('带上一双光铸战靴、一条光铸腿铠和一副光铸肩铠，回去向铁炉堡的德莉亚娜复命。','带上一双光铸战靴、一条光铸腿铠和一副光铸肩铠，回去向铁炉堡的德莉亚娜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8961,'zhCN','收集伊森迪奥斯的余炭、艾博希尔灰烬和灰烬公爵的残渣，并从银色黎明军需官那儿购买一只空火盆，然后将这些东西交给黑石山的不德利。' FROM `quest_template` WHERE `ID` = 8961 AND `LogDescription` IN ('收集伊森迪奥斯的余炭、艾博希尔灰烬和灰烬公爵的残渣，并从银色黎明军需官那儿购买一只空火盆，然后将这些东西交给黑石山的伯德雷。','收集伊森迪奥斯的余炭、艾博希尔灰烬和灰烬公爵的残渣，并从银色黎明军需官那儿购买一只空火盆，然后将这些东西交给黑石山的不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8965,'zhCN','拿到放逐者的灵魂灰烬，把它交给黑石山的不德利。' FROM `quest_template` WHERE `ID` = 8965 AND `LogDescription` IN ('拿到放逐者的灵魂灰烬，把它交给黑石山的伯德雷。','拿到放逐者的灵魂灰烬，把它交给黑石山的不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8967,'zhCN','使用召唤火盆召唤出伊萨利恩的灵魂，然后杀掉她。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给不德利。' FROM `quest_template` WHERE `ID` = 8967 AND `LogDescription` IN ('使用召唤火盆召唤出伊萨利恩的灵魂，然后杀掉她。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给伯德雷。','使用召唤火盆召唤出伊萨利恩的灵魂，然后杀掉她。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8969,'zhCN','使用召唤火盆召唤出库尔莫克的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给黑石山的不德利。' FROM `quest_template` WHERE `ID` = 8969 AND `LogDescription` IN ('使用召唤火盆召唤出库尔莫克的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给黑石山的伯德雷。','使用召唤火盆召唤出库尔莫克的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给黑石山的不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8970,'zhCN','前往尘泥沼泽的奥卡兹岛，从斯塔莎兹纳迦身上收集20份血藻，然后返回黑石山的不德利那儿。' FROM `quest_template` WHERE `ID` = 8970 AND `LogDescription` IN ('前往尘泥沼泽的奥卡兹岛，从斯塔莎兹纳迦身上收集20份血藻，然后返回黑石山的伯德雷那儿。','前往尘泥沼泽的奥卡兹岛，从斯塔莎兹纳迦身上收集20份血藻，然后返回黑石山的不德利那儿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8990,'zhCN','使用召唤火盆召唤出伊萨莉恩的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给不德利。' FROM `quest_template` WHERE `ID` = 8990 AND `LogDescription` IN ('使用召唤火盆召唤出伊萨莉恩的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给伯德雷。','使用召唤火盆召唤出伊萨莉恩的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8991,'zhCN','使用召唤火盆召唤出亚雷恩和索托斯的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给黑石山的不德利。' FROM `quest_template` WHERE `ID` = 8991 AND `LogDescription` IN ('使用召唤火盆召唤出亚雷恩和索托斯的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给黑石山的伯德雷。','使用召唤火盆召唤出亚雷恩和索托斯的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给黑石山的不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 8994,'zhCN','从黑石塔的兽人那儿收集40副黑石护腕，把它们和一瓶超级能量合剂一起交给黑石山的不德利。' FROM `quest_template` WHERE `ID` = 8994 AND `LogDescription` IN ('从黑石塔的兽人那儿收集40副黑石护腕，把它们和一瓶超级能量合剂一起交给黑石山的伯德雷。','从黑石塔的兽人那儿收集40副黑石护腕，把它们和一瓶超级能量合剂一起交给黑石山的不德利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9019,'zhCN','带上一双虔诚软鞋、一条虔诚长裙和一副虔诚衬肩，回去向奥格瑞玛的莫克瓦尔覆命。' FROM `quest_template` WHERE `ID` = 9019 AND `LogDescription` IN ('带上一双虔诚软鞋、一条虔诚长裙和一副虔诚衬肩，回去向奥格瑞玛的莫克瓦尔复命。','带上一双虔诚软鞋、一条虔诚长裙和一副虔诚衬肩，回去向奥格瑞玛的莫克瓦尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9052,'zhCN','收集一些血帽和格里什钉刺，然后向托尔瓦·寻路者覆命。' FROM `quest_template` WHERE `ID` = 9052 AND `LogDescription` IN ('收集一些血帽和格里什钉刺，然后向托尔瓦·寻路者复命。','收集一些血帽和格里什钉刺，然后向托尔瓦·寻路者覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9065,'zhCN','确定你摧毁了那座塔!' FROM `quest_template` WHERE `ID` = 9065 AND `LogDescription` IN ('确定你摧毁了那座塔！','确定你摧毁了那座塔!')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9067,'zhCN','购买一瓶日光陈酿、一些魔泉美味和一捆烟花，然后向永歌森林萨瑟利尔庄园的萨瑟利尔男爵覆命。' FROM `quest_template` WHERE `ID` = 9067 AND `LogDescription` IN ('购买一瓶日光陈酿、一些魔泉美味和一捆烟花，然后向永歌森林萨瑟利尔庄园的萨瑟利尔男爵复命。','购买一瓶日光陈酿、一些魔泉美味和一捆烟花，然后向永歌森林萨瑟利尔庄园的萨瑟利尔男爵覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9076,'zhCN','将奥尔达隆的头颅交给永歌森林阳帆港附近的维雷迪斯·雪晨。' FROM `quest_template` WHERE `ID` = 9076 AND `LogDescription` IN ('将奥尔达隆的徽记交给永歌森林阳帆港附近的维雷迪斯·雪晨。','将奥尔达隆的头颅交给永歌森林阳帆港附近的维雷迪斯·雪晨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9107,'zhCN','东瘟疫之地圣光之愿礼拜堂的施怒者麦特斯将为你制作瘟疫之心便鞋，只要你将下列物品带给他：1双被亵渎的便鞋，12个受战争破坏的布甲碎片，2块月布和3块熟化毛皮。' FROM `quest_template` WHERE `ID` = 9107 AND `LogDescription` IN ('如果你将1双被玷污的便鞋、12块布衣碎片、2张月布和3个熟化毛皮交给东瘟疫之地圣光之愿礼拜堂的愤怒者玛塔乌斯，他会为你制作一双瘟疫之心便鞋。','东瘟疫之地圣光之愿礼拜堂的施怒者麦特斯将为你制作瘟疫之心便鞋，只要你将下列物品带给他：1双被亵渎的便鞋，12个受战争破坏的布甲碎片，2块月布和3块熟化毛皮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9126,'zhCN','东瘟疫之地圣光之愿礼拜堂的洛汉要30个白骨碎片。' FROM `quest_template` WHERE `ID` = 9126 AND `LogDescription` IN ('东瘟疫之地圣光之愿礼拜堂的杀手洛汉要30块白骨碎片。','东瘟疫之地圣光之愿礼拜堂的洛汉要30个白骨碎片。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9133,'zhCN','租用飞行服务前往银月城，并将军需官雷米尔的货运清单交给银月城的萨斯雷·蓝空。' FROM `quest_template` WHERE `ID` = 9133 AND `LogDescription` IN ('租用飞行服务转至银月城，并将军需官雷米尔的货运清单交给银月城的萨斯雷·蓝空。','租用飞行服务前往银月城，并将军需官雷米尔的货运清单交给银月城的萨斯雷·蓝空。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9138,'zhCN','杀死10个蛛怪卫兵，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。' FROM `quest_template` WHERE `ID` = 9138 AND `LogDescription` IN ('杀死10个蛛怪卫兵，然后向幽魂之地塔奎林的奥术师范迪瑞尔复命。','杀死10个蛛怪卫兵，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9139,'zhCN','在金雾村消灭6个奎尔多雷鬼魂和4个奎尔多雷怨灵，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。' FROM `quest_template` WHERE `ID` = 9139 AND `LogDescription` IN ('在金雾村消灭6个奎尔多雷鬼魂和4个奎尔多雷怨灵，然后向幽魂之地塔奎林的奥术师范迪瑞尔复命。','在金雾村消灭6个奎尔多雷鬼魂和4个奎尔多雷怨灵，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9143,'zhCN','收集6只塞布索雷巨魔耳朵，把它们交给幽魂之地的游侠瓦兰娜。' FROM `quest_template` WHERE `ID` = 9143 AND `LogDescription` IN ('收集6个塞布索雷巨魔标记，把它们交给幽魂之地的游侠瓦兰娜。','收集6只塞布索雷巨魔耳朵，把它们交给幽魂之地的游侠瓦兰娜。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9150,'zhCN','魔导师戴伦尼斯要你前往塔奎林以西的月亮圣殿，从那里的奥术吞噬者和法力流窜者身上取回8份晶化法力精华。' FROM `quest_template` WHERE `ID` = 9150 AND `LogDescription` IN ('魔导师戴伦尼斯要你转至塔奎林以西的月亮圣殿，从那里的奥术吞噬者和法力流窜者身上取回8份晶化法力精华。','魔导师戴伦尼斯要你前往塔奎林以西的月亮圣殿，从那里的奥术吞噬者和法力流窜者身上取回8份晶化法力精华。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9153,'zhCN','查看你的地图找到受天谴军团攻击的区域。前往那里并击败附近的天谴军团以破坏一个亡域。带回10个他们的亡域之石给东瘟疫之地，圣光之愿礼拜堂的指挥官汤玛士·海勒瑞。' FROM `quest_template` WHERE `ID` = 9153 AND `LogDescription` IN ('在你的地图上寻找天灾入侵的地区。击败浮空城周围的天灾士兵，摧毁一处浮空城。将10块死灵石交给东瘟疫之地圣光之愿礼拜堂的指挥官托马斯·海勒拉。','查看你的地图找到受天谴军团攻击的区域。前往那里并击败附近的天谴军团以破坏一个亡域。带回10个他们的亡域之石给东瘟疫之地，圣光之愿礼拜堂的指挥官汤玛士·海勒瑞。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9154,'zhCN','将银色黎明召集令布告交给在东瘟疫之地圣光之愿礼拜堂的名册保管者。' FROM `quest_template` WHERE `ID` = 9154 AND `LogDescription` IN ('将征兵公告交给东瘟疫之地圣光之愿礼拜堂的名单登记员。','将银色黎明召集令布告交给在东瘟疫之地圣光之愿礼拜堂的名册保管者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9156,'zhCN','在幽魂之地搜寻并杀死纳克雷洛特和卢兹兰，将他们的头颅交给塔奎林的亡灵哨兵拉提尔换取奖励。' FROM `quest_template` WHERE `ID` = 9156 AND `LogDescription` IN ('在幽魂之地搜寻并杀死纳克雷洛特和卢兹兰，将他们的徽记交给塔奎林的亡灵哨兵拉提尔换取奖励。','在幽魂之地搜寻并杀死纳克雷洛特和卢兹兰，将他们的头颅交给塔奎林的亡灵哨兵拉提尔换取奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9161,'zhCN','前往幽魂之地的晨星之塔搜寻任何关于达尔坎的过去的线索。' FROM `quest_template` WHERE `ID` = 9161 AND `LogDescription` IN ('转至幽魂之地的晨星之塔搜寻任何关于达尔坎的过去的线索。','前往幽魂之地的晨星之塔搜寻任何关于达尔坎的过去的线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9163,'zhCN','窃取暗夜精灵计划表：安达洛斯、暗夜精灵计划表：安欧维恩和暗夜精灵计划表：监视辛多雷，然后向幽魂之地塔奎林的奥莉菲洛丝夫人覆命。' FROM `quest_template` WHERE `ID` = 9163 AND `LogDescription` IN ('窃取暗夜精灵计划表：安达洛斯、暗夜精灵计划表：安欧维恩和暗夜精灵计划表：监视辛多雷，然后向幽魂之地塔奎林的奥莉菲洛丝夫人复命。','窃取暗夜精灵计划表：安达洛斯、暗夜精灵计划表：安欧维恩和暗夜精灵计划表：监视辛多雷，然后向幽魂之地塔奎林的奥莉菲洛丝夫人覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9164,'zhCN','前往塔奎林，从药剂师雷兹特恩那儿拿到雷兹特恩的疗伤药膏，然后前往戴索姆，救治学徒瓦尼斯、药剂师恩尼斯和游侠维多兰。完成任务之后返回太阳圣殿找奥术师亚尼达领取奖励。' FROM `quest_template` WHERE `ID` = 9164 AND `LogDescription` IN ('转至塔奎林，从药剂师雷兹特恩那儿拿到雷兹特恩的疗伤药膏，然后转至戴索姆，救治学徒瓦尼斯、药剂师恩尼斯和游侠维多兰。完成任务之后返回太阳圣殿找奥术师亚尼达领取奖励。','前往塔奎林，从药剂师雷兹特恩那儿拿到雷兹特恩的疗伤药膏，然后前往戴索姆，救治学徒瓦尼斯、药剂师恩尼斯和游侠维多兰。完成任务之后返回太阳圣殿找奥术师亚尼达领取奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9167,'zhCN','进入戴索姆杀死达尔坎，将他的头颅交给幽魂之地太阳圣殿的魔导师坎迪瑞斯。' FROM `quest_template` WHERE `ID` = 9167 AND `LogDescription` IN ('进入戴索姆杀死达尔坎，将他的徽记交给幽魂之地太阳圣殿的魔导师坎迪瑞斯。','进入戴索姆杀死达尔坎，将他的头颅交给幽魂之地太阳圣殿的魔导师坎迪瑞斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9169,'zhCN','获取水晶控制宝珠，用它关闭安欧维恩的暗夜精灵月亮水晶，然后向幽魂之地安泰拉斯的魔导师塞拉斯托覆命。' FROM `quest_template` WHERE `ID` = 9169 AND `LogDescription` IN ('获取水晶控制宝珠，用它关闭安欧维恩的暗夜精灵月亮水晶，然后向幽魂之地安泰拉斯的魔导师塞拉斯托复命。','获取水晶控制宝珠，用它关闭安欧维恩的暗夜精灵月亮水晶，然后向幽魂之地安泰拉斯的魔导师塞拉斯托覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9170,'zhCN','魔导师伊东尼斯要你前往戴索姆杀死黑衣玛索菲特、欺诈者尤瑞恩、放血者鲍尔古斯和堕落者米尔杜兰，完成任务后回到幽魂之地的太阳圣殿向他覆命。' FROM `quest_template` WHERE `ID` = 9170 AND `LogDescription` IN ('魔导师伊东尼斯要你转至戴索姆杀死黑衣玛索菲特、欺诈者尤瑞恩、放血者鲍尔古斯和堕落者米尔杜兰，完成任务后回到幽魂之地的太阳圣殿向他复命。','魔导师伊东尼斯要你前往戴索姆杀死黑衣玛索菲特、欺诈者尤瑞恩、放血者鲍尔古斯和堕落者米尔杜兰，完成任务后回到幽魂之地的太阳圣殿向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9173,'zhCN','杀死8个戴索姆侍僧和8个堕落游侠，然后向塔奎林的高级执行官玛尔伦覆命。' FROM `quest_template` WHERE `ID` = 9173 AND `LogDescription` IN ('杀死8个戴索姆侍僧和8个堕落游侠，然后向塔奎林的高级执行官玛尔伦复命。','杀死8个戴索姆侍僧和8个堕落游侠，然后向塔奎林的高级执行官玛尔伦覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9174,'zhCN','格兰尼斯·月晨要你潜入日冕村东面的湖底，对海潮掌控祭坛使用你手中的一堆勋章。杀死你召唤出的元素生物阿奎艾森，然后向格兰尼斯覆命。' FROM `quest_template` WHERE `ID` = 9174 AND `LogDescription` IN ('格兰尼斯·月晨要你潜入日冕村东面的湖底，对海潮掌控祭坛使用你手中的一堆勋章。杀死你召唤出的元素生物阿奎艾森，然后向格兰尼斯复命。','格兰尼斯·月晨要你潜入日冕村东面的湖底，对海潮掌控祭坛使用你手中的一堆勋章。杀死你召唤出的元素生物阿奎艾森，然后向格兰尼斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9176,'zhCN','前往鲜血通灵塔和鬼嚎通灵塔寻找光芒之石和烈焰之石，然后向太阳圣殿的魔导师坎迪瑞斯覆命。' FROM `quest_template` WHERE `ID` = 9176 AND `LogDescription` IN ('转至鲜血通灵塔和鬼嚎通灵塔寻找光芒之石和烈焰之石，然后向太阳圣殿的魔导师坎迪瑞斯复命。','前往鲜血通灵塔和鬼嚎通灵塔寻找光芒之石和烈焰之石，然后向太阳圣殿的魔导师坎迪瑞斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9192,'zhCN','杀死8个黑爪豺狼人、6个黑爪食腐者和4个黑爪萨满祭司，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯覆命。' FROM `quest_template` WHERE `ID` = 9192 AND `LogDescription` IN ('杀死8个黑爪豺狼人、6个黑爪食腐者和4个黑爪萨满祭司，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯复命。','杀死8个黑爪豺狼人、6个黑爪食腐者和4个黑爪萨满祭司，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9193,'zhCN','调查阿曼尼墓穴并烧毁10具巨魔木乃伊残骸，然后向幽魂之地塔奎林的顾问瓦尔文覆命。' FROM `quest_template` WHERE `ID` = 9193 AND `LogDescription` IN ('调查阿曼尼墓穴并烧毁10具巨魔木乃伊残骸，然后向幽魂之地塔奎林的顾问瓦尔文复命。','调查阿曼尼墓穴并烧毁10具巨魔木乃伊残骸，然后向幽魂之地塔奎林的顾问瓦尔文覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9199,'zhCN','收集8个巨魔的邪符，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯覆命。' FROM `quest_template` WHERE `ID` = 9199 AND `LogDescription` IN ('收集8个巨魔的邪符，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯复命。','收集8个巨魔的邪符，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9214,'zhCN','收集3把猎头者战斧、3把暗影施法者钉锤、3只驭豹者之爪和3根妖术师法杖，然后向远行者营地的赫里奥斯中尉覆命。' FROM `quest_template` WHERE `ID` = 9214 AND `LogDescription` IN ('收集3把猎头者战斧、3把暗影施法者钉锤、3只驭豹者之爪和3根妖术师法杖，然后向远行者营地的赫里奥斯中尉复命。','收集3把猎头者战斧、3把暗影施法者钉锤、3只驭豹者之爪和3根妖术师法杖，然后向远行者营地的赫里奥斯中尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9220,'zhCN','前往戴索姆杀死5个达尔坎之眼、6个蛛怪百夫长和6个恸哭者，然后向幽魂之地太阳圣殿的魔导师伊东尼斯覆命。' FROM `quest_template` WHERE `ID` = 9220 AND `LogDescription` IN ('转至戴索姆杀死5个达尔坎之眼、6个蛛怪百夫长和6个恸哭者，然后向幽魂之地太阳圣殿的魔导师伊东尼斯复命。','前往戴索姆杀死5个达尔坎之眼、6个蛛怪百夫长和6个恸哭者，然后向幽魂之地太阳圣殿的魔导师伊东尼斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9252,'zhCN','杀死4个腐肢劫掠者和4个黑暗怨灵，然后向永歌森林晴风村的游侠萨蕾恩覆命。' FROM `quest_template` WHERE `ID` = 9252 AND `LogDescription` IN ('杀死4个腐肢劫掠者和4个黑暗怨灵，然后向永歌森林晴风村的游侠萨蕾恩复命。','杀死4个腐肢劫掠者和4个黑暗怨灵，然后向永歌森林晴风村的游侠萨蕾恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9258,'zhCN','前往永歌森林西南方的焦痕谷寻找拉莉亚娜·河风。' FROM `quest_template` WHERE `ID` = 9258 AND `LogDescription` IN ('转至永歌森林西南方的焦痕谷寻找拉莉亚娜·河风。','前往永歌森林西南方的焦痕谷寻找拉莉亚娜·河风。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9274,'zhCN','在附近的湖泊周围杀死8个复仇的幽灵和8个贪婪的幽灵，然后向远行者营地的游侠克雷安覆命。' FROM `quest_template` WHERE `ID` = 9274 AND `LogDescription` IN ('在附近的湖泊周围杀死8个复仇的幽灵和8个贪婪的幽灵，然后向远行者营地的游侠克雷安复命。','在附近的湖泊周围杀死8个复仇的幽灵和8个贪婪的幽灵，然后向远行者营地的游侠克雷安覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9275,'zhCN','前往塞布努瓦的巨魔营地，给他们的食物中投毒，然后向远行者营地的药剂师温努图斯覆命。' FROM `quest_template` WHERE `ID` = 9275 AND `LogDescription` IN ('转至塞布努瓦的巨魔营地，给他们的食物中投毒，然后向远行者营地的药剂师温努图斯复命。','前往塞布努瓦的巨魔营地，给他们的食物中投毒，然后向远行者营地的药剂师温努图斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9276,'zhCN','杀死8个暗松影法师和8个暗松猎头者，然后向远行者营地的远行者索兰娜覆命。' FROM `quest_template` WHERE `ID` = 9276 AND `LogDescription` IN ('杀死8个暗松影法师和8个暗松猎头者，然后向远行者营地的远行者索兰娜复命。','杀死8个暗松影法师和8个暗松猎头者，然后向远行者营地的远行者索兰娜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9277,'zhCN','杀死10个暗松驭豹者和10个暗松妖术师，然后向远行者营地的远行者索兰娜覆命。' FROM `quest_template` WHERE `ID` = 9277 AND `LogDescription` IN ('杀死10个暗松驭豹者和10个暗松妖术师，然后向远行者营地的远行者索兰娜复命。','杀死10个暗松驭豹者和10个暗松妖术师，然后向远行者营地的远行者索兰娜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9278,'zhCN','将安曼谷礼物兑奖券交给安曼谷失事地点船内的乔莱尔。' FROM `quest_template` WHERE `ID` = 9278 AND `LogDescription` IN ('将碧蓝岗哨礼品券交给碧蓝岗哨的亚埃雷尔。','将安曼谷礼物兑奖券交给安曼谷失事地点船内的乔莱尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9281,'zhCN','杀死10只巨型纺丝蜘蛛和10只鬼爪破坏者，然后向幽魂之地安迪尔林庄园的学徒沃尔伊覆命。' FROM `quest_template` WHERE `ID` = 9281 AND `LogDescription` IN ('杀死10只巨型纺丝蜘蛛和10只鬼爪破坏者，然后向幽魂之地安迪尔林庄园的学徒沃尔伊复命。','杀死10只巨型纺丝蜘蛛和10只鬼爪破坏者，然后向幽魂之地安迪尔林庄园的学徒沃尔伊覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9283,'zhCN','使用你的“纳鲁的赐福”这一能力拯救埃门谷中的任意一名德莱尼幸存者，然后向埃门谷坠毁点的扎尔杜覆命。' FROM `quest_template` WHERE `ID` = 9283 AND `LogDescription` IN ('使用你的“纳鲁的赐福”这一能力拯救埃门谷中的任意一名德莱尼幸存者，然后向埃门谷坠毁点的扎尔杜复命。','使用你的“纳鲁的赐福”这一能力拯救埃门谷中的任意一名德莱尼幸存者，然后向埃门谷坠毁点的扎尔杜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9294,'zhCN','将中和媒介散布在辐射能量水晶旁，然后向埃门谷坠毁点的植物学家塔蕾克丝覆命。' FROM `quest_template` WHERE `ID` = 9294 AND `LogDescription` IN ('将中和媒介散布在辐射能量水晶旁，然后向埃门谷坠毁点的植物学家塔蕾克丝复命。','将中和媒介散布在辐射能量水晶旁，然后向埃门谷坠毁点的植物学家塔蕾克丝覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9296,'zhCN','将暗淡的亡域之石送给某人。' FROM `quest_template` WHERE `ID` = 9296 AND `LogDescription` IN ('Deliver the Dim Necrotic Stone to SOMEONE.','将暗淡的亡域之石送给某人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9303,'zhCN','对6只木巢枭兽使用疫苗水晶，然后向埃门谷坠毁点的守备官奥达尔覆命。' FROM `quest_template` WHERE `ID` = 9303 AND `LogDescription` IN ('对6只木巢枭兽使用疫苗水晶，然后向埃门谷坠毁点的守备官奥达尔复命。','对6只木巢枭兽使用疫苗水晶，然后向埃门谷坠毁点的守备官奥达尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9305,'zhCN','收集4份发射器备用零件，然后向埃门谷坠毁点的技师沙娜安覆命。' FROM `quest_template` WHERE `ID` = 9305 AND `LogDescription` IN ('收集4份发射器备用零件，然后向埃门谷坠毁点的技师沙娜安复命。','收集4份发射器备用零件，然后向埃门谷坠毁点的技师沙娜安覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9306,'zhCN','和安曼谷失事地点的复仇者艾德谈谈。' FROM `quest_template` WHERE `ID` = 9306 AND `LogDescription` IN ('和埃门谷失事地点的复仇者艾德谈谈。','和安曼谷失事地点的复仇者艾德谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9307,'zhCN','杀死14个突变的枭兽，再回到安曼谷的失事地点找复仇者艾德。' FROM `quest_template` WHERE `ID` = 9307 AND `LogDescription` IN ('杀死14个突变的枭兽，再回到埃门谷的失事地点找复仇者艾德。','杀死14个突变的枭兽，再回到安曼谷的失事地点找复仇者艾德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9308,'zhCN','将血精灵护符带到安曼谷交给失事地点的复仇者艾德。' FROM `quest_template` WHERE `ID` = 9308 AND `LogDescription` IN ('将血精灵护符带到埃门谷交给失事地点的复仇者艾德。','将血精灵护符带到安曼谷交给失事地点的复仇者艾德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9315,'zhCN','杀死阿诺克苏塔，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。' FROM `quest_template` WHERE `ID` = 9315 AND `LogDescription` IN ('杀死阿诺克苏塔，然后向幽魂之地塔奎林的奥术师范迪瑞尔复命。','杀死阿诺克苏塔，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9328,'zhCN','将达尔坎的头颅交给银月城的洛瑟玛·塞隆。' FROM `quest_template` WHERE `ID` = 9328 AND `LogDescription` IN ('将达尔坎的徽记交给银月城的洛瑟玛·塞隆。','将达尔坎的头颅交给银月城的洛瑟玛·塞隆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9340,'zhCN','猎鹰岗哨的游侠队长维恩雷要你前往猎鹰岗哨以东的大裂隙，杀死8个石镰幼崽和3个石镰突击者。' FROM `quest_template` WHERE `ID` = 9340 AND `LogDescription` IN ('猎鹰岗哨的游侠队长维恩雷要你转至猎鹰岗哨以东的大裂隙，杀死8个石镰幼崽和3个石镰突击者。','猎鹰岗哨的游侠队长维恩雷要你前往猎鹰岗哨以东的大裂隙，杀死8个石镰幼崽和3个石镰突击者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9346,'zhCN','索尔玛的警备队长克朗克要你帮他从饥饿的地狱野猪那里弄到10个鼓起的地狱野猪尸体。' FROM `quest_template` WHERE `ID` = 9346 AND `LogDescription` IN ('萨尔玛的警备队长克朗克要你帮他从饥饿的地狱野猪那里弄到10个鼓起的地狱野猪尸体。','索尔玛的警备队长克朗克要你帮他从饥饿的地狱野猪那里弄到10个鼓起的地狱野猪尸体。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9347,'zhCN','将悸动的虚无行者精华带给索尔玛的马琥蓝·胖蹄。' FROM `quest_template` WHERE `ID` = 9347 AND `LogDescription` IN ('将悸动的虚无行者精华带给萨尔玛的马琥蓝·胖蹄。','将悸动的虚无行者精华带给索尔玛的马琥蓝·胖蹄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9352,'zhCN','前往鹰翼广场西南方的西部圣殿击败在那一带出现的入侵者，然后将你发现的情况汇报给魔网监护者薇兰妮亚。' FROM `quest_template` WHERE `ID` = 9352 AND `LogDescription` IN ('转至鹰翼广场西南方的西部圣殿击败在那一带出现的入侵者，然后将你发现的情况汇报给魔网监护者薇兰妮亚。','前往鹰翼广场西南方的西部圣殿击败在那一带出现的入侵者，然后将你发现的情况汇报给魔网监护者薇兰妮亚。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9354,'zhCN','从突变的裂蹄身上收集8块裂蹄皮和8个裂蹄腱。等你弄到了材料把它们带给荣誉堡的休夫利。' FROM `quest_template` WHERE `ID` = 9354 AND `LogDescription` IN ('杀死一些暴怒的裂蹄牛，收集8张裂蹄牛的皮和8根裂蹄牛的肌腱，将它们交给荣耀堡的哈姆菲。','从突变的裂蹄身上收集8块裂蹄皮和8个裂蹄腱。等你弄到了材料把它们带给荣誉堡的休夫利。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9355,'zhCN','杀死15只游荡的硬壳穿地虫，然后向荣耀堡的工头比格姆斯覆命。' FROM `quest_template` WHERE `ID` = 9355 AND `LogDescription` IN ('杀死15只游荡的硬壳穿地虫，然后向荣耀堡的工头比格姆斯复命。','杀死15只游荡的硬壳穿地虫，然后向荣耀堡的工头比格姆斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9364,'zhCN','对艾萨拉的恶鞭纳迦使用变形术，然后杀死几秒钟后出现的相似体。当你杀了50个相似体后，回去向大法师克希雷姆覆命。' FROM `quest_template` WHERE `ID` = 9364 AND `LogDescription` IN ('对艾萨拉的恶鞭纳迦使用变形术，然后杀死几秒钟后出现的相似体。当你杀了50个相似体后，回去向大法师克希雷姆复命。','对艾萨拉的恶鞭纳迦使用变形术，然后杀死几秒钟后出现的相似体。当你杀了50个相似体后，回去向大法师克希雷姆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9365,'zhCN','将暴风城烈焰交给$N。' FROM `quest_template` WHERE `ID` = 9365 AND `LogDescription` IN ('将暴风城烈焰交给(NAME)。','将暴风城烈焰交给$N。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9366,'zhCN','猎鹰岗哨的阴沉的利亚森要你前往阿茍纳之池，从恐惧魔身上收集6份邪血样本。' FROM `quest_template` WHERE `ID` = 9366 AND `LogDescription` IN ('猎鹰岗哨的阴沉的利亚森要你转至阿苟纳之池，从恐惧魔身上收集6份邪血样本。','猎鹰岗哨的阴沉的利亚森要你前往阿茍纳之池，从恐惧魔身上收集6份邪血样本。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9369,'zhCN','从附近的峡谷蛾身上收集8瓶蛾血，然后向埃门谷坠毁点的普罗尼图斯覆命。' FROM `quest_template` WHERE `ID` = 9369 AND `LogDescription` IN ('从附近的峡谷蛾身上收集8瓶蛾血，然后向埃门谷坠毁点的普罗尼图斯复命。','从附近的峡谷蛾身上收集8瓶蛾血，然后向埃门谷坠毁点的普罗尼图斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9370,'zhCN','前往阿茍纳之池，将信号宝石放置在阿茍纳祭坛附近，击败被召唤出来的德莱尼学者。完成任务后返回猎鹰岗哨，将信号宝石交还给阴沉的利亚森。' FROM `quest_template` WHERE `ID` = 9370 AND `LogDescription` IN ('转至阿苟纳之池，将信号宝石放置在阿苟纳祭坛附近，击败被召唤出来的德莱尼学者。完成任务后返回猎鹰岗哨，将信号宝石交还给阴沉的利亚森。','前往阿茍纳之池，将信号宝石放置在阿茍纳祭坛附近，击败被召唤出来的德莱尼学者。完成任务后返回猎鹰岗哨，将信号宝石交还给阴沉的利亚森。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9376,'zhCN','受伤的血精灵朝圣者在尘羽峡谷宿营时遭到了钢牙掠食者的袭击。前往那处营地寻找丢失的背包。' FROM `quest_template` WHERE `ID` = 9376 AND `LogDescription` IN ('受伤的血精灵朝圣者在尘羽峡谷宿营时遭到了钢牙掠食者的袭击。转至那处营地寻找丢失的背包。','受伤的血精灵朝圣者在尘羽峡谷宿营时遭到了钢牙掠食者的袭击。前往那处营地寻找丢失的背包。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9382,'zhCN','杀死15只刺毛裂蹄再回到特尔哈曼神庙的‘智者’阿曼那里。' FROM `quest_template` WHERE `ID` = 9382 AND `LogDescription` IN ('杀掉15个Bristlehide Clefthoof，向塔哈玛特神殿的Wise Amaan复命。','杀死15只刺毛裂蹄再回到特尔哈曼神庙的‘智者’阿曼那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9383,'zhCN','在失控的虚空行者受伤之后对其使用净化水晶，然后返回塔哈玛特神殿向艾尔萨娜覆命。' FROM `quest_template` WHERE `ID` = 9383 AND `LogDescription` IN ('在失控的虚空行者受伤之后对其使用净化水晶，然后返回塔哈玛特神殿向艾尔萨娜复命。','在失控的虚空行者受伤之后对其使用净化水晶，然后返回塔哈玛特神殿向艾尔萨娜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9394,'zhCN','前往永歌森林的达斯维瑟广场寻找看守者维林森。' FROM `quest_template` WHERE `ID` = 9394 AND `LogDescription` IN ('转至永歌森林的达斯维瑟广场寻找看守者维林森。','前往永歌森林的达斯维瑟广场寻找看守者维林森。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9408,'zhCN','和荣誉堡的军队指挥者达纳斯·托尔贝恩谈谈。' FROM `quest_template` WHERE `ID` = 9408 AND `LogDescription` IN ('与荣耀堡的远征军指挥官达纳斯·托尔贝恩谈一谈。','和荣誉堡的军队指挥者达纳斯·托尔贝恩谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9419,'zhCN','找到一份水晶尘，将其送到水晶尘萃取器那里，然后向佐拉虫巢外联盟营地的布鲁沃尔元帅覆命。' FROM `quest_template` WHERE `ID` = 9419 AND `LogDescription` IN ('找到一份水晶尘，将其送到水晶尘萃取器那里，然后向佐拉虫巢外联盟营地的布鲁沃尔元帅复命。','找到一份水晶尘，将其送到水晶尘萃取器那里，然后向佐拉虫巢外联盟营地的布鲁沃尔元帅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9422,'zhCN','找到一份水晶尘，将其送到水晶尘萃取器那里，然后向雷戈虫巢外部落营地的吉里卡将军覆命。' FROM `quest_template` WHERE `ID` = 9422 AND `LogDescription` IN ('找到一份水晶尘，将其送到水晶尘萃取器那里，然后向雷戈虫巢外部落营地的吉里卡将军复命。','找到一份水晶尘，将其送到水晶尘萃取器那里，然后向雷戈虫巢外部落营地的吉里卡将军覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9427,'zhCN','前往阿茍纳之池，对阿茍纳的尸体使用净化水瓶。当阿茍纳的精华被净化之后，回去向智者阿曼恩覆命。' FROM `quest_template` WHERE `ID` = 9427 AND `LogDescription` IN ('转至阿苟纳之池，对阿苟纳的尸体使用净化水瓶。当阿苟纳的精华被净化之后，回去向智者阿曼恩复命。','前往阿茍纳之池，对阿茍纳的尸体使用净化水瓶。当阿茍纳的精华被净化之后，回去向智者阿曼恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9433,'zhCN','在千针石林边界靠近萨兰纳尔的一处灌木从中找到隐蔽的控制台，并在那里控制机器助手3000型进入萨兰纳尔收集一份月亮井的水，然后把水交给白沙岗哨的维兹罗。' FROM `quest_template` WHERE `ID` = 9433 AND `LogDescription` IN ('在千针石林边界靠近萨兰纳尔的一处灌木丛中找到隐蔽的控制台，并在那里控制机器助手3000型进入萨兰纳尔收集一份月亮井的水，然后把水交给白沙岗哨的维兹罗。','在千针石林边界靠近萨兰纳尔的一处灌木从中找到隐蔽的控制台，并在那里控制机器助手3000型进入萨兰纳尔收集一份月亮井的水，然后把水交给白沙岗哨的维兹罗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9437,'zhCN','前往北点哨塔，从塞拉摩军队手中夺回黎明号的货物，搭救大副伊萨妮亚，然后返回蕨墙村向巴尔兰达·新星覆命。' FROM `quest_template` WHERE `ID` = 9437 AND `LogDescription` IN ('转至北点哨塔，从塞拉摩军队手中夺回黎明号的货物，搭救大副伊萨妮亚，然后返回蕨墙村向巴尔兰达·新星复命。','前往北点哨塔，从塞拉摩军队手中夺回黎明号的货物，搭救大副伊萨妮亚，然后返回蕨墙村向巴尔兰达·新星覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9438,'zhCN','前往奥格瑞玛，将纳兹格雷尔的来信交给萨尔。' FROM `quest_template` WHERE `ID` = 9438 AND `LogDescription` IN ('转至奥格瑞玛，将纳兹格雷尔的来信交给萨尔。','前往奥格瑞玛，将纳兹格雷尔的来信交给萨尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9439,'zhCN','从苦痛堡垒中夺回顾问的背包和顾问的细剑，然后向卡加斯的顾问萨洛法斯覆命。' FROM `quest_template` WHERE `ID` = 9439 AND `LogDescription` IN ('从苦痛堡垒中夺回顾问的背包和顾问的细剑，然后向卡加斯的顾问萨洛法斯复命。','从苦痛堡垒中夺回顾问的背包和顾问的细剑，然后向卡加斯的顾问萨洛法斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9440,'zhCN','将邪恶侵蚀的食物喂给被失落者捕获的猎物。然后将剩余的饲料带回去交给悲伤沼泽斯通纳德的瑟尔希·暗歌。' FROM `quest_template` WHERE `ID` = 9440 AND `LogDescription` IN ('将邪恶侵蚀的食物喂给被失落者捕获的猎物。然后将剩馀的饲料带回去交给悲伤沼泽斯通纳德的瑟尔希·暗歌。','将邪恶侵蚀的食物喂给被失落者捕获的猎物。然后将剩余的饲料带回去交给悲伤沼泽斯通纳德的瑟尔希·暗歌。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9444,'zhCN','亵渎乌瑟尔之墓，并向西瘟疫之地亡灵壁垒的麦拉·黎明之刃覆命。' FROM `quest_template` WHERE `ID` = 9444 AND `LogDescription` IN ('亵渎乌瑟尔之墓，并向西瘟疫之地亡灵壁垒的麦拉·黎明之刃复命。','亵渎乌瑟尔之墓，并向西瘟疫之地亡灵壁垒的麦拉·黎明之刃覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9446,'zhCN','护送学者特卢恩前往西瘟疫之地的乌瑟尔之墓，然后与西瘟疫之地寒风营地的高阶牧师玛多妮尔谈一谈。' FROM `quest_template` WHERE `ID` = 9446 AND `LogDescription` IN ('护送学者特卢恩转至西瘟疫之地的乌瑟尔之墓，然后与西瘟疫之地冰风岗的高阶牧师玛多妮尔谈一谈。','护送学者特卢恩前往西瘟疫之地的乌瑟尔之墓，然后与西瘟疫之地寒风营地的高阶牧师玛多妮尔谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9448,'zhCN','杀死3名被诅咒的失落者，然后向悲伤沼泽避难所的学者阿弗恩覆命。' FROM `quest_template` WHERE `ID` = 9448 AND `LogDescription` IN ('杀死3名被诅咒的失落者，然后向悲伤沼泽避难所的学者阿弗恩复命。','杀死3名被诅咒的失落者，然后向悲伤沼泽避难所的学者阿弗恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9450,'zhCN','杀死4个躁动的大地之灵，然后向埃门谷的元素圣谷中的峡谷之灵覆命。' FROM `quest_template` WHERE `ID` = 9450 AND `LogDescription` IN ('杀死4个躁动的大地之灵，然后向埃门谷的元素圣谷中的峡谷之灵复命。','杀死4个躁动的大地之灵，然后向埃门谷的元素圣谷中的峡谷之灵覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9462,'zhCN','到蓝谜岛和蓝色守望的塔奴蓝谈谈。' FROM `quest_template` WHERE `ID` = 9462 AND `LogDescription` IN ('与秘蓝岛上的碧蓝岗哨中的图伦谈一谈。','到蓝谜岛和蓝色守望的塔奴蓝谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9469,'zhCN','前往羽须的小屋，若他在家的话，拜访他；若他不在，那么调查一下他去了哪里。' FROM `quest_template` WHERE `ID` = 9469 AND `LogDescription` IN ('转至羽须的小屋，若他在家的话，拜访他；若他不在，那么调查一下他去了哪里。','前往羽须的小屋，若他在家的话，拜访他；若他不在，那么调查一下他去了哪里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9474,'zhCN','取得光明使者的印记，然后把它交给西瘟疫之地寒风营地的学者特卢恩。' FROM `quest_template` WHERE `ID` = 9474 AND `LogDescription` IN ('取得光明使者的印记，然后把它交给西瘟疫之地冰风岗的学者特卢恩。','取得光明使者的印记，然后把它交给西瘟疫之地寒风营地的学者特卢恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9475,'zhCN','收集5枚狮鹫卵，然后向鹰巢山的鲁雷斯大使覆命。' FROM `quest_template` WHERE `ID` = 9475 AND `LogDescription` IN ('收集5枚狮鹫卵，然后向鹰巢山的鲁雷斯大使复命。','收集5枚狮鹫卵，然后向鹰巢山的鲁雷斯大使覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9476,'zhCN','前往沙德拉洛一带寻找羽须的踪迹。' FROM `quest_template` WHERE `ID` = 9476 AND `LogDescription` IN ('转至沙德拉洛一带寻找羽须的踪迹。','前往沙德拉洛一带寻找羽须的踪迹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9484,'zhCN','使用驯兽棒驯服一只疯狂的龙鹰，然后向达恩·晨行者中尉覆命。' FROM `quest_template` WHERE `ID` = 9484 AND `LogDescription` IN ('使用驯兽棒驯服一只疯狂的龙鹰，然后向达恩·晨行者中尉复命。','使用驯兽棒驯服一只疯狂的龙鹰，然后向达恩·晨行者中尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9485,'zhCN','使用驯兽棒驯服一只迷雾蝠，然后向达恩·晨行者中尉覆命。' FROM `quest_template` WHERE `ID` = 9485 AND `LogDescription` IN ('使用驯兽棒驯服一只迷雾蝠，然后向达恩·晨行者中尉复命。','使用驯兽棒驯服一只迷雾蝠，然后向达恩·晨行者中尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9486,'zhCN','使用驯兽棒驯服一只老魔泉豹，然后向达恩·晨行者中尉覆命。' FROM `quest_template` WHERE `ID` = 9486 AND `LogDescription` IN ('使用驯兽棒驯服一只老魔泉豹，然后向达恩·晨行者中尉复命。','使用驯兽棒驯服一只老魔泉豹，然后向达恩·晨行者中尉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9491,'zhCN','前往阿曼尼墓穴取回陪葬的金戒指，然后向塔奎林的艾拉兰覆命。' FROM `quest_template` WHERE `ID` = 9491 AND `LogDescription` IN ('转至阿曼尼墓穴取回陪葬的金戒指，然后向塔奎林的艾拉兰复命。','前往阿曼尼墓穴取回陪葬的金戒指，然后向塔奎林的艾拉兰覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9508,'zhCN','将塔希恩的头颅交给秘血岛藏帆暗礁的阿奎欧斯。' FROM `quest_template` WHERE `ID` = 9508 AND `LogDescription` IN ('将塔希恩的徽记交给秘血岛藏帆暗礁的阿奎欧斯。','将塔希恩的头颅交给秘血岛藏帆暗礁的阿奎欧斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9516,'zhCN','杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷林歌神殿的守备官维达尔覆命。' FROM `quest_template` WHERE `ID` = 9516 AND `LogDescription` IN ('杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷林歌神殿的守备官维达尔复命。','杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷林歌神殿的守备官维达尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9522,'zhCN','杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷林歌神殿的守备官维达尔覆命。' FROM `quest_template` WHERE `ID` = 9522 AND `LogDescription` IN ('杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷林歌神殿的守备官维达尔复命。','杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷林歌神殿的守备官维达尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9531,'zhCN','秘蓝岛奥德修斯营地的海军上将奥德修斯要求你监视吉兹尔与叛徒的会面与谈话。$B$B确认叛徒的身份之后回去向他覆命。' FROM `quest_template` WHERE `ID` = 9531 AND `LogDescription` IN ('秘蓝岛奥德修斯营地的海军上将奥德修斯要求你监视吉兹尔与叛徒的会面与谈话。$B$B确认叛徒的身份之后回去向他复命。','秘蓝岛奥德修斯营地的海军上将奥德修斯要求你监视吉兹尔与叛徒的会面与谈话。$B$B确认叛徒的身份之后回去向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9534,'zhCN','杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷碎木岗哨的瓦鲁莎覆命。' FROM `quest_template` WHERE `ID` = 9534 AND `LogDescription` IN ('杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷碎木岗哨的瓦鲁莎复命。','杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷碎木岗哨的瓦鲁莎覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9536,'zhCN','杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷碎木岗哨的瓦鲁莎覆命。' FROM `quest_template` WHERE `ID` = 9536 AND `LogDescription` IN ('杀死戈加农和搜寻者迪亚索鲁斯。','杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷碎木岗哨的瓦鲁莎覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9544,'zhCN','在刺臂村中释放8名止松俘虏。完成任务之后回到碧蓝岗哨，找止松部族的阿鲁古覆命。' FROM `quest_template` WHERE `ID` = 9544 AND `LogDescription` IN ('在刺臂村中释放8名止松俘虏。完成任务之后回到碧蓝岗哨，找止松部族的阿鲁古复命。','在刺臂村中释放8名止松俘虏。完成任务之后回到碧蓝岗哨，找止松部族的阿鲁古覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9568,'zhCN','血色守望的复仇者艾乐希雅要你杀死10个纳兹维斯萨特，5个纳兹维斯盗贼，和5个纳兹维斯魔语。' FROM `quest_template` WHERE `ID` = 9568 AND `LogDescription` IN ('血色守望的复仇者艾蕾希亚要你杀死10个纳兹维斯萨特，5个纳兹维斯盗贼，和5个纳兹维斯魔语。','血色守望的复仇者艾乐希雅要你杀死10个纳兹维斯萨特，5个纳兹维斯盗贼，和5个纳兹维斯魔语。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9582,'zhCN','打开掠食者的牢笼，干掉死亡掠食者，然后向碧蓝岗哨的鲁安达覆命。' FROM `quest_template` WHERE `ID` = 9582 AND `LogDescription` IN ('打开掠食者的牢笼，干掉死亡掠食者，然后向碧蓝岗哨的鲁安达复命。','打开掠食者的牢笼，干掉死亡掠食者，然后向碧蓝岗哨的鲁安达覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9591,'zhCN','使用驯兽图腾驯化一只带刺的螃蟹，成功之后向女猎手凯拉·夜弓覆命。' FROM `quest_template` WHERE `ID` = 9591 AND `LogDescription` IN ('使用驯兽图腾驯化一只带刺的螃蟹，成功之后向女猎手凯拉·夜弓复命。','使用驯兽图腾驯化一只带刺的螃蟹，成功之后向女猎手凯拉·夜弓覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9592,'zhCN','使用驯兽图腾驯化一只巨型林地陆行鸟，成功之后向女猎手凯拉·夜弓覆命。' FROM `quest_template` WHERE `ID` = 9592 AND `LogDescription` IN ('使用驯兽图腾驯化一只巨型林地陆行鸟，成功之后向女猎手凯拉·夜弓复命。','使用驯兽图腾驯化一只巨型林地陆行鸟，成功之后向女猎手凯拉·夜弓覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9593,'zhCN','使用驯兽图腾驯化一只夜行豹，成功之后向女猎手凯拉·夜弓覆命。' FROM `quest_template` WHERE `ID` = 9593 AND `LogDescription` IN ('使用驯兽图腾驯化一只夜行豹，成功之后向女猎手凯拉·夜弓复命。','使用驯兽图腾驯化一只夜行豹，成功之后向女猎手凯拉·夜弓覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9599,'zhCN','和艾克索达的乔欧谈谈。' FROM `quest_template` WHERE `ID` = 9599 AND `LogDescription` IN ('和埃索达的乔欧谈谈。','和艾克索达的乔欧谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9600,'zhCN','约尔希望你利用生命符记复活一个年轻的熊怪萨满祭司，然后回去向她覆命。' FROM `quest_template` WHERE `ID` = 9600 AND `LogDescription` IN ('约尔希望你利用生命符记复活一个年轻的熊怪萨满祭司，然后回去向她复命。','约尔希望你利用生命符记复活一个年轻的熊怪萨满祭司，然后回去向她覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9618,'zhCN','将卡特斯·暗叶的报告带给银月城的赛蓝尼斯。' FROM `quest_template` WHERE `ID` = 9618 AND `LogDescription` IN ('将克尔图斯·暗叶的报告交给银月城的瑟兰尼斯。','将卡特斯·暗叶的报告带给银月城的赛蓝尼斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9623,'zhCN','碧蓝岗哨的大主教梅内莱厄斯要求你将主教的命令交给埃索达门外的象群管理者妥拉留斯。' FROM `quest_template` WHERE `ID` = 9623 AND `LogDescription` IN ('碧蓝岗哨的大主教梅内莱厄斯要求你将主教的命令交给埃索达门外的象群管理器妥拉留斯。','碧蓝岗哨的大主教梅内莱厄斯要求你将主教的命令交给埃索达门外的象群管理者妥拉留斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9625,'zhCN','与秘血岛的雷象管理者沃克汉谈一谈。' FROM `quest_template` WHERE `ID` = 9625 AND `LogDescription` IN ('与秘血岛的雷象管理器沃克汉谈一谈。','与秘血岛的雷象管理者沃克汉谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9627,'zhCN','回到银月城，向洛瑟玛·塞隆覆命。' FROM `quest_template` WHERE `ID` = 9627 AND `LogDescription` IN ('回到银月城，向洛瑟玛·塞隆复命。','回到银月城，向洛瑟玛·塞隆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9632,'zhCN','将介绍信交给女猎手凯拉·夜弓。' FROM `quest_template` WHERE `ID` = 9632 AND `LogDescription` IN ('将介绍信交给秘蓝岛的女猎手凯拉·夜弓。','将介绍信交给女猎手凯拉·夜弓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9634,'zhCN','杀掉10个秘血幼崽，然后向秘血岛凯希尔路口的雷象管理者沃克汉覆命。' FROM `quest_template` WHERE `ID` = 9634 AND `LogDescription` IN ('杀掉10个秘血幼崽，然后向秘血岛凯希尔路口的雷象管理器沃克汉复命。','杀掉10个秘血幼崽，然后向秘血岛凯希尔路口的雷象管理者沃克汉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9664,'zhCN','夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的白须大使覆命。' FROM `quest_template` WHERE `ID` = 9664 AND `LogDescription` IN ('夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的白须大使复命。','夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的白须大使覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9665,'zhCN','夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的高莫克大使覆命。' FROM `quest_template` WHERE `ID` = 9665 AND `LogDescription` IN ('夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的高莫克大使复命。','夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的高莫克大使覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9678,'zhCN','前往骑士领主布拉德瓦罗所描述的那座小岛，找到洞穴，并点亮火盆。当第一个试炼完成之后，向银月城的骑士领主布拉德瓦罗覆命。' FROM `quest_template` WHERE `ID` = 9678 AND `LogDescription` IN ('转至骑士领主布拉德瓦罗所描述的那座小岛，找到洞穴，并点亮火盆。当第一个试炼完成之后，向银月城的骑士领主布拉德瓦罗复命。','前往骑士领主布拉德瓦罗所描述的那座小岛，找到洞穴，并点亮火盆。当第一个试炼完成之后，向银月城的骑士领主布拉德瓦罗覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9684,'zhCN','用穆鲁的能量装满微光容器，然后向银月城的骑士领主布拉德瓦罗覆命。' FROM `quest_template` WHERE `ID` = 9684 AND `LogDescription` IN ('用血精灵魔导师身上的能量装满微光容器，然后向银月城的骑士领主布拉德瓦罗复命。','用穆鲁的能量装满微光容器，然后向银月城的骑士领主布拉德瓦罗覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9694,'zhCN','杀死10个炎鹰间谍，然后向秘血岗哨的守备官波鲁斯覆命。' FROM `quest_template` WHERE `ID` = 9694 AND `LogDescription` IN ('杀死10个炎鹰间谍，然后向秘血岗哨的守备官波鲁斯复命。','杀死10个炎鹰间谍，然后向秘血岗哨的守备官波鲁斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9700,'zhCN','前往太阳传送站杀死5个虚空畸能，然后向秘血岗哨的守备官波鲁斯覆命。' FROM `quest_template` WHERE `ID` = 9700 AND `LogDescription` IN ('转至太阳传送站杀死5个虚空畸能，然后向秘血岗哨的守备官波鲁斯复命。','前往太阳传送站杀死5个虚空畸能，然后向秘血岗哨的守备官波鲁斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9703,'zhCN','取回12箱医疗补给品，然后向秘血岗哨的守备官库卢斯覆命。' FROM `quest_template` WHERE `ID` = 9703 AND `LogDescription` IN ('取回12箱医疗补给品，然后向秘血岗哨的守备官库卢斯复命。','取回12箱医疗补给品，然后向秘血岗哨的守备官库卢斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9712,'zhCN','和骑士领主伯洛德瓦勒谈谈，学习如何召唤你的萨拉斯战马。' FROM `quest_template` WHERE `ID` = 9712 AND `LogDescription` IN ('与骑士领主布拉德瓦罗交谈，学习如何召唤你的萨拉斯战马。','和骑士领主伯洛德瓦勒谈谈，学习如何召唤你的萨拉斯战马。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9722,'zhCN','再和女公爵·莉雅淳谈谈以接受她的推荐。' FROM `quest_template` WHERE `ID` = 9722 AND `LogDescription` IN ('再次与索拉纳·血怒交谈，接受他对你的推荐。','再和女公爵·莉雅淳谈谈以接受她的推荐。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9731,'zhCN','前往毒蛇湖搜寻抽水泵的踪迹，然后向塞纳里奥庇护所的伊谢尔·风歌汇报你的发现。' FROM `quest_template` WHERE `ID` = 9731 AND `LogDescription` IN ('转至毒蛇湖搜寻抽水泵的踪迹，然后向塞纳里奥庇护所的伊谢尔·风歌汇报你的发现。','前往毒蛇湖搜寻抽水泵的踪迹，然后向塞纳里奥庇护所的伊谢尔·风歌汇报你的发现。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9734,'zhCN','回到赞格沼泽塞纳里奥避难所的伊斯欧·风咏那里。' FROM `quest_template` WHERE `ID` = 9734 AND `LogDescription` IN ('返回向赞加沼泽塞纳里奥庇护所的Ysiel复命。','回到赞格沼泽塞纳里奥避难所的伊斯欧·风咏那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9741,'zhCN','杀死12个虚空幼体，然后向秘血岗哨的守备官伊索姆覆命。' FROM `quest_template` WHERE `ID` = 9741 AND `LogDescription` IN ('杀死12个虚空幼体，然后向秘血岗哨的守备官伊索姆复命。','杀死12个虚空幼体，然后向秘血岗哨的守备官伊索姆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9746,'zhCN','杀死10个炎鹰火法师和10个炎鹰防御者，然后向秘血岗哨的守备官伊索姆覆命。' FROM `quest_template` WHERE `ID` = 9746 AND `LogDescription` IN ('杀死10个炎鹰火法师和10个炎鹰防御者，然后向秘血岗哨的守备官伊索姆复命。','杀死10个炎鹰火法师和10个炎鹰防御者，然后向秘血岗哨的守备官伊索姆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9747,'zhCN','塞纳里奥庇护所的伊卡因希望你前往暗泽村，杀死卡塔鲁、8个暗泽先知、6个暗泽巫医和6个暗泽神谕者。' FROM `quest_template` WHERE `ID` = 9747 AND `LogDescription` IN ('塞纳里奥庇护所的伊卡因希望你转至暗泽村，杀死卡塔鲁、8个暗泽先知、6个暗泽巫医和6个暗泽神谕者。','塞纳里奥庇护所的伊卡因希望你前往暗泽村，杀死卡塔鲁、8个暗泽先知、6个暗泽巫医和6个暗泽神谕者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9748,'zhCN','用水样瓶取回一份秘血岛水样，然后向秘血岗哨的守备官伊索姆覆命。' FROM `quest_template` WHERE `ID` = 9748 AND `LogDescription` IN ('用水样瓶取回一份秘血岛水样，然后向秘血岗哨的守备官伊索姆复命。','用水样瓶取回一份秘血岛水样，然后向秘血岗哨的守备官伊索姆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9756,'zhCN','与秘血岗哨的被抓住的炎鹰间谍交谈，了解炎鹰的相关信息。完成任务后向主教埃德门图斯覆命。' FROM `quest_template` WHERE `ID` = 9756 AND `LogDescription` IN ('与秘血岗哨的被抓住的炎鹰间谍交谈，了解炎鹰的相关信息。完成任务后向主教埃德门图斯复命。','与秘血岗哨的被抓住的炎鹰间谍交谈，了解炎鹰的相关信息。完成任务后向主教埃德门图斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9759,'zhCN','在爆破专家莱戈苏尝试摧毁矢量感应器的过程中保护他，并杀死希隆娜丝。完成任务后向秘血岗哨的主教埃德门图斯覆命。' FROM `quest_template` WHERE `ID` = 9759 AND `LogDescription` IN ('在爆破专家莱戈苏尝试摧毁矢量感应器的过程中保护他，并杀死希隆娜丝。完成任务后向秘血岗哨的主教埃德门图斯复命。','在爆破专家莱戈苏尝试摧毁矢量感应器的过程中保护他，并杀死希隆娜丝。完成任务后向秘血岗哨的主教埃德门图斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9761,'zhCN','杀死8个炎鹰破坏者和8个炎鹰侦察兵，然后向守备官营地的守备官考尔琳覆命。' FROM `quest_template` WHERE `ID` = 9761 AND `LogDescription` IN ('杀死8个炎鹰破坏者和8个炎鹰侦察兵，然后向守备官营地的守备官考尔琳复命。','杀死8个炎鹰破坏者和8个炎鹰侦察兵，然后向守备官营地的守备官考尔琳覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9771,'zhCN','搜寻斥候尤尔巴的下落。' FROM `quest_template` WHERE `ID` = 9771 AND `LogDescription` IN ('在赞加沼泽的死亡泥潭搜寻斥候尤尔巴的下落。','搜寻斥候尤尔巴的下落。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9775,'zhCN','将祖莱的报告交给萨布拉金的暗影猎手德恩加。' FROM `quest_template` WHERE `ID` = 9775 AND `LogDescription` IN ('将祖莱的报告交给赞加沼泽中萨布拉金的暗影猎手德恩加。','将祖莱的报告交给萨布拉金的暗影猎手德恩加。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9776,'zhCN','与奥雷柏尔营地的伊库提谈一谈。' FROM `quest_template` WHERE `ID` = 9776 AND `LogDescription` IN ('与赞加沼泽中奥雷柏尔营地的伊库提谈一谈。','与奥雷柏尔营地的伊库提谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9779,'zhCN','不断杀死炎鹰血精灵，直到你找到炎鹰信函，然后向秘血岗哨的守备官波鲁斯覆命。' FROM `quest_template` WHERE `ID` = 9779 AND `LogDescription` IN ('不断杀死炎鹰血精灵，直到你找到炎鹰信函，然后向秘血岗哨的守备官波鲁斯复命。','不断杀死炎鹰血精灵，直到你找到炎鹰信函，然后向秘血岗哨的守备官波鲁斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9781,'zhCN','杀死10只泥潭多头蛇，然后向泰雷多尔的海尔伦覆命。' FROM `quest_template` WHERE `ID` = 9781 AND `LogDescription` IN ('杀死10只泥潭多头蛇，然后向泰雷多尔的海尔伦复命。','杀死10只泥潭多头蛇，然后向泰雷多尔的海尔伦覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9791,'zhCN','杀掉10个沼牙撕裂者，然后向泰雷多尔的诺兰妮覆命。' FROM `quest_template` WHERE `ID` = 9791 AND `LogDescription` IN ('杀掉10个沼牙撕裂者，然后向泰雷多尔的诺兰妮复命。','杀掉10个沼牙撕裂者，然后向泰雷多尔的诺兰妮覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9799,'zhCN','采集3朵被污染的花朵，然后向埃门谷坠毁点的学徒维莎尔覆命。' FROM `quest_template` WHERE `ID` = 9799 AND `LogDescription` IN ('采集3朵被污染的花朵，然后向埃门谷坠毁点的学徒维莎尔复命。','采集3朵被污染的花朵，然后向埃门谷坠毁点的学徒维莎尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9810,'zhCN','纳葛兰，元素王座的元素师罗艾柏要你摧毁瓦吐森的污染精华和8个湖水元素。' FROM `quest_template` WHERE `ID` = 9810 AND `LogDescription` IN ('杀死瓦图苏的污染精华和8个湖水涌动者，然后向纳格兰元素王座的元素师鲁艾普复命。','纳葛兰，元素王座的元素师罗艾柏要你摧毁瓦吐森的污染精华和8个湖水元素。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9811,'zhCN','将达尔坎的头颅交给银月城的洛瑟玛·塞隆。' FROM `quest_template` WHERE `ID` = 9811 AND `LogDescription` IN ('将达尔坎的徽记交给银月城的洛瑟玛·塞隆。','将达尔坎的头颅交给银月城的洛瑟玛·塞隆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9819,'zhCN','纳葛兰，元素王座的葛尔道格要你去摧毁10个痛苦的大地之灵。' FROM `quest_template` WHERE `ID` = 9819 AND `LogDescription` IN ('纳格兰元素王座的戈达乌要你消灭10个被折磨的地灵。','纳葛兰，元素王座的葛尔道格要你去摧毁10个痛苦的大地之灵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9820,'zhCN','将格罗阿克的头颅交给萨布拉金的暗影猎手德恩加。' FROM `quest_template` WHERE `ID` = 9820 AND `LogDescription` IN ('将格罗阿克的徽记交给萨布拉金的暗影猎手德恩加。','将格罗阿克的头颅交给萨布拉金的暗影猎手德恩加。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9823,'zhCN','杀死戈尔费斯大王、10个安葛洛什殴斗者和10个安葛洛什食魂者，完成任务后向萨布拉金的暗影猎手德恩加覆命。' FROM `quest_template` WHERE `ID` = 9823 AND `LogDescription` IN ('杀死戈尔费斯大王、10个安葛洛什殴斗者和10个安葛洛什食魂者，完成任务后向萨布拉金的暗影猎手德恩加复命。','杀死戈尔费斯大王、10个安葛洛什殴斗者和10个安葛洛什食魂者，完成任务后向萨布拉金的暗影猎手德恩加覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9839,'zhCN','杀死戈尔费斯大王和10个安葛洛什殴斗者，完成任务后向奥雷柏尔营地的伊库提覆命。' FROM `quest_template` WHERE `ID` = 9839 AND `LogDescription` IN ('杀死戈尔费斯大王和10个安葛洛什殴斗者，完成任务后向奥雷柏尔营地的伊库提复命。','杀死戈尔费斯大王和10个安葛洛什殴斗者，完成任务后向奥雷柏尔营地的伊库提覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9841,'zhCN','杀死8个沼光抽血者，然后向萨布拉金的加巴林卡覆命。' FROM `quest_template` WHERE `ID` = 9841 AND `LogDescription` IN ('杀死8个沼光抽血者，然后向萨布拉金的加巴林卡复命。','杀死8个沼光抽血者，然后向萨布拉金的加巴林卡覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9847,'zhCN','前往博哈姆废墟，将蛮沼图腾插在台阶底部的地面上。然后返回萨布拉金，向先知亚尼迪汇报你的发现。' FROM `quest_template` WHERE `ID` = 9847 AND `LogDescription` IN ('转至博哈姆废墟，将蛮沼图腾插在台阶底部的地面上。然后返回萨布拉金，向先知亚尼迪汇报你的发现。','前往博哈姆废墟，将蛮沼图腾插在台阶底部的地面上。然后返回萨布拉金，向先知亚尼迪汇报你的发现。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9860,'zhCN','和达拉然陷坑郊区的大法师赛卓克谈谈。' FROM `quest_template` WHERE `ID` = 9860 AND `LogDescription` IN ('与达拉然巨坑外的大法师塞德瑞克谈一谈。','和达拉然陷坑郊区的大法师赛卓克谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9861,'zhCN','返回元素王座寻找某个会讲古卡林多语的人，将呼嚎之风交给他。' FROM `quest_template` WHERE `ID` = 9861 AND `LogDescription` IN ('返回元素王座寻找某个会讲古卡利姆多语的人，将呼嚎之风交给他。','返回元素王座寻找某个会讲古卡林多语的人，将呼嚎之风交给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9863,'zhCN','纳葛兰，卡拉达尔的先知可库许要你帮他带来10个黑暗之血塑像。' FROM `quest_template` WHERE `ID` = 9863 AND `LogDescription` IN ('将10个暗血神像交给纳格兰加拉达尔的先知古库斯。','纳葛兰，卡拉达尔的先知可库许要你帮他带来10个黑暗之血塑像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9865,'zhCN','杀死20个黑暗之血拾荒者以及10个黑暗之血劫掠者。' FROM `quest_template` WHERE `ID` = 9865 AND `LogDescription` IN ('消灭20个暗血清道夫和10个暗血掠夺者。','杀死20个黑暗之血拾荒者以及10个黑暗之血劫掠者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9876,'zhCN','伊谢尔·风歌要你前往盘牙水库，在入口附近搜寻塞纳里奥远征队德鲁伊的下落。' FROM `quest_template` WHERE `ID` = 9876 AND `LogDescription` IN ('伊谢尔·风歌要你转至赞加沼泽的盘牙水库，在入口附近搜寻塞纳里奥远征队德鲁伊的下落。','伊谢尔·风歌要你前往盘牙水库，在入口附近搜寻塞纳里奥远征队德鲁伊的下落。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9879,'zhCN','护送库雷尼俘虏逃离日泉岗哨，完成任务后返回塔拉，向阿雷克隆覆命。' FROM `quest_template` WHERE `ID` = 9879 AND `LogDescription` IN ('护送库雷尼俘虏逃离日泉岗哨，完成任务后返回塔拉，向阿雷克隆复命。','护送库雷尼俘虏逃离日泉岗哨，完成任务后返回塔拉，向阿雷克隆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9895,'zhCN','找到沼泽之鞭并杀死它，然后向塞纳里奥庇护所的莱森·月火覆命。' FROM `quest_template` WHERE `ID` = 9895 AND `LogDescription` IN ('找到沼泽之鞭并杀死它，然后向塞纳里奥庇护所的莱森·月火复命。','找到沼泽之鞭并杀死它，然后向塞纳里奥庇护所的莱森·月火覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9902,'zhCN','杀死恐爪，然后向奥雷柏尔营地的普尔鲁覆命。' FROM `quest_template` WHERE `ID` = 9902 AND `LogDescription` IN ('杀死恐爪，然后向奥雷柏尔营地的普尔鲁复命。','杀死恐爪，然后向奥雷柏尔营地的普尔鲁覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9903,'zhCN','杀死穆拉格什，然后向萨布拉金的苏尔加亚覆命。' FROM `quest_template` WHERE `ID` = 9903 AND `LogDescription` IN ('杀死穆拉格什，然后向萨布拉金的苏尔加亚复命。','杀死穆拉格什，然后向萨布拉金的苏尔加亚覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9904,'zhCN','杀死恐爪，然后向萨布拉金的苏尔加亚覆命。' FROM `quest_template` WHERE `ID` = 9904 AND `LogDescription` IN ('杀死恐爪，然后向萨布拉金的苏尔加亚复命。','杀死恐爪，然后向萨布拉金的苏尔加亚覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9905,'zhCN','找到穆拉格什并杀死他，然后返回奥雷柏尔营地向玛克图覆命。' FROM `quest_template` WHERE `ID` = 9905 AND `LogDescription` IN ('找到穆拉格什并杀死他，然后返回奥雷柏尔营地向玛克图复命。','找到穆拉格什并杀死他，然后返回奥雷柏尔营地向玛克图覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9906,'zhCN','纳葛兰，卡拉达尔的乔林·亡眼要你杀死8个石拳粉碎者和8个石拳秘法师。' FROM `quest_template` WHERE `ID` = 9906 AND `LogDescription` IN ('纳格兰加拉达尔的约林·死眼要你杀死8个石拳打击者和8个石拳秘术师。','纳葛兰，卡拉达尔的乔林·亡眼要你杀死8个石拳粉碎者和8个石拳秘法师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9923,'zhCN','找到石拳钥匙，解救考尔奇，然后向塔拉的阿雷克隆覆命。' FROM `quest_template` WHERE `ID` = 9923 AND `LogDescription` IN ('找到石拳钥匙，解救考尔奇，然后向塔拉的阿雷克隆复命。','找到石拳钥匙，解救考尔奇，然后向塔拉的阿雷克隆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9931,'zhCN','燃烧之剑氏族废墟的‘剑刃’兰崔索要你将10个吉尔索洛旌旗插在狞笑骷髅氏族废墟的战槌巨魔尸体上。$B$B交回未使用的吉尔索洛旌旗。' FROM `quest_template` WHERE `ID` = 9931 AND `LogDescription` IN ('纳格兰火刃废墟的兰特瑞索·火刃要你杀入嘲颅废墟，将10面基尔索罗军旗插在战槌食人魔的尸体上。$B$B将没有用完的基尔索罗军旗还给兰特瑞索。','燃烧之剑氏族废墟的‘剑刃’兰崔索要你将10个吉尔索洛旌旗插在狞笑骷髅氏族废墟的战槌巨魔尸体上。$B$B交回未使用的吉尔索洛旌旗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9933,'zhCN','将火刃的议和礼物交给塔拉的阿雷克隆。' FROM `quest_template` WHERE `ID` = 9933 AND `LogDescription` IN ('将火刃的议和礼物交给纳格兰的塔拉的阿雷克隆。','将火刃的议和礼物交给塔拉的阿雷克隆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9943,'zhCN','带着你发现的消息回到艾兰里堡垒找萨德尔。' FROM `quest_template` WHERE `ID` = 9943 AND `LogDescription` IN ('将你的发现回报给奥蕾莉亚要塞的萨德尔。','带着你发现的消息回到艾兰里堡垒找萨德尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9945,'zhCN','纳葛兰，玛格哈利队伍的长老优儿利要你去杀死8个战槌蛮卒和8个战槌术士。' FROM `quest_template` WHERE `ID` = 9945 AND `LogDescription` IN ('纳格兰玛格汉车队的长者尤尔雷要求你杀死8个战槌蛮兵和8个战槌术士。','纳葛兰，玛格哈利队伍的长老优儿利要你去杀死8个战槌蛮卒和8个战槌术士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9947,'zhCN','带着你发现的消息回到碎石堡找瑞克格。' FROM `quest_template` WHERE `ID` = 9947 AND `LogDescription` IN ('将你的发现回报给裂石堡的瑞克格。','带着你发现的消息回到碎石堡找瑞克格。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9948,'zhCN','纳葛兰，玛格哈利队伍的长老昂古力斯要你释放5名玛格哈囚犯。' FROM `quest_template` WHERE `ID` = 9948 AND `LogDescription` IN ('纳格兰玛格汉车队的长者安格雷兹要求你去释放5个玛格汉俘虏。','纳葛兰，玛格哈利队伍的长老昂古力斯要你释放5名玛格哈囚犯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9949,'zhCN','将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给艾兰里堡垒的安达尔欧。' FROM `quest_template` WHERE `ID` = 9949 AND `LogDescription` IN ('将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给奥蕾莉亚要塞的安达尔欧。','将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给艾兰里堡垒的安达尔欧。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9950,'zhCN','将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给碎石堡的库尔卡拓克。' FROM `quest_template` WHERE `ID` = 9950 AND `LogDescription` IN ('将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给裂石堡的库尔卡拓克。','将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给碎石堡的库尔卡拓克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9955,'zhCN','夺得考瓦尔的钥匙，将考尔奇从牢笼中释放出来，完成任务后返回塔拉向阿雷克隆覆命。' FROM `quest_template` WHERE `ID` = 9955 AND `LogDescription` IN ('夺得考瓦尔的钥匙，将考尔奇从牢笼中释放出来，完成任务后返回塔拉向阿雷克隆复命。','夺得考瓦尔的钥匙，将考尔奇从牢笼中释放出来，完成任务后返回塔拉向阿雷克隆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9968,'zhCN','收集4份巨蛾样本和4份邪恶巨蛾样本，然后向塞纳里奥树林外的缚地者塔弗格伦覆命。' FROM `quest_template` WHERE `ID` = 9968 AND `LogDescription` IN ('收集4份巨蛾样本和4份邪恶巨蛾样本，然后向泰罗卡森林中塞纳里奥树林外的缚地者塔弗格伦复命。','收集4份巨蛾样本和4份邪恶巨蛾样本，然后向塞纳里奥树林外的缚地者塔弗格伦覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9971,'zhCN','调查破碎者的尸体旁的奇怪物体，看看究竟是什么在滋扰塞纳里奥树林，然后向塞纳里奥树林外的缚地者塔弗格伦覆命。' FROM `quest_template` WHERE `ID` = 9971 AND `LogDescription` IN ('调查破碎者的尸体旁的奇怪物体，看看究竟是什么在滋扰塞纳里奥树林，然后向塞纳里奥树林外的缚地者塔弗格伦复命。','调查破碎者的尸体旁的奇怪物体，看看究竟是什么在滋扰塞纳里奥树林，然后向塞纳里奥树林外的缚地者塔弗格伦覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9975,'zhCN','在守护通往迷雾撒拉斯之路的图腾旁使用可可瑞克的护符，再和勘察员波莫罗谈话。' FROM `quest_template` WHERE `ID` = 9975 AND `LogDescription` IN ('在通向沙拉斯鸦巢的道路周围的图腾附近使用库库雷克的护符，然后与勘测员巴莫拉尔谈一谈。','在守护通往迷雾撒拉斯之路的图腾旁使用可可瑞克的护符，再和勘察员波莫罗谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9976,'zhCN','在守护通往迷雾撒拉斯之路的图腾旁使用可可瑞克的护符，再和监视者诺达克谈话。' FROM `quest_template` WHERE `ID` = 9976 AND `LogDescription` IN ('在通向沙拉斯鸦巢的道路周围的图腾附近使用库库雷克的护符，然后与斥候努达克谈一谈。','在守护通往迷雾撒拉斯之路的图腾旁使用可可瑞克的护符，再和监视者诺达克谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9980,'zhCN','前往迷雾撒拉斯，杀了卢安卡，再释放迪罗姆。完成任务后再向艾兰里堡垒的戴娜·甘迺迪女士回报。' FROM `quest_template` WHERE `ID` = 9980 AND `LogDescription` IN ('前往迷雾撒拉斯，杀了卢安卡，再释放迪罗姆。完成任务后再向奥蕾莉亚要塞的戴娜·甘乃迪女士回报。','前往迷雾撒拉斯，杀了卢安卡，再释放迪罗姆。完成任务后再向艾兰里堡垒的戴娜·甘迺迪女士回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 9981,'zhCN','前往迷雾撒拉斯，杀了卢安卡，再释放杜葛尔。完成任务后再向碎石堡的瑞克格回报。' FROM `quest_template` WHERE `ID` = 9981 AND `LogDescription` IN ('前往迷雾撒拉斯，杀了卢安卡，再释放杜葛尔。完成任务后再向裂石堡的罗卡格回报。','前往迷雾撒拉斯，杀了卢安卡，再释放杜葛尔。完成任务后再向碎石堡的瑞克格回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10002,'zhCN','找到莉塞蕾·火纹并杀掉她，然后向塞洛莉娅·影衣覆命。' FROM `quest_template` WHERE `ID` = 10002 AND `LogDescription` IN ('找到莉塞蕾·火纹并杀掉她，然后向塞洛莉娅·影衣复命。','找到莉塞蕾·火纹并杀掉她，然后向塞洛莉娅·影衣覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10003,'zhCN','找到莉塞蕾·火纹并杀掉她，然后向追踪者凯德覆命。' FROM `quest_template` WHERE `ID` = 10003 AND `LogDescription` IN ('找到莉塞蕾·火纹并杀掉她，然后向追踪者凯德复命。','找到莉塞蕾·火纹并杀掉她，然后向追踪者凯德覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10007,'zhCN','杀死10名噬骨蹂躏者和6名噬骨碎脊者，然后向塞洛莉娅·影衣覆命。' FROM `quest_template` WHERE `ID` = 10007 AND `LogDescription` IN ('杀死10名噬骨蹂躏者和6名噬骨碎脊者，然后向塞洛莉娅·影衣复命。','杀死10名噬骨蹂躏者和6名噬骨碎脊者，然后向塞洛莉娅·影衣覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10012,'zhCN','将邪兽人的计划交给奥蕾莉亚要塞的波尔泰姆。' FROM `quest_template` WHERE `ID` = 10012 AND `LogDescription` IN ('将邪兽人的计划交给泰罗卡森林中奥蕾莉亚要塞的波尔泰姆。','将邪兽人的计划交给奥蕾莉亚要塞的波尔泰姆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10013,'zhCN','将邪兽人的计划交给裂石堡的罗卡格。' FROM `quest_template` WHERE `ID` = 10013 AND `LogDescription` IN ('将邪兽人的计划交给泰罗卡森林中裂石堡的罗卡格。','将邪兽人的计划交给裂石堡的罗卡格。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10027,'zhCN','杀死10只迁跃跟踪者，然后向裂石堡的玛鲁卡兹覆命。' FROM `quest_template` WHERE `ID` = 10027 AND `LogDescription` IN ('杀死10只迁跃跟踪者，然后向裂石堡的库加托克复命。','杀死10只迁跃跟踪者，然后向裂石堡的玛鲁卡兹覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10047,'zhCN','在荣耀之路上使用德莱尼圣水净化8个被践踏的骷髅，然后返回荣耀堡向位面占卜者克雷夫覆命。' FROM `quest_template` WHERE `ID` = 10047 AND `LogDescription` IN ('在荣耀之路上使用德莱尼圣水净化8个被践踏的骷髅，然后返回荣耀堡向位面占卜者克雷夫复命。','在荣耀之路上使用德莱尼圣水净化8个被践踏的骷髅，然后返回荣耀堡向位面占卜者克雷夫覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10050,'zhCN','荣耀堡卫兵维斯洛要你前往南边的远征军物资库，杀死12个步兵的阴魂、10个巫师的阴魂和5个骑士的阴魂。' FROM `quest_template` WHERE `ID` = 10050 AND `LogDescription` IN ('荣耀堡卫兵维斯洛要你转至南边的远征军物资库，杀死12个步兵的阴魂、10个巫师的阴魂和5个骑士的阴魂。','荣耀堡卫兵维斯洛要你前往南边的远征军物资库，杀死12个步兵的阴魂、10个巫师的阴魂和5个骑士的阴魂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10057,'zhCN','击败大法师辛托尔和塔沃斯少校的鬼魂，然后向荣耀堡西北部哨塔的荣耀堡卫兵维斯洛覆命。' FROM `quest_template` WHERE `ID` = 10057 AND `LogDescription` IN ('击败大法师辛托尔和塔沃斯少校的鬼魂，然后向荣耀堡西北部哨塔的荣耀堡卫兵维斯洛复命。','击败大法师辛托尔和塔沃斯少校的鬼魂，然后向荣耀堡西北部哨塔的荣耀堡卫兵维斯洛覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10065,'zhCN','杀掉10个被激怒的掠食者，然后向守备官营地的斥候约莉覆命。' FROM `quest_template` WHERE `ID` = 10065 AND `LogDescription` IN ('杀掉10个被激怒的掠食者，然后向守备官营地的斥候约莉复命。','杀掉10个被激怒的掠食者，然后向守备官营地的斥候约莉覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10066,'zhCN','杀掉8只变异的纠结者，然后向守备官营地的守备官考尔琳覆命。' FROM `quest_template` WHERE `ID` = 10066 AND `LogDescription` IN ('杀掉8只变异的纠结者，然后向守备官营地的守备官考尔琳复命。','杀掉8只变异的纠结者，然后向守备官营地的守备官考尔琳覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10067,'zhCN','除掉6个污秽的水之魂，然后向守备官营地的守备官考尔琳覆命。' FROM `quest_template` WHERE `ID` = 10067 AND `LogDescription` IN ('除掉6个污秽的水之魂，然后向守备官营地的守备官考尔琳复命。','除掉6个污秽的水之魂，然后向守备官营地的守备官考尔琳覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10079,'zhCN','杀死12个甘尔葛工兵，然后向工头比格姆斯覆命。' FROM `quest_template` WHERE `ID` = 10079 AND `LogDescription` IN ('杀死12个甘尔葛工兵，然后向工头比格姆斯复命。','杀死12个甘尔葛工兵，然后向工头比格姆斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10096,'zhCN','杀死10个沼泽掘泥者和10个沼泽潜伏者，然后向塞纳里奥庇护所的劳兰娜·萨维尔覆命。' FROM `quest_template` WHERE `ID` = 10096 AND `LogDescription` IN ('杀死10个沼泽掘泥者和10个沼泽潜伏者，然后向塞纳里奥庇护所的劳兰娜·萨维尔复命。','杀死10个沼泽掘泥者和10个沼泽潜伏者，然后向塞纳里奥庇护所的劳兰娜·萨维尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10099,'zhCN','进入荣耀堡的地下矿洞，找到并杀死兹克拉，然后向工头比格姆斯覆命。' FROM `quest_template` WHERE `ID` = 10099 AND `LogDescription` IN ('进入荣耀堡的地下矿洞，找到并杀死兹克拉，然后向工头比格姆斯复命。','进入荣耀堡的地下矿洞，找到并杀死兹克拉，然后向工头比格姆斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10100,'zhCN','找到并杀掉索尔玛底下的矿坑里的乌尔卡斯，然后向工头瑞丝坎兹回报。' FROM `quest_template` WHERE `ID` = 10100 AND `LogDescription` IN ('找到萨尔玛矿井中的乌尔卡斯，杀掉他。然后返回向工头拉泽克拉兹复命。','找到并杀掉索尔玛底下的矿坑里的乌尔卡斯，然后向工头瑞丝坎兹回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10121,'zhCN','前往萨尔玛以东的补给车队，与斯古尔·碎颅者中士谈一谈。' FROM `quest_template` WHERE `ID` = 10121 AND `LogDescription` IN ('转至萨尔玛以东的补给车队，与斯古尔·碎颅者中士谈一谈。','前往萨尔玛以东的补给车队，与斯古尔·碎颅者中士谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10124,'zhCN','前往机甲残骸，向前线指挥官托尔克报到。' FROM `quest_template` WHERE `ID` = 10124 AND `LogDescription` IN ('转至机甲残骸，向前线指挥官托尔克报到。','前往机甲残骸，向前线指挥官托尔克报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10164,'zhCN','奥金顿奥金尼地穴外的奥德里姆斯宗父要你进入奥金尼地穴，消灭大主教玛拉达尔。' FROM `quest_template` WHERE `ID` = 10164 AND `LogDescription` IN ('奥金顿奥金尼地穴外的奥德里姆斯宗父要你进入奥金尼地穴，消灭大大主教玛拉达尔。','奥金顿奥金尼地穴外的奥德里姆斯宗父要你进入奥金尼地穴，消灭大主教玛拉达尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10175,'zhCN','前往奥格瑞玛，将盖亚安祖母的口信告诉萨尔。' FROM `quest_template` WHERE `ID` = 10175 AND `LogDescription` IN ('转至奥格瑞玛，将盖亚安祖母的口信告诉萨尔。','前往奥格瑞玛，将盖亚安祖母的口信告诉萨尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10185,'zhCN','杀死10个法师杀手和10个法力搜寻者，然后向肯瑞瓦村的管理者戴沃斯覆命。' FROM `quest_template` WHERE `ID` = 10185 AND `LogDescription` IN ('杀死10个法师杀手和10个法力搜寻者，然后向肯瑞瓦村的管理器戴沃斯复命。','杀死10个法师杀手和10个法力搜寻者，然后向肯瑞瓦村的管理者戴沃斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10220,'zhCN','莫迪巴要求你前往断背岗哨以西的远征军物资库，击败12个步兵的阴魂、8个骑士的阴魂和6个巫师的阴魂。' FROM `quest_template` WHERE `ID` = 10220 AND `LogDescription` IN ('莫迪巴要求你转至断背岗哨以西的远征军物资库，击败12个步兵的阴魂、8个骑士的阴魂和6个巫师的阴魂。','莫迪巴要求你前往断背岗哨以西的远征军物资库，击败12个步兵的阴魂、8个骑士的阴魂和6个巫师的阴魂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10238,'zhCN','从邪兽人的营地中救出曼尼、莫恩和雅克，然后返回萨尔玛西北方的矿洞，向工头拉泽克拉兹覆命。' FROM `quest_template` WHERE `ID` = 10238 AND `LogDescription` IN ('从邪兽人的营地中救出曼尼、莫恩和雅克，然后返回萨尔玛西北方的矿洞，向工头拉泽克拉兹复命。','从邪兽人的营地中救出曼尼、莫恩和雅克，然后返回萨尔玛西北方的矿洞，向工头拉泽克拉兹覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10239,'zhCN','肯瑞瓦村的巫师上尉莫尔兰要你前往法力熔炉：库鲁恩，取回10块能量隔离器。' FROM `quest_template` WHERE `ID` = 10239 AND `LogDescription` IN ('肯瑞瓦村的巫师上尉莫尔兰要你转至法力熔炉：库鲁恩，取回10块能量隔离器。','肯瑞瓦村的巫师上尉莫尔兰要你前往法力熔炉：库鲁恩，取回10块能量隔离器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10250,'zhCN','在联盟战旗附近吹响顽强战斗号角。然后杀死乌尔特拉克，并向断背岗哨的史学家奥尔森覆命。' FROM `quest_template` WHERE `ID` = 10250 AND `LogDescription` IN ('在联盟战旗附近吹响顽强战斗号角。然后杀死乌尔特拉克，并向断背岗哨的史学家奥尔森复命。','在联盟战旗附近吹响顽强战斗号角。然后杀死乌尔特拉克，并向断背岗哨的史学家奥尔森覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10259,'zhCN','杀死6个入侵的恶魔卫士，然后向银色使者普罗维尔覆命。' FROM `quest_template` WHERE `ID` = 10259 AND `LogDescription` IN ('杀死6个入侵的恶魔卫士，然后向银色使者普罗维尔复命。','杀死6个入侵的恶魔卫士，然后向银色使者普罗维尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10272,'zhCN','收集15枚虚空龙卵，然后向苍穹之脊的泰莉和乔拉德覆命。' FROM `quest_template` WHERE `ID` = 10272 AND `LogDescription` IN ('收集15枚虚空龙卵，然后向苍穹之脊的泰莉和乔拉德复命。','收集15枚虚空龙卵，然后向苍穹之脊的泰莉和乔拉德覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10273,'zhCN','与星界商人玛里德谈一谈，诱使他离开商栈。杀死玛里德后向苍穹之脊的泰莉和乔拉德覆命。' FROM `quest_template` WHERE `ID` = 10273 AND `LogDescription` IN ('与星界商人玛里德谈一谈，诱使他离开商栈。杀死玛里德后向苍穹之脊的泰莉和乔拉德复命。','与星界商人玛里德谈一谈，诱使他离开商栈。杀死玛里德后向苍穹之脊的泰莉和乔拉德覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10274,'zhCN','前往苍穹之脊的南端，使用蓝龙的挑战激怒维拉库。击败他后向苍穹之脊的泰莉和乔拉德覆命。' FROM `quest_template` WHERE `ID` = 10274 AND `LogDescription` IN ('转至苍穹之脊的南端，使用蓝龙的挑战激怒维拉库。击败他后向苍穹之脊的泰莉和乔拉德复命。','前往苍穹之脊的南端，使用蓝龙的挑战激怒维拉库。击败他后向苍穹之脊的泰莉和乔拉德覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10285,'zhCN','返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆覆命。' FROM `quest_template` WHERE `ID` = 10285 AND `LogDescription` IN ('返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆复命。','返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10294,'zhCN','前往虚空山脉杀死当地的生物。收集40块虚空山脉灵魂碎片，把它们交给断背岗哨的疯狂的欧加斯。' FROM `quest_template` WHERE `ID` = 10294 AND `LogDescription` IN ('转至虚空山脉杀死当地的生物。收集40块虚空山脉灵魂碎片，把它们交给断背岗哨的疯狂的欧加斯。','前往虚空山脉杀死当地的生物。收集40块虚空山脉灵魂碎片，把它们交给断背岗哨的疯狂的欧加斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10296,'zhCN','深入时光之穴，前往正在发生黑暗之门开启这一历史事件的黑色沼泽，与萨艾特谈一谈。' FROM `quest_template` WHERE `ID` = 10296 AND `LogDescription` IN ('深入时光之穴，转至正在发生黑暗之门开启这一历史事件的黑色沼泽，与萨艾特谈一谈。','深入时光之穴，前往正在发生黑暗之门开启这一历史事件的黑色沼泽，与萨艾特谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10297,'zhCN','时光之穴黑色沼泽的萨艾特要求你保护麦迪文，直到他成功开启黑暗之门。$B$B任务完成后向萨艾特覆命。' FROM `quest_template` WHERE `ID` = 10297 AND `LogDescription` IN ('时光之穴黑色沼泽的萨艾特要求你保护麦迪文，直到他成功开启黑暗之门。$B$B任务完成后向萨艾特复命。','时光之穴黑色沼泽的萨艾特要求你保护麦迪文，直到他成功开启黑暗之门。$B$B任务完成后向萨艾特覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10298,'zhCN','返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆覆命。' FROM `quest_template` WHERE `ID` = 10298 AND `LogDescription` IN ('返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆复命。','返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10300,'zhCN','从恩卡特废墟的鬼魂身上收集4块无暇的水晶碎片，将它们交给52区的拉文德维尔。' FROM `quest_template` WHERE `ID` = 10300 AND `LogDescription` IN ('从恩卡特废墟的鬼魂身上收集4块无瑕的水晶碎片，将它们交给52区的拉文德维尔。','从恩卡特废墟的鬼魂身上收集4块无暇的水晶碎片，将它们交给52区的拉文德维尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10302,'zhCN','杀死8个暴躁的变异体，然后向埃门谷坠毁点的植物学家塔蕾克丝覆命。' FROM `quest_template` WHERE `ID` = 10302 AND `LogDescription` IN ('杀死8个暴躁的变异体，然后向埃门谷坠毁点的植物学家塔蕾克丝复命。','杀死8个暴躁的变异体，然后向埃门谷坠毁点的植物学家塔蕾克丝覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10303,'zhCN','杀死10个血精灵斥候，然后向埃门谷暗影山的图兰覆命。' FROM `quest_template` WHERE `ID` = 10303 AND `LogDescription` IN ('杀死10个血精灵斥候，然后向埃门谷暗影山的图兰复命。','杀死10个血精灵斥候，然后向埃门谷暗影山的图兰覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10312,'zhCN','从肯瑞瓦村的城镇大厅中取回肯瑞瓦名册，将它交给管理者戴沃斯。' FROM `quest_template` WHERE `ID` = 10312 AND `LogDescription` IN ('从肯瑞瓦村的城镇大厅中取回肯瑞瓦名册，将它交给管理器戴沃斯。','从肯瑞瓦村的城镇大厅中取回肯瑞瓦名册，将它交给管理者戴沃斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10314,'zhCN','从肯瑞瓦村礼拜堂广场中扭曲的幽灵身上收集10份令人厌恶的残留物，将它们交给管理者戴沃斯。' FROM `quest_template` WHERE `ID` = 10314 AND `LogDescription` IN ('从肯瑞瓦村礼拜堂广场中扭曲的幽灵身上收集10份令人厌恶的残留物，将它们交给管理器戴沃斯。','从肯瑞瓦村礼拜堂广场中扭曲的幽灵身上收集10份令人厌恶的残留物，将它们交给管理者戴沃斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10334,'zhCN','在肯瑞瓦村礼拜堂小丘附近的农田中找到贝希。' FROM `quest_template` WHERE `ID` = 10334 AND `LogDescription` IN ('在虚空风暴肯瑞瓦村礼拜堂小丘附近的农田中找到贝希。','在肯瑞瓦村礼拜堂小丘附近的农田中找到贝希。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10340,'zhCN','前线指挥官金斯顿要求你与空军指挥官达比利交谈，搭乘狮鹫前往破碎岗哨，并向鲁恩托格·蛮锤报告。' FROM `quest_template` WHERE `ID` = 10340 AND `LogDescription` IN ('前线指挥官金斯顿要求你与空军指挥官达比利交谈，搭乘狮鹫转至破碎岗哨，并向鲁恩托格·蛮锤报告。','前线指挥官金斯顿要求你与空军指挥官达比利交谈，搭乘狮鹫前往破碎岗哨，并向鲁恩托格·蛮锤报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10348,'zhCN','收集15株像牙铃笼草，然后向中央圆顶哨站的玛尔达德覆命。' FROM `quest_template` WHERE `ID` = 10348 AND `LogDescription` IN ('收集15株象牙铃笼草，然后向中央圆顶哨站的玛尔达德复命。','收集15株像牙铃笼草，然后向中央圆顶哨站的玛尔达德覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10368,'zhCN','搭救被囚禁在沙纳尔废墟的抚风者莫洛德、召火者阿库鲁和唤水者埃伊兰。完成任务后向纳拉杜覆命。' FROM `quest_template` WHERE `ID` = 10368 AND `LogDescription` IN ('搭救被囚禁在沙纳尔废墟的抚风者莫洛德、召火者阿库鲁和唤水者埃伊兰。完成任务后向纳拉杜复命。','搭救被囚禁在沙纳尔废墟的抚风者莫洛德、召火者阿库鲁和唤水者埃伊兰。完成任务后向纳拉杜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10369,'zhCN','对无情的阿尔泽斯使用残冠长者法杖，趁阿尔泽斯失去力量时杀死他。完成任务后向沙纳尔废墟的纳拉杜覆命。' FROM `quest_template` WHERE `ID` = 10369 AND `LogDescription` IN ('对无情的阿尔泽斯使用残冠长者法杖，趁阿尔泽斯失去力量时杀死他。完成任务后向沙纳尔废墟的纳拉杜复命。','对无情的阿尔泽斯使用残冠长者法杖，趁阿尔泽斯失去力量时杀死他。完成任务后向沙纳尔废墟的纳拉杜覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10371,'zhCN','与犹鲁斯·麦酒谈话。' FROM `quest_template` WHERE `ID` = 10371 AND `LogDescription` IN ('与赤脊山湖畔镇的犹鲁斯·麦酒谈一谈。','与犹鲁斯·麦酒谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10373,'zhCN','找到指挥官阿胥拉姆·瓦罗菲斯特。他的大本营位于奥特兰克山脉以北的冰风岗。' FROM `quest_template` WHERE `ID` = 10373 AND `LogDescription` IN ('找到指挥官阿什拉姆·瓦罗菲斯特。他的大本营位于奥特兰克山脉以北的冰风岗。','找到指挥官阿胥拉姆·瓦罗菲斯特。他的大本营位于奥特兰克山脉以北的冰风岗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10374,'zhCN','找到高级执行官德灵顿。他将自己的大本营建在提里斯法林地和幽暗城以东的亡灵壁垒。' FROM `quest_template` WHERE `ID` = 10374 AND `LogDescription` IN ('找到高级执行官德灵顿。他将自己的大本营建在提瑞斯法林地和幽暗城以东的亡灵壁垒。','找到高级执行官德灵顿。他将自己的大本营建在提里斯法林地和幽暗城以东的亡灵壁垒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10390,'zhCN','萨尔玛的纳兹格雷尔命令你攻击铸魔营地：暴虐，杀死10个甘尔葛仆从，然后将剃刀电锯的头颅带回去交给纳兹格雷尔。' FROM `quest_template` WHERE `ID` = 10390 AND `LogDescription` IN ('萨尔玛的纳兹格雷尔命令你攻击铸魔营地：暴虐，杀死10个甘尔葛仆从，然后将剃刀电锯的徽记带回去交给纳兹格雷尔。','萨尔玛的纳兹格雷尔命令你攻击铸魔营地：暴虐，杀死10个甘尔葛仆从，然后将剃刀电锯的头颅带回去交给纳兹格雷尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10394,'zhCN','杀掉铸魔营地：暴虐的剃刀电锯和10个甘尔葛仆从，然后返回荣耀岗哨向巴洛克元帅覆命。' FROM `quest_template` WHERE `ID` = 10394 AND `LogDescription` IN ('杀掉铸魔营地：暴虐的剃刀电锯和10个甘尔葛仆从，然后返回荣耀岗哨向巴洛克元帅复命。','杀掉铸魔营地：暴虐的剃刀电锯和10个甘尔葛仆从，然后返回荣耀岗哨向巴洛克元帅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10399,'zhCN','在阿茍纳之池杀掉10个恐惧魔，然后向荣耀堡的位面占卜者克雷夫覆命。' FROM `quest_template` WHERE `ID` = 10399 AND `LogDescription` IN ('在阿苟纳之池杀掉10个恐惧魔，然后向荣耀堡的位面占卜者克雷夫复命。','在阿茍纳之池杀掉10个恐惧魔，然后向荣耀堡的位面占卜者克雷夫覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10406,'zhCN','复仇军前沿基地中的复仇军发射器 - 塞塔所投射出来的指挥官阿米尔的影像要你护送维序派爆破师前往法力熔炉：乌提斯的管道，并在他破坏时保护他的安全。' FROM `quest_template` WHERE `ID` = 10406 AND `LogDescription` IN ('复仇军前沿基地中的复仇军发射器 - 塞塔所投射出来的指挥官阿米尔的影像要你护送维序派爆破师转至法力熔炉：乌提斯的管道，并在他破坏时保护他的安全。','复仇军前沿基地中的复仇军发射器 - 塞塔所投射出来的指挥官阿米尔的影像要你护送维序派爆破师前往法力熔炉：乌提斯的管道，并在他破坏时保护他的安全。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10474,'zhCN','当你的流沙之鳞声望值到达崇拜之后带着你的永恒指环给在时光之穴的索芮朵蜜。' FROM `quest_template` WHERE `ID` = 10474 AND `LogDescription` IN ('当你在流沙之鳞中的声望达到崇拜后，将永恒之戒交给时空之穴的索莉多米。','当你的流沙之鳞声望值到达崇拜之后带着你的永恒指环给在时光之穴的索芮朵蜜。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10482,'zhCN','杀死20个噬骨兽人，然后向荣耀堡的阿曼蒂覆命。' FROM `quest_template` WHERE `ID` = 10482 AND `LogDescription` IN ('杀死20个噬骨兽人，然后向荣耀堡的阿曼蒂复命。','杀死20个噬骨兽人，然后向荣耀堡的阿曼蒂覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10494,'zhCN','将元素之索以及一双元素护手带给铁炉堡的德莉娜。' FROM `quest_template` WHERE `ID` = 10494 AND `LogDescription` IN ('将一条元素腰带和一副元素护手交给铁炉堡的德莉亚娜。','将元素之索以及一双元素护手带给铁炉堡的德莉娜。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10495,'zhCN','将光铸腰带和一双光铸护手给奥格玛的莫克瓦。' FROM `quest_template` WHERE `ID` = 10495 AND `LogDescription` IN ('将一条光铸腰带和一副光铸护手交给奥格瑞玛的莫克瓦尔。','将光铸腰带和一双光铸护手给奥格玛的莫克瓦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10498,'zhCN','将你的元素头巾和元素外衣交给德莉娜。' FROM `quest_template` WHERE `ID` = 10498 AND `LogDescription` IN ('将你的元素罩帽与元素外衣交给德莉亚娜。','将你的元素头巾和元素外衣交给德莉娜。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10499,'zhCN','将你的光铸头盔和光铸胸甲交给莫克瓦。' FROM `quest_template` WHERE `ID` = 10499 AND `LogDescription` IN ('将你的光铸头盔与光铸胸甲交给莫克瓦尔。','将你的光铸头盔和光铸胸甲交给莫克瓦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10500,'zhCN','和奥格玛精神谷的督军格尔库克交谈。' FROM `quest_template` WHERE `ID` = 10500 AND `LogDescription` IN ('和奥格瑞玛精神谷的督军格尔库克谈一谈。','和奥格玛精神谷的督军格尔库克交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10501,'zhCN','和铁炉堡军事区的战场元帅斯诺·落雪交谈。' FROM `quest_template` WHERE `ID` = 10501 AND `LogDescription` IN ('和铁炉堡军事区的大元帅斯诺·落雪谈一谈。','和铁炉堡军事区的战场元帅斯诺·落雪交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10511,'zhCN','希尔瓦纳的伯格瑞姆·硬锤要求你帮他收集11桶血槌烈酒。' FROM `quest_template` WHERE `ID` = 10511 AND `LogDescription` IN ('收集11桶血槌烈酒。','希尔瓦纳的伯格瑞姆·硬锤要求你帮他收集11桶血槌烈酒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10513,'zhCN','前往库斯卡水池北边的破碎岩床寻找欧鲁诺克·裂心。' FROM `quest_template` WHERE `ID` = 10513 AND `LogDescription` IN ('转至库斯卡水池北边的破碎岩床寻找欧鲁诺克·裂心。','前往库斯卡水池北边的破碎岩床寻找欧鲁诺克·裂心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10516,'zhCN','夺回守备官乌里恩之剑和守备官乌里恩之盾，将它们交给刀塔要塞的守备官乌里恩。' FROM `quest_template` WHERE `ID` = 10516 AND `LogDescription` IN ('夺回守备官乌里恩之剑和守备官乌里恩之盾。','夺回守备官乌里恩之剑和守备官乌里恩之盾，将它们交给刀塔要塞的守备官乌里恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10525,'zhCN','利用炽热灵魂碎块将你的灵魂转变为指引你方向的幻像。当你找到最后一个雷神圣物的位置后，与雷神要塞的洛克加·血握谈一谈。' FROM `quest_template` WHERE `ID` = 10525 AND `LogDescription` IN ('利用炽热灵魂碎块将你的灵魂转变为指引你方向的幻像。找到最后一个雷神圣物的位置。','利用炽热灵魂碎块将你的灵魂转变为指引你方向的幻像。当你找到最后一个雷神圣物的位置后，与雷神要塞的洛克加·血握谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10529,'zhCN','与远行者居所的晨奔中尉谈谈。' FROM `quest_template` WHERE `ID` = 10529 AND `LogDescription` IN ('与永歌森林中远行者居所的达恩·晨行者中尉谈一谈。','与远行者居所的晨奔中尉谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10530,'zhCN','与远行者居所的晨奔中尉谈谈。' FROM `quest_template` WHERE `ID` = 10530 AND `LogDescription` IN ('与永歌森林中远行者居所的达恩·晨行者中尉谈一谈。','与远行者居所的晨奔中尉谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10531,'zhCN','进攻矿坑、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅覆命。' FROM `quest_template` WHERE `ID` = 10531 AND `LogDescription` IN ('进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅复命。','进攻矿坑、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10532,'zhCN','进入阿拉希盆地，获得一箱阿拉希资源木箱，然后将它交给落锤镇的亡灵哨兵莫提斯。' FROM `quest_template` WHERE `ID` = 10532 AND `LogDescription` IN ('进入阿拉希盆地，获得一箱阿拉希资源箱，然后将它交给落锤镇的亡灵哨兵莫提斯。','进入阿拉希盆地，获得一箱阿拉希资源木箱，然后将它交给落锤镇的亡灵哨兵莫提斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10535,'zhCN','你拿到资源了!干得好!我会把这些资源送到我们的军需官那里，然后让他迅速把它们分配给我们的军队。$B$B谢谢你，<玩家>。事实上，不断地完成这样的任务将是获得最终胜利的关键要素。' FROM `quest_template` WHERE `ID` = 10535 AND `LogDescription` IN ('获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。','你拿到资源了!干得好!我会把这些资源送到我们的军需官那里，然后让他迅速把它们分配给我们的军队。$B$B谢谢你，<玩家>。事实上，不断地完成这样的任务将是获得最终胜利的关键要素。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10539,'zhCN','艾克索达的希德摩斯要你去见他。' FROM `quest_template` WHERE `ID` = 10539 AND `LogDescription` IN ('埃索达的凯德莫斯要你回去与他会面。','艾克索达的希德摩斯要你去见他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10548,'zhCN','从塞布提拉或是塞布努瓦的某个箱子中取出考古学家的头颅，然后向塔奎林的艾拉兰覆命。' FROM `quest_template` WHERE `ID` = 10548 AND `LogDescription` IN ('从塞布提拉或是塞布努瓦的某个箱子中取出考古学家的徽记，然后向塔奎林的艾拉兰复命。','从塞布提拉或是塞布努瓦的某个箱子中取出考古学家的头颅，然后向塔奎林的艾拉兰覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10549,'zhCN','安宁地的依兰儿要你从札布泰拉还有札布诺瓦其中的一个箱子取得考古学家的皱缩头颅。' FROM `quest_template` WHERE `ID` = 10549 AND `LogDescription` IN ('塔奎林的依兰儿要你从札布泰拉还有札布诺瓦其中的一个箱子取得考古学家的皱缩头颅。','安宁地的依兰儿要你从札布泰拉还有札布诺瓦其中的一个箱子取得考古学家的皱缩头颅。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10555,'zhCN','收集18片拉什鸦人的羽毛，然后阅读放置在拉什鸦巢顶部的拉什鸦巢宝典。' FROM `quest_template` WHERE `ID` = 10555 AND `LogDescription` IN ('收集18片拉什鸦人的羽毛。','收集18片拉什鸦人的羽毛，然后阅读放置在拉什鸦巢顶部的拉什鸦巢宝典。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10556,'zhCN','在拉什鸦巢法阵使用一把羽毛，在卡利鸟的灵魂消失前返回希尔瓦纳，向达兰妮尔覆命。' FROM `quest_template` WHERE `ID` = 10556 AND `LogDescription` IN ('在拉什鸦巢法阵使用一把羽毛。','在拉什鸦巢法阵使用一把羽毛，在卡利鸟的灵魂消失前返回希尔瓦纳，向达兰妮尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10557,'zhCN','与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。' FROM `quest_template` WHERE `ID` = 10557 AND `LogDescription` IN ('与拉雷·萨普纳波谈一谈，并使用风动电容器。','与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10564,'zhCN','站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向蛮锤要塞的空军指挥官努埃恩覆命。' FROM `quest_template` WHERE `ID` = 10564 AND `LogDescription` IN ('站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向蛮锤要塞的空军指挥官努埃恩复命。','站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向蛮锤要塞的空军指挥官努埃恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10565,'zhCN','在维克鸦巢法阵使用维克鸦巢水晶，然后将充能的维克鸦巢水晶交给莫克纳萨村的德尔托克。' FROM `quest_template` WHERE `ID` = 10565 AND `LogDescription` IN ('在维克鸦巢法阵使用维克鸦巢水晶，来制造充能的维克鸦巢水晶。','在维克鸦巢法阵使用维克鸦巢水晶，然后将充能的维克鸦巢水晶交给莫克纳萨村的德尔托克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10573,'zhCN','前往死亡熔炉哨塔向伊万·蛮翼报到。' FROM `quest_template` WHERE `ID` = 10573 AND `LogDescription` IN ('转至死亡熔炉哨塔向伊万·蛮翼报到。','前往死亡熔炉哨塔向伊万·蛮翼报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10582,'zhCN','杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向死亡熔炉哨塔的伊万·蛮翼覆命。' FROM `quest_template` WHERE `ID` = 10582 AND `LogDescription` IN ('杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向死亡熔炉哨塔的伊万·蛮翼复命。','杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向死亡熔炉哨塔的伊万·蛮翼覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10583,'zhCN','死亡熔炉哨塔的伊万·蛮翼要你前往死亡熔炉寻找弗兰尼斯·迅翼，并找回弗兰尼斯的背包。' FROM `quest_template` WHERE `ID` = 10583 AND `LogDescription` IN ('死亡熔炉哨塔的伊万·蛮翼要你转至死亡熔炉寻找弗兰尼斯·迅翼，并找回弗兰尼斯的背包。','死亡熔炉哨塔的伊万·蛮翼要你前往死亡熔炉寻找弗兰尼斯·迅翼，并找回弗兰尼斯的背包。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10584,'zhCN','托什雷要你使用电磁收集器收集5个电荷元素，完成之后回到托什雷的基地向他覆命。' FROM `quest_template` WHERE `ID` = 10584 AND `LogDescription` IN ('使用电磁收集器收集5个电荷元素。','托什雷要你使用电磁收集器收集5个电荷元素，完成之后回到托什雷的基地向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10585,'zhCN','从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回死亡熔炉哨塔向伊万·蛮翼覆命。' FROM `quest_template` WHERE `ID` = 10585 AND `LogDescription` IN ('从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回死亡熔炉哨塔向伊万·蛮翼复命。','从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回死亡熔炉哨塔向伊万·蛮翼覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10586,'zhCN','击败战争使者拉索恩，取回拉索恩的命令，然后返回蛮锤要塞向空军指挥官努埃恩覆命。' FROM `quest_template` WHERE `ID` = 10586 AND `LogDescription` IN ('击败战争使者拉索恩，取回拉索恩的命令，然后返回蛮锤要塞向空军指挥官努埃恩复命。','击败战争使者拉索恩，取回拉索恩的命令，然后返回蛮锤要塞向空军指挥官努埃恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10592,'zhCN','将天谴石碎片交给幽暗城的希瓦娜斯·风行者。' FROM `quest_template` WHERE `ID` = 10592 AND `LogDescription` IN ('转至幽暗城，将天灾石碎片交给希尔瓦娜斯女王。','将天谴石碎片交给幽暗城的希瓦娜斯·风行者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10594,'zhCN','测量者尼克维克要你将振荡频率扫瞄器按照一定方式摆放在地上，当你站进中央时，你必须能够同时受到5个重叠扫瞄场的影响。$B$B完成任务之后回到托什雷的基地向他覆命。' FROM `quest_template` WHERE `ID` = 10594 AND `LogDescription` IN ('测量者尼克维克要你将振荡频率扫描器按照一定方式摆放在地上，当你站进中央时，你必须能够同时受到5个重叠扫描场的影响。','测量者尼克维克要你将振荡频率扫瞄器按照一定方式摆放在地上，当你站进中央时，你必须能够同时受到5个重叠扫瞄场的影响。$B$B完成任务之后回到托什雷的基地向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10598,'zhCN','站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向影月村的血卫士古尔穆克覆命。' FROM `quest_template` WHERE `ID` = 10598 AND `LogDescription` IN ('站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向影月村的血卫士古尔穆克复命。','站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向影月村的血卫士古尔穆克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10599,'zhCN','前往熔渣哨塔向斥候萨格兰报到。' FROM `quest_template` WHERE `ID` = 10599 AND `LogDescription` IN ('转至熔渣哨塔向斥候萨格兰报到。','前往熔渣哨塔向斥候萨格兰报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10600,'zhCN','杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向熔渣哨塔的斥候萨格兰覆命。' FROM `quest_template` WHERE `ID` = 10600 AND `LogDescription` IN ('杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向熔渣哨塔的斥候萨格兰复命。','杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向熔渣哨塔的斥候萨格兰覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10601,'zhCN','熔渣哨塔的斥候萨格兰要你前往死亡熔炉寻找卡格罗什，并找回卡格罗什的背包。' FROM `quest_template` WHERE `ID` = 10601 AND `LogDescription` IN ('熔渣哨塔的斥候萨格兰要你转至死亡熔炉寻找卡格罗什，并找回卡格罗什的背包。','熔渣哨塔的斥候萨格兰要你前往死亡熔炉寻找卡格罗什，并找回卡格罗什的背包。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10602,'zhCN','从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回熔渣哨塔向斥候萨格兰覆命。' FROM `quest_template` WHERE `ID` = 10602 AND `LogDescription` IN ('从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回熔渣哨塔向斥候萨格兰复命。','从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回熔渣哨塔向斥候萨格兰覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10603,'zhCN','击败战争使者拉索恩，取回拉索恩的命令，然后返回影月村向血卫士古尔穆克覆命。' FROM `quest_template` WHERE `ID` = 10603 AND `LogDescription` IN ('击败战争使者拉索恩，取回拉索恩的命令，然后返回影月村向血卫士古尔穆克复命。','击败战争使者拉索恩，取回拉索恩的命令，然后返回影月村向血卫士古尔穆克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10608,'zhCN','测量者尼克维克要求你杀死10只水晶剥石者，完成任务之后回到托什雷的基地向他覆命。' FROM `quest_template` WHERE `ID` = 10608 AND `LogDescription` IN ('杀死10只水晶剥石者。','测量者尼克维克要求你杀死10只水晶剥石者，完成任务之后回到托什雷的基地向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10612,'zhCN','使用魔能机甲控制台控制一台魔能机甲斥候，并在控制失效之前杀死60个死亡熔炉地狱火。完成任务后向登陆场：灾难的普雷西覆命。' FROM `quest_template` WHERE `ID` = 10612 AND `LogDescription` IN ('使用魔能机甲控制台控制一台魔能机甲斥候，并在控制失效之前杀死60个死亡熔炉地狱火。完成任务后向登陆场：灾难的普雷西复命。','使用魔能机甲控制台控制一台魔能机甲斥候，并在控制失效之前杀死60个死亡熔炉地狱火。完成任务后向登陆场：灾难的普雷西覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10617,'zhCN','莫克纳萨村的塔耶雷克要你从丝翼幼虫身上收集8个丝翼蛾茧。$B$B迅速杀死幼虫，否则它们就会蜕变成丝翼巨蛾，破坏蛾茧。' FROM `quest_template` WHERE `ID` = 10617 AND `LogDescription` IN ('从丝翼幼虫身上收集8个丝翼蛾茧。$b$b迅速杀死幼虫，否则它们就会蜕变成丝翼巨蛾，破坏蛾茧。','莫克纳萨村的塔耶雷克要你从丝翼幼虫身上收集8个丝翼蛾茧。$B$B迅速杀死幼虫，否则它们就会蜕变成丝翼巨蛾，破坏蛾茧。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10618,'zhCN','莫克纳萨村的希尔玛拉要你收集12片虹光之翼。' FROM `quest_template` WHERE `ID` = 10618 AND `LogDescription` IN ('收集12片虹光之翼。','莫克纳萨村的希尔玛拉要你收集12片虹光之翼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10620,'zhCN','晕乎乎的迪娜要求你杀死10只山脊捕猎者。完成任务之后回到托什雷的基地向她覆命。' FROM `quest_template` WHERE `ID` = 10620 AND `LogDescription` IN ('杀死10只山脊捕猎者。','晕乎乎的迪娜要求你杀死10只山脊捕猎者。完成任务之后回到托什雷的基地向她覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10631,'zhCN','获取一些矿石。' FROM `quest_template` WHERE `ID` = 10631 AND `LogDescription` IN ('取一些矿石。','获取一些矿石。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10632,'zhCN','拉沙克·铁墙要求你收集5颗非常锐利的刃喉龙牙，将这些东西带回托什雷的基地交给他。' FROM `quest_template` WHERE `ID` = 10632 AND `LogDescription` IN ('收集5颗非常锐利的刃喉龙牙。','拉沙克·铁墙要求你收集5颗非常锐利的刃喉龙牙，将这些东西带回托什雷的基地交给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10671,'zhCN','晕乎乎的迪娜要求你收集5份以太能量肉块，并把它们带回托什雷的基地交给她。' FROM `quest_template` WHERE `ID` = 10671 AND `LogDescription` IN ('收集5份以太能量肉块。','晕乎乎的迪娜要求你收集5份以太能量肉块，并把它们带回托什雷的基地交给她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10674,'zhCN','托什雷要求你使用多光谱光能陷阱捕获15颗拉扎安光球，完成之后回托什雷的基地向他覆命。' FROM `quest_template` WHERE `ID` = 10674 AND `LogDescription` IN ('用多光谱光能陷阱捕获15颗拉扎安光球。','托什雷要求你使用多光谱光能陷阱捕获15颗拉扎安光球，完成之后回托什雷的基地向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10710,'zhCN','签署塔利的声明，然后与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。' FROM `quest_template` WHERE `ID` = 10710 AND `LogDescription` IN ('签署塔利的声明，然后与拉雷·萨普纳波谈一谈，并使用风动电容器。','签署塔利的声明，然后与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10711,'zhCN','与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。' FROM `quest_template` WHERE `ID` = 10711 AND `LogDescription` IN ('与拉雷·萨普纳波谈一谈，并使用风动电容器。','与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10712,'zhCN','与拉雷·萨普纳波谈一谈，并使用风动电容器。在飞往卢安荒野的过程中旋转虚空风向标，着陆后将旋转的虚空风向标交给卢安荒野的欧玛利·萨普纳波。' FROM `quest_template` WHERE `ID` = 10712 AND `LogDescription` IN ('与拉雷·萨普纳波谈一谈，并使用风动电容器。在飞往卢安荒野的过程中旋转虚空风向标，着陆后将旋转的虚空风向标交给常青林的欧玛利·萨普纳波。','与拉雷·萨普纳波谈一谈，并使用风动电容器。在飞往卢安荒野的过程中旋转虚空风向标，着陆后将旋转的虚空风向标交给卢安荒野的欧玛利·萨普纳波。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10751,'zhCN','杀死20名日蚀士兵、10名日蚀骑兵和10名日蚀缚法者，然后使用库卡隆信号枪召唤一名库卡隆驭风者，告诉他你已经完成了任务。$B$B如果你不慎丢失了库卡隆信号枪，可以向奥巴洛恩大王另要一支。' FROM `quest_template` WHERE `ID` = 10751 AND `LogDescription` IN ('杀死20名日蚀士兵、10名日蚀骑兵和10名日蚀缚法者。','杀死20名日蚀士兵、10名日蚀骑兵和10名日蚀缚法者，然后使用库卡隆信号枪召唤一名库卡隆驭风者，告诉他你已经完成了任务。$B$B如果你不慎丢失了库卡隆信号枪，可以向奥巴洛恩大王另要一支。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10760,'zhCN','从斯克瑟隆废墟黑暗教团的鸦人身上夺得斯克瑟隆指挥官的日记 - 第1页、斯克瑟隆指挥官的日记 - 第2页，以及斯克瑟隆指挥官的日记 - 第3页，将它们交给影月村的卡戈鲁尔中士。' FROM `quest_template` WHERE `ID` = 10760 AND `LogDescription` IN ('从斯克瑟隆废墟黑暗教团的鸦人身上夺得斯克瑟隆指挥官的日记 - 第1页、斯克瑟隆指挥官的日记 - 第2页，以及斯克瑟隆指挥官的日记 - 第3页，将它们交给影月村的卡格鲁尔中士。','从斯克瑟隆废墟黑暗教团的鸦人身上夺得斯克瑟隆指挥官的日记 - 第1页、斯克瑟隆指挥官的日记 - 第2页，以及斯克瑟隆指挥官的日记 - 第3页，将它们交给影月村的卡戈鲁尔中士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10770,'zhCN','古树莫斯伍德要求你杀死8只灼烧小鬼，然后回去向他覆命。' FROM `quest_template` WHERE `ID` = 10770 AND `LogDescription` IN ('古树莫斯伍德要求你杀死8只灼烧小鬼，然后回去向他复命。','古树莫斯伍德要求你杀死8只灼烧小鬼，然后回去向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10771,'zhCN','古树莫斯伍德要求你前往焦火荒野，将铁根种子植入那里三堆不同的肥沃的火山灰中，然后回到卢安荒野向他覆命。' FROM `quest_template` WHERE `ID` = 10771 AND `LogDescription` IN ('古树莫斯伍德要求你转至焦火荒野，将铁根种子植入那里三堆不同的肥沃的火山灰中，然后回到卢安荒野向他复命。','古树莫斯伍德要求你前往焦火荒野，将铁根种子植入那里三堆不同的肥沃的火山灰中，然后回到卢安荒野向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10778,'zhCN','从日蚀岗哨的血精灵身上夺得莉安丝的钥匙，用它打开莉安丝的保险箱并取出莉安丝魔棒。然后向熔岩平原的帕沙恩覆命。' FROM `quest_template` WHERE `ID` = 10778 AND `LogDescription` IN ('从日蚀岗哨的血精灵身上夺得莉安丝的钥匙，用它打开莉安丝的保险箱并取出莉安丝魔棒。然后向熔岩平原的帕沙恩复命。','从日蚀岗哨的血精灵身上夺得莉安丝的钥匙，用它打开莉安丝的保险箱并取出莉安丝魔棒。然后向熔岩平原的帕沙恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10780,'zhCN','收集8片斯克瑟隆羽毛，然后向熔岩平原的帕沙恩覆命。' FROM `quest_template` WHERE `ID` = 10780 AND `LogDescription` IN ('收集8片斯克瑟隆羽毛，然后向熔岩平原的帕沙恩复命。','收集8片斯克瑟隆羽毛，然后向熔岩平原的帕沙恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10782,'zhCN','带上未完成的杖头，前往诅咒祭坛，在古尔丹附近使用未完成的杖头。将充满能量的杖头交给熔岩平原的帕沙恩。' FROM `quest_template` WHERE `ID` = 10782 AND `LogDescription` IN ('带上未完成的杖头，转至诅咒祭坛，在古尔丹附近使用未完成的杖头。将充满能量的杖头交给熔岩平原的帕沙恩。','带上未完成的杖头，前往诅咒祭坛，在古尔丹附近使用未完成的杖头。将充满能量的杖头交给熔岩平原的帕沙恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10787,'zhCN','雷克萨已经要求你跟他讲关于骑乘&&&出去到飞龙之末去收回一具黑龙尸体的事。当你收回尸体时，返回到剑刃山脉之雷霆王村的他那里。' FROM `quest_template` WHERE `ID` = 10787 AND `LogDescription` IN ('雷克萨已经要求你跟他讲关于骑乘&&&出去到飞龙之末去收回一具黑龙尸体的事。当你收回尸体时，返回到刀锋山之雷神要塞的他那里。','雷克萨已经要求你跟他讲关于骑乘&&&出去到飞龙之末去收回一具黑龙尸体的事。当你收回尸体时，返回到剑刃山脉之雷霆王村的他那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10788,'zhCN','前往银月城，与塔莱尼娅谈一谈。' FROM `quest_template` WHERE `ID` = 10788 AND `LogDescription` IN ('转至银月城，与塔莱尼娅谈一谈。','前往银月城，与塔莱尼娅谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10791,'zhCN','在玛鲁卡兹的棚屋中靠近烛台的地方使用仪祭薰香，并观看仪式。仪式完成之后，与玛鲁卡兹谈一谈。' FROM `quest_template` WHERE `ID` = 10791 AND `LogDescription` IN ('在玛鲁卡兹的棚屋中靠近烛台的地方使用仪祭熏香，并观看仪式。仪式完成之后，与玛鲁卡兹谈一谈。','在玛鲁卡兹的棚屋中靠近烛台的地方使用仪祭薰香，并观看仪式。仪式完成之后，与玛鲁卡兹谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10808,'zhCN','杀死黑暗教团仪祭者，然后使用帕沙恩的法杖破坏黑暗教团的召唤仪式。完成任务之后向熔岩平原的帕沙恩覆命。' FROM `quest_template` WHERE `ID` = 10808 AND `LogDescription` IN ('杀死黑暗教团仪祭者，然后使用帕沙恩的法杖破坏黑暗教团的召唤仪式。完成任务之后向熔岩平原的帕沙恩复命。','杀死黑暗教团仪祭者，然后使用帕沙恩的法杖破坏黑暗教团的召唤仪式。完成任务之后向熔岩平原的帕沙恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10809,'zhCN','杀死座狼主宰卡鲁什，将他的头颅交给断背岗哨的达克霍尔上尉。' FROM `quest_template` WHERE `ID` = 10809 AND `LogDescription` IN ('杀死座狼主宰卡鲁什，将他的徽记交给断背岗哨的达克霍尔上尉。','杀死座狼主宰卡鲁什，将他的头颅交给断背岗哨的达克霍尔上尉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10812,'zhCN','将神秘的面具交给卢安荒野的荒野之王安塔里恩。' FROM `quest_template` WHERE `ID` = 10812 AND `LogDescription` IN ('将神秘的面具交给刀锋山常青林的荒野之王安塔里恩。','将神秘的面具交给卢安荒野的荒野之王安塔里恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10821,'zhCN','杀死厄运传令者，然后向常青林的荒野之王安塔里恩覆命。' FROM `quest_template` WHERE `ID` = 10821 AND `LogDescription` IN ('杀死厄运传令者。','杀死厄运传令者，然后向常青林的荒野之王安塔里恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10840,'zhCN','高阶祭司奥戈鲁要你去圣光之墓，杀死10名虚灵邪术师和10名虚灵掠夺者，然后回到难民车队向他覆命。' FROM `quest_template` WHERE `ID` = 10840 AND `LogDescription` IN ('高阶祭司奥戈鲁要你去圣光之墓，杀死10名虚灵邪术师和10名虚灵掠夺者，然后回到难民车队向他复命。','高阶祭司奥戈鲁要你去圣光之墓，杀死10名虚灵邪术师和10名虚灵掠夺者，然后回到难民车队向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10845,'zhCN','莱欧洛克斯要你杀死恐惧之翼。完成任务后返回莫克纳萨村向他覆命。' FROM `quest_template` WHERE `ID` = 10845 AND `LogDescription` IN ('杀死恐惧之翼。','莱欧洛克斯要你杀死恐惧之翼。完成任务后返回莫克纳萨村向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10852,'zhCN','伊森要你去基斯鸦巢找到12位失踪的伙伴，然后回难民车队向他覆命。' FROM `quest_template` WHERE `ID` = 10852 AND `LogDescription` IN ('伊森要你去基斯鸦巢找到12位失踪的伙伴，然后回难民车队向他复命。','伊森要你去基斯鸦巢找到12位失踪的伙伴，然后回难民车队向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10856,'zhCN','虚空猎手纳乌希思要你前往风暴尖塔以北的铸魔基地：炼狱，消灭12名天罚使者。' FROM `quest_template` WHERE `ID` = 10856 AND `LogDescription` IN ('虚空猎手纳乌希思要你转至风暴尖塔以北的铸魔基地：炼狱，消灭12名天罚使者。','虚空猎手纳乌希思要你前往风暴尖塔以北的铸魔基地：炼狱，消灭12名天罚使者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10857,'zhCN','虚空猎手纳乌希思要你前往铸魔基地：炼狱，对莫尔葛恶魔使用精神干涉魔杖，然后对铸魔基地内的三处传送装置使用他们的引爆传送器能力。' FROM `quest_template` WHERE `ID` = 10857 AND `LogDescription` IN ('虚空猎手纳乌希思要你转至铸魔基地：炼狱，对莫尔葛恶魔使用精神干涉魔杖，然后对铸魔基地内的三处传送装置使用他们的引爆传送器能力。','虚空猎手纳乌希思要你前往铸魔基地：炼狱，对莫尔葛恶魔使用精神干涉魔杖，然后对铸魔基地内的三处传送装置使用他们的引爆传送器能力。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10861,'zhCN','打破雷希鸦巢中被诅咒的鸟蛋。解救3只雏鸟，并杀死3只邪恶的雏鸟，然后向难民车队的基尔利克覆命。' FROM `quest_template` WHERE `ID` = 10861 AND `LogDescription` IN ('打破雷希鸦巢中被诅咒的鸟蛋。解救3只雏鸟，并杀死3只邪恶的雏鸟，然后向难民车队的基尔利克复命。','打破雷希鸦巢中被诅咒的鸟蛋。解救3只雏鸟，并杀死3只邪恶的雏鸟，然后向难民车队的基尔利克覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10868,'zhCN','顾问菲埃拉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回裂石堡向她覆命。' FROM `quest_template` WHERE `ID` = 10868 AND `LogDescription` IN ('顾问菲埃拉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回裂石堡向她复命。','顾问菲埃拉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回裂石堡向她覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10869,'zhCN','加维·砂锤中尉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回奥蕾莉亚要塞向他覆命。' FROM `quest_template` WHERE `ID` = 10869 AND `LogDescription` IN ('加维·砂锤中尉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回奥蕾莉亚要塞向他复命。','加维·砂锤中尉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回奥蕾莉亚要塞向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10876,'zhCN','杀死指挥官戈拉克斯，将部落的挑战插在他的尸体上。然后杀死卡加斯之手，将卡加斯之手的头颅交给萨尔玛的纳兹格雷尔。' FROM `quest_template` WHERE `ID` = 10876 AND `LogDescription` IN ('杀死指挥官戈拉克斯，将部落的挑战插在他旁边。然后杀死卡加斯之手，将卡加斯之手的徽记交给萨尔玛的纳兹格雷尔。','杀死指挥官戈拉克斯，将部落的挑战插在他的尸体上。然后杀死卡加斯之手，将卡加斯之手的头颅交给萨尔玛的纳兹格雷尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10891,'zhCN','前往加基森，与德罗泰恩谈一谈。' FROM `quest_template` WHERE `ID` = 10891 AND `LogDescription` IN ('转至塔纳利斯的加基森，与德罗泰恩谈一谈。','前往加基森，与德罗泰恩谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10895,'zhCN','将烟雾信标放置在塞斯高的四座哨塔下，然后向远征军岗哨的空军指挥官达比利覆命。' FROM `quest_template` WHERE `ID` = 10895 AND `LogDescription` IN ('将烟雾信标放置在塞斯高的四座哨塔下，然后向远征军岗哨的空军指挥官达比利复命。','将烟雾信标放置在塞斯高的四座哨塔下，然后向远征军岗哨的空军指挥官达比利覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10920,'zhCN','守备官海雷恩要你杀掉20只巨牙寡妇蛛，然后返回灵网山脊西边向他覆命。' FROM `quest_template` WHERE `ID` = 10920 AND `LogDescription` IN ('守备官海雷恩要你杀掉20只巨牙寡妇蛛，然后返回灵网山脊西边向他复命。','守备官海雷恩要你杀掉20只巨牙寡妇蛛，然后返回灵网山脊西边向他覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10933,'zhCN','跟银月城的艾尔崔谈话。' FROM `quest_template` WHERE `ID` = 10933 AND `LogDescription` IN ('转至银月城，与奥德兰谈一谈。','跟银月城的艾尔崔谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10942,'zhCN','使用血精灵孤儿哨呼唤你在儿童周领养的小孩。 ' FROM `quest_template` WHERE `ID` = 10942 AND `LogDescription` IN ('使用血精灵孤儿哨召唤出你将在儿童周期间照看的小孩。','使用血精灵孤儿哨呼唤你在儿童周领养的小孩。 ')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10943,'zhCN','使用德莱尼孤儿哨呼唤你在儿童周领养的小孩。 ' FROM `quest_template` WHERE `ID` = 10943 AND `LogDescription` IN ('使用德莱尼孤儿哨召唤出你将在儿童周期间照看的小孩。','使用德莱尼孤儿哨呼唤你在儿童周领养的小孩。 ')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 10994,'zhCN','将怒水河月亮石交给塞纳里奥避难所的莫西斯·语翼。' FROM `quest_template` WHERE `ID` = 10994 AND `LogDescription` IN ('将一块南国之怒月亮石交给塞纳里奥庇护所的莫希斯·轻翼。','将怒水河月亮石交给塞纳里奥避难所的莫西斯·语翼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11073,'zhCN','将哈吉克准备好的失落的祭品带到斯克提斯中央的颅骨堆，召唤出泰罗克并击败它。完成这个任务之后回去向空军指挥官阿达利斯覆命。' FROM `quest_template` WHERE `ID` = 11073 AND `LogDescription` IN ('将哈吉克准备好的失落的祭品带到斯克提斯中央的徽记堆，召唤出泰罗克并击败它。完成这个任务之后回去向空军指挥官阿达利斯复命。','将哈吉克准备好的失落的祭品带到斯克提斯中央的颅骨堆，召唤出泰罗克并击败它。完成这个任务之后回去向空军指挥官阿达利斯覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11129,'zhCN','血蹄村的阿哈布·麦蹄希望你帮他给小狗凯雷喂食。$B$B让凯雷吃过鲜嫩的陆行鸟肉之后回去向阿哈布·麦蹄覆命。' FROM `quest_template` WHERE `ID` = 11129 AND `LogDescription` IN ('血蹄村的阿哈布·麦蹄希望你帮他给小狗凯雷喂食。$B$B让凯雷吃过鲜嫩的陆行鸟肉之后回去向阿哈布·麦蹄复命。','血蹄村的阿哈布·麦蹄希望你帮他给小狗凯雷喂食。$B$B让凯雷吃过鲜嫩的陆行鸟肉之后回去向阿哈布·麦蹄覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11132,'zhCN','战斧岭的巴德·奈德雷克要你前往祖阿曼的高阶祭司纳洛拉克所在的平台，找回他的地图。' FROM `quest_template` WHERE `ID` = 11132 AND `LogDescription` IN ('战斧岭的巴德·奈德雷克要你转至祖阿曼的高阶祭司纳洛拉克所在的平台，找回他的地图。','战斧岭的巴德·奈德雷克要你前往祖阿曼的高阶祭司纳洛拉克所在的平台，找回他的地图。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11133,'zhCN','加莉亚·哈斯汀希望你向6个塞拉摩卫兵发放修改过的传单，然后返回塞拉摩码头附近向她覆命。' FROM `quest_template` WHERE `ID` = 11133 AND `LogDescription` IN ('加莉亚·哈斯汀希望你向6个塞拉摩卫兵发放修改过的传单，然后返回塞拉摩码头附近向她复命。','加莉亚·哈斯汀希望你向6个塞拉摩卫兵发放修改过的传单，然后返回塞拉摩码头附近向她覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11134,'zhCN','抓住贾维斯·格雷希德，然后向塞拉摩码头附近的加莉亚·哈斯汀覆命。' FROM `quest_template` WHERE `ID` = 11134 AND `LogDescription` IN ('抓住贾维斯·格雷希德，然后向塞拉摩码头附近的加莉亚·哈斯汀复命。','抓住贾维斯·格雷希德，然后向塞拉摩码头附近的加莉亚·哈斯汀覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11150,'zhCN','烧毁恐角岗哨的北部帐篷、东部帐篷和东北部帐篷，然后回到塔贝萨的农场，向塔贝萨覆命。' FROM `quest_template` WHERE `ID` = 11150 AND `LogDescription` IN ('烧毁恐角岗哨的北部帐篷、东部帐篷和东北部帐篷，然后回到塔贝萨的农场，向塔贝萨复命。','烧毁恐角岗哨的北部帐篷、东部帐篷和东北部帐篷，然后回到塔贝萨的农场，向塔贝萨覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11156,'zhCN','在恐角岗哨消灭12个恐怖图腾成员，然后向塔贝萨农场的学徒莫兰恩覆命。' FROM `quest_template` WHERE `ID` = 11156 AND `LogDescription` IN ('在恐角岗哨消灭12个恐怖图腾成员，然后向塔贝萨农场的学徒莫兰恩复命。','在恐角岗哨消灭12个恐怖图腾成员，然后向塔贝萨农场的学徒莫兰恩覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11162,'zhCN','将石槌战旗插在奥妮克希亚的巢穴入口附近，然后回去向泥链镇的布洛格覆命。' FROM `quest_template` WHERE `ID` = 11162 AND `LogDescription` IN ('将石槌战旗插在奥妮克希亚的巢穴入口附近，等待奥妮克希亚的回应，然后回去向泥链镇的布洛格复命。','将石槌战旗插在奥妮克希亚的巢穴入口附近，然后回去向泥链镇的布洛格覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11171,'zhCN','战斧岭的巴德·奈德雷克要你前往祖阿曼，杀死妖术领主玛拉卡斯。' FROM `quest_template` WHERE `ID` = 11171 AND `LogDescription` IN ('战斧岭的巴德·奈德雷克要你转至祖阿曼，杀死妖术领主玛拉卡斯。','战斧岭的巴德·奈德雷克要你前往祖阿曼，杀死妖术领主玛拉卡斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11174,'zhCN','莫希·斯蒂格里希望你去溶解10只软泥怪，然后回到比吉尔的飞艇残骸旁向她覆命。' FROM `quest_template` WHERE `ID` = 11174 AND `LogDescription` IN ('莫希·斯蒂格里希望你去溶解10只软泥怪，然后回到比吉尔的飞艇残骸旁向她复命。','莫希·斯蒂格里希望你去溶解10只软泥怪，然后回到比吉尔的飞艇残骸旁向她覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11175,'zhCN','石衣老者请你去寻找他的女儿，监督者艾琳娜·石衣，就在钢铁之门。' FROM `quest_template` WHERE `ID` = 11175 AND `LogDescription` IN ('转至钢铁之门找到石衣老爹的女儿，工头伊蕾娜·石衣。','石衣老者请你去寻找他的女儿，监督者艾琳娜·石衣，就在钢铁之门。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11179,'zhCN','收集7个新鲜的雾刃豹肠线，然后回到镇西要塞向芬雷·伏莱齐回报。' FROM `quest_template` WHERE `ID` = 11179 AND `LogDescription` IN ('收集7个新鲜的雾刃豹肠线，然后回到西部卫戍要塞向芬雷·伏莱齐回报。','收集7个新鲜的雾刃豹肠线，然后回到镇西要塞向芬雷·伏莱齐回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11184,'zhCN','杀死贪婪的血爪，然后向泥链镇的德拉兹特·迪普瓦尔覆命。' FROM `quest_template` WHERE `ID` = 11184 AND `LogDescription` IN ('杀死贪婪的血爪，然后向泥链镇的德拉兹特·迪普瓦尔复命。','杀死贪婪的血爪，然后向泥链镇的德拉兹特·迪普瓦尔覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11189,'zhCN','护送探险者贾伦的鬼魂安全地送到探险者艾琳娜·石衣身边，她就在凛风峡湾的钢铁之门。' FROM `quest_template` WHERE `ID` = 11189 AND `LogDescription` IN ('护送探险者贾伦的鬼魂安全地送到探险者艾琳娜·石衣身边，她就在嚎风峡湾的钢铁之门。','护送探险者贾伦的鬼魂安全地送到探险者艾琳娜·石衣身边，她就在凛风峡湾的钢铁之门。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11194,'zhCN','前往狂潮湾的纳特的码头，与纳特·帕格谈一谈。' FROM `quest_template` WHERE `ID` = 11194 AND `LogDescription` IN ('转至狂潮湾的纳特的码头，与纳特·帕格谈一谈。','前往狂潮湾的纳特的码头，与纳特·帕格谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11203,'zhCN','前往泥潭沼泽的农场，与那里的塔贝萨谈一谈。' FROM `quest_template` WHERE `ID` = 11203 AND `LogDescription` IN ('转至泥潭沼泽的农场，与那里的塔贝萨谈一谈。','前往泥潭沼泽的农场，与那里的塔贝萨谈一谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11206,'zhCN','回到蕨墙村的克罗格那里覆命。' FROM `quest_template` WHERE `ID` = 11206 AND `LogDescription` IN ('回到蕨墙村的克罗格那里复命。','回到蕨墙村的克罗格那里覆命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11225,'zhCN','和水光庄园的‘沼泽之眼’加尔谈谈。' FROM `quest_template` WHERE `ID` = 11225 AND `LogDescription` IN ('与水光庄园的“沼泽之眼”加尔谈一谈。','和水光庄园的‘沼泽之眼’加尔谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11229,'zhCN','与复仇台地的蝙蝠管理员卡蜜儿谈谈，并取得前往风行者号的路线。回报给船上的哈克船长。' FROM `quest_template` WHERE `ID` = 11229 AND `LogDescription` IN ('与复仇港的蝙蝠管理员卡米蕾交谈，然后转至风行者号，向甲板上的哈克尔船长报到。','与复仇台地的蝙蝠管理员卡蜜儿谈谈，并取得前往风行者号的路线。回报给船上的哈克船长。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11253,'zhCN','在复仇台地的瘟疫猎犬铁笼附近使用瘟疫猎犬之炼，然后在瘟疫追踪猎犬所带你去的地点寻找线索。' FROM `quest_template` WHERE `ID` = 11253 AND `LogDescription` IN ('在复仇港的天灾犬笼子附近使用天灾犬绳，然后在天灾猎犬的带领下仔细搜寻线索。','在复仇台地的瘟疫猎犬铁笼附近使用瘟疫猎犬之炼，然后在瘟疫追踪猎犬所带你去的地点寻找线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11275,'zhCN','冬蹄营地的诺可玛·雪先知要你带6个未受损伤的山羊角给她。' FROM `quest_template` WHERE `ID` = 11275 AND `LogDescription` IN ('冬蹄营地的诺库玛·雪眼要你将6只完整的羊角交给她。','冬蹄营地的诺可玛·雪先知要你带6个未受损伤的山羊角给她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11317,'zhCN','钢铁之门的贤者雾行建议你去霜刃圣坛冥想，好净化你的内在骚动。' FROM `quest_template` WHERE `ID` = 11317 AND `LogDescription` IN ('钢铁之门的先知拉瑞恩·迷雾行者建议你转至霜刃神龛，通过冥想净化你内心的杂念。','钢铁之门的贤者雾行建议你去霜刃圣坛冥想，好净化你的内在骚动。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11321,'zhCN','把啤酒节酒杯兑换券交给啤酒节营地的贝尔碧·迅移。' FROM `quest_template` WHERE `ID` = 11321 AND `LogDescription` IN ('在美酒节营地的贝尔比处兑换礼品券。','把啤酒节酒杯兑换券交给啤酒节营地的贝尔碧·迅移。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11322,'zhCN','钢铁之门的看守者月叶建议你去霜刃圣坛冥想，好净化你的内在骚动。' FROM `quest_template` WHERE `ID` = 11322 AND `LogDescription` IN ('钢铁之门的观察者莉莎·月叶建议你转至霜刃神龛，通过冥想净化你内心的杂念。','钢铁之门的看守者月叶建议你去霜刃圣坛冥想，好净化你的内在骚动。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11328,'zhCN','斥候诺雷斯要求你将药剂师的包裹送给镇西要塞的派比·错鼻。' FROM `quest_template` WHERE `ID` = 11328 AND `LogDescription` IN ('斥候诺勒斯要你将药剂师的包裹送往西部卫戍要塞，交给贝比·鲁诺兹。','斥候诺雷斯要求你将药剂师的包裹送给镇西要塞的派比·错鼻。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11346,'zhCN','威德瓦堡垒的勘察员贝尔瓦要你将符文之书带去给他。' FROM `quest_template` WHERE `ID` = 11346 AND `LogDescription` IN ('维德瓦堡垒的勘测员贝瓦尔要你将符文之书交给他。','威德瓦堡垒的勘察员贝尔瓦要你将符文之书带去给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11350,'zhCN','冬蹄营地的远侦斥候潘比要你把符文之书带给他。' FROM `quest_template` WHERE `ID` = 11350 AND `LogDescription` IN ('冬蹄营地的远行者贝姆比要你将符文之书交给他。','冬蹄营地的远侦斥候潘比要你把符文之书带给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11392,'zhCN','带着一根阴郁蜡烛去零散翻覆的泥土那边。' FROM `quest_template` WHERE `ID` = 11392 AND `LogDescription` IN ('将一根悲伤蜡烛插入翻过的泥土。','带着一根阴郁蜡烛去零散翻覆的泥土那边。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11401,'zhCN','带着一根阴郁蜡烛去零散翻覆的泥土那边。' FROM `quest_template` WHERE `ID` = 11401 AND `LogDescription` IN ('将一根悲伤蜡烛插入翻过的泥土。','带着一根阴郁蜡烛去零散翻覆的泥土那边。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11413,'zhCN','把啤酒节酒杯兑换券交给啤酒节营地的布力克斯·修械。' FROM `quest_template` WHERE `ID` = 11413 AND `LogDescription` IN ('在美酒节营地背后的布利克斯·菲克维特处兑换礼品券。','把啤酒节酒杯兑换券交给啤酒节营地的布力克斯·修械。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11414,'zhCN','巫牙要求你杀掉背叛他的座狼，毕欧莫夫和瓦尔格。成功以后，在伪装的情况下向巫牙回报，他就在裂木森林里。$B$B如果你遗失了你的座狼伪装，向看守者月叶要一个替代品。' FROM `quest_template` WHERE `ID` = 11414 AND `LogDescription` IN ('乌尔芬要你去杀死背叛他的座狼，比奥莫弗和瓦尔戈。完成任务后，穿着斗篷回到裂木森林向他复命。$B$B如果你弄丢了座狼伪装，可以去找观察者莉莎·月叶再要一件。','巫牙要求你杀掉背叛他的座狼，毕欧莫夫和瓦尔格。成功以后，在伪装的情况下向巫牙回报，他就在裂木森林里。$B$B如果你遗失了你的座狼伪装，向看守者月叶要一个替代品。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11415,'zhCN','巫牙要求你杀掉背叛他的座狼，毕欧莫夫和瓦尔格。成功以后，在伪装的情况下向巫牙回报，他就在裂木森林里。$B$B如果你遗失了你的座狼伪装，向贤者雾行要一个替代品。' FROM `quest_template` WHERE `ID` = 11415 AND `LogDescription` IN ('乌尔芬要你去杀死背叛他的座狼，比奥莫弗和瓦尔戈。完成任务后，穿着斗篷回到裂木森林向他复命。$B$B如果你弄丢了座狼伪装，可以去找先知拉瑞恩·迷雾行者再要一件。','巫牙要求你杀掉背叛他的座狼，毕欧莫夫和瓦尔格。成功以后，在伪装的情况下向巫牙回报，他就在裂木森林里。$B$B如果你遗失了你的座狼伪装，向贤者雾行要一个替代品。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11443,'zhCN','匕鞘海湾底部的哈洛德·拉格锐思要你收集10个沃尔加德补给木箱。' FROM `quest_template` WHERE `ID` = 11443 AND `LogDescription` IN ('匕鞘湾海底的哈洛德·拉格拉斯要你打捞10只瓦加德补给箱。','匕鞘海湾底部的哈洛德·拉格锐思要你收集10个沃尔加德补给木箱。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11463,'zhCN','找到格瑞希克斯·断纺，他在凛风峡湾的西南边海岸，加尔文暗礁的最北端。' FROM `quest_template` WHERE `ID` = 11463 AND `LogDescription` IN ('找到格瑞希克斯·断纺，他在嚎风峡湾的西南边海岸，加尔文暗礁的最北端。','找到格瑞希克斯·断纺，他在凛风峡湾的西南边海岸，加尔文暗礁的最北端。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11464,'zhCN','无赖角的塔庐克要你去拿回‘银月’哈利的欠款。' FROM `quest_template` WHERE `ID` = 11464 AND `LogDescription` IN ('无赖港的塔鲁克希望你帮他讨回“银月”哈瑞的赌债。','无赖角的塔庐克要你去拿回‘银月’哈利的欠款。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11479,'zhCN','去挑战‘鸦腿’丹，他就在无赖角的其中一条船上。完成之后和帅哥泰瑞谈谈。' FROM `quest_template` WHERE `ID` = 11479 AND `LogDescription` IN ('打倒“火柴腿”丹，他就在无赖港内的某条船上。完成任务后去找帅哥泰里谈一谈。','去挑战‘鸦腿’丹，他就在无赖角的其中一条船上。完成之后和帅哥泰瑞谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11481,'zhCN','撒塔斯城，奥多尔阶梯的‘护光者’艾德伊恩要求你前往太阳之井高地，和雷索尔谈谈。' FROM `quest_template` WHERE `ID` = 11481 AND `LogDescription` IN ('沙塔斯城奥尔多高地的圣光护卫者阿德因要求你转至太阳之井高地，与主教拉雷索尔谈一谈。','撒塔斯城，奥多尔阶梯的‘护光者’艾德伊恩要求你前往太阳之井高地，和雷索尔谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11510,'zhCN','无赖角的‘银月’哈利要你从虎鲸‘史酷朵斯’的身上取回辛多雷占卜水晶。' FROM `quest_template` WHERE `ID` = 11510 AND `LogDescription` IN ('无赖港的“银月”哈瑞希望你能从逆戟鲸斯库德那里夺回他的辛多雷占卜水晶。','无赖角的‘银月’哈利要你从虎鲸‘史酷朵斯’的身上取回辛多雷占卜水晶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11542,'zhCN','日境军械库的复仇者卡蓝要你和埃伦·破云者谈谈，并且飞往曦刃的支援舰队。使用燃油点燃那些船帆，等你降落后，杀死6名曦刃后备兵。' FROM `quest_template` WHERE `ID` = 11542 AND `LogDescription` IN ('阳湾军械库的守备官凯兰要求你去跟艾雷·碎云谈一谈，并飞越晨锋部队的增援舰队。将火油投掷到对方的船帆上，使之引燃。落地后，再杀死6名晨锋预备兵。','日境军械库的复仇者卡蓝要你和埃伦·破云者谈谈，并且飞往曦刃的支援舰队。使用燃油点燃那些船帆，等你降落后，杀死6名曦刃后备兵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11571,'zhCN','莫戈莫戈大王给你一个海螺要你对史卡德的尸体使用。之后回到冬鳍避居地把国王的盛满海螺交给他。' FROM `quest_template` WHERE `ID` = 11571 AND `LogDescription` IN ('冬鳞避难所的国王姆嘎姆嘎要你对斯卡德尔的尸体使用空贝壳，然后将国王的充盈贝壳交给他。','莫戈莫戈大王给你一个海螺要你对史卡德的尸体使用。之后回到冬鳍避居地把国王的盛满海螺交给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11579,'zhCN','杀死两个狗头人恶党。' FROM `quest_template` WHERE `ID` = 11579 AND `LogDescription` IN ('杀死两个狗头人歹徒。','杀死两个狗头人恶党。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11594,'zhCN','让20个坦卡灵魂安息，不论是鬼魅贤者或者复活的远侦斥候都行，完成后回报钢颚商队的蛮兵怒拳。' FROM `quest_template` WHERE `ID` = 11594 AND `LogDescription` IN ('让20个牦牛人的灵魂安息，幽灵先知或者复苏的远行者都可以。完成任务之后回到钢腭的车队，向步兵沃塔·怒拳复命。','让20个坦卡灵魂安息，不论是鬼魅贤者或者复活的远侦斥候都行，完成后回报钢颚商队的蛮兵怒拳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11620,'zhCN','在裂鞭水岸的群鳞圣坛找到薇迦。' FROM `quest_template` WHERE `ID` = 11620 AND `LogDescription` IN ('转至裂鞭海岸的蛇鳞神殿寻找维赫亚。','在裂鞭水岸的群鳞圣坛找到薇迦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11627,'zhCN','英波里安要你把‘沸滚’和‘翻涌’打倒屈服。等他们屈服之后再回到艾卓纳斯遗迹找她。' FROM `quest_template` WHERE `ID` = 11627 AND `LogDescription` IN ('因波莉安要你用武力让西米尔和卓恩握手言和，完成任务后返回埃德拉纳斯废墟向她复命。','英波里安要你把‘沸滚’和‘翻涌’打倒屈服。等他们屈服之后再回到艾卓纳斯遗迹找她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11654,'zhCN','调查鲜血尖塔寻找更多关于新鲜的血瓶的情报。' FROM `quest_template` WHERE `ID` = 11654 AND `LogDescription` IN ('搜寻鲜血尖塔，找到这瓶新鲜血液的更多线索。','调查鲜血尖塔寻找更多关于新鲜的血瓶的情报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11677,'zhCN','贤者高台就站在垂死兽穴的南方，要求你使用高台的净化种子将垂死兽穴的瘟疫之锅中和。' FROM `quest_template` WHERE `ID` = 11677 AND `LogDescription` IN ('亡者之穴以南的先知赫米萨要你进入亡者之穴，对一口瘟疫之锅使用赫米萨的净化之种。','贤者高台就站在垂死兽穴的南方，要求你使用高台的净化种子将垂死兽穴的瘟疫之锅中和。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11679,'zhCN','唐纳森希望你去和琥珀岩台的瑟利斯塔兹谈谈。' FROM `quest_template` WHERE `ID` = 11679 AND `LogDescription` IN ('多纳森要你与琥珀崖的苏雷斯塔兹谈一谈。','唐纳森希望你去和琥珀岩台的瑟利斯塔兹谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11685,'zhCN','带5个元素之心给坦卡雷村的驯风者巴拉。' FROM `quest_template` WHERE `ID` = 11685 AND `LogDescription` IN ('将5份元素之心交给牦牛村的驯风者巴兰。','带5个元素之心给坦卡雷村的驯风者巴拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11686,'zhCN','战歌农场前哨的巡影者艾寇里斯要你去侦察战歌谷仓，托普的农场，及战歌屠宰场。' FROM `quest_template` WHERE `ID` = 11686 AND `LogDescription` IN ('战歌农场哨站的暗影密探伊克里斯要你去侦察战歌粮仓、托普的农场和战歌屠宰场的情况。','战歌农场前哨的巡影者艾寇里斯要你去侦察战歌谷仓，托普的农场，及战歌屠宰场。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11792,'zhCN','先驱者瓦锐恩要你去挑战骁勇要塞的北边，远郡附近的教徒通灵师，并从他们身上取得教徒公报。' FROM `quest_template` WHERE `ID` = 11792 AND `LogDescription` IN ('先驱者乌尔雷要你到无畏要塞北方的致远郡去寻找诅咒教徒通灵师，并从他们手上夺取诅咒教徒公报。','先驱者瓦锐恩要你去挑战骁勇要塞的北边，远郡附近的教徒通灵师，并从他们身上取得教徒公报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11882,'zhCN','跟任一个何联盟主城的吞火者大师谈谈。' FROM `quest_template` WHERE `ID` = 11882 AND `LogDescription` IN ('与任意联盟主城的吞火大师谈一谈。','跟任一个何联盟主城的吞火者大师谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11893,'zhCN','坦卡雷村的杜然·霜蹄希望你使用风魂图用收集10个蒸汽狂怒者的能量。' FROM `quest_template` WHERE `ID` = 11893 AND `LogDescription` IN ('牦牛村的多莱安·霜蹄要你利用风魂图腾收集10只蒸汽狂怒者的能量。','坦卡雷村的杜然·霜蹄希望你使用风魂图用收集10个蒸汽狂怒者的能量。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11904,'zhCN','前往远郡的矿坑，从杰考伯司上尉身上取得货车启动手把钥匙，并用它来启动运矿车。完成任务后回到远郡找吉罗德·葛林。' FROM `quest_template` WHERE `ID` = 11904 AND `LogDescription` IN ('转至致远郡的矿井，从亚克布上尉身上夺取矿石车钥匙，并用它开启矿石车。完成任务后向致远郡的吉拉德·格林复命。','前往远郡的矿坑，从杰考伯司上尉身上取得货车启动手把钥匙，并用它来启动运矿车。完成任务后回到远郡找吉罗德·葛林。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11906,'zhCN','收集15个嘶轴的备用零件，然后交给坦卡雷村的铁眼。' FROM `quest_template` WHERE `ID` = 11906 AND `LogDescription` IN ('将15个菲兹兰克备用零件交给北风苔原牦牛村的铁眼。','收集15个嘶轴的备用零件，然后交给坦卡雷村的铁眼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11910,'zhCN','隘境之盾的大法师贝瑞那德希望你从凛惧岛的古树身上收集3个冰川裂块和3个咒缚裂块。' FROM `quest_template` WHERE `ID` = 11910 AND `LogDescription` IN ('永生之盾的大法师伯林纳德要你从考达拉的古树身上收集3块冰川古树碎片和3块魔缚古树碎片。','隘境之盾的大法师贝瑞那德希望你从凛惧岛的古树身上收集3个冰川裂块和3个咒缚裂块。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11915,'zhCN','跟任一个何部落主城的吞火者大师谈谈。' FROM `quest_template` WHERE `ID` = 11915 AND `LogDescription` IN ('与任意部落主城的食焰大师谈一谈。','跟任一个何部落主城的吞火者大师谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11917,'zhCN','把冰石召唤出来的霜浪副官杀死，冰石就在梣谷的佐拉姆海岸。然后向主城中的陶土议会长老回报。' FROM `quest_template` WHERE `ID` = 11917 AND `LogDescription` IN ('转至灰谷的佐拉姆海岸，杀死从寒冰之石中召唤出来的冰浪上尉，然后返回任意主城中的大地之环长者处复命。','把冰石召唤出来的霜浪副官杀死，冰石就在梣谷的佐拉姆海岸。然后向主城中的陶土议会长老回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11919,'zhCN','瑞洛拉兹要你使用瑞洛拉兹之矛来制服一只奥核雏龙，然后带回隘境之盾给他。' FROM `quest_template` WHERE `ID` = 11919 AND `LogDescription` IN ('莱洛拉斯要你使用他的长矛驯服一只魔枢雏龙，并把它带回永生之盾交给他。','瑞洛拉兹要你使用瑞洛拉兹之矛来制服一只奥核雏龙，然后带回隘境之盾给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11938,'zhCN','北风冻原上悲啸通灵塔中的萨沙理安要你对恩吉拉圣城中的天谴军团造成20人的伤亡。你可以使用路瑞德的骨头来协助你。' FROM `quest_template` WHERE `ID` = 11938 AND `LogDescription` IN ('悲叹通灵塔里的萨萨里安要求你杀进圣城恩其拉，消灭20名天灾军团士兵。如果你需要帮助，就使用鲁瑞德的骨头。','北风冻原上悲啸通灵塔中的萨沙理安要你对恩吉拉圣城中的天谴军团造成20人的伤亡。你可以使用路瑞德的骨头来协助你。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11940,'zhCN','瑞洛拉兹要你使用染血的长矛来制服一只奥核雏龙，然后带回隘境之盾交给他。' FROM `quest_template` WHERE `ID` = 11940 AND `LogDescription` IN ('莱洛拉斯要你使用他的长矛驯服一只魔枢雏龙，并把它带回永生之盾交给他。','瑞洛拉兹要你使用染血的长矛来制服一只奥核雏龙，然后带回隘境之盾交给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11947,'zhCN','把冰石召唤出来的冰雹副官杀死，冰石就在凄凉之地的艾瑟雷索。然后向主城中的陶土议会长老回报。' FROM `quest_template` WHERE `ID` = 11947 AND `LogDescription` IN ('转至凄凉之地的艾瑟雷索，杀死从寒冰之石中召唤出来的冰雹上尉，然后返回任意主城中的大地之环长者处复命。','把冰石召唤出来的冰雹副官杀死，冰石就在凄凉之地的艾瑟雷索。然后向主城中的陶土议会长老回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11948,'zhCN','把冰石召唤出来的冰风副官杀死，冰石就在荆棘谷西边的水元素小岛。然后向主城中的陶土议会长老回报。' FROM `quest_template` WHERE `ID` = 11948 AND `LogDescription` IN ('转至荆棘谷西部那座有水元素出没的岛屿，杀死从寒冰之石中召唤出来的寒风上尉，然后返回任意主城中的大地之环长者处复命。','把冰石召唤出来的冰风副官杀死，冰石就在荆棘谷西边的水元素小岛。然后向主城中的陶土议会长老回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11952,'zhCN','把冰石召唤出来的严寒副官杀死，冰石就在灼热峡谷的西北部，观火岭底下的洞穴。然后向主城中的陶土议会长老回报。' FROM `quest_template` WHERE `ID` = 11952 AND `LogDescription` IN ('转至灼热峡谷西北部观火岭下的洞穴，杀死从寒冰之石中召唤出来的严寒上尉，然后返回任意主城中的大地之环长者处复命。','把冰石召唤出来的严寒副官杀死，冰石就在灼热峡谷的西北部，观火岭底下的洞穴。然后向主城中的陶土议会长老回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11953,'zhCN','把冰石召唤出来的冰川副官杀死，冰石就在希利苏斯北部的暮光小径。然后向主城中的陶土议会长老回报。' FROM `quest_template` WHERE `ID` = 11953 AND `LogDescription` IN ('转至希利苏斯北部的暮光小径，杀死从寒冰之石中召唤出来的冰川上尉，然后返回任意主城中的大地之环长者处复命。','把冰石召唤出来的冰川副官杀死，冰石就在希利苏斯北部的暮光小径。然后向主城中的陶土议会长老回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11981,'zhCN','和库伦交谈，他就在可以俯瞰铎尔莫丹的山丘上。' FROM `quest_template` WHERE `ID` = 11981 AND `LogDescription` IN ('转至俯瞰索尔莫丹的丘陵地带，在那里找到库伦。','和库伦交谈，他就在可以俯瞰铎尔莫丹的山丘上。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 11983,'zhCN','和西风难民营中的坦卡族交谈，让他们其中5个人宣誓加入部落。$B$B完成之后带着部落的血誓回去找特使亮蹄。' FROM `quest_template` WHERE `ID` = 11983 AND `LogDescription` IN ('与西风避难营的牛头人交谈，并收集5份他们对部落的效忠宣誓书。$B$B完成任务之后，带着部落的血誓向特使艾米萨·闪蹄复命。','和西风难民营中的坦卡族交谈，让他们其中5个人宣誓加入部落。$B$B完成之后带着部落的血誓回去找特使亮蹄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12004,'zhCN','将风之贸易者穆法的残骸和戈拉莫什的鳞片带去繁星之眠给大法师莫德菈的影像。' FROM `quest_template` WHERE `ID` = 12004 AND `LogDescription` IN ('将商人穆法赫的遗骸和古拉莫什的鳞片带回群星之墓，交给大法师茉德拉的影像。','将风之贸易者穆法的残骸和戈拉莫什的鳞片带去繁星之眠给大法师莫德菈的影像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12005,'zhCN','将风之贸易者穆法的残骸和戈拉莫什的鳞片交给大法师埃萨·夺日者的影像，位在阿格玛之锤。' FROM `quest_template` WHERE `ID` = 12005 AND `LogDescription` IN ('将商人穆法赫的遗骸和古拉莫什的鳞片带回阿格玛之锤，交给大法师艾萨斯·夺日者的影像。','将风之贸易者穆法的残骸和戈拉莫什的鳞片交给大法师埃萨·夺日者的影像，位在阿格玛之锤。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12016,'zhCN','取得‘双巨螯’之肉，并且把它交给默亚基港的突凯亚。' FROM `quest_template` WHERE `ID` = 12016 AND `LogDescription` IN ('取得“双钳巨蟹”的肉，把它交给莫亚基港口的图尔凯。','取得‘双巨螯’之肉，并且把它交给默亚基港的突凯亚。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12024,'zhCN','搜索腐尸农地上的骨骸，寻找联盟居住地文件。' FROM `quest_template` WHERE `ID` = 12024 AND `LogDescription` IN ('在腐臭平原的骸骨中寻找联盟居民名单。','搜索腐尸农地上的骨骸，寻找联盟居住地文件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12041,'zhCN','将齐力克斯的作战计划交给霸主阿格玛，他就在东边的阿格玛之锤。' FROM `quest_template` WHERE `ID` = 12041 AND `LogDescription` IN ('将基里克斯的作战计划带到东边的阿格玛之锤去，交给阿格玛大王。','将齐力克斯的作战计划交给霸主阿格玛，他就在东边的阿格玛之锤。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12047,'zhCN','在锈鼻岗哨东边的龙骨中搜寻12根断裂的大骨。' FROM `quest_template` WHERE `ID` = 12047 AND `LogDescription` IN ('在诺兹拉斯哨站东边的巨龙骸骨堆里收集12块破碎的骨片。','在锈鼻岗哨东边的龙骨中搜寻12根断裂的大骨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12049,'zhCN','到锈鼻岗哨的东边，和一头笨重的蛰猛巨虫战斗，直到它张嘴之际，将高效爆破炸药丢进他的喉咙里。当虫爆炸以后，从地面上收集6片烧焦的蛰猛巨虫肉带回去给辛克。' FROM `quest_template` WHERE `ID` = 12049 AND `LogDescription` IN ('在诺兹拉斯哨站东面与巨大的冰虫作战，直到它张开嘴，然后将高能炸药扔进它的嘴里。爆炸之后，收集6块烧焦的冰虫肉，把它们交给辛克。','到锈鼻岗哨的东边，和一头笨重的蛰猛巨虫战斗，直到它张嘴之际，将高效爆破炸药丢进他的喉咙里。当虫爆炸以后，从地面上收集6片烧焦的蛰猛巨虫肉带回去给辛克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12063,'zhCN','在冰雾村寻找班索克·冰雾。' FROM `quest_template` WHERE `ID` = 12063 AND `LogDescription` IN ('在冰雾村内找到班索克·冰雾。','在冰雾村寻找班索克·冰雾。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12067,'zhCN','把马林队长的信带给繁星之眠的指挥官赛雅·苍钢。' FROM `quest_template` WHERE `ID` = 12067 AND `LogDescription` IN ('将艾米·马林的信交给群星之墓的指挥官塞雅·蓝钢。','把马林队长的信带给繁星之眠的指挥官赛雅·苍钢。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12086,'zhCN','越过昂纽沛，前往东方的死亡看台。' FROM `quest_template` WHERE `ID` = 12086 AND `LogDescription` IN ('转至乌努比东边的死亡营地。','越过昂纽沛，前往东方的死亡看台。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12092,'zhCN','对3个洛萨罗古树使用行者树皮以强化他们，然后向繁星之眠的萨瑞翠亚纳回报。' FROM `quest_template` WHERE `ID` = 12092 AND `LogDescription` IN ('使用树人的树皮让3个罗萨洛尔古树恢复力量，然后向群星之墓的萨蕾德亚娜复命。','对3个洛萨罗古树使用行者树皮以强化他们，然后向繁星之眠的萨瑞翠亚纳回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12096,'zhCN','对3个洛萨罗古树使用行者树皮以强化他们，然后向阿格玛之锤的大地守望者格里夫回报。' FROM `quest_template` WHERE `ID` = 12096 AND `LogDescription` IN ('使用树人的树皮让3个罗萨洛尔古树恢复力量，然后向阿格玛之锤的大地看守者格莱弗复命。','对3个洛萨罗古树使用行者树皮以强化他们，然后向阿格玛之锤的大地守望者格里夫回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12098,'zhCN','寻找因度雷村和因度雷湖的狩法猎人指挥者。' FROM `quest_template` WHERE `ID` = 12098 AND `LogDescription` IN ('在因度雷村和因度雷湖寻找法师猎手部队的指挥官。','寻找因度雷村和因度雷湖的狩法猎人指挥者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12106,'zhCN','调查因度雷村中狩法猎人部队的指挥官，以及因度雷湖。' FROM `quest_template` WHERE `ID` = 12106 AND `LogDescription` IN ('在因度雷村和因度雷湖寻找法师猎手部队的指挥官。','调查因度雷村中狩法猎人部队的指挥官，以及因度雷湖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12135,'zhCN','变装的孤儿监护员希望你在无头骑士纵火之后，帮助扑灭村庄中的火势。等火完全扑灭之后，再和变装的孤儿监护员交谈。' FROM `quest_template` WHERE `ID` = 12135 AND `LogDescription` IN ('穿戏服的孤儿院长希望你在无头骑士发动攻击时帮忙扑灭村子里的所有火焰。完成任务后与穿戏服的孤儿院长谈一谈。','变装的孤儿监护员希望你在无头骑士纵火之后，帮助扑灭村庄中的火势。等火完全扑灭之后，再和变装的孤儿监护员交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12139,'zhCN','戴面具的孤儿监护员要你帮忙扑灭村庄中的火势。等火完全扑灭之后，再和镇上的戴面具的孤儿监护员交谈。' FROM `quest_template` WHERE `ID` = 12139 AND `LogDescription` IN ('戴面具的孤儿院长希望你在无头骑士发动攻击时帮忙扑灭村子里的所有火焰。完成任务后与戴面具的孤儿院长谈一谈。','戴面具的孤儿监护员要你帮忙扑灭村庄中的火势。等火完全扑灭之后，再和镇上的戴面具的孤儿监护员交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12141,'zhCN','与卡鲁克交谈，他就在骁勇要塞西南方的裂鞭水岸。' FROM `quest_template` WHERE `ID` = 12141 AND `LogDescription` IN ('转至无畏要塞西南方的裂鞭海岸，与卡鲁克谈一谈。','与卡鲁克交谈，他就在骁勇要塞西南方的裂鞭水岸。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12169,'zhCN','繁星之眠的看守者裘迪·月歌要求你杀死高阶教徒赞古司。' FROM `quest_template` WHERE `ID` = 12169 AND `LogDescription` IN ('群星之墓的典狱官朱蒂·月歌要你杀死高阶教徒扎古斯。','繁星之眠的看守者裘迪·月歌要求你杀死高阶教徒赞古司。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12195,'zhCN','把5根成年鹿角带给欧尼克瓦营地的‘刀疤’托迈克。' FROM `quest_template` WHERE `ID` = 12195 AND `LogDescription` IN ('将5根成熟的雄鹿角交给欧尼瓦营地的托尔玛克。','把5根成年鹿角带给欧尼克瓦营地的‘刀疤’托迈克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12220,'zhCN','琥珀松小屋的祭师赛苓需要你前往沃达希尔之枝、沃达希尔之心与沃达希尔之泪三处，在其地表之下深处使用地卜师宝珠。' FROM `quest_template` WHERE `ID` = 12220 AND `LogDescription` IN ('琥珀松木营地的圣职者塞瑞恩希望你转至沃达希尔之臂、沃达希尔之心和沃达希尔之泪，然后在地表之下使用地占师的宝珠。','琥珀松小屋的祭师赛苓需要你前往沃达希尔之枝、沃达希尔之心与沃达希尔之泪三处，在其地表之下深处使用地卜师宝珠。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12229,'zhCN','征服堡的风先知灰角需要你从怒牙圣坛和心之血圣坛的熊怪身上获取8瓶疯狂熊怪之血。' FROM `quest_template` WHERE `ID` = 12229 AND `LogDescription` IN ('征服堡的风之先知希尔·灰角要你从心血神殿和怒牙神殿的熊怪身上收集8份疯狂熊怪的血液。','征服堡的风先知灰角需要你从怒牙圣坛和心之血圣坛的熊怪身上获取8瓶疯狂熊怪之血。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12232,'zhCN','毒怨之地的亡灵卫兵莫尔德要你使用攻城铁匠炸弹轰炸5台新壁炉谷弩炮。' FROM `quest_template` WHERE `ID` = 12232 AND `LogDescription` IN ('怨毒镇的亡灵卫兵莫德尔要你转至新壁炉谷，利用攻城锻造师的炸弹炸毁5台新壁炉谷弩炮。','毒怨之地的亡灵卫兵莫尔德要你使用攻城铁匠炸弹轰炸5台新壁炉谷弩炮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12241,'zhCN','征服堡的风先知灰角需要你拿着嫩绿火炬，使用它烧尽沃达希尔树苗。将沃达希尔灰烬交给风先知灰角。' FROM `quest_template` WHERE `ID` = 12241 AND `LogDescription` IN ('征服堡的风之先知希尔·灰角希望你用翠绿火炬去焚烧沃达希尔的树苗。将沃达希尔的灰烬带回去交给风之先知希尔·灰角。','征服堡的风先知灰角需要你拿着嫩绿火炬，使用它烧尽沃达希尔树苗。将沃达希尔灰烬交给风先知灰角。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12266,'zhCN','返回龙眠神殿，并且让纳丽丝知道赛瑞纳尔的任务已经完成了。' FROM `quest_template` WHERE `ID` = 12266 AND `LogDescription` IN ('返回龙眠神殿，告诉纳莉丝你已经完成了瑟里纳尔的任务。','返回龙眠神殿，并且让纳丽丝知道赛瑞纳尔的任务已经完成了。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12308,'zhCN','打开木笼，然后帮助获释的联盟斥候逃离银溪镇。当你抵达琥珀松小屋之后，向都蒙特中尉报告。' FROM `quest_template` WHERE `ID` = 12308 AND `LogDescription` IN ('打开木笼，帮助联盟斥候逃出银溪镇。抵达琥珀松木营地后向杜蒙特中尉汇报情况。','打开木笼，然后帮助获释的联盟斥候逃离银溪镇。当你抵达琥珀松小屋之后，向都蒙特中尉报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12310,'zhCN','都蒙特中尉要你去林边岗哨杀死弗拉戴克，以及7名银溪猎人。' FROM `quest_template` WHERE `ID` = 12310 AND `LogDescription` IN ('杜蒙特中尉要你转至林边哨站，杀死弗拉德克以及7名银溪镇猎人。','都蒙特中尉要你去林边岗哨杀死弗拉戴克，以及7名银溪猎人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12313,'zhCN','和黑铁酒吧的啤酒节间谍交谈。' FROM `quest_template` WHERE `ID` = 12313 AND `LogDescription` IN ('进入黑石深渊，与黑铁酒吧的美酒节间谍谈一谈。','和黑铁酒吧的啤酒节间谍交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12323,'zhCN','使用烟雾弹来把20个风险投资公司离群者从建筑物驱逐出去，然后向士官当尼报告。' FROM `quest_template` WHERE `ID` = 12323 AND `LogDescription` IN ('利用烟雾炸弹迫使20名风险投资公司游荡者逃出他们的藏身之地，然后向杜内恩中士复命。','使用烟雾弹来把20个风险投资公司离群者从建筑物驱逐出去，然后向士官当尼报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12324,'zhCN','用烟雾弹把20个风险投资公司离群者从建筑物驱逐出去，然后向石卫士狂暴图腾报告。' FROM `quest_template` WHERE `ID` = 12324 AND `LogDescription` IN ('利用烟雾炸弹迫使20名风险投资公司游荡者逃出他们的藏身之地，然后向石头守卫诺卡·怒火图腾复命。','用烟雾弹把20个风险投资公司离群者从建筑物驱逐出去，然后向石卫士狂暴图腾报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12329,'zhCN','与白松贸易站的莎夏交谈。' FROM `quest_template` WHERE `ID` = 12329 AND `LogDescription` IN ('与白松商栈的萨莎谈一谈。','与白松贸易站的莎夏交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12454,'zhCN','翡翠龙殿的‘花园看守者’尼夏拉请求你杀死5头翡翠天爪。' FROM `quest_template` WHERE `ID` = 12454 AND `LogDescription` IN ('翡翠巨龙圣地的护园者尼瑟拉要你去杀死5只翡翠天爪枭。','翡翠龙殿的‘花园看守者’尼夏拉请求你杀死5头翡翠天爪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12581,'zhCN','杀死‘无心者’阿楚依思。$B$B进行援救的过程中，强烈建议需要朋友的协助，穆斗没有办法陪你进行这项任务。' FROM `quest_template` WHERE `ID` = 12581 AND `LogDescription` IN ('杀死残忍的阿图里斯。$B$B莫乌德不能陪你执行这项任务，因此你最好召集其它伙伴帮忙。','杀死‘无心者’阿楚依思。$B$B进行援救的过程中，强烈建议需要朋友的协助，穆斗没有办法陪你进行这项任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12586,'zhCN','与的交谈。' FROM `quest_template` WHERE `ID` = 12586 AND `LogDescription` IN ('与<x>的<x>交谈。','与的交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12667,'zhCN','到奎兹伦祭坛找出奎兹伦之灵。' FROM `quest_template` WHERE `ID` = 12667 AND `LogDescription` IN ('转至奎丝鲁恩祭坛，寻找奎丝鲁恩之魂。','到奎兹伦祭坛找出奎兹伦之灵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12668,'zhCN','奎兹伦之灵要你在她的灵魂圣水器附近毁灭12个食人妖，不管是奎兹伦崇拜者或蛇触狂战士都可以。$B$B你只能在完成这任务之后才回去她的祭坛找她。' FROM `quest_template` WHERE `ID` = 12668 AND `LogDescription` IN ('奎丝鲁恩之魂要你在她的灵魂之泉附近杀死12个巨魔，奎丝鲁恩崇拜者或蛇灵狂暴者都可以。$B$B完成任务之后回到奎丝鲁恩祭坛向她复命。','奎兹伦之灵要你在她的灵魂圣水器附近毁灭12个食人妖，不管是奎兹伦崇拜者或蛇触狂战士都可以。$B$B你只能在完成这任务之后才回去她的祭坛找她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12691,'zhCN','从附近的休拉萨守护者身上取得巨型石头钥匙然后带到造物者瞰台的古旧石箱处。' FROM `quest_template` WHERE `ID` = 12691 AND `LogDescription` IN ('从索拉查卫士身上取得巨型石钥匙，用它打开造物者悬台上的古旧石箱。','从附近的休拉萨守护者身上取得巨型石头钥匙然后带到造物者瞰台的古旧石箱处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12713,'zhCN','黯黑守望的史戴芬要你击败德拉库鲁。$B$B如果你把迷惑颈饰搞丢了，返回黯黑守望的史戴芬处再拿一个。' FROM `quest_template` WHERE `ID` = 12713 AND `LogDescription` IN ('黑锋哨站的斯特凡要求你击败达库鲁。$b$b如果你丢失了迷惑项圈，可以返回黑锋哨站的斯特凡那里去再要一个。','黯黑守望的史戴芬要你击败德拉库鲁。$B$B如果你把迷惑颈饰搞丢了，返回黯黑守望的史戴芬处再拿一个。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12714,'zhCN','返回死亡止境，向瓦拉纳尔王子报到。' FROM `quest_template` WHERE `ID` = 12714 AND `LogDescription` IN ('回到死亡裂口，向瓦拉纳王子报到。','返回死亡止境，向瓦拉纳尔王子报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12726,'zhCN','苏睨要你到风暴工匠沙洲用暴风雨之鼓帮助骇风吞噬3个风暴亡魄和3个季风亡魄。' FROM `quest_template` WHERE `ID` = 12726 AND `LogDescription` IN ('索乌尼要你在雷暴台地使用雷雨之鼓，帮助海波恩吞噬3个风暴亡魂和3个流水之魂。','苏睨要你到风暴工匠沙洲用暴风雨之鼓帮助骇风吞噬3个风暴亡魄和3个季风亡魄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12737,'zhCN','雨颂者之蓬的苏睨要你前往造物者栖所西北边的风暴工匠沙洲，并在8堆湿润的肥沃土堆附近演奏丰饶号角。' FROM `quest_template` WHERE `ID` = 12737 AND `LogDescription` IN ('雨声树屋的索乌尼要你转至造物者之座西北方的雷暴台地，在8堆肥沃的土堆附近吹响丰饶号角。','雨颂者之蓬的苏睨要你前往造物者栖所西北边的风暴工匠沙洲，并在8堆湿润的肥沃土堆附近演奏丰饶号角。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12738,'zhCN','到赤红之焰礼拜堂向骑士指挥官瘟疫之拳报到。' FROM `quest_template` WHERE `ID` = 12738 AND `LogDescription` IN ('到赤色烈焰礼拜堂去，向骑士团指挥官普雷菲斯特报到。','到赤红之焰礼拜堂向骑士指挥官瘟疫之拳报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12758,'zhCN','从诈咧挖掘场的风险投资公司装置上取得风险投资公司爆裂物，使用它们来取得风暴看守者的头颅。将风暴看守者的头颅带到狂心之丘交给瑞杰克。' FROM `quest_template` WHERE `ID` = 12758 AND `LogDescription` IN ('转至斯温迪格林挖掘场，从风险投资公司的驻地搞到风险投资公司炸药，然后使用它们获得风暴看守的头盔。将风暴看守的头盔交给狂心岭的雷耶克。','从诈咧挖掘场的风险投资公司装置上取得风险投资公司爆裂物，使用它们来取得风暴看守者的头颅。将风暴看守者的头颅带到狂心之丘交给瑞杰克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12786,'zhCN','大药剂师普崔司要你把这颗双重染疫的大脑交给雷霆崖的炼金师夏睨。' FROM `quest_template` WHERE `ID` = 12786 AND `LogDescription` IN ('大药剂师普特雷斯要求你将双天灾脑质交给雷霆崖的药剂师查恩尼。','大药剂师普崔司要你把这颗双重染疫的大脑交给雷霆崖的炼金师夏睨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12787,'zhCN','大药剂师普崔司要你把这颗双重染疫的大脑交给幽暗城的药剂大师法拉尼尔。' FROM `quest_template` WHERE `ID` = 12787 AND `LogDescription` IN ('大药剂师普特雷斯要求你将双天灾脑质交给幽暗城的大药剂师法拉尼尔。','大药剂师普崔司要你把这颗双重染疫的大脑交给幽暗城的药剂大师法拉尼尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12788,'zhCN','大药剂师普崔司要你把这颗双重染疫的大脑交给银月城的药剂师提琵希。' FROM `quest_template` WHERE `ID` = 12788 AND `LogDescription` IN ('大药剂师普特雷斯要求你将双天灾脑质交给银月城的药剂师泰比丝。','大药剂师普崔司要你把这颗双重染疫的大脑交给银月城的药剂师提琵希。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12799,'zhCN','希伯伐洛克的阿尔纳斯上尉要你去萨金之池从迷失的德拉克瑞灵魂身上收集5个上古魂能。' FROM `quest_template` WHERE `ID` = 12799 AND `LogDescription` IN ('赫布瓦罗的阿纳斯上尉要求你转至扎尔金之池，从迷失的达卡莱灵魂身上收集5份上古灵质。','希伯伐洛克的阿尔纳斯上尉要你去萨金之池从迷失的德拉克瑞灵魂身上收集5个上古魂能。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12800,'zhCN','到布洛米尔向天谴指挥官萨拉诺报到。' FROM `quest_template` WHERE `ID` = 12800 AND `LogDescription` IN ('向布洛米尔的天灾指挥官萨拉诺尔报到。','到布洛米尔向天谴指挥官萨拉诺报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12801,'zhCN','击败银色黎明的部队，并且发现黎明之光。$B$B要是你成功活了下来，就向大领主达瑞安·莫格莱尼报告。' FROM `quest_template` WHERE `ID` = 12801 AND `LogDescription` IN ('击败银色黎明的部队，揭开黎明之光的秘密。$B$B如果你活着从战场上归来，就去向大领主达里安·莫格莱尼复命。','击败银色黎明的部队，并且发现黎明之光。$B$B要是你成功活了下来，就向大领主达瑞安·莫格莱尼报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12810,'zhCN','死亡高岗的指挥统领艾睿特要你用血囊装满10只极饿的大白鲨的鲜血。' FROM `quest_template` WHERE `ID` = 12810 AND `LogDescription` IN ('死亡高地的高级指挥官埃雷特要求你用10只饥饿的巨鲨的血装满血囊。','死亡高岗的指挥统领艾睿特要你用血囊装满10只极饿的大白鲨的鲜血。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12824,'zhCN','回去K3找瑞基特。' FROM `quest_template` WHERE `ID` = 12824 AND `LogDescription` IN ('回K3向莉吉特复命。','回去K3找瑞基特。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12846,'zhCN','在希弗尔达村的北部找出凋落矿坑的入口，然后找出关于奇夫·炫嘶所在位置的线索。' FROM `quest_template` WHERE `ID` = 12846 AND `LogDescription` IN ('转至希弗列尔达村的北部，找到荒弃矿洞的入口，并寻找西弗·菲兹巴克的下落。','在希弗尔达村的北部找出凋落矿坑的入口，然后找出关于奇夫·炫嘶所在位置的线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12847,'zhCN','杀死大主教兰格瑞，然后在他的尸体旁召唤艾睿特之门。等指挥统领艾睿特讯问完大主教的灵魂之后，在赤红大教堂与他交谈。' FROM `quest_template` WHERE `ID` = 12847 AND `LogDescription` IN ('杀死大主教兰德雷，并在他的尸体旁召唤出埃雷特之门。等高级指挥官埃雷特从大主教的灵魂那里拷问出情报以后，在赤色大教堂内与他谈一谈。','杀死大主教兰格瑞，然后在他的尸体旁召唤艾睿特之门。等指挥统领艾睿特讯问完大主教的灵魂之后，在赤红大教堂与他交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12865,'zhCN','在霜堡的弗尤林·霜眉要求你，猎取8片新鲜寒冰犀牛肉，并用来喂饱镇上的风暴顶雄鹰。' FROM `quest_template` WHERE `ID` = 12865 AND `LogDescription` IN ('冰霜堡的弗亚林·霜眉希望你收集8块新鲜的冰犀牛肉，然后将它们喂食给小镇上方的雷羽鹰。','在霜堡的弗尤林·霜眉要求你，猎取8片新鲜寒冰犀牛肉，并用来喂饱镇上的风暴顶雄鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12872,'zhCN','从管理员梅查顿那取回诺甘农之壳。拿到之后立刻使用布莱恩的通讯器联络布莱恩·铜须。$B$B要是你弄丢了布莱恩的通讯器，跟霜堡的考古学家安多林再拿一个。' FROM `quest_template` WHERE `ID` = 12872 AND `LogDescription` IN ('从文件员麦卡顿那里拿到诺甘农之壳。','从管理员梅查顿那取回诺甘农之壳。拿到之后立刻使用布莱恩的通讯器联络布莱恩·铜须。$B$B要是你弄丢了布莱恩的通讯器，跟霜堡的考古学家安多林再拿一个。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12876,'zhCN','霜堡的弗尤林·霜眉要你杀死10个风暴冶炼入侵者。' FROM `quest_template` WHERE `ID` = 12876 AND `LogDescription` IN ('冰霜堡的弗亚林·霜眉要你杀死10个雷铸铁矮人入侵者。','霜堡的弗尤林·霜眉要你杀死10个风暴冶炼入侵者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12878,'zhCN','足迹冷原的克里图斯，向你提供了关于找到诺甘农之核的资讯。' FROM `quest_template` WHERE `ID` = 12878 AND `LogDescription` IN ('山底平原的克莱特乌斯已经把诺甘农之核的位置告诉了你。','足迹冷原的克里图斯，向你提供了关于找到诺甘农之核的资讯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12907,'zhCN','凋落矿坑的残酷的米欧瑞德要你杀死贾尔赫。' FROM `quest_template` WHERE `ID` = 12907 AND `LogDescription` IN ('荒弃矿洞内的残酷的米尔德蕾命令你去处死加哈尔。','凋落矿坑的残酷的米欧瑞德要你杀死贾尔赫。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12922,'zhCN','你必须从霜域湖的沸腾亡魄身上收集10个狂烈火花，然后在斐雍之砧使用它们。' FROM `quest_template` WHERE `ID` = 12922 AND `LogDescription` IN ('从霜原湖的火热的亡魂身上收集10份狂怒火花，然后转至弗约恩之砧，使用那里的铁砧。','你必须从霜域湖的沸腾亡魄身上收集10个狂烈火花，然后在斐雍之砧使用它们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12928,'zhCN','从管理员梅查顿那取回诺甘农之壳。一旦你完成了以后，就用布莱恩的通讯器联络布莱恩·铜须。$B$B如果你弄丢了布莱恩的通讯器，去找葛罗姆亚什失事地的摩特哈·风诞谈谈。' FROM `quest_template` WHERE `ID` = 12928 AND `LogDescription` IN ('从文件员麦卡顿那里拿到诺甘农之壳。','从管理员梅查顿那取回诺甘农之壳。一旦你完成了以后，就用布莱恩的通讯器联络布莱恩·铜须。$B$B如果你弄丢了布莱恩的通讯器，去找葛罗姆亚什失事地的摩特哈·风诞谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12931,'zhCN','‘塑岩者’石崖要你杀死10个风暴冶炼进攻者，然后回到石崖避难所向他回报。杀死风暴冶炼劫掠者或风暴冶炼劫夺者都可以。' FROM `quest_template` WHERE `ID` = 12931 AND `LogDescription` IN ('塑石者布德克拉格希望你杀死总计10名雷铸袭击者或雷铸掠夺者，然后返回布德克拉格庇护所向他复命。','‘塑岩者’石崖要你杀死10个风暴冶炼进攻者，然后回到石崖避难所向他回报。杀死风暴冶炼劫掠者或风暴冶炼劫夺者都可以。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12969,'zhCN','挑战艾格奈塔·泰斯多达以拯救奇夫·嘶炫。成功之后回去找布伦希尔达村的‘巫婆’洛莉拉。' FROM `quest_template` WHERE `ID` = 12969 AND `LogDescription` IN ('向安格妮塔·泰斯多达尔发起挑战，救出西弗·菲兹巴克。成功之后，向布伦希尔达村的女巫洛莉拉复命。','挑战艾格奈塔·泰斯多达以拯救奇夫·嘶炫。成功之后回去找布伦希尔达村的‘巫婆’洛莉拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12973,'zhCN','陪同布莱恩·铜须，搭乘其飞行器前往霜堡。' FROM `quest_template` WHERE `ID` = 12973 AND `LogDescription` IN ('与布莱恩·铜须及其飞行器一起返回冰霜堡。','陪同布莱恩·铜须，搭乘其飞行器前往霜堡。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12988,'zhCN','用石崖的炸弹摧毁北方电光熔炉、中央电光熔炉以及南方电光熔炉，然后回到石崖避难所向‘塑岩者’石崖回报。' FROM `quest_template` WHERE `ID` = 12988 AND `LogDescription` IN ('使用布德克拉格的炸弹摧毁北部闪电熔炉、中部闪电熔炉和南部闪电熔炉，然后回到布德克拉格庇护所，向塑石者布德克拉格复命。','用石崖的炸弹摧毁北方电光熔炉、中央电光熔炉以及南方电光熔炉，然后回到石崖避难所向‘塑岩者’石崖回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 12990,'zhCN','把约恩·乐卡夫特要的材料带给他，避免一死，并且学会一个很酷的新法术。' FROM `quest_template` WHERE `ID` = 12990 AND `LogDescription` IN ('为Jon LeCraft带一些材料来，防止他迅速死亡，然后学会一个很棒的新法术。','把约恩·乐卡夫特要的材料带给他，避免一死，并且学会一个很酷的新法术。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13000,'zhCN','血卫士洛嘉要你去东边的吉摩拉克兽穴，并取得6张座狼毛皮。' FROM `quest_template` WHERE `ID` = 13000 AND `LogDescription` IN ('血卫士洛尔加要你转至东边的基莫拉克之巢，收集6张座狼的毛皮。','血卫士洛嘉要你去东边的吉摩拉克兽穴，并取得6张座狼毛皮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13070,'zhCN','在寒冰皇冠的先锋驻地，向攻城大师费兹克报到。' FROM `quest_template` WHERE `ID` = 13070 AND `LogDescription` IN ('转至冰冠冰川的银色前线基地，向攻城大师菲斯克报到。','在寒冰皇冠的先锋驻地，向攻城大师费兹克报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13119,'zhCN','杀掉召唤大师札洛德，并使用他的召唤法杖摧毁四座召唤祭坛。完成之后，回到黑色守望，向黑骑兵亚尔利回报。' FROM `quest_template` WHERE `ID` = 13119 AND `LogDescription` IN ('杀死召唤大师扎洛德，用他的法杖摧毁第一座、第二座、第三座和第四座召唤祭坛。完成任务后返回黑色观察站，向黑暗骑士阿尔蕾复命。','杀掉召唤大师札洛德，并使用他的召唤法杖摧毁四座召唤祭坛。完成之后，回到黑色守望，向黑骑兵亚尔利回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13162,'zhCN','苦难高岗上奸诈的维瑞希要你杀死冰霜骑士萨弗。' FROM `quest_template` WHERE `ID` = 13162 AND `LogDescription` IN ('苦难高地的狡诈者维雷斯要你杀死萨芙，冰霜骑士。','苦难高岗上奸诈的维瑞希要你杀死冰霜骑士萨弗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13207,'zhCN','布莱恩·铜须要求你和他一道寻找岩石大厅里的秘密。' FROM `quest_template` WHERE `ID` = 13207 AND `LogDescription` IN ('布莱恩·铜须希望你能与他结伴而行，揭开岩石大厅的秘密。','布莱恩·铜须要求你和他一道寻找岩石大厅里的秘密。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13221,'zhCN','护送卡玛洛斯神父至安全之处，并向破天者号上的虔诚的亚柏萨伦回报。' FROM `quest_template` WHERE `ID` = 13221 AND `LogDescription` IN ('护送卡玛洛斯神父逃离险境，然后向破天号上的虔诚的阿布萨兰报告。','护送卡玛洛斯神父至安全之处，并向破天者号上的虔诚的亚柏萨伦回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13228,'zhCN','搭乘着奥格林之锤的寇姆·黑疤要求你，前往破碎前线并询问垂死的狂战士，以了解发生的事。' FROM `quest_template` WHERE `ID` = 13228 AND `LogDescription` IN ('奥格瑞姆之锤的考尔姆·黑痕要你转至破碎前线，询问一名濒死的狂战士，然后向他汇报你收集到的情报。','搭乘着奥格林之锤的寇姆·黑疤要求你，前往破碎前线并询问垂死的狂战士，以了解发生的事。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13229,'zhCN','护送卡玛洛斯神父至安全之处，并向奥格林之锤上的凯尔坦修士回报。' FROM `quest_template` WHERE `ID` = 13229 AND `LogDescription` IN ('护送卡玛洛斯神父逃离险境，然后向奥格瑞姆之锤的凯尔坦修士报告。','护送卡玛洛斯神父至安全之处，并向奥格林之锤上的凯尔坦修士回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13251,'zhCN','达拉然的大法师朗达拉克要求你，带回纳斯雷兹姆家乡的神器。$B$B这个任务只能在英雄难度下完成。' FROM `quest_template` WHERE `ID` = 13251 AND `LogDescription` IN ('达拉然的大法师兰达洛克要你将纳斯雷兹姆家园的圣物交给他。$B$B该任务必须在英雄难度下完成。','达拉然的大法师朗达拉克要求你，带回纳斯雷兹姆家乡的神器。$B$B这个任务只能在英雄难度下完成。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13254,'zhCN','达拉然的大法师朗达拉克要求你，带回阿努巴拉克的空王冠。$B$B这个任务只能在英雄难度下完成。' FROM `quest_template` WHERE `ID` = 13254 AND `LogDescription` IN ('达拉然的大法师兰达洛克要你将阿努巴拉克的王冠交给他。$B$B该任务必须在英雄难度下完成。','达拉然的大法师朗达拉克要求你，带回阿努巴拉克的空王冠。$B$B这个任务只能在英雄难度下完成。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13267,'zhCN','协助索尔与希瓦娜斯夺回部落的幽暗城。成功以后向索尔回报。' FROM `quest_template` WHERE `ID` = 13267 AND `LogDescription` IN ('帮助萨尔和希尔瓦娜斯为部落夺回幽暗城。$B$B完成任务后向萨尔复命。','协助索尔与希瓦娜斯夺回部落的幽暗城。成功以后向索尔回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13271,'zhCN','在纳兹安那克:遗忘深渊中调查，找出那个附近声音的来源。' FROM `quest_template` WHERE `ID` = 13271 AND `LogDescription` IN ('在纳扎纳克：遗忘深渊里调查这个声音的来源。','在纳兹安那克:遗忘深渊中调查，找出那个附近声音的来源。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13312,'zhCN','击败邪恶的葛林克尔然后回报奥格林之锤上的寇尔提拉·亡织者。' FROM `quest_template` WHERE `ID` = 13312 AND `LogDescription` IN ('击败邪恶的格姆克尔，然后向奥格瑞姆之锤的库尔迪拉·织亡者复命。','击败邪恶的葛林克尔然后回报奥格林之锤上的寇尔提拉·亡织者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13328,'zhCN','将破损的惊怖裂片、破损的绝望裂片、破损的苦难裂片，带回来给奥格林之锤上的寇尔提拉·亡织者。' FROM `quest_template` WHERE `ID` = 13328 AND `LogDescription` IN ('将破损的绝望碎片、破损的恐惧碎片和破损的苦难碎片交给奥格瑞姆之锤的库尔迪拉·织亡者。','将破损的惊怖裂片、破损的绝望裂片、破损的苦难裂片，带回来给奥格林之锤上的寇尔提拉·亡织者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13337,'zhCN','击败邪恶的葛林克尔然后回报破天者号上的萨沙理安。' FROM `quest_template` WHERE `ID` = 13337 AND `LogDescription` IN ('击败邪恶的格姆克尔，然后向破天号的萨萨里安复命。','击败邪恶的葛林克尔然后回报破天者号上的萨沙理安。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13339,'zhCN','将破损的惊怖裂片、破损的绝望裂片、破损的苦难裂片，带回来给破天者号上的萨沙理安。' FROM `quest_template` WHERE `ID` = 13339 AND `LogDescription` IN ('将破损的绝望碎片、破损的恐惧碎片和破损的苦难碎片交给破天号的萨萨里安。','将破损的惊怖裂片、破损的绝望裂片、破损的苦难裂片，带回来给破天者号上的萨沙理安。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13371,'zhCN','利用暴风要塞内的传送门前往幽暗城，抵达目的地时向布洛·熊皮报到。' FROM `quest_template` WHERE `ID` = 13371 AND `LogDescription` IN ('使用暴风要塞内的通往幽暗城的传送门转至幽暗城。到达目的地之后，向布罗尔·熊皮报到。','利用暴风要塞内的传送门前往幽暗城，抵达目的地时向布洛·熊皮报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13377,'zhCN','协助瓦里安·乌瑞恩国王与珍娜·普劳德摩尔女士逮捕大药剂师普崔司!成功之后向瓦里安·乌瑞恩国王回报。' FROM `quest_template` WHERE `ID` = 13377 AND `LogDescription` IN ('协助瓦里安·乌瑞恩国王和吉安娜·普罗德摩尔，剿灭大药剂师普特雷斯！$B$B成功之后，向瓦里安·乌瑞恩国王报告。','协助瓦里安·乌瑞恩国王与珍娜·普劳德摩尔女士逮捕大药剂师普崔司!成功之后向瓦里安·乌瑞恩国王回报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13379,'zhCN','与偏激工程师泰兹菈谈话。' FROM `quest_template` WHERE `ID` = 13379 AND `LogDescription` IN ('与边缘技师塔兹拉谈一谈。','与偏激工程师泰兹菈谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13388,'zhCN','冰冠城塞底下的坎达尔上尉要你去附近的萨钢炸弹堆点燃引信。' FROM `quest_template` WHERE `ID` = 13388 AND `LogDescription` IN ('冰冠堡垒下面的肯达尔上尉要你转至附近的萨隆邪铁炸弹堆旁边，点燃引线。','冰冠城塞底下的坎达尔上尉要你去附近的萨钢炸弹堆点燃引信。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13524,'zhCN','打开木笼，然后帮助获释的联盟斥候逃离银溪镇。当你抵达琥珀松小屋之后，向都蒙特中尉报告。' FROM `quest_template` WHERE `ID` = 13524 AND `LogDescription` IN ('打开木笼，帮助联盟斥候逃出银溪镇。抵达琥珀松木营地后向杜蒙特中尉汇报情况。','打开木笼，然后帮助获释的联盟斥候逃离银溪镇。当你抵达琥珀松小屋之后，向都蒙特中尉报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13692,'zhCN','水晶之歌森林的老人巴洛要你帮他找回骑士位阶之剑。' FROM `quest_template` WHERE `ID` = 13692 AND `LogDescription` IN ('晶歌森林的老渔夫巴尔洛要你把骑士之剑交给他。','水晶之歌森林的老人巴洛要你帮他找回骑士位阶之剑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13845,'zhCN','把这个密封的毒药瓶交给达拉然下水道的炼金师席尼斯拉。' FROM `quest_template` WHERE `ID` = 13845 AND `LogDescription` IN ('将密封的毒药瓶交给达拉然下水道的炼金师辛奈斯拉。','把这个密封的毒药瓶交给达拉然下水道的炼金师席尼斯拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13887,'zhCN','带4个毒皮暴掠龙蛋给沼泽地东南边的莫维克。' FROM `quest_template` WHERE `ID` = 13887 AND `LogDescription` IN ('把4枚毒皮暴掠龙蛋带给位于沼泽地东南的莫维克。','带4个毒皮暴掠龙蛋给沼泽地东南边的莫维克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13903,'zhCN','你的毒皮小暴掠龙要你喂它10片异种虫肉。' FROM `quest_template` WHERE `ID` = 13903 AND `LogDescription` IN ('你的毒皮暴掠龙幼崽想要你喂它10块异种蝎肉。','你的毒皮小暴掠龙要你喂它10片异种虫肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 13917,'zhCN','你的毒皮小暴掠龙要你喂它10片异种虫肉。' FROM `quest_template` WHERE `ID` = 13917 AND `LogDescription` IN ('你的毒皮暴掠龙幼崽想要你喂它10块异种蝎肉。','你的毒皮小暴掠龙要你喂它10片异种虫肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14152,'zhCN','前往北海杀掉正在攻击浪峰号的8个科瓦迪尔狂战士及3个科瓦迪尔鱼叉手。' FROM `quest_template` WHERE `ID` = 14152 AND `LogDescription` IN ('转至北海，消灭攻击浪巅号的8个克瓦迪尔狂暴者和3个克瓦迪尔持戟者。','前往北海杀掉正在攻击浪峰号的8个科瓦迪尔狂战士及3个科瓦迪尔鱼叉手。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14204,'zhCN','向西部荒野哨兵岭的格莱恩·硬斗篷汇报。' FROM `quest_template` WHERE `ID` = 14204 AND `LogDescription` IN ('向西部荒野哨兵岭的格里安·斯托曼报到。','向西部荒野哨兵岭的格莱恩·硬斗篷汇报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14205,'zhCN','向荆棘谷北部叛军营地的约瓦中士汇报。' FROM `quest_template` WHERE `ID` = 14205 AND `LogDescription` IN ('向北荆棘谷反抗军营地的约瓦中士报到。','向荆棘谷北部叛军营地的约瓦中士汇报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14206,'zhCN','向荆棘谷南部藏宝海湾的克兰克·嘶泡汇报。' FROM `quest_template` WHERE `ID` = 14206 AND `LogDescription` IN ('向荆棘谷南部藏宝海湾的克兰克·菲兹巴布报到。','向荆棘谷南部藏宝海湾的克兰克·嘶泡汇报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14207,'zhCN','去找守望堡的军需官朗格尔斯。' FROM `quest_template` WHERE `ID` = 14207 AND `LogDescription` IN ('向守望堡的军需官朗格兹报到。','去找守望堡的军需官朗格尔斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14208,'zhCN','去找暮色森林夜色镇的指挥官阿尔泰娅·埃伯洛克。' FROM `quest_template` WHERE `ID` = 14208 AND `LogDescription` IN ('向暮色森林夜色镇的指挥官阿尔泰娅·埃伯洛克报到。','去找暮色森林夜色镇的指挥官阿尔泰娅·埃伯洛克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14209,'zhCN','向红脊山脉湖畔镇的黑夫卫兵汇报。' FROM `quest_template` WHERE `ID` = 14209 AND `LogDescription` IN ('向赤脊山湖畔镇的守卫豪伊报到。','向红脊山脉湖畔镇的黑夫卫兵汇报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14349,'zhCN','出发到幽暗城找希瓦娜斯·风行者谈话。' FROM `quest_template` WHERE `ID` = 14349 AND `LogDescription` IN ('到幽暗城去与希尔瓦娜斯女王谈一谈。','出发到幽暗城找希瓦娜斯·风行者谈话。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14351,'zhCN','把达萨利亚的奖状交给幽暗城的贝拉戈·血拳。' FROM `quest_template` WHERE `ID` = 14351 AND `LogDescription` IN ('把达萨利亚的密封褒奖状交给幽暗城的布拉贡·血拳。','把达萨利亚的奖状交给幽暗城的贝拉戈·血拳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14352,'zhCN','把小卷轴交给幽暗城的贝拉戈·血拳。' FROM `quest_template` WHERE `ID` = 14352 AND `LogDescription` IN ('把小卷轴交给幽暗城的布拉贡·血拳。','把小卷轴交给幽暗城的贝拉戈·血拳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14353,'zhCN','把玛克林大使的头颅交给幽暗城的贝拉戈·血拳。' FROM `quest_template` WHERE `ID` = 14353 AND `LogDescription` IN ('将玛克林大师的信物交给幽暗城的布拉贡·血拳。','把玛克林大使的头颅交给幽暗城的贝拉戈·血拳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14418,'zhCN','将安德隆的帐本交给幽暗城黑暗女王大厅里的艾尔瑞克·霍金斯。' FROM `quest_template` WHERE `ID` = 14418 AND `LogDescription` IN ('将安德隆的账本交给幽暗城黑暗女王大厅里的霍克金斯。','将安德隆的帐本交给幽暗城黑暗女王大厅里的艾尔瑞克·霍金斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14420,'zhCN','取得阿斯托的介绍信，并将其交给盗贼区的米奈特·卡加德。' FROM `quest_template` WHERE `ID` = 14420 AND `LogDescription` IN ('得到阿斯托的介绍信，并将其交给盗贼区的米奈特·卡加德。','取得阿斯托的介绍信，并将其交给盗贼区的米奈特·卡加德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14421,'zhCN','将安德隆的帐本交给幽暗城盗贼区的米奈特·卡加德' FROM `quest_template` WHERE `ID` = 14421 AND `LogDescription` IN ('将阿斯托的账本交给幽暗城盗贼区的米奈特·卡加德。','将安德隆的帐本交给幽暗城盗贼区的米奈特·卡加德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14438,'zhCN','杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村找奥莫·雷角。' FROM `quest_template` WHERE `ID` = 14438 AND `LogDescription` IN ('杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向艾莫·雷角复命。','杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村找奥莫·雷角。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14439,'zhCN','与雷霆崖的贝恩·血蹄交谈。' FROM `quest_template` WHERE `ID` = 14439 AND `LogDescription` IN ('和雷霆崖的贝恩·血蹄谈一谈。','与雷霆崖的贝恩·血蹄交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 14483,'zhCN','把褪色的可爱邀请卡拿给奥格玛的警探史内卜·凸栓。' FROM `quest_template` WHERE `ID` = 14483 AND `LogDescription` IN ('将褪色的情人节卡片交给奥格瑞玛的侦探斯奈普·滑栓。','把褪色的可爱邀请卡拿给奥格玛的警探史内卜·凸栓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17000,'zhCN','该死的迪菲亚盗贼来了，把我们的补给洗劫一空！我们对他们做了什么?当然，除了在他们决定背叛我们之前喂饱了他们。我不能容忍！$B$B你可以在离这里不远的东面找到他们的营地，在加洛德登陆点。让他们见鬼去吧，然后归还那些物资，我会给你们适当的补偿。' FROM `quest_template` WHERE `ID` = 17000 AND `LogDescription` IN ('将失窃的补给品归还给麦克卢尔老爹。','该死的迪菲亚盗贼来了，把我们的补给洗劫一空！我们对他们做了什么?当然，除了在他们决定背叛我们之前喂饱了他们。我不能容忍！$B$B你可以在离这里不远的东面找到他们的营地，在加洛德登陆点。让他们见鬼去吧，然后归还那些物资，我会给你们适当的补偿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17001,'zhCN','将4条镶嵌宝石的蜘蛛丝交还给萨瑞恩・博丁<商人>.' FROM `quest_template` WHERE `ID` = 17001 AND `LogDescription` IN ('将4份宝石镶嵌的蜘蛛丝交给萨林·布登。','将4条镶嵌宝石的蜘蛛丝交还给萨瑞恩・博丁<商人>.')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17002,'zhCN','你好，思考者。我的主人要求我寻找一艘船，来完成我们仆人无法完成的任务。$B$B你看起来是个能干的人$R。你能前往石板湖，从流浪巫师那里为主人找回10颗耗尽的法力宝石吗?主人总是对那些愿意帮助他的人慷慨大方。' FROM `quest_template` WHERE `ID` = 17002 AND `LogDescription` IN ('找回10颗耗尽的法力宝石，并回到阿佐拉之塔。','你好，思考者。我的主人要求我寻找一艘船，来完成我们仆人无法完成的任务。$B$B你看起来是个能干的人$R。你能前往石板湖，从流浪巫师那里为主人找回10颗耗尽的法力宝石吗?主人总是对那些愿意帮助他的人慷慨大方。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17004,'zhCN','好像鱼人的侵扰还不够糟糕，我们的边境上还有豺狼人在啃食。如果这不是一个问题，那就是另一个问题！$B$B为了王国和艾尔文人民讨回公道，在这个威胁成为真正的问题之前解决它。从豺狼人步兵那里给我带来6把豺狼人之刃，从他们的溃兵那里给我带来10把豺狼人之斧。$B$B你可以沿着石板湖的北面和西北面找到他们的营地。如果你这样做了，暴风城军队一定会给你相应的奖励。' FROM `quest_template` WHERE `ID` = 17004 AND `LogDescription` IN ('取回6把豺狼人利刃和10把豺狼人斧头，并回到东艾尔文桥的守卫托马斯那里。','好像鱼人的侵扰还不够糟糕，我们的边境上还有豺狼人在啃食。如果这不是一个问题，那就是另一个问题！$B$B为了王国和艾尔文人民讨回公道，在这个威胁成为真正的问题之前解决它。从豺狼人步兵那里给我带来6把豺狼人之刃，从他们的溃兵那里给我带来10把豺狼人之斧。$B$B你可以沿着石板湖的北面和西北面找到他们的营地。如果你这样做了，暴风城军队一定会给你相应的奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17005,'zhCN','我最亲爱的伊迈尔达，虽然你已经搬到了暴风城，但我希望你知道，任何距离都无法将我们分开。我对你的爱就像燃烧的太阳。你将永远拥有我的一片心。永远不要忘记$B$B-伊森$B$B我应该尝试把这张纸条还给伊迈尔达。她可能会想知道伊森的感受。' FROM `quest_template` WHERE `ID` = 17005 AND `LogDescription` IN ('将污迹斑斑的便条归还给暴风城的伊梅尔达。','我最亲爱的伊迈尔达，虽然你已经搬到了暴风城，但我希望你知道，任何距离都无法将我们分开。我对你的爱就像燃烧的太阳。你将永远拥有我的一片心。永远不要忘记$B$B-伊森$B$B我应该尝试把这张纸条还给伊迈尔达。她可能会想知道伊森的感受。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17006,'zhCN','英雄，我有麻烦了。我们的斥候报告说，有一批运往湖畔镇的货物，被迪菲亚盗贼截获了。我需要你去把那批货取回来，给迪菲亚盗贼一点颜色看看。$B$B我认为他们没有时间把那批货转移到安全屋。似乎有一小队迪菲亚盗贼，正在这里的东面看守货物。$B$B我很遗憾不能分出人手，但如果你消灭8个强盗并带着货物回到我这里，我会确保你得到适当的补偿。' FROM `quest_template` WHERE `ID` = 17006 AND `LogDescription` IN ('杀死8名迪菲亚强盗，并将补给藏匿处交还给山脊哨塔的守卫雅各布。','英雄，我有麻烦了。我们的斥候报告说，有一批运往湖畔镇的货物，被迪菲亚盗贼截获了。我需要你去把那批货取回来，给迪菲亚盗贼一点颜色看看。$B$B我认为他们没有时间把那批货转移到安全屋。似乎有一小队迪菲亚盗贼，正在这里的东面看守货物。$B$B我很遗憾不能分出人手，但如果你消灭8个强盗并带着货物回到我这里，我会确保你得到适当的补偿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17007,'zhCN','等一下，英雄听着，我不想再请你帮忙了。但我现在实在抽不出人手了。您能否慷慨将这批物资，运送到湖畔镇。$B$B我想所罗门镇长一定想知道你为他的人民所做的一切，我相信他会看到你的善行，你会得到回报的。' FROM `quest_template` WHERE `ID` = 17007 AND `LogDescription` IN ('将补给藏匿处交给湖畔镇的法官所罗门。','等一下，英雄听着，我不想再请你帮忙了。但我现在实在抽不出人手了。您能否慷慨将这批物资，运送到湖畔镇。$B$B我想所罗门镇长一定想知道你为他的人民所做的一切，我相信他会看到你的善行，你会得到回报的。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17009,'zhCN','地图被海藻和泥土弄脏了。幸运的是，底部似乎有一些潦草的文字，但几乎看不清楚。$B$B真不敢相信，我们居然能逃过那些可怕的鱼''东西''的追杀，还带着它们的财宝逃了出来！我在地图上做了标记，以免忘记把战利品藏在哪里。如果走了这么远，却忘了把箱子扔在哪艘船上，那就太可惜了。我一定会把地图放在安全的地方，不让别人发现。似乎还有更多潦草的字迹，但你看不清楚。$B$B虽然没有太多的依据，但这张地图所说的宝藏，似乎就藏在波涛之下的一艘沉船里。' FROM `quest_template` WHERE `ID` = 17009 AND `LogDescription` IN ('在西部荒野海岸外找到浸水的行李箱。','地图被海藻和泥土弄脏了。幸运的是，底部似乎有一些潦草的文字，但几乎看不清楚。$B$B真不敢相信，我们居然能逃过那些可怕的鱼''东西''的追杀，还带着它们的财宝逃了出来！我在地图上做了标记，以免忘记把战利品藏在哪里。如果走了这么远，却忘了把箱子扔在哪艘船上，那就太可惜了。我一定会把地图放在安全的地方，不让别人发现。似乎还有更多潦草的字迹，但你看不清楚。$B$B虽然没有太多的依据，但这张地图所说的宝藏，似乎就藏在波涛之下的一艘沉船里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17011,'zhCN','杀死8只河爪蛮兵,12只混血河爪豺狼人和10只河爪草药师.' FROM `quest_template` WHERE `ID` = 17011 AND `LogDescription` IN ('杀死 8 名河爪蛮兵、12 只河爪混血豺狼人和 10 名河爪草药师。','杀死8只河爪蛮兵,12只混血河爪豺狼人和10只河爪草药师.')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 17012,'zhCN','你已经帮了一个可怜的农夫一个大忙，<玩家>，但我的复仇还没有结束。$B$B我知道在东面还有一个狼人营地。我要他们死！在东面消灭12个河爪强盗，10个河爪监工和8个河爪秘法师，也许这样我就能安息了。一个人的希望和梦想摆在面前，他能有多平静，东面就能有多平静。' FROM `quest_template` WHERE `ID` = 17012 AND `LogDescription` IN ('杀死 12 名河爪强盗、10 名河爪工头和 8 名河爪秘术师。','你已经帮了一个可怜的农夫一个大忙，<玩家>，但我的复仇还没有结束。$B$B我知道在东面还有一个狼人营地。我要他们死！在东面消灭12个河爪强盗，10个河爪监工和8个河爪秘法师，也许这样我就能安息了。一个人的希望和梦想摆在面前，他能有多平静，东面就能有多平静。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18018,'zhCN','击杀6只铁树践踏者和6只剧毒恐怖兽。' FROM `quest_template` WHERE `ID` = 18018 AND `LogDescription` IN ('杀死 6 只铁树践踏者和 6 只毒性恐魔。','击杀6只铁树践踏者和6只剧毒恐怖兽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18030,'zhCN','消灭4只狂乱瘟疫犬、6只食腐吞噬者和6只巨型瘟疫蝙蝠。' FROM `quest_template` WHERE `ID` = 18030 AND `LogDescription` IN ('消灭 4 只狂乱瘟疫犬、6 只腐肉吞噬者和 6 只 巨型瘟疫蝙蝠。','消灭4只狂乱瘟疫犬、6只食腐吞噬者和6只巨型瘟疫蝙蝠。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18034,'zhCN','消灭6名血色看守者、6名血色附魔师和6名血色牧师。' FROM `quest_template` WHERE `ID` = 18034 AND `LogDescription` IN ('消灭 6 名血色典狱官、6 名血色附魔师和 6 名血色牧师。','消灭6名血色看守者、6名血色附魔师和6名血色牧师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18036,'zhCN','击败6名血色执政官、6名血色副牧师和6名血色大法师。' FROM `quest_template` WHERE `ID` = 18036 AND `LogDescription` IN ('击败 6 名血色禁卫军、6 名血色牧师和 6 名血色大法师。','击败6名血色执政官、6名血色副牧师和6名血色大法师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18044,'zhCN','前往奎尔林斯小屋，击杀8名护林者、8名游侠和4名步行者。' FROM `quest_template` WHERE `ID` = 18044 AND `LogDescription` IN ('前往奎尔林斯小屋并杀死 8 名伐木工、8 名游侠和 4 名寻路者。','前往奎尔林斯小屋，击杀8名护林者、8名游侠和4名步行者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18045,'zhCN','穿越东瘟疫之地，击杀6只地穴恶魔、6只地穴步行者和4只地穴恐兽。' FROM `quest_template` WHERE `ID` = 18045 AND `LogDescription` IN ('穿越东瘟疫之地，杀死 6 只地穴恶魔、6 只地穴行者和 4 只地穴恐魔。','穿越东瘟疫之地，击杀6只地穴恶魔、6只地穴步行者和4只地穴恐兽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18046,'zhCN','在东瘟疫之地搜寻并击杀6只缝合恐兽、6只食尸鬼和4名诅咒法师。' FROM `quest_template` WHERE `ID` = 18046 AND `LogDescription` IN ('在东瘟疫之地寻找并杀死 6 只缝合恐魔、6 只食尸鬼和 4 名被诅咒的法师。','在东瘟疫之地搜寻并击杀6只缝合恐兽、6只食尸鬼和4名诅咒法师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18054,'zhCN','在西瘟疫之地击杀6只哀嚎死亡者、6只饥饿幽灵和6只幻影魅影。' FROM `quest_template` WHERE `ID` = 18054 AND `LogDescription` IN ('在西瘟疫之地杀死 6 只哀嚎亡魂、6 只饥饿怨灵和 6 只萦绕幻影。','在西瘟疫之地击杀6只哀嚎死亡者、6只饥饿幽灵和6只幻影魅影。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18056,'zhCN','在西瘟疫之地的哭泣洞穴击杀6只吞噬软泥、6只腐烂巨兽和6只邪恶淤泥。' FROM `quest_template` WHERE `ID` = 18056 AND `LogDescription` IN ('在西瘟疫之地的哭泣洞穴中杀死 6 只吞噬软泥怪、6 只腐烂巨兽和 6 只邪恶黏泥怪。','在西瘟疫之地的哭泣洞穴击杀6只吞噬软泥、6只腐烂巨兽和6只邪恶淤泥。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18065,'zhCN','削减真菌石的猩猩数量，击杀安戈洛雷鬃猩猩、安戈洛猩猩和安戈洛践踏者。' FROM `quest_template` WHERE `ID` = 18065 AND `LogDescription` IN ('在蘑菇石杀死安戈洛雷霆者、安戈洛大猩猩和安戈洛践踏者，削减大猩猩的数量。','削减真菌石的猩猩数量，击杀安戈洛雷鬃猩猩、安戈洛猩猩和安戈洛践踏者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18090,'zhCN','在艾萨拉的森林区域击杀6名雷加西萨特、6名雷加西唤魔者和6名雷加西盗贼。' FROM `quest_template` WHERE `ID` = 18090 AND `LogDescription` IN ('在艾萨拉的森林区域杀死 6 名雷加什萨特、6 名雷加什唤魔者和 6 名雷加什盗贼。','在艾萨拉的森林区域击杀6名雷加西萨特、6名雷加西唤魔者和6名雷加西盗贼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18091,'zhCN','在艾萨拉击杀6名血精灵测绘者和6名血精灵回收者。' FROM `quest_template` WHERE `ID` = 18091 AND `LogDescription` IN ('在艾萨拉杀死 6 名血精灵勘测员和 6 名血精灵回收者。','在艾萨拉击杀6名血精灵测绘者和6名血精灵回收者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18104,'zhCN','在希利苏斯击杀4名佐拉掠夺者、8只佐拉黄蜂和6名佐拉姐妹。' FROM `quest_template` WHERE `ID` = 18104 AND `LogDescription` IN ('在希利苏斯被异种虫侵染的区域杀死 4 只佐拉虫巢劫掠者、8 只佐拉虫巢黄蜂和 6 只佐拉虫巢姐妹。','在希利苏斯击杀4名佐拉掠夺者、8只佐拉黄蜂和6名佐拉姐妹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18105,'zhCN','在希利苏斯各处的暮光营地击杀6名暮光地王、6名暮光复仇者和4名暮光唤石者。' FROM `quest_template` WHERE `ID` = 18105 AND `LogDescription` IN ('在遍布希利苏斯的暮光营地中杀死 6 名暮光地王、6 名暮光复仇者和 4 名暮光唤石者。','在希利苏斯各处的暮光营地击杀6名暮光地王、6名暮光复仇者和4名暮光唤石者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18106,'zhCN','在希利苏斯的干旱平原击杀5只岩石潜伏者、5只挖掘粉碎者和5只石鞭钳嘴龟。' FROM `quest_template` WHERE `ID` = 18106 AND `LogDescription` IN ('在希利苏斯干旱的平原上杀死 5 只岩石潜伏者、5 只挖掘粉碎者和 5 只石鞭钳虫。','在希利苏斯的干旱平原击杀5只岩石潜伏者、5只挖掘粉碎者和5只石鞭钳嘴龟。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18109,'zhCN','在希利苏斯击杀6名雷戈喷毒者、6名雷戈虫巢领主和4名雷戈奴役者。' FROM `quest_template` WHERE `ID` = 18109 AND `LogDescription` IN ('杀死 6 只雷加虫巢喷火者、6 只雷加虫巢巢主和 4 只雷加虫巢奴隶制造者。','在希利苏斯击杀6名雷戈喷毒者、6名雷戈虫巢领主和4名雷戈奴役者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18110,'zhCN','击杀6名暮光地王、6名暮光复仇者和4名暮光唤石者。' FROM `quest_template` WHERE `ID` = 18110 AND `LogDescription` IN ('杀死 6 名暮光地王、6 名暮光复仇者和 4 名暮光唤石者。','击杀6名暮光地王、6名暮光复仇者和4名暮光唤石者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18111,'zhCN','击杀6名受折磨的哨兵和6名受折磨的德鲁伊。' FROM `quest_template` WHERE `ID` = 18111 AND `LogDescription` IN ('杀死 6 名受折磨的哨兵和 6 名受折磨的德鲁伊。','击杀6名受折磨的哨兵和6名受折磨的德鲁伊。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18174,'zhCN','卡兹里克·深掘想要你减少湖中的幼年threshadon数量。杀死8只幼年threshadon。' FROM `quest_template` WHERE `ID` = 18174 AND `LogDescription` IN ('卡兹里克·深掘要你消灭湖畔的幼颚鱼。击杀 8 只幼颚鱼。','卡兹里克·深掘想要你减少湖中的幼年threshadon数量。杀死8只幼年threshadon。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18175,'zhCN','瓦格·深水想要你在湖中追捕老斯卡特尔斯。召集一小群人，击败老斯卡特尔斯。' FROM `quest_template` WHERE `ID` = 18175 AND `LogDescription` IN ('沃格·深水要你猎杀湖畔的老碎爪。组上一小队人马，击败老碎爪。','瓦格·深水想要你在湖中追捕老斯卡特尔斯。召集一小群人，击败老斯卡特尔斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18176,'zhCN','莱玛需要你把她的信送到洛克莫丹的索格鲁姆·博雷尔森。' FROM `quest_template` WHERE `ID` = 18176 AND `LogDescription` IN ('莱玛要你把她的便条带给洛克莫丹的索格伦·博雷尔森。','莱玛需要你把她的信送到洛克莫丹的索格鲁姆·博雷尔森。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18177,'zhCN','索格鲁姆想要你把莱玛的信送到铁炉堡的齿轮切割者科格斯宾。' FROM `quest_template` WHERE `ID` = 18177 AND `LogDescription` IN ('索格伦要你把莱玛的便条带给铁炉堡的齿轮切削者·科格斯平纳。','索格鲁姆想要你把莱玛的信送到铁炉堡的齿轮切割者科格斯宾。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18178,'zhCN','齿轮切割者想要你把莱玛的包裹带回格里斯·瑟尔登。' FROM `quest_template` WHERE `ID` = 18178 AND `LogDescription` IN ('齿轮切削者要你把莱玛的包裹带回给格莱斯·瑟登。','齿轮切割者想要你把莱玛的包裹带回格里斯·瑟尔登。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 18179,'zhCN','格里斯要你带着莱玛的包裹回到湿地，交给莱玛·铜栓。' FROM `quest_template` WHERE `ID` = 18179 AND `LogDescription` IN ('格莱斯要你把莱玛的包裹带回给洛克莫丹的莱玛·黄铜齿轮。','格里斯要你带着莱玛的包裹回到湿地，交给莱玛·铜栓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 24500,'zhCN','找出珍娜．普劳德摩尔女士并且逃离倒影大厅。' FROM `quest_template` WHERE `ID` = 24500 AND `LogDescription` IN ('找到吉安娜·普罗德摩尔，并逃出映像大厅。','找出珍娜．普劳德摩尔女士并且逃离倒影大厅。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 24711,'zhCN','在倒影大厅入口与珍娜·普劳德摩尔女士会合。' FROM `quest_template` WHERE `ID` = 24711 AND `LogDescription` IN ('在映像大厅的入口与吉安娜女士汇合。','在倒影大厅入口与珍娜·普劳德摩尔女士会合。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 24713,'zhCN','在倒影大厅里面与希瓦娜斯·风行者女士会合' FROM `quest_template` WHERE `ID` = 24713 AND `LogDescription` IN ('在映像大厅的入口与希尔瓦娜斯汇合。','在倒影大厅里面与希瓦娜斯·风行者女士会合')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 24745,'zhCN','把褪色的可爱邀请卡拿给暴风城的巡官史尼卜·凸栓。' FROM `quest_template` WHERE `ID` = 24745 AND `LogDescription` IN ('将褪色的情人节卡片交给暴风城的探员斯尼普·滑栓。','把褪色的可爱邀请卡拿给暴风城的巡官史尼卜·凸栓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 24802,'zhCN','找出希瓦娜斯·风行者女士并且逃离倒影大厅。' FROM `quest_template` WHERE `ID` = 24802 AND `LogDescription` IN ('找到希尔瓦娜斯·风行者，并逃出映像大厅。','找出希瓦娜斯·风行者女士并且逃离倒影大厅。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 25199,'zhCN','完成教官汽轴的命令，然后回去向崔德·火钻队长报告。' FROM `quest_template` WHERE `ID` = 25199 AND `LogDescription` IN ('完成军士教练斯蒂姆兰克的命令，然后回去向崔德·火钻队长报告。','完成教官汽轴的命令，然后回去向崔德·火钻队长报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 26053,'zhCN','英雄，我们需要你的帮助！$B$B我们的冶炼厂在应付刚刚接到的大订单时遇到了困难！$B$B收集15份魔铁锭。当然，你的帮助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 26053 AND `LogDescription` IN ('收集 15 个魔铁锭','英雄，我们需要你的帮助！$B$B我们的冶炼厂在应付刚刚接到的大订单时遇到了困难！$B$B收集15份魔铁锭。当然，你的帮助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 26993,'zhCN','杀死10个生锈的收割傀儡，然后回到詹森农场的弗尔布劳农民那里。' FROM `quest_template` WHERE `ID` = 26993 AND `LogDescription` IN ('杀死 10 个生锈的收割魔像，回到简森农场的农夫弗尔布罗那里。','杀死10个生锈的收割傀儡，然后回到詹森农场的弗尔布劳农民那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 26994,'zhCN','和萨尔迪恩农场的萨尔迪恩农民谈谈。' FROM `quest_template` WHERE `ID` = 26994 AND `LogDescription` IN ('与萨尔迪恩农场的农夫萨尔迪恩交谈。','和萨尔迪恩农场的萨尔迪恩农民谈谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 26995,'zhCN','杀死10个收割傀儡，然后回到萨尔迪恩农场的萨尔迪恩农民那里。' FROM `quest_template` WHERE `ID` = 26995 AND `LogDescription` IN ('杀死 10 个收割魔像，回到萨尔迪恩农场的农夫萨尔迪恩那里。','杀死10个收割傀儡，然后回到萨尔迪恩农场的萨尔迪恩农民那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 26996,'zhCN','杀死10个收割监视者，然后回到萨尔迪恩农场的萨尔迪恩农民那里。' FROM `quest_template` WHERE `ID` = 26996 AND `LogDescription` IN ('杀死 10 个收割看守，回到萨尔迪恩农场的农夫萨尔迪恩那里。','杀死10个收割监视者，然后回到萨尔迪恩农场的萨尔迪恩农民那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 26997,'zhCN','杀死10个收割割草机，然后回到萨尔迪恩农场的萨尔迪恩农民那里。' FROM `quest_template` WHERE `ID` = 26997 AND `LogDescription` IN ('杀死 10 个收割死神，回到萨尔迪恩农场的农夫萨尔迪恩那里。','杀死10个收割割草机，然后回到萨尔迪恩农场的萨尔迪恩农民那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 41715,'zhCN','从洛克莫丹的黑铁工兵处收集一份爆破科技，带给丹奥加兹的丹奥加兹工程师。' FROM `quest_template` WHERE `ID` = 41715 AND `LogDescription` IN ('把石坝附近一名黑铁工兵身上的爆破科技带给丹奥加兹的克伦库·线地。','从洛克莫丹的黑铁工兵处收集一份爆破科技，带给丹奥加兹的丹奥加兹工程师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49976,'zhCN','阅读风暴法典，然后前往北郡山谷寻找妮基·塞斯拉。' FROM `quest_template` WHERE `ID` = 49976 AND `LogDescription` IN ('阅读风暴法典，前往北郡山谷寻找妮基·塞斯拉。','阅读风暴法典，然后前往北郡山谷寻找妮基·塞斯拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49977,'zhCN','阅读守护者的誓言，然后前往北郡山谷寻找加斯。' FROM `quest_template` WHERE `ID` = 49977 AND `LogDescription` IN ('阅读守护者誓约，前往北郡山谷寻找格斯。','阅读守护者的誓言，然后前往北郡山谷寻找加斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49978,'zhCN','阅读圣骑士的誓约，然后前往北郡山谷寻找威廉修士。' FROM `quest_template` WHERE `ID` = 49978 AND `LogDescription` IN ('阅读圣殿骑士誓言，前往北郡山谷寻找威廉修士。','阅读圣骑士的誓约，然后前往北郡山谷寻找威廉修士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49979,'zhCN','阅读鲜血魔典，然后前往北郡山谷寻找"无声"威斯普。' FROM `quest_template` WHERE `ID` = 49979 AND `LogDescription` IN ('阅读鲜血魔典，前往北郡山谷寻找沉默者维斯普。','阅读鲜血魔典，然后前往北郡山谷寻找"无声"威斯普。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49980,'zhCN','阅读游侠指南，然后前往北郡山谷寻找月溪镇的欧文。' FROM `quest_template` WHERE `ID` = 49980 AND `LogDescription` IN ('阅读游侠指南，前往北郡山谷寻找月溪镇的欧文。','阅读游侠指南，然后前往北郡山谷寻找月溪镇的欧文。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49981,'zhCN','阅读时空手稿，然后前往北郡山谷寻找索里多尔米。' FROM `quest_template` WHERE `ID` = 49981 AND `LogDescription` IN ('阅读时空手稿，前往北郡山谷寻找索里多米。','阅读时空手稿，然后前往北郡山谷寻找索里多尔米。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49982,'zhCN','阅读通灵日志，然后前往北郡山谷寻找恶棍哈尔伯特。' FROM `quest_template` WHERE `ID` = 49982 AND `LogDescription` IN ('阅读死灵日志，前往北郡山谷寻找恶棍哈尔伯特。','阅读通灵日志，然后前往北郡山谷寻找恶棍哈尔伯特。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49983,'zhCN','阅读烈焰法典，然后前往北郡山谷寻找火焰之王科比。' FROM `quest_template` WHERE `ID` = 49983 AND `LogDescription` IN ('阅读火焰法典，前往北郡山谷寻找焚化者科比。','阅读烈焰法典，然后前往北郡山谷寻找火焰之王科比。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49984,'zhCN','阅读禁断论文，然后前往北郡山谷寻找疯子帕塔尔。' FROM `quest_template` WHERE `ID` = 49984 AND `LogDescription` IN ('阅读禁忌论著，前往北郡山谷寻找疯癫的帕塔尔。','阅读禁断论文，然后前往北郡山谷寻找疯子帕塔尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49985,'zhCN','阅读工程学手册，然后前往北郡山谷寻找诺曼·戈尔郡。' FROM `quest_template` WHERE `ID` = 49985 AND `LogDescription` IN ('阅读工程手册，前往北郡山谷寻找诺曼·戈德希尔。','阅读工程学手册，然后前往北郡山谷寻找诺曼·戈尔郡。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49986,'zhCN','阅读太阳圣典，然后前往北郡山谷寻找牧师尼索尼。' FROM `quest_template` WHERE `ID` = 49986 AND `LogDescription` IN ('阅读太阳圣典，前往北郡山谷寻找随军牧师尼索尼。','阅读太阳圣典，然后前往北郡山谷寻找牧师尼索尼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49987,'zhCN','阅读死亡手册，然后前往北郡山谷寻找"剥离者"特罗斯。' FROM `quest_template` WHERE `ID` = 49987 AND `LogDescription` IN ('阅读死亡手册，前往北郡山谷寻找清除者特罗斯。','阅读死亡手册，然后前往北郡山谷寻找"剥离者"特罗斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49988,'zhCN','阅读符文铭文，然后前往北郡山谷寻找旺达·贝勒津。' FROM `quest_template` WHERE `ID` = 49988 AND `LogDescription` IN ('阅读符文铭文，前往北郡山谷寻找旺达·贝雷津。','阅读符文铭文，然后前往北郡山谷寻找旺达·贝勒津。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49990,'zhCN','前往北郡山谷寻找"掠夺者"阿曼达。' FROM `quest_template` WHERE `ID` = 49990 AND `LogDescription` IN ('前往北郡山谷寻找掠夺者阿曼达。','前往北郡山谷寻找"掠夺者"阿曼达。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49991,'zhCN','前往北郡修道院寻找亚拉医生。' FROM `quest_template` WHERE `ID` = 49991 AND `LogDescription` IN ('前往北郡修道院寻找雅拉医生。','前往北郡修道院寻找亚拉医生。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 49992,'zhCN','前往北郡修道院寻找埃林·特里亚斯。' FROM `quest_template` WHERE `ID` = 49992 AND `LogDescription` IN ('前往北郡修道院寻找艾林·特里亚斯。','前往北郡修道院寻找埃林·特里亚斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51000,'zhCN','阅读风暴法典，然后前往冷脊山谷寻找埃伦德·风暴嗝。' FROM `quest_template` WHERE `ID` = 51000 AND `LogDescription` IN ('寻找风暴法典，并到寒脊山谷寻找埃伦德·风暴吐息。','阅读风暴法典，然后前往冷脊山谷寻找埃伦德·风暴嗝。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51001,'zhCN','阅读守护者的誓言，然后前往冷脊山谷寻找"铁锤"卡松。' FROM `quest_template` WHERE `ID` = 51001 AND `LogDescription` IN ('寻找守护者誓言，并到寒脊山谷寻找卡松·巨锤。','阅读守护者的誓言，然后前往冷脊山谷寻找"铁锤"卡松。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51002,'zhCN','阅读圣骑士的誓约，然后前往冷脊山谷寻找西杜伊斯·普莱德。' FROM `quest_template` WHERE `ID` = 51002 AND `LogDescription` IN ('寻找圣殿骑士誓约，并到寒脊山谷寻找西杜伊斯·普莱德。','阅读圣骑士的誓约，然后前往冷脊山谷寻找西杜伊斯·普莱德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51003,'zhCN','阅读游侠指南，然后前往冷脊山谷寻找巴胡尔·强鬃。' FROM `quest_template` WHERE `ID` = 51003 AND `LogDescription` IN ('寻找游侠指南，并到寒脊山谷寻找巴鲁尔·强鬃。','阅读游侠指南，然后前往冷脊山谷寻找巴胡尔·强鬃。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51004,'zhCN','阅读时空手稿，然后前往冷脊山谷寻找比科。' FROM `quest_template` WHERE `ID` = 51004 AND `LogDescription` IN ('寻找时光手稿，并到寒脊山谷寻找比科。','阅读时空手稿，然后前往冷脊山谷寻找比科。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51005,'zhCN','阅读通灵日志，然后前往冷脊山谷寻找萨维娜·幽暗。' FROM `quest_template` WHERE `ID` = 51005 AND `LogDescription` IN ('寻找死灵日志，并到寒脊山谷寻找萨维娜·幽暗。','阅读通灵日志，然后前往冷脊山谷寻找萨维娜·幽暗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51006,'zhCN','阅读烈焰法典，然后前往冷脊山谷寻找黛比·旋火。' FROM `quest_template` WHERE `ID` = 51006 AND `LogDescription` IN ('寻找烈焰法典，并到寒脊山谷寻找黛比·旋焰。','阅读烈焰法典，然后前往冷脊山谷寻找黛比·旋火。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51007,'zhCN','阅读禁断论文，然后前往冷脊山谷寻找克利波·末日哨。' FROM `quest_template` WHERE `ID` = 51007 AND `LogDescription` IN ('寻找禁忌论著，并到寒脊山谷寻找克利波·末日哨。','阅读禁断论文，然后前往冷脊山谷寻找克利波·末日哨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51008,'zhCN','阅读太阳圣典，然后前往冷脊山谷寻找石光牧师。' FROM `quest_template` WHERE `ID` = 51008 AND `LogDescription` IN ('寻找太阳圣典，并到寒脊山谷寻找石光教士。','阅读太阳圣典，然后前往冷脊山谷寻找石光牧师。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51009,'zhCN','阅读工程学手册，然后前往冷脊山谷寻找宾克·冷栓。' FROM `quest_template` WHERE `ID` = 51009 AND `LogDescription` IN ('寻找工程手册，并到寒脊山谷寻找宾克尔·寒矢。','阅读工程学手册，然后前往冷脊山谷寻找宾克·冷栓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51010,'zhCN','阅读符文铭文，然后前往冷脊山谷寻找穆尔蒙·熔炉。' FROM `quest_template` WHERE `ID` = 51010 AND `LogDescription` IN ('寻找符文铭文，并到寒脊山谷寻找穆尔蒙·引信熔炉。','阅读符文铭文，然后前往冷脊山谷寻找穆尔蒙·熔炉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51011,'zhCN','阅读古代石板，然后前往冷脊山谷寻找格雷林·铁须。' FROM `quest_template` WHERE `ID` = 51011 AND `LogDescription` IN ('寻找古老石板，并到寒脊山谷寻找格雷林·铁须。','阅读古代石板，然后前往冷脊山谷寻找格雷林·铁须。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51012,'zhCN','前往冷脊山谷寻找"征服者"伊洛。' FROM `quest_template` WHERE `ID` = 51012 AND `LogDescription` IN ('到寒脊山谷寻找伊罗·征服者。','前往冷脊山谷寻找"征服者"伊洛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51013,'zhCN','阅读原始法典，然后前往冷脊山谷寻找卡索·锤拳。' FROM `quest_template` WHERE `ID` = 51013 AND `LogDescription` IN ('寻找原始法典，并到寒脊山谷寻找卡索·锤拳。','阅读原始法典，然后前往冷脊山谷寻找卡索·锤拳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 51014,'zhCN','阅读死亡手册，然后前往冷脊山谷寻找齐帕克·配重。' FROM `quest_template` WHERE `ID` = 51014 AND `LogDescription` IN ('寻找死亡手册，并到寒脊山谷寻找齐帕克·齿轮配重。','阅读死亡手册，然后前往冷脊山谷寻找齐帕克·配重。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52001,'zhCN','在试炼谷寻找织肉者切拉。' FROM `quest_template` WHERE `ID` = 52001 AND `LogDescription` IN ('前往试炼谷寻找织肉者切拉。','在试炼谷寻找织肉者切拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52002,'zhCN','前往试炼谷寻找"枯手"鲁格拉。' FROM `quest_template` WHERE `ID` = 52002 AND `LogDescription` IN ('前往试炼谷寻找拉格拉·枯手。','前往试炼谷寻找"枯手"鲁格拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52004,'zhCN','前往试炼谷寻找洞穴军士长戈尔穆克。' FROM `quest_template` WHERE `ID` = 52004 AND `LogDescription` IN ('前往试炼谷寻找巢穴中士戈穆克。','前往试炼谷寻找洞穴军士长戈尔穆克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52006,'zhCN','前往试炼谷寻找"复生者"克拉格尔。' FROM `quest_template` WHERE `ID` = 52006 AND `LogDescription` IN ('前往试炼谷寻找复生者克拉加。','前往试炼谷寻找"复生者"克拉格尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52009,'zhCN','前往试炼谷寻找狼骑手亚拉。' FROM `quest_template` WHERE `ID` = 52009 AND `LogDescription` IN ('前往试炼谷寻找狼骑兵雅拉。','前往试炼谷寻找狼骑手亚拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52010,'zhCN','前往试炼谷寻找吉娜·铭纹·里德。' FROM `quest_template` WHERE `ID` = 52010 AND `LogDescription` IN ('前往试炼谷寻找齐娜·铭文解读者。','前往试炼谷寻找吉娜·铭纹·里德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52011,'zhCN','前往试炼谷寻找吉姆切恩。' FROM `quest_template` WHERE `ID` = 52011 AND `LogDescription` IN ('前往试炼谷寻找齐姆切因。','前往试炼谷寻找吉姆切恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52012,'zhCN','前往试炼谷寻找潘贾戈·阳视。' FROM `quest_template` WHERE `ID` = 52012 AND `LogDescription` IN ('前往试炼谷寻找潘加乔·日见者。','前往试炼谷寻找潘贾戈·阳视。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52013,'zhCN','前往试炼谷寻找"真理承载者"奥莫古格。' FROM `quest_template` WHERE `ID` = 52013 AND `LogDescription` IN ('前往试炼谷寻找真理使者奥莫古尔格。','前往试炼谷寻找"真理承载者"奥莫古格。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52014,'zhCN','前往试炼谷寻找机械男孩帕罗德。' FROM `quest_template` WHERE `ID` = 52014 AND `LogDescription` IN ('前往试炼谷寻找技工小子帕罗德。','前往试炼谷寻找机械男孩帕罗德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52015,'zhCN','前往试炼谷寻找"智者"奎斯佩。' FROM `quest_template` WHERE `ID` = 52015 AND `LogDescription` IN ('前往试炼谷寻找智者奎斯普。','前往试炼谷寻找"智者"奎斯佩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 52016,'zhCN','前往试炼谷寻找洛尔乔库。' FROM `quest_template` WHERE `ID` = 52016 AND `LogDescription` IN ('前往试炼谷寻找罗尔乔库。','前往试炼谷寻找洛尔乔库。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53000,'zhCN','前往亡灵镇寻找入殓师奇特。' FROM `quest_template` WHERE `ID` = 53000 AND `LogDescription` IN ('前往丧钟镇寻找殡葬者奇泰。','前往亡灵镇寻找入殓师奇特。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53001,'zhCN','前往亡灵镇寻找伊琳娜·瓦尔德。' FROM `quest_template` WHERE `ID` = 53001 AND `LogDescription` IN ('前往丧钟镇寻找伊琳娜·瓦尔里德。','前往亡灵镇寻找伊琳娜·瓦尔德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53002,'zhCN','前往亡灵镇寻找萨迪厄斯·虚空行者。' FROM `quest_template` WHERE `ID` = 53002 AND `LogDescription` IN ('前往丧钟镇寻找萨迪厄斯·虚空追寻者。','前往亡灵镇寻找萨迪厄斯·虚空行者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53003,'zhCN','前往亡灵镇寻找达尔达尼斯。' FROM `quest_template` WHERE `ID` = 53003 AND `LogDescription` IN ('前往丧钟镇寻找达达尼斯。','前往亡灵镇寻找达尔达尼斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53004,'zhCN','前往亡灵镇寻找亡灵卫兵布拉德福斯。' FROM `quest_template` WHERE `ID` = 53004 AND `LogDescription` IN ('前往丧钟镇寻找死亡守卫布拉德福斯。','前往亡灵镇寻找亡灵卫兵布拉德福斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53005,'zhCN','前往亡灵镇寻找布拉尔穆拉尔。' FROM `quest_template` WHERE `ID` = 53005 AND `LogDescription` IN ('前往丧钟镇寻找布拉尔穆拉。','前往亡灵镇寻找布拉尔穆拉尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53006,'zhCN','前往亡灵镇寻找多纳尔·瘟疫编织者。' FROM `quest_template` WHERE `ID` = 53006 AND `LogDescription` IN ('前往丧钟镇寻找多纳尔·瘟疫编织者。','前往亡灵镇寻找多纳尔·瘟疫编织者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53007,'zhCN','前往亡灵镇寻找夸多尔米。' FROM `quest_template` WHERE `ID` = 53007 AND `LogDescription` IN ('前往丧钟镇寻找夸多弥。','前往亡灵镇寻找夸多尔米。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53008,'zhCN','前往亡灵镇寻找卡德穆斯·烬焰。' FROM `quest_template` WHERE `ID` = 53008 AND `LogDescription` IN ('前往丧钟镇寻找卡德摩斯·余烬烈焰。','前往亡灵镇寻找卡德穆斯·烬焰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53009,'zhCN','前往亡灵镇寻找古斯塔夫·疫翼。' FROM `quest_template` WHERE `ID` = 53009 AND `LogDescription` IN ('前往丧钟镇寻找古斯塔夫·枯萎飞行。','前往亡灵镇寻找古斯塔夫·疫翼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53010,'zhCN','前往亡灵镇寻找威廉·巴尔提尔。' FROM `quest_template` WHERE `ID` = 53010 AND `LogDescription` IN ('前往丧钟镇寻找威廉·巴尔蒂尔。','前往亡灵镇寻找威廉·巴尔提尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53011,'zhCN','前往亡灵镇寻找达伯特·斯泰兹。' FROM `quest_template` WHERE `ID` = 53011 AND `LogDescription` IN ('前往丧钟镇寻找达伯特·斯塔兹。','前往亡灵镇寻找达伯特·斯泰兹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53012,'zhCN','前往亡灵镇寻找日言者塔蕾西亚。' FROM `quest_template` WHERE `ID` = 53012 AND `LogDescription` IN ('前往丧钟镇寻找太阳低语者塔莱西亚。','前往亡灵镇寻找日言者塔蕾西亚。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53013,'zhCN','前往亡灵镇寻找维尔利昂·宏钟。' FROM `quest_template` WHERE `ID` = 53013 AND `LogDescription` IN ('前往丧钟镇寻找瓦利昂·宏钟。','前往亡灵镇寻找维尔利昂·宏钟。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53014,'zhCN','前往亡灵镇寻找莱利·杰特。' FROM `quest_template` WHERE `ID` = 53014 AND `LogDescription` IN ('前往丧钟镇寻找莱利·杰特。','前往亡灵镇寻找莱利·杰特。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53015,'zhCN','前往亡灵镇寻找毒液收集者彭多。' FROM `quest_template` WHERE `ID` = 53015 AND `LogDescription` IN ('前往丧钟镇寻找药剂师凯兰。','前往亡灵镇寻找毒液收集者彭多。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53016,'zhCN','前往亡灵镇寻找暗影行者沃斯。' FROM `quest_template` WHERE `ID` = 53016 AND `LogDescription` IN ('前往丧钟镇寻找暗影行者沃斯。','前往亡灵镇寻找暗影行者沃斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53017,'zhCN','前往亡灵镇寻找贝利·恐怖恨。' FROM `quest_template` WHERE `ID` = 53017 AND `LogDescription` IN ('前往丧钟镇寻找贝利·恐恨。','前往亡灵镇寻找贝利·恐怖恨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 53201,'zhCN','阅读星图，然后前往亡灵镇寻找兰德拉尼斯。' FROM `quest_template` WHERE `ID` = 53201 AND `LogDescription` IN ('阅读星辰图，前往丧钟镇寻找兰德拉尼斯。','阅读星图，然后前往亡灵镇寻找兰德拉尼斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55100,'zhCN','前往纳拉其营地寻找学徒亚克·知粮。' FROM `quest_template` WHERE `ID` = 55100 AND `LogDescription` IN ('前往纳拉其营地寻找学徒雅克·知识谷。','前往纳拉其营地寻找学徒亚克·知粮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55101,'zhCN','前往纳拉其营地寻找乌尔萨·梦魇。' FROM `quest_template` WHERE `ID` = 55101 AND `LogDescription` IN ('前往纳拉其营地寻找乌尔莎·梦耙。','前往纳拉其营地寻找乌尔萨·梦魇。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55102,'zhCN','前往纳拉其营地寻找洛舒之子奥科乌内。' FROM `quest_template` WHERE `ID` = 55102 AND `LogDescription` IN ('前往纳拉其营地寻找奥库恩，洛舒的选民。','前往纳拉其营地寻找洛舒之子奥科乌内。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55103,'zhCN','前往纳拉其营地寻找日行者雷角。' FROM `quest_template` WHERE `ID` = 55103 AND `LogDescription` IN ('前往纳拉其营地寻找逐日者·雷角。','前往纳拉其营地寻找日行者雷角。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55104,'zhCN','前往纳拉其营地寻找戈赫罗。' FROM `quest_template` WHERE `ID` = 55104 AND `LogDescription` IN ('前往纳拉其营地寻找戈罗。','前往纳拉其营地寻找戈赫罗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55106,'zhCN','前往纳拉其营地寻找莫塔赫·碎岩者。' FROM `quest_template` WHERE `ID` = 55106 AND `LogDescription` IN ('前往纳拉其营地寻找莫塔·碎石。','前往纳拉其营地寻找莫塔赫·碎岩者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 55107,'zhCN','前往纳拉其营地寻找图安图赫·云尾。' FROM `quest_template` WHERE `ID` = 55107 AND `LogDescription` IN ('前往纳拉其营地寻找图安图·云尾。','前往纳拉其营地寻找图安图赫·云尾。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 77877,'zhCN','多年来，安其拉古城遗址一直处于荒芜和休眠状态。塞纳里奥议会始终密切关注着这些废墟，但除了这里和那里的几只超大型虫子外，他们的职责相当沉默。$B$B直到最近，我们才收到来自塞纳里奥议会的消息，说遗址内部活动频繁。他们目前正在准备一支探险队进行调查。$B$B加入塞纳里奥部队，调查废墟。消灭在那里发现的任何虫子和其他敌对怪物。' FROM `quest_template` WHERE `ID` = 77877 AND `LogDescription` IN ('阻止安其拉虫人的入侵。','多年来，安其拉古城遗址一直处于荒芜和休眠状态。塞纳里奥议会始终密切关注着这些废墟，但除了这里和那里的几只超大型虫子外，他们的职责相当沉默。$B$B直到最近，我们才收到来自塞纳里奥议会的消息，说遗址内部活动频繁。他们目前正在准备一支探险队进行调查。$B$B加入塞纳里奥部队，调查废墟。消灭在那里发现的任何虫子和其他敌对怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 80651,'zhCN','未经练习的战士最先倒下。与其他玩家决斗，练习战斗技巧。享受这种体验，并将其带入未来的战斗中。' FROM `quest_template` WHERE `ID` = 80651 AND `LogDescription` IN ('你已被挑战与其他五位英雄决斗。','未经练习的战士最先倒下。与其他玩家决斗，练习战斗技巧。享受这种体验，并将其带入未来的战斗中。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 80954,'zhCN','该任务将为你和你队伍中的每个人带来战场经验奖励。该任务只会在完成该内容时给予额外经验。达到最高等级并完成目标，即可获得额外的声望奖励！' FROM `quest_template` WHERE `ID` = 80954 AND `LogDescription` IN ('在战场中转生并获得额外奖励。','该任务将为你和你队伍中的每个人带来战场经验奖励。该任务只会在完成该内容时给予额外经验。达到最高等级并完成目标，即可获得额外的声望奖励！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 80955,'zhCN','威望，附带地下城中的额外奖励。' FROM `quest_template` WHERE `ID` = 80955 AND `LogDescription` IN ('在地下城中转生并获得额外奖励。','威望，附带地下城中的额外奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 80956,'zhCN','这个任务会让你和你队伍中的每个人在开放世界中获得额外经验。该任务只会在完成该内容时给予额外经验。达到最高等级并完成目标，即可获得额外的声望奖励！' FROM `quest_template` WHERE `ID` = 80956 AND `LogDescription` IN ('在开放世界中转生并获得额外奖励。','这个任务会让你和你队伍中的每个人在开放世界中获得额外经验。该任务只会在完成该内容时给予额外经验。达到最高等级并完成目标，即可获得额外的声望奖励！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 81000,'zhCN','与拍卖行内的Ethereals交谈。' FROM `quest_template` WHERE `ID` = 81000 AND `LogDescription` IN ('与拍卖行内的虚灵交谈。','与拍卖行内的Ethereals交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 81244,'zhCN','公告板将为完成普通地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。' FROM `quest_template` WHERE `ID` = 81244 AND `LogDescription` IN ('将成功完成普通地下城的证明带到任意主城的召唤板。','公告板将为完成普通地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 81245,'zhCN','公告板将为完成英雄地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。' FROM `quest_template` WHERE `ID` = 81245 AND `LogDescription` IN ('将成功完成英雄地下城的证明带到任意主城的召唤板。','公告板将为完成英雄地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 81246,'zhCN','公告板将为完成史诗地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。' FROM `quest_template` WHERE `ID` = 81246 AND `LogDescription` IN ('将成功完成史诗地下城的证明带到任意主城的召唤板。','公告板将为完成史诗地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 81255,'zhCN','在莫高雷山谷最陡峭的石柱顶端，是牛头人建造家园的地方。雷霆崖是一座与众不同的城市。烧毁它并消灭牛头人的首领凯恩・血蹄。' FROM `quest_template` WHERE `ID` = 81255 AND `LogDescription` IN ('在雷霆崖杀死凯恩·血蹄。','在莫高雷山谷最陡峭的石柱顶端，是牛头人建造家园的地方。雷霆崖是一座与众不同的城市。烧毁它并消灭牛头人的首领凯恩・血蹄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 88850,'zhCN','削弱玛塞斯特拉废墟中的纳迦数量。' FROM `quest_template` WHERE `ID` = 88850 AND `LogDescription` IN ('削减玛塞斯特拉废墟中纳迦的数量。','削弱玛塞斯特拉废墟中的纳迦数量。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 88860,'zhCN','从黑海岸沿线的鳞牙纳迦手中收集5把纳迦弯刀、5把纳迦长刃和5把纳迦长矛。' FROM `quest_template` WHERE `ID` = 88860 AND `LogDescription` IN ('从黑海岸沿岸的暴鳞纳迦身上收集 5 把纳迦弯刀、5 把纳迦长刃和 5 支纳迦长矛。','从黑海岸沿线的鳞牙纳迦手中收集5把纳迦弯刀、5把纳迦长刃和5把纳迦长矛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 88870,'zhCN','与阿玛雅·达斯维船长交谈。' FROM `quest_template` WHERE `ID` = 88870 AND `LogDescription` IN ('与阿玛雅·暗幕队长交谈。','与阿玛雅·达斯维船长交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100073,'zhCN','从闪金镇东边的强盗堡垒中找回4个被偷的补给箱。' FROM `quest_template` WHERE `ID` = 100073 AND `LogDescription` IN ('从闪金镇以东的强盗堡垒取回4个被盗的补给箱。','从闪金镇东边的强盗堡垒中找回4个被偷的补给箱。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100074,'zhCN','回到杜汉元帅处。' FROM `quest_template` WHERE `ID` = 100074 AND `LogDescription` IN ('回到杜汉元帅那里。','回到杜汉元帅处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100076,'zhCN','通过杀死暮光召唤者并击杀女祭司安达莉尔，来阻止主宰之刃的仪式。' FROM `quest_template` WHERE `ID` = 100076 AND `LogDescription` IN ('杀掉暮光召唤者并击杀女祭司安达莉尔，阻止主宰之刃的仪式。','通过杀死暮光召唤者并击杀女祭司安达莉尔，来阻止主宰之刃的仪式。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100077,'zhCN','带领任何团队击败最终团队首领。' FROM `quest_template` WHERE `ID` = 100077 AND `LogDescription` IN ('领导任意团队击败最终团队首领。','带领任何团队击败最终团队首领。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100078,'zhCN','带领任意非史诗钥石的地下城队伍击败最终地下城首领。' FROM `quest_template` WHERE `ID` = 100078 AND `LogDescription` IN ('领导任意非史诗+地下城队伍击败最终地下城首领。','带领任意非史诗钥石的地下城队伍击败最终地下城首领。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100082,'zhCN','在奈杉德农场击杀妖术师格罗斯纳尔。' FROM `quest_template` WHERE `ID` = 100082 AND `LogDescription` IN ('在内桑德农庄杀死妖术师幽嗥。','在奈杉德农场击杀妖术师格罗斯纳尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100083,'zhCN','帮助埃德蒙·克雷斯特法尔逃离敦霍尔德城堡，然后返回南海镇找希斯·维博斯。' FROM `quest_template` WHERE `ID` = 100083 AND `LogDescription` IN ('帮助埃德蒙·克雷斯特福尔逃离敦霍尔德城堡，然后回到南海镇找希思·沃博斯。','帮助埃德蒙·克雷斯特法尔逃离敦霍尔德城堡，然后返回南海镇找希斯·维博斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 100466,'zhCN','尽情探索暴风城，然后前往飞行管理员邓加·朗饮处飞往西部荒野继续你的冒险。' FROM `quest_template` WHERE `ID` = 100466 AND `LogDescription` IN ('尽情探索暴风城，然后拜访飞行管理员杜加尔·朗德瑞克飞往西部荒野继续你的冒险。','尽情探索暴风城，然后前往飞行管理员邓加·朗饮处飞往西部荒野继续你的冒险。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 149181,'zhCN','拜访试炼守护者斯通尼·塔克。' FROM `quest_template` WHERE `ID` = 149181 AND `LogDescription` IN ('拜访 石坚·塔克，试炼守护者。','拜访试炼守护者斯通尼·塔克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 149182,'zhCN','拜访试炼守护者斯通尼·塔克。' FROM `quest_template` WHERE `ID` = 149182 AND `LogDescription` IN ('拜访 石坚·塔克，试炼守护者。','拜访试炼守护者斯通尼·塔克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 149185,'zhCN','将每种品质的附魔各添加1个到你的收藏中。' FROM `quest_template` WHERE `ID` = 149185 AND `LogDescription` IN ('将每种品质的各 1 个附魔加入你的收藏。','将每种品质的附魔各添加1个到你的收藏中。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 149186,'zhCN','在激活附魔界面中填满所有空余的神秘附魔槽位。' FROM `quest_template` WHERE `ID` = 149186 AND `LogDescription` IN ('填满激活附魔界面中每一个空置的神秘附魔槽位。','在激活附魔界面中填满所有空余的神秘附魔槽位。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 170015,'zhCN','所有艾泽拉斯英雄请注意：$B$B泰拉尔也许是伊瑟拉的叛逃副官中受影响最严重的一个，他一直在吓唬艾泽拉斯的居民。他与翡翠梦境中的黑暗力量相互作用，粉碎了泰拉尔的理智和肉体。现在，这条龙以幽灵的形式存在，能够分裂成多个实体，每个实体都拥有毁灭性的魔力。泰拉尔是一个狡猾而无情的敌人，他一心想把自己的疯狂变成艾泽拉斯居民的现实。' FROM `quest_template` WHERE `ID` = 170015 AND `LogDescription` IN ('杀死梦魇巨龙泰拉尔！','所有艾泽拉斯英雄请注意：$B$B泰拉尔也许是伊瑟拉的叛逃副官中受影响最严重的一个，他一直在吓唬艾泽拉斯的居民。他与翡翠梦境中的黑暗力量相互作用，粉碎了泰拉尔的理智和肉体。现在，这条龙以幽灵的形式存在，能够分裂成多个实体，每个实体都拥有毁灭性的魔力。泰拉尔是一个狡猾而无情的敌人，他一心想把自己的疯狂变成艾泽拉斯居民的现实。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175000,'zhCN','在暴风城城堡庭院中找到楼梯，与申请者大厅的瑟文·达伦加尔领主交谈。' FROM `quest_template` WHERE `ID` = 175000 AND `LogDescription` IN ('在暴风城要塞的庭院里找到阶梯，前往请愿者厅与塞文·达伦加尔领主交谈。','在暴风城城堡庭院中找到楼梯，与申请者大厅的瑟文·达伦加尔领主交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175001,'zhCN','参加贵族的聚会。' FROM `quest_template` WHERE `ID` = 175001 AND `LogDescription` IN ('出席贵族们的集会。','参加贵族的聚会。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175002,'zhCN','向斯卡德艾尔德达伦加尔庄园的阿拉松·达伦加尔报到。' FROM `quest_template` WHERE `ID` = 175002 AND `LogDescription` IN ('前往斯卡德尔德的达伦加尔庄园，向阿拉松·达伦加尔报到。','向斯卡德艾尔德达伦加尔庄园的阿拉松·达伦加尔报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175003,'zhCN','在达伦加尔庄园内找到阿拉森的日记。' FROM `quest_template` WHERE `ID` = 175003 AND `LogDescription` IN ('在达伦加尔庄园内找到阿拉松的日志。','在达伦加尔庄园内找到阿拉森的日记。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175004,'zhCN','下到达伦加尔庄园的井中，调查隐藏在内的东西。' FROM `quest_template` WHERE `ID` = 175004 AND `LogDescription` IN ('下到达伦加尔庄园的水井深处，调查其中隐藏的事物。','下到达伦加尔庄园的井中，调查隐藏在内的东西。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175005,'zhCN','消灭伊尔迪尔的威胁，揭露他们在达伦加尔庄园井中策划的阴谋。' FROM `quest_template` WHERE `ID` = 175005 AND `LogDescription` IN ('消除艾尔迪尔人的威胁，并揭露他们在达伦加尔庄园水井中酝酿的阴谋。','消灭伊尔迪尔的威胁，揭露他们在达伦加尔庄园井中策划的阴谋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175006,'zhCN','向灰空的塞蕾妮娅·寒霜女士报告。' FROM `quest_template` WHERE `ID` = 175006 AND `LogDescription` IN ('前往格雷斯基，向塞伦娅·冷沼女士报到。','向灰空的塞蕾妮娅·寒霜女士报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175007,'zhCN','向灰空王座厅的德雷文爵士报告。' FROM `quest_template` WHERE `ID` = 175007 AND `LogDescription` IN ('前往格雷斯基王座厅，向德雷温爵士报到。','向灰空王座厅的德雷文爵士报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175008,'zhCN','前往灰天，将货物交给杜盖恩。' FROM `quest_template` WHERE `ID` = 175008 AND `LogDescription` IN ('前往格雷斯基，将货物交给杜尔盖恩。','前往灰天，将货物交给杜盖恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175009,'zhCN','向邓舍尔的阿姆罗斯·达戈尔队长报告。' FROM `quest_template` WHERE `ID` = 175009 AND `LogDescription` IN ('前往邓希尔，向阿姆罗斯·达戈尔队长报到。','向邓舍尔的阿姆罗斯·达戈尔队长报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175010,'zhCN','向国王大道灰空哨站的温德姆中士报告。' FROM `quest_template` WHERE `ID` = 175010 AND `LogDescription` IN ('前往王者大道上的格雷斯基前哨，向温德海姆中士报到。','向国王大道灰空哨站的温德姆中士报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175011,'zhCN','向克雷斯特海恩的埃尔罗斯神父报告。' FROM `quest_template` WHERE `ID` = 175011 AND `LogDescription` IN ('前往克雷斯特海恩，向埃尔罗斯神父报到。','向克雷斯特海恩的埃尔罗斯神父报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175012,'zhCN','向圣风悬空修道院的阿姆罗德神父报到。' FROM `quest_template` WHERE `ID` = 175012 AND `LogDescription` IN ('前往悬空圣风修道院，向阿姆罗德神父报到。','向圣风悬空修道院的阿姆罗德神父报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175013,'zhCN','挑战正在经历信仰危机的见习生，通过决斗让他们记住圣风的等级制度。' FROM `quest_template` WHERE `ID` = 175013 AND `LogDescription` IN ('向陷入信仰危机的见习者发起决斗，让他们记起圣风的尊卑秩序。','挑战正在经历信仰危机的见习生，通过决斗让他们记住圣风的等级制度。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175014,'zhCN','找到阿姆罗德神父派去对付穴居人的十字军战士。' FROM `quest_template` WHERE `ID` = 175014 AND `LogDescription` IN ('找到阿姆罗德神父派去对付穴居怪的十字军。','找到阿姆罗德神父派去对付穴居人的十字军战士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175015,'zhCN','击败污坑的穴居人。' FROM `quest_template` WHERE `ID` = 175015 AND `LogDescription` IN ('击败污坑的穴居怪。','击败污坑的穴居人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175016,'zhCN','摧毁污坑中穴居人信仰的偶像。' FROM `quest_template` WHERE `ID` = 175016 AND `LogDescription` IN ('摧毁污坑中穴居怪信仰的神像。','摧毁污坑中穴居人信仰的偶像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175017,'zhCN','击败污秽矿坑的污秽之王奥古斯都。' FROM `quest_template` WHERE `ID` = 175017 AND `LogDescription` IN ('在污坑击败污坑之王奥古斯都。','击败污秽矿坑的污秽之王奥古斯都。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175018,'zhCN','在北艾尔文森林的深石洞穴内找回被盗的货物。' FROM `quest_template` WHERE `ID` = 175018 AND `LogDescription` IN ('在北艾尔文的深石洞窟中找回被抢的货物。','在北艾尔文森林的深石洞穴内找回被盗的货物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175019,'zhCN','击败藏匿在北艾尔文森林深石洞穴中的强盗。' FROM `quest_template` WHERE `ID` = 175019 AND `LogDescription` IN ('击败藏身于深石洞窟的北艾尔文强盗。','击败藏匿在北艾尔文森林深石洞穴中的强盗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175020,'zhCN','击败北艾尔文森林兰登湖的鱼人。' FROM `quest_template` WHERE `ID` = 175020 AND `LogDescription` IN ('击败北艾尔文兰登湖的鱼人。','击败北艾尔文森林兰登湖的鱼人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175021,'zhCN','在兰登湖采集钩草并交给受伤的渔夫。' FROM `quest_template` WHERE `ID` = 175021 AND `LogDescription` IN ('在兰登湖采集钩草，交给受伤的渔夫。','在兰登湖采集钩草并交给受伤的渔夫。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175022,'zhCN','潜入暴风城城堡的申请者大厅，打开小米奇的烧瓶。' FROM `quest_template` WHERE `ID` = 175022 AND `LogDescription` IN ('潜入暴风城要塞内的请愿者厅，打开小米奇的水壶。','潜入暴风城城堡的申请者大厅，打开小米奇的烧瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175023,'zhCN','击败铁枝矿井的豺狼人，探索其隧道寻找失踪的矿工。' FROM `quest_template` WHERE `ID` = 175023 AND `LogDescription` IN ('击败铁枝矿洞的豺狼人，探索矿道，寻找失踪的矿工。','击败铁枝矿井的豺狼人，探索其隧道寻找失踪的矿工。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175024,'zhCN','寻找住在邓舍尔上方悬崖、孤独小屋中的女巫，请她帮忙解除矿工的诅咒。' FROM `quest_template` WHERE `ID` = 175024 AND `LogDescription` IN ('去邓希尔上方峭壁间的孤独小屋寻找那位女巫，请她帮忙解除矿工们所受的诅咒。','寻找住在邓舍尔上方悬崖、孤独小屋中的女巫，请她帮忙解除矿工的诅咒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175025,'zhCN','从在邓舍尔周围游荡的精灵那里获取精灵之尘。摇动附魔的花朵来召唤他们。' FROM `quest_template` WHERE `ID` = 175025 AND `LogDescription` IN ('从邓希尔一带游荡的小精灵身上取得妖精之尘。摇动被施了魔法的花朵即可将它们召来。','从在邓舍尔周围游荡的精灵那里获取精灵之尘。摇动附魔的花朵来召唤他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175026,'zhCN','在矿井中对豺狼人测试贝尔德雷德的药水。你需要先削弱他们。' FROM `quest_template` WHERE `ID` = 175026 AND `LogDescription` IN ('在矿洞里的豺狼人身上试验贝尔德雷德的药水。你需要先削弱它们。','在矿井中对豺狼人测试贝尔德雷德的药水。你需要先削弱他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175027,'zhCN','找到穿越魔法屏障到达镀金山谷的方法。到达后，与阿玛兰茜·内米尔女士交谈。' FROM `quest_template` WHERE `ID` = 175027 AND `LogDescription` IN ('设法穿过那道魔法屏障，抵达镀金谷。到达后与阿玛兰瑟·奈米尔女士交谈。','找到穿越魔法屏障到达镀金山谷的方法。到达后，与阿玛兰茜·内米尔女士交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175028,'zhCN','收集制作著名邓舍尔派所需的小麦。' FROM `quest_template` WHERE `ID` = 175028 AND `LogDescription` IN ('收集制作著名的邓希尔馅饼所需的小麦。','收集制作著名邓舍尔派所需的小麦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175029,'zhCN','启动风车生产制作著名邓舍尔派所需的面粉。' FROM `quest_template` WHERE `ID` = 175029 AND `LogDescription` IN ('启动风车，磨出制作著名的邓希尔馅饼所需的面粉。','启动风车生产制作著名邓舍尔派所需的面粉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175030,'zhCN','从邓舍尔酒馆获取邓舍尔鸡蛋和优质风拂牛奶。' FROM `quest_template` WHERE `ID` = 175030 AND `LogDescription` IN ('从邓希尔酒馆取得邓希尔鸡蛋和上等风袭奶。','从邓舍尔酒馆获取邓舍尔鸡蛋和优质风拂牛奶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175031,'zhCN','等待面包师完成制作著名的邓舍尔派。' FROM `quest_template` WHERE `ID` = 175031 AND `LogDescription` IN ('等待面包师做好著名的邓希尔馅饼。','等待面包师完成制作著名的邓舍尔派。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175032,'zhCN','找到属于邓舍尔搬运工达罗德的魔法护身符。' FROM `quest_template` WHERE `ID` = 175032 AND `LogDescription` IN ('找到邓希尔搬运工达隆德遗失的魔法护符。','找到属于邓舍尔搬运工达罗德的魔法护身符。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175033,'zhCN','拿起达罗德的商品，通过洞穴前往镀金山谷。到达后，前往纳玛瑞安圣所找到哈尔丁·绿歌。' FROM `quest_template` WHERE `ID` = 175033 AND `LogDescription` IN ('取走达隆德的货物，穿过洞穴前往镀金谷。到达后前往纳玛丽恩圣所，找到哈尔丁·绿歌。','拿起达罗德的商品，通过洞穴前往镀金山谷。到达后，前往纳玛瑞安圣所找到哈尔丁·绿歌。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175034,'zhCN','杀死斯卡代尔德熊，把它们的毛皮带给约恩·萨尔or。' FROM `quest_template` WHERE `ID` = 175034 AND `LogDescription` IN ('杀死斯卡德尔德熊，把它们的毛皮带给约南·塔洛尔。','杀死斯卡代尔德熊，把它们的毛皮带给约恩·萨尔or。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175035,'zhCN','寻找线索追踪阿贝隆和凯恩，看看他们遭遇了什么。' FROM `quest_template` WHERE `ID` = 175035 AND `LogDescription` IN ('寻找线索，追踪阿贝隆与凯恩，查明他们遭遇了什么。','寻找线索追踪阿贝隆和凯恩，看看他们遭遇了什么。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175036,'zhCN','检查兰德克旁边的尸体，伪装成伊尔迪尔潜入埃尔德梅恩洞穴。' FROM `quest_template` WHERE `ID` = 175036 AND `LogDescription` IN ('检查兰德克身旁的尸体，伪装成艾尔迪尔混入艾尔德梅因洞窟。','检查兰德克旁边的尸体，伪装成伊尔迪尔潜入埃尔德梅恩洞穴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175037,'zhCN','向伊尔迪尔候选人发起挑战并击败他们。' FROM `quest_template` WHERE `ID` = 175037 AND `LogDescription` IN ('向艾尔迪尔候选者发起决斗并击败他们。','向伊尔迪尔候选人发起挑战并击败他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175038,'zhCN','在埃尔德曼矿坑击杀酋长克拉加恩，将他的头颅带给兰德克。' FROM `quest_template` WHERE `ID` = 175038 AND `LogDescription` IN ('在艾尔德梅因矿洞中杀死克拉加恩酋长，并把他的头带给兰德克。','在埃尔德曼矿坑击杀酋长克拉加恩，将他的头颅带给兰德克。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175039,'zhCN','找到打开凯恩笼子的钥匙。为此，击败附近的伊尔迪尔。' FROM `quest_template` WHERE `ID` = 175039 AND `LogDescription` IN ('找到能打开凯恩牢笼的钥匙。为此，击败附近的艾尔迪尔。','找到打开凯恩笼子的钥匙。为此，击败附近的伊尔迪尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175040,'zhCN','返回克雷斯特海恩的阿拉利亚，告诉她你发现的关于她儿子们命运的消息。' FROM `quest_template` WHERE `ID` = 175040 AND `LogDescription` IN ('回到克雷斯特海恩向阿拉莉娅复命，告诉她你查到的关于她两个儿子下落的真相。','返回克雷斯特海恩的阿拉利亚，告诉她你发现的关于她儿子们命运的消息。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175041,'zhCN','在克雷斯特海恩墓地，将阿贝隆的遗物埋在诺汉·多尔门墓旁。' FROM `quest_template` WHERE `ID` = 175041 AND `LogDescription` IN ('在克雷斯特海恩墓园，把阿贝隆的遗物埋到诺甘石棚的墓旁。','在克雷斯特海恩墓地，将阿贝隆的遗物埋在诺汉·多尔门墓旁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175042,'zhCN','击败在克雷斯特海恩教堂地穴中徘徊的亡灵。' FROM `quest_template` WHERE `ID` = 175042 AND `LogDescription` IN ('击败在克雷斯特海恩教堂地下墓室中游荡的亡灵。','击败在克雷斯特海恩教堂地穴中徘徊的亡灵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175043,'zhCN','在冠岩教堂的地下墓穴中找到阿兰娜的坟墓。' FROM `quest_template` WHERE `ID` = 175043 AND `LogDescription` IN ('在克雷斯特海恩教堂的墓室中找到阿兰娜的墓。','在冠岩教堂的地下墓穴中找到阿兰娜的坟墓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175044,'zhCN','在冠岩的旅店找到艾斯琳。' FROM `quest_template` WHERE `ID` = 175044 AND `LogDescription` IN ('到克雷斯特海恩的旅店找艾什琳。','在冠岩的旅店找到艾斯琳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175045,'zhCN','获得三位斯卡德德女巫的祝福。' FROM `quest_template` WHERE `ID` = 175045 AND `LogDescription` IN ('获得三位斯卡德尔德女巫的祝福。','获得三位斯卡德德女巫的祝福。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175046,'zhCN','为商人默塞尔捕捉斯卡代尔德鳟鱼。' FROM `quest_template` WHERE `ID` = 175046 AND `LogDescription` IN ('为商人梅塞尔捕捉斯卡德尔德鳟鱼。','为商人默塞尔捕捉斯卡代尔德鳟鱼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175047,'zhCN','消灭锯齿洞穴内的伊尔迪尔。' FROM `quest_template` WHERE `ID` = 175047 AND `LogDescription` IN ('消灭锯齿洞窟内的艾尔迪尔。','消灭锯齿洞穴内的伊尔迪尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175048,'zhCN','深入夜织洞穴，击败角族，关闭黑木裂隙。' FROM `quest_template` WHERE `ID` = 175048 AND `LogDescription` IN ('进入夜织洞窟，击败有角者，并封上黑木裂隙。','深入夜织洞穴，击败角族，关闭黑木裂隙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175049,'zhCN','在急救用品中搜索厚绷带，救治伤员。' FROM `quest_template` WHERE `ID` = 175049 AND `LogDescription` IN ('在急救物资中找出厚绷带，救治伤员。','在急救用品中搜索厚绷带，救治伤员。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175050,'zhCN','在霜鬃伏击周围找回阵亡士兵的徽章。' FROM `quest_template` WHERE `ID` = 175050 AND `LogDescription` IN ('在霜鬃伏击地一带找回阵亡士兵的徽记。','在霜鬃伏击周围找回阵亡士兵的徽章。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175051,'zhCN','杀死在国王大道游荡的霜鬃伏击者。' FROM `quest_template` WHERE `ID` = 175051 AND `LogDescription` IN ('杀死在王者大道上游荡的霜鬃伏击者。','杀死在国王大道游荡的霜鬃伏击者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175052,'zhCN','杀死祖拉蒙达废墟和洞穴内的霜鬃巨魔。' FROM `quest_template` WHERE `ID` = 175052 AND `LogDescription` IN ('杀死祖拉蒙达废墟与洞窟中的霜鬃巨魔。','杀死祖拉蒙达废墟和洞穴内的霜鬃巨魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175053,'zhCN','获得主钥匙，释放祖拉蒙达洞穴内的人质。' FROM `quest_template` WHERE `ID` = 175053 AND `LogDescription` IN ('取得万能钥匙，解救祖拉蒙达洞窟内的人质。','获得主钥匙，释放祖拉蒙达洞穴内的人质。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175054,'zhCN','将阿格拉莫尔的头交给弗里伦中尉。' FROM `quest_template` WHERE `ID` = 175054 AND `LogDescription` IN ('将阿格拉莫尔的头颅交给弗里伦中尉。','将阿格拉莫尔的头交给弗里伦中尉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175055,'zhCN','联系旧瞭望塔的莎拉修女。' FROM `quest_template` WHERE `ID` = 175055 AND `LogDescription` IN ('前往旧哨塔与莎拉修女联系。','联系旧瞭望塔的莎拉修女。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175056,'zhCN','向圣光祈祷为伤员带来安慰，并向篝火中投入木柴来维持它。' FROM `quest_template` WHERE `ID` = 175056 AND `LogDescription` IN ('向圣光祈祷，为伤者带来慰藉，并向篝火中投入木柴。','向圣光祈祷为伤员带来安慰，并向篝火中投入木柴来维持它。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175057,'zhCN','在卡拉多尔桥杀死晋升者阿尔塔''津。' FROM `quest_template` WHERE `ID` = 175057 AND `LogDescription` IN ('在卡拉多尔桥击杀飞升者阿尔塔津。','在卡拉多尔桥杀死晋升者阿尔塔''津。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175058,'zhCN','收集卡拉多尔桥内的医疗箱、武器和弹药。' FROM `quest_template` WHERE `ID` = 175058 AND `LogDescription` IN ('收集卡拉多尔桥内的医疗物资箱、武器与弹药。','收集卡拉多尔桥内的医疗箱、武器和弹药。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175059,'zhCN','将发生的一切告诉德雷文爵士。' FROM `quest_template` WHERE `ID` = 175059 AND `LogDescription` IN ('向德雷温爵士禀报一切经过。','将发生的一切告诉德雷文爵士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175060,'zhCN','点燃国王大道周围的人类和巨魔尸体。' FROM `quest_template` WHERE `ID` = 175060 AND `LogDescription` IN ('焚烧王者大道沿途的人类与巨魔尸体。','点燃国王大道周围的人类和巨魔尸体。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175061,'zhCN','找到斯卡伊登村，消灭伊尔迪尔的存在，将他们的首领的头交给德雷文爵士。' FROM `quest_template` WHERE `ID` = 175061 AND `LogDescription` IN ('找到斯凯德恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。','找到斯卡伊登村，消灭伊尔迪尔的存在，将他们的首领的头交给德雷文爵士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175062,'zhCN','击败斯卡伊登村附近河边潜伏的黑暗德鲁伊。' FROM `quest_template` WHERE `ID` = 175062 AND `LogDescription` IN ('击败潜伏在斯凯德恩村附近河边的黑暗德鲁伊。','击败斯卡伊登村附近河边潜伏的黑暗德鲁伊。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175063,'zhCN','找到加尔代恩村，消灭伊尔迪尔的存在，将他们的首领的头交给德雷文爵士。' FROM `quest_template` WHERE `ID` = 175063 AND `LogDescription` IN ('找到加尔代恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。','找到加尔代恩村，消灭伊尔迪尔的存在，将他们的首领的头交给德雷文爵士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175064,'zhCN','从道莫尔峰收集野猪肉。' FROM `quest_template` WHERE `ID` = 175064 AND `LogDescription` IN ('从道莫尔峰收集野猪的肉。','从道莫尔峰收集野猪肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175065,'zhCN','清理道莫尔峰的狮鹫巢穴，收集掉落的羽毛。' FROM `quest_template` WHERE `ID` = 175065 AND `LogDescription` IN ('清理道莫尔峰的狮鹫巢穴，并收集掉落的羽毛。','清理道莫尔峰的狮鹫巢穴，收集掉落的羽毛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175066,'zhCN','在道莫尔峰骑上狮鹫达尔恩，飞越斯卡代尔德。' FROM `quest_template` WHERE `ID` = 175066 AND `LogDescription` IN ('在道莫尔峰骑上名为达恩的狮鹫，飞越斯卡德尔德。','在道莫尔峰骑上狮鹫达尔恩，飞越斯卡代尔德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175067,'zhCN','在影牙湖畔的孤独小屋与拉尔达交谈。' FROM `quest_template` WHERE `ID` = 175067 AND `LogDescription` IN ('与影井湖畔孤屋中的拉尔达交谈。','在影牙湖畔的孤独小屋与拉尔达交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175068,'zhCN','杀死9个影牙鱼人战士和5个影牙鱼人预言者。' FROM `quest_template` WHERE `ID` = 175068 AND `LogDescription` IN ('杀死9名影井鱼人战士和5名影井鱼人预言者。','杀死9个影牙鱼人战士和5个影牙鱼人预言者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175069,'zhCN','在影牙瀑布寻找关于多萝西下落的线索。' FROM `quest_template` WHERE `ID` = 175069 AND `LogDescription` IN ('在影井瀑布搜寻多萝西下落的线索。','在影牙瀑布寻找关于多萝西下落的线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175070,'zhCN','处理影牙附近的狗头人威胁。' FROM `quest_template` WHERE `ID` = 175070 AND `LogDescription` IN ('解决影井一带的狗头人威胁。','处理影牙附近的狗头人威胁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175071,'zhCN','在影牙洞穴内寻找关于多萝西下落的线索。' FROM `quest_template` WHERE `ID` = 175071 AND `LogDescription` IN ('在影井洞窟中搜寻多萝西下落的线索。','在影牙洞穴内寻找关于多萝西下落的线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175072,'zhCN','在风拂哨站与多萝西的父亲罗斯福斯对质。' FROM `quest_template` WHERE `ID` = 175072 AND `LogDescription` IN ('到风袭哨塔质问多萝西的父亲罗斯福斯。','在风拂哨站与多萝西的父亲罗斯福斯对质。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175073,'zhCN','与影牙村的奶酪大师阿尔莫交谈。' FROM `quest_template` WHERE `ID` = 175073 AND `LogDescription` IN ('与影井村的奶酪大师阿尔莫交谈。','与影牙村的奶酪大师阿尔莫交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175074,'zhCN','用风拂奶牛的新鲜牛奶装满桶。' FROM `quest_template` WHERE `ID` = 175074 AND `LogDescription` IN ('从风袭的奶牛身上挤满几桶鲜奶。','用风拂奶牛的新鲜牛奶装满桶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175075,'zhCN','从风拂洞穴收集新鲜霉菌。' FROM `quest_template` WHERE `ID` = 175075 AND `LogDescription` IN ('从风袭洞窟采集新鲜霉菌。','从风拂洞穴收集新鲜霉菌。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175076,'zhCN','剪风拂绵羊的毛，收集羊毛捆。' FROM `quest_template` WHERE `ID` = 175076 AND `LogDescription` IN ('为风袭的绵羊剪毛，收集成捆的羊毛。','剪风拂绵羊的毛，收集羊毛捆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175077,'zhCN','杀死高风狼和它们的头狼，天喉。' FROM `quest_template` WHERE `ID` = 175077 AND `LogDescription` IN ('杀死高风狼群，以及它们的头狼天喉。','杀死高风狼和它们的头狼，天喉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175078,'zhCN','前往塔脚下堤坝上的阿拉塞尔营地。' FROM `quest_template` WHERE `ID` = 175078 AND `LogDescription` IN ('前往塔脚下堤岸旁的阿拉塞尔营地。','前往塔脚下堤坝上的阿拉塞尔营地。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175079,'zhCN','击败从后方围攻安德拉斯特堡垒的黑石兽人战士。' FROM `quest_template` WHERE `ID` = 175079 AND `LogDescription` IN ('从后方击败围攻安德拉斯特要塞的黑石兽人战士。','击败从后方围攻安德拉斯特堡垒的黑石兽人战士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175081,'zhCN','在附近的树林中寻找安德拉斯特堡垒的狩猎大师凯瑟里克·萨德森。' FROM `quest_template` WHERE `ID` = 175081 AND `LogDescription` IN ('在附近的林地中寻找安德拉斯特要塞的狩猎大师凯瑟里克·萨德森。','在附近的树林中寻找安德拉斯特堡垒的狩猎大师凯瑟里克·萨德森。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175082,'zhCN','从曲丘森林收集牦牛肉来喂养要塞的士兵。' FROM `quest_template` WHERE `ID` = 175082 AND `LogDescription` IN ('在崎岖丘陵的森林中收集牦牛肉，以供养要塞的士兵。','从曲丘森林收集牦牛肉来喂养要塞的士兵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175083,'zhCN','找到泉水边的高等精灵，获取一批附魔水。' FROM `quest_template` WHERE `ID` = 175083 AND `LogDescription` IN ('找到泉水旁的高等精灵，取得一批魔法之水。','找到泉水边的高等精灵，获取一批附魔水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175084,'zhCN','用附魔水装满双耳瓶，击败泉水的守护灵魂，将其带回安德拉斯特要塞治疗受伤的士兵。' FROM `quest_template` WHERE `ID` = 175084 AND `LogDescription` IN ('用魔法之水装满陶瓮，击败泉水的守护之灵，再把它带回安德拉斯特要塞治愈受伤的士兵。','用附魔水装满双耳瓶，击败泉水的守护灵魂，将其带回安德拉斯特要塞治疗受伤的士兵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175085,'zhCN','向安德拉斯特要塞新到的新兵发起决斗。' FROM `quest_template` WHERE `ID` = 175085 AND `LogDescription` IN ('向安德拉斯特要塞新到的士兵发起决斗。','向安德拉斯特要塞新到的新兵发起决斗。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175086,'zhCN','在凯雷波尔要塞外围找到军情七处的特工。' FROM `quest_template` WHERE `ID` = 175086 AND `LogDescription` IN ('在凯雷博尔堡垒外郊找到军情七处的特工。','在凯雷波尔要塞外围找到军情七处的特工。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175087,'zhCN','潜入凯雷波尔要塞，消灭马厩管理员威维尔、屠夫艾戈尔和术士卡雷戈尔。' FROM `quest_template` WHERE `ID` = 175087 AND `LogDescription` IN ('潜入凯雷博尔堡垒，除掉兽栏管理员威维尔、屠夫埃戈尔和术士卡雷戈尔。','潜入凯雷波尔要塞，消灭马厩管理员威维尔、屠夫艾戈尔和术士卡雷戈尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175088,'zhCN','在凯雷波尔要塞的堡垒中击杀黑石冠军库尔甘。' FROM `quest_template` WHERE `ID` = 175088 AND `LogDescription` IN ('在凯雷博尔堡垒的棱堡中杀死黑石勇士库尔甘。','在凯雷波尔要塞的堡垒中击杀黑石冠军库尔甘。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175089,'zhCN','击败潜伏在影泉的黑石伏击者。' FROM `quest_template` WHERE `ID` = 175089 AND `LogDescription` IN ('击败潜伏在影井中的黑石伏击者。','击败潜伏在影泉的黑石伏击者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175090,'zhCN','回到安德拉斯特要塞的摩尔指挥官那里。' FROM `quest_template` WHERE `ID` = 175090 AND `LogDescription` IN ('回到安德拉斯特要塞，向指挥官摩尔复命。','回到安德拉斯特要塞的摩尔指挥官那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175092,'zhCN','击败安德拉斯特要塞附近的黑铁矮人，揭露他们的计划。收集他们的笔记，然后拼凑起来破译他们的计划。' FROM `quest_template` WHERE `ID` = 175092 AND `LogDescription` IN ('击败安德拉斯特要塞附近的黑铁矮人，弄清他们的图谋。收集他们留下的笔记，再将其拼合整理，以破解他们的计划。','击败安德拉斯特要塞附近的黑铁矮人，揭露他们的计划。收集他们的笔记，然后拼凑起来破译他们的计划。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175093,'zhCN','通知 Dun Kazad 的领主阿扎加尔·石歌。' FROM `quest_template` WHERE `ID` = 175093 AND `LogDescription` IN ('通知铁炉堡的参议员巴林·红石。','通知 Dun Kazad 的领主阿扎加尔·石歌。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175094,'zhCN','在镀金山谷找到梅雷迪尔·阳心，确保她安全。' FROM `quest_template` WHERE `ID` = 175094 AND `LogDescription` IN ('在镀金谷找到梅雷迪尔·阳心，并确认她平安无事。','在镀金山谷找到梅雷迪尔·阳心，确保她安全。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175095,'zhCN','在镀金山谷为梅雷迪尔·阳心收集贝洛莱特花。' FROM `quest_template` WHERE `ID` = 175095 AND `LogDescription` IN ('在镀金谷为梅雷迪尔·阳心采集贝洛莱特花。','在镀金山谷为梅雷迪尔·阳心收集贝洛莱特花。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175096,'zhCN','使用纳马里恩水晶安抚狂怒的树人，然后找到考拉诺斯。' FROM `quest_template` WHERE `ID` = 175096 AND `LogDescription` IN ('使用纳玛丽恩水晶安抚愤怒树人，然后找到考拉诺斯。','使用纳马里恩水晶安抚狂怒的树人，然后找到考拉诺斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175097,'zhCN','在镀金山谷杀死血精灵法师并摧毁他们的恶魔水晶。' FROM `quest_template` WHERE `ID` = 175097 AND `LogDescription` IN ('在镀金谷杀死血精灵魔导师，摧毁他们的恶魔水晶。','在镀金山谷杀死血精灵法师并摧毁他们的恶魔水晶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175098,'zhCN','使用德鲁伊琥珀治愈镀金山谷中受伤的树妖。' FROM `quest_template` WHERE `ID` = 175098 AND `LogDescription` IN ('使用德鲁伊琥珀治疗镀金谷中受伤的树妖。','使用德鲁伊琥珀治愈镀金山谷中受伤的树妖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175099,'zhCN','回到阿玛兰斯·内米尔女士那里，警告她森林下的威胁。' FROM `quest_template` WHERE `ID` = 175099 AND `LogDescription` IN ('回到阿玛兰瑟·奈米尔女士身边，警告她森林之下潜藏的威胁。','回到阿玛兰斯·内米尔女士那里，警告她森林下的威胁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175100,'zhCN','潜入圣所下的湖泊，找到淹没的入口，进入艾尔达亚之厅。' FROM `quest_template` WHERE `ID` = 175100 AND `LogDescription` IN ('潜入圣所之下的湖泊，找到水下的入口，进入厄尔达娅之厅。','潜入圣所下的湖泊，找到淹没的入口，进入艾尔达亚之厅。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175101,'zhCN','在艾尔达亚之厅内杀死"家族"的邪教徒。' FROM `quest_template` WHERE `ID` = 175101 AND `LogDescription` IN ('杀死厄尔达娅之厅内家族的教徒。','在艾尔达亚之厅内杀死"家族"的邪教徒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175102,'zhCN','在艾尔达亚之厅深处对抗族长萨里安，结束他的疯狂。' FROM `quest_template` WHERE `ID` = 175102 AND `LogDescription` IN ('在厄尔达娅之厅深处与塔利昂族长对峙，终结他的疯狂。','在艾尔达亚之厅深处对抗族长萨里安，结束他的疯狂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175103,'zhCN','将神圣的金种子带到采矿村庄，种在矿附近。' FROM `quest_template` WHERE `ID` = 175103 AND `LogDescription` IN ('把祝福金种交给矿村里的阿尔托·比尔伯格，并将它种在矿洞旁。','将神圣的金种子带到采矿村庄，种在矿附近。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175104,'zhCN','从镀金山谷的森林地面收集附魔松果，带给塞勒多恩。' FROM `quest_template` WHERE `ID` = 175104 AND `LogDescription` IN ('在镀金谷的林地上采集附魔松果，交给塞勒多恩。','从镀金山谷的森林地面收集附魔松果，带给塞勒多恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175105,'zhCN','将塞勒多恩的附魔面包分发给纳马里恩圣所的居民。' FROM `quest_template` WHERE `ID` = 175105 AND `LogDescription` IN ('把塞勒多恩的附魔面包分发给纳玛丽恩圣所的居民。','将塞勒多恩的附魔面包分发给纳马里恩圣所的居民。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175106,'zhCN','清除位于圣所北部卡拉多尔桥下的艾尔迪尔营地。' FROM `quest_template` WHERE `ID` = 175106 AND `LogDescription` IN ('清剿圣所以北、卡拉多尔桥下的艾尔迪尔营地。','清除位于圣所北部卡拉多尔桥下的艾尔迪尔营地。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175107,'zhCN','前往岩碎废墟，向游侠桑德尔报告，调查艾尔迪尔的袭击。' FROM `quest_template` WHERE `ID` = 175107 AND `LogDescription` IN ('前往碎岩废墟，向游侠坦德尔报到并调查艾尔迪尔人的袭击。','前往岩碎废墟，向游侠桑德尔报告，调查艾尔迪尔的袭击。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175108,'zhCN','在矿洞深处搜索可能在艾尔迪尔袭击中幸存的村民。' FROM `quest_template` WHERE `ID` = 175108 AND `LogDescription` IN ('深入矿洞深处，寻找可能在艾尔迪尔袭击中幸存的村民。','在矿洞深处搜索可能在艾尔迪尔袭击中幸存的村民。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175109,'zhCN','调查矿洞中的幸存者，消灭你遇到的任何威胁。' FROM `quest_template` WHERE `ID` = 175109 AND `LogDescription` IN ('在矿洞中搜寻幸存者，并消灭你遇到的所有威胁。','调查矿洞中的幸存者，消灭你遇到的任何威胁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175110,'zhCN','向桑德尔报告矿洞中发生的事情。' FROM `quest_template` WHERE `ID` = 175110 AND `LogDescription` IN ('向坦德尔报告矿洞里发生的事。','向桑德尔报告矿洞中发生的事情。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175111,'zhCN','在树林中找到劳瑞林和泰尔佩里昂的营地。' FROM `quest_template` WHERE `ID` = 175111 AND `LogDescription` IN ('在森林中找到劳瑞林与泰尔佩里昂的营地。','在树林中找到劳瑞林和泰尔佩里昂的营地。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175112,'zhCN','在布雷卡格高地击败艾尔迪尔。' FROM `quest_template` WHERE `ID` = 175112 AND `LogDescription` IN ('击败布赖卡格高地的艾尔迪尔。','在布雷卡格高地击败艾尔迪尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175113,'zhCN','使用劳瑞林的爆炸炸药摧毁布雷卡格高地瞭望塔。' FROM `quest_template` WHERE `ID` = 175113 AND `LogDescription` IN ('使用劳瑞林的炸药包摧毁布赖卡格高地哨塔。','使用劳瑞林的爆炸炸药摧毁布雷卡格高地瞭望塔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175114,'zhCN','在布雷卡格高地击败酋长赛达恩' FROM `quest_template` WHERE `ID` = 175114 AND `LogDescription` IN ('在布赖卡格高地击败赛达恩酋长','在布雷卡格高地击败酋长赛达恩')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175117,'zhCN','使用泰尔佩里昂的猫科护身符潜入贝埃尔斯卡达，揭露艾尔迪尔的计划。' FROM `quest_template` WHERE `ID` = 175117 AND `LogDescription` IN ('使用泰尔佩里昂的猫形护符潜入巴列斯卡达，查明艾尔迪尔的计划。','使用泰尔佩里昂的猫科护身符潜入贝埃尔斯卡达，揭露艾尔迪尔的计划。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175118,'zhCN','与迪尔德丽交谈，查明裂岩人民的命运。' FROM `quest_template` WHERE `ID` = 175118 AND `LogDescription` IN ('与黛尔德拉交谈，了解碎岩百姓的命运。','与迪尔德丽交谈，查明裂岩人民的命运。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175119,'zhCN','在巴伊莱斯卡达山丘上击碎莫格维纳的沉默者的面具来解放他们。' FROM `quest_template` WHERE `ID` = 175119 AND `LogDescription` IN ('在巴列斯卡达上方的山丘上击碎面具，解救摩根娜的寂静者。','在巴伊莱斯卡达山丘上击碎莫格维纳的沉默者的面具来解放他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175120,'zhCN','拜访雄鹿祭坛，献上骨制护符以获得他的祝福。' FROM `quest_template` WHERE `ID` = 175120 AND `LogDescription` IN ('前往巨鹿祭坛，献上骨制护符以求得他的祝福。','拜访雄鹿祭坛，献上骨制护符以获得他的祝福。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175121,'zhCN','将迪尔德丽的毒药送往灰堡城堡厨房的哈格隆德·多罗斯处。' FROM `quest_template` WHERE `ID` = 175121 AND `LogDescription` IN ('把黛尔德拉的毒药交给格雷斯基城堡厨房里的哈格隆德·多罗斯。','将迪尔德丽的毒药送往灰堡城堡厨房的哈格隆德·多罗斯处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175122,'zhCN','将有毒的点心送到塞蕾尼亚女士的私人房间。' FROM `quest_template` WHERE `ID` = 175122 AND `LogDescription` IN ('把毒点心送到塞伦娅女士的私人内室。','将有毒的点心送到塞蕾尼亚女士的私人房间。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175123,'zhCN','聆听塞蕾尼亚·寒湖女士的忏悔。' FROM `quest_template` WHERE `ID` = 175123 AND `LogDescription` IN ('聆听塞伦娅·冷沼女士的忏悔。','聆听塞蕾尼亚·寒湖女士的忏悔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175124,'zhCN','将塞蕾尼亚女士的戒指送到巴伊莱斯卡达的迪尔德丽处。' FROM `quest_template` WHERE `ID` = 175124 AND `LogDescription` IN ('把塞伦娅女士的戒指交给巴列斯卡达的黛尔德拉。','将塞蕾尼亚女士的戒指送到巴伊莱斯卡达的迪尔德丽处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175125,'zhCN','进入莫格维纳的小屋，取回她的魔法书。' FROM `quest_template` WHERE `ID` = 175125 AND `LogDescription` IN ('进入摩根娜的小屋，取回她的魔典。','进入莫格维纳的小屋，取回她的魔法书。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175126,'zhCN','进入暗影骨渊，在莫格维娜完成仪式前击败她。' FROM `quest_template` WHERE `ID` = 175126 AND `LogDescription` IN ('进入影骨深渊，在摩根娜完成仪式之前击败她。','进入暗影骨渊，在莫格维娜完成仪式前击败她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175127,'zhCN','查明逃往凋零海岸的裂岩难民的命运。' FROM `quest_template` WHERE `ID` = 175127 AND `LogDescription` IN ('查明逃往褪色海岸的碎岩难民的下落。','查明逃往凋零海岸的裂岩难民的命运。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175128,'zhCN','深入凋零海岸的鱼人村庄，解救裂岩囚犯，然后向桑德尔报告。' FROM `quest_template` WHERE `ID` = 175128 AND `LogDescription` IN ('深入褪色海岸的鱼人村落，救出碎岩的俘虏，然后向坦德尔复命。','深入凋零海岸的鱼人村庄，解救裂岩囚犯，然后向桑德尔报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175129,'zhCN','消灭凋零海岸的刺鳞鱼人威胁。' FROM `quest_template` WHERE `ID` = 175129 AND `LogDescription` IN ('消灭褪色海岸的刺鳞鱼人威胁。','消灭凋零海岸的刺鳞鱼人威胁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175130,'zhCN','将未知的鱼人刺尖送到灰堡的阿尔卡里安处。' FROM `quest_template` WHERE `ID` = 175130 AND `LogDescription` IN ('把来历不明的鱼人棘刺交给格雷斯基的阿尔卡里安。','将未知的鱼人刺尖送到灰堡的阿尔卡里安处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175131,'zhCN','侦查蜿蜒之路上的伏击地点，调查发生了什么，追踪大使萨尔加斯·安威玛尔。' FROM `quest_template` WHERE `ID` = 175131 AND `LogDescription` IN ('侦察蜿蜒之路上的埋伏现场，调查事情的经过，并找到塔加斯·安威玛尔大使。','侦查蜿蜒之路上的伏击地点，调查发生了什么，追踪大使萨尔加斯·安威玛尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175132,'zhCN','与尼维拉恩的旅店老板达利尼尔交谈，请他帮助找一个能解读信件加密内容的人。' FROM `quest_template` WHERE `ID` = 175132 AND `LogDescription` IN ('与尼维拉恩的旅店老板达利格尼尔交谈，请他帮忙找出能够破译信件加密内容的人。','与尼维拉恩的旅店老板达利尼尔交谈，请他帮助找一个能解读信件加密内容的人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175133,'zhCN','喂养尼维拉恩农场的牦牛，清理马厩中的脏稻草。' FROM `quest_template` WHERE `ID` = 175133 AND `LogDescription` IN ('喂养尼维拉恩农场的牦牛，并清理它们畜栏里的脏稻草。','喂养尼维拉恩农场的牦牛，清理马厩中的脏稻草。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175134,'zhCN','与旅店的达利尼尔交谈，帮助他代表戈林为口渴的顾客提供啤酒。' FROM `quest_template` WHERE `ID` = 175134 AND `LogDescription` IN ('在旅店里与达利格尼尔交谈，代戈林帮他给口渴的客人上酒。','与旅店的达利尼尔交谈，帮助他代表戈林为口渴的顾客提供啤酒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175135,'zhCN','在丹卡赞寻找铁炉堡外交使团首领萨尔加斯·安威玛尔参议员，向他汇报你的发现。' FROM `quest_template` WHERE `ID` = 175135 AND `LogDescription` IN ('在丹卡扎德寻找铁炉堡外交车队的首领、参议员塔加斯·安威玛尔，向他禀报你的发现。','在丹卡赞寻找铁炉堡外交使团首领萨尔加斯·安威玛尔参议员，向他汇报你的发现。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175136,'zhCN','前往丹卡赞城的谒见广场，向领主阿扎加尔·石歌报到。' FROM `quest_template` WHERE `ID` = 175136 AND `LogDescription` IN ('前往丹卡扎德的觐见广场，向阿扎加尔·石歌领主报到。','前往丹卡赞城的谒见广场，向领主阿扎加尔·石歌报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175137,'zhCN','与丹卡赞的博格沃尔夫将军交谈，了解如何协助城市防御。' FROM `quest_template` WHERE `ID` = 175137 AND `LogDescription` IN ('与丹卡扎德的鲍格沃夫将军交谈，看看你能如何协助城防。','与丹卡赞的博格沃尔夫将军交谈，了解如何协助城市防御。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175138,'zhCN','前往机械天线前哨站，与机械工程师诺丁·螺丝刀交谈。' FROM `quest_template` WHERE `ID` = 175138 AND `LogDescription` IN ('前往麦坦泰纳前哨，与机械师诺丁·螺丝刀交谈。','前往机械天线前哨站，与机械工程师诺丁·螺丝刀交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175140,'zhCN','前往机械天线站，查明正在发生的事情。' FROM `quest_template` WHERE `ID` = 175140 AND `LogDescription` IN ('前往麦坦泰纳站，查明那里正在发生什么。','前往机械天线站，查明正在发生的事情。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175141,'zhCN','在机械天线站击败裂天线穴居怪。' FROM `quest_template` WHERE `ID` = 175141 AND `LogDescription` IN ('击败麦坦泰纳站的天线撕裂者穴居怪。','在机械天线站击败裂天线穴居怪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175142,'zhCN','在机械天线站收集机械天线零件。' FROM `quest_template` WHERE `ID` = 175142 AND `LogDescription` IN ('在麦坦泰纳站收集麦坦泰纳零件。','在机械天线站收集机械天线零件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175143,'zhCN','在机械天线站击败领导穴居怪的黑铁矮人。' FROM `quest_template` WHERE `ID` = 175143 AND `LogDescription` IN ('击败在麦坦泰纳站率领穴居怪的黑铁矮人。','在机械天线站击败领导穴居怪的黑铁矮人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175144,'zhCN','护送警报机器人到机械天线前哨站。' FROM `quest_template` WHERE `ID` = 175144 AND `LogDescription` IN ('把报警机器人搬运到麦坦泰纳前哨。','护送警报机器人到机械天线前哨站。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175145,'zhCN','前往 Dun Kazad，向鲍格沃尔夫通报元天线站的事件。' FROM `quest_template` WHERE `ID` = 175145 AND `LogDescription` IN ('前往丹卡扎德，把麦坦泰纳站发生的事告知鲍格沃夫。','前往 Dun Kazad，向鲍格沃尔夫通报元天线站的事件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175147,'zhCN','击败在博雷奥斯要塞周围徘徊的霜鬃巨魔。' FROM `quest_template` WHERE `ID` = 175147 AND `LogDescription` IN ('击败在博雷奥斯堡附近游荡的霜鬃巨魔。','击败在博雷奥斯要塞周围徘徊的霜鬃巨魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175148,'zhCN','从冬之路博雷奥斯要塞周围的巢穴中回收狮鹫蛋。' FROM `quest_template` WHERE `ID` = 175148 AND `LogDescription` IN ('从寒冬之路上博雷奥斯堡周边的巢穴中取回狮鹫蛋。','从冬之路博雷奥斯要塞周围的巢穴中回收狮鹫蛋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175149,'zhCN','击败霜鬃袭击者的首领，将他的头带给达尔格兰。' FROM `quest_template` WHERE `ID` = 175149 AND `LogDescription` IN ('击败霜鬃劫掠者的首领，把他的头颅交给达格兰。','击败霜鬃袭击者的首领，将他的头带给达尔格兰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175150,'zhCN','摧毁冬之路霜鬃营地的部落补给。' FROM `quest_template` WHERE `ID` = 175150 AND `LogDescription` IN ('摧毁寒冬之路上霜鬃营地里的部落补给。','摧毁冬之路霜鬃营地的部落补给。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175151,'zhCN','杀死冬之路霜鬃营地的部落特工。' FROM `quest_template` WHERE `ID` = 175151 AND `LogDescription` IN ('杀死寒冬之路上霜鬃营地里的部落密探。','杀死冬之路霜鬃营地的部落特工。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175152,'zhCN','沿着冬之路前往莫罗杜因山顶，保护斯里姆姆斯免受巨魔的伤害。' FROM `quest_template` WHERE `ID` = 175152 AND `LogDescription` IN ('沿寒冬之路前往莫罗杜因山顶，保护斯里姆斯不受巨魔侵害。','沿着冬之路前往莫罗杜因山顶，保护斯里姆姆斯免受巨魔的伤害。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175153,'zhCN','从冬之路霜鬃营地的巨魔那里获取精神香，前往残峰山顶。' FROM `quest_template` WHERE `ID` = 175153 AND `LogDescription` IN ('从寒冬之路霜鬃营地的巨魔手中取得灵魂熏香，并前往瘸峰之巅。','从冬之路霜鬃营地的巨魔那里获取精神香，前往残峰山顶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175154,'zhCN','与安祖尔丁交谈，前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。' FROM `quest_template` WHERE `ID` = 175154 AND `LogDescription` IN ('与安祖尔丁交谈以前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。','与安祖尔丁交谈，前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175155,'zhCN','询问祖拉尼兹关于攻击斯里姆姆斯神殿的奇怪有毒巨魔。' FROM `quest_template` WHERE `ID` = 175155 AND `LogDescription` IN ('向祖拉尼兹打听那些袭击斯里姆斯神庙的怪异毒化巨魔。','询问祖拉尼兹关于攻击斯里姆姆斯神殿的奇怪有毒巨魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175156,'zhCN','回到 Dun Kazad，向鲍格沃尔夫通报病光之子的威胁。' FROM `quest_template` WHERE `ID` = 175156 AND `LogDescription` IN ('返回丹卡扎德，向鲍格沃夫告知病光之子带来的威胁。','回到 Dun Kazad，向鲍格沃尔夫通报病光之子的威胁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175157,'zhCN','击败驻扎在安祖拉克洞穴中的霜鬃巨魔。' FROM `quest_template` WHERE `ID` = 175157 AND `LogDescription` IN ('击败盘踞在安祖拉克洞窟中的霜鬃巨魔。','击败驻扎在安祖拉克洞穴中的霜鬃巨魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175158,'zhCN','击败驻扎在安祖拉克洞穴中的霜鬃巨魔。' FROM `quest_template` WHERE `ID` = 175158 AND `LogDescription` IN ('击败盘踞在安祖拉克洞窟中的霜鬃巨魔。','击败驻扎在安祖拉克洞穴中的霜鬃巨魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175159,'zhCN','击败安祖拉克洞穴中领导噬骨巨魔的女巫。' FROM `quest_template` WHERE `ID` = 175159 AND `LogDescription` IN ('击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。','击败安祖拉克洞穴中领导噬骨巨魔的女巫。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175160,'zhCN','击败在安祖拉克洞穴中领导噬骨巨魔的女巫。' FROM `quest_template` WHERE `ID` = 175160 AND `LogDescription` IN ('击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。','击败在安祖拉克洞穴中领导噬骨巨魔的女巫。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175161,'zhCN','在凯雷德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。' FROM `quest_template` WHERE `ID` = 175161 AND `LogDescription` IN ('在凯莱德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。','在凯雷德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175162,'zhCN','登上智能蒸汽坦克，将其交给元天线哨站的机械师诺丁·螺丝刀。' FROM `quest_template` WHERE `ID` = 175162 AND `LogDescription` IN ('登上智能蒸汽坦克，把它送到麦坦泰纳前哨的机械师诺丁·螺丝刀那里。','登上智能蒸汽坦克，将其交给元天线哨站的机械师诺丁·螺丝刀。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175163,'zhCN','收集旧坦克模块，从冰冻湖底回收旋转侏儒零件。' FROM `quest_template` WHERE `ID` = 175163 AND `LogDescription` IN ('收集旧坦克模块，并从冰湖底取回旋转陀螺侏儒零件。','收集旧坦克模块，从冰冻湖底回收旋转侏儒零件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175164,'zhCN','驾驶智能蒸汽涡轮坦克前往安达斯特要塞。' FROM `quest_template` WHERE `ID` = 175164 AND `LogDescription` IN ('驾驶智能蒸汽涡轮坦克前往安德拉斯特要塞','驾驶智能蒸汽涡轮坦克前往安达斯特要塞。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175165,'zhCN','激活钓鱼装置，收集卡扎德默湖的鱼。' FROM `quest_template` WHERE `ID` = 175165 AND `LogDescription` IN ('启动钓鱼装置，收集卡扎德米尔湖的鱼。','激活钓鱼装置，收集卡扎德默湖的鱼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175166,'zhCN','参加雪幕墓地英雄霍尔多尔·石拳的葬礼，与他的遗孀交谈。' FROM `quest_template` WHERE `ID` = 175166 AND `LogDescription` IN ('前往雪幕墓地参加勇士霍尔多尔·石拳的葬礼，并与他的遗孀交谈。','参加雪幕墓地英雄霍尔多尔·石拳的葬礼，与他的遗孀交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175167,'zhCN','与主教贝恩和族长卡泽米尔交谈，了解他们的信仰和教义。' FROM `quest_template` WHERE `ID` = 175167 AND `LogDescription` IN ('与贝奥恩主教和卡泽米尔族长交谈，了解他们的信仰与教义。','与主教贝恩和族长卡泽米尔交谈，了解他们的信仰和教义。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175168,'zhCN','告知贝恩主教你愿意协助仪式。' FROM `quest_template` WHERE `ID` = 175168 AND `LogDescription` IN ('告知贝奥恩主教你愿意协助这场仪式。','告知贝恩主教你愿意协助仪式。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175169,'zhCN','告知卡泽米尔族长你愿意协助仪式。' FROM `quest_template` WHERE `ID` = 175169 AND `LogDescription` IN ('告知卡泽米尔族长你愿意协助这场仪式。','告知卡泽米尔族长你愿意协助仪式。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175170,'zhCN','帮忙整理雪幕墓地。' FROM `quest_template` WHERE `ID` = 175170 AND `LogDescription` IN ('帮忙清理雪幕墓地。','帮忙整理雪幕墓地。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175171,'zhCN','帮忙整理雪幕墓地' FROM `quest_template` WHERE `ID` = 175171 AND `LogDescription` IN ('帮忙清理雪幕墓地','帮忙整理雪幕墓地')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175172,'zhCN','调查墓地边缘以找到威胁的来源。然后，消除它。' FROM `quest_template` WHERE `ID` = 175172 AND `LogDescription` IN ('前往墓地外围调查，找出威胁的源头，然后将其消除。','调查墓地边缘以找到威胁的来源。然后，消除它。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175173,'zhCN','调查墓地边缘以找到威胁的来源。然后，消除它。' FROM `quest_template` WHERE `ID` = 175173 AND `LogDescription` IN ('前往墓地外围调查，找出威胁的源头，然后将其消除。','调查墓地边缘以找到威胁的来源。然后，消除它。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175174,'zhCN','沿着通往赫尔根峰的小路走，向火焰守护者恩里尔报到。' FROM `quest_template` WHERE `ID` = 175174 AND `LogDescription` IN ('沿着通往赫尔根峰的山路前行，向守焰者恩里尔报到。','沿着通往赫尔根峰的小路走，向火焰守护者恩里尔报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175175,'zhCN','沿着通往赫尔根峰的小路走，向火焰守护者恩里尔报到。' FROM `quest_template` WHERE `ID` = 175175 AND `LogDescription` IN ('沿着通往赫尔根峰的山路前行，向守焰者恩里尔报到。','沿着通往赫尔根峰的小路走，向火焰守护者恩里尔报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175176,'zhCN','击败在赫尔根峰徘徊的冰霜元素。' FROM `quest_template` WHERE `ID` = 175176 AND `LogDescription` IN ('击败在赫尔根峰游荡的寒霜元素。','击败在赫尔根峰徘徊的冰霜元素。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175177,'zhCN','从恩里尔的营地收集木桩，扔进团结火盆中以助长火焰。' FROM `quest_template` WHERE `ID` = 175177 AND `LogDescription` IN ('从恩里尔的营地收集木桩，投入团结火盆中为火焰添柴。','从恩里尔的营地收集木桩，扔进团结火盆中以助长火焰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175178,'zhCN','等待团结之灵点燃蜡烛，将其带回墓地。' FROM `quest_template` WHERE `ID` = 175178 AND `LogDescription` IN ('等待团结之灵点燃蜡烛，再把它带回墓地。','等待团结之灵点燃蜡烛，将其带回墓地。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175179,'zhCN','告知贝恩主教仪式可以开始了。' FROM `quest_template` WHERE `ID` = 175179 AND `LogDescription` IN ('通知贝奥恩主教，仪式可以开始了。','告知贝恩主教仪式可以开始了。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175180,'zhCN','告知卡泽米尔族长仪式可以开始了。' FROM `quest_template` WHERE `ID` = 175180 AND `LogDescription` IN ('通知卡泽米尔族长，仪式可以开始了。','告知卡泽米尔族长仪式可以开始了。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175181,'zhCN','前往 Dun Kazad，告知德加恩主教石拳家族皈依圣光。' FROM `quest_template` WHERE `ID` = 175181 AND `LogDescription` IN ('前往丹卡扎德，向德加恩主教禀报石拳家族已皈依圣光。','前往 Dun Kazad，告知德加恩主教石拳家族皈依圣光。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175182,'zhCN','前往 Dun Kazad，告知阿尔比伦族长石拳家族皈依万神殿信条。' FROM `quest_template` WHERE `ID` = 175182 AND `LogDescription` IN ('前往丹卡扎德，向阿比伦族长禀报石拳家族已皈依万神殿信条。','前往 Dun Kazad，告知阿尔比伦族长石拳家族皈依万神殿信条。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175183,'zhCN','向阿达-贡巴德要塞的山脉卫兵队长报告，就领主的计划发出警报。' FROM `quest_template` WHERE `ID` = 175183 AND `LogDescription` IN ('向艾达·冈巴德要塞的登山队长报到，并就领主的图谋发出警报。','向阿达-贡巴德要塞的山脉卫兵队长报告，就领主的计划发出警报。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175184,'zhCN','帮助击败阿达-贡巴德要塞附近的暗燃公会斥候和游骑兵。' FROM `quest_template` WHERE `ID` = 175184 AND `LogDescription` IN ('协助击败艾达·冈巴德要塞附近的影燃公会斥候与游骑兵。','帮助击败阿达-贡巴德要塞附近的暗燃公会斥候和游骑兵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175185,'zhCN','从公会被奴役的元素生物身上收集余烬，用于烧灼阿达-贡巴德山脉卫兵的伤口。' FROM `quest_template` WHERE `ID` = 175185 AND `LogDescription` IN ('从公会奴役的元素身上收集余烬，用它灼烧愈合艾达·冈巴德登山者的伤口。','从公会被奴役的元素生物身上收集余烬，用于烧灼阿达-贡巴德山脉卫兵的伤口。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175186,'zhCN','在焰嚎洞穴附近寻找公会线人恩格里姆。' FROM `quest_template` WHERE `ID` = 175186 AND `LogDescription` IN ('在焰嚎洞穴附近寻找公会的线人恩格里姆。','在焰嚎洞穴附近寻找公会线人恩格里姆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175187,'zhCN','消灭焰嚎洞穴中的暗燃部族雪人。' FROM `quest_template` WHERE `ID` = 175187 AND `LogDescription` IN ('消灭焰嚎洞穴内影燃部落的雪人。','消灭焰嚎洞穴中的暗燃部族雪人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175188,'zhCN','在焰嚎洞穴深处击败术士凯瑟里克，获取他的誓约之戒。' FROM `quest_template` WHERE `ID` = 175188 AND `LogDescription` IN ('在焰嚎洞穴深处击败术士凯瑟里克，取得他的誓约之戒。','在焰嚎洞穴深处击败术士凯瑟里克，获取他的誓约之戒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175189,'zhCN','从焰嚎洞穴中回收黑暗巫术神器。' FROM `quest_template` WHERE `ID` = 175189 AND `LogDescription` IN ('从焰嚎洞穴内取回黑暗魔法器物。','从焰嚎洞穴中回收黑暗巫术神器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175190,'zhCN','探索索尔格里姆的伤口，收集暗燃公会同丹卡赞领主之间的阴谋证据。' FROM `quest_template` WHERE `ID` = 175190 AND `LogDescription` IN ('探索陶尔格里姆之殇，收集影燃公会与丹卡扎德领主勾结的证据。','探索索尔格里姆的伤口，收集暗燃公会同丹卡赞领主之间的阴谋证据。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175191,'zhCN','前往黑暗深渊要塞听取公会的新命令。' FROM `quest_template` WHERE `ID` = 175191 AND `LogDescription` IN ('前往黑渊堡垒，听取公会的新命令。','前往黑暗深渊要塞听取公会的新命令。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175192,'zhCN','挑战公会新兵并击败他们。' FROM `quest_template` WHERE `ID` = 175192 AND `LogDescription` IN ('向公会的招募兵发起挑战并击败他们。','挑战公会新兵并击败他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175193,'zhCN','教训索尔格里姆的伤口的黑石奴隶。' FROM `quest_template` WHERE `ID` = 175193 AND `LogDescription` IN ('惩戒陶尔格里姆之殇的黑石奴隶。','教训索尔格里姆的伤口的黑石奴隶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175194,'zhCN','在索尔格里姆的伤口击败暗燃之灵。' FROM `quest_template` WHERE `ID` = 175194 AND `LogDescription` IN ('击败陶尔格里姆之殇中的影燃之灵。','在索尔格里姆的伤口击败暗燃之灵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175195,'zhCN','离开索尔格里姆的伤口，将你发现的关于公会阴谋和索拉津·安威玛尔参与的一切告诉恩格里姆。' FROM `quest_template` WHERE `ID` = 175195 AND `LogDescription` IN ('离开陶尔格里姆之殇，将你发现的关于公会阴谋以及索拉津·安威玛尔涉入其中的一切告知恩格里姆。','离开索尔格里姆的伤口，将你发现的关于公会阴谋和索拉津·安威玛尔参与的一切告诉恩格里姆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175196,'zhCN','前往丹卡赞，直接告知领主阿扎加尔·石歌。' FROM `quest_template` WHERE `ID` = 175196 AND `LogDescription` IN ('前往丹卡扎德，直接告知阿扎加尔·石歌领主。','前往丹卡赞，直接告知领主阿扎加尔·石歌。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175198,'zhCN','通知暴风城矮人区的相关市民，贵族议会已听到他们的诉求。' FROM `quest_template` WHERE `ID` = 175198 AND `LogDescription` IN ('告知暴风城矮人区那些忧心的市民，贵族议会已经听到了他们的诉求。','通知暴风城矮人区的相关市民，贵族议会已听到他们的诉求。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175199,'zhCN','在铁枝矿洞收集阴影矿石，找一个能分析它的人。' FROM `quest_template` WHERE `ID` = 175199 AND `LogDescription` IN ('在铁枝矿洞收集暗影矿石，并找到能分析它的人。 ','在铁枝矿洞收集阴影矿石，找一个能分析它的人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175200,'zhCN','在霍尔温德修道院及其周围击杀阿尔德伦修士、圣骑士阿比盖尔和塞缪尔·克劳。' FROM `quest_template` WHERE `ID` = 175200 AND `LogDescription` IN ('在圣风修道院内外杀死奥尔德伦修士、阿比盖尔圣骑士和塞缪尔·克罗。','在霍尔温德修道院及其周围击杀阿尔德伦修士、圣骑士阿比盖尔和塞缪尔·克劳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175201,'zhCN','将铁枝矿洞发生的事情告知阿姆罗斯·达格上尉。' FROM `quest_template` WHERE `ID` = 175201 AND `LogDescription` IN ('将铁枝矿洞中发生的事告知阿姆罗斯·达戈尔队长。','将铁枝矿洞发生的事情告知阿姆罗斯·达格上尉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175202,'zhCN','前往灰堡，向德雷温爵士报告。' FROM `quest_template` WHERE `ID` = 175202 AND `LogDescription` IN ('前往格雷斯基，向德雷温爵士汇报。','前往灰堡，向德雷温爵士报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175203,'zhCN','潜入祖母疗愈药剂的酒窖，使用秘密暗门。然后找到三姐妹。' FROM `quest_template` WHERE `ID` = 175203 AND `LogDescription` IN ('潜入“祖母的良药”的地窖，使用那道暗门。然后找到三姐妹。','潜入祖母疗愈药剂的酒窖，使用秘密暗门。然后找到三姐妹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175204,'zhCN','深入霍尔温德修道院的墓穴，击败红衣主教罗伊斯。' FROM `quest_template` WHERE `ID` = 175204 AND `LogDescription` IN ('深入圣风修道院的地下墓室，击败罗伊斯枢机主教。','深入霍尔温德修道院的墓穴，击败红衣主教罗伊斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175205,'zhCN','返回灰堡，向德雷温爵士报告冠岩发生的事情。' FROM `quest_template` WHERE `ID` = 175205 AND `LogDescription` IN ('回到格雷斯基，将克雷斯特海恩发生的事报告给德雷温爵士。','返回灰堡，向德雷温爵士报告冠岩发生的事情。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175206,'zhCN','将精选奶酪送到暴风城公园的扎拉迪尔处。' FROM `quest_template` WHERE `ID` = 175206 AND `LogDescription` IN ('把什锦奶酪送到暴风城公园的扎拉迪尔手中。','将精选奶酪送到暴风城公园的扎拉迪尔处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175207,'zhCN','了解更多关于斯卡迪尔德危机的信息。' FROM `quest_template` WHERE `ID` = 175207 AND `LogDescription` IN ('了解更多关于斯卡德尔德危机的消息。','了解更多关于斯卡迪尔德危机的信息。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175208,'zhCN','前往卡拉诺斯，在山地队长基尔达尔面前报到。' FROM `quest_template` WHERE `ID` = 175208 AND `LogDescription` IN ('前往卡拉诺斯，到登山队长基尔达面前报到。','前往卡拉诺斯，在山地队长基尔达尔面前报到。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175323,'zhCN','获得一只斯卡德狐的心脏' FROM `quest_template` WHERE `ID` = 175323 AND `LogDescription` IN ('取得一颗斯卡德尔德狐狸的心脏。','获得一只斯卡德狐的心脏')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175324,'zhCN','从老雾森林中徘徊的熊身上收集五十颗熊牙。' FROM `quest_template` WHERE `ID` = 175324 AND `LogDescription` IN ('从旧雾森林游荡的熊身上收集五十颗熊牙。','从老雾森林中徘徊的熊身上收集五十颗熊牙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175325,'zhCN','在旧雾森林获得一颗附身乌鸦之眼' FROM `quest_template` WHERE `ID` = 175325 AND `LogDescription` IN ('在旧雾森林取得一只被附身的乌鸦之眼。','在旧雾森林获得一颗附身乌鸦之眼')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175326,'zhCN','杀死徘徊在悬崖脚下邓希尔附近的狼群。' FROM `quest_template` WHERE `ID` = 175326 AND `LogDescription` IN ('杀死在崖底邓希尔一带徘徊的狼。','杀死徘徊在悬崖脚下邓希尔附近的狼群。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175327,'zhCN','在邓希尔附近徘徊的狐狸的胃中找到母鸡佩图尼亚的残骸。' FROM `quest_template` WHERE `ID` = 175327 AND `LogDescription` IN ('在邓希尔一带徘徊的某只狐狸腹中，找到母鸡佩图尼亚的遗骸。','在邓希尔附近徘徊的狐狸的胃中找到母鸡佩图尼亚的残骸。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175328,'zhCN','前往灰空教堂，将克雷斯特海恩墓穴中发生的事告知康瑟牧师' FROM `quest_template` WHERE `ID` = 175328 AND `LogDescription` IN ('向格雷斯基教堂的牧师康瑟尔禀报克雷斯特海恩地穴里发生的事。','前往灰空教堂，将克雷斯特海恩墓穴中发生的事告知康瑟牧师')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175329,'zhCN','将拉维亚·维尔莫的挂坠盒带给风吟修道院的圣器管理员塔雷斯' FROM `quest_template` WHERE `ID` = 175329 AND `LogDescription` IN ('把拉维娅·维尔莫的吊坠带到圣风修道院，交给圣器保管人塔雷斯。','将拉维亚·维尔莫的挂坠盒带给风吟修道院的圣器管理员塔雷斯')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175330,'zhCN','将杜尔甘·戈拉尔的卷轴交给克雷斯特海恩的法警' FROM `quest_template` WHERE `ID` = 175330 AND `LogDescription` IN ('把杜尔盖恩·戈拉尔的卷轴交给克雷斯特海恩的村长。','将杜尔甘·戈拉尔的卷轴交给克雷斯特海恩的法警')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175331,'zhCN','将雪歌花交给克雷斯特海恩的艾斯琳' FROM `quest_template` WHERE `ID` = 175331 AND `LogDescription` IN ('把雪歌花送到克雷斯特海恩的艾什琳手中。','将雪歌花交给克雷斯特海恩的艾斯琳')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175332,'zhCN','从雪歌谷的霜鬃伏击者身上收集十件附魔小饰品' FROM `quest_template` WHERE `ID` = 175332 AND `LogDescription` IN ('从雪歌谷的霜鬃伏击者身上收集十件附魔饰品。','从雪歌谷的霜鬃伏击者身上收集十件附魔小饰品')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175333,'zhCN','将霜鬃偶像交给灰天中的埃德伦·努布拉。' FROM `quest_template` WHERE `ID` = 175333 AND `LogDescription` IN ('把霜鬃神像带到格雷斯基，交给埃德伦·努布拉。','将霜鬃偶像交给灰天中的埃德伦·努布拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175335,'zhCN','从斯卡迪尔德古冢收集鹿肉。' FROM `quest_template` WHERE `ID` = 175335 AND `LogDescription` IN ('从斯卡德尔德墓冢一带收集鹿肉。','从斯卡迪尔德古冢收集鹿肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175336,'zhCN','从巴莱·埃斯卡达上方的洞穴中收集暗苔，并将其带给迪尔德丽。' FROM `quest_template` WHERE `ID` = 175336 AND `LogDescription` IN ('从巴列斯卡达上方的洞窟中采集暗色苔藓，带给黛尔德拉。','从巴莱·埃斯卡达上方的洞穴中收集暗苔，并将其带给迪尔德丽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175337,'zhCN','将一桶牦牛奶带给丹卡扎德的旅店老板斯通布雷德。' FROM `quest_template` WHERE `ID` = 175337 AND `LogDescription` IN ('把那一桶牦牛奶带去丹卡扎德，交给旅店老板石辫。','将一桶牦牛奶带给丹卡扎德的旅店老板斯通布雷德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175339,'zhCN','在丹·卡扎德附近收集一块完美的霜古狐毛皮。' FROM `quest_template` WHERE `ID` = 175339 AND `LogDescription` IN ('在丹卡扎德一带取得一张毫无瑕疵的艾尔德弗罗斯特狐皮。','在丹·卡扎德附近收集一块完美的霜古狐毛皮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175340,'zhCN','将杜拉克的花带到凯雷德-扎拉姆墓地的玛莎·阿戈斯墓前。' FROM `quest_template` WHERE `ID` = 175340 AND `LogDescription` IN ('把杜拉克的花送到凯莱德-扎拉姆墓园中玛莎·阿戈斯的墓前。','将杜拉克的花带到凯雷德-扎拉姆墓地的玛莎·阿戈斯墓前。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175341,'zhCN','在凯雷德-扎拉姆周边地区收集雪镜花。' FROM `quest_template` WHERE `ID` = 175341 AND `LogDescription` IN ('在凯莱德-扎拉姆一带采集雪镜花','在凯雷德-扎拉姆周边地区收集雪镜花。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175342,'zhCN','在安德拉斯特和凯雷伯尔附近收集黑色座狼毛皮。' FROM `quest_template` WHERE `ID` = 175342 AND `LogDescription` IN ('在安德拉斯特和凯雷博尔一带收集黑色座狼的毛皮。','在安德拉斯特和凯雷伯尔附近收集黑色座狼毛皮。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175343,'zhCN','将瓦埃洛尔的信带给灰天中的阿尔卡里安。' FROM `quest_template` WHERE `ID` = 175343 AND `LogDescription` IN ('把维洛尔的信交给格雷斯基的阿尔卡里安。','将瓦埃洛尔的信带给灰天中的阿尔卡里安。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175344,'zhCN','击败徘徊在阴风墓穴中的亡灵怪物。' FROM `quest_template` WHERE `ID` = 175344 AND `LogDescription` IN ('击败游荡在圣风地下墓穴中的亡灵怪物。','击败徘徊在阴风墓穴中的亡灵怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175345,'zhCN','击败在阴风修道院附近游荡的鹰。' FROM `quest_template` WHERE `ID` = 175345 AND `LogDescription` IN ('击败在圣风修道院周围盘旋的鹰','击败在阴风修道院附近游荡的鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175346,'zhCN','向卡拉诺斯的巡山人队长基尔达报告，以便他能传话给艾达·古姆巴德，并提醒铁炉堡在边境的探子保持警惕。' FROM `quest_template` WHERE `ID` = 175346 AND `LogDescription` IN ('向卡拉诺斯的登山队长基尔达报到，以便他把消息转达给艾达·冈巴德，并提醒铁炉堡在边境一带的眼线。','向卡拉诺斯的巡山人队长基尔达报告，以便他能传话给艾达·古姆巴德，并提醒铁炉堡在边境的探子保持警惕。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175347,'zhCN','在铁枝矿场收集暗影矿石，并找到能分析它的人。' FROM `quest_template` WHERE `ID` = 175347 AND `LogDescription` IN ('在铁枝矿洞收集影蚀矿石，并找到能分析它的人。','在铁枝矿场收集暗影矿石，并找到能分析它的人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175348,'zhCN','向灰天的德莱温爵士汇报，告知他敦卡扎德的情况和面临的困境。' FROM `quest_template` WHERE `ID` = 175348 AND `LogDescription` IN ('向格雷斯基的德雷温爵士报到，向他禀明丹卡扎德的处境以及他们面临的麻烦。','向灰天的德莱温爵士汇报，告知他敦卡扎德的情况和面临的困境。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175349,'zhCN','将希尔达的药膏送到邓希尔的乌莉拉·格雷维尔。' FROM `quest_template` WHERE `ID` = 175349 AND `LogDescription` IN ('把希尔达的药膏送给邓希尔的乌莉拉·格雷谷。','将希尔达的药膏送到邓希尔的乌莉拉·格雷维尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 175350,'zhCN','把泽尔达的护身符带到影井塞德温马厩的牛那里。' FROM `quest_template` WHERE `ID` = 175350 AND `LogDescription` IN ('把泽尔达的护符送给影井塞德温马厩里的那头奶牛。','把泽尔达的护身符带到影井塞德温马厩的牛那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 189190,'zhCN','前往祭坛，从你的附魔收藏中选择一个神秘附魔，应用到激活的附魔槽位。' FROM `quest_template` WHERE `ID` = 189190 AND `LogDescription` IN ('拜访一个祭坛，并将你附魔收藏中的一个神秘附魔应用到一个激活附魔槽位。','前往祭坛，从你的附魔收藏中选择一个神秘附魔，应用到激活的附魔槽位。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 199999,'zhCN','在周围区域找到你的训练师的猎鹰。' FROM `quest_template` WHERE `ID` = 199999 AND `LogDescription` IN ('在北郡山谷地区找到欧文的猎鹰。','在周围区域找到你的训练师的猎鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200000,'zhCN','杀死那个可疑的生物。' FROM `quest_template` WHERE `ID` = 200000 AND `LogDescription` IN ('杀死可疑的生物。','杀死那个可疑的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200001,'zhCN','在猎鹰上使用红色小瓶。' FROM `quest_template` WHERE `ID` = 200001 AND `LogDescription` IN ('对猎鹰使用红色药瓶。','在猎鹰上使用红色小瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200002,'zhCN','在周围区域找到你的训练师的猎鹰。' FROM `quest_template` WHERE `ID` = 200002 AND `LogDescription` IN ('在寒脊山谷找到巴鲁尔的猎鹰。','在周围区域找到你的训练师的猎鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200003,'zhCN','杀死那个可疑的生物。' FROM `quest_template` WHERE `ID` = 200003 AND `LogDescription` IN ('杀死可疑的生物。','杀死那个可疑的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200004,'zhCN','在猎鹰上使用红色小瓶。' FROM `quest_template` WHERE `ID` = 200004 AND `LogDescription` IN ('对猎鹰使用红色小瓶。','在猎鹰上使用红色小瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200005,'zhCN','在周围区域找到你的训练师的猎鹰。' FROM `quest_template` WHERE `ID` = 200005 AND `LogDescription` IN ('在暗影谷找到海德里尔的猎鹰。','在周围区域找到你的训练师的猎鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200006,'zhCN','杀死那个可疑的生物。' FROM `quest_template` WHERE `ID` = 200006 AND `LogDescription` IN ('杀死可疑的生物。','杀死那个可疑的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200007,'zhCN','在猎鹰上使用红色小瓶。' FROM `quest_template` WHERE `ID` = 200007 AND `LogDescription` IN ('对猎鹰使用红色药瓶。','在猎鹰上使用红色小瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200008,'zhCN','在周围区域找到你的训练师的猎鹰。' FROM `quest_template` WHERE `ID` = 200008 AND `LogDescription` IN ('在试炼谷找到塔敦的猎鹰。','在周围区域找到你的训练师的猎鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200009,'zhCN','杀死那个可疑的生物。' FROM `quest_template` WHERE `ID` = 200009 AND `LogDescription` IN ('杀死可疑的生物。','杀死那个可疑的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200010,'zhCN','在猎鹰上使用红色小瓶。' FROM `quest_template` WHERE `ID` = 200010 AND `LogDescription` IN ('对猎鹰使用红色药瓶。','在猎鹰上使用红色小瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200011,'zhCN','在周围区域找到你的训练师的猎鹰。' FROM `quest_template` WHERE `ID` = 200011 AND `LogDescription` IN ('在周围地区找到克拉丽丝的猎鹰。','在周围区域找到你的训练师的猎鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200012,'zhCN','杀死那个可疑的生物。' FROM `quest_template` WHERE `ID` = 200012 AND `LogDescription` IN ('杀死可疑的生物。','杀死那个可疑的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200013,'zhCN','在猎鹰上使用红色小瓶。' FROM `quest_template` WHERE `ID` = 200013 AND `LogDescription` IN ('对猎鹰使用红色药瓶。','在猎鹰上使用红色小瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200014,'zhCN','在周围区域找到你的训练师的猎鹰。' FROM `quest_template` WHERE `ID` = 200014 AND `LogDescription` IN ('在红云台地找到纳瓦特的猎鹰。','在周围区域找到你的训练师的猎鹰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200015,'zhCN','杀死那个可疑的生物。' FROM `quest_template` WHERE `ID` = 200015 AND `LogDescription` IN ('杀死可疑的生物。','杀死那个可疑的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200016,'zhCN','在猎鹰上使用红色小瓶。' FROM `quest_template` WHERE `ID` = 200016 AND `LogDescription` IN ('对猎鹰使用红色药瓶。','在猎鹰上使用红色小瓶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200017,'zhCN','从迪菲亚盗贼那里收集《鲜血之书》。' FROM `quest_template` WHERE `ID` = 200017 AND `LogDescription` IN ('从迪菲亚血巫师那里收集鲜血之书。','从迪菲亚盗贼那里收集《鲜血之书》。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200018,'zhCN','从可疑的暗夜精灵那里收集血之书。' FROM `quest_template` WHERE `ID` = 200018 AND `LogDescription` IN ('从可疑的暗夜精灵那里收集鲜血之书。','从可疑的暗夜精灵那里收集血之书。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200019,'zhCN','从可疑的血精灵那里收集《血之书》。' FROM `quest_template` WHERE `ID` = 200019 AND `LogDescription` IN ('从可疑的血精灵那里收集鲜血之书。','从可疑的血精灵那里收集《血之书》。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200020,'zhCN','从神秘的巨魔那里收集《血之书》。' FROM `quest_template` WHERE `ID` = 200020 AND `LogDescription` IN ('从神秘巨魔那里收集鲜血之书。','从神秘的巨魔那里收集《血之书》。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200024,'zhCN','将神秘药剂泼洒在附近的市民身上。' FROM `quest_template` WHERE `ID` = 200024 AND `LogDescription` IN ('把神秘药剂泼洒在附近的居民身上。','将神秘药剂泼洒在附近的市民身上。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200025,'zhCN','将神秘药剂泼洒在附近的市民身上。' FROM `quest_template` WHERE `ID` = 200025 AND `LogDescription` IN ('把神秘药剂泼洒在附近的居民身上。','将神秘药剂泼洒在附近的市民身上。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200026,'zhCN','将神秘药剂泼洒在附近的市民身上。' FROM `quest_template` WHERE `ID` = 200026 AND `LogDescription` IN ('把神秘药剂泼洒在附近的居民身上。','将神秘药剂泼洒在附近的市民身上。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200028,'zhCN','击杀欺负小瓦祖的狗头人！' FROM `quest_template` WHERE `ID` = 200028 AND `LogDescription` IN ('杀死欺负小哇祖的狗头人！','击杀欺负小瓦祖的狗头人！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200030,'zhCN','击杀蝎尾猎手。' FROM `quest_template` WHERE `ID` = 200030 AND `LogDescription` IN ('杀死蝎子潜伏者。','击杀蝎尾猎手。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200031,'zhCN','前往附近的月井赞美艾露恩。' FROM `quest_template` WHERE `ID` = 200031 AND `LogDescription` IN ('前往附近的月井去赞美艾露恩。','前往附近的月井赞美艾露恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200032,'zhCN','前往沐莎的古老神龛赞美沐莎。' FROM `quest_template` WHERE `ID` = 200032 AND `LogDescription` IN ('前往穆莎的古老神龛去赞美穆莎。','前往沐莎的古老神龛赞美沐莎。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200033,'zhCN','找到倾倒的雕像并赞美艾露恩。' FROM `quest_template` WHERE `ID` = 200033 AND `LogDescription` IN ('找到倒下的雕像并赞美艾露恩。','找到倾倒的雕像并赞美艾露恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200034,'zhCN','击杀懒到无可救药的苦工。' FROM `quest_template` WHERE `ID` = 200034 AND `LogDescription` IN ('杀死那个极度懒惰的苦工。','击杀懒到无可救药的苦工。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200035,'zhCN','击杀疯狂的不死族。' FROM `quest_template` WHERE `ID` = 200035 AND `LogDescription` IN ('杀死疯狂的亡灵。','击杀疯狂的不死族。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200036,'zhCN','击杀影歌谷的萨特戏弄者。' FROM `quest_template` WHERE `ID` = 200036 AND `LogDescription` IN ('杀死暗影谷的萨特欺诈者。','击杀影歌谷的萨特戏弄者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200037,'zhCN','拜访北郡谷的詹金斯老爹。' FROM `quest_template` WHERE `ID` = 200037 AND `LogDescription` IN ('拜访北郡山谷的老詹金斯。','拜访北郡谷的詹金斯老爹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200038,'zhCN','拜访奥达希尔的萨尔多。' FROM `quest_template` WHERE `ID` = 200038 AND `LogDescription` IN ('拜访奥达希尔的萨拉多。','拜访奥达希尔的萨尔多。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200040,'zhCN','找到并互动于仪式法阵。' FROM `quest_template` WHERE `ID` = 200040 AND `LogDescription` IN ('找到并与仪式法阵互动。','找到并互动于仪式法阵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200041,'zhCN','击杀迪菲亚强盗并掠夺他们的骨头、血肉与头骨。' FROM `quest_template` WHERE `ID` = 200041 AND `LogDescription` IN ('杀死迪菲亚强盗，拾取他们的骨头、血肉和头骨。','击杀迪菲亚强盗并掠夺他们的骨头、血肉与头骨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200042,'zhCN','击杀不死怪物。' FROM `quest_template` WHERE `ID` = 200042 AND `LogDescription` IN ('杀死亡灵怪物。','击杀不死怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200043,'zhCN','找到并互动于仪式法阵。' FROM `quest_template` WHERE `ID` = 200043 AND `LogDescription` IN ('找到并与仪式法阵互动。','找到并互动于仪式法阵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200044,'zhCN','击杀穴居怪并掠夺他们的骨头、血肉与头骨。' FROM `quest_template` WHERE `ID` = 200044 AND `LogDescription` IN ('杀死穴居人并拾取他们的骨头、血肉和头骨。','击杀穴居怪并掠夺他们的骨头、血肉与头骨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200045,'zhCN','击杀不死怪物。' FROM `quest_template` WHERE `ID` = 200045 AND `LogDescription` IN ('杀死亡灵怪物。','击杀不死怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200046,'zhCN','找到并互动于仪式法阵。' FROM `quest_template` WHERE `ID` = 200046 AND `LogDescription` IN ('找到并与仪式法阵互动。','找到并互动于仪式法阵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200047,'zhCN','击杀格雷尔并掠夺他们的骨头、血肉与头骨。' FROM `quest_template` WHERE `ID` = 200047 AND `LogDescription` IN ('杀死格雷尔，拾取他们的骨头、血肉和头骨。','击杀格雷尔并掠夺他们的骨头、血肉与头骨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200048,'zhCN','击杀不死怪物。' FROM `quest_template` WHERE `ID` = 200048 AND `LogDescription` IN ('杀死亡灵怪物。','击杀不死怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200049,'zhCN','找到并互动于仪式法阵。' FROM `quest_template` WHERE `ID` = 200049 AND `LogDescription` IN ('找到并与仪式法阵互动。','找到并互动于仪式法阵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200050,'zhCN','击杀小鬼并掠夺他们的骨头、血肉与头骨。' FROM `quest_template` WHERE `ID` = 200050 AND `LogDescription` IN ('杀死邪恶小鬼，拾取他们的骨头、血肉和头骨。','击杀小鬼并掠夺他们的骨头、血肉与头骨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200051,'zhCN','击杀不死怪物。' FROM `quest_template` WHERE `ID` = 200051 AND `LogDescription` IN ('杀死亡灵怪物。','击杀不死怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200052,'zhCN','找到并互动于仪式法阵。' FROM `quest_template` WHERE `ID` = 200052 AND `LogDescription` IN ('找到并与仪式法阵互动。','找到并互动于仪式法阵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200053,'zhCN','击杀食尸鬼并掠夺他们的骨头、血肉与头骨。' FROM `quest_template` WHERE `ID` = 200053 AND `LogDescription` IN ('杀死食尸鬼，拾取他们的骨头、血肉和头骨。','击杀食尸鬼并掠夺他们的骨头、血肉与头骨。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200054,'zhCN','击杀不死怪物。' FROM `quest_template` WHERE `ID` = 200054 AND `LogDescription` IN ('杀死亡灵怪物。','击杀不死怪物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200055,'zhCN','揭穿女巫并杀死她。' FROM `quest_template` WHERE `ID` = 200055 AND `LogDescription` IN ('揭露女巫并杀死她。','揭穿女巫并杀死她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200056,'zhCN','揭穿女巫并杀死她。' FROM `quest_template` WHERE `ID` = 200056 AND `LogDescription` IN ('揭露女巫并杀死她。','揭穿女巫并杀死她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200057,'zhCN','揭穿女巫并杀死她。' FROM `quest_template` WHERE `ID` = 200057 AND `LogDescription` IN ('揭露女巫并杀死她。','揭穿女巫并杀死她。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200058,'zhCN','寻找丢失的坠饰。' FROM `quest_template` WHERE `ID` = 200058 AND `LogDescription` IN ('找到遗失的吊坠。','寻找丢失的坠饰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200060,'zhCN','寻找丢失的坠饰。' FROM `quest_template` WHERE `ID` = 200060 AND `LogDescription` IN ('找到遗失的项链。','寻找丢失的坠饰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200061,'zhCN','寻找丢失的坠饰。' FROM `quest_template` WHERE `ID` = 200061 AND `LogDescription` IN ('找到遗失的吊坠。','寻找丢失的坠饰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200062,'zhCN','寻找丢失的坠饰。' FROM `quest_template` WHERE `ID` = 200062 AND `LogDescription` IN ('找到遗失的吊坠。','寻找丢失的坠饰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200064,'zhCN','寻找丢失的坠饰。' FROM `quest_template` WHERE `ID` = 200064 AND `LogDescription` IN ('找到遗失的吊坠。','寻找丢失的坠饰。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200065,'zhCN','收集 3 金属碎片' FROM `quest_template` WHERE `ID` = 200065 AND `LogDescription` IN ('收集3块废金属。','收集 3 金属碎片')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200066,'zhCN','收集 3 金属碎片' FROM `quest_template` WHERE `ID` = 200066 AND `LogDescription` IN ('收集3块废金属。','收集 3 金属碎片')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200067,'zhCN','收集 3 金属碎片' FROM `quest_template` WHERE `ID` = 200067 AND `LogDescription` IN ('收集3块废金属。','收集 3 金属碎片')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200068,'zhCN','收集 3 金属碎片' FROM `quest_template` WHERE `ID` = 200068 AND `LogDescription` IN ('收集3块废金属。','收集 3 金属碎片')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200069,'zhCN','收集 3 金属碎片' FROM `quest_template` WHERE `ID` = 200069 AND `LogDescription` IN ('收集3块废金属。','收集 3 金属碎片')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200071,'zhCN','击杀萨缪尔修士。' FROM `quest_template` WHERE `ID` = 200071 AND `LogDescription` IN ('杀死萨缪尔修士。','击杀萨缪尔修士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200072,'zhCN','击杀布罗莫斯·格朗纳。' FROM `quest_template` WHERE `ID` = 200072 AND `LogDescription` IN ('杀死布罗莫斯·格鲁姆纳。','击杀布罗莫斯·格朗纳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200073,'zhCN','击杀阿莉西娅。' FROM `quest_template` WHERE `ID` = 200073 AND `LogDescription` IN ('杀死阿莉西娅。','击杀阿莉西娅。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200074,'zhCN','击杀肯迦。' FROM `quest_template` WHERE `ID` = 200074 AND `LogDescription` IN ('杀死肯贾伊。','击杀肯迦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200075,'zhCN','击杀丹纳尔·斯特恩。' FROM `quest_template` WHERE `ID` = 200075 AND `LogDescription` IN ('杀死丹纳尔·斯特恩。','击杀丹纳尔·斯特恩。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200076,'zhCN','击杀奥纳科纳·战心。' FROM `quest_template` WHERE `ID` = 200076 AND `LogDescription` IN ('杀死奥纳科纳·战心。','击杀奥纳科纳·战心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200077,'zhCN','拜访北郡谷的瀑布。' FROM `quest_template` WHERE `ID` = 200077 AND `LogDescription` IN ('参观北郡山谷的瀑布。','拜访北郡谷的瀑布。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200079,'zhCN','拜访影歌谷乌瑟的雕像。' FROM `quest_template` WHERE `ID` = 200079 AND `LogDescription` IN ('参观暗影谷的乌瑟尔雕像。','拜访影歌谷乌瑟的雕像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200080,'zhCN','拜访试炼谷南部山中的隐秘雕像。' FROM `quest_template` WHERE `ID` = 200080 AND `LogDescription` IN ('参观试炼谷南部山脉中隐藏的雕像。','拜访试炼谷南部山中的隐秘雕像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200081,'zhCN','拜访丧钟镇西部山中的隐秘雕像。' FROM `quest_template` WHERE `ID` = 200081 AND `LogDescription` IN ('参观丧钟镇西部山脉中隐藏的雕像。','拜访丧钟镇西部山中的隐秘雕像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200082,'zhCN','拜访红云台地南部的隐秘雕像。' FROM `quest_template` WHERE `ID` = 200082 AND `LogDescription` IN ('参观红云台地南部隐藏的雕像。','拜访红云台地南部的隐秘雕像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200083,'zhCN','拜访冷脊隘口乌瑟的雕像。' FROM `quest_template` WHERE `ID` = 200083 AND `LogDescription` IN ('参观寒脊山口的乌瑟尔雕像。','拜访冷脊隘口乌瑟的雕像。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200086,'zhCN','协助诺曼·诺马蒂夫捣鼓他的机械玩意。' FROM `quest_template` WHERE `ID` = 200086 AND `LogDescription` IN ('协助诺曼·戈德希尔搞他的工匠把戏。','协助诺曼·诺马蒂夫捣鼓他的机械玩意。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200087,'zhCN','击杀狗头人劳工，直到其中一个掉落能量核心。' FROM `quest_template` WHERE `ID` = 200087 AND `LogDescription` IN ('杀死狗头人工人，直到其中一个掉落能量核心。','击杀狗头人劳工，直到其中一个掉落能量核心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200088,'zhCN','向你的训练师汇报成功。' FROM `quest_template` WHERE `ID` = 200088 AND `LogDescription` IN ('告诉你的训练师你成功了。','向你的训练师汇报成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200089,'zhCN','协助伊姆科格·普尔邦捣鼓他的机械玩意。' FROM `quest_template` WHERE `ID` = 200089 AND `LogDescription` IN ('协助宾克尔·寒矢进行他的修补恶作剧。','协助伊姆科格·普尔邦捣鼓他的机械玩意。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200090,'zhCN','击杀壮硕颚石穴居怪，直到其中一个掉落能量核心。' FROM `quest_template` WHERE `ID` = 200090 AND `LogDescription` IN ('杀死壮硕的石颚穴居人，直到其中一个掉落能量核心。','击杀壮硕颚石穴居怪，直到其中一个掉落能量核心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200091,'zhCN','向你的训练师汇报成功。' FROM `quest_template` WHERE `ID` = 200091 AND `LogDescription` IN ('告诉你的训练师你成功了。','向你的训练师汇报成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200092,'zhCN','协助金布尔斯·急火捣鼓他的机械玩意。' FROM `quest_template` WHERE `ID` = 200092 AND `LogDescription` IN ('协助金布尔斯·迅尖搞他的工匠把戏。','协助金布尔斯·急火捣鼓他的机械玩意。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200093,'zhCN','击杀格雷尔，直到其中一个掉落能量核心。' FROM `quest_template` WHERE `ID` = 200093 AND `LogDescription` IN ('杀死格雷尔，直到其中一个掉落能量核心。','击杀格雷尔，直到其中一个掉落能量核心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200094,'zhCN','向你的训练师汇报成功。' FROM `quest_template` WHERE `ID` = 200094 AND `LogDescription` IN ('告诉你的训练师你成功了。','向你的训练师汇报成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200095,'zhCN','协助机械小子帕罗德捣鼓他的机械玩意。' FROM `quest_template` WHERE `ID` = 200095 AND `LogDescription` IN ('协助技工小子帕罗德搞他的工匠把戏。','协助机械小子帕罗德捣鼓他的机械玩意。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200096,'zhCN','击杀小鬼，直到其中一个掉落能量核心。' FROM `quest_template` WHERE `ID` = 200096 AND `LogDescription` IN ('杀死邪恶小鬼，直到其中一个掉落能量核心。','击杀小鬼，直到其中一个掉落能量核心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200097,'zhCN','向你的训练师汇报成功。' FROM `quest_template` WHERE `ID` = 200097 AND `LogDescription` IN ('告诉你的训练师你成功了。','向你的训练师汇报成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200098,'zhCN','协助莱利·杰特捣鼓她的机械玩意。' FROM `quest_template` WHERE `ID` = 200098 AND `LogDescription` IN ('协助莱利·杰特搞她的工匠把戏。','协助莱利·杰特捣鼓她的机械玩意。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200099,'zhCN','击杀响骨骷髅，直到其中一个掉落能量核心。' FROM `quest_template` WHERE `ID` = 200099 AND `LogDescription` IN ('杀死响笼骷髅，直到其中一个掉落能量核心。','击杀响骨骷髅，直到其中一个掉落能量核心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200100,'zhCN','向你的训练师汇报成功。' FROM `quest_template` WHERE `ID` = 200100 AND `LogDescription` IN ('告诉你的训练师你成功了。','向你的训练师汇报成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200101,'zhCN','协助日行者雷角捣鼓他的日光把戏。' FROM `quest_template` WHERE `ID` = 200101 AND `LogDescription` IN ('协助逐日者·雷角搞他的太阳把戏。','协助日行者雷角捣鼓他的日光把戏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200102,'zhCN','击杀硬鬃野猪人，直到其中一个掉落能量核心。' FROM `quest_template` WHERE `ID` = 200102 AND `LogDescription` IN ('杀死刺背野猪人，直到其中一个掉落能量核心。','击杀硬鬃野猪人，直到其中一个掉落能量核心。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200103,'zhCN','向你的训练师汇报成功。' FROM `quest_template` WHERE `ID` = 200103 AND `LogDescription` IN ('告诉你的训练师你成功了。','向你的训练师汇报成功。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200104,'zhCN','击杀杰拉德并返回训练师处。' FROM `quest_template` WHERE `ID` = 200104 AND `LogDescription` IN ('杀死杰拉德，然后回到你的训练师那里。','击杀杰拉德并返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200105,'zhCN','击杀卡莉并返回训练师处。' FROM `quest_template` WHERE `ID` = 200105 AND `LogDescription` IN ('杀死卡莉，然后回到你的训练师身边。','击杀卡莉并返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200106,'zhCN','击杀阿兰诺并将她的头颅带回训练师处。' FROM `quest_template` WHERE `ID` = 200106 AND `LogDescription` IN ('杀死阿拉诺，并把她的头带回来给你的训练师。','击杀阿兰诺并将她的头颅带回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200107,'zhCN','击杀戈克并返回训练师处。' FROM `quest_template` WHERE `ID` = 200107 AND `LogDescription` IN ('杀死戈克，然后回到你的训练师那里。','击杀戈克并返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200108,'zhCN','击杀杰迪亚并将他的头颅带回训练师处。' FROM `quest_template` WHERE `ID` = 200108 AND `LogDescription` IN ('杀死杰迪亚，并把她的头带回来给你的训练师。','击杀杰迪亚并将他的头颅带回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200109,'zhCN','解开刻在符石上的谜题。' FROM `quest_template` WHERE `ID` = 200109 AND `LogDescription` IN ('解开刻在符文石上的谜语。','解开刻在符石上的谜题。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200110,'zhCN','解开刻在符石上的谜题。' FROM `quest_template` WHERE `ID` = 200110 AND `LogDescription` IN ('解开刻在符文石上的谜语。','解开刻在符石上的谜题。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200111,'zhCN','解开刻在符石上的谜题。' FROM `quest_template` WHERE `ID` = 200111 AND `LogDescription` IN ('解开刻在符文石上的谜语。','解开刻在符石上的谜题。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200112,'zhCN','解开刻在符石上的谜题。' FROM `quest_template` WHERE `ID` = 200112 AND `LogDescription` IN ('解开刻在符文石上的谜语。','解开刻在符石上的谜题。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200113,'zhCN','解开刻在符石上的谜题。' FROM `quest_template` WHERE `ID` = 200113 AND `LogDescription` IN ('解开刻在符文石上的谜语。','解开刻在符石上的谜题。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200114,'zhCN','在狗头人矿洞找到“小瓦祖”。' FROM `quest_template` WHERE `ID` = 200114 AND `LogDescription` IN ('在狗头人矿洞中找到“小哇祖”。','在狗头人矿洞找到“小瓦祖”。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200115,'zhCN','击杀迪菲亚，直到为小瓦祖找到一件合适的武器。' FROM `quest_template` WHERE `ID` = 200115 AND `LogDescription` IN ('杀死迪菲亚，直到你找到一把适合小哇祖的武器。','击杀迪菲亚，直到为小瓦祖找到一件合适的武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200116,'zhCN','带着成功的消息返回训练师处。' FROM `quest_template` WHERE `ID` = 200116 AND `LogDescription` IN ('带着成功的消息回到你的训练师那里。','带着成功的消息返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200117,'zhCN','在铁砧镇找到埃弗里·齿轮火花。' FROM `quest_template` WHERE `ID` = 200117 AND `LogDescription` IN ('在安威玛尔找到埃弗里·齿轮火花。','在铁砧镇找到埃弗里·齿轮火花。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200118,'zhCN','击杀颚石穴居怪，直到为埃弗里·齿轮火花找到合适的武器。' FROM `quest_template` WHERE `ID` = 200118 AND `LogDescription` IN ('杀死石颚穴居人，直到你找到一把适合埃弗里·齿轮火花的武器。','击杀颚石穴居怪，直到为埃弗里·齿轮火花找到合适的武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200119,'zhCN','带着成功的消息返回训练师处。' FROM `quest_template` WHERE `ID` = 200119 AND `LogDescription` IN ('带着成功的消息回到你的训练师身边。','带着成功的消息返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200120,'zhCN','击败斯科奇并取得他的心脏。' FROM `quest_template` WHERE `ID` = 200120 AND `LogDescription` IN ('击败斯考奇并获取他的心脏。','击败斯科奇并取得他的心脏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200131,'zhCN','在影歌谷找到吉尔沙兰·风行者。' FROM `quest_template` WHERE `ID` = 200131 AND `LogDescription` IN ('在暗影谷找到吉尔沙兰·风行者。','在影歌谷找到吉尔沙兰·风行者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200132,'zhCN','击杀格雷尔，直到为吉尔沙兰·风行者找到合适的武器。' FROM `quest_template` WHERE `ID` = 200132 AND `LogDescription` IN ('杀死格雷尔，直到你找到一把适合吉尔沙兰·风行者的武器。','击杀格雷尔，直到为吉尔沙兰·风行者找到合适的武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200133,'zhCN','带着成功的消息返回训练师处。' FROM `quest_template` WHERE `ID` = 200133 AND `LogDescription` IN ('带着成功的消息回到你的训练师那里。','带着成功的消息返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200134,'zhCN','在试炼谷找到工头扎兹里尔。' FROM `quest_template` WHERE `ID` = 200134 AND `LogDescription` IN ('在试炼谷找到工头塔兹里尔。','在试炼谷找到工头扎兹里尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200135,'zhCN','击杀小鬼，直到为工头扎兹里尔找到武器。' FROM `quest_template` WHERE `ID` = 200135 AND `LogDescription` IN ('杀死邪恶小鬼，直到你找到一把适合工头塔兹里尔的武器。','击杀小鬼，直到为工头扎兹里尔找到武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200136,'zhCN','带着成功的消息返回训练师处。' FROM `quest_template` WHERE `ID` = 200136 AND `LogDescription` IN ('带着成功的消息回到你的训练师那里。','带着成功的消息返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200137,'zhCN','在纳拉其营地找到先知鸦羽。' FROM `quest_template` WHERE `ID` = 200137 AND `LogDescription` IN ('在纳拉其营地找到先知·渡鸦羽。','在纳拉其营地找到先知鸦羽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200138,'zhCN','击杀硬鬃野猪人，直到获得他们的一件武器。' FROM `quest_template` WHERE `ID` = 200138 AND `LogDescription` IN ('杀死刺背野猪人，直到你获得他们的一把武器。','击杀硬鬃野猪人，直到获得他们的一件武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200139,'zhCN','带着成功的消息返回训练师处。' FROM `quest_template` WHERE `ID` = 200139 AND `LogDescription` IN ('带着成功的消息回到你的训练师那里。','带着成功的消息返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200140,'zhCN','在丧钟镇找到卡德摩斯·余烬。' FROM `quest_template` WHERE `ID` = 200140 AND `LogDescription` IN ('在丧钟镇找到卡德摩斯·余烬烈焰。','在丧钟镇找到卡德摩斯·余烬。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200141,'zhCN','击杀猩红皈依者，直到为卡德摩斯·余烬找到合适的武器。' FROM `quest_template` WHERE `ID` = 200141 AND `LogDescription` IN ('杀死血色皈依者，直到你找到一把适合卡德摩斯·余烬烈焰的武器。','击杀猩红皈依者，直到为卡德摩斯·余烬找到合适的武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200142,'zhCN','带着成功的消息返回训练师处。' FROM `quest_template` WHERE `ID` = 200142 AND `LogDescription` IN ('带着成功的消息回到你的训练师那里。','带着成功的消息返回训练师处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200143,'zhCN','击败斯科奇并取得他的心脏。' FROM `quest_template` WHERE `ID` = 200143 AND `LogDescription` IN ('击败灼烧并获取他的心脏。','击败斯科奇并取得他的心脏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200144,'zhCN','击败斯科奇并取得他的心脏。' FROM `quest_template` WHERE `ID` = 200144 AND `LogDescription` IN ('击败斯考奇并获取他的心脏。','击败斯科奇并取得他的心脏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200145,'zhCN','击败斯科奇并取得他的心脏。' FROM `quest_template` WHERE `ID` = 200145 AND `LogDescription` IN ('击败斯考奇并获取他的心脏。','击败斯科奇并取得他的心脏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200146,'zhCN','击败斯科奇并取得他的心脏。' FROM `quest_template` WHERE `ID` = 200146 AND `LogDescription` IN ('击败斯考奇并获取他的心脏。','击败斯科奇并取得他的心脏。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200160,'zhCN','击杀8只霜鬃巨魔幼崽。' FROM `quest_template` WHERE `ID` = 200160 AND `LogDescription` IN ('杀死8只霜鬃巨魔幼崽。','击杀8只霜鬃巨魔幼崽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200161,'zhCN','击杀8只网木蜘蛛。' FROM `quest_template` WHERE `ID` = 200161 AND `LogDescription` IN ('杀死8只蛛网蜘蛛。','击杀8只网木蜘蛛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200162,'zhCN','击杀4只邪尾魔。' FROM `quest_template` WHERE `ID` = 200162 AND `LogDescription` IN ('杀死4只邪能追猎者。','击杀4只邪尾魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200163,'zhCN','击杀8名硬鬃野猪人。' FROM `quest_template` WHERE `ID` = 200163 AND `LogDescription` IN ('杀死8只刺背野猪人。','击杀8名硬鬃野猪人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200165,'zhCN','在北郡修道院找到索里多姆的魔杖。' FROM `quest_template` WHERE `ID` = 200165 AND `LogDescription` IN ('在北郡修道院找到索里多米的魔杖。','在北郡修道院找到索里多姆的魔杖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200166,'zhCN','在铁砧镇找到哈罗多姆的魔杖。' FROM `quest_template` WHERE `ID` = 200166 AND `LogDescription` IN ('在安威玛尔找到哈罗多姆的魔杖。','在铁砧镇找到哈罗多姆的魔杖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200167,'zhCN','在奥达希尔找到卡拉埃多姆的魔杖。' FROM `quest_template` WHERE `ID` = 200167 AND `LogDescription` IN ('在奥达希尔找到卡莱多姆的魔杖。','在奥达希尔找到卡拉埃多姆的魔杖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200168,'zhCN','在丧钟镇找到夸多姆的魔杖。' FROM `quest_template` WHERE `ID` = 200168 AND `LogDescription` IN ('在丧钟镇找到夸多弥的魔杖。','在丧钟镇找到夸多姆的魔杖。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 200169,'zhCN','在奥特兰克山脉击杀霜爪。' FROM `quest_template` WHERE `ID` = 200169 AND `LogDescription` IN ('在奥特兰克山脉消灭霜爪。','在奥特兰克山脉击杀霜爪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254003,'zhCN','我看到一个巨魔在布瑞纳尔和卡拉诺斯之间的山上游荡，看起来像是在躲避其他巨魔。就在那个雪人的洞穴附近，我们都叫他老冰须。为什么?他在那里有一段时间了他的胡子里有冰块。$B$B不管怎么说，你的巨魔流放者，现在可能已经死了，老冰须在我的时间里干掉了不少好矮人。我不会亲自去找他，但如果你真的要去找那个巨魔，就留意一下，离他远一点明白了吗?我可不想因为你的死而良心不安。' FROM `quest_template` WHERE `ID` = 254003 AND `LogDescription` IN ('找到被流放的霜鬃巨魔。','我看到一个巨魔在布瑞纳尔和卡拉诺斯之间的山上游荡，看起来像是在躲避其他巨魔。就在那个雪人的洞穴附近，我们都叫他老冰须。为什么?他在那里有一段时间了他的胡子里有冰块。$B$B不管怎么说，你的巨魔流放者，现在可能已经死了，老冰须在我的时间里干掉了不少好矮人。我不会亲自去找他，但如果你真的要去找那个巨魔，就留意一下，离他远一点明白了吗?我可不想因为你的死而良心不安。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254004,'zhCN','你想谈谈老米尔辛斯见过的事?一个金属造物向我的人民发动战争，也许也向你们的人民发动战争?是的，是的，老米尔辛斯见过很多事情，但也许你的金属造物也一样。你希望它停止对你的人民造成威胁，尽管它攻击我的人民?$B$B也许你们比老米尔辛斯的人更有远见。你们摒弃前嫌，老米尔辛斯也会的。无论如何，老米尔辛斯的人已经不再是老米尔辛斯的人了，被驱逐了，是的，就像你说的流放?为什么会这样?为什么你的金属造物不听话?和老米尔辛斯不听话的原因一样，或许恰恰相反。$B$B如果你想知道答案，就得做老米尔辛斯做不到的事。老米尔辛斯躲在这里，是因为雪人不让我们的人靠近。雪人比我们的人更容易躲，明白吗?老米尔辛斯可以躲藏，躲避，游荡，但是俊康兄弟在赶走老米尔辛斯的时候拿走了她的图腾，明白吗?如果她不是老米尔辛斯的家人，就不是他的家人。俊康哥哥是个懦夫，他躲在很深很深的山洞里。把图腾拿回来，我们就能谈谈金属人，谈谈历史，谈谈很多事情，好吗?' FROM `quest_template` WHERE `ID` = 254004 AND `LogDescription` IN ('从霜鬃要塞的俊孔那里取回流放者米尔辛斯的图腾。','你想谈谈老米尔辛斯见过的事?一个金属造物向我的人民发动战争，也许也向你们的人民发动战争?是的，是的，老米尔辛斯见过很多事情，但也许你的金属造物也一样。你希望它停止对你的人民造成威胁，尽管它攻击我的人民?$B$B也许你们比老米尔辛斯的人更有远见。你们摒弃前嫌，老米尔辛斯也会的。无论如何，老米尔辛斯的人已经不再是老米尔辛斯的人了，被驱逐了，是的，就像你说的流放?为什么会这样?为什么你的金属造物不听话?和老米尔辛斯不听话的原因一样，或许恰恰相反。$B$B如果你想知道答案，就得做老米尔辛斯做不到的事。老米尔辛斯躲在这里，是因为雪人不让我们的人靠近。雪人比我们的人更容易躲，明白吗?老米尔辛斯可以躲藏，躲避，游荡，但是俊康兄弟在赶走老米尔辛斯的时候拿走了她的图腾，明白吗?如果她不是老米尔辛斯的家人，就不是他的家人。俊康哥哥是个懦夫，他躲在很深很深的山洞里。把图腾拿回来，我们就能谈谈金属人，谈谈历史，谈谈很多事情，好吗?')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254006,'zhCN','我的意思是……听着，我可以解释……不是听起来那样的，我的意思是它是，但是……哦，这么糟糕。艾弗里，你真是个白痴，你应该直接告诉那个乐于助人的冒险家！我……！我……这一点用都没有，对吧?$B$B我……听着，我们的技术只能做到这么多。像我们这样的人，我们比任意机器人都聪明。但问题是，是什么让我们变成这样的?是什么改变了我们?虽然没有人知道所有的答案，但鬼魂，裹尸布之类的东西，仍然保留着他们的思想，所以那不是躯体。那么，如果区别在于灵魂本身呢?那么问题来了你怎么把它塞进机器人里?$B$B有些人设法收集到了那些灵魂留下的东西，他们称之为外质。于是我想，反正人们已经收集到了外质，如果我把它放在机器人的处理器核心中，利用外质与我们一直在创造的基本智能系统相结合，创造出更多的东西，那会怎么样呢?像我们一样的东西$B$B所以我……和妮莉莎……$B$B听着，我们可以稍后再谈，重要的是找到妮莉莎。如果这个巨魔流放者有什么计划……那我们就别无选择了，不是吗?我身上没有外质体，但南边的穴居人偷了一罐。他们肯定不知道怎么处理这些东西，所以我们只能希望他们没有弄坏它。' FROM `quest_template` WHERE `ID` = 254006 AND `LogDescription` IN ('在石裂谷取得一罐灵质。','我的意思是……听着，我可以解释……不是听起来那样的，我的意思是它是，但是……哦，这么糟糕。艾弗里，你真是个白痴，你应该直接告诉那个乐于助人的冒险家！我……！我……这一点用都没有，对吧?$B$B我……听着，我们的技术只能做到这么多。像我们这样的人，我们比任意机器人都聪明。但问题是，是什么让我们变成这样的?是什么改变了我们?虽然没有人知道所有的答案，但鬼魂，裹尸布之类的东西，仍然保留着他们的思想，所以那不是躯体。那么，如果区别在于灵魂本身呢?那么问题来了你怎么把它塞进机器人里?$B$B有些人设法收集到了那些灵魂留下的东西，他们称之为外质。于是我想，反正人们已经收集到了外质，如果我把它放在机器人的处理器核心中，利用外质与我们一直在创造的基本智能系统相结合，创造出更多的东西，那会怎么样呢?像我们一样的东西$B$B所以我……和妮莉莎……$B$B听着，我们可以稍后再谈，重要的是找到妮莉莎。如果这个巨魔流放者有什么计划……那我们就别无选择了，不是吗?我身上没有外质体，但南边的穴居人偷了一罐。他们肯定不知道怎么处理这些东西，所以我们只能希望他们没有弄坏它。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254007,'zhCN','老米尔辛斯已经完工，发现的金属是灵魂。金属就在你们称之为铁带的地方附近。老米尔辛斯只知道在哪里，不知道为什么，但哪里是你需要的，是吗?看来老米尔辛斯的任务完成了。$B$B老米尔辛斯现在也许会四处流浪。对她来说，这个世界并不是她的家。太多古老的恩怨，太多的轮回，但洛阿已经向老米尔辛斯展示了很多东西，所以她会在这个不是家的世界里流浪。$B$B老米尔辛斯已经很久没有把一个人称作朋友了。也许她太急于把这个词用在一个很少交谈的人身上了。不过，老米尔辛斯还是希望能在流浪中再次见到你，朋友。' FROM `quest_template` WHERE `ID` = 254007 AND `LogDescription` IN ('在铁带挖掘场附近击败奈尔莉莎并收集她的部件。','老米尔辛斯已经完工，发现的金属是灵魂。金属就在你们称之为铁带的地方附近。老米尔辛斯只知道在哪里，不知道为什么，但哪里是你需要的，是吗?看来老米尔辛斯的任务完成了。$B$B老米尔辛斯现在也许会四处流浪。对她来说，这个世界并不是她的家。太多古老的恩怨，太多的轮回，但洛阿已经向老米尔辛斯展示了很多东西，所以她会在这个不是家的世界里流浪。$B$B老米尔辛斯已经很久没有把一个人称作朋友了。也许她太急于把这个词用在一个很少交谈的人身上了。不过，老米尔辛斯还是希望能在流浪中再次见到你，朋友。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254008,'zhCN','嗯你把宁神花和……不，不对。$B$B新来的，对吧?也许你能帮上忙，就当是你的考验吧。战斗从来不是我的强项，几年前我接受过这些考验，一只蝎子差点要了我的命，我用当地的仙人掌和一种稀有的花做了药膏才活了下来。$B$B并没有什么用。你觉得我会为失败而归的我欢呼吗?我是个失败的懦夫，是个打不完仗的胆小鬼。$B$B但无论如何，我还是回到了这里，不是因为我打算重蹈覆辙，而是因为我找到了自己的人生道路，我在努力寻找一种治愈困扰我们已久的疾病的方法。所以，如果你在试验中比我做得更好，我想再找一朵我找到的花。这次不是治疗药膏，而是别的东西在我的磨难中，我在北西面找到了它，它长在一棵树下。' FROM `quest_template` WHERE `ID` = 254008 AND `LogDescription` IN ('找到那朵奇异的花朵。','嗯你把宁神花和……不，不对。$B$B新来的，对吧?也许你能帮上忙，就当是你的考验吧。战斗从来不是我的强项，几年前我接受过这些考验，一只蝎子差点要了我的命，我用当地的仙人掌和一种稀有的花做了药膏才活了下来。$B$B并没有什么用。你觉得我会为失败而归的我欢呼吗?我是个失败的懦夫，是个打不完仗的胆小鬼。$B$B但无论如何，我还是回到了这里，不是因为我打算重蹈覆辙，而是因为我找到了自己的人生道路，我在努力寻找一种治愈困扰我们已久的疾病的方法。所以，如果你在试验中比我做得更好，我想再找一朵我找到的花。这次不是治疗药膏，而是别的东西在我的磨难中，我在北西面找到了它，它长在一棵树下。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254009,'zhCN','我很感谢你事实上，这朵花是我唯一的线索。我收集了很多仙人掌。周围的仙人掌够多了，我不需要在大路上冒险，但我观察到的属性一定在比大多数人发现的都要多，但我的资源有限，我们甚至不知道这朵花的原产地。$B$B我需要了解的是恶魔之血的特性。我已经采集了很多自己的血液作为样本，但我需要从源头上采集血液。山谷北端的山洞里有恶魔，对吧?给我找一个恶魔的血，要你能找到的最强的血。$B$B它无法与兽人很久以前喝的东西相比，但也许这只是一个开始。' FROM `quest_template` WHERE `ID` = 254009 AND `LogDescription` IN ('从一个强大的恶魔身上收集恶魔之血。','我很感谢你事实上，这朵花是我唯一的线索。我收集了很多仙人掌。周围的仙人掌够多了，我不需要在大路上冒险，但我观察到的属性一定在比大多数人发现的都要多，但我的资源有限，我们甚至不知道这朵花的原产地。$B$B我需要了解的是恶魔之血的特性。我已经采集了很多自己的血液作为样本，但我需要从源头上采集血液。山谷北端的山洞里有恶魔，对吧?给我找一个恶魔的血，要你能找到的最强的血。$B$B它无法与兽人很久以前喝的东西相比，但也许这只是一个开始。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254010,'zhCN','这还不够……这是一个开始，是的。但这项任务还需要更多。首先，我需要了解这种花的特性。我还没在部落里找到知道这种花的人，它们似乎不常生长。但有另一群人可能知道这种自然之物。$B$B半人马已经在杜隆塔尔生活了很多年，我们不能随便问他们知道些什么。不过，他们还是有可能对这种花有所记录。看看你能从他们的营地了解到什么。你们完成后我就去奥格瑞玛。$B$B注意安全。你已经是一个比我更强壮，更勇敢的战士，但强壮和勇敢往往伴随着愚蠢，尽管许多兽人不愿承认这一点。' FROM `quest_template` WHERE `ID` = 254010 AND `LogDescription` IN ('在半人马营地搜寻这朵花特性的线索。','这还不够……这是一个开始，是的。但这项任务还需要更多。首先，我需要了解这种花的特性。我还没在部落里找到知道这种花的人，它们似乎不常生长。但有另一群人可能知道这种自然之物。$B$B半人马已经在杜隆塔尔生活了很多年，我们不能随便问他们知道些什么。不过，他们还是有可能对这种花有所记录。看看你能从他们的营地了解到什么。你们完成后我就去奥格瑞玛。$B$B注意安全。你已经是一个比我更强壮，更勇敢的战士，但强壮和勇敢往往伴随着愚蠢，尽管许多兽人不愿承认这一点。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254012,'zhCN','姐妹们计划叛乱，是的，是的，是的，耳朵听着，听着卑鄙的叛徒之言！想要权力，想要自由，想要成为女王，是的，是的，是的！为了这个头衔被公平地消灭，姐妹们只是嫉妒，是的，是的，是的，她们是嫉妒的叛徒！$B$B让姐妹们看看谁才是真正的女王，是的，是的，是的，不是全部，很多，足够了！停止叛乱，告诉你阿维安娜玫瑰的故事！' FROM `quest_template` WHERE `ID` = 254012 AND `LogDescription` IN ('为女王埃瑞希娜杀死鹰身女妖。','姐妹们计划叛乱，是的，是的，是的，耳朵听着，听着卑鄙的叛徒之言！想要权力，想要自由，想要成为女王，是的，是的，是的！为了这个头衔被公平地消灭，姐妹们只是嫉妒，是的，是的，是的，她们是嫉妒的叛徒！$B$B让姐妹们看看谁才是真正的女王，是的，是的，是的，不是全部，很多，足够了！停止叛乱，告诉你阿维安娜玫瑰的故事！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254014,'zhCN','好吧，我不知道起源的真实性如何，但故事总得有个出处，如果它有强大的去除诅咒的特性，那就说得通了。但如果用炼金术来代替，我也许能把它延伸，做出几种治疗方法，虽然数量不多。这朵花只有一粒种子，但如果我能想办法让它长出更多的种子……$B$B啊，我太自以为是了。我们需要确定这个方法是否有效。你已经跟我走了这么远，如果你能拿到鹰身人提到的水晶，完成后带着它来荒原见我，我相信我可以用恶魔之血作为一种方法，让它附着在我们自己的恶魔之血上，让它失效。' FROM `quest_template` WHERE `ID` = 254014 AND `LogDescription` IN ('在贫瘠之地找到欧鲁盖水晶。','好吧，我不知道起源的真实性如何，但故事总得有个出处，如果它有强大的去除诅咒的特性，那就说得通了。但如果用炼金术来代替，我也许能把它延伸，做出几种治疗方法，虽然数量不多。这朵花只有一粒种子，但如果我能想办法让它长出更多的种子……$B$B啊，我太自以为是了。我们需要确定这个方法是否有效。你已经跟我走了这么远，如果你能拿到鹰身人提到的水晶，完成后带着它来荒原见我，我相信我可以用恶魔之血作为一种方法，让它附着在我们自己的恶魔之血上，让它失效。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254051,'zhCN','辛特·维夫要你从北边岛上的豺狼人"偷猎者"那里取回鳄鱼蛋。' FROM `quest_template` WHERE `ID` = 254051 AND `LogDescription` IN ('辛特·怀夫想让你从北边岛上的穴居人“偷猎者”手中取回鳄鱼蛋。','辛特·维夫要你从北边岛上的豺狼人"偷猎者"那里取回鳄鱼蛋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254053,'zhCN','在阿拉斯托尔神父的墓地擦亮6块墓碑，并在巴尔尼农场擦拭无敌的坟墓。' FROM `quest_template` WHERE `ID` = 254053 AND `LogDescription` IN ('在阿拉斯托神父的墓地为6块墓碑打磨抛光，并打理巴尼尔农场的“无敌”之墓。','在阿拉斯托尔神父的墓地擦亮6块墓碑，并在巴尔尼农场擦拭无敌的坟墓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254054,'zhCN','让巴尔尼尔家族的灵魂——约鲁姆·巴尔尼尔、瓦拉·巴尔尼尔和贾里姆·巴尔尼尔安息。' FROM `quest_template` WHERE `ID` = 254054 AND `LogDescription` IN ('让巴尼尔家族的约鲁姆·巴尼尔、瓦拉·巴尼尔和贾里姆·巴尼尔的灵魂安息。','让巴尔尼尔家族的灵魂——约鲁姆·巴尔尼尔、瓦拉·巴尔尼尔和贾里姆·巴尔尼尔安息。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254055,'zhCN','找到一个零食，喂给埃德温的猎犬。' FROM `quest_template` WHERE `ID` = 254055 AND `LogDescription` IN ('找到一份零食，交给埃德温的猎犬。','找到一个零食，喂给埃德温的猎犬。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254056,'zhCN','在毒蛛谷杀死桑德斯中尉，把他的头带给药剂师拉尔德伦。' FROM `quest_template` WHERE `ID` = 254056 AND `LogDescription` IN ('在毒网谷杀死桑德斯中尉，并把他的头带给药剂师拉尔登。','在毒蛛谷杀死桑德斯中尉，把他的头带给药剂师拉尔德伦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254057,'zhCN','使用拉尔德伦的变形药水潜入血色修道院的院子，感染他们的物资。' FROM `quest_template` WHERE `ID` = 254057 AND `LogDescription` IN ('使用拉尔登的变形药剂潜入血色修道院的庭院，并感染他们的补给品。','使用拉尔德伦的变形药水潜入血色修道院的院子，感染他们的物资。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254059,'zhCN','击败第一个挑战者："低牙"' FROM `quest_template` WHERE `ID` = 254059 AND `LogDescription` IN ('击败第一个挑战者：“低牙”','击败第一个挑战者："低牙"')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254060,'zhCN','击败第二个挑战者："死啸"' FROM `quest_template` WHERE `ID` = 254060 AND `LogDescription` IN ('击败第二个挑战者：“死亡尖啸”','击败第二个挑战者："死啸"')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254061,'zhCN','击败第三个挑战者："粉碎者"' FROM `quest_template` WHERE `ID` = 254061 AND `LogDescription` IN ('击败第三个挑战者：“粉碎者”','击败第三个挑战者："粉碎者"')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254062,'zhCN','击败第四个挑战者："影血"' FROM `quest_template` WHERE `ID` = 254062 AND `LogDescription` IN ('击败第四个挑战者：“影血”','击败第四个挑战者："影血"')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254064,'zhCN','在3个僵尸、3个骷髅、3个女妖和受折磨的马莱克身上测试罗德的药剂。' FROM `quest_template` WHERE `ID` = 254064 AND `LogDescription` IN ('在3个僵尸、3个骷髅、3个女妖和受折磨的马莱克身上测试罗德·毒击的药剂。','在3个僵尸、3个骷髅、3个女妖和受折磨的马莱克身上测试罗德的药剂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254067,'zhCN','在三岔塔和湖畔镇搜索大法师米内薇娅法杖的线索。' FROM `quest_template` WHERE `ID` = 254067 AND `LogDescription` IN ('在三角塔和湖畔镇寻找大法师米内维亚法杖的线索。','在三岔塔和湖畔镇搜索大法师米内薇娅法杖的线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254068,'zhCN','调查伊尔加拉之塔，寻找大法师米内薇娅失踪的线索。' FROM `quest_template` WHERE `ID` = 254068 AND `LogDescription` IN ('调查伊尔加拉之塔，寻找大法师米内维亚失踪的线索。','调查伊尔加拉之塔，寻找大法师米内薇娅失踪的线索。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254070,'zhCN','找回秘密圣典丢失的书页。' FROM `quest_template` WHERE `ID` = 254070 AND `LogDescription` IN ('找回《秘密法典》丢失的一页。','找回秘密圣典丢失的书页。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254071,'zhCN','获取一枚完好的黑龙蛋。' FROM `quest_template` WHERE `ID` = 254071 AND `LogDescription` IN ('获取一枚原始黑龙蛋','获取一枚完好的黑龙蛋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254079,'zhCN','调查玛塞斯特拉废墟的雷鳞活动' FROM `quest_template` WHERE `ID` = 254079 AND `LogDescription` IN ('调查玛塞斯特拉废墟中暴鳞纳迦的活动','调查玛塞斯特拉废墟的雷鳞活动')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254080,'zhCN','在玛塞斯特拉废墟击败雷鳞护卫' FROM `quest_template` WHERE `ID` = 254080 AND `LogDescription` IN ('在玛塞斯特拉废墟击败暴鳞护卫','在玛塞斯特拉废墟击败雷鳞护卫')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254084,'zhCN','护士辛加要你收集4瓶毒蝎毒液、4瓶迅猛龙血液和4个野猪獠牙。' FROM `quest_template` WHERE `ID` = 254084 AND `LogDescription` IN ('护士辛加想让你收集4瓶蝎毒、4瓶迅猛龙血和4个野猪獠牙。','护士辛加要你收集4瓶毒蝎毒液、4瓶迅猛龙血液和4个野猪獠牙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254086,'zhCN','守夜人的奥斯温·德雷克需要帮助审讯被捕获的狼人。' FROM `quest_template` WHERE `ID` = 254086 AND `LogDescription` IN ('守夜人奥斯温·德雷克需要帮助审讯被俘的狼人','守夜人的奥斯温·德雷克需要帮助审讯被捕获的狼人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254087,'zhCN','在暗鸦旅馆找到朱莉·阿德尔。' FROM `quest_template` WHERE `ID` = 254087 AND `LogDescription` IN ('在血色乌鸦旅店找到朱莉·阿德尔','在暗鸦旅馆找到朱莉·阿德尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254088,'zhCN','在阿德尔的农场找到阿维斯·阿德尔旧生活的痕迹。' FROM `quest_template` WHERE `ID` = 254088 AND `LogDescription` IN ('在阿德尔的农庄寻找阿尔维斯·阿德尔旧日生活的痕迹','在阿德尔的农场找到阿维斯·阿德尔旧生活的痕迹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254089,'zhCN','把半成品的书和一瓶甜蜜带给被捕获的狼人。' FROM `quest_template` WHERE `ID` = 254089 AND `LogDescription` IN ('把未完成的书和一瓶甜花蜜带给被俘的狼人','把半成品的书和一瓶甜蜜带给被捕获的狼人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 254091,'zhCN','与被捕获的狼人阿维斯·阿德尔交谈。' FROM `quest_template` WHERE `ID` = 254091 AND `LogDescription` IN ('与被俘的狼人阿尔维斯·阿德尔交谈','与被捕获的狼人阿维斯·阿德尔交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255021,'zhCN','击败敦霍尔德城堡的瓦莱希尔勋爵并收集信件' FROM `quest_template` WHERE `ID` = 255021 AND `LogDescription` IN ('在敦霍尔德城堡击败瓦莱希尔领主并搜集往来信件。','击败敦霍尔德城堡的瓦莱希尔勋爵并收集信件')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255028,'zhCN','调查蒸汽港以南奇怪的纳迦目击事件。' FROM `quest_template` WHERE `ID` = 255028 AND `LogDescription` IN ('调查热砂港以南出现的奇怪纳迦目击事件。','调查蒸汽港以南奇怪的纳迦目击事件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255029,'zhCN','在时光之穴附近收集1个时光之沙，带给扎拉什吉。' FROM `quest_template` WHERE `ID` = 255029 AND `LogDescription` IN ('在时光之穴附近收集1份时光之沙，并把它带给扎拉什吉。','在时光之穴附近收集1个时光之沙，带给扎拉什吉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255036,'zhCN','从附近的海巨人那里回收时髦的无线电。' FROM `quest_template` WHERE `ID` = 255036 AND `LogDescription` IN ('从附近的海巨人那里找回斯纳兹的无线电。','从附近的海巨人那里回收时髦的无线电。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255037,'zhCN','在蒸汽港交付时髦的货物。' FROM `quest_template` WHERE `ID` = 255037 AND `LogDescription` IN ('在热砂港交付斯纳兹的货物','在蒸汽港交付时髦的货物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255040,'zhCN','在藏宝海湾与血帆线人当面对质。' FROM `quest_template` WHERE `ID` = 255040 AND `LogDescription` IN ('在藏宝海湾与血帆线人对峙。','在藏宝海湾与血帆线人当面对质。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255041,'zhCN','站在藏宝海湾一边，向巴罗夫·雷维加兹报告线人。' FROM `quest_template` WHERE `ID` = 255041 AND `LogDescription` IN ('站在藏宝海湾一方，向雷维尔加兹男爵报告线人的情况。','站在藏宝海湾一边，向巴罗夫·雷维加兹报告线人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255042,'zhCN','站在血帆海盗一边，接受线人的贿赂。' FROM `quest_template` WHERE `ID` = 255042 AND `LogDescription` IN ('站在血帆海盗一方，接受线人的贿赂。','站在血帆海盗一边，接受线人的贿赂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255048,'zhCN','从蒸汽港的供应商那里取回泽贝尔的雪茄货物，然后回到泽贝尔·斯普利特那里。' FROM `quest_template` WHERE `ID` = 255048 AND `LogDescription` IN ('从泽贝尔的供应商那里取回他的雪茄货，然后返回热砂港的泽贝尔·什普利特处。','从蒸汽港的供应商那里取回泽贝尔的雪茄货物，然后回到泽贝尔·斯普利特那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255049,'zhCN','在敦霍尔德城堡附近杀死8个辛迪加盗贼、5个辛迪加暗影法师和5个辛迪加看守。' FROM `quest_template` WHERE `ID` = 255049 AND `LogDescription` IN ('在敦霍尔德城堡附近杀死8名辛迪加盗贼、5名辛迪加暗影法师和5名辛迪加守望者。','在敦霍尔德城堡附近杀死8个辛迪加盗贼、5个辛迪加暗影法师和5个辛迪加看守。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255055,'zhCN','击败风生云蛟，收集飞艇的电池。' FROM `quest_template` WHERE `ID` = 255055 AND `LogDescription` IN ('击败风暴降生云端翔龙，收集飞艇的电池。','击败风生云蛟，收集飞艇的电池。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255056,'zhCN','找到一个能量来源，恢复电池。' FROM `quest_template` WHERE `ID` = 255056 AND `LogDescription` IN ('找到能量源并恢复电池','找到一个能量来源，恢复电池。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255057,'zhCN','练习你的技能对抗民兵新兵。' FROM `quest_template` WHERE `ID` = 255057 AND `LogDescription` IN ('与民兵新兵练习你的技能。','练习你的技能对抗民兵新兵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255067,'zhCN','从乌鸦岭墓地下面收集结婚戒指。' FROM `quest_template` WHERE `ID` = 255067 AND `LogDescription` IN ('从乌鸦岭墓地的地下收集结婚戒指。','从乌鸦岭墓地下面收集结婚戒指。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255068,'zhCN','在乌尔戈食人魔山丘收集宝石。' FROM `quest_template` WHERE `ID` = 255068 AND `LogDescription` IN ('在沃古尔食人魔山收集宝石。','在乌尔戈食人魔山丘收集宝石。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255069,'zhCN','把交货送给埃莉诺·泽米耶。' FROM `quest_template` WHERE `ID` = 255069 AND `LogDescription` IN ('把货送到埃莉诺·泽米尔处。','把交货送给埃莉诺·泽米耶。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255070,'zhCN','为雷顿·阿尔瑟姆收集附魔之尘。' FROM `quest_template` WHERE `ID` = 255070 AND `LogDescription` IN ('为莱顿·阿尔瑟姆收集魔法之尘。','为雷顿·阿尔瑟姆收集附魔之尘。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255071,'zhCN','找到在城镇边缘徘徊的陌生人。' FROM `quest_template` WHERE `ID` = 255071 AND `LogDescription` IN ('在镇边找到逗留的陌生人。','找到在城镇边缘徘徊的陌生人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255073,'zhCN','在暮色森林杀死黑寡妇幼蛛。' FROM `quest_template` WHERE `ID` = 255073 AND `LogDescription` IN ('在暮色森林击杀黑寡妇幼蛛。','在暮色森林杀死黑寡妇幼蛛。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255074,'zhCN','从年幼的黑破坏者、黑破坏者猎犬和黑破坏者那里收集肉。' FROM `quest_template` WHERE `ID` = 255074 AND `LogDescription` IN ('从年幼的黑掠夺者、黑掠夺者獒犬和黑掠夺者那里收集肉','从年幼的黑破坏者、黑破坏者猎犬和黑破坏者那里收集肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255075,'zhCN','从黑木图腾师和黑木萨满处为洛希尔收集风之图腾。' FROM `quest_template` WHERE `ID` = 255075 AND `LogDescription` IN ('从黑木图腾师和黑木萨满身上为洛希尔收集风之图腾。','从黑木图腾师和黑木萨满处为洛希尔收集风之图腾。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255076,'zhCN','为塞雷维击败黑木熊怪和黑木战士。' FROM `quest_template` WHERE `ID` = 255076 AND `LogDescription` IN ('为塞瑞薇击败黑木熊怪和黑木战士。','为塞雷维击败黑木熊怪和黑木战士。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255077,'zhCN','使用阿尔维科尔的纯净碎片净化被击杀的暮光之锤教徒。' FROM `quest_template` WHERE `ID` = 255077 AND `LogDescription` IN ('使用阿尔维科的纯净碎片净化被杀的暮光之锤教徒。','使用阿尔维科尔的纯净碎片净化被击杀的暮光之锤教徒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255079,'zhCN','也许笛子不是正确的乐器。收集5张赫克尔犬豺狼皮、1张贫瘠之地长颈鹿皮和3块银子。然后把它交给乌娜制作一个鼓。' FROM `quest_template` WHERE `ID` = 255079 AND `LogDescription` IN ('也许笛子是错误的乐器。收集 5 张刺鬃鬣狗皮、1 张贫瘠之地长颈鹿皮和 3 银币。然后把它们交给乌娜制作一面鼓。','也许笛子不是正确的乐器。收集5张赫克尔犬豺狼皮、1张贫瘠之地长颈鹿皮和3块银子。然后把它交给乌娜制作一个鼓。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255080,'zhCN','牛头人小屋里有一段时间一直在举行很多舞蹈的聚会。问问鼓手布伦博夫，如果他有多余的鼓棒可以借。拿到鼓棒，和鼓一起交给塔兹里。' FROM `quest_template` WHERE `ID` = 255080 AND `LogDescription` IN ('牛头人旅店里已经开了一段时间的派对，很多人都在跳舞。问问鼓手布伦博夫是否有备用的鼓槌。获取鼓槌并连同鼓一起交给塔兹里。','牛头人小屋里有一段时间一直在举行很多舞蹈的聚会。问问鼓手布伦博夫，如果他有多余的鼓棒可以借。拿到鼓棒，和鼓一起交给塔兹里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255081,'zhCN','听说燃烧之刃邪教的力量，马丁要求你从燃烧之刃侍僧和燃烧之刃打手那里取回一些他们的恶魔经文，这样他就可以研究它们，也许能学到一些关于他们力量的东西。' FROM `quest_template` WHERE `ID` = 255081 AND `LogDescription` IN ('听闻灼刃教派的力量后，马丁要求你从灼刃侍僧和灼刃打手那里取回一些他们的恶魔经文，以便他研究并或许能学到一些他们力量的东西。','听说燃烧之刃邪教的力量，马丁要求你从燃烧之刃侍僧和燃烧之刃打手那里取回一些他们的恶魔经文，这样他就可以研究它们，也许能学到一些关于他们力量的东西。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255082,'zhCN','沃尔蒂克斯·斯普洛特 pop 要你杀死北部泥沼地的风险公司部队。' FROM `quest_template` WHERE `ID` = 255082 AND `LogDescription` IN ('沃兹克斯·斯普洛克波普想让你杀死北边淤泥场的热砂财团势力。','沃尔蒂克斯·斯普洛特 pop 要你杀死北部泥沼地的风险公司部队。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255083,'zhCN','沃尔蒂克斯·斯普洛特 pop 要你杀死北部巨石矿脉的风险公司部队。' FROM `quest_template` WHERE `ID` = 255083 AND `LogDescription` IN ('沃兹克斯·斯普洛克波普想让你杀死北边巨石矿洞的热砂财团势力。','沃尔蒂克斯·斯普洛特 pop 要你杀死北部巨石矿脉的风险公司部队。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255097,'zhCN','把塞莱莎的书带给角鹰兽大师凯莱斯·月羽。' FROM `quest_template` WHERE `ID` = 255097 AND `LogDescription` IN ('把赛拉艾莎的书带给角鹰兽管理员凯莱斯·月羽。','把塞莱莎的书带给角鹰兽大师凯莱斯·月羽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255098,'zhCN','从角鹰兽管理员凯莱斯·月羽处购买角鹰兽飞行服务，然后将塞莱莎的书带给达纳苏斯工匠区的博学者金瑞拉。' FROM `quest_template` WHERE `ID` = 255098 AND `LogDescription` IN ('向角鹰兽管理员凯莱斯·月羽购买一次角鹰兽骑乘，然后把赛拉艾莎的书交给达纳苏斯工匠区的博学者金瑞拉。','从角鹰兽管理员凯莱斯·月羽处购买角鹰兽飞行服务，然后将塞莱莎的书带给达纳苏斯工匠区的博学者金瑞拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255099,'zhCN','把金雷拉的书带给角鹰兽大师维斯普斯特斯。' FROM `quest_template` WHERE `ID` = 255099 AND `LogDescription` IN ('把金瑞拉的书带给角鹰兽管理员维斯普里斯图斯。','把金雷拉的书带给角鹰兽大师维斯普斯特斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255100,'zhCN','从角鹰兽大师维斯普斯特斯那里买一张去奥伯丁的角鹰兽票，然后把金雷拉的书带给奥伯丁的历史学家塞莱莎。' FROM `quest_template` WHERE `ID` = 255100 AND `LogDescription` IN ('向角鹰兽管理员维斯普里斯图斯购买前往奥伯丁的角鹰兽骑乘，然后把金瑞拉的书带给奥伯丁的博学者赛拉艾莎。','从角鹰兽大师维斯普斯特斯那里买一张去奥伯丁的角鹰兽票，然后把金雷拉的书带给奥伯丁的历史学家塞莱莎。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255102,'zhCN','在米奈希尔港找到技师巴拉尔，了解他为何还没到达丹奥加兹。' FROM `quest_template` WHERE `ID` = 255102 AND `LogDescription` IN ('在米奈希尔港找到工匠巴拉尔，弄清他为何还没到丹奥加兹。','在米奈希尔港找到技师巴拉尔，了解他为何还没到达丹奥加兹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255103,'zhCN','找到技师巴拉尔丢失的零件。' FROM `quest_template` WHERE `ID` = 255103 AND `LogDescription` IN ('找到工匠巴拉尔丢失的部件。','找到技师巴拉尔丢失的零件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255104,'zhCN','通知丹奥加兹的侏儒们，巴拉尔很快就会和他们见面。' FROM `quest_template` WHERE `ID` = 255104 AND `LogDescription` IN ('告知丹奥加兹的侏儒们巴拉尔很快会与他们见面。','通知丹奥加兹的侏儒们，巴拉尔很快就会和他们见面。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255105,'zhCN','在塞尔根石找到丢失的机器人。' FROM `quest_template` WHERE `ID` = 255105 AND `LogDescription` IN ('在瑟尔根岩找到走失的机器人。','在塞尔根石找到丢失的机器人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255106,'zhCN','在机器人自毁前把它带到丹奥加兹工程师那里。' FROM `quest_template` WHERE `ID` = 255106 AND `LogDescription` IN ('在机器人自毁之前把它带到丹奥加兹的工程师那里。','在机器人自毁前把它带到丹奥加兹工程师那里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255107,'zhCN','在敦霍尔德城堡内找到埃德蒙·克雷斯特福尔。' FROM `quest_template` WHERE `ID` = 255107 AND `LogDescription` IN ('在敦霍尔德城堡中找到埃德蒙·克雷斯特福尔。','在敦霍尔德城堡内找到埃德蒙·克雷斯特福尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255111,'zhCN','代表伊德莉亚·所罗门女士前往红法师塔会见法力追踪者赫斯托尔。' FROM `quest_template` WHERE `ID` = 255111 AND `LogDescription` IN ('代表伊迪莉亚·所罗门女士前往赤色法师塔会见魔网追踪者赫斯特洛。','代表伊德莉亚·所罗门女士前往红法师塔会见法力追踪者赫斯托尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255112,'zhCN','带着赫斯托尔的回复回到伊德莉亚·所罗门女士处。' FROM `quest_template` WHERE `ID` = 255112 AND `LogDescription` IN ('带着赫斯特洛的答复返回伊迪莉亚·所罗门女士处。','带着赫斯托尔的回复回到伊德莉亚·所罗门女士处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255113,'zhCN','为卢卡·廷德尔在赤脊山的豺狼人营地收集豺狼人食物补给。' FROM `quest_template` WHERE `ID` = 255113 AND `LogDescription` IN ('为卢卡·廷德尔从赤脊山各处的豺狼人营地收集豺狼人食物补给。','为卢卡·廷德尔在赤脊山的豺狼人营地收集豺狼人食物补给。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255114,'zhCN','为诺里斯神父找回泰伦奈尔圣杯。' FROM `quest_template` WHERE `ID` = 255114 AND `LogDescription` IN ('为诺里斯神父找回泰瑞内尔圣杯。','为诺里斯神父找回泰伦奈尔圣杯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255116,'zhCN','击杀奥尔瑟磨坊周围的大狼蛛，帮助湖畔镇的人们收复该区域。' FROM `quest_template` WHERE `ID` = 255116 AND `LogDescription` IN ('击杀奥瑟尔磨坊周围的大塔兰图拉蜘蛛，帮助湖畔镇人民夺回该区域。','击杀奥尔瑟磨坊周围的大狼蛛，帮助湖畔镇的人们收复该区域。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255117,'zhCN','从奥尔瑟的磨坊为工头奥斯洛收集木板。' FROM `quest_template` WHERE `ID` = 255117 AND `LogDescription` IN ('为工头奥斯洛从奥瑟尔磨坊收集木板。','从奥尔瑟的磨坊为工头奥斯洛收集木板。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255118,'zhCN','从瀑布底部为莫妮卡·森古茨取水。' FROM `quest_template` WHERE `ID` = 255118 AND `LogDescription` IN ('为莫妮卡·森古茨从瀑布脚下取水。','从瀑布底部为莫妮卡·森古茨取水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255119,'zhCN','从河口为莫妮卡·森古茨取海水。' FROM `quest_template` WHERE `ID` = 255119 AND `LogDescription` IN ('为莫妮卡·森古茨从河口取海水。','从河口为莫妮卡·森古茨取海水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255120,'zhCN','从西部瘟疫地边界的多罗米尔湖瀑布取一桶瘟疫水。' FROM `quest_template` WHERE `ID` = 255120 AND `LogDescription` IN ('从西瘟疫之地边界的达隆米尔湖瀑布取一桶瘟疫之水。','从西部瘟疫地边界的多罗米尔湖瀑布取一桶瘟疫水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255121,'zhCN','把德拉克的饭送给塔伦米尔旅馆里的艾弗莫恩姐妹。' FROM `quest_template` WHERE `ID` = 255121 AND `LogDescription` IN ('把德里克的菜送到塔伦米尔旅店里的埃弗莫恩姐妹手中。','把德拉克的饭送给塔伦米尔旅馆里的艾弗莫恩姐妹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255122,'zhCN','从河上的废墟为拉克提尔收集巨魔遗物。' FROM `quest_template` WHERE `ID` = 255122 AND `LogDescription` IN ('为拉克提尔从河上游的废墟中收集巨魔遗物。','从河上的废墟为拉克提尔收集巨魔遗物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255123,'zhCN','使用法朗的注射器从被杀的雪兽那里为法朗·木边采集血液。' FROM `quest_template` WHERE `ID` = 255123 AND `LogDescription` IN ('用法尔朗的注射器从被杀死的雪人身上为法尔朗·伍德马格采血。','使用法朗的注射器从被杀的雪兽那里为法朗·木边采集血液。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255124,'zhCN','把贪食者带出希尔斯布莱德，通过杀死10个灰熊、苔藓爬行者饥饿的山狮来喂它。' FROM `quest_template` WHERE `ID` = 255124 AND `LogDescription` IN ('把暴食者带出希尔斯布莱德，通过杀死10只灰熊、苔藓爬行者和饥饿的山地狮来喂它。','把贪食者带出希尔斯布莱德，通过杀死10个灰熊、苔藓爬行者饥饿的山狮来喂它。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255125,'zhCN','把吞食者带出希尔斯布莱德，通过杀死10个老灰熊、巨型苔藓爬行者凶恶的山狮来喂它。' FROM `quest_template` WHERE `ID` = 255125 AND `LogDescription` IN ('把吞噬者带出希尔斯布莱德，通过杀死10只老灰熊、巨型苔藓爬行者和野性山地狮来喂它。','把吞食者带出希尔斯布莱德，通过杀死10个老灰熊、巨型苔藓爬行者凶恶的山狮来喂它。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255126,'zhCN','喝下塔伦米尔墓地里的那瓶毒药，向暗影法师证明你的价值。' FROM `quest_template` WHERE `ID` = 255126 AND `LogDescription` IN ('在塔伦米尔墓地喝下那瓶毒药，向暗影法师们证明你的价值。','喝下塔伦米尔墓地里的那瓶毒药，向暗影法师证明你的价值。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255127,'zhCN','在斯坦恩布莱德使用伯格蒙特·莱斯特的精华提取器对死人使用。' FROM `quest_template` WHERE `ID` = 255127 AND `LogDescription` IN ('在斯特兰布拉德对死亡的人类使用伯格蒙特·莱斯特恩的精华提取器。','在斯坦恩布莱德使用伯格蒙特·莱斯特的精华提取器对死人使用。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255128,'zhCN','使用女祭司的奥术虹吸，从奥特兰克山脉的食人魔法师那里提取魔法。' FROM `quest_template` WHERE `ID` = 255128 AND `LogDescription` IN ('用女祭司的奥术虹吸器从奥特兰克山脉的食人魔法师身上抽取魔力。','使用女祭司的奥术虹吸，从奥特兰克山脉的食人魔法师那里提取魔法。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255136,'zhCN','把灾祸洞守卫日志带给塔伦米尔的药剂师莱顿。' FROM `quest_template` WHERE `ID` = 255136 AND `LogDescription` IN ('把枯萎谷守卫日志带到塔伦米尔交给药剂师莱登。','把灾祸洞守卫日志带给塔伦米尔的药剂师莱顿。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255140,'zhCN','在蓝矿用圣光武器油为10个希尔斯布莱德哨兵或希尔斯布莱德防御者附魔。' FROM `quest_template` WHERE `ID` = 255140 AND `LogDescription` IN ('在碧蓝矿洞用神圣武器之油为10名希尔斯布莱德哨兵或希尔斯布莱德防御者赐福。','在蓝矿用圣光武器油为10个希尔斯布莱德哨兵或希尔斯布莱德防御者附魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255141,'zhCN','从蓝矿的希尔斯布莱德矿工那里夺回15块蓝铜矿石。' FROM `quest_template` WHERE `ID` = 255141 AND `LogDescription` IN ('在碧蓝矿洞从希尔斯布莱德矿工手中夺回15块碧蓝矿石。','从蓝矿的希尔斯布莱德矿工那里夺回15块蓝铜矿石。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255143,'zhCN','用充能水晶在北、南、东、西边缘加强奥术屏障。' FROM `quest_template` WHERE `ID` = 255143 AND `LogDescription` IN ('用能量灌注水晶加固达拉然巨坑东、南、西、北四面的奥术屏障。','用充能水晶在北、南、东、西边缘加强奥术屏障。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255144,'zhCN','在废墟堆中翻找可回收的材料，并把它们交给达拉然陨石坑周围的达拉然工人。' FROM `quest_template` WHERE `ID` = 255144 AND `LogDescription` IN ('在达拉然巨坑周围的碎石堆中挑拣可回收的材料，交给达拉然工人。','在废墟堆中翻找可回收的材料，并把它们交给达拉然陨石坑周围的达拉然工人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255145,'zhCN','摧毁达拉然陨石坑东边缘的奥术异常。' FROM `quest_template` WHERE `ID` = 255145 AND `LogDescription` IN ('消灭达拉然巨坑东侧的奥术异常体。','摧毁达拉然陨石坑东边缘的奥术异常。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255146,'zhCN','回到南海镇的顾问贝尔维尤，告诉他你在达拉然陨石坑的工作。' FROM `quest_template` WHERE `ID` = 255146 AND `LogDescription` IN ('回到南海镇找顾问贝尔维尤，告诉他你在达拉然巨坑的成果。','回到南海镇的顾问贝尔维尤，告诉他你在达拉然陨石坑的工作。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255149,'zhCN','在希尔斯布莱德丘陵击杀暗丝。' FROM `quest_template` WHERE `ID` = 255149 AND `LogDescription` IN ('杀死希尔斯布莱德丘陵的丝影。','在希尔斯布莱德丘陵击杀暗丝。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255150,'zhCN','在希尔斯布莱德丘陵杀死高爪。' FROM `quest_template` WHERE `ID` = 255150 AND `LogDescription` IN ('杀死希尔斯布莱德丘陵的高爪。','在希尔斯布莱德丘陵杀死高爪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255151,'zhCN','从敦霍尔德城堡的辛迪加那里取回8件被盗的遗物。' FROM `quest_template` WHERE `ID` = 255151 AND `LogDescription` IN ('从敦霍尔德城堡的辛迪加手中取回8件被盗遗物。','从敦霍尔德城堡的辛迪加那里取回8件被盗的遗物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255152,'zhCN','把这捆受损的遗物带给南海镇的探险者协会代表。' FROM `quest_template` WHERE `ID` = 255152 AND `LogDescription` IN ('把那捆受损的遗物送到南海镇的探险者协会代表手中。','把这捆受损的遗物带给南海镇的探险者协会代表。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255153,'zhCN','将那箱非常脆弱的圣物安全送到米奈希尔港的考古学家弗拉贡古特处。' FROM `quest_template` WHERE `ID` = 255153 AND `LogDescription` IN ('把那箱极脆弱的遗物安全送到米奈希尔港的考古学家弗拉贡古特手中。','将那箱非常脆弱的圣物安全送到米奈希尔港的考古学家弗拉贡古特处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 255154,'zhCN','把考古学家的报酬带回给南海镇的历史学家温德尔。' FROM `quest_template` WHERE `ID` = 255154 AND `LogDescription` IN ('把考古学家的报酬带回南海镇交给历史学家温德尔。','把考古学家的报酬带回给南海镇的历史学家温德尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 500000,'zhCN','前往奥特兰克山脉击败格隆普斯，拯救冬幕节！' FROM `quest_template` WHERE `ID` = 500000 AND `LogDescription` IN ('前往奥特兰克山脉，击败格鲁普斯以拯救冬幕节！','前往奥特兰克山脉击败格隆普斯，拯救冬幕节！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 500004,'zhCN','收集8个仪式图腾，然后将它们带给圆石之环的玛尔·萨洛克·风蹄。' FROM `quest_template` WHERE `ID` = 500004 AND `LogDescription` IN ('收集8个仪式图腾，并把它们带给石父之环的毛尔·萨罗克·风蹄。','收集8个仪式图腾，然后将它们带给圆石之环的玛尔·萨洛克·风蹄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 500005,'zhCN','在冷凿营地附近砍伐丹莫罗的树木，带回12根霜松原木。' FROM `quest_template` WHERE `ID` = 500005 AND `LogDescription` IN ('在冷凿营地附近砍伐丹莫罗树木，带回12根霜松原木。','在冷凿营地附近砍伐丹莫罗的树木，带回12根霜松原木。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 500006,'zhCN','你被要求追踪并击杀冰皮，那头在冷凿营地上方冷凿山脊出没的精英霜刃豹。' FROM `quest_template` WHERE `ID` = 500006 AND `LogDescription` IN ('你被要求追踪并杀死困扰冷凿营地以上冷凿山脊的精英霜刃豹——冰皮。','你被要求追踪并击杀冰皮，那头在冷凿营地上方冷凿山脊出没的精英霜刃豹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 500007,'zhCN','三头年轻的雷背科多兽与兽群走散了。引导它们安全回到平原圣所。' FROM `quest_template` WHERE `ID` = 500007 AND `LogDescription` IN ('三头年幼的雷蹄科多走散离群了。把它们安全带回平原圣所。','三头年轻的雷背科多兽与兽群走散了。引导它们安全回到平原圣所。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 500008,'zhCN','击杀当地的鱼人和狂暴的海洋生物，它们已经使水域变得致命。' FROM `quest_template` WHERE `ID` = 500008 AND `LogDescription` IN ('击杀将这片水域变得致命的本地鱼人和发狂的海中生物。','击杀当地的鱼人和狂暴的海洋生物，它们已经使水域变得致命。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580135,'zhCN','用附魔台从装备上萃取一个附魔。点击Extract将这个附魔永久性的保存在附魔收藏栏里。' FROM `quest_template` WHERE `ID` = 580135 AND `LogDescription` IN ('从神秘祭坛的卷轴标签页选择一个神秘卷轴，然后点击保存到收藏。','用附魔台从装备上萃取一个附魔。点击Extract将这个附魔永久性的保存在附魔收藏栏里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580136,'zhCN','在拍卖行搜索并购买带有一件藏品标签的武器。' FROM `quest_template` WHERE `ID` = 580136 AND `LogDescription` IN ('从拍卖行购买任意外观武器或护甲','在拍卖行搜索并购买带有一件藏品标签的武器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580138,'zhCN','打开英雄构筑师并加载一套70的BD' FROM `quest_template` WHERE `ID` = 580138 AND `LogDescription` IN ('打开英雄建筑师并加载一个 70 级构筑。','打开英雄构筑师并加载一套70的BD')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580141,'zhCN','穿戴更强力的装备,达到40物品等级。' FROM `quest_template` WHERE `ID` = 580141 AND `LogDescription` IN ('装备更强大的装备以达到 40 物品等级。','穿戴更强力的装备,达到40物品等级。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580142,'zhCN','用附魔台从装备上萃取3个史诗附魔。点击Extract将这些附魔永久性的保存在附魔收藏栏里。' FROM `quest_template` WHERE `ID` = 580142 AND `LogDescription` IN ('- 通过重铸、在世界中发现或在拍卖行获得史诗神秘附魔卷轴。  - 拜访一个祭坛并将 3 个史诗神秘附魔保存到你的附魔收藏。','用附魔台从装备上萃取3个史诗附魔。点击Extract将这些附魔永久性的保存在附魔收藏栏里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580144,'zhCN','在任何普通副本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580144 AND `LogDescription` IN ('击败任意终局普通地下城的最终首领','在任何普通副本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580145,'zhCN','在任何英雄副本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580145 AND `LogDescription` IN ('完成任意英雄地下城','在任何英雄副本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580146,'zhCN','在任何弹性团本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580146 AND `LogDescription` IN ('击败任意普通难度团队副本的最终首领','在任何弹性团本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580147,'zhCN','在任何大米副本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580147 AND `LogDescription` IN ('击败任意史诗地下城的最终首领。','在任何大米副本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580149,'zhCN','在任何英雄团本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580149 AND `LogDescription` IN ('击败任意英雄团队副本的最终首领','在任何英雄团本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580162,'zhCN','在任何飞升团本中击败最终BOSS' FROM `quest_template` WHERE `ID` = 580162 AND `LogDescription` IN ('击败任意飞升团队副本的最终首领','在任何飞升团本中击败最终BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580165,'zhCN','完成一次战场!' FROM `quest_template` WHERE `ID` = 580165 AND `LogDescription` IN ('完成任意战场！','完成一次战场!')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580168,'zhCN','下次死亡时选择在最近的城镇复活。' FROM `quest_template` WHERE `ID` = 580168 AND `LogDescription` IN ('下次死亡时在最近的城镇或城市安全复活！','下次死亡时选择在最近的城镇复活。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580169,'zhCN','用附魔台从装备上萃取10个附魔。点击Extract将这些附魔永久性的保存在附魔收藏栏里。' FROM `quest_template` WHERE `ID` = 580169 AND `LogDescription` IN ('将 10 个神秘附魔保存到你的附魔收藏。','用附魔台从装备上萃取10个附魔。点击Extract将这些附魔永久性的保存在附魔收藏栏里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580170,'zhCN','学会大师级骑术（Epic Riding）。' FROM `quest_template` WHERE `ID` = 580170 AND `LogDescription` IN ('从骑术宝典或骑术训练师处学习熟练骑术。','学会大师级骑术（Epic Riding）。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580173,'zhCN','从虚灵商人（Ethereal Bazaar）那里购买一件道具' FROM `quest_template` WHERE `ID` = 580173 AND `LogDescription` IN ('从虚灵集市购买任意物品。','从虚灵商人（Ethereal Bazaar）那里购买一件道具')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580174,'zhCN','使用First Class Experimental Teleporter。' FROM `quest_template` WHERE `ID` = 580174 AND `LogDescription` IN ('使用头等实验传送器。','使用First Class Experimental Teleporter。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580175,'zhCN','完成一次演习。' FROM `quest_template` WHERE `ID` = 580175 AND `LogDescription` IN ('完成任意战争游戏。','完成一次演习。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580179,'zhCN','击杀任意世界BOSS。' FROM `quest_template` WHERE `ID` = 580179 AND `LogDescription` IN ('杀死任意世界首领。','击杀任意世界BOSS。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580181,'zhCN','击败一个入侵BOSS' FROM `quest_template` WHERE `ID` = 580181 AND `LogDescription` IN ('击败一个入侵首领。','击败一个入侵BOSS')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580183,'zhCN','从克罗米（Chromie）那里得到重生之书。 使用之后你将回到1级。' FROM `quest_template` WHERE `ID` = 580183 AND `LogDescription` IN ('如果你想转生，请与主城召唤板旁的 克罗米 交谈。这会将你重置到 1 级！如果你不想转生，可以放弃此任务。','从克罗米（Chromie）那里得到重生之书。 使用之后你将回到1级。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580186,'zhCN','在全部17个激活附魔槽中激活一道秘法附魔。' FROM `quest_template` WHERE `ID` = 580186 AND `LogDescription` IN ('在所有 17 个激活附魔槽位中激活一个神秘附魔。','在全部17个激活附魔槽中激活一道秘法附魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580187,'zhCN','激活传奇神秘附魔。' FROM `quest_template` WHERE `ID` = 580187 AND `LogDescription` IN ('激活一个传说神秘附魔。','激活传奇神秘附魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580188,'zhCN','激活3道史诗秘法附魔。' FROM `quest_template` WHERE `ID` = 580188 AND `LogDescription` IN ('激活 3 个史诗神秘附魔。','激活3道史诗秘法附魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580189,'zhCN','- 从角色进阶菜单中打开你的附魔收藏，或使用祭坛。$B- 点击左下角的“更改”按钮以更改你的附魔专精。$B- 选择一个不同的专精，然后激活。' FROM `quest_template` WHERE `ID` = 580189 AND `LogDescription` IN ('- 从角色进阶菜单打开你的附魔收藏，或使用一个祭坛。  - 点击左下角的“更改”按钮以更改你的附魔专精。  - 选择另一个专精然后激活。','- 从角色进阶菜单中打开你的附魔收藏，或使用祭坛。$B- 点击左下角的“更改”按钮以更改你的附魔专精。$B- 选择一个不同的专精，然后激活。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580190,'zhCN','将一个世界锻造的神秘附魔保存到你的附魔收藏里。' FROM `quest_template` WHERE `ID` = 580190 AND `LogDescription` IN ('将一个世界铸造神秘附魔保存到你的附魔收藏。','将一个世界锻造的神秘附魔保存到你的附魔收藏里。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580191,'zhCN','前往暴风城要塞与马库斯交谈' FROM `quest_template` WHERE `ID` = 580191 AND `LogDescription` IN ('前往暴风城要塞并与 马库斯 交谈','前往暴风城要塞与马库斯交谈')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580192,'zhCN','前往奥格瑞玛智慧谷与马尔托吉交谈' FROM `quest_template` WHERE `ID` = 580192 AND `LogDescription` IN ('前往奥格瑞玛的智慧谷并与 玛尔托格 交谈','前往奥格瑞玛智慧谷与马尔托吉交谈')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580193,'zhCN','在全部17个激活附魔槽中激活一道秘法附魔。' FROM `quest_template` WHERE `ID` = 580193 AND `LogDescription` IN ('在所有 17 个激活附魔槽位中激活一个神秘附魔。','在全部17个激活附魔槽中激活一道秘法附魔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580195,'zhCN','- 在你的主城与希拉斯·暗月交谈以获取幸运卷轴。$B- 按 N 键或从菜单栏打开角色进阶菜单。$B- 点击你想重新选择的技能，然后选择“遗忘”。' FROM `quest_template` WHERE `ID` = 580195 AND `LogDescription` IN ('- 与你主城的 塞拉斯·暗月 交谈以获得命运卷轴。  - 使用 N 或从菜单栏打开你的角色进阶菜单。  - 点击你想重掷的技能并选择遗忘。','- 在你的主城与希拉斯·暗月交谈以获取幸运卷轴。$B- 按 N 键或从菜单栏打开角色进阶菜单。$B- 点击你想重新选择的技能，然后选择“遗忘”。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580196,'zhCN','- 在你的主城与希拉斯·暗月对话以获取幸运卷轴。$B- 按 N 键或从菜单栏打开角色提升菜单。$B- 点击你想重新选择的天赋，然后选择“遗忘”。' FROM `quest_template` WHERE `ID` = 580196 AND `LogDescription` IN ('- 与你主城的 塞拉斯·暗月 交谈以获得命运卷轴。  - 使用 N 或从菜单栏打开你的角色进阶菜单。  - 点击你想重掷的天赋并选择遗忘。','- 在你的主城与希拉斯·暗月对话以获取幸运卷轴。$B- 按 N 键或从菜单栏打开角色提升菜单。$B- 点击你想重新选择的天赋，然后选择“遗忘”。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580197,'zhCN','- 打开角色提升菜单  $B- 选择你想要锁定的能力或天赋的锁定图标' FROM `quest_template` WHERE `ID` = 580197 AND `LogDescription` IN ('- 打开角色进阶菜单  - 在你想锁定的技能或天赋上选择锁定图标','- 打开角色提升菜单  $B- 选择你想要锁定的能力或天赋的锁定图标')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580198,'zhCN','- 在主城拜访塞拉斯·暗月$B- 完成满级命运卷轴任务以获得飞升印记，同时还能获得密封卡牌包。$B- 使用并打开你的密封卡牌包。' FROM `quest_template` WHERE `ID` = 580198 AND `LogDescription` IN ('- 拜访主城的 塞拉斯·暗月 - 完成满级命运卷轴任务以赚取密封卡包。 - 使用你的密封卡包打开它。','- 在主城拜访塞拉斯·暗月$B- 完成满级命运卷轴任务以获得飞升印记，同时还能获得密封卡牌包。$B- 使用并打开你的密封卡牌包。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580199,'zhCN','- 访问主城中的希拉斯·暗月$B- 选择黄金技能卡菜单并购买一个黄金包$B- 使用你的黄金密封卡包将其打开。' FROM `quest_template` WHERE `ID` = 580199 AND `LogDescription` IN ('- 拜访主城的 塞拉斯·暗月  - 选择金色技能卡菜单并购买一个金色卡包  - 使用你的金色密封卡包打开它。','- 访问主城中的希拉斯·暗月$B- 选择黄金技能卡菜单并购买一个黄金包$B- 使用你的黄金密封卡包将其打开。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580200,'zhCN','- 在主城拜访塞拉斯·暗月$B- 选择暗月奖品菜单中的奖品$B- 购买暗月奖券袋(25)' FROM `quest_template` WHERE `ID` = 580200 AND `LogDescription` IN ('- 拜访主城的 塞拉斯·暗月  - 选择暗月奖品菜单，奖品  - 购买一个暗月奖券袋（25）','- 在主城拜访塞拉斯·暗月$B- 选择暗月奖品菜单中的奖品$B- 购买暗月奖券袋(25)')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580208,'zhCN','击败拉格纳罗斯。' FROM `quest_template` WHERE `ID` = 580208 AND `LogDescription` IN ('在普通难度下击败熔火之心的拉格纳罗斯。','击败拉格纳罗斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580209,'zhCN','击败普通难度——奥妮克希亚（经典旧世）' FROM `quest_template` WHERE `ID` = 580209 AND `LogDescription` IN ('击败普通 - 奥妮克希亚（经典旧世）','击败普通难度——奥妮克希亚（经典旧世）')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580210,'zhCN','击败普通难度 - 奈法利安' FROM `quest_template` WHERE `ID` = 580210 AND `LogDescription` IN ('在普通难度下击败黑翼之巢的奈法利安。','击败普通难度 - 奈法利安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580211,'zhCN','击败普通难度 - 无疤者奥斯里安' FROM `quest_template` WHERE `ID` = 580211 AND `LogDescription` IN ('在普通难度下击败安其拉废墟的无疤者奥斯里安。','击败普通难度 - 无疤者奥斯里安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580212,'zhCN','击败普通 - 克苏恩' FROM `quest_template` WHERE `ID` = 580212 AND `LogDescription` IN ('在普通难度下击败安其拉神殿的克苏恩。','击败普通 - 克苏恩')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580214,'zhCN','击败英雄难度 - 拉格纳罗斯' FROM `quest_template` WHERE `ID` = 580214 AND `LogDescription` IN ('在英雄难度下击败熔火之心的拉格纳罗斯。','击败英雄难度 - 拉格纳罗斯')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580215,'zhCN','击败英雄难度——奥妮克希亚（经典旧世）' FROM `quest_template` WHERE `ID` = 580215 AND `LogDescription` IN ('击败英雄 - 奥妮克希亚（经典旧世）','击败英雄难度——奥妮克希亚（经典旧世）')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580216,'zhCN','击败英雄难度的奈法利安' FROM `quest_template` WHERE `ID` = 580216 AND `LogDescription` IN ('在英雄难度下击败黑翼之巢的奈法利安。','击败英雄难度的奈法利安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580217,'zhCN','击败英雄难度的无疤者奥斯里安' FROM `quest_template` WHERE `ID` = 580217 AND `LogDescription` IN ('在英雄难度下击败安其拉废墟的无疤者奥斯里安。','击败英雄难度的无疤者奥斯里安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580218,'zhCN','击败英雄难度 - 克苏恩' FROM `quest_template` WHERE `ID` = 580218 AND `LogDescription` IN ('在英雄难度下击败安其拉神殿的克苏恩。','击败英雄难度 - 克苏恩')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580219,'zhCN','击败英雄难度的克尔苏加德' FROM `quest_template` WHERE `ID` = 580219 AND `LogDescription` IN ('击败英雄 - 克尔苏加德','击败英雄难度的克尔苏加德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580220,'zhCN','击败史诗难度 - 拉格纳罗斯' FROM `quest_template` WHERE `ID` = 580220 AND `LogDescription` IN ('在史诗难度下击败熔火之心的拉格纳罗斯。','击败史诗难度 - 拉格纳罗斯')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580221,'zhCN','击败神话难度——奥妮克希亚（经典旧世）' FROM `quest_template` WHERE `ID` = 580221 AND `LogDescription` IN ('击败史诗 - 奥妮克希亚（经典旧世）','击败神话难度——奥妮克希亚（经典旧世）')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580222,'zhCN','击败传奇级奈法利安' FROM `quest_template` WHERE `ID` = 580222 AND `LogDescription` IN ('在史诗难度下击败黑翼之巢的奈法利安。','击败传奇级奈法利安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580223,'zhCN','击败神话难度的无疤者奥斯里安' FROM `quest_template` WHERE `ID` = 580223 AND `LogDescription` IN ('在史诗难度下击败安其拉废墟的无疤者奥斯里安。','击败神话难度的无疤者奥斯里安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580224,'zhCN','击败史诗难度 - 克苏恩' FROM `quest_template` WHERE `ID` = 580224 AND `LogDescription` IN ('在史诗难度下击败安其拉神殿的克苏恩。','击败史诗难度 - 克苏恩')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580225,'zhCN','击败史诗难度的克尔苏加德' FROM `quest_template` WHERE `ID` = 580225 AND `LogDescription` IN ('击败史诗 - 克尔苏加德','击败史诗难度的克尔苏加德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580226,'zhCN','击败升腾者 - 拉格纳罗斯' FROM `quest_template` WHERE `ID` = 580226 AND `LogDescription` IN ('在飞升难度下击败熔火之心的拉格纳罗斯。','击败升腾者 - 拉格纳罗斯')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580227,'zhCN','击败升腾者 - 奈法利安' FROM `quest_template` WHERE `ID` = 580227 AND `LogDescription` IN ('在飞升难度下击败黑翼之巢的奈法利安。','击败升腾者 - 奈法利安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580228,'zhCN','击败升腾者 - 无疤者奥斯里安' FROM `quest_template` WHERE `ID` = 580228 AND `LogDescription` IN ('在飞升难度下击败安其拉废墟的无疤者奥斯里安。','击败升腾者 - 无疤者奥斯里安')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580229,'zhCN','击败升腾者 - 克苏恩' FROM `quest_template` WHERE `ID` = 580229 AND `LogDescription` IN ('在飞升难度下击败安其拉神殿的克苏恩。','击败升腾者 - 克苏恩')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580230,'zhCN','击败晋升者 - 克尔苏加德' FROM `quest_template` WHERE `ID` = 580230 AND `LogDescription` IN ('击败飞升 - 克尔苏加德','击败晋升者 - 克尔苏加德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580231,'zhCN','击败普通难度 - 玛克扎尔王子' FROM `quest_template` WHERE `ID` = 580231 AND `LogDescription` IN ('在普通难度下击败卡拉赞的玛克扎尔王子。','击败普通难度 - 玛克扎尔王子')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580232,'zhCN','击败普通 - 屠龙者格鲁尔' FROM `quest_template` WHERE `ID` = 580232 AND `LogDescription` IN ('在普通难度下击败格鲁尔巢穴的屠龙者格鲁尔。','击败普通 - 屠龙者格鲁尔')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580233,'zhCN','击败普通难度 - 玛瑟里顿' FROM `quest_template` WHERE `ID` = 580233 AND `LogDescription` IN ('在普通难度下击败玛瑟里顿巢穴的玛瑟里顿。','击败普通难度 - 玛瑟里顿')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580234,'zhCN','击败普通 - 瓦丝琪女士' FROM `quest_template` WHERE `ID` = 580234 AND `LogDescription` IN ('在普通难度下击败毒蛇神殿的瓦丝琪女士。','击败普通 - 瓦丝琪女士')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580235,'zhCN','击败普通 - 凯尔萨斯·逐日者' FROM `quest_template` WHERE `ID` = 580235 AND `LogDescription` IN ('在普通难度下击败风暴要塞的凯尔萨斯·逐日者。','击败普通 - 凯尔萨斯·逐日者')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580236,'zhCN','击败普通 - 祖尔金' FROM `quest_template` WHERE `ID` = 580236 AND `LogDescription` IN ('在普通难度下击败祖阿曼的祖尔金。','击败普通 - 祖尔金')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580237,'zhCN','击败普通难度 - 阿克蒙德' FROM `quest_template` WHERE `ID` = 580237 AND `LogDescription` IN ('在普通难度下击败海加尔山之战的阿克蒙德。','击败普通难度 - 阿克蒙德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580238,'zhCN','击败普通 - 伊利丹·怒风' FROM `quest_template` WHERE `ID` = 580238 AND `LogDescription` IN ('在普通难度下击败黑暗神殿的伊利丹·怒风。','击败普通 - 伊利丹·怒风')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580239,'zhCN','击败普通 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580239 AND `LogDescription` IN ('在普通难度下击败太阳井高地的基尔加丹。','击败普通 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580240,'zhCN','击败英雄难度 - 玛克扎尔王子' FROM `quest_template` WHERE `ID` = 580240 AND `LogDescription` IN ('在英雄难度下击败卡拉赞的玛克扎尔王子。','击败英雄难度 - 玛克扎尔王子')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580241,'zhCN','击败英雄难度 - 屠龙者格鲁尔' FROM `quest_template` WHERE `ID` = 580241 AND `LogDescription` IN ('在英雄难度下击败格鲁尔巢穴的屠龙者格鲁尔。','击败英雄难度 - 屠龙者格鲁尔')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580242,'zhCN','击败英雄难度 - 玛瑟里顿' FROM `quest_template` WHERE `ID` = 580242 AND `LogDescription` IN ('在英雄难度下击败玛瑟里顿巢穴的玛瑟里顿。','击败英雄难度 - 玛瑟里顿')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580243,'zhCN','击败英雄难度 - 瓦丝琪女士' FROM `quest_template` WHERE `ID` = 580243 AND `LogDescription` IN ('在英雄难度下击败毒蛇神殿的瓦丝琪女士。','击败英雄难度 - 瓦丝琪女士')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580244,'zhCN','击败英雄难度 - 凯尔萨斯·逐日者' FROM `quest_template` WHERE `ID` = 580244 AND `LogDescription` IN ('在英雄难度下击败风暴要塞的凯尔萨斯·逐日者。','击败英雄难度 - 凯尔萨斯·逐日者')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580245,'zhCN','击败英雄难度 - 祖尔金' FROM `quest_template` WHERE `ID` = 580245 AND `LogDescription` IN ('在英雄难度下击败祖阿曼的祖尔金。','击败英雄难度 - 祖尔金')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580246,'zhCN','击败英雄难度的阿克蒙德' FROM `quest_template` WHERE `ID` = 580246 AND `LogDescription` IN ('在英雄难度下击败海加尔山之战的阿克蒙德。','击败英雄难度的阿克蒙德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580247,'zhCN','击败英雄难度 - 伊利丹·怒风' FROM `quest_template` WHERE `ID` = 580247 AND `LogDescription` IN ('在英雄难度下击败黑暗神殿的伊利丹·怒风。','击败英雄难度 - 伊利丹·怒风')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580248,'zhCN','击败英雄难度 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580248 AND `LogDescription` IN ('在英雄难度下击败太阳井高地的基尔加丹。','击败英雄难度 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580249,'zhCN','击败传奇难度 - 玛克扎尔王子' FROM `quest_template` WHERE `ID` = 580249 AND `LogDescription` IN ('在史诗难度下击败卡拉赞的玛克扎尔王子。','击败传奇难度 - 玛克扎尔王子')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580250,'zhCN','击败传说级 - 屠龙者格鲁尔' FROM `quest_template` WHERE `ID` = 580250 AND `LogDescription` IN ('在史诗难度下击败格鲁尔巢穴的屠龙者格鲁尔。','击败传说级 - 屠龙者格鲁尔')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580251,'zhCN','击败传奇级 - 玛瑟里顿' FROM `quest_template` WHERE `ID` = 580251 AND `LogDescription` IN ('在史诗难度下击败玛瑟里顿巢穴的玛瑟里顿。','击败传奇级 - 玛瑟里顿')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580252,'zhCN','击败传说难度 - 瓦丝琪女士' FROM `quest_template` WHERE `ID` = 580252 AND `LogDescription` IN ('在史诗难度下击败毒蛇神殿的瓦丝琪女士。','击败传说难度 - 瓦丝琪女士')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580253,'zhCN','击败传说难度 - 凯尔萨斯·逐日者' FROM `quest_template` WHERE `ID` = 580253 AND `LogDescription` IN ('在史诗难度下击败风暴要塞的凯尔萨斯·逐日者。','击败传说难度 - 凯尔萨斯·逐日者')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580254,'zhCN','击败传说 - 祖尔金' FROM `quest_template` WHERE `ID` = 580254 AND `LogDescription` IN ('在史诗难度下击败祖阿曼的祖尔金。','击败传说 - 祖尔金')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580255,'zhCN','击败史诗难度的阿克蒙德' FROM `quest_template` WHERE `ID` = 580255 AND `LogDescription` IN ('在史诗难度下击败海加尔山之战的阿克蒙德。','击败史诗难度的阿克蒙德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580256,'zhCN','击败传奇级 - 伊利丹·怒风' FROM `quest_template` WHERE `ID` = 580256 AND `LogDescription` IN ('在史诗难度下击败黑暗神殿的伊利丹·怒风。','击败传奇级 - 伊利丹·怒风')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580257,'zhCN','击败史诗难度的基尔加丹' FROM `quest_template` WHERE `ID` = 580257 AND `LogDescription` IN ('在史诗难度下击败太阳井高地的基尔加丹。','击败史诗难度的基尔加丹')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580258,'zhCN','击败升腾者 - 玛克扎尔王子' FROM `quest_template` WHERE `ID` = 580258 AND `LogDescription` IN ('在飞升卡拉赞中击败玛克扎尔王子。','击败升腾者 - 玛克扎尔王子')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580259,'zhCN','击败升腾者 - 屠龙者格鲁尔' FROM `quest_template` WHERE `ID` = 580259 AND `LogDescription` IN ('在飞升格鲁尔巢穴中击败屠龙者格鲁尔。','击败升腾者 - 屠龙者格鲁尔')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580260,'zhCN','击败升腾者 - 玛瑟里顿' FROM `quest_template` WHERE `ID` = 580260 AND `LogDescription` IN ('在飞升玛瑟里顿巢穴中击败玛瑟里顿。','击败升腾者 - 玛瑟里顿')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580261,'zhCN','击败晋升者 - 瓦丝琪女士' FROM `quest_template` WHERE `ID` = 580261 AND `LogDescription` IN ('在飞升毒蛇神殿中击败瓦丝琪女士。','击败晋升者 - 瓦丝琪女士')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580262,'zhCN','击败晋升者 - 凯尔萨斯·逐日者' FROM `quest_template` WHERE `ID` = 580262 AND `LogDescription` IN ('在飞升风暴要塞中击败凯尔萨斯·逐日者。','击败晋升者 - 凯尔萨斯·逐日者')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580263,'zhCN','击败升腾者 - 祖尔金' FROM `quest_template` WHERE `ID` = 580263 AND `LogDescription` IN ('在飞升祖阿曼中击败祖尔金。','击败升腾者 - 祖尔金')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580264,'zhCN','击败升腾者 - 阿克蒙德' FROM `quest_template` WHERE `ID` = 580264 AND `LogDescription` IN ('在飞升海加尔山之战中击败阿克蒙德。','击败升腾者 - 阿克蒙德')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580265,'zhCN','击败升腾者 - 伊利丹·怒风' FROM `quest_template` WHERE `ID` = 580265 AND `LogDescription` IN ('在飞升黑暗神殿中击败伊利丹·怒风。','击败升腾者 - 伊利丹·怒风')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580266,'zhCN','击败升腾者 - 基尔加丹' FROM `quest_template` WHERE `ID` = 580266 AND `LogDescription` IN ('在飞升太阳井高地中击败基尔加丹。','击败升腾者 - 基尔加丹')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580306,'zhCN','- 从10级开始roll法术和天赋。$B- 每2级roll新法术，每级roll新天赋。' FROM `quest_template` WHERE `ID` = 580306 AND `LogDescription` IN ('- 从 10 级开始掷法术和天赋。  - 每 2 级掷新法术，每级掷新天赋。','- 从10级开始roll法术和天赋。$B- 每2级roll新法术，每级roll新天赋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580307,'zhCN','- 每10级前往主城拜访塞拉斯·暗月领取命运卷轴。' FROM `quest_template` WHERE `ID` = 580307 AND `LogDescription` IN ('- 每 10 级拜访你主城的 塞拉斯·暗月 以领取命运卷轴。','- 每10级前往主城拜访塞拉斯·暗月领取命运卷轴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580308,'zhCN','- 达到满级后，前往塞拉斯·暗月处回购任何未使用的命运卷轴。' FROM `quest_template` WHERE `ID` = 580308 AND `LogDescription` IN ('- 达到满级后，拜访 塞拉斯·暗月 回购任何未使用的命运卷轴。','- 达到满级后，前往塞拉斯·暗月处回购任何未使用的命运卷轴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580309,'zhCN','- 与克罗米交谈进行声望转生并将等级重置为1。' FROM `quest_template` WHERE `ID` = 580309 AND `LogDescription` IN ('- 与 克罗米 交谈以转生你的角色并重置到 1 级。','- 与克罗米交谈进行声望转生并将等级重置为1。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 580311,'zhCN','- 打开英雄构筑师并选择一套精选构筑用于快速重掷。' FROM `quest_template` WHERE `ID` = 580311 AND `LogDescription` IN ('- 打开英雄建筑师并选择一个精选构筑用于快速重掷。','- 打开英雄构筑师并选择一套精选构筑用于快速重掷。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650141,'zhCN','前往幽影谷寻找阿曼达。' FROM `quest_template` WHERE `ID` = 650141 AND `LogDescription` IN ('前往暗影谷寻找阿曼达。','前往幽影谷寻找阿曼达。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650142,'zhCN','前往幽影谷寻找阿拉马杜斯。' FROM `quest_template` WHERE `ID` = 650142 AND `LogDescription` IN ('前往暗影谷寻找阿拉马杜斯。','前往幽影谷寻找阿拉马杜斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650143,'zhCN','前往幽影谷寻找卡雷多尔姆。' FROM `quest_template` WHERE `ID` = 650143 AND `LogDescription` IN ('前往暗影谷寻找卡莱多姆。','前往幽影谷寻找卡雷多尔姆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650144,'zhCN','前往幽影谷寻找赛琳娜·谢达纳。' FROM `quest_template` WHERE `ID` = 650144 AND `LogDescription` IN ('前往暗影谷寻找赛琳娜·影歌。','前往幽影谷寻找赛琳娜·谢达纳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650145,'zhCN','前往幽影谷寻找"邪触"弗洛兹。' FROM `quest_template` WHERE `ID` = 650145 AND `LogDescription` IN ('前往暗影谷寻找邪能触碰者弗洛齐。','前往幽影谷寻找"邪触"弗洛兹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650146,'zhCN','前往幽影谷寻找内德里斯·暗击。' FROM `quest_template` WHERE `ID` = 650146 AND `LogDescription` IN ('前往暗影谷寻找内德里斯·暗击。','前往幽影谷寻找内德里斯·暗击。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650147,'zhCN','前往幽影谷寻找阿赫拉瓦拉。' FROM `quest_template` WHERE `ID` = 650147 AND `LogDescription` IN ('前往暗影谷寻找阿赫拉瓦拉。','前往幽影谷寻找阿赫拉瓦拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650148,'zhCN','前往幽影谷寻找奥奇奈的巴雷兰姆。' FROM `quest_template` WHERE `ID` = 650148 AND `LogDescription` IN ('前往暗影谷寻找奥金尼的巴雷拉姆。','前往幽影谷寻找奥奇奈的巴雷兰姆。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650149,'zhCN','前往幽影谷寻找普里穆拉。' FROM `quest_template` WHERE `ID` = 650149 AND `LogDescription` IN ('前往暗影谷寻找普里穆拉。','前往幽影谷寻找普里穆拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650150,'zhCN','前往幽影谷寻找海德里尔·羽翔。' FROM `quest_template` WHERE `ID` = 650150 AND `LogDescription` IN ('前往暗影谷寻找海德里尔·羽翔。','前往幽影谷寻找海德里尔·羽翔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650151,'zhCN','前往幽影谷寻找"幽影"坎尼。' FROM `quest_template` WHERE `ID` = 650151 AND `LogDescription` IN ('前往暗影谷寻找幽影卡尼。','前往幽影谷寻找"幽影"坎尼。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650152,'zhCN','前往幽影谷寻找雷瑟雷·达尔特拉尔。' FROM `quest_template` WHERE `ID` = 650152 AND `LogDescription` IN ('前往暗影谷寻找雷瑟尔·达尔特拉尔。','前往幽影谷寻找雷瑟雷·达尔特拉尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650153,'zhCN','前往幽影谷寻找女猎手纳莉亚。' FROM `quest_template` WHERE `ID` = 650153 AND `LogDescription` IN ('前往暗影谷寻找女猎手娜莉亚。','前往幽影谷寻找女猎手纳莉亚。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650154,'zhCN','前往幽影谷寻找库鲁。' FROM `quest_template` WHERE `ID` = 650154 AND `LogDescription` IN ('前往暗影谷寻找库鲁。','前往幽影谷寻找库鲁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650155,'zhCN','前往幽影谷寻找流亡者特鲁萨拉。' FROM `quest_template` WHERE `ID` = 650155 AND `LogDescription` IN ('前往暗影谷寻找流放者泰卢萨拉。','前往幽影谷寻找流亡者特鲁萨拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650156,'zhCN','前往幽影谷寻找艾莉欧拉。' FROM `quest_template` WHERE `ID` = 650156 AND `LogDescription` IN ('前往暗影谷寻找艾蕾奥拉。','前往幽影谷寻找艾莉欧拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650157,'zhCN','前往幽影谷寻找乔罗·速旋。' FROM `quest_template` WHERE `ID` = 650157 AND `LogDescription` IN ('前往暗影谷寻找乔罗·迅尖。','前往幽影谷寻找乔罗·速旋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650158,'zhCN','前往幽影谷寻找科拉尔·换牙。' FROM `quest_template` WHERE `ID` = 650158 AND `LogDescription` IN ('前往暗影谷寻找科拉尔·毒牙。','前往幽影谷寻找科拉尔·换牙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 650159,'zhCN','前往幽影谷寻找暗杀者哈伦多尔。' FROM `quest_template` WHERE `ID` = 650159 AND `LogDescription` IN ('前往暗影谷寻找黑暗杀手哈伦多。','前往幽影谷寻找暗杀者哈伦多尔。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 760001,'zhCN','在角斗场中击杀铁血·血拳。' FROM `quest_template` WHERE `ID` = 760001 AND `LogDescription` IN ('在角斗场中击杀铁皮·血拳。','在角斗场中击杀铁血·血拳。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 760002,'zhCN','在角斗场中击杀赤牙玛加拉。' FROM `quest_template` WHERE `ID` = 760002 AND `LogDescription` IN ('在角斗场中击杀猩红之牙玛贾拉。','在角斗场中击杀赤牙玛加拉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 909040,'zhCN','将比尔格惠兹的订单送到加基森的泽贝尔·斯普利特处。' FROM `quest_template` WHERE `ID` = 909040 AND `LogDescription` IN ('把比尔吉兹尔的订单送到热砂港的泽贝尔·什普利特处。','将比尔格惠兹的订单送到加基森的泽贝尔·斯普利特处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 909041,'zhCN','从失绳港取回一本海盗日记。' FROM `quest_template` WHERE `ID` = 909041 AND `LogDescription` IN ('从落帆海湾取回一本海盗日记。','从失绳港取回一本海盗日记。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 909042,'zhCN','摧毁巨裂渊中的昆虫生物。' FROM `quest_template` WHERE `ID` = 909042 AND `LogDescription` IN ('消灭裂隙深渊中的虫类生物。','摧毁巨裂渊中的昆虫生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 967082,'zhCN','召集所有忠诚的成员联盟！一支远征队已被派往东面的蘑菇谷和剧毒林地，以摧毁诅咒教派。$B$B你必须拥有为了联盟！才能完成此任务。' FROM `quest_template` WHERE `ID` = 967082 AND `LogDescription` IN ('前往东瘟疫之地的病木林并消灭天灾。你必须启用“为了联盟！”才能推进此任务。','召集所有忠诚的成员联盟！一支远征队已被派往东面的蘑菇谷和剧毒林地，以摧毁诅咒教派。$B$B你必须拥有为了联盟！才能完成此任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 967083,'zhCN','前往东瘟疫之地的提尔之手，摧毁血色十字军。$B$B你必须拥有为了联盟！才能完成此任务。' FROM `quest_template` WHERE `ID` = 967083 AND `LogDescription` IN ('前往东瘟疫之地的提尔之手并消灭血色十字军。你必须启用“为了联盟！”才能推进此任务。','前往东瘟疫之地的提尔之手，摧毁血色十字军。$B$B你必须拥有为了联盟！才能完成此任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 967084,'zhCN','前往冬泉谷的寒水村，消灭冬泉谷熊怪。$B$B你必须拥有为了联盟！才能完成此任务。' FROM `quest_template` WHERE `ID` = 967084 AND `LogDescription` IN ('前往冬泉谷的冬泉村并消灭冬泉熊怪。你必须启用“为了联盟！”才能推进此任务。','前往冬泉谷的寒水村，消灭冬泉谷熊怪。$B$B你必须拥有为了联盟！才能完成此任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 967085,'zhCN','前往冬泉谷的霜刀石，消灭霜刃豹。$B$B你必须拥有为了联盟！才能完成此任务。' FROM `quest_template` WHERE `ID` = 967085 AND `LogDescription` IN ('前往冬泉谷的霜刃石并消灭霜刃豹。你必须启用“为了联盟！”才能推进此任务。','前往冬泉谷的霜刀石，消灭霜刃豹。$B$B你必须拥有为了联盟！才能完成此任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 967097,'zhCN','前往冬泉谷的枭翼树丛或隐私小林，消灭枭兽。$B$B你必须拥有为了联盟！才能完成此任务。' FROM `quest_template` WHERE `ID` = 967097 AND `LogDescription` IN ('前往冬泉谷的枭翼丛林或隐秘林地并消灭枭兽。你必须启用“为了联盟！”才能推进此任务。','前往冬泉谷的枭翼树丛或隐私小林，消灭枭兽。$B$B你必须拥有为了联盟！才能完成此任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 967098,'zhCN','前往冬泉谷的麦索瑞尔，摧毁深蓝龙族。$B$B你必须拥有为了联盟！才能完成此任务。' FROM `quest_template` WHERE `ID` = 967098 AND `LogDescription` IN ('前往冬泉谷的麦索瑞尔并消灭钴蓝龙人。你必须启用“为了联盟！”才能推进此任务。','前往冬泉谷的麦索瑞尔，摧毁深蓝龙族。$B$B你必须拥有为了联盟！才能完成此任务。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980019,'zhCN','萨克希斯技术就是一堆垃圾！就好像他们早就计划好了在卖给我们几个月后就会坏掉一样好吧与其说是他们卖给我们的，不如说是我们……把他们全杀了，然后洗劫一空，但这都是垃圾！事情是这样的，现在暴风城的一些有钱居民对这些垃圾上瘾了。我需要你去多买点这种技术我说的买，指的是在堆里屠杀扎克西丝团队者，然后抢走你们找到的任意技术。' FROM `quest_template` WHERE `ID` = 980019 AND `LogDescription` IN ('杀死扎克斯突袭者并从废料堆获取虚灵科技。','萨克希斯技术就是一堆垃圾！就好像他们早就计划好了在卖给我们几个月后就会坏掉一样好吧与其说是他们卖给我们的，不如说是我们……把他们全杀了，然后洗劫一空，但这都是垃圾！事情是这样的，现在暴风城的一些有钱居民对这些垃圾上瘾了。我需要你去多买点这种技术我说的买，指的是在堆里屠杀扎克西丝团队者，然后抢走你们找到的任意技术。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980204,'zhCN','悬赏征服者瓦兹希尔和恐怖卫兵。请前往沃舒古并领取赏金，但要注意的是，你并不是唯一接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' FROM `quest_template` WHERE `ID` = 980204 AND `LogDescription` IN ('收集征服者瓦兹希尔和恐怖守卫的赏金。','悬赏征服者瓦兹希尔和恐怖卫兵。请前往沃舒古并领取赏金，但要注意的是，你并不是唯一接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980205,'zhCN','有人悬赏顾问佐尔布。请前往嘲颅废墟领取赏金，但要注意的是，你并不是唯一接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' FROM `quest_template` WHERE `ID` = 980205 AND `LogDescription` IN ('收集顾问佐尔博和战槌食人魔的赏金。','有人悬赏顾问佐尔布。请前往嘲颅废墟领取赏金，但要注意的是，你并不是唯一接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980206,'zhCN','死影追随者已被悬赏。通过铸魔营地之间的恶魔通道前往暮光山脊。但要注意的是，你并不是唯一一个接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' FROM `quest_template` WHERE `ID` = 980206 AND `LogDescription` IN ('收集暮光岭死亡之影追随者的赏金。','死影追随者已被悬赏。通过铸魔营地之间的恶魔通道前往暮光山脊。但要注意的是，你并不是唯一一个接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980207,'zhCN','悬赏铸魔营地监工及其追随者。但是要注意，你并不是唯一一个接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' FROM `quest_template` WHERE `ID` = 980207 AND `LogDescription` IN ('收集锻造营地监工及其追随者的赏金。','悬赏铸魔营地监工及其追随者。但是要注意，你并不是唯一一个接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980220,'zhCN','两个人进来！一人离开还是另一个穹顶?无所谓了中界生态穹顶里的野生动物已经被悬赏。狩猎愉快，不过要小心，你并不是唯一一个寻找这项赏金的英雄，而且这些狩猎场很小。' FROM `quest_template` WHERE `ID` = 980220 AND `LogDescription` IN ('猎杀生态穹顶中间领域内的野生动物。','两个人进来！一人离开还是另一个穹顶?无所谓了中界生态穹顶里的野生动物已经被悬赏。狩猎愉快，不过要小心，你并不是唯一一个寻找这项赏金的英雄，而且这些狩猎场很小。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980221,'zhCN','那些巨大的岩石跺跺脚，整个岛屿都在颤抖，怎么能指望有人在风暴之海睡个安稳觉呢?克拉斯卡和法拉隆破碎者已经签订了一份合约。不过要小心，你并不是唯一一个寻求这项赏金的英雄，胜利者将获得战利品。' FROM `quest_template` WHERE `ID` = 980221 AND `LogDescription` IN ('杀死虚空石的克拉格斯卡尔和法拉隆碎裂者。','那些巨大的岩石跺跺脚，整个岛屿都在颤抖，怎么能指望有人在风暴之海睡个安稳觉呢?克拉斯卡和法拉隆破碎者已经签订了一份合约。不过要小心，你并不是唯一一个寻求这项赏金的英雄，胜利者将获得战利品。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980222,'zhCN','我不会骗你的，英雄。这份军团契约很危险。我们的客户要求：畅通无阻地进入法力熔炉艾拉下的矿井和法力熔炉乌提斯下的矿井。进入这两个矿井，消灭居民和他们的首领！不过要小心，你并不是唯一一个寻求这项赏金的英雄，而且一旦你进入矿井，你将很难逃脱其他猎人的追捕。' FROM `quest_template` WHERE `ID` = 980222 AND `LogDescription` IN ('清空法力熔炉阿拉下方的特雷利姆矿和法力熔炉乌提斯下方的泽恩通道。','我不会骗你的，英雄。这份军团契约很危险。我们的客户要求：畅通无阻地进入法力熔炉艾拉下的矿井和法力熔炉乌提斯下的矿井。进入这两个矿井，消灭居民和他们的首领！不过要小心，你并不是唯一一个寻求这项赏金的英雄，而且一旦你进入矿井，你将很难逃脱其他猎人的追捕。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980223,'zhCN','一位富有的恩人正在资助一场针对日怒的私人战争。有兴趣成为财富战士吗?消灭法力熔炉：杜隆和法力熔炉库鲁恩的军队。消灭他们的士兵，刺杀他们的领导人！不过要小心，你并不是唯一一个寻求这项赏金的英雄，胜利者将获得战利品。' FROM `quest_template` WHERE `ID` = 980223 AND `LogDescription` IN ('摧毁法力熔炉杜罗和法力熔炉科鲁的部队。','一位富有的恩人正在资助一场针对日怒的私人战争。有兴趣成为财富战士吗?消灭法力熔炉：杜隆和法力熔炉库鲁恩的军队。消灭他们的士兵，刺杀他们的领导人！不过要小心，你并不是唯一一个寻求这项赏金的英雄，胜利者将获得战利品。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 980231,'zhCN','虚空浮岛是迄今为止外域最大的虚空之藤水晶矿藏。强大的龙喉使者会在龙喉使者工作时保护他们……并劝说那些不工作的龙喉使者。前往灵翼浮岛，扰乱他们的工作！朋党很容易士气低落。消灭看守他们的飞升者，然后屠杀一些朋党。剩下的人会放弃努力，比逃跑还快。不过要小心，你并不是唯一一个寻求这项赏金的英雄。' FROM `quest_template` WHERE `ID` = 980231 AND `LogDescription` IN ('在灵翼浮岛屠杀龙喉苦工和监管他们的龙喉晋升者。','虚空浮岛是迄今为止外域最大的虚空之藤水晶矿藏。强大的龙喉使者会在龙喉使者工作时保护他们……并劝说那些不工作的龙喉使者。前往灵翼浮岛，扰乱他们的工作！朋党很容易士气低落。消灭看守他们的飞升者，然后屠杀一些朋党。剩下的人会放弃努力，比逃跑还快。不过要小心，你并不是唯一一个寻求这项赏金的英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 982019,'zhCN','我的斥候报告说部落和联盟之间发生了冲突，你们奉命阻止任意一方在冲突地区达成目标。$B$B在堆屠杀萨克希斯掠夺者，并抢夺找到的任意技术。' FROM `quest_template` WHERE `ID` = 982019 AND `LogDescription` IN ('杀死扎克斯西斯掠夺者，并从废料堆取回虚灵科技。','我的斥候报告说部落和联盟之间发生了冲突，你们奉命阻止任意一方在冲突地区达成目标。$B$B在堆屠杀萨克希斯掠夺者，并抢夺找到的任意技术。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 982257,'zhCN','在失绳港与斯纳兹·轰鸣齿轮交谈。' FROM `quest_template` WHERE `ID` = 982257 AND `LogDescription` IN ('找到泽贝尔最南端的特工，斯纳兹·爆齿轮。','在失绳港与斯纳兹·轰鸣齿轮交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 982258,'zhCN','击杀一个狂风漩涡并收集它的活沙。' FROM `quest_template` WHERE `ID` = 982258 AND `LogDescription` IN ('击杀一个阵风漩涡，收集它的活沙。','击杀一个狂风漩涡并收集它的活沙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 999913,'zhCN','找到失踪巡逻员的报告。' FROM `quest_template` WHERE `ID` = 999913 AND `LogDescription` IN ('找到失踪巡逻兵的报告。','找到失踪巡逻员的报告。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 999914,'zhCN','将半详细的报告送回给档案管理员塞尔诺。' FROM `quest_template` WHERE `ID` = 999914 AND `LogDescription` IN ('把半详细的报告交回档案员塞尔诺。','将半详细的报告送回给档案管理员塞尔诺。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 999933,'zhCN','将唾沫浸透的报告送给档案管理员塞尔诺。' FROM `quest_template` WHERE `ID` = 999933 AND `LogDescription` IN ('把被唾液浸湿的报告交给档案员塞尔诺。','将唾沫浸透的报告送给档案管理员塞尔诺。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005030,'zhCN','各处都在嚷着工人权利。$B$B我们需要你们这些英雄的帮助。这也许只是粗活，但矿区的农夫们成立了工会，并举行了罢工。现在情况很微妙，我们必须在最后期限前完成任务。$B$B收集20份铜矿石。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1005030 AND `LogDescription` IN ('收集 20 块铜矿。','各处都在嚷着工人权利。$B$B我们需要你们这些英雄的帮助。这也许只是粗活，但矿区的农夫们成立了工会，并举行了罢工。现在情况很微妙，我们必须在最后期限前完成任务。$B$B收集20份铜矿石。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005092,'zhCN','英雄们请注意！$B$B本市研究公会的人员，已经开始调查我们丢弃和典当的各种石头，认为这些石头或许具备珠宝和宝石的隐藏潜力。他们最近提出了一项物资申请。我们目前人手不足，但我们深知这项工作的重要性，因此希望你能帮助我们完成这项供应请求。$B$B我们的研究公会需要2份奥术水晶。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1005092 AND `LogDescription` IN ('收集 2 块奥术水晶。','英雄们请注意！$B$B本市研究公会的人员，已经开始调查我们丢弃和典当的各种石头，认为这些石头或许具备珠宝和宝石的隐藏潜力。他们最近提出了一项物资申请。我们目前人手不足，但我们深知这项工作的重要性，因此希望你能帮助我们完成这项供应请求。$B$B我们的研究公会需要2份奥术水晶。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005109,'zhCN','召集所有英雄！$B$B我们的炼金术士最近在进行一些未经批准的化学武器研究。总而言之，我们试图制造毒气弹。事后看来，也许我们不应该把所有的资源都用在这么荒唐的项目上……总之，我们所有的草药师现在都……身体不适。因为一些神秘的，完全不相关的集体中毒事件。$B$B我们还有最后期限要赶。我们的炼金术士需要10份跌打草。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1005109 AND `LogDescription` IN ('收集 10 株跌打草。','召集所有英雄！$B$B我们的炼金术士最近在进行一些未经批准的化学武器研究。总而言之，我们试图制造毒气弹。事后看来，也许我们不应该把所有的资源都用在这么荒唐的项目上……总之，我们所有的草药师现在都……身体不适。因为一些神秘的，完全不相关的集体中毒事件。$B$B我们还有最后期限要赶。我们的炼金术士需要10份跌打草。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005161,'zhCN','英雄们请注意！$B$B我们需要你帮助完成制皮匠公会最近下达的订单。我们的剥皮匠在工作时，遭到了动物保护主义者的拦截，看来在这一切平息之前，我们无法完成任何订单。英雄，这就是你的用武之地……不管你立场如何，我们都有订单要完成，我相信他们不敢阻止你。我们的制皮匠需要20份重皮。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1005161 AND `LogDescription` IN ('收集 20 张重皮。','英雄们请注意！$B$B我们需要你帮助完成制皮匠公会最近下达的订单。我们的剥皮匠在工作时，遭到了动物保护主义者的拦截，看来在这一切平息之前，我们无法完成任何订单。英雄，这就是你的用武之地……不管你立场如何，我们都有订单要完成，我相信他们不敢阻止你。我们的制皮匠需要20份重皮。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005259,'zhCN','所有英雄请注意！$B$B我们最近收到裁缝公会的供应请求，要求提供更多的补给。我们需要你的帮助来完成这个订单。我们觉得这样有点不对劲。当然，我知道这是为了崇高的事业，但我们不能一直把孤儿们的毯子和衣服拿去回收……总之……$B$B$B$B裁缝公会要求提供4份铁网蛛丝。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1005259 AND `LogDescription` IN ('收集 4 个铁网蛛丝。','所有英雄请注意！$B$B我们最近收到裁缝公会的供应请求，要求提供更多的补给。我们需要你的帮助来完成这个订单。我们觉得这样有点不对劲。当然，我知道这是为了崇高的事业，但我们不能一直把孤儿们的毯子和衣服拿去回收……总之……$B$B$B$B裁缝公会要求提供4份铁网蛛丝。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005301,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要8瓶初级法力药水。' FROM `quest_template` WHERE `ID` = 1005301 AND `LogDescription` IN ('收集 8 瓶初级法力药水。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要8瓶初级法力药水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005309,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶防御药剂。' FROM `quest_template` WHERE `ID` = 1005309 AND `LogDescription` IN ('收集 5 瓶防御药剂。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶防御药剂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005318,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶速游药水。' FROM `quest_template` WHERE `ID` = 1005318 AND `LogDescription` IN ('收集 5 瓶游泳速度药水。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶速游药水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005327,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶强效聪颖药剂。' FROM `quest_template` WHERE `ID` = 1005327 AND `LogDescription` IN ('收集 5 瓶强效智力药剂。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶强效聪颖药剂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005348,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份劣质青铜胸甲。' FROM `quest_template` WHERE `ID` = 1005348 AND `LogDescription` IN ('收集 2 件粗制青铜胸甲。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份劣质青铜胸甲。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005352,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份铜斧。' FROM `quest_template` WHERE `ID` = 1005352 AND `LogDescription` IN ('收集 2 把铜斧。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份铜斧。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005418,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份损坏的调节器。' FROM `quest_template` WHERE `ID` = 1005418 AND `LogDescription` IN ('收集 4 个铜质调节器。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份损坏的调节器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005423,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要3份飞虎护目镜。' FROM `quest_template` WHERE `ID` = 1005423 AND `LogDescription` IN ('收集 3 副飞虎护目镜。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要3份飞虎护目镜。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005425,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要8份大型铜壳炸弹。' FROM `quest_template` WHERE `ID` = 1005425 AND `LogDescription` IN ('收集 8 枚大型铜壳炸弹。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要8份大型铜壳炸弹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005457,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份秘银火枪。' FROM `quest_template` WHERE `ID` = 1005457 AND `LogDescription` IN ('收集 2 把秘银火枪。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份秘银火枪。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005474,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要1000份瑟银弹。' FROM `quest_template` WHERE `ID` = 1005474 AND `LogDescription` IN ('收集 1000 个瑟银弹。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要1000份瑟银弹。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005549,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份亚麻靴。' FROM `quest_template` WHERE `ID` = 1005549 AND `LogDescription` IN ('收集 4 双亚麻靴。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份亚麻靴。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005552,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要3份蓝色亚麻衬衣。' FROM `quest_template` WHERE `ID` = 1005552 AND `LogDescription` IN ('收集 3 件蓝色亚麻衬衫。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要3份蓝色亚麻衬衣。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005585,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份白色毛绒裙。' FROM `quest_template` WHERE `ID` = 1005585 AND `LogDescription` IN ('收集 4 件白色毛纺连衣裙。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份白色毛绒裙。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005624,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5份鬼纹腰带。' FROM `quest_template` WHERE `ID` = 1005624 AND `LogDescription` IN ('收集 5 条鬼纹腰带。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5份鬼纹腰带。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005647,'zhCN','你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份蟹肉蛋糕。' FROM `quest_template` WHERE `ID` = 1005647 AND `LogDescription` IN ('收集 10 个蟹肉蛋糕。','你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份蟹肉蛋糕。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005649,'zhCN','你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份水煮蚌肉。' FROM `quest_template` WHERE `ID` = 1005649 AND `LogDescription` IN ('收集 10 份水煮蛤蜊。','你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份水煮蚌肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005654,'zhCN','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要20份厚绒线绷带。' FROM `quest_template` WHERE `ID` = 1005654 AND `LogDescription` IN ('收集 20 卷厚毛料绷带。','向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要20份厚绒线绷带。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1005657,'zhCN','你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份抗毒药剂。' FROM `quest_template` WHERE `ID` = 1005657 AND `LogDescription` IN ('收集 10 瓶抗毒药剂。','你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份抗毒药剂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1007453,'zhCN','动物权利组织正在关注我们获取皮毛的方式……$B$B我们需要你的帮助，英雄。这可能是个琐碎的工作，动物保护组织正在骚扰我们，询问我们如何获取皮毛，但现在这并不重要。重要的是，我需要你们为我收集一些毛皮！$B$B收集1份制皮匠的背包。当然，你的帮助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1007453 AND `LogDescription` IN ('收集 1 个制皮工背包','动物权利组织正在关注我们获取皮毛的方式……$B$B我们需要你的帮助，英雄。这可能是个琐碎的工作，动物保护组织正在骚扰我们，询问我们如何获取皮毛，但现在这并不重要。重要的是，我需要你们为我收集一些毛皮！$B$B收集1份制皮匠的背包。当然，你的帮助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1007496,'zhCN','看来我们最新调配的草药用完了……$B$B英雄，我们需要你的帮助。这可能是个琐碎的工作，但我们最新调配的草药用完了！我们制作的是纯天然草药混合物，绝对不添加任意香料！然而，我们最新的混合草药看起来卖得很快，我们已经没有足够的供应来制作更多的草药了！你能帮我们一个忙吗?$B$B收集4份法能药剂。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1007496 AND `LogDescription` IN ('收集 4 瓶专家药剂','看来我们最新调配的草药用完了……$B$B英雄，我们需要你的帮助。这可能是个琐碎的工作，但我们最新调配的草药用完了！我们制作的是纯天然草药混合物，绝对不添加任意香料！然而，我们最新的混合草药看起来卖得很快，我们已经没有足够的供应来制作更多的草药了！你能帮我们一个忙吗?$B$B收集4份法能药剂。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1007597,'zhCN','看来我们最新调配的草药用完了……$B$B英雄，我们需要你的帮助。这可能是个琐碎的工作，但我们最新调配的草药用完了！我们制作的是纯天然草药混合物，绝对不添加任意香料！然而，我们最新的混合草药看起来卖得很快，我们已经没有足够的供应来制作更多的草药了！你能帮我们一个忙吗?$B$B收集4份特效力量药剂。当然，你的协助会得到丰厚的回报，英雄。' FROM `quest_template` WHERE `ID` = 1007597 AND `LogDescription` IN ('收集 4 瓶特效力量药剂','看来我们最新调配的草药用完了……$B$B英雄，我们需要你的帮助。这可能是个琐碎的工作，但我们最新调配的草药用完了！我们制作的是纯天然草药混合物，绝对不添加任意香料！然而，我们最新的混合草药看起来卖得很快，我们已经没有足够的供应来制作更多的草药了！你能帮我们一个忙吗?$B$B收集4份特效力量药剂。当然，你的协助会得到丰厚的回报，英雄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660000,'zhCN','与比安卡·斯帕达的兄弟、神学院学员莫罗伊交谈。' FROM `quest_template` WHERE `ID` = 1660000 AND `LogDescription` IN ('与修生莫罗伊交谈，他是比安卡·斯帕达的兄弟。','与比安卡·斯帕达的兄弟、神学院学员莫罗伊交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660001,'zhCN','找回莫罗伊未分类手稿中散落整个修道院的缺失书页。' FROM `quest_template` WHERE `ID` = 1660001 AND `LogDescription` IN ('找回莫罗伊那份未分类手稿中散落在修道院各处的遗失书页。','找回莫罗伊未分类手稿中散落整个修道院的缺失书页。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660002,'zhCN','找到秘密审判地牢的地窖入口。' FROM `quest_template` WHERE `ID` = 1660002 AND `LogDescription` IN ('找到秘密审判地下城的地窖入口。','找到秘密审判地牢的地窖入口。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660003,'zhCN','净化散落于秘密审判地牢中的前女修道院院长的遗物。' FROM `quest_template` WHERE `ID` = 1660003 AND `LogDescription` IN ('净化前修道院长散落在秘密审判地下城各处的遗物。','净化散落于秘密审判地牢中的前女修道院院长的遗物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660004,'zhCN','找到通往瀑布顶端的隐秘路径，直面北郡前任女修道院长的罪孽。' FROM `quest_template` WHERE `ID` = 1660004 AND `LogDescription` IN ('找到通往瀑布顶端的隐秘小径，直面北郡前修道院长的罪孽。','找到通往瀑布顶端的隐秘路径，直面北郡前任女修道院长的罪孽。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660005,'zhCN','击败潜伏在废弃塔中的迪菲亚成员，穿过绳索桥削弱瀑布上方影井鱼人的数量。' FROM `quest_template` WHERE `ID` = 1660005 AND `LogDescription` IN ('击败潜伏在废墟塔楼中的迪菲亚，并削减瀑布顶端、绳索桥对岸的影井鱼人。','击败潜伏在废弃塔中的迪菲亚成员，穿过绳索桥削弱瀑布上方影井鱼人的数量。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660006,'zhCN','追随格罗达之子格雷尔宾的脚步，调查烟雾的来源。' FROM `quest_template` WHERE `ID` = 1660006 AND `LogDescription` IN ('跟随格雷尔宾，格罗尔达之子，调查烟雾的来源。','追随格罗达之子格雷尔宾的脚步，调查烟雾的来源。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660007,'zhCN','沿着山路前行，查明神秘团体的位置。' FROM `quest_template` WHERE `ID` = 1660007 AND `LogDescription` IN ('沿着山间小路，揭开神秘团体的位置。','沿着山路前行，查明神秘团体的位置。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660008,'zhCN','击杀辉光镇的狂信徒，收集护甲碎片交给阿拉斯洛尔制作伪装。' FROM `quest_template` WHERE `ID` = 1660008 AND `LogDescription` IN ('杀死辐射狂热者并收集他们的护甲碎片。交给阿拉瑟尔，让他制作伪装。','击杀辉光镇的狂信徒，收集护甲碎片交给阿拉斯洛尔制作伪装。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660009,'zhCN','准备好伪装时告诉阿拉斯洛尔，潜入辉光镇击杀邪教领袖辉光陛下。' FROM `quest_template` WHERE `ID` = 1660009 AND `LogDescription` IN ('告诉阿拉瑟尔你准备好穿上伪装。然后潜入辐射镇，杀死邪教领袖——他的辐射陛下。','准备好伪装时告诉阿拉斯洛尔，潜入辉光镇击杀邪教领袖辉光陛下。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660010,'zhCN','在辉光镇击杀放射性软泥，并在它们的尸体上使用污染提取器采集诱变剂。' FROM `quest_template` WHERE `ID` = 1660010 AND `LogDescription` IN ('杀死辐射镇的放射性软泥怪，并使用污染提取器从它们的尸体上采集突变原。','在辉光镇击杀放射性软泥，并在它们的尸体上使用污染提取器采集诱变剂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660011,'zhCN','使用辐射喷洒器给拉迪亚维尔的镇民喷洒辐射。' FROM `quest_template` WHERE `ID` = 1660011 AND `LogDescription` IN ('使用辐射喷洒器向辐射镇的镇民喷洒辐射。','使用辐射喷洒器给拉迪亚维尔的镇民喷洒辐射。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660012,'zhCN','行走腐尸之路，击败其守卫。' FROM `quest_template` WHERE `ID` = 1660012 AND `LogDescription` IN ('走过腐尸之路并击败其守卫。','行走腐尸之路，击败其守卫。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660013,'zhCN','与秃鹫教派领袖艾吉亚女士交谈，询问萨里尔的妹妹艾莉德娜出了什么事。' FROM `quest_template` WHERE `ID` = 1660013 AND `LogDescription` IN ('与秃鹫教派首领艾吉娅女士交谈，询问塔里尔的妹妹艾莉德娜遭遇了什么。','与秃鹫教派领袖艾吉亚女士交谈，询问萨里尔的妹妹艾莉德娜出了什么事。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660014,'zhCN','从秃鹫教派巢穴的月光藏骨堂收集五块好肉。' FROM `quest_template` WHERE `ID` = 1660014 AND `LogDescription` IN ('从秃鹫教派鹰巢内的月光藏骨堂收集五块上好的肉。','从秃鹫教派巢穴的月光藏骨堂收集五块好肉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660015,'zhCN','将收集的血肉带到月亮井，在水中净化。' FROM `quest_template` WHERE `ID` = 1660015 AND `LogDescription` IN ('将收集的血肉带到月井，在井水中将其神圣化。','将收集的血肉带到月亮井，在水中净化。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660016,'zhCN','将圣化之肉放在大秃鹫巢穴的碗中，帮助艾莉德娜完成交流。' FROM `quest_template` WHERE `ID` = 1660016 AND `LogDescription` IN ('将神圣化的血肉放在大秃鹫巢中的供奉碗里。然后，协助艾莉德娜完成她的圣餐。','将圣化之肉放在大秃鹫巢穴的碗中，帮助艾莉德娜完成交流。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660017,'zhCN','引导艾尔迪亚的力量将新生者转化为蝴蝶，然后将蝴蝶引回艾尔迪亚处。' FROM `quest_template` WHERE `ID` = 1660017 AND `LogDescription` IN ('在大巢中对新生儿引导艾尔迪亚的力量，将他们变成蝴蝶。然后引导蝴蝶回到艾尔迪亚身边。','引导艾尔迪亚的力量将新生者转化为蝴蝶，然后将蝴蝶引回艾尔迪亚处。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660019,'zhCN','使用斯瓦利给的护符突破邪恶巢穴入口的魔法屏障。' FROM `quest_template` WHERE `ID` = 1660019 AND `LogDescription` IN ('使用斯瓦利给你的护符突破守卫邪恶巢穴入口的魔法屏障。','使用斯瓦利给的护符突破邪恶巢穴入口的魔法屏障。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660020,'zhCN','收集邪恶巢穴中出没野兽的精魂：一份蜘蛛、一份蝙蝠、一份蛇。' FROM `quest_template` WHERE `ID` = 1660020 AND `LogDescription` IN ('收集萦绕在邪恶巢穴中的野兽的灵魂精髓。你需要一份来自蜘蛛的、一份来自蝙蝠的、一份来自蛇的。','收集邪恶巢穴中出没野兽的精魂：一份蜘蛛、一份蝙蝠、一份蛇。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660021,'zhCN','解救洞穴旁的元素，与埃斯格拉莫交谈告诉他希尔苏塔的真正意图。' FROM `quest_template` WHERE `ID` = 1660021 AND `LogDescription` IN ('释放洞穴旁的元素。然后，与埃斯格拉莫尔交谈，告诉他希尔苏塔的真实意图。','解救洞穴旁的元素，与埃斯格拉莫交谈告诉他希尔苏塔的真正意图。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660022,'zhCN','直面女巫希尔苏塔，终结她的黑暗仪式。' FROM `quest_template` WHERE `ID` = 1660022 AND `LogDescription` IN ('面对女巫希尔苏塔，终结她的黑暗仪式。','直面女巫希尔苏塔，终结她的黑暗仪式。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660023,'zhCN','击败守卫通往希尔苏塔道路的巫毒信徒。' FROM `quest_template` WHERE `ID` = 1660023 AND `LogDescription` IN ('击败守卫通往希尔苏塔之路的巫毒信徒。','击败守卫通往希尔苏塔道路的巫毒信徒。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660024,'zhCN','与传承者联盟营地的里斯凯尔·凯恩交谈。' FROM `quest_template` WHERE `ID` = 1660024 AND `LogDescription` IN ('与遗产联盟营地的里斯塞尔·该隐交谈。','与传承者联盟营地的里斯凯尔·凯恩交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660025,'zhCN','在凯恩家族墓穴中净化里斯凯尔已故亲属的遗骸，将他们的灵魂送回来世。' FROM `quest_template` WHERE `ID` = 1660025 AND `LogDescription` IN ('净化该隐家族墓穴中里斯塞尔已故亲属的遗骸，将他们的灵魂送回彼岸。','在凯恩家族墓穴中净化里斯凯尔已故亲属的遗骸，将他们的灵魂送回来世。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660026,'zhCN','取回庄园管家、女仆和马厩管理员持有的钥匙碎片。' FROM `quest_template` WHERE `ID` = 1660026 AND `LogDescription` IN ('取回庄园总管、女仆和兽栏管理员所持的钥匙碎片。','取回庄园管家、女仆和马厩管理员持有的钥匙碎片。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660027,'zhCN','使用钥匙进入地下室，击败其中的生物。' FROM `quest_template` WHERE `ID` = 1660027 AND `LogDescription` IN ('用钥匙进入地下室，击败里面的生物。','使用钥匙进入地下室，击败其中的生物。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660028,'zhCN','探索凯恩家族庄园，找回剩余贵重物品交给斯瑞斯。' FROM `quest_template` WHERE `ID` = 1660028 AND `LogDescription` IN ('探索该隐家族庄园，回收所有残留的贵重物品。然后把它们带给斯里斯。','探索凯恩家族庄园，找回剩余贵重物品交给斯瑞斯。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660029,'zhCN','击杀凯恩庄园中潜行的生物：僵尸、食尸鬼和熊。' FROM `quest_template` WHERE `ID` = 1660029 AND `LogDescription` IN ('杀死在该隐庄园游荡的生物：僵尸、食尸鬼和熊。','击杀凯恩庄园中潜行的生物：僵尸、食尸鬼和熊。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660030,'zhCN','在红云台地击杀七名恐怖图腾掠夺者，取走鬃毛交给红角女士的女主人。' FROM `quest_template` WHERE `ID` = 1660030 AND `LogDescription` IN ('在红云台地杀死七名恐怖图腾掠夺者，取下他们的鬃毛作为凭证，交给红角女士的女主人。','在红云台地击杀七名恐怖图腾掠夺者，取走鬃毛交给红角女士的女主人。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660031,'zhCN','沿着恐怖图腾山道前往硬水盆地，向先知纳修尔展示莫里加虚蹄的戒指。' FROM `quest_template` WHERE `ID` = 1660031 AND `LogDescription` IN ('沿着恐怖图腾山径前往硬盆地，把莫里加·空蹄的戒指给贤者纳乔尔看。','沿着恐怖图腾山道前往硬水盆地，向先知纳修尔展示莫里加虚蹄的戒指。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660032,'zhCN','收集三根图腾战士的护甲碎片和身份坠饰以完成伪装。' FROM `quest_template` WHERE `ID` = 1660032 AND `LogDescription` IN ('收集三图腾战士的盔甲碎片和身份吊坠，以完成你的伪装。','收集三根图腾战士的护甲碎片和身份坠饰以完成伪装。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660033,'zhCN','准备好伪装时与诺乔尔交谈，潜入三根图腾击杀马尔戈姆·空蹄。' FROM `quest_template` WHERE `ID` = 1660033 AND `LogDescription` IN ('当你准备好接受伪装时与纳乔尔交谈，然后潜入三图腾并杀死马尔戈姆·空蹄。','准备好伪装时与诺乔尔交谈，潜入三根图腾击杀马尔戈姆·空蹄。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660034,'zhCN','将大鬣狗的祝福引导入村庄图腾，击败守护之灵。' FROM `quest_template` WHERE `ID` = 1660034 AND `LogDescription` IN ('将大鬣狗的祝福引导注入村庄图腾，并击败守护它们的守卫之灵。','将大鬣狗的祝福引导入村庄图腾，击败守护之灵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660035,'zhCN','沿山道收集骨头，在硬水盆地的大鬣狗祭坛处供奉。' FROM `quest_template` WHERE `ID` = 1660035 AND `LogDescription` IN ('沿着山径收集骨头，并在硬盆地的大鬣狗祭坛上献上。','沿山道收集骨头，在硬水盆地的大鬣狗祭坛处供奉。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660036,'zhCN','从影泉的鱼人先知处收集三个预言家神谕宝珠。' FROM `quest_template` WHERE `ID` = 1660036 AND `LogDescription` IN ('从影井泉游荡的鱼人先知身上收集三个先知神谕宝珠。','从影泉的鱼人先知处收集三个预言家神谕宝珠。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660037,'zhCN','摧毁泽布戈罗周围会说话的提基面具。' FROM `quest_template` WHERE `ID` = 1660037 AND `LogDescription` IN ('摧毁泽布戈罗周围的会说话的提基面具。','摧毁泽布戈罗周围会说话的提基面具。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660038,'zhCN','在秘密审判官地牢击败被诅咒的审查官。' FROM `quest_template` WHERE `ID` = 1660038 AND `LogDescription` IN ('在秘密审判地下城中击败被诅咒的审查官。','在秘密审判官地牢击败被诅咒的审查官。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660039,'zhCN','在辉光镇击败陛下右手。' FROM `quest_template` WHERE `ID` = 1660039 AND `LogDescription` IN ('在辐射镇击败陛下的右手。','在辉光镇击败陛下右手。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660040,'zhCN','在月光藏骨堂击败腐烂血肉之子。' FROM `quest_template` WHERE `ID` = 1660040 AND `LogDescription` IN ('击败月光藏骨堂中的腐烂血肉滋生体。','在月光藏骨堂击败腐烂血肉之子。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660042,'zhCN','在庄园后击败凯恩家族的猎犬。' FROM `quest_template` WHERE `ID` = 1660042 AND `LogDescription` IN ('击败庄园后方的该隐家族猎犬。','在庄园后击败凯恩家族的猎犬。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660050,'zhCN','与布瑞尔的药剂师弗雷默交谈。' FROM `quest_template` WHERE `ID` = 1660050 AND `LogDescription` IN ('与布瑞尔的药剂师弗莱默交谈。','与布瑞尔的药剂师弗雷默交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660052,'zhCN','找到沿明镜湖岸固守的被遗忘者叛军并镇压。' FROM `quest_template` WHERE `ID` = 1660052 AND `LogDescription` IN ('找到盘踞在明水湖岸边的被遗忘者叛军，并将他们消灭。','找到沿明镜湖岸固守的被遗忘者叛军并镇压。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660053,'zhCN','找到血色十字军营地并镇压其特工。' FROM `quest_template` WHERE `ID` = 1660053 AND `LogDescription` IN ('找到血色十字军营地，并消灭他们的特工。','找到血色十字军营地并镇压其特工。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660055,'zhCN','在闪金镇找到比安卡的女仆杜尔西尼亚。' FROM `quest_template` WHERE `ID` = 1660055 AND `LogDescription` IN ('在闪金镇找到比安卡的女仆杜尔西内娅。','在闪金镇找到比安卡的女仆杜尔西尼亚。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660056,'zhCN','在闪金镇市场购买药水原料：艾尔格里斯花瓣、丹卡赞烈酒浓缩液、南瓜汁和鱼人眼球。' FROM `quest_template` WHERE `ID` = 1660056 AND `LogDescription` IN ('在闪金镇市场购买药水材料：艾尔格里斯花瓣、丹卡兹烈酒浓缩液、南瓜汁和鱼人眼球。','在闪金镇市场购买药水原料：艾尔格里斯花瓣、丹卡赞烈酒浓缩液、南瓜汁和鱼人眼球。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660057,'zhCN','检查阿尔迪亚·克莱恩指责为诅咒阿格利亚·斯帕达女士的破碎镜子碎片。' FROM `quest_template` WHERE `ID` = 1660057 AND `LogDescription` IN ('检查阿尔迪亚·克雷扬认为诅咒阿格丽亚·斯帕达女士的破碎镜片。','检查阿尔迪亚·克莱恩指责为诅咒阿格利亚·斯帕达女士的破碎镜子碎片。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660059,'zhCN','从闪金镇周围的农场收集甜瓜、南瓜和苹果。然后交给难民领袖埃尔多·汉默。' FROM `quest_template` WHERE `ID` = 1660059 AND `LogDescription` IN ('从闪金镇周围的农场收集瓜果、南瓜和苹果。然后将它们交给难民领袖埃尔多·锤子。','从闪金镇周围的农场收集甜瓜、南瓜和苹果。然后交给难民领袖埃尔多·汉默。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660061,'zhCN','与剃刀岭的卡拉加尔交谈。' FROM `quest_template` WHERE `ID` = 1660061 AND `LogDescription` IN ('与剃刀岭的卡拉加交谈。','与剃刀岭的卡拉加尔交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660062,'zhCN','在杜隆塔尔海岸的裂 ruin 洞穴中击败十名娜迦。' FROM `quest_template` WHERE `ID` = 1660062 AND `LogDescription` IN ('在杜隆塔尔海岸的裂痕洞穴中击败纳迦。','在杜隆塔尔海岸的裂 ruin 洞穴中击败十名娜迦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660063,'zhCN','从杜隆塔尔的裂 ruin 洞穴废墟中回收远古精灵遗物和神器。' FROM `quest_template` WHERE `ID` = 1660063 AND `LogDescription` IN ('从杜隆塔尔裂痕洞穴的废墟中找回上古精灵遗物。','从杜隆塔尔的裂 ruin 洞穴废墟中回收远古精灵遗物和神器。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660064,'zhCN','用剃刀岭外的水池中的水装满水罐，然后给矿坑苦工喝水。' FROM `quest_template` WHERE `ID` = 1660064 AND `LogDescription` IN ('用水罐从剃刀岭外的水池取水，然后给矿洞里的苦工喝。','用剃刀岭外的水池中的水装满水罐，然后给矿坑苦工喝水。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660066,'zhCN','与鸢尾庇护所山顶的阿姆斯·灰眼交谈。' FROM `quest_template` WHERE `ID` = 1660066 AND `LogDescription` IN ('与艾里斯圣所山顶的灰眼阿穆斯交谈。','与鸢尾庇护所山顶的阿姆斯·灰眼交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660067,'zhCN','用鸢尾花圣地的祝福之水装满双耳瓶，带给血蹄村的先知穆德伦。' FROM `quest_template` WHERE `ID` = 1660067 AND `LogDescription` IN ('用艾里斯圣所的祝福之水装满双耳瓶，并把它带到血蹄村的贤者穆德伦那里。','用鸢尾花圣地的祝福之水装满双耳瓶，带给血蹄村的先知穆德伦。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660068,'zhCN','引导祝福削弱在阿尔敦诺小屋周围徘徊的火元素。' FROM `quest_template` WHERE `ID` = 1660068 AND `LogDescription` IN ('引导祝福来削弱在阿尔杜诺小屋周围游荡的火元素，并将它们驱逐回元素位面。','引导祝福削弱在阿尔敦诺小屋周围徘徊的火元素。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660069,'zhCN','为先祖埃姆尼尔的祭坛获取熏香，需要草原鼠尾草和科多兽脂。' FROM `quest_template` WHERE `ID` = 1660069 AND `LogDescription` IN ('为女先祖埃姆尼尔的祭坛获取熏香。你需要草原鼠尾草和科多兽油脂。','为先祖埃姆尼尔的祭坛获取熏香，需要草原鼠尾草和科多兽脂。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660071,'zhCN','与多兰纳尔的塔隆凯·迅根交谈。' FROM `quest_template` WHERE `ID` = 1660071 AND `LogDescription` IN ('与多兰纳尔的塔隆凯·捷根交谈。','与多兰纳尔的塔隆凯·迅根交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660072,'zhCN','与瑟伦迪翁庇护所的哨兵交谈，发起决斗以协助训练。' FROM `quest_template` WHERE `ID` = 1660072 AND `LogDescription` IN ('与瑟伦-迪翁圣所的哨兵交谈，挑战他们进行决斗以协助他们的训练。','与瑟伦迪翁庇护所的哨兵交谈，发起决斗以协助训练。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660073,'zhCN','摧毁多兰纳尔附近瑟伦迪翁庇护所周围的秃鹫蛋。' FROM `quest_template` WHERE `ID` = 1660073 AND `LogDescription` IN ('摧毁多兰纳尔附近瑟伦-迪翁圣所周围的秃鹫蛋。','摧毁多兰纳尔附近瑟伦迪翁庇护所周围的秃鹫蛋。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660074,'zhCN','进入多兰纳尔附近的泰达希尔树皮，击败深处的白蚁。' FROM `quest_template` WHERE `ID` = 1660074 AND `LogDescription` IN ('进入多兰纳尔附近泰达希尔的树皮，击败在深处肆虐的白蚁。','进入多兰纳尔附近的泰达希尔树皮，击败深处的白蚁。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660076,'zhCN','与卡拉诺斯的雷酒酿造厂的艾玛·雷酒交谈。' FROM `quest_template` WHERE `ID` = 1660076 AND `LogDescription` IN ('在卡拉诺斯的雷酒酿酒厂与艾玛·雷酒交谈。','与卡拉诺斯的雷酒酿造厂的艾玛·雷酒交谈。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660078,'zhCN','击败堵塞卡拉诺斯隧道的故障自动装置，从它们的残骸中回收可用的机械零件。' FROM `quest_template` WHERE `ID` = 1660078 AND `LogDescription` IN ('击败堵塞卡拉诺斯隧道的失控自动机，并从它们的残骸中取回可重复使用的机械零件。','击败堵塞卡拉诺斯隧道的故障自动装置，从它们的残骸中回收可用的机械零件。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660079,'zhCN','在卡拉诺斯上方的山脊上用训练目标测试戈尔南的火枪和弹药。' FROM `quest_template` WHERE `ID` = 1660079 AND `LogDescription` IN ('在卡拉诺斯上方山脊上的练习靶上测试戈纳恩的大口径枪和弹药。','在卡拉诺斯上方的山脊上用训练目标测试戈尔南的火枪和弹药。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660081,'zhCN','在普通难度下击杀审判官忏悔者康拉德。' FROM `quest_template` WHERE `ID` = 1660081 AND `LogDescription` IN ('在普通难度下杀死审判忏悔者康拉德。','在普通难度下击杀审判官忏悔者康拉德。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660082,'zhCN','在普通难度下击杀审判之 vault 中的亡灵。' FROM `quest_template` WHERE `ID` = 1660082 AND `LogDescription` IN ('在普通难度下杀死居住在审判地窖中的亡灵。','在普通难度下击杀审判之 vault 中的亡灵。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660083,'zhCN','在普通难度下击败亡灵巨魔兽尔津。' FROM `quest_template` WHERE `ID` = 1660083 AND `LogDescription` IN ('在普通难度下击败沃尔辛，那个可怕的亡灵巨魔。','在普通难度下击败亡灵巨魔兽尔津。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660084,'zhCN','在普通难度下击败通往彼岸之路上的蝙蝠、蜘蛛和嘶嘶者。' FROM `quest_template` WHERE `ID` = 1660084 AND `LogDescription` IN ('在普通难度下击败通往彼界之路上的蝙蝠、蜘蛛和嘶嘶者。','在普通难度下击败通往彼岸之路上的蝙蝠、蜘蛛和嘶嘶者。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660085,'zhCN','与萨里尔·翼击交谈，将妹妹艾丽德娜的坠饰交给他。' FROM `quest_template` WHERE `ID` = 1660085 AND `LogDescription` IN ('与塔里尔·翼击交谈，把他妹妹艾莉德娜的吊坠交给他。','与萨里尔·翼击交谈，将妹妹艾丽德娜的坠饰交给他。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1660088,'zhCN','组建一支由五名冒险者组成的完整队伍，深入危险的审判之 vault，在普通难度下击败欺诈者的化身。' FROM `quest_template` WHERE `ID` = 1660088 AND `LogDescription` IN ('组建一支五名冒险者的完整队伍，深入危险的审判地窖，并在普通难度下击败欺诈者的存在。','组建一支由五名冒险者组成的完整队伍，深入危险的审判之 vault，在普通难度下击败欺诈者的化身。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903513,'zhCN','从邮件中获取你的神秘附魔用品。使用神秘祭坛重新附魔,右键单击召唤祭坛后,将破烂的神秘卷轴或任何稀有装备放置在插槽中,然后选择“重铸”. ' FROM `quest_template` WHERE `ID` = 1903513 AND `LogDescription` IN ('- 通过击败敌人或与其他玩家交易获得一个神秘附魔卷轴。  - 与你的主城中或世界中发现的神秘附魔祭坛互动，并选择附魔卷轴标签页。  - 激活一个神秘卷轴并将其应用到一个激活附魔槽位。','从邮件中获取你的神秘附魔用品。使用神秘祭坛重新附魔,右键单击召唤祭坛后,将破烂的神秘卷轴或任何稀有装备放置在插槽中,然后选择“重铸”. ')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903521,'zhCN','与奥格瑞玛的High Overlord Saurfang交谈.' FROM `quest_template` WHERE `ID` = 1903521 AND `LogDescription` IN ('与奥格瑞玛的至高督军萨鲁法尔交谈。','与奥格瑞玛的High Overlord Saurfang交谈.')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903522,'zhCN','在暴风城中与tephanie Turner 交谈.' FROM `quest_template` WHERE `ID` = 1903522 AND `LogDescription` IN ('与暴风城的 斯蒂芬妮·特纳 交谈。','在暴风城中与tephanie Turner 交谈.')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903540,'zhCN','拜访在小地图上黄色？的旅店老板,你可以按M键打开地图。' FROM `quest_template` WHERE `ID` = 1903540 AND `LogDescription` IN ('拜访最近的旅店老板以设置你的炉石。','拜访在小地图上黄色？的旅店老板,你可以按M键打开地图。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903542,'zhCN','拜访初级工匠之书（Beginner''s Book of Artisans）,学习一项专业。你可以在旅店外找到他们。' FROM `quest_template` WHERE `ID` = 1903542 AND `LogDescription` IN ('拜访工匠初学者之书并学习一个专业。','拜访初级工匠之书（Beginner''s Book of Artisans）,学习一项专业。你可以在旅店外找到他们。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903546,'zhCN','和飞行管理员对话并飞往十字路口（Crossroads）。' FROM `quest_template` WHERE `ID` = 1903546 AND `LogDescription` IN ('与奥格瑞玛银行旁塔楼顶部的飞行管理员 多拉斯 交谈。','和飞行管理员对话并飞往十字路口（Crossroads）。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903553,'zhCN','通过按下I键来打开地下城查找器,也可以在你的动作条上找到一只绿色眼睛,选择一个地下城并点击寻找队伍。' FROM `quest_template` WHERE `ID` = 1903553 AND `LogDescription` IN ('打开地下城查找器（快捷键 i），选择你的职责，然后点击寻找队伍。','通过按下I键来打开地下城查找器,也可以在你的动作条上找到一只绿色眼睛,选择一个地下城并点击寻找队伍。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903600,'zhCN','完成任何每日任务板上的任务' FROM `quest_template` WHERE `ID` = 1903600 AND `LogDescription` IN ('完成任意每日召唤板任务','完成任何每日任务板上的任务')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903601,'zhCN','与PvP进度商人交谈' FROM `quest_template` WHERE `ID` = 1903601 AND `LogDescription` IN ('与 PvP 进阶商人交谈','与PvP进度商人交谈')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 1903604,'zhCN','与PvP进度商人交谈' FROM `quest_template` WHERE `ID` = 1903604 AND `LogDescription` IN ('与 PvP 进阶商人交谈','与PvP进度商人交谈')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420430,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420430 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420431,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420431 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420432,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420432 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420433,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420433 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420434,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420434 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420435,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420435 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420436,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420436 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420437,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420437 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420438,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420438 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);
DELETE FROM `quest_template_locale` WHERE 1 = 0;
INSERT INTO `quest_template_locale` (`ID`,`locale`,`Objectives`)
SELECT 4420439,'zhCN','领取你的第一只坐骑。' FROM `quest_template` WHERE `ID` = 4420439 AND `LogDescription` IN ('学习如何骑乘并领取你的第一匹坐骑。','领取你的第一只坐骑。')
ON DUPLICATE KEY UPDATE `Objectives` = VALUES(`Objectives`);

UPDATE `quest_template` SET `LogDescription` = '与坎瑞萨德交谈，回复你的天赋、武器、与坐骑。' WHERE `ID` = 1 AND `LogDescription` = '与坎瑞萨德交谈，恢复你的天赋、武器、与坐骑。';
UPDATE `quest_template` SET `LogDescription` = '哨兵岭的格里安·斯托曼要求你杀死15名迪菲亚捕兽者和15名迪菲亚走私者，然后回去向他报告。' WHERE `ID` = 12 AND `LogDescription` = '哨兵岭的格里安·斯托曼要求你消灭15名迪菲亚捕兽者和15名迪菲亚走私者，然后回去向他报告。';
UPDATE `quest_template` SET `LogDescription` = '哨兵岭的格里安·斯托曼要求你杀死15名迪菲亚抢劫者和15名迪菲亚强夺者，然后回去向他报告。' WHERE `ID` = 13 AND `LogDescription` = '哨兵岭的格里安·斯托曼要求你消灭15名迪菲亚抢劫者和15名迪菲亚强夺者，然后回去向他报告。';
UPDATE `quest_template` SET `LogDescription` = '哨兵岭的格里安·斯托曼要求你杀死15个迪菲亚路霸、5个迪菲亚巡路者和5个迪菲亚拳匪，然后回去向他报告。' WHERE `ID` = 14 AND `LogDescription` = '哨兵岭的格里安·斯托曼要求你消灭15个迪菲亚路霸、5个迪菲亚巡路者和5个迪菲亚拳匪，然后回去向他报告。';
UPDATE `quest_template` SET `LogDescription` = '将萨杜布拉的头颅交给灰谷碎木哨岗的塞娜尼·雷心。' WHERE `ID` = 24 AND `LogDescription` = '将萨杜布拉的头颅交给灰谷碎木哨岗的的塞娜尼·雷心。';
UPDATE `quest_template` SET `LogDescription` = '给北郡修道院外的伊根·派特斯金纳带回8块硬狼肉。' WHERE `ID` = 33 AND `LogDescription` = '将8块硬狼肉带给北郡修道院外的伊根·皮剥者。';
UPDATE `quest_template` SET `LogDescription` = '杀掉10只赤脊山蛮兵和8只赤脊山秘法师，然后向弗纳·奥斯古覆命。' WHERE `ID` = 124 AND `LogDescription` = '杀掉10只赤脊山蛮兵和8只赤脊山秘法师，然后向弗纳·奥斯古复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死15名黑石勇士，并向湖畔镇的卫兵豪维覆命。' WHERE `ID` = 128 AND `LogDescription` = '杀死15名黑石勇士，并向湖畔镇的卫兵豪维复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死加塞尔佐格并把他的头颅割下，向湖畔镇的所罗门镇长覆命。' WHERE `ID` = 169 AND `LogDescription` = '杀死加塞尔佐格并把他的头颅割下，向湖畔镇的所罗门镇长复命。';
UPDATE `quest_template` SET `LogDescription` = '巴尔林·霜锤让你去杀死6个石颚穴居人和6个壮实的石颚怪。' WHERE `ID` = 170 AND `LogDescription` = '巴尔林·霜锤让你去杀死6个石腭穴居人和6个壮实的石腭穴居人。';
UPDATE `quest_template` SET `LogDescription` = '杀死范高雷并将他的手掌割下，向湖畔镇的所罗门镇长覆命。' WHERE `ID` = 180 AND `LogDescription` = '杀死范高雷并将他的手掌割下，向湖畔镇的所罗门镇长复命。';
UPDATE `quest_template` SET `LogDescription` = '赫米特·奈辛瓦里二世要求你杀死10只荆棘谷迅猛龙。' WHERE `ID` = 194 AND `LogDescription` = '赫米特·奈辛瓦里要求你杀死10只荆棘谷迅猛龙。';
UPDATE `quest_template` SET `LogDescription` = '赫米特·奈辛瓦里二世要求你杀死10只鞭尾迅猛龙。' WHERE `ID` = 195 AND `LogDescription` = '赫米特·奈辛瓦里要求你杀死10只鞭尾迅猛龙。';
UPDATE `quest_template` SET `LogDescription` = '赫米特·奈辛瓦里二世要求你杀死10只丛林捕猎者。' WHERE `ID` = 196 AND `LogDescription` = '赫米特·奈辛瓦里要求你杀死10只丛林捕猎者。';
UPDATE `quest_template` SET `LogDescription` = '赫米特·奈辛瓦里二世要求你杀死荆棘谷中最危险最狡猾的迅猛龙泰希斯。' WHERE `ID` = 197 AND `LogDescription` = '赫米特·奈辛瓦里要求你杀死荆棘谷中最危险最狡猾的迅猛龙泰希斯。';
UPDATE `quest_template` SET `LogDescription` = '杀死15名库尔森丛林战士，然后向反抗军营地的尤瓦中士覆命。' WHERE `ID` = 203 AND `LogDescription` = '杀死15名库尔森丛林战士，然后向反抗军营地的尤瓦中士复命。';
UPDATE `quest_template` SET `LogDescription` = '赫米特·奈辛瓦里二世要求你将虎王邦加拉什的头带回来给他。' WHERE `ID` = 208 AND `LogDescription` = '赫米特·奈辛瓦里要求你将虎王邦加拉什的头带回来给他。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个蓟皮复仇者和8个蓟皮萨满祭司。他们大部分都位于佐拉姆海岸东部的蓟皮村里。任务完成后回到灰谷佐拉姆加前哨站的卡拉恩·阿玛卡那里覆命。' WHERE `ID` = 216 AND `LogDescription` = '杀死8个蓟皮复仇者和8个蓟皮萨满祭司。他们大部分都位于佐拉姆海岸东部的蓟皮村里。任务完成后回到灰谷佐拉姆加前哨站的卡拉恩·阿玛卡那里复命。';
UPDATE `quest_template` SET `LogDescription` = '把这一摞信件送给塔林·锐眼。' WHERE `ID` = 233 AND `LogDescription` = '把这一摞信件送给寒脊山谷的塔林·锐眼。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个混血赤脊山豺狼人和6个赤脊山偷猎者，然后向湖畔镇的菲尔顿副队长覆命。' WHERE `ID` = 246 AND `LogDescription` = '杀死10个混血赤脊山豺狼人和6个赤脊山偷猎者，然后向湖畔镇的菲尔顿副队长复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉30个亡灵劫掠者，然后向尼耶尔前哨站的安东修士覆命。' WHERE `ID` = 261 AND `LogDescription` = '杀掉30个亡灵劫掠者，然后向尼耶尔前哨站的安东修士复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8只沼泽爬行者，然后向湿地的绿色守卫者雷希耶尔覆命。' WHERE `ID` = 275 AND `LogDescription` = '杀死8只沼泽爬行者，然后向湿地的绿色守卫者雷希耶尔复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死15名藓皮豺狼人和10名混血藓皮豺狼人，然后向湿地的绿色守卫者雷希耶尔覆命。' WHERE `ID` = 276 AND `LogDescription` = '杀死15名藓皮豺狼人和10名混血藓皮豺狼人，然后向湿地的绿色守卫者雷希耶尔复命。';
UPDATE `quest_template` SET `LogDescription` = '奥莫尔·铁衣要求你杀死10只杂斑刺喉龙和10只杂斑锯齿龙，然后回到维尔加挖掘场向他覆命。' WHERE `ID` = 295 AND `LogDescription` = '奥莫尔·铁衣要求你杀死10只杂斑刺喉龙和10只杂斑锯齿龙，然后回到维尔加挖掘场向他复命。';
UPDATE `quest_template` SET `LogDescription` = '维尔加挖掘场的奥莫尔·铁衣要求你杀死萨尔图斯，并在任务完成之后带着它的一只爪子向他覆命。' WHERE `ID` = 296 AND `LogDescription` = '维尔加挖掘场的奥莫尔·铁衣要求你杀死萨尔图斯，并在任务完成之后带着它的一只爪子向他复命。';
UPDATE `quest_template` SET `LogDescription` = '把麦琳的信件交给塔雷尔·石纹覆命。' WHERE `ID` = 306 AND `LogDescription` = '把麦琳的信件交给塔雷尔·石纹复命。';
UPDATE `quest_template` SET `LogDescription` = '到银泉矿洞去收集4套矿工装备，然后向巡山人卡尔·雷矛覆命。' WHERE `ID` = 307 AND `LogDescription` = '到银泉矿洞去收集4套矿工装备，然后向巡山人卡尔·雷矛复命。';
UPDATE `quest_template` SET `LogDescription` = '现在你已经得到了强大的武器，去向暮色森林的斯温覆命吧。' WHERE `ID` = 325 AND `LogDescription` = '现在你已经得到了强大的武器，去向暮色森林的斯温复命吧。';
UPDATE `quest_template` SET `LogDescription` = '在古博拉采掘场里替工头乔尼·石眉杀死6个石颚击颅者。' WHERE `ID` = 432 AND `LogDescription` = '在古博拉采掘场里替工头乔尼·石眉杀死6个石腭击颅者。';
UPDATE `quest_template` SET `LogDescription` = '在古博拉采掘场里替参议员梅尔·圣石杀死10个石颚断骨者。' WHERE `ID` = 433 AND `LogDescription` = '在古博拉采掘场里替参议员梅尔·圣石杀死10个石腭断骨者。';
UPDATE `quest_template` SET `LogDescription` = '向瑟伯切尔的高级执行官哈德瑞克覆命。' WHERE `ID` = 448 AND `LogDescription` = '向瑟伯切尔的高级执行官哈德瑞克复命。';
UPDATE `quest_template` SET `LogDescription` = '找回四件唤醒圣物，把它们交给多兰纳尔的阿斯瑞达斯·熊皮。' WHERE `ID` = 483 AND `LogDescription` = '寻回四件唤醒圣物,把它们带给多兰纳尔的阿斯瑞达斯·熊皮。';
UPDATE `quest_template` SET `LogDescription` = '到塞拉摩去，为你看护的孩子拿到一份珍娜．普劳德摩尔的亲笔签名。' WHERE `ID` = 558 AND `LogDescription` = '到塞拉摩去，为你看护的孩子拿到一份珍娜?普劳德摩尔的亲笔签名。';
UPDATE `quest_template` SET `LogDescription` = '杀掉10名库尔森特种兵和6名库尔森精神医师。$B$B然后向反抗军营地的多伦上尉覆命。' WHERE `ID` = 574 AND `LogDescription` = '杀掉10名库尔森特种兵和6名库尔森精神医师。$B$B然后向反抗军营地的多伦上尉复命。';
UPDATE `quest_template` SET `LogDescription` = '与赫米特·奈辛瓦里二世谈一谈。' WHERE `ID` = 583 AND `LogDescription` = '与赫米特·奈辛瓦里谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '给藏宝海湾的“病鬼”菲利普带回5块薄雾谷猩猩的内脏。' WHERE `ID` = 606 AND `LogDescription` = '给藏宝海湾的“病鬼”菲利普带回5块迷雾谷猩猩的内脏。';
UPDATE `quest_template` SET `LogDescription` = '给塞拉摩的海盗格罗伊带去一束海蛇草。' WHERE `ID` = 623 AND `LogDescription` = '给塞拉摩的水手格罗伊带去一束海蛇草。';
UPDATE `quest_template` SET `LogDescription` = '找到密斯赖尔水晶裂片。' WHERE `ID` = 636 AND `LogDescription` = '找到密斯莱尔水晶碎块。';
UPDATE `quest_template` SET `LogDescription` = '护送OOX-17/TN到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。' WHERE `ID` = 648 AND `LogDescription` = '将OOX-17/TN护送到热砂港，然后向藏宝海湾的奥格索普·奥布诺提斯报告。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个石拳蛮兵和4个石拳法师，然后向落锤村哨所的杜拉姆法尔覆命。' WHERE `ID` = 678 AND `LogDescription` = '杀死10个石拳蛮兵和4个石拳法师，然后向落锤村哨所的杜拉姆法尔复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死7个石拳萨满祭司和3个石拳领主，然后向落锤村哨所的杜拉姆法尔覆命。' WHERE `ID` = 679 AND `LogDescription` = '杀死7个石拳萨满祭司和3个石拳领主，然后向落锤村哨所的杜拉姆法尔复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉6个辛迪加雇佣兵和10个辛迪加路霸，然后回到避难谷地去向尼艾丝队长覆命。' WHERE `ID` = 681 AND `LogDescription` = '杀掉6个辛迪加雇佣兵和10个辛迪加路霸，然后回到避难谷地去向尼艾丝队长复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向贝恩·血蹄覆命。' WHERE `ID` = 745 AND `LogDescription` = '杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向贝恩·血蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个库尔提拉斯水手和8个库尔提拉斯水兵，再把本尼迪克上尉干掉，然后回剃刀岭向加索克覆命。' WHERE `ID` = 784 AND `LogDescription` = '杀死10个库尔提拉斯水手和8个库尔提拉斯水兵，再把本尼迪克上尉干掉，然后回剃刀岭向加索克复命。';
UPDATE `quest_template` SET `LogDescription` = '与高内克谈一谈。卡尔图克在你的地图上标出了他的位置，并告诉你高内克居住在西边的大兽穴中。' WHERE `ID` = 787 AND `LogDescription` = '向大兽穴里的高内克报到。';
UPDATE `quest_template` SET `LogDescription` = '把普罗德摩尔将军的命令交给奥格瑞玛城中的沃金，他就在萨尔的大厅里。' WHERE `ID` = 831 AND `LogDescription` = '把普罗德摩尔将军的命令交给奥格瑞玛城中的纳兹格雷尔，他就在萨尔的大厅里。';
UPDATE `quest_template` SET `LogDescription` = '护送OOX-09/HL到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。' WHERE `ID` = 836 AND `LogDescription` = '将OOX-09/HL护送到被遗忘的海岸上的码头，然后向藏宝海湾的奥格索普·奥布诺提斯报告。';
UPDATE `quest_template` SET `LogDescription` = '在钢鬃野猪人的营地里杀掉8个寻水者、8个织棘者和3个猎手，然后向十字路口的索克覆命。' WHERE `ID` = 871 AND `LogDescription` = '在钢鬃野猪人的营地里杀掉8个寻水者、8个织棘者和3个猎手，然后向十字路口的索克复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉6个刺背寻水者、12个刺背织棘者和12个刺背地卜师，然后到陶拉祖营地的碎牙那里覆命。' WHERE `ID` = 878 AND `LogDescription` = '杀掉6个刺背寻水者、12个刺背织棘者和12个刺背地卜师，然后到陶拉祖营地的碎牙那里复命。';
UPDATE `quest_template` SET `LogDescription` = '取一块有瑕疵的能量石。在能量石失去魔法之前把它带到火焰祭坛去，然后向雅克塞罗斯覆命。' WHERE `ID` = 924 AND `LogDescription` = '取一块有瑕疵的能量石。在能量石失去魔法之前把它带到火焰祭坛去，然后向雅克塞罗斯复命。';
UPDATE `quest_template` SET `LogDescription` = '与雷霆崖长者高地的大德鲁伊哈缪尔·符文图腾谈一谈关于议会号召部落成员探索卡林多大陆的事情。' WHERE `ID` = 1000 AND `LogDescription` = '与雷霆崖长者高地的大德鲁伊哈缪尔·符文图腾谈一谈关于议会号召部落成员探索卡利姆多大陆的事情。';
UPDATE `quest_template` SET `LogDescription` = '杀死这些德鲁伊：坦尼尔·黑木、尤希尔·唤月和玛沃里斯·裂云，然后向慰藉之林中的凯尼斯·静风覆命。' WHERE `ID` = 1012 AND `LogDescription` = '杀死这些德鲁伊：坦尼尔·黑木、尤希尔·唤月和玛沃里斯·裂云，然后向慰藉之林中的凯尼斯·静风复命。';
UPDATE `quest_template` SET `LogDescription` = '与达纳苏斯塞纳里奥区的大德鲁范达尔·鹿盔谈一谈关于议会号召联盟成员探索卡林多大陆的事情。' WHERE `ID` = 1015 AND `LogDescription` = '与达纳苏斯塞纳里奥区的大德鲁范达尔·鹿盔谈一谈关于议会号召联盟成员探索卡利姆多大陆的事情。';
UPDATE `quest_template` SET `LogDescription` = '到狼嚎谷去，研究一下麦尔莎迪丝之书，然后向林歌神殿的哨兵梅丽瑞亚·霜影覆命。' WHERE `ID` = 1022 AND `LogDescription` = '到狼嚎谷去，研究一下麦尔莎迪丝之书，然后向艾森娜神殿的哨兵梅丽瑞亚·霜影复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉污林部族里的1个污林卫兵、2个污林巨熊、10个污林萨满祭司和12个污林战士，然后回到阿斯特兰纳向莱恩·狼行者覆命。' WHERE `ID` = 1025 AND `LogDescription` = '杀掉污林部族里的1个污林卫兵、2个污林巨熊、10个污林萨满祭司和12个污林战士，然后回到阿斯特兰纳向莱恩·狼行者复命。';
UPDATE `quest_template` SET `LogDescription` = '收集16支萨特的角，把它们交给林歌神殿的伊莉亚娜。' WHERE `ID` = 1032 AND `LogDescription` = '收集16支萨特的角，把它们交给艾森娜神殿的伊莉亚娜。';
UPDATE `quest_template` SET `LogDescription` = '杀死兰恩·血牙和4个血牙保镖，然后向密斯特拉湖附近的克罗尔格覆命。' WHERE `ID` = 1045 AND `LogDescription` = '杀死兰恩·血牙和4个血牙保镖，然后向密斯特拉湖附近的克罗格复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死大检察官怀特迈恩，血色十字军指挥官莫格莱尼，十字军的勇士赫洛德和驯犬者洛克希并向南海镇的莱雷恩覆命。' WHERE `ID` = 1053 AND `LogDescription` = '杀死大检察官怀特迈恩，血色十字军指挥官莫格莱尼，十字军的勇士赫洛德和驯犬者洛克希并向南海镇的莱雷恩复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死15个风险投资公司樵夫，然后向石爪山与贫瘠之地交界处的希雷斯·碎石覆命。' WHERE `ID` = 1062 AND `LogDescription` = '杀死15个风险投资公司樵夫，然后向石爪山与贫瘠之地交界处的希雷斯·碎石复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死伐木机XT:4和XT:9，然后向石爪山与贫瘠之地交界处的希雷斯·碎石覆命。' WHERE `ID` = 1068 AND `LogDescription` = '杀死伐木机XT:4和XT:9，然后向石爪山与贫瘠之地交界处的希雷斯·碎石复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉10名风险投资公司樵夫和10名风险投资公司砍树工，然后向石爪山的加克希姆·尘链覆命。' WHERE `ID` = 1071 AND `LogDescription` = '杀掉10名风险投资公司樵夫和10名风险投资公司砍树工，然后向石爪山的加克希姆·尘链复命。';
UPDATE `quest_template` SET `LogDescription` = '向灰谷的哨兵塞恩希尔覆命。' WHERE `ID` = 1082 AND `LogDescription` = '向灰谷的哨兵塞恩希尔复命。';
UPDATE `quest_template` SET `LogDescription` = '把剧毒粮草带到风险投资公司的空港去，然后向药剂师扎玛覆命。' WHERE `ID` = 1086 AND `LogDescription` = '把剧毒粮草带到风险投资公司的空港去，然后向药剂师扎玛复命。';
UPDATE `quest_template` SET `LogDescription` = '在南风村释放8个被折磨的德鲁伊和8个被折磨的哨兵的灵魂，然后向希利苏斯勇士之墓的莱耶·星击覆命。' WHERE `ID` = 1125 AND `LogDescription` = '在南风村释放8个被折磨的德鲁伊和8个被折磨的哨兵的灵魂，然后向希利苏斯勇士之墓的莱耶·星击复命。';
UPDATE `quest_template` SET `LogDescription` = '收集12份赞吉尔的药剂，把它们交给藏宝海湾的克兰克．菲兹巴布。' WHERE `ID` = 1127 AND `LogDescription` = '收集12份赞吉尔的药剂，把它们交给藏宝海湾的克兰克?菲兹巴布。';
UPDATE `quest_template` SET `LogDescription` = '杀掉5只异种搜寻者、5只异种筑巢蝎和5只异种侵略者，然后向千针石林的摩克塔·克林覆命。' WHERE `ID` = 1147 AND `LogDescription` = '杀掉5只异种搜寻者、5只异种筑巢蝎和5只异种侵略者，然后向千针石林的摩克塔·克林复命。';
UPDATE `quest_template` SET `LogDescription` = '将刺脊的剑交给尘泥沼泽的“沼泽之眼”加尔。' WHERE `ID` = 1203 AND `LogDescription` = '给尘泥沼泽的加尔找一把月光剑。';
UPDATE `quest_template` SET `LogDescription` = '把间谍的报告交给塞拉摩的艾登中尉。' WHERE `ID` = 1219 AND `LogDescription` = '把间谍的报告交给塞拉摩的某个上尉。';
UPDATE `quest_template` SET `LogDescription` = '把维米斯的报告带给吉安娜．普罗德摩尔，她在塞拉摩.' WHERE `ID` = 1288 AND `LogDescription` = '把维米斯的报告带给吉安娜?普罗德摩尔，她在塞拉摩.';
UPDATE `quest_template` SET `LogDescription` = '与塞拉摩城堡中的书记员伦德瑞谈一谈。' WHERE `ID` = 1302 AND `LogDescription` = '和塞拉摩的书记员伦德瑞谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '从西部荒野的迪菲亚营地中找回被偷的药剂。' WHERE `ID` = 1313 AND `LogDescription` = '从西部荒野的迪菲亚营地中找回被盗的药水。';
UPDATE `quest_template` SET `LogDescription` = '在玛塞斯特拉废墟外找到哨兵塞莱丝·月刃。' WHERE `ID` = 1314 AND `LogDescription` = '在玛塞斯特拉废墟外寻找哨兵赛莱丝·月刃。';
UPDATE `quest_template` SET `LogDescription` = '在艾瑟雷安让死者安息。' WHERE `ID` = 1315 AND `LogDescription` = '让阿米斯阿兰的亡者安息。';
UPDATE `quest_template` SET `LogDescription` = '消灭主宰之刃中的教徒。' WHERE `ID` = 1316 AND `LogDescription` = '消灭主宰之刃的邪教徒。';
UPDATE `quest_template` SET `LogDescription` = '从暮光信徒和暮光暴徒处收集10份暮光杂记。' WHERE `ID` = 1317 AND `LogDescription` = '从暮光门徒和暮光暴徒身上收集 10 份暮光杂记。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀10只灰熊。' WHERE `ID` = 1327 AND `LogDescription` = '在希尔斯布莱德丘陵杀死10只灰熊。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀10只森林苔行蛛。' WHERE `ID` = 1328 AND `LogDescription` = '在希尔斯布莱德丘陵杀死10只森林苔藓爬行者。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀10只凶暴灰熊。' WHERE `ID` = 1329 AND `LogDescription` = '在希尔斯布莱德丘陵杀死10只凶恶的灰熊。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵为猎人维尔丹杀死10只饥饿的山狮。' WHERE `ID` = 1330 AND `LogDescription` = '在希尔斯布莱德丘陵为猎手维丹杀死10只饥饿的山地狮。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵为猎人维尔丹杀死10只野性山狮。' WHERE `ID` = 1331 AND `LogDescription` = '在希尔斯布莱德丘陵为猎手维丹杀死10只野性山地狮。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀10只巨型苔行蛛。' WHERE `ID` = 1332 AND `LogDescription` = '在希尔斯布莱德丘陵杀死10只巨型苔藓爬行者。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀10只年长灰熊。' WHERE `ID` = 1333 AND `LogDescription` = '在希尔斯布莱德丘陵杀死10只老灰熊。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀10只年长苔行蛛。' WHERE `ID` = 1334 AND `LogDescription` = '在希尔斯布莱德丘陵杀死10只老年苔藓爬行者。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵为猎人维尔丹杀死10只山狮。' WHERE `ID` = 1335 AND `LogDescription` = '在希尔斯布莱德丘陵为猎手维丹杀死10只山地狮。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵北部山区击杀老灰背。' WHERE `ID` = 1336 AND `LogDescription` = '在希尔斯布莱德丘陵北部的群山中杀死老灰背。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵的碧蓝矿脉击杀15名被遗忘者战斗员。' WHERE `ID` = 1337 AND `LogDescription` = '在希尔斯布莱德丘陵的碧蓝矿洞杀死15名被遗忘者战士。';
UPDATE `quest_template` SET `LogDescription` = '克林克需要从湖中残骸里捞出新的炸药外壳。打捞10个外壳并带回来。' WHERE `ID` = 1342 AND `LogDescription` = '克林克需要从湖底残骸里打捞新的炸药外壳。打捞 10 个外壳带回来。';
UPDATE `quest_template` SET `LogDescription` = '在奈杉德农场杀死8个泥鼻豺狼人和5个泥鼻萨满。' WHERE `ID` = 1343 AND `LogDescription` = '在内桑德农庄击杀 8 名泥鼻豺狼人和 5 名泥鼻萨满。';
UPDATE `quest_template` SET `LogDescription` = '杀死5只野生狮鹫、库尔德罗斯和格兰尼斯塔德，它们守卫着敦霍尔德城堡后面通往辛特兰的通道。' WHERE `ID` = 1344 AND `LogDescription` = '击杀守着敦霍尔德城堡后方通往辛特兰山道的 5 只野生狮鹫，以及库德罗斯和格拉尼斯塔德。';
UPDATE `quest_template` SET `LogDescription` = '为西部海岸附近的罗梅诺·利文斯顿收集8朵塔伦贝尔花。' WHERE `ID` = 1345 AND `LogDescription` = '为西部海岸附近的罗梅诺·利文斯顿采集8朵塔伦钟花。';
UPDATE `quest_template` SET `LogDescription` = '与奈杉德农场附近的罗梅诺·利文斯顿交谈。' WHERE `ID` = 1346 AND `LogDescription` = '与内桑德农庄附近的罗梅诺·利文斯顿交谈。';
UPDATE `quest_template` SET `LogDescription` = '从奥特兰克山脉达德雷德羊圈周围的桶里收集8条鲜鱼。' WHERE `ID` = 1347 AND `LogDescription` = '从奥特兰克山脉丹德雷德农场周围的木桶中收集8条鲜鱼。';
UPDATE `quest_template` SET `LogDescription` = '将这捆鲜鱼送到塔伦米尔的西蕾妮娅·菲尼克斯费尔那里。' WHERE `ID` = 1349 AND `LogDescription` = '把一捆鲜鱼送到塔伦米尔的西雷妮娅·菲尼克斯费尔那里。';
UPDATE `quest_template` SET `LogDescription` = '从阿拉希高地的燃烧流放者那里收集8个炽热火花。' WHERE `ID` = 1350 AND `LogDescription` = '在阿拉希高地从燃烧的流放者身上收集8个火焰之魂。';
UPDATE `quest_template` SET `LogDescription` = '与奈杉德农场的朱丽叶·利文斯顿交谈。' WHERE `ID` = 1353 AND `LogDescription` = '与内桑德农庄的朱丽叶·利文斯顿交谈。';
UPDATE `quest_template` SET `LogDescription` = '从斯坦布莱德的辛迪加补给箱中收集3个急救包。' WHERE `ID` = 1354 AND `LogDescription` = '从斯特兰布拉德的辛迪加补给箱中取回3个急救包。';
UPDATE `quest_template` SET `LogDescription` = '将罗梅诺的信送到隐藏的洞穴。' WHERE `ID` = 1356 AND `LogDescription` = '把罗梅诺的信送到隐蔽的洞穴。';
UPDATE `quest_template` SET `LogDescription` = '从碧蓝矿脉收集10块碧蓝银矿，然后返回找朱丽叶·利文斯顿。' WHERE `ID` = 1357 AND `LogDescription` = '从碧蓝矿洞收集10块碧蓝矿银，然后回到朱丽叶·利文斯顿身边。';
UPDATE `quest_template` SET `LogDescription` = '进入塔楼，与顶层的灵魂撕裂者阿斯特丽亚交谈。' WHERE `ID` = 1376 AND `LogDescription` = '进入塔中，在顶层与灵魂切割者阿斯特里娅交谈。';
UPDATE `quest_template` SET `LogDescription` = '与塔内的魔导师晨辉、暗影法师克蕾娜、暗影法师沃曼和贝加蒙特·莱斯特恩交谈。' WHERE `ID` = 1377 AND `LogDescription` = '与塔内的魔导师莫宁莱尔、暗影法师克雷娜、暗影法师沃曼和伯加蒙特·莱斯特恩交谈。';
UPDATE `quest_template` SET `LogDescription` = '再次登上塔楼，告诉灵魂撕裂者阿斯特丽亚你在贝加蒙特·莱斯特恩那里的成功。' WHERE `ID` = 1378 AND `LogDescription` = '再次登上塔顶，向灵魂切割者阿斯特里娅汇报你与伯格蒙特·莱斯特恩的成果。';
UPDATE `quest_template` SET `LogDescription` = '将阿斯特丽亚的报告送到她在幽暗城的秘密联系人那里。' WHERE `ID` = 1379 AND `LogDescription` = '把阿斯特里娅的报告送到她在幽暗城的秘密联络人手中。';
UPDATE `quest_template` SET `LogDescription` = '将朱丽叶的信送到隐藏的洞穴。' WHERE `ID` = 1400 AND `LogDescription` = '把朱丽叶的信送到那个隐蔽的洞穴。';
UPDATE `quest_template` SET `LogDescription` = '杀死罗梅诺·利文斯顿，然后返回找朱丽叶·利文斯顿。' WHERE `ID` = 1401 AND `LogDescription` = '杀死罗梅诺·利文斯顿，然后回到朱丽叶·利文斯顿身边。';
UPDATE `quest_template` SET `LogDescription` = '把尼卡的报告交给斯通纳德的赫格拉姆。' WHERE `ID` = 1420 AND `LogDescription` = '把尼卡的报告带给斯通纳德的赫格拉姆。';
UPDATE `quest_template` SET `LogDescription` = '向坎纳甘·地鸣要另一个大地灵契。' WHERE `ID` = 1463 AND `LogDescription` = '向坎纳甘·地鸣要另一瓶大地灵契。';
UPDATE `quest_template` SET `LogDescription` = '杀掉魔王阿兹雷索克和祖格卡，然后向凄凉之地的塔卡塔·钢刃覆命。' WHERE `ID` = 1488 AND `LogDescription` = '杀掉魔王阿兹雷索克和祖格卡，然后向凄凉之地的塔卡塔·钢刃复命。';
UPDATE `quest_template` SET `LogDescription` = '去加基森的东面杀掉10个废土窃贼和10个废土强盗，然后向总工程师比格维兹覆命。' WHERE `ID` = 1690 AND `LogDescription` = '去加基森的东面杀掉10个废土窃贼和10个废土强盗，然后向总工程师比格维兹复命。';
UPDATE `quest_template` SET `LogDescription` = '找到提尔斯保险箱的解封咒语，然后向提尔斯覆命。' WHERE `ID` = 1950 AND `LogDescription` = '找到提尔斯保险箱的解封咒语，然后向提尔斯复命。';
UPDATE `quest_template` SET `LogDescription` = '去找杜洛塔的洛卡·刃影谈话。' WHERE `ID` = 2000 AND `LogDescription` = '去找杜隆塔尔的洛卡·刃影谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死监督者格里比，把他的哨子交给杜洛塔的洛卡·刃影。' WHERE `ID` = 2018 AND `LogDescription` = '杀死监工格里比，把他的哨子交给杜隆塔尔的洛卡·刃影。';
UPDATE `quest_template` SET `LogDescription` = '向奥格玛暗影裂口的瑟祖克覆命。' WHERE `ID` = 2019 AND `LogDescription` = '向奥格瑞玛暗影裂口的瑟祖克复命。';
UPDATE `quest_template` SET `LogDescription` = '从奥达曼找回项链上的所有三块宝石和能量源，然后把它们交给卡加斯的加卡尔。$B$B红宝石被藏在暗影矮人层层设防的地区。$B$B黄宝石藏在石颚怪活动地区的一个瓮中。$B$B蓝宝石在格瑞姆洛克手中，他是石颚怪的领袖。$B$B能量源可能在奥达曼的某个最强生物的手中。' WHERE `ID` = 2339 AND `LogDescription` = '从奥达曼找回项链上的所有三块宝石和能量源，然后把它们交给卡加斯的加卡尔。$B$B红宝石被藏在暗影矮人层层设防的地区。$B$B黄宝石藏在石腭怪活动地区的一个瓮中。$B$B蓝宝石在格瑞姆洛克手中，他是石腭怪的领袖。$B$B能量源可能在奥达曼的某个最强生物的手中。';
UPDATE `quest_template` SET `LogDescription` = '给道克·米希匹克斯带去一束普通野花、一只铅瓶，一根青铜管，最后还要一卷淡绿色丝线。伊提斯综合症可不会不治而愈，年轻的$g先生:小姐;。' WHERE `ID` = 2609 AND `LogDescription` = '给道克·米希匹克斯带去一束普通野花、一只铅瓶，一根青铜管，最后还要一卷淡绿色丝线。伊提斯综合症可不会不治而愈，年轻的$g先生:小姐。';
UPDATE `quest_template` SET `LogDescription` = '护送OOX-22/FE到安全地点，然后向藏宝海湾的奥格索普·奥布诺提斯回报。' WHERE `ID` = 2767 AND `LogDescription` = '将OOX-22/FE护送到被遗忘的海岸上的码头，然后向藏宝海湾的奥格索普·奥布诺提斯报告。';
UPDATE `quest_template` SET `LogDescription` = '与卡拉诺斯的奥齐·电环谈一谈。' WHERE `ID` = 2927 AND `LogDescription` = '与丹莫罗中卡拉诺斯的奥齐·电环谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与铁炉堡的蒂萨·热炉谈一谈。' WHERE `ID` = 3000 AND `LogDescription` = '和铁炉堡的蒂萨·热炉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '将皱缩头颅交给菲拉斯拉瑞斯小亭的瑟拉希·火刃。' WHERE `ID` = 3121 AND `LogDescription` = '将皱缩的头颅交给菲拉斯的夏拉什·火刃。';
UPDATE `quest_template` SET `LogDescription` = '去杀掉10头铁鬃熊或是长牙奔跑者，然后使用灵魂精华容器捕获它们的灵魂。$B$B将灵魂精华容器和10个野兽灵魂精华交给菲拉斯的巫医尤克里。' WHERE `ID` = 3123 AND `LogDescription` = '到辛特兰去杀掉10头枭兽，然后使用灵魂精华容器捕获它们的灵魂。$B$B将灵魂精华容器和10个枭兽灵魂精华交给菲拉斯的巫医尤克里。';
UPDATE `quest_template` SET `LogDescription` = '到北方去找到被暮光之锤守卫着的神秘的古器，然后把它带到熔渣之池的苏塔纳祭坛上。' WHERE `ID` = 3372 AND `LogDescription` = '到北方去找到被暮光之锤守卫着的神秘的古器。';
UPDATE `quest_template` SET `LogDescription` = '如果你想要对地精工程学有更多了解，就把工程学教材交给塔纳利斯的加基森的尼克斯·斯普克斯宾。' WHERE `ID` = 3633 AND `LogDescription` = '如果你想要对地精工程学有更多了解，就把工程学教材交给加基森的尼克斯·斯普克斯宾。';
UPDATE `quest_template` SET `LogDescription` = '去菲拉斯找格雷甘·山酒。从他那里问到获取视灵药剂的方法，然后向冬泉谷的多诺瓦·雪山覆命。' WHERE `ID` = 3909 AND `LogDescription` = '去菲拉斯找格雷甘·山酒。从他那里问到获取视灵药剂的方法，然后向冬泉谷的多诺瓦·雪山复命。';
UPDATE `quest_template` SET `LogDescription` = '到黑石深渊去消灭那些邪恶的侵略者！$B$B军官高图斯要你去杀死15个铁怒卫士、10个铁怒狱卒和5个铁怒步兵。完成任务之后回去向他覆命。' WHERE `ID` = 4081 AND `LogDescription` = '到黑石深渊去消灭那些邪恶的侵略者！$B$B军官高图斯要你去杀死15个铁怒卫士、10个铁怒狱卒和5个铁怒步兵。完成任务之后回去向他复命。';
UPDATE `quest_template` SET `LogDescription` = '到黑石深渊去消灭那些邪恶的侵略者！$B$B高图斯军阀要你杀死10个铁怒医师,、10个铁怒士兵和10个铁怒军官。完成任务之后回去向他覆命。' WHERE `ID` = 4082 AND `LogDescription` = '到黑石深渊去消灭那些邪恶的侵略者！$B$B高图斯军阀要你杀死10个铁怒医师,、10个铁怒士兵和10个铁怒军官。完成任务之后回去向他复命。';
UPDATE `quest_template` SET `LogDescription` = '到黑石深渊去杀掉安格弗将军！当任务完成之后向军官高图斯覆命。' WHERE `ID` = 4132 AND `LogDescription` = '到黑石深渊去杀掉安格弗将军！当任务完成之后向军官高图斯复命。';
UPDATE `quest_template` SET `LogDescription` = '收集5份阿塔莱之雾的样本，然后向安戈洛环形山的穆尔金覆命。' WHERE `ID` = 4143 AND `LogDescription` = '收集5份阿塔莱之雾的样本，然后向安戈洛环形山的穆尔金复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉征服者派隆，然后向加琳达覆命。$B$B加琳达告诉过你，派隆守在采矿场中，也许你应该去那里找找。' WHERE `ID` = 4262 AND `LogDescription` = '杀掉征服者派隆，然后向加琳达复命。$B$B加琳达告诉过你，派隆守在采矿场中，也许你应该去那里找找。';
UPDATE `quest_template` SET `LogDescription` = '到黑石深渊去找到20个黑铁挎包。当你完成任务之后，回到奥拉留斯那里覆命。你认为黑石深渊里的黑铁矮人应该会有这些黑铁挎包。' WHERE `ID` = 4286 AND `LogDescription` = '到黑石深渊去找到20个黑铁挎包。当你完成任务之后，回到奥拉留斯那里复命。你认为黑石深渊里的黑铁矮人应该会有这些黑铁挎包。';
UPDATE `quest_template` SET `LogDescription` = '帮助温德索尔元帅拿回他的装备并救出他的朋友。当你成功之后就回去向麦克斯韦尔元帅覆命。' WHERE `ID` = 4322 AND `LogDescription` = '帮助温德索尔元帅拿回他的装备并救出他的朋友。当你成功之后就回去向麦克斯韦尔元帅复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死藏宝海湾的舰队指挥官卡拉·海角和大财主里维加兹，然后回到荆棘谷海边的红雾号上去，向舰队指挥官菲尔拉伦覆命。' WHERE `ID` = 4621 AND `LogDescription` = '杀死藏宝海湾的舰队指挥官卡拉·海角和大财主里维加兹，然后回到荆棘谷海边的红雾号上去，向舰队指挥官菲尔拉伦复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉12个加拉克斥候、10个加拉克争斗者和6个加拉克逐风者，然后向乱风岗的峭壁卫兵图林·长角覆命。' WHERE `ID` = 4841 AND `LogDescription` = '杀掉12个加拉克斥候、10个加拉克争斗者和6个加拉克逐风者，然后向乱风岗的峭壁卫兵图林·长角复命。';
UPDATE `quest_template` SET `LogDescription` = '费伍德森林的艾瑞丹·蓝风要你去杀掉8个碧火唤魔者、8个碧火背叛者、8个碧火欺诈者和萨瓦里克。任务完成之后回到艾瑞丹那里覆命。' WHERE `ID` = 4906 AND `LogDescription` = '费伍德森林的艾瑞丹·蓝风要你去杀掉8个碧火唤魔者、8个碧火背叛者、8个碧火欺诈者和萨瓦里克。任务完成之后回到艾瑞丹那里复命。';
UPDATE `quest_template` SET `LogDescription` = '到黑石塔去消灭指挥官沃恩、欧莫克大王和维姆萨拉克。完成任务之后回到麦克斯韦尔元帅处覆命。' WHERE `ID` = 5081 AND `LogDescription` = '到黑石塔去消灭指挥官沃恩、欧莫克大王和维姆萨拉克。完成任务之后回到麦克斯韦尔元帅处复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉悔恨岭中的10个骷髅剥皮者和10个被奴役的食尸鬼。$B$B然后向西瘟疫之地冰风岗的指挥官阿什拉姆·瓦罗菲斯特覆命。' WHERE `ID` = 5092 AND `LogDescription` = '杀掉悔恨岭中的10个骷髅剥皮者和10个被奴役的食尸鬼。$B$B然后向西瘟疫之地冰风岗的指挥官阿什拉姆·瓦罗菲斯特复命。';
UPDATE `quest_template` SET `LogDescription` = '到黑石塔去杀掉达基萨斯将军，完成任务之后就回到麦克斯韦尔元帅那里覆命。' WHERE `ID` = 5102 AND `LogDescription` = '到黑石塔去杀掉达基萨斯将军，完成任务之后就回到麦克斯韦尔元帅那里复命。';
UPDATE `quest_template` SET `LogDescription` = '到加德纳尔去杀掉4个加德纳尔恶犬、4个加德纳尔守护者、6个加德纳尔精兵和6个加德纳尔祭司，然后向费伍德森林的格雷塔·苔蹄覆命。' WHERE `ID` = 5155 AND `LogDescription` = '到加德纳尔去杀掉4个加德纳尔恶犬、4个加德纳尔守护者、6个加德纳尔精兵和6个加德纳尔祭司，然后向费伍德森林的格雷塔·苔蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉2个热能野兽和2个热能恐兽，并探索碎痕谷。然后查看凹坑中是否仍然充满了堕落的恶臭之水，完成这些任务之后，向费伍德森林中的塔诺恩·红羽覆命。' WHERE `ID` = 5156 AND `LogDescription` = '杀掉2个热能野兽和2个热能恐兽，并探索碎痕谷。然后查看凹坑中是否仍然充满了堕落的恶臭之水，完成这些任务之后，向费伍德森林中的塔诺恩·红羽复命。';
UPDATE `quest_template` SET `LogDescription` = '使用净化过的月亮井水熄灭暗影堡内部的四座火盆的火焰，从而破除其保护效果，然后向翡翠圣地的格雷塔·苔蹄覆命。' WHERE `ID` = 5165 AND `LogDescription` = '使用净化过的月亮井水熄灭暗影堡内部的四座火盆的火焰，从而破除其保护效果，然后向翡翠圣地的格雷塔·苔蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '找到卡林·雷德帕斯。' WHERE `ID` = 5241 AND `LogDescription` = '找到卡林·瑞德巴思。';
UPDATE `quest_template` SET `LogDescription` = '到北方的斯坦索姆去，寻找散落在城市中的补给箱，并收集5瓶斯坦索姆圣水。当你找到足够的圣水之后就回去向莱尼德·巴萨罗梅覆命。' WHERE `ID` = 5243 AND `LogDescription` = '到北方的斯坦索姆去，寻找散落在城市中的补给箱，并收集5瓶斯坦索姆圣水。当你找到足够的圣水之后就回去向莱尼德·巴萨罗梅复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉20只瘟疫龙崽，然后向圣光之愿礼拜堂的贝蒂娜·比格辛克覆命。' WHERE `ID` = 5529 AND `LogDescription` = '杀掉20只瘟疫龙崽，然后向圣光之愿礼拜堂的贝蒂娜·比格辛克复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉6个上层精灵的幻影和6个上层精灵鬼巫，然后向艾萨拉的罗哈图覆命。' WHERE `ID` = 5535 AND `LogDescription` = '杀掉6个上层精灵的幻影和6个上层精灵鬼巫，然后向艾萨拉的罗哈图复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉6个哈达尔萨特、2个哈达尔欺诈者和2个哈达尔魔仆，然后向灰谷与艾萨拉交界处的罗哈图覆命。' WHERE `ID` = 5536 AND `LogDescription` = '杀掉6个哈达尔萨特、2个哈达尔欺诈者和2个哈达尔魔仆，然后向灰谷与艾萨拉交界处的罗哈图复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉20条瘟疫幼犬、5条瘟疫犬和5条狂怒的瘟疫犬。任务完成之后向提里奥·弗丁覆命。' WHERE `ID` = 5542 AND `LogDescription` = '杀掉20条瘟疫幼犬、5条瘟疫犬和5条狂怒的瘟疫犬。任务完成之后向提里奥·弗丁复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死30只瘟疫蝙蝠，然后向提里奥·弗丁覆命。' WHERE `ID` = 5543 AND `LogDescription` = '杀死30只瘟疫蝙蝠，然后向提里奥·弗丁复命。';
UPDATE `quest_template` SET `LogDescription` = '找到哨兵莎恩雅并使用次级治疗术（等级 2）来治疗她。然后对她施放真言术：韧，最后向多兰纳尔的劳尔娜·晨光覆命。' WHERE `ID` = 5621 AND `LogDescription` = '找到哨兵莎恩雅并使用次级治疗术（等级 2）来治疗她。然后对她施放真言术：韧，最后向多兰纳尔的劳尔娜·晨光复命。';
UPDATE `quest_template` SET `LogDescription` = '找到卫兵罗伯兹并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向闪金镇的女牧师洁塞塔覆命。' WHERE `ID` = 5624 AND `LogDescription` = '找到卫兵罗伯兹并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向闪金镇的女牧师洁塞塔复命。';
UPDATE `quest_template` SET `LogDescription` = '找到巡山人多尔夫并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向卡拉诺斯的马克萨恩·安沃尔覆命。' WHERE `ID` = 5625 AND `LogDescription` = '找到巡山人多尔夫并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向卡拉诺斯的马克萨恩·安沃尔复命。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈.' WHERE `ID` = 5640 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '找到步兵科雅，用次级治疗术（等级 2）治疗她，然后为她加上真言术：韧，最后向剃刀岭的泰金覆命。' WHERE `ID` = 5648 AND `LogDescription` = '找到步兵科雅，用次级治疗术（等级 2）治疗她，然后为她加上真言术：韧，最后向剃刀岭的泰金复命。';
UPDATE `quest_template` SET `LogDescription` = '找到亡灵士兵科尔并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向布瑞尔的黑暗牧师贝里尔覆命。' WHERE `ID` = 5650 AND `LogDescription` = '找到亡灵士兵科尔并使用次级治疗术（等级 2）来治疗他。然后对他施放真言术：韧，最后向布瑞尔的黑暗牧师贝里尔复命。';
UPDATE `quest_template` SET `LogDescription` = '与奥格玛的乌尔库谈话。' WHERE `ID` = 5653 AND `LogDescription` = '与奥格瑞玛的乌尔库谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5669 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5670 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5671 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5686 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5687 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与奥格玛的乌尔库谈话。' WHERE `ID` = 5689 AND `LogDescription` = '与奥格瑞玛的乌尔库谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与幽暗城的艾萨莱斯特谈话。' WHERE `ID` = 5692 AND `LogDescription` = '与幽暗城的艾萨莱斯特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与幽暗城的艾萨莱斯特谈话。' WHERE `ID` = 5693 AND `LogDescription` = '与幽暗城的艾萨莱斯特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5699 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈话。' WHERE `ID` = 5700 AND `LogDescription` = '与暴风城的高阶牧师劳瑞娜谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与幽暗城的艾萨莱斯特谈话。' WHERE `ID` = 5705 AND `LogDescription` = '与幽暗城的艾萨莱斯特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与幽暗城的艾萨莱斯特谈话。' WHERE `ID` = 5706 AND `LogDescription` = '与幽暗城的艾萨莱斯特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与幽暗城的艾萨莱斯特谈话。' WHERE `ID` = 5708 AND `LogDescription` = '与幽暗城的艾萨莱斯特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与幽暗城的艾萨莱斯特谈话。' WHERE `ID` = 5709 AND `LogDescription` = '与幽暗城的艾萨莱斯特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与奥格玛的乌尔库谈话。' WHERE `ID` = 5711 AND `LogDescription` = '与奥格瑞玛的乌尔库谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与奥格玛的乌尔库谈话。' WHERE `ID` = 5712 AND `LogDescription` = '与奥格瑞玛的乌尔库谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '在奥格瑞玛找到怒焰裂谷，杀掉8个怒焰穴居人和8个怒焰萨满祭司，然后向雷霆崖的拉哈罗覆命。' WHERE `ID` = 5723 AND `LogDescription` = '在奥格瑞玛找到怒焰裂谷，杀掉8个怒焰穴居人和8个怒焰萨满祭司，然后向雷霆崖的拉哈罗复命。';
UPDATE `quest_template` SET `LogDescription` = '带上寒脊山谷礼品票给尤里·碎盔。' WHERE `ID` = 5841 AND `LogDescription` = '将寒脊山谷礼品券交给尤里·碎盔。';
UPDATE `quest_template` SET `LogDescription` = '带上幽影谷礼品票给奥雷希尔．语风。' WHERE `ID` = 5842 AND `LogDescription` = '将幽影谷礼品券交给奥雷希尔·语风。';
UPDATE `quest_template` SET `LogDescription` = '带上试炼谷礼品票给玛卡尔。' WHERE `ID` = 5843 AND `LogDescription` = '将试炼谷礼品券交给玛卡尔。';
UPDATE `quest_template` SET `LogDescription` = '带上纳拉其营地礼物票给沃恩·星眼。' WHERE `ID` = 5844 AND `LogDescription` = '将纳拉其营地礼品券交给沃恩·星眼。';
UPDATE `quest_template` SET `LogDescription` = '到东瘟疫之地东北部的北谷去，找到失落荣耀的象征。完成目标之后向提里奥·弗丁覆命。' WHERE `ID` = 5845 AND `LogDescription` = '到东瘟疫之地东北部的北谷去，找到失落荣耀的象征。完成目标之后向提里奥·弗丁复命。';
UPDATE `quest_template` SET `LogDescription` = '带上丧钟镇礼物票给克莱尔·韦洛。' WHERE `ID` = 5847 AND `LogDescription` = '将丧钟镇礼品券交给克莱尔·韦洛。';
UPDATE `quest_template` SET `LogDescription` = '与达纳苏斯塞纳里奥区的玛斯雷·驭熊者谈话。' WHERE `ID` = 5924 AND `LogDescription` = '与达纳苏斯塞纳里奥区的玛斯雷·驭熊者谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '杀掉猎人莱德雷和骑士杜尔根，然后向西瘟疫之地的科尔斯塔·迪普沙东覆命。' WHERE `ID` = 6023 AND `LogDescription` = '杀掉猎人莱德雷和骑士杜尔根，然后向西瘟疫之地的科尔斯塔·迪普沙东复命。';
UPDATE `quest_template` SET `LogDescription` = '与泰达希尔的多兰纳尔的达扎拉谈一谈。' WHERE `ID` = 6071 AND `LogDescription` = '与多兰纳尔的达扎拉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与泰达希尔的多兰纳尔的达扎拉谈一谈。' WHERE `ID` = 6072 AND `LogDescription` = '与多兰纳尔的达扎拉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与泰达希尔的多兰纳尔的达扎拉谈一谈。' WHERE `ID` = 6073 AND `LogDescription` = '与多兰纳尔的达扎拉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与丹莫罗的卡拉诺斯的格瑞夫谈一谈。' WHERE `ID` = 6075 AND `LogDescription` = '与卡拉诺斯的格瑞夫谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与丹莫罗的卡拉诺斯的格瑞夫谈一谈。' WHERE `ID` = 6076 AND `LogDescription` = '与卡拉诺斯的格瑞夫谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '找到东瘟疫之地北方荒原中的淤血虫并消灭它。任务完成之后，向纳萨诺斯·凋零者覆命。' WHERE `ID` = 6136 AND `LogDescription` = '找到东瘟疫之地北方荒原中的淤血虫并消灭它。任务完成之后，向纳萨诺斯·凋零者复命。';
UPDATE `quest_template` SET `LogDescription` = '血色十字军正在从提尔之手到斯坦索姆的路上巡逻，你可以在巡逻队中找到圣者德米提雅和她的随从，找到并杀死她。如果你成功了，就回到纳萨诺斯·凋零者那里去覆命。' WHERE `ID` = 6148 AND `LogDescription` = '血色十字军正在从提尔之手到斯坦索姆的路上巡逻，你可以在巡逻队中找到圣者德米提雅和她的随从，找到并杀死她。如果你成功了，就回到纳萨诺斯·凋零者那里去复命。';
UPDATE `quest_template` SET `LogDescription` = '组织一支部队，然后到东瘟疫之地去。向纳萨诺斯·凋零者和任何敢于保护他的部落成员发起攻击。$B$B你要倾尽全力，<玩家>。部落会不惜一切代价保护他们的游侠领主。' WHERE `ID` = 6187 AND `LogDescription` = '组织一支部队，然后到东瘟疫之地去。向纳萨诺斯·凋零者和任何敢于保护他的部落成员发起攻击。$B$B你要倾尽全力，$N。部落会不惜一切代价保护他们的游侠领主。';
UPDATE `quest_template` SET `LogDescription` = '护送卡雅·扁蹄回到阿帕拉耶营地，然后到石爪山东南边界附近的玛卡巴·扁蹄那里去覆命。' WHERE `ID` = 6523 AND `LogDescription` = '护送卡雅·扁蹄回到阿帕拉耶营地，然后到石爪山东南边界附近的玛卡巴·扁蹄那里去复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉8个恐怖图腾恶徒和6个恐怖图腾佣兵，然后向石爪山脉东南边界处的玛卡巴·扁蹄覆命。' WHERE `ID` = 6548 AND `LogDescription` = '杀掉8个恐怖图腾恶徒和6个恐怖图腾佣兵，然后向石爪山脉东南边界处的玛卡巴·扁蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉黑暗深渊里的洛古斯·杰特，然后向灰谷的耶努萨克雷覆命。' WHERE `ID` = 6565 AND `LogDescription` = '杀掉黑暗深渊里的洛古斯·杰特，然后向灰谷的耶努萨克雷复命。';
UPDATE `quest_template` SET `LogDescription` = '到黑石塔去收集20颗黑色龙人的眼球，完成任务之后回到巫女麦兰达那里。像' WHERE `ID` = 6569 AND `LogDescription` = '到黑石塔去收集20颗黑色龙人的眼球，完成任务之后回到巫女麦兰达那里。';
UPDATE `quest_template` SET `LogDescription` = '到卡林多大陆的塞拉摩去。从那里向南方出发，找到一座岛屿。纳特·帕格就在岛上等待着你的到来！' WHERE `ID` = 6609 AND `LogDescription` = '到卡利姆多大陆的塞拉摩去。从那里向南方出发，找到一座岛屿。纳特·帕格就在岛上等待着你的到来！';
UPDATE `quest_template` SET `LogDescription` = '杀掉8个剃刀沼泽护卫者、8个剃刀沼泽织棘者和8个亡首教徒，然后向剃刀高地入口处的麦雷姆·月歌覆命。' WHERE `ID` = 6626 AND `LogDescription` = '杀掉8个剃刀沼泽护卫者、8个剃刀沼泽织棘者和8个亡首教徒，然后向剃刀高地入口处的麦雷姆·月歌复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉格鲁迪格·暗云和6个恐怖图腾蛮兵，然后向石爪山东南面的玛卡巴·扁蹄覆命。' WHERE `ID` = 6629 AND `LogDescription` = '杀掉格鲁迪格·暗云和6个恐怖图腾蛮兵，然后向石爪山东南面的玛卡巴·扁蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '与泰达希尔的多兰纳尔的达扎拉谈一谈。' WHERE `ID` = 6721 AND `LogDescription` = '与多兰纳尔的达扎拉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与泰达希尔的多兰纳尔的达扎拉谈一谈。' WHERE `ID` = 6722 AND `LogDescription` = '与多兰纳尔的达扎拉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向葬影村的瓦克·战痕覆命。' WHERE `ID` = 7029 AND `LogDescription` = '在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向葬影村的瓦克·战痕复命。';
UPDATE `quest_template` SET `LogDescription` = '在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向尼耶尔前哨站的塔琳德莉亚覆命。' WHERE `ID` = 7041 AND `LogDescription` = '在玛拉顿里用天蓝水瓶在橙色水晶池中装满水。$B$B在维利斯塔姆藤蔓上使用装满水的天蓝水瓶，使堕落的诺克赛恩幼体出现。$B$B治疗8株植物并杀死那些诺克赛恩幼体，然后向尼耶尔前哨站的塔琳德莉亚复命。';
UPDATE `quest_template` SET `LogDescription` = '转至奥特兰克山脉雪域寻找失踪的烟林牧场密探。' WHERE `ID` = 7042 AND `LogDescription` = '前往奥特兰克山脉雪域寻找失踪的烟林牧场密探。';
UPDATE `quest_template` SET `LogDescription` = '杀死瑟莱德丝公主，然后回到凄凉之地葬影村附近的瑟琳德拉那里覆命。' WHERE `ID` = 7064 AND `LogDescription` = '杀死瑟莱德丝公主，然后回到凄凉之地葬影村附近的瑟琳德拉那里复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死瑟莱德丝公主，然后回到凄凉之地尼耶尔前哨站的守护者玛兰迪斯那里覆命。' WHERE `ID` = 7065 AND `LogDescription` = '杀死瑟莱德丝公主，然后回到凄凉之地尼耶尔前哨站的守护者玛兰迪斯那里复命。';
UPDATE `quest_template` SET `LogDescription` = '占领一座墓地，然后向丹巴达尔的诺雷格·雷矛中尉覆命。' WHERE `ID` = 7081 AND `LogDescription` = '占领一座墓地，然后向丹巴达尔的诺雷格·雷矛中尉复命。';
UPDATE `quest_template` SET `LogDescription` = '占领一座墓地，然后向霜狼村的亚斯拉覆命。' WHERE `ID` = 7082 AND `LogDescription` = '占领一座墓地，然后向霜狼村的亚斯拉复命。';
UPDATE `quest_template` SET `LogDescription` = '占领敌方的某座哨塔，然后向霜狼村的提卡·血牙覆命。' WHERE `ID` = 7101 AND `LogDescription` = '占领敌方的某座哨塔，然后向霜狼村的提卡·血牙复命。';
UPDATE `quest_template` SET `LogDescription` = '摧毁敌方的某座哨塔或者碉堡中的旗帜，然后向丹巴达尔的杜尔根·雷矛覆命。' WHERE `ID` = 7102 AND `LogDescription` = '摧毁敌方的某座哨塔或者碉堡中的旗帜，然后向丹巴达尔的杜尔根·雷矛复命。';
UPDATE `quest_template` SET `LogDescription` = '占领一座还没有被雷矛部族控制的矿洞，然后向丹巴达尔的雷矛军需官覆命。' WHERE `ID` = 7122 AND `LogDescription` = '占领一座还没有被雷矛部族控制的矿洞，然后向丹巴达尔的雷矛军需官复命。';
UPDATE `quest_template` SET `LogDescription` = '血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向拉格隆德覆命。' WHERE `ID` = 7181 AND `LogDescription` = '血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向拉格隆德复命。';
UPDATE `quest_template` SET `LogDescription` = '血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向哈格丁中尉覆命。' WHERE `ID` = 7202 AND `LogDescription` = '血怒者科尔拉克躲在冰斧洞穴的深处。据说只有在第1001个冰斧巨魔被干掉的时候，这个强大的冰斧巨魔领袖才会出现。$B$B到冰斧洞穴中去，杀掉所有挡在你面前的巨魔，直到科尔拉克出现为止。杀掉科尔拉克，然后向哈格丁中尉复命。';
UPDATE `quest_template` SET `LogDescription` = '与霜狼要塞里的沃加谈话。' WHERE `ID` = 7222 AND `LogDescription` = '与霜狼要塞里的沃加谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '深入雷矛部族的领地，杀掉指挥官卡尔·菲利普。任务完成之后向指挥官刘易斯·菲利普覆命。' WHERE `ID` = 7281 AND `LogDescription` = '深入雷矛部族的领地，杀掉指挥官卡尔·菲利普。任务完成之后向指挥官刘易斯·菲利普复命。';
UPDATE `quest_template` SET `LogDescription` = '深入霜狼氏族的领地，杀掉指挥官刘易斯·菲利普。任务完成之后，回到指挥官卡尔·菲利普处覆命。' WHERE `ID` = 7282 AND `LogDescription` = '深入霜狼氏族的领地，杀掉指挥官刘易斯·菲利普。任务完成之后，回到指挥官卡尔·菲利普处复命。';
UPDATE `quest_template` SET `LogDescription` = '到霜狼氏族的领地中去搜寻空军指挥官斯里多尔、空军指挥官维波里和空军指挥官艾克曼。任务完成之后向指挥官杜菲覆命。' WHERE `ID` = 7301 AND `LogDescription` = '到霜狼氏族的领地中去搜寻空军指挥官斯里多尔、空军指挥官维波里和空军指挥官艾克曼。任务完成之后向指挥官杜菲复命。';
UPDATE `quest_template` SET `LogDescription` = '找到空军指挥官古斯、空军指挥官杰斯托和空军指挥官穆维里克。任务完成之后向挥官穆法特覆命。' WHERE `ID` = 7302 AND `LogDescription` = '找到空军指挥官古斯、空军指挥官杰斯托和空军指挥官穆维里克。任务完成之后向挥官穆法特复命。';
UPDATE `quest_template` SET `LogDescription` = '你被指派去杀死奥特兰克山谷中的巨魔玩家。$B$B杀死一个巨魔，将暗矛巨魔蟑螂油交给丹巴达尔的亚斯拉玛尼斯。' WHERE `ID` = 7365 AND `LogDescription` = '你被指派去杀死奥特兰克山谷中的巨魔玩家。$B$$杀死一个巨魔，将暗矛巨魔魔精交给丹巴达尔的亚斯拉玛尼斯。';
UPDATE `quest_template` SET `LogDescription` = '你被指派去杀死奥特兰克山谷中的被遗忘者玩家。$B$B杀死一个被遗忘者，然后把一颗被遗忘者的心脏交给指挥官卡尔·菲利普（他一般在伐木场和矿井之间徘徊）。' WHERE `ID` = 7366 AND `LogDescription` = '你被指派去杀死奥特兰克山谷中的被遗忘者玩家。$B$B杀死一个被遗忘者，然后把一枚被遗忘者的精华交给指挥官卡尔·菲利普（他一般在伐木场和矿井之间徘徊）。';
UPDATE `quest_template` SET `LogDescription` = '找到霜狼爆破专家并干掉他。完成任务之后向雷矛爆破专家覆命。' WHERE `ID` = 7367 AND `LogDescription` = '找到霜狼爆破专家并干掉他。完成任务之后向雷矛爆破专家复命。';
UPDATE `quest_template` SET `LogDescription` = '找到雷矛爆破专家并干掉他。完成任务之后向霜狼爆破专家覆命。' WHERE `ID` = 7368 AND `LogDescription` = '找到雷矛爆破专家并干掉他。完成任务之后向霜狼爆破专家复命。';
UPDATE `quest_template` SET `LogDescription` = '把风吻之刃交给大领主德米提恩。' WHERE `ID` = 7561 AND `LogDescription` = '把风吻之刃交给德米提恩。';
UPDATE `quest_template` SET `LogDescription` = '在腐烂之痕中找到一个末日守卫指挥官。$B$B对其使用光芒水晶监牢。你要做好承受疯狂攻击的准备，那个恶魔会拚命挣扎试图逃脱。$B$B如果你成功了，就把被囚禁的末日守卫交给腐烂之痕的戴奥。' WHERE `ID` = 7583 AND `LogDescription` = '在腐烂之痕中找到一个末日守卫指挥官。$B$B对其使用光芒水晶监牢。你要做好承受疯狂攻击的准备，那个恶魔会拼命挣扎试图逃脱。$B$B如果你成功了，就把被囚禁的末日守卫交给腐烂之痕的戴奥。';
UPDATE `quest_template` SET `LogDescription` = '找到远古石叶的主人。祝你好运，<玩家>。这个世界是很大的。' WHERE `ID` = 7632 AND `LogDescription` = '找到远古石叶的主人。祝你好运，$N。这个世界是很大的。';
UPDATE `quest_template` SET `LogDescription` = '使用驱魔香炉召唤恐惧谷中的灵魂。当你杀掉25个恐惧谷的灵魂之后，回到暴风城教堂区的格雷森·沙东布瑞克公爵那里覆命。' WHERE `ID` = 7640 AND `LogDescription` = '使用驱魔香炉召唤恐惧谷中的灵魂。当你杀掉25个恐惧谷的灵魂之后，回到暴风城教堂区的格雷森·沙东布瑞克公爵那里复命。';
UPDATE `quest_template` SET `LogDescription` = '在大熔炉的熔渣之池深处，你可以发现黑铁矮人的休息区。$B$B到休息区去偷走20个黑铁枕头。当你完成任务后就回到灼热峡谷的艾沃奈斯那里覆命。' WHERE `ID` = 7702 AND `LogDescription` = '在大熔炉的熔渣之池深处，你可以发现黑铁矮人的休息区。$B$B到休息区去偷走20只黑铁枕头。当你完成任务后就回到灼热峡谷的艾沃奈斯那里复命。';
UPDATE `quest_template` SET `LogDescription` = '汉瑟尔·重拳要你杀死灼热峡谷中的20只巨型熔岩蜘蛛。你可以在灼热峡谷的高地和熔岩池里找到巨型熔岩蜘蛛。$B$B当你杀死足够的巨型熔岩蜘蛛之后，回到汉瑟尔·重拳那里覆命。' WHERE `ID` = 7724 AND `LogDescription` = '汉瑟尔·重拳要你杀死灼热峡谷中的20只巨型熔岩蜘蛛。你可以在灼热峡谷的高地和熔岩池里找到巨型熔岩蜘蛛。$B$B当你杀死足够的巨型熔岩蜘蛛之后，回到汉瑟尔·重拳那里复命。';
UPDATE `quest_template` SET `LogDescription` = '回到暴风城的英雄谷跟元帅Afrasiabi谈谈。' WHERE `ID` = 7782 AND `LogDescription` = '回到暴风城的英雄谷，与艾法希比元帅谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '进入战歌峡谷并击败部落小队，取得战歌峡谷荣誉奖章后向银翼树林哨兵轻歌回覆。' WHERE `ID` = 7788 AND `LogDescription` = '进入战歌峡谷抵御部落小队的攻击，获得一枚银翼功勋奖章，然后向银翼树林中的哨兵艾蒂亚·轻歌回复。';
UPDATE `quest_template` SET `LogDescription` = '辛特兰恶齿村的‘垂钓者’卡图姆要你去杀掉10只海水钳嘴龟。完成任务之后回到他那里去覆命。' WHERE `ID` = 7815 AND `LogDescription` = '辛特兰恶齿村的钓鱼者卡图姆要你去杀掉10只海水钳嘴龟。完成任务之后回到他那里去复命。';
UPDATE `quest_template` SET `LogDescription` = '辛特兰恶齿村的猎人马克霍尔要求你去杀掉5头银鬃潜猎者和5头银鬃嗥狼。完成任务之后就回到他那里覆命。马克霍尔说过那些狼都躲在辛特兰的野外。' WHERE `ID` = 7828 AND `LogDescription` = '辛特兰恶齿村的猎户马克霍尔要求你去杀掉5头银鬃捕猎者和5头银鬃嗥狼。完成任务之后就回到他那里复命。$B$B马克霍尔说过那些狼都躲在辛特兰的野外。';
UPDATE `quest_template` SET `LogDescription` = '辛特兰恶齿村的猎人马克霍尔要求你去杀掉10头野蛮的枭兽。完成任务之后就回到他那里覆命。马克霍尔说过那些野蛮的枭兽都躲在辛特兰的野外。' WHERE `ID` = 7829 AND `LogDescription` = '辛特兰恶齿村的猎户马克霍尔要求你去杀掉10头野蛮的枭兽。完成任务之后就回到他那里复命。$B$B马克霍尔说过那些野蛮的枭兽都躲在辛特兰的野外。';
UPDATE `quest_template` SET `LogDescription` = '辛特兰恶齿村的奥索·莫吉克要你从辛特兰的狮鹫兽身上收集1根细长的狮鹫兽羽毛。任务完成之后回到他那里去覆命。在辛特兰各处都有狮鹫兽出没。' WHERE `ID` = 7842 AND `LogDescription` = '辛特兰恶齿村的奥索·莫吉克要你从辛特兰的狮鹫身上收集1根细长的狮鹫羽毛。任务完成之后回到他那里去复命。$B$B在辛特兰各处都有狮鹫出没。';
UPDATE `quest_template` SET `LogDescription` = '辛特兰恶齿村的奥索·莫吉克要你去辛特兰西部的鹰巢山，把给蛮锤部族的警告插在城镇中心的水井旁边。任务完成之后回到他那里去覆命。$B$B当心那些愤怒的蛮锤矮人以及野蛮的联盟成员。' WHERE `ID` = 7843 AND `LogDescription` = '辛特兰恶齿村的奥索·莫吉克要你去辛特兰西部的鹰巢山，把给蛮锤部族的警告插在城镇中心的水井旁边。任务完成之后回到他那里去复命。$B$B当心那些愤怒的蛮锤矮人以及野蛮的联盟成员。';
UPDATE `quest_template` SET `LogDescription` = '辛特兰恶齿村的秘法师雅尔金要你去杀掉6个邪枝割颅者和2个邪枝预卜者。任务完成之后回到他那里去覆命。秘法师雅尔金说过，你可以在辛特兰东北部的沙尔瓦萨和亚戈瓦萨神庙附近找到那些食人妖。' WHERE `ID` = 7844 AND `LogDescription` = '辛特兰恶齿村的秘法师雅尔金要你去杀掉6个邪枝割颅者和2个邪枝占卜者。任务完成之后回到他那里去复命。$B$B秘法师雅尔金说过，你可以在辛特兰东北部的沙尔瓦萨和亚戈瓦萨神庙附近找到那些巨魔。';
UPDATE `quest_template` SET `LogDescription` = '你必须杀掉邪恶祭司海克斯和5名邪枝精英守卫。任务完成之后回到辛特兰的恶齿村，向断齿族长报告。你可以在辛特兰的邪枝食人妖城市辛萨罗的顶部找到他们。' WHERE `ID` = 7861 AND `LogDescription` = '你必须杀掉邪恶祭司海克斯和5名邪枝精英守卫。任务完成之后回到辛特兰的恶齿村，向断齿族长报告。$B$B你可以在辛特兰的邪枝巨魔城市辛萨罗的顶部找到他们。';
UPDATE `quest_template` SET `LogDescription` = '进入战歌峡谷并击败部落小队，取得战歌峡谷荣誉奖章后向银翼树林哨兵轻歌回覆。' WHERE `ID` = 7871 AND `LogDescription` = '进入战歌峡谷抵御部落小队的攻击，获得一枚银翼功勋奖章，然后向银翼树林中的哨兵艾蒂亚·轻歌回复。';
UPDATE `quest_template` SET `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一个阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。' WHERE `ID` = 8080 AND `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。';
UPDATE `quest_template` SET `LogDescription` = '进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅覆命。' WHERE `ID` = 8105 AND `LogDescription` = '进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅复命。';
UPDATE `quest_template` SET `LogDescription` = '同时控制阿拉希盆地中的五座基地，然后向避难谷地的奥斯莱特元帅覆命。' WHERE `ID` = 8115 AND `LogDescription` = '同时控制阿拉希盆地中的五座基地，然后向避难谷地的奥斯莱特元帅复命。';
UPDATE `quest_template` SET `LogDescription` = '进攻阿拉希盆地的矿洞、伐木场、铁匠铺和兽栏，然后向落锤镇的屠杀者杜维尔覆命。' WHERE `ID` = 8120 AND `LogDescription` = '进攻阿拉希盆地的矿洞、伐木场、铁匠铺和兽栏，然后向落锤镇的屠杀者杜维尔复命。';
UPDATE `quest_template` SET `LogDescription` = '同时占据阿拉希盆地中的四座基地，然后向落锤镇的屠杀者杜维尔覆命。' WHERE `ID` = 8121 AND `LogDescription` = '同时占据阿拉希盆地中的四座基地，然后向落锤镇的屠杀者杜维尔复命。';
UPDATE `quest_template` SET `LogDescription` = '同时占据阿拉希盆地中的五座基地，然后向落锤镇的屠杀者杜维尔覆命。' WHERE `ID` = 8122 AND `LogDescription` = '同时占据阿拉希盆地中的五座基地，然后向落锤镇的屠杀者杜维尔复命。';
UPDATE `quest_template` SET `LogDescription` = '艾萨拉的傲丁克谈话。' WHERE `ID` = 8152 AND `LogDescription` = '跟艾萨拉的奥汀克谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一只阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。' WHERE `ID` = 8154 AND `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。';
UPDATE `quest_template` SET `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一个阿拉希资源木箱，然后向避难谷地的玛克里尔中士覆命。' WHERE `ID` = 8156 AND `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。';
UPDATE `quest_template` SET `LogDescription` = '前往塔纳利斯的时光之穴寻找诺兹多姆的子嗣，阿纳克洛斯。$B$B完成任务后回到希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯那儿。' WHERE `ID` = 8286 AND `LogDescription` = '前往塔纳利斯的时光之穴寻找诺兹多姆的子嗣，阿纳克洛斯。';
UPDATE `quest_template` SET `LogDescription` = '带着勒西雷尔的头颅回到希利苏斯，到塞纳里奥城堡的流沙之地找巴里斯托尔斯。' WHERE `ID` = 8288 AND `LogDescription` = '到黑石山中的奈法利安巢穴去，杀死勒什雷尔，并带回它的头颅。$B$B将勒什雷尔的头颅交给希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯。';
UPDATE `quest_template` SET `LogDescription` = '进入阿拉希盆地，获得一箱阿拉希资源木箱，然后将它交给落锤镇的亡灵哨兵莫提斯。' WHERE `ID` = 8299 AND `LogDescription` = '进入阿拉希盆地，获得一箱阿拉希资源箱，然后将它交给落锤镇的亡灵哨兵莫提斯。';
UPDATE `quest_template` SET `LogDescription` = '希利苏斯塞纳里奥要塞的流沙守望者巴里斯托尔斯想要你杀死亚什虫巢、佐拉虫巢和雷戈虫巢中的异种虫类。从死去的虫子尸体上收集异种蝎壳碎片。当你收集到200块异种蝎壳碎片时，回到巴里斯托尔斯那儿去。$B$B作为一名诺兹多姆的特使，只有你和你的副官可以从异种虫类的尸体上拾取异种蝎壳碎片。请注意保持你的包裹空间足够多。' WHERE `ID` = 8301 AND `LogDescription` = '为流沙守望者巴里斯托尔斯收集200块异种蝎壳碎片。';
UPDATE `quest_template` SET `LogDescription` = '希利苏斯塞纳里奥要塞的指挥官玛尔利斯想要你找到他心爱的纳塔莉亚。你收集到的信息表明纳塔莉亚·玛尔利斯可能在南面的雷戈虫巢。$B$B在你赶往虫巢之前，记得去铜须营地拜访一下那儿的矮人，他们或许会给你提些建议。$B$B<玩家>，记住指挥官的话：做你应该做的……' WHERE `ID` = 8306 AND `LogDescription` = '希利苏斯塞纳里奥要塞的指挥官玛尔利斯想要你找到他心爱的纳塔莉亚。你收集到的信息表明纳塔莉亚·玛尔利斯可能在南面的雷戈虫巢。$B$B在你赶往虫巢之前，记得去铜须营地拜访一下那儿的矮人，他们或许会给你提些建议。$B$B$N，记住指挥官的话：做你应该做的……';
UPDATE `quest_template` SET `LogDescription` = '希利苏斯塞纳里奥要塞的地质学家拉克斯班想让你从其拉虫人使者那里取回水晶分解装置。$B$B你已经奉命将召唤雕文带往塞纳里奥要塞以南的格拉卡洛之骨处，将它们从沙中引出。一旦其拉虫人使者露面，就杀死它，获得水晶分解装置。成功之后回到地质学家拉克斯班那儿去。$B$B你必须召集一支强大的军队来完成这项任务，<玩家>！' WHERE `ID` = 8315 AND `LogDescription` = '希利苏斯塞纳里奥要塞的地质学家拉克斯班想让你从其拉虫人使者那里取回水晶分解装置。$B$B你已经奉命将召唤雕文带往塞纳里奥要塞以南的格拉卡洛之骨处，将它们从沙中引出。一旦其拉虫人使者露面，就杀死它，获得水晶分解装置。成功之后回到地质学家拉克斯班那儿去。$B$B你必须召集一支强大的军队来完成这项任务，$N！';
UPDATE `quest_template` SET `LogDescription` = '杀死10个暮光地王，然后向塞纳里奥要塞的霍姆·蛮鬃覆命。' WHERE `ID` = 8320 AND `LogDescription` = '杀死10个暮光地王，然后向塞纳里奥要塞的霍姆·蛮鬃复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8只法力浮龙。它们位于法师塔和阳台附近的燃烧水晶周围。完成任务之后向逐日岛太阳之塔内的魔导师艾洛娜覆命。' WHERE `ID` = 8325 AND `LogDescription` = '杀死8只法力浮龙。它们位于法师塔和阳台附近的燃烧水晶周围。';
UPDATE `quest_template` SET `LogDescription` = '杀死一些魔泉山猫和魔泉山猫幼崽，并从它们身上收集8个山猫的项圈。完成之后向逐日岛的魔导师艾洛娜覆命。' WHERE `ID` = 8326 AND `LogDescription` = '杀死一些魔泉山猫和魔泉山猫幼崽，并从它们身上收集8个山猫的项圈。完成之后向逐日岛的魔导师艾洛娜复命。';
UPDATE `quest_template` SET `LogDescription` = '和杰斯赛尼斯·击日者 - 战士训练师谈谈，他就在逐日者之岛的日尖塔里面。' WHERE `ID` = 8329 AND `LogDescription` = '与位于逐日岛上太阳之塔内的战士职业训练师耶泰尼斯·射日者交谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死7只树人嫩苗和7只凶猛的树人嫩苗，然后向逐日岛的兰萨恩·派雷隆覆命。' WHERE `ID` = 8334 AND `LogDescription` = '杀死7只树人嫩苗和7只凶猛的树人嫩苗，然后向逐日岛的兰萨恩·派雷隆复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8只奥术怨灵和2只被污染的奥术怨灵，以及放逐者菲伦德雷，他们位于法瑟林学院。将菲伦德雷的头颅交给逐日岛的兰萨恩·派雷隆。' WHERE `ID` = 8335 AND `LogDescription` = '杀死8只奥术怨灵和2只被污染的奥术怨灵，以及放逐者菲伦德雷，他们位于法瑟林学院。将菲伦德雷的徽记交给逐日岛的兰萨恩·派雷隆。';
UPDATE `quest_template` SET `LogDescription` = '阅读达斯雷玛的神龛上的铭文之后，向逐日岛太阳之塔上的护井者索兰尼亚覆命。' WHERE `ID` = 8345 AND `LogDescription` = '阅读达斯雷玛的神龛上的铭文之后，向逐日岛太阳之塔上的护井者索兰尼亚复命。';
UPDATE `quest_template` SET `LogDescription` = '将深渊徽记交给塞纳里奥要塞的霍姆·蛮鬃。' WHERE `ID` = 8348 AND `LogDescription` = '将深渊徽记交给塞纳里奥要塞中的鲍尔·蛮鬃。';
UPDATE `quest_template` SET `LogDescription` = '在希利苏斯塞纳里奥城堡的鲍尔·蛮鬃希望你能摧毁深渊圣殿骑士并且将深渊羽饰作为行动证明带回去给他。' WHERE `ID` = 8361 AND `LogDescription` = '希利苏斯塞纳里奥要塞的鲍尔·蛮鬃要求你击败一名深渊圣殿骑士，并将一个深渊纹章带回来作为证明。';
UPDATE `quest_template` SET `LogDescription` = '向提瑞斯法林地的黑暗召唤者雅恩卡覆命。' WHERE `ID` = 8409 AND `LogDescription` = '向提瑞斯法林地的黑暗召唤者雅恩卡复命。';
UPDATE `quest_template` SET `LogDescription` = '将泰里斯的头颅交给永歌森林鹰翼广场的坎雷中士。' WHERE `ID` = 8468 AND `LogDescription` = '将泰里斯的徽记交给永歌森林鹰翼广场的坎雷中士。';
UPDATE `quest_template` SET `LogDescription` = '在焦痕谷一带杀死10名枯萎的护卫者，然后向永歌森林焦痕谷西北方的高塔内的拉莉亚娜·河风覆命。' WHERE `ID` = 8473 AND `LogDescription` = '在焦痕谷一带杀死10名枯萎的护卫者，然后向永歌森林焦痕谷西北方的高塔内的拉莉亚娜·河风复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个瘟疫骨骸，然后向永歌森林死亡之痕的游侠杰拉覆命。' WHERE `ID` = 8475 AND `LogDescription` = '杀死8个瘟疫骨骸，然后向永歌森林死亡之痕的游侠杰拉复命。';
UPDATE `quest_template` SET `LogDescription` = '被囚禁在托尔瓦萨的巨魔俘虏文亚什要求你把祖玛洛什酋长的头颅交给他。祖玛洛什酋长居住在艾伦达尔湖对岸的塞布瓦萨。' WHERE `ID` = 8479 AND `LogDescription` = '被囚禁在托尔瓦萨的巨魔俘虏文亚什要求你把祖玛洛什酋长的徽记交给他。祖玛洛什酋长居住在艾伦达尔湖对岸的塞布瓦萨。';
UPDATE `quest_template` SET `LogDescription` = '将安威瓦尔德的头颅交给永歌森林鹰翼广场的艾尔杜·炙痕。' WHERE `ID` = 8483 AND `LogDescription` = '将安威瓦尔德的徽记交给永歌森林鹰翼广场的艾尔杜·炙痕。';
UPDATE `quest_template` SET `LogDescription` = '把完整奥金转换器带给牧地看守者维兰妮雅。' WHERE `ID` = 8489 AND `LogDescription` = '将奥能转换器带给Ley-Keeper Velania。';
UPDATE `quest_template` SET `LogDescription` = '带20个铜锭给铁炉堡军事区的石眉中尉。' WHERE `ID` = 8492 AND `LogDescription` = '把20块铜锭交给铁炉堡军事区的布罗恩·石眉。';
UPDATE `quest_template` SET `LogDescription` = '带20个铁锭给铁炉堡军事区的卡恩斯下士。' WHERE `ID` = 8494 AND `LogDescription` = '把20块铁锭交给丹莫罗飞机场的卡恩斯下士。';
UPDATE `quest_template` SET `LogDescription` = '拿到暮光作战命令然后带给希利苏斯塞纳里奥要塞的指挥官玛尔利斯。' WHERE `ID` = 8498 AND `LogDescription` = '拿到暮光作战命令，把它交给希利苏斯塞纳里奥要塞的指挥官玛尔利斯。';
UPDATE `quest_template` SET `LogDescription` = '把20块瑟银锭交给丹莫洛飞机场的达米。' WHERE `ID` = 8499 AND `LogDescription` = '把20块瑟银锭交给铁炉堡军事区的达米。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只亚什毒蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 XII才能完成这个任务。' WHERE `ID` = 8501 AND `LogDescription` = '击杀30只亚什毒蝎，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 XII才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只亚什工蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 III才能完成这个任务。' WHERE `ID` = 8502 AND `LogDescription` = '击杀30只亚什工蝎，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 III才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '把20棵荆棘藻交给丹莫罗飞机场的列兵德拉里格。' WHERE `ID` = 8503 AND `LogDescription` = '把20棵荆棘藻交给铁炉堡军事区的列兵德拉里格。';
UPDATE `quest_template` SET `LogDescription` = '带20朵紫莲花给铁炉堡军事区的夜歌大师。' WHERE `ID` = 8505 AND `LogDescription` = '把20朵紫莲花交给铁炉堡军事区的艾文·夜歌。';
UPDATE `quest_template` SET `LogDescription` = '带20份阿萨斯之泪给铁炉堡军事区的士官长戈麦恩。' WHERE `ID` = 8509 AND `LogDescription` = '把20棵阿尔萨斯之泪交给铁炉堡军事区的士官长戈麦恩。';
UPDATE `quest_template` SET `LogDescription` = '带10张轻皮给丹莫洛飞机场的波尼．碎石。' WHERE `ID` = 8512 AND `LogDescription` = '带10张轻皮给丹莫洛飞机场的波尼?碎石。';
UPDATE `quest_template` SET `LogDescription` = '带10张中皮给铁炉堡军事区的士兵波特。' WHERE `ID` = 8513 AND `LogDescription` = '把10块中皮交给铁炉堡军事区的下士波特。';
UPDATE `quest_template` SET `LogDescription` = '带10张厚皮给铁炉堡军事区的玛塔·钢轴。' WHERE `ID` = 8515 AND `LogDescription` = '把10块厚皮交给铁炉堡军事区的玛塔·钢轴。';
UPDATE `quest_template` SET `LogDescription` = '带20个丝质绷带给铁炉堡军事区的护士斯通菲尔德。' WHERE `ID` = 8520 AND `LogDescription` = '把20卷丝质绷带交给铁炉堡军事区的女护士斯通菲尔德。';
UPDATE `quest_template` SET `LogDescription` = '把20条彩鳍鱼交给丹莫罗飞机场的美食家斯里克。' WHERE `ID` = 8524 AND `LogDescription` = '把20条彩鳍鱼交给铁炉堡军事区的美食家斯里克。';
UPDATE `quest_template` SET `LogDescription` = '设法召唤并击杀深渊公爵，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。' WHERE `ID` = 8535 AND `LogDescription` = '设法召唤并击杀深渊公爵，然后向塞纳里奥要塞的唤风者梅恩·长角复命。';
UPDATE `quest_template` SET `LogDescription` = '设法召唤并击杀微风公爵，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。' WHERE `ID` = 8537 AND `LogDescription` = '设法召唤并击杀微风公爵，然后向塞纳里奥要塞的唤风者梅恩·长角复命。';
UPDATE `quest_template` SET `LogDescription` = '设法召唤并击杀四个深渊圣殿骑士，然后向塞纳里奥要塞的唤风者梅恩·长角覆命。' WHERE `ID` = 8538 AND `LogDescription` = '设法召唤并击杀四个深渊圣殿骑士，然后向塞纳里奥要塞的唤风者梅恩·长角复命。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只佐拉雌蝎，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 V才能完成这个任务。' WHERE `ID` = 8539 AND `LogDescription` = '击杀30只佐拉雌蝎，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 V才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '带20个秘银锭给奥格玛精神谷的资深士官克拉恩。' WHERE `ID` = 8545 AND `LogDescription` = '把20块秘银锭交给奥格瑞玛精神谷的军士长克拉恩。';
UPDATE `quest_template` SET `LogDescription` = '将逐日者之岛礼品券带到逐日者之岛的日尖塔给玛希拉·晨星。' WHERE `ID` = 8547 AND `LogDescription` = '将鹰翼广场礼品券交给鹰翼广场的玛希尔拉·晨星。';
UPDATE `quest_template` SET `LogDescription` = '和术士训练师 - 召唤者泰利拉谈谈 - 他就在逐日者之岛的日尖塔里面。' WHERE `ID` = 8563 AND `LogDescription` = '与逐日岛太阳之塔内的术士训练师召唤者泰里拉伦谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '带20朵火焰花给奥格玛精神谷的蝙蝠骑士比雷凯基。' WHERE `ID` = 8580 AND `LogDescription` = '把20份火焰花交给奥格瑞玛精神谷的蝙蝠骑士比雷凯基。';
UPDATE `quest_template` SET `LogDescription` = '带20朵紫莲花给奥格玛精神谷的药剂师耶泽尔。' WHERE `ID` = 8582 AND `LogDescription` = '把20份紫莲花交给交给奥格瑞玛精神谷的药剂师耶泽尔。';
UPDATE `quest_template` SET `LogDescription` = '带10张重皮给奥格玛精神谷的剥皮师亚曼尼。' WHERE `ID` = 8588 AND `LogDescription` = '把10块重皮交给奥格瑞玛精神谷的剥皮师亚曼尼。';
UPDATE `quest_template` SET `LogDescription` = '带10张厚皮给奥格玛精神谷的乌玛拉中士。' WHERE `ID` = 8590 AND `LogDescription` = '把10块厚皮交给奥格瑞玛精神谷的乌玛拉中士。';
UPDATE `quest_template` SET `LogDescription` = '带10张硬甲皮给奥格玛精神谷的塞拉图斯。' WHERE `ID` = 8600 AND `LogDescription` = '把10块硬甲皮交给奥格瑞玛精神谷的塞拉图斯。';
UPDATE `quest_template` SET `LogDescription` = '带20个符文布绷带给奥格玛精神谷的尼根·陶蹄。' WHERE `ID` = 8609 AND `LogDescription` = '把20卷符文布绷带交给奥格瑞玛精神谷的尼根·陶蹄。';
UPDATE `quest_template` SET `LogDescription` = '带20块瘦狼排给奥格玛精神谷的血卫士拉尔塔。' WHERE `ID` = 8611 AND `LogDescription` = '把20块瘦狼排交给奥格瑞玛精神谷的血卫士拉尔塔。';
UPDATE `quest_template` SET `LogDescription` = '带20条有斑点的黄尾鱼给奥格玛精神谷的渔夫林度。' WHERE `ID` = 8613 AND `LogDescription` = '把20条斑点黄尾鱼交给奥格瑞玛精神谷的渔夫林度。';
UPDATE `quest_template` SET `LogDescription` = '带20条烤鲑鱼给奥格玛精神谷的图拉·利爪。' WHERE `ID` = 8615 AND `LogDescription` = '把20份烤鲑鱼交给奥格瑞玛精神谷的图拉·利爪。';
UPDATE `quest_template` SET `LogDescription` = '把其拉命令腕轮、2个死亡塑像、5个岩石甲虫和5个青铜甲虫交给安其拉的安多葛斯。你必须首先在诺兹多姆的子嗣中达到中立声望才可以完成这个任务。' WHERE `ID` = 8625 AND `LogDescription` = '把其拉命令腕轮、2个重生塑像、5个银质甲虫和5个象牙甲虫交给安其拉的安多葛斯。你必须首先在诺兹多姆的子嗣中达到中立声望才可以完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1枚其拉将领戒指、2个碧蓝雕像、5个黄金甲虫和5个陶土甲虫交给唤风者耶萨德拉。' WHERE `ID` = 8699 AND `LogDescription` = '将1枚其拉将领戒指、2个碧蓝雕像、5个黄金甲虫和5个陶土甲虫交给唤风者耶萨德拉。你必须在塞纳里奥议会中达到尊敬声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1枚其拉葬礼戒指、2个玛瑙雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。' WHERE `ID` = 8701 AND `LogDescription` = '将1枚其拉典礼戒指、2个玛瑙雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。你必须在塞纳里奥议会中达到尊敬声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1枚其拉葬礼戒指、2个翠玉雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。' WHERE `ID` = 8702 AND `LogDescription` = '将1枚其拉典礼戒指、2个翠玉雕像、5个岩石甲虫和5个水晶甲虫交给唤风者耶萨德拉。你必须在塞纳里奥议会中达到尊敬声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1件其拉装饰刀柄、2个柔光雕像、5个青铜甲虫和5个象牙甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' WHERE `ID` = 8705 AND `LogDescription` = '将1件其拉尖刺护裙、2个雪白雕像、5个水晶甲虫和5个岩石甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1件其拉装饰刀柄、2个黑曜石雕像、5个银质甲虫和5个白骨甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' WHERE `ID` = 8707 AND `LogDescription` = '将1件其拉装饰护裙、2个黑曜石雕像、5个银质甲虫和5个白骨甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1件其拉装饰刀柄、2个玛瑙雕像、5个黄金甲虫和5个陶土甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' WHERE `ID` = 8710 AND `LogDescription` = '将1件其拉装饰护裙、2个玛瑙雕像、5个黄金甲虫和5个陶土甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '将1件其拉尖刺刀柄、2个碧蓝雕像、5个银质甲虫和5个白骨甲虫交给希利苏斯的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。' WHERE `ID` = 8712 AND `LogDescription` = '将1件其拉尖刺护裙、2个碧蓝雕像、5个银质甲虫和5个白骨甲虫交给安其拉甲虫之墙后的守望者哈尔洛。你必须在塞纳里奥议会中达到崇拜声望才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只亚什沙行者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 II才能完成这个任务。' WHERE `ID` = 8771 AND `LogDescription` = '击杀30只亚什沙行者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 II才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只佐拉守卫，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 VI才能完成这个任务。' WHERE `ID` = 8772 AND `LogDescription` = '击杀30只佐拉守卫，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 VI才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只雷戈伏击者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 VIII才能完成这个任务。' WHERE `ID` = 8774 AND `LogDescription` = '击杀30只雷戈伏击者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 VIII才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只雷戈制奴者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 X才能完成这个任务。' WHERE `ID` = 8776 AND `LogDescription` = '击杀30只雷戈制奴者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 X才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '击杀30只雷戈掘洞者，然后向塞纳里奥要塞的指挥官玛尔利斯覆命。你还必须带著作战任务简报 XI才能完成这个任务。' WHERE `ID` = 8777 AND `LogDescription` = '击杀30只雷戈掘洞者，然后向塞纳里奥要塞的指挥官玛尔利斯复命。你还必须带着作战任务简报 XI才能完成这个任务。';
UPDATE `quest_template` SET `LogDescription` = '带4个纯水之球，4个特强抗毒药剂和4条烤鲑鱼带到希利苏斯给塞纳里奥城堡旅店的卡兰德拉斯。' WHERE `ID` = 8856 AND `LogDescription` = '把4份纯水之球、4份特效抗毒药剂和4份烤鲑鱼交给希利苏斯塞纳里奥要塞的卡兰德拉斯。';
UPDATE `quest_template` SET `LogDescription` = '杀死5名失心者暴徒和5名失心者无赖，然后向永歌森林的游侠戴戈利恩覆命。' WHERE `ID` = 8892 AND `LogDescription` = '杀死5名失心者暴徒和5名失心者无赖，然后向永歌森林的游侠戴戈利恩复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死6只法力蛇和6只以太魔，然后向永歌森林达斯维瑟广场的看守者维林森覆命。' WHERE `ID` = 8894 AND `LogDescription` = '杀死6只法力蛇和6只以太魔，然后向永歌森林达斯维瑟广场的看守者维林森复命。';
UPDATE `quest_template` SET `LogDescription` = '找到并杀死北部圣所的勘察员安维瓦德，再向永歌森林的艾尔顿·桑布兰德回报。' WHERE `ID` = 8896 AND `LogDescription` = '找到并杀死位于北部圣殿中的Prospector Anvilward，向永歌森林中的Aeldon Sunbrand复命。';
UPDATE `quest_template` SET `LogDescription` = '在厄运之槌和黑石塔的食人魔身上收集25串食人魔珠串，然后回去向厄运之槌图书馆内的法尔林·树影覆命。' WHERE `ID` = 8949 AND `LogDescription` = '在厄运之槌和黑石塔的食人魔身上收集25串食人魔珠串，然后回去向厄运之槌图书馆内的法尔林·树影复命。';
UPDATE `quest_template` SET `LogDescription` = '带上一双光铸战靴、一条光铸腿铠和一副光铸肩铠，回去向铁炉堡的德莉亚娜覆命。' WHERE `ID` = 8954 AND `LogDescription` = '带上一双光铸战靴、一条光铸腿铠和一副光铸肩铠，回去向铁炉堡的德莉亚娜复命。';
UPDATE `quest_template` SET `LogDescription` = '收集伊森迪奥斯的余炭、艾博希尔灰烬和灰烬公爵的残渣，并从银色黎明军需官那儿购买一只空火盆，然后将这些东西交给黑石山的不德利。' WHERE `ID` = 8961 AND `LogDescription` = '收集伊森迪奥斯的余炭、艾博希尔灰烬和灰烬公爵的残渣，并从银色黎明军需官那儿购买一只空火盆，然后将这些东西交给黑石山的伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '拿到放逐者的灵魂灰烬，把它交给黑石山的不德利。' WHERE `ID` = 8965 AND `LogDescription` = '拿到放逐者的灵魂灰烬，把它交给黑石山的伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '使用召唤火盆召唤出伊萨利恩的灵魂，然后杀掉她。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给不德利。' WHERE `ID` = 8967 AND `LogDescription` = '使用召唤火盆召唤出伊萨利恩的灵魂，然后杀掉她。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '使用召唤火盆召唤出库尔莫克的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给黑石山的不德利。' WHERE `ID` = 8969 AND `LogDescription` = '使用召唤火盆召唤出库尔莫克的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克饰品的左瓣还给黑石山的伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '前往尘泥沼泽的奥卡兹岛，从斯塔莎兹纳迦身上收集20份血藻，然后返回黑石山的不德利那儿。' WHERE `ID` = 8970 AND `LogDescription` = '前往尘泥沼泽的奥卡兹岛，从斯塔莎兹纳迦身上收集20份血藻，然后返回黑石山的伯德雷那儿。';
UPDATE `quest_template` SET `LogDescription` = '使用召唤火盆召唤出伊萨莉恩的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给不德利。' WHERE `ID` = 8990 AND `LogDescription` = '使用召唤火盆召唤出伊萨莉恩的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '使用召唤火盆召唤出亚雷恩和索托斯的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给黑石山的不德利。' WHERE `ID` = 8991 AND `LogDescription` = '使用召唤火盆召唤出亚雷恩和索托斯的灵魂，然后杀掉他。完成之后，将召唤火盆与瓦塔拉克公爵的饰品还给黑石山的伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '从黑石塔的兽人那儿收集40副黑石护腕，把它们和一瓶超级能量合剂一起交给黑石山的不德利。' WHERE `ID` = 8994 AND `LogDescription` = '从黑石塔的兽人那儿收集40副黑石护腕，把它们和一瓶超级能量合剂一起交给黑石山的伯德雷。';
UPDATE `quest_template` SET `LogDescription` = '带上一双虔诚软鞋、一条虔诚长裙和一副虔诚衬肩，回去向奥格瑞玛的莫克瓦尔覆命。' WHERE `ID` = 9019 AND `LogDescription` = '带上一双虔诚软鞋、一条虔诚长裙和一副虔诚衬肩，回去向奥格瑞玛的莫克瓦尔复命。';
UPDATE `quest_template` SET `LogDescription` = '收集一些血帽和格里什钉刺，然后向托尔瓦·寻路者覆命。' WHERE `ID` = 9052 AND `LogDescription` = '收集一些血帽和格里什钉刺，然后向托尔瓦·寻路者复命。';
UPDATE `quest_template` SET `LogDescription` = '确定你摧毁了那座塔!' WHERE `ID` = 9065 AND `LogDescription` = '确定你摧毁了那座塔！';
UPDATE `quest_template` SET `LogDescription` = '购买一瓶日光陈酿、一些魔泉美味和一捆烟花，然后向永歌森林萨瑟利尔庄园的萨瑟利尔男爵覆命。' WHERE `ID` = 9067 AND `LogDescription` = '购买一瓶日光陈酿、一些魔泉美味和一捆烟花，然后向永歌森林萨瑟利尔庄园的萨瑟利尔男爵复命。';
UPDATE `quest_template` SET `LogDescription` = '将奥尔达隆的头颅交给永歌森林阳帆港附近的维雷迪斯·雪晨。' WHERE `ID` = 9076 AND `LogDescription` = '将奥尔达隆的徽记交给永歌森林阳帆港附近的维雷迪斯·雪晨。';
UPDATE `quest_template` SET `LogDescription` = '东瘟疫之地圣光之愿礼拜堂的施怒者麦特斯将为你制作瘟疫之心便鞋，只要你将下列物品带给他：1双被亵渎的便鞋，12个受战争破坏的布甲碎片，2块月布和3块熟化毛皮。' WHERE `ID` = 9107 AND `LogDescription` = '如果你将1双被玷污的便鞋、12块布衣碎片、2张月布和3个熟化毛皮交给东瘟疫之地圣光之愿礼拜堂的愤怒者玛塔乌斯，他会为你制作一双瘟疫之心便鞋。';
UPDATE `quest_template` SET `LogDescription` = '东瘟疫之地圣光之愿礼拜堂的洛汉要30个白骨碎片。' WHERE `ID` = 9126 AND `LogDescription` = '东瘟疫之地圣光之愿礼拜堂的杀手洛汉要30块白骨碎片。';
UPDATE `quest_template` SET `LogDescription` = '租用飞行服务前往银月城，并将军需官雷米尔的货运清单交给银月城的萨斯雷·蓝空。' WHERE `ID` = 9133 AND `LogDescription` = '租用飞行服务转至银月城，并将军需官雷米尔的货运清单交给银月城的萨斯雷·蓝空。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个蛛怪卫兵，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。' WHERE `ID` = 9138 AND `LogDescription` = '杀死10个蛛怪卫兵，然后向幽魂之地塔奎林的奥术师范迪瑞尔复命。';
UPDATE `quest_template` SET `LogDescription` = '在金雾村消灭6个奎尔多雷鬼魂和4个奎尔多雷怨灵，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。' WHERE `ID` = 9139 AND `LogDescription` = '在金雾村消灭6个奎尔多雷鬼魂和4个奎尔多雷怨灵，然后向幽魂之地塔奎林的奥术师范迪瑞尔复命。';
UPDATE `quest_template` SET `LogDescription` = '收集6只塞布索雷巨魔耳朵，把它们交给幽魂之地的游侠瓦兰娜。' WHERE `ID` = 9143 AND `LogDescription` = '收集6个塞布索雷巨魔标记，把它们交给幽魂之地的游侠瓦兰娜。';
UPDATE `quest_template` SET `LogDescription` = '魔导师戴伦尼斯要你前往塔奎林以西的月亮圣殿，从那里的奥术吞噬者和法力流窜者身上取回8份晶化法力精华。' WHERE `ID` = 9150 AND `LogDescription` = '魔导师戴伦尼斯要你转至塔奎林以西的月亮圣殿，从那里的奥术吞噬者和法力流窜者身上取回8份晶化法力精华。';
UPDATE `quest_template` SET `LogDescription` = '查看你的地图找到受天谴军团攻击的区域。前往那里并击败附近的天谴军团以破坏一个亡域。带回10个他们的亡域之石给东瘟疫之地，圣光之愿礼拜堂的指挥官汤玛士·海勒瑞。' WHERE `ID` = 9153 AND `LogDescription` = '在你的地图上寻找天灾入侵的地区。击败浮空城周围的天灾士兵，摧毁一处浮空城。将10块死灵石交给东瘟疫之地圣光之愿礼拜堂的指挥官托马斯·海勒拉。';
UPDATE `quest_template` SET `LogDescription` = '将银色黎明召集令布告交给在东瘟疫之地圣光之愿礼拜堂的名册保管者。' WHERE `ID` = 9154 AND `LogDescription` = '将征兵公告交给东瘟疫之地圣光之愿礼拜堂的名单登记员。';
UPDATE `quest_template` SET `LogDescription` = '在幽魂之地搜寻并杀死纳克雷洛特和卢兹兰，将他们的头颅交给塔奎林的亡灵哨兵拉提尔换取奖励。' WHERE `ID` = 9156 AND `LogDescription` = '在幽魂之地搜寻并杀死纳克雷洛特和卢兹兰，将他们的徽记交给塔奎林的亡灵哨兵拉提尔换取奖励。';
UPDATE `quest_template` SET `LogDescription` = '前往幽魂之地的晨星之塔搜寻任何关于达尔坎的过去的线索。' WHERE `ID` = 9161 AND `LogDescription` = '转至幽魂之地的晨星之塔搜寻任何关于达尔坎的过去的线索。';
UPDATE `quest_template` SET `LogDescription` = '窃取暗夜精灵计划表：安达洛斯、暗夜精灵计划表：安欧维恩和暗夜精灵计划表：监视辛多雷，然后向幽魂之地塔奎林的奥莉菲洛丝夫人覆命。' WHERE `ID` = 9163 AND `LogDescription` = '窃取暗夜精灵计划表：安达洛斯、暗夜精灵计划表：安欧维恩和暗夜精灵计划表：监视辛多雷，然后向幽魂之地塔奎林的奥莉菲洛丝夫人复命。';
UPDATE `quest_template` SET `LogDescription` = '前往塔奎林，从药剂师雷兹特恩那儿拿到雷兹特恩的疗伤药膏，然后前往戴索姆，救治学徒瓦尼斯、药剂师恩尼斯和游侠维多兰。完成任务之后返回太阳圣殿找奥术师亚尼达领取奖励。' WHERE `ID` = 9164 AND `LogDescription` = '转至塔奎林，从药剂师雷兹特恩那儿拿到雷兹特恩的疗伤药膏，然后转至戴索姆，救治学徒瓦尼斯、药剂师恩尼斯和游侠维多兰。完成任务之后返回太阳圣殿找奥术师亚尼达领取奖励。';
UPDATE `quest_template` SET `LogDescription` = '进入戴索姆杀死达尔坎，将他的头颅交给幽魂之地太阳圣殿的魔导师坎迪瑞斯。' WHERE `ID` = 9167 AND `LogDescription` = '进入戴索姆杀死达尔坎，将他的徽记交给幽魂之地太阳圣殿的魔导师坎迪瑞斯。';
UPDATE `quest_template` SET `LogDescription` = '获取水晶控制宝珠，用它关闭安欧维恩的暗夜精灵月亮水晶，然后向幽魂之地安泰拉斯的魔导师塞拉斯托覆命。' WHERE `ID` = 9169 AND `LogDescription` = '获取水晶控制宝珠，用它关闭安欧维恩的暗夜精灵月亮水晶，然后向幽魂之地安泰拉斯的魔导师塞拉斯托复命。';
UPDATE `quest_template` SET `LogDescription` = '魔导师伊东尼斯要你前往戴索姆杀死黑衣玛索菲特、欺诈者尤瑞恩、放血者鲍尔古斯和堕落者米尔杜兰，完成任务后回到幽魂之地的太阳圣殿向他覆命。' WHERE `ID` = 9170 AND `LogDescription` = '魔导师伊东尼斯要你转至戴索姆杀死黑衣玛索菲特、欺诈者尤瑞恩、放血者鲍尔古斯和堕落者米尔杜兰，完成任务后回到幽魂之地的太阳圣殿向他复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个戴索姆侍僧和8个堕落游侠，然后向塔奎林的高级执行官玛尔伦覆命。' WHERE `ID` = 9173 AND `LogDescription` = '杀死8个戴索姆侍僧和8个堕落游侠，然后向塔奎林的高级执行官玛尔伦复命。';
UPDATE `quest_template` SET `LogDescription` = '格兰尼斯·月晨要你潜入日冕村东面的湖底，对海潮掌控祭坛使用你手中的一堆勋章。杀死你召唤出的元素生物阿奎艾森，然后向格兰尼斯覆命。' WHERE `ID` = 9174 AND `LogDescription` = '格兰尼斯·月晨要你潜入日冕村东面的湖底，对海潮掌控祭坛使用你手中的一堆勋章。杀死你召唤出的元素生物阿奎艾森，然后向格兰尼斯复命。';
UPDATE `quest_template` SET `LogDescription` = '前往鲜血通灵塔和鬼嚎通灵塔寻找光芒之石和烈焰之石，然后向太阳圣殿的魔导师坎迪瑞斯覆命。' WHERE `ID` = 9176 AND `LogDescription` = '转至鲜血通灵塔和鬼嚎通灵塔寻找光芒之石和烈焰之石，然后向太阳圣殿的魔导师坎迪瑞斯复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个黑爪豺狼人、6个黑爪食腐者和4个黑爪萨满祭司，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯覆命。' WHERE `ID` = 9192 AND `LogDescription` = '杀死8个黑爪豺狼人、6个黑爪食腐者和4个黑爪萨满祭司，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯复命。';
UPDATE `quest_template` SET `LogDescription` = '调查阿曼尼墓穴并烧毁10具巨魔木乃伊残骸，然后向幽魂之地塔奎林的顾问瓦尔文覆命。' WHERE `ID` = 9193 AND `LogDescription` = '调查阿曼尼墓穴并烧毁10具巨魔木乃伊残骸，然后向幽魂之地塔奎林的顾问瓦尔文复命。';
UPDATE `quest_template` SET `LogDescription` = '收集8个巨魔的邪符，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯覆命。' WHERE `ID` = 9199 AND `LogDescription` = '收集8个巨魔的邪符，然后向幽魂之地塔奎林的亡灵哨兵玛尔特迪斯复命。';
UPDATE `quest_template` SET `LogDescription` = '收集3把猎头者战斧、3把暗影施法者钉锤、3只驭豹者之爪和3根妖术师法杖，然后向远行者营地的赫里奥斯中尉覆命。' WHERE `ID` = 9214 AND `LogDescription` = '收集3把猎头者战斧、3把暗影施法者钉锤、3只驭豹者之爪和3根妖术师法杖，然后向远行者营地的赫里奥斯中尉复命。';
UPDATE `quest_template` SET `LogDescription` = '前往戴索姆杀死5个达尔坎之眼、6个蛛怪百夫长和6个恸哭者，然后向幽魂之地太阳圣殿的魔导师伊东尼斯覆命。' WHERE `ID` = 9220 AND `LogDescription` = '转至戴索姆杀死5个达尔坎之眼、6个蛛怪百夫长和6个恸哭者，然后向幽魂之地太阳圣殿的魔导师伊东尼斯复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死4个腐肢劫掠者和4个黑暗怨灵，然后向永歌森林晴风村的游侠萨蕾恩覆命。' WHERE `ID` = 9252 AND `LogDescription` = '杀死4个腐肢劫掠者和4个黑暗怨灵，然后向永歌森林晴风村的游侠萨蕾恩复命。';
UPDATE `quest_template` SET `LogDescription` = '前往永歌森林西南方的焦痕谷寻找拉莉亚娜·河风。' WHERE `ID` = 9258 AND `LogDescription` = '转至永歌森林西南方的焦痕谷寻找拉莉亚娜·河风。';
UPDATE `quest_template` SET `LogDescription` = '在附近的湖泊周围杀死8个复仇的幽灵和8个贪婪的幽灵，然后向远行者营地的游侠克雷安覆命。' WHERE `ID` = 9274 AND `LogDescription` = '在附近的湖泊周围杀死8个复仇的幽灵和8个贪婪的幽灵，然后向远行者营地的游侠克雷安复命。';
UPDATE `quest_template` SET `LogDescription` = '前往塞布努瓦的巨魔营地，给他们的食物中投毒，然后向远行者营地的药剂师温努图斯覆命。' WHERE `ID` = 9275 AND `LogDescription` = '转至塞布努瓦的巨魔营地，给他们的食物中投毒，然后向远行者营地的药剂师温努图斯复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个暗松影法师和8个暗松猎头者，然后向远行者营地的远行者索兰娜覆命。' WHERE `ID` = 9276 AND `LogDescription` = '杀死8个暗松影法师和8个暗松猎头者，然后向远行者营地的远行者索兰娜复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个暗松驭豹者和10个暗松妖术师，然后向远行者营地的远行者索兰娜覆命。' WHERE `ID` = 9277 AND `LogDescription` = '杀死10个暗松驭豹者和10个暗松妖术师，然后向远行者营地的远行者索兰娜复命。';
UPDATE `quest_template` SET `LogDescription` = '将安曼谷礼物兑奖券交给安曼谷失事地点船内的乔莱尔。' WHERE `ID` = 9278 AND `LogDescription` = '将碧蓝岗哨礼品券交给碧蓝岗哨的亚埃雷尔。';
UPDATE `quest_template` SET `LogDescription` = '杀死10只巨型纺丝蜘蛛和10只鬼爪破坏者，然后向幽魂之地安迪尔林庄园的学徒沃尔伊覆命。' WHERE `ID` = 9281 AND `LogDescription` = '杀死10只巨型纺丝蜘蛛和10只鬼爪破坏者，然后向幽魂之地安迪尔林庄园的学徒沃尔伊复命。';
UPDATE `quest_template` SET `LogDescription` = '使用你的“纳鲁的赐福”这一能力拯救埃门谷中的任意一名德莱尼幸存者，然后向埃门谷坠毁点的扎尔杜覆命。' WHERE `ID` = 9283 AND `LogDescription` = '使用你的“纳鲁的赐福”这一能力拯救埃门谷中的任意一名德莱尼幸存者，然后向埃门谷坠毁点的扎尔杜复命。';
UPDATE `quest_template` SET `LogDescription` = '将中和媒介散布在辐射能量水晶旁，然后向埃门谷坠毁点的植物学家塔蕾克丝覆命。' WHERE `ID` = 9294 AND `LogDescription` = '将中和媒介散布在辐射能量水晶旁，然后向埃门谷坠毁点的植物学家塔蕾克丝复命。';
UPDATE `quest_template` SET `LogDescription` = '将暗淡的亡域之石送给某人。' WHERE `ID` = 9296 AND `LogDescription` = 'Deliver the Dim Necrotic Stone to SOMEONE.';
UPDATE `quest_template` SET `LogDescription` = '对6只木巢枭兽使用疫苗水晶，然后向埃门谷坠毁点的守备官奥达尔覆命。' WHERE `ID` = 9303 AND `LogDescription` = '对6只木巢枭兽使用疫苗水晶，然后向埃门谷坠毁点的守备官奥达尔复命。';
UPDATE `quest_template` SET `LogDescription` = '收集4份发射器备用零件，然后向埃门谷坠毁点的技师沙娜安覆命。' WHERE `ID` = 9305 AND `LogDescription` = '收集4份发射器备用零件，然后向埃门谷坠毁点的技师沙娜安复命。';
UPDATE `quest_template` SET `LogDescription` = '和安曼谷失事地点的复仇者艾德谈谈。' WHERE `ID` = 9306 AND `LogDescription` = '和埃门谷失事地点的复仇者艾德谈谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死14个突变的枭兽，再回到安曼谷的失事地点找复仇者艾德。' WHERE `ID` = 9307 AND `LogDescription` = '杀死14个突变的枭兽，再回到埃门谷的失事地点找复仇者艾德。';
UPDATE `quest_template` SET `LogDescription` = '将血精灵护符带到安曼谷交给失事地点的复仇者艾德。' WHERE `ID` = 9308 AND `LogDescription` = '将血精灵护符带到埃门谷交给失事地点的复仇者艾德。';
UPDATE `quest_template` SET `LogDescription` = '杀死阿诺克苏塔，然后向幽魂之地塔奎林的奥术师范迪瑞尔覆命。' WHERE `ID` = 9315 AND `LogDescription` = '杀死阿诺克苏塔，然后向幽魂之地塔奎林的奥术师范迪瑞尔复命。';
UPDATE `quest_template` SET `LogDescription` = '将达尔坎的头颅交给银月城的洛瑟玛·塞隆。' WHERE `ID` = 9328 AND `LogDescription` = '将达尔坎的徽记交给银月城的洛瑟玛·塞隆。';
UPDATE `quest_template` SET `LogDescription` = '猎鹰岗哨的游侠队长维恩雷要你前往猎鹰岗哨以东的大裂隙，杀死8个石镰幼崽和3个石镰突击者。' WHERE `ID` = 9340 AND `LogDescription` = '猎鹰岗哨的游侠队长维恩雷要你转至猎鹰岗哨以东的大裂隙，杀死8个石镰幼崽和3个石镰突击者。';
UPDATE `quest_template` SET `LogDescription` = '索尔玛的警备队长克朗克要你帮他从饥饿的地狱野猪那里弄到10个鼓起的地狱野猪尸体。' WHERE `ID` = 9346 AND `LogDescription` = '萨尔玛的警备队长克朗克要你帮他从饥饿的地狱野猪那里弄到10个鼓起的地狱野猪尸体。';
UPDATE `quest_template` SET `LogDescription` = '将悸动的虚无行者精华带给索尔玛的马琥蓝·胖蹄。' WHERE `ID` = 9347 AND `LogDescription` = '将悸动的虚无行者精华带给萨尔玛的马琥蓝·胖蹄。';
UPDATE `quest_template` SET `LogDescription` = '前往鹰翼广场西南方的西部圣殿击败在那一带出现的入侵者，然后将你发现的情况汇报给魔网监护者薇兰妮亚。' WHERE `ID` = 9352 AND `LogDescription` = '转至鹰翼广场西南方的西部圣殿击败在那一带出现的入侵者，然后将你发现的情况汇报给魔网监护者薇兰妮亚。';
UPDATE `quest_template` SET `LogDescription` = '从突变的裂蹄身上收集8块裂蹄皮和8个裂蹄腱。等你弄到了材料把它们带给荣誉堡的休夫利。' WHERE `ID` = 9354 AND `LogDescription` = '杀死一些暴怒的裂蹄牛，收集8张裂蹄牛的皮和8根裂蹄牛的肌腱，将它们交给荣耀堡的哈姆菲。';
UPDATE `quest_template` SET `LogDescription` = '杀死15只游荡的硬壳穿地虫，然后向荣耀堡的工头比格姆斯覆命。' WHERE `ID` = 9355 AND `LogDescription` = '杀死15只游荡的硬壳穿地虫，然后向荣耀堡的工头比格姆斯复命。';
UPDATE `quest_template` SET `LogDescription` = '对艾萨拉的恶鞭纳迦使用变形术，然后杀死几秒钟后出现的相似体。当你杀了50个相似体后，回去向大法师克希雷姆覆命。' WHERE `ID` = 9364 AND `LogDescription` = '对艾萨拉的恶鞭纳迦使用变形术，然后杀死几秒钟后出现的相似体。当你杀了50个相似体后，回去向大法师克希雷姆复命。';
UPDATE `quest_template` SET `LogDescription` = '将暴风城烈焰交给$N。' WHERE `ID` = 9365 AND `LogDescription` = '将暴风城烈焰交给(NAME)。';
UPDATE `quest_template` SET `LogDescription` = '猎鹰岗哨的阴沉的利亚森要你前往阿茍纳之池，从恐惧魔身上收集6份邪血样本。' WHERE `ID` = 9366 AND `LogDescription` = '猎鹰岗哨的阴沉的利亚森要你转至阿苟纳之池，从恐惧魔身上收集6份邪血样本。';
UPDATE `quest_template` SET `LogDescription` = '从附近的峡谷蛾身上收集8瓶蛾血，然后向埃门谷坠毁点的普罗尼图斯覆命。' WHERE `ID` = 9369 AND `LogDescription` = '从附近的峡谷蛾身上收集8瓶蛾血，然后向埃门谷坠毁点的普罗尼图斯复命。';
UPDATE `quest_template` SET `LogDescription` = '前往阿茍纳之池，将信号宝石放置在阿茍纳祭坛附近，击败被召唤出来的德莱尼学者。完成任务后返回猎鹰岗哨，将信号宝石交还给阴沉的利亚森。' WHERE `ID` = 9370 AND `LogDescription` = '转至阿苟纳之池，将信号宝石放置在阿苟纳祭坛附近，击败被召唤出来的德莱尼学者。完成任务后返回猎鹰岗哨，将信号宝石交还给阴沉的利亚森。';
UPDATE `quest_template` SET `LogDescription` = '受伤的血精灵朝圣者在尘羽峡谷宿营时遭到了钢牙掠食者的袭击。前往那处营地寻找丢失的背包。' WHERE `ID` = 9376 AND `LogDescription` = '受伤的血精灵朝圣者在尘羽峡谷宿营时遭到了钢牙掠食者的袭击。转至那处营地寻找丢失的背包。';
UPDATE `quest_template` SET `LogDescription` = '杀死15只刺毛裂蹄再回到特尔哈曼神庙的‘智者’阿曼那里。' WHERE `ID` = 9382 AND `LogDescription` = '杀掉15个Bristlehide Clefthoof，向塔哈玛特神殿的Wise Amaan复命。';
UPDATE `quest_template` SET `LogDescription` = '在失控的虚空行者受伤之后对其使用净化水晶，然后返回塔哈玛特神殿向艾尔萨娜覆命。' WHERE `ID` = 9383 AND `LogDescription` = '在失控的虚空行者受伤之后对其使用净化水晶，然后返回塔哈玛特神殿向艾尔萨娜复命。';
UPDATE `quest_template` SET `LogDescription` = '前往永歌森林的达斯维瑟广场寻找看守者维林森。' WHERE `ID` = 9394 AND `LogDescription` = '转至永歌森林的达斯维瑟广场寻找看守者维林森。';
UPDATE `quest_template` SET `LogDescription` = '和荣誉堡的军队指挥者达纳斯·托尔贝恩谈谈。' WHERE `ID` = 9408 AND `LogDescription` = '与荣耀堡的远征军指挥官达纳斯·托尔贝恩谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '找到一份水晶尘，将其送到水晶尘萃取器那里，然后向佐拉虫巢外联盟营地的布鲁沃尔元帅覆命。' WHERE `ID` = 9419 AND `LogDescription` = '找到一份水晶尘，将其送到水晶尘萃取器那里，然后向佐拉虫巢外联盟营地的布鲁沃尔元帅复命。';
UPDATE `quest_template` SET `LogDescription` = '找到一份水晶尘，将其送到水晶尘萃取器那里，然后向雷戈虫巢外部落营地的吉里卡将军覆命。' WHERE `ID` = 9422 AND `LogDescription` = '找到一份水晶尘，将其送到水晶尘萃取器那里，然后向雷戈虫巢外部落营地的吉里卡将军复命。';
UPDATE `quest_template` SET `LogDescription` = '前往阿茍纳之池，对阿茍纳的尸体使用净化水瓶。当阿茍纳的精华被净化之后，回去向智者阿曼恩覆命。' WHERE `ID` = 9427 AND `LogDescription` = '转至阿苟纳之池，对阿苟纳的尸体使用净化水瓶。当阿苟纳的精华被净化之后，回去向智者阿曼恩复命。';
UPDATE `quest_template` SET `LogDescription` = '在千针石林边界靠近萨兰纳尔的一处灌木从中找到隐蔽的控制台，并在那里控制机器助手3000型进入萨兰纳尔收集一份月亮井的水，然后把水交给白沙岗哨的维兹罗。' WHERE `ID` = 9433 AND `LogDescription` = '在千针石林边界靠近萨兰纳尔的一处灌木丛中找到隐蔽的控制台，并在那里控制机器助手3000型进入萨兰纳尔收集一份月亮井的水，然后把水交给白沙岗哨的维兹罗。';
UPDATE `quest_template` SET `LogDescription` = '前往北点哨塔，从塞拉摩军队手中夺回黎明号的货物，搭救大副伊萨妮亚，然后返回蕨墙村向巴尔兰达·新星覆命。' WHERE `ID` = 9437 AND `LogDescription` = '转至北点哨塔，从塞拉摩军队手中夺回黎明号的货物，搭救大副伊萨妮亚，然后返回蕨墙村向巴尔兰达·新星复命。';
UPDATE `quest_template` SET `LogDescription` = '前往奥格瑞玛，将纳兹格雷尔的来信交给萨尔。' WHERE `ID` = 9438 AND `LogDescription` = '转至奥格瑞玛，将纳兹格雷尔的来信交给萨尔。';
UPDATE `quest_template` SET `LogDescription` = '从苦痛堡垒中夺回顾问的背包和顾问的细剑，然后向卡加斯的顾问萨洛法斯覆命。' WHERE `ID` = 9439 AND `LogDescription` = '从苦痛堡垒中夺回顾问的背包和顾问的细剑，然后向卡加斯的顾问萨洛法斯复命。';
UPDATE `quest_template` SET `LogDescription` = '将邪恶侵蚀的食物喂给被失落者捕获的猎物。然后将剩余的饲料带回去交给悲伤沼泽斯通纳德的瑟尔希·暗歌。' WHERE `ID` = 9440 AND `LogDescription` = '将邪恶侵蚀的食物喂给被失落者捕获的猎物。然后将剩馀的饲料带回去交给悲伤沼泽斯通纳德的瑟尔希·暗歌。';
UPDATE `quest_template` SET `LogDescription` = '亵渎乌瑟尔之墓，并向西瘟疫之地亡灵壁垒的麦拉·黎明之刃覆命。' WHERE `ID` = 9444 AND `LogDescription` = '亵渎乌瑟尔之墓，并向西瘟疫之地亡灵壁垒的麦拉·黎明之刃复命。';
UPDATE `quest_template` SET `LogDescription` = '护送学者特卢恩前往西瘟疫之地的乌瑟尔之墓，然后与西瘟疫之地寒风营地的高阶牧师玛多妮尔谈一谈。' WHERE `ID` = 9446 AND `LogDescription` = '护送学者特卢恩转至西瘟疫之地的乌瑟尔之墓，然后与西瘟疫之地冰风岗的高阶牧师玛多妮尔谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死3名被诅咒的失落者，然后向悲伤沼泽避难所的学者阿弗恩覆命。' WHERE `ID` = 9448 AND `LogDescription` = '杀死3名被诅咒的失落者，然后向悲伤沼泽避难所的学者阿弗恩复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死4个躁动的大地之灵，然后向埃门谷的元素圣谷中的峡谷之灵覆命。' WHERE `ID` = 9450 AND `LogDescription` = '杀死4个躁动的大地之灵，然后向埃门谷的元素圣谷中的峡谷之灵复命。';
UPDATE `quest_template` SET `LogDescription` = '到蓝谜岛和蓝色守望的塔奴蓝谈谈。' WHERE `ID` = 9462 AND `LogDescription` = '与秘蓝岛上的碧蓝岗哨中的图伦谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '前往羽须的小屋，若他在家的话，拜访他；若他不在，那么调查一下他去了哪里。' WHERE `ID` = 9469 AND `LogDescription` = '转至羽须的小屋，若他在家的话，拜访他；若他不在，那么调查一下他去了哪里。';
UPDATE `quest_template` SET `LogDescription` = '取得光明使者的印记，然后把它交给西瘟疫之地寒风营地的学者特卢恩。' WHERE `ID` = 9474 AND `LogDescription` = '取得光明使者的印记，然后把它交给西瘟疫之地冰风岗的学者特卢恩。';
UPDATE `quest_template` SET `LogDescription` = '收集5枚狮鹫卵，然后向鹰巢山的鲁雷斯大使覆命。' WHERE `ID` = 9475 AND `LogDescription` = '收集5枚狮鹫卵，然后向鹰巢山的鲁雷斯大使复命。';
UPDATE `quest_template` SET `LogDescription` = '前往沙德拉洛一带寻找羽须的踪迹。' WHERE `ID` = 9476 AND `LogDescription` = '转至沙德拉洛一带寻找羽须的踪迹。';
UPDATE `quest_template` SET `LogDescription` = '使用驯兽棒驯服一只疯狂的龙鹰，然后向达恩·晨行者中尉覆命。' WHERE `ID` = 9484 AND `LogDescription` = '使用驯兽棒驯服一只疯狂的龙鹰，然后向达恩·晨行者中尉复命。';
UPDATE `quest_template` SET `LogDescription` = '使用驯兽棒驯服一只迷雾蝠，然后向达恩·晨行者中尉覆命。' WHERE `ID` = 9485 AND `LogDescription` = '使用驯兽棒驯服一只迷雾蝠，然后向达恩·晨行者中尉复命。';
UPDATE `quest_template` SET `LogDescription` = '使用驯兽棒驯服一只老魔泉豹，然后向达恩·晨行者中尉覆命。' WHERE `ID` = 9486 AND `LogDescription` = '使用驯兽棒驯服一只老魔泉豹，然后向达恩·晨行者中尉复命。';
UPDATE `quest_template` SET `LogDescription` = '前往阿曼尼墓穴取回陪葬的金戒指，然后向塔奎林的艾拉兰覆命。' WHERE `ID` = 9491 AND `LogDescription` = '转至阿曼尼墓穴取回陪葬的金戒指，然后向塔奎林的艾拉兰复命。';
UPDATE `quest_template` SET `LogDescription` = '将塔希恩的头颅交给秘血岛藏帆暗礁的阿奎欧斯。' WHERE `ID` = 9508 AND `LogDescription` = '将塔希恩的徽记交给秘血岛藏帆暗礁的阿奎欧斯。';
UPDATE `quest_template` SET `LogDescription` = '杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷林歌神殿的守备官维达尔覆命。' WHERE `ID` = 9516 AND `LogDescription` = '杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷林歌神殿的守备官维达尔复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷林歌神殿的守备官维达尔覆命。' WHERE `ID` = 9522 AND `LogDescription` = '杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷林歌神殿的守备官维达尔复命。';
UPDATE `quest_template` SET `LogDescription` = '秘蓝岛奥德修斯营地的海军上将奥德修斯要求你监视吉兹尔与叛徒的会面与谈话。$B$B确认叛徒的身份之后回去向他覆命。' WHERE `ID` = 9531 AND `LogDescription` = '秘蓝岛奥德修斯营地的海军上将奥德修斯要求你监视吉兹尔与叛徒的会面与谈话。$B$B确认叛徒的身份之后回去向他复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷碎木岗哨的瓦鲁莎覆命。' WHERE `ID` = 9534 AND `LogDescription` = '杀死6个玛诺洛克鞭笞者、6个恶魔守卫和6个灼热的地狱火，然后向灰谷碎木岗哨的瓦鲁莎复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死戈加农和搜寻者迪亚索鲁斯，然后向灰谷碎木岗哨的瓦鲁莎覆命。' WHERE `ID` = 9536 AND `LogDescription` = '杀死戈加农和搜寻者迪亚索鲁斯。';
UPDATE `quest_template` SET `LogDescription` = '在刺臂村中释放8名止松俘虏。完成任务之后回到碧蓝岗哨，找止松部族的阿鲁古覆命。' WHERE `ID` = 9544 AND `LogDescription` = '在刺臂村中释放8名止松俘虏。完成任务之后回到碧蓝岗哨，找止松部族的阿鲁古复命。';
UPDATE `quest_template` SET `LogDescription` = '血色守望的复仇者艾乐希雅要你杀死10个纳兹维斯萨特，5个纳兹维斯盗贼，和5个纳兹维斯魔语。' WHERE `ID` = 9568 AND `LogDescription` = '血色守望的复仇者艾蕾希亚要你杀死10个纳兹维斯萨特，5个纳兹维斯盗贼，和5个纳兹维斯魔语。';
UPDATE `quest_template` SET `LogDescription` = '打开掠食者的牢笼，干掉死亡掠食者，然后向碧蓝岗哨的鲁安达覆命。' WHERE `ID` = 9582 AND `LogDescription` = '打开掠食者的牢笼，干掉死亡掠食者，然后向碧蓝岗哨的鲁安达复命。';
UPDATE `quest_template` SET `LogDescription` = '使用驯兽图腾驯化一只带刺的螃蟹，成功之后向女猎手凯拉·夜弓覆命。' WHERE `ID` = 9591 AND `LogDescription` = '使用驯兽图腾驯化一只带刺的螃蟹，成功之后向女猎手凯拉·夜弓复命。';
UPDATE `quest_template` SET `LogDescription` = '使用驯兽图腾驯化一只巨型林地陆行鸟，成功之后向女猎手凯拉·夜弓覆命。' WHERE `ID` = 9592 AND `LogDescription` = '使用驯兽图腾驯化一只巨型林地陆行鸟，成功之后向女猎手凯拉·夜弓复命。';
UPDATE `quest_template` SET `LogDescription` = '使用驯兽图腾驯化一只夜行豹，成功之后向女猎手凯拉·夜弓覆命。' WHERE `ID` = 9593 AND `LogDescription` = '使用驯兽图腾驯化一只夜行豹，成功之后向女猎手凯拉·夜弓复命。';
UPDATE `quest_template` SET `LogDescription` = '和艾克索达的乔欧谈谈。' WHERE `ID` = 9599 AND `LogDescription` = '和埃索达的乔欧谈谈。';
UPDATE `quest_template` SET `LogDescription` = '约尔希望你利用生命符记复活一个年轻的熊怪萨满祭司，然后回去向她覆命。' WHERE `ID` = 9600 AND `LogDescription` = '约尔希望你利用生命符记复活一个年轻的熊怪萨满祭司，然后回去向她复命。';
UPDATE `quest_template` SET `LogDescription` = '将卡特斯·暗叶的报告带给银月城的赛蓝尼斯。' WHERE `ID` = 9618 AND `LogDescription` = '将克尔图斯·暗叶的报告交给银月城的瑟兰尼斯。';
UPDATE `quest_template` SET `LogDescription` = '碧蓝岗哨的大主教梅内莱厄斯要求你将主教的命令交给埃索达门外的象群管理者妥拉留斯。' WHERE `ID` = 9623 AND `LogDescription` = '碧蓝岗哨的大主教梅内莱厄斯要求你将主教的命令交给埃索达门外的象群管理器妥拉留斯。';
UPDATE `quest_template` SET `LogDescription` = '与秘血岛的雷象管理者沃克汉谈一谈。' WHERE `ID` = 9625 AND `LogDescription` = '与秘血岛的雷象管理器沃克汉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '回到银月城，向洛瑟玛·塞隆覆命。' WHERE `ID` = 9627 AND `LogDescription` = '回到银月城，向洛瑟玛·塞隆复命。';
UPDATE `quest_template` SET `LogDescription` = '将介绍信交给女猎手凯拉·夜弓。' WHERE `ID` = 9632 AND `LogDescription` = '将介绍信交给秘蓝岛的女猎手凯拉·夜弓。';
UPDATE `quest_template` SET `LogDescription` = '杀掉10个秘血幼崽，然后向秘血岛凯希尔路口的雷象管理者沃克汉覆命。' WHERE `ID` = 9634 AND `LogDescription` = '杀掉10个秘血幼崽，然后向秘血岛凯希尔路口的雷象管理器沃克汉复命。';
UPDATE `quest_template` SET `LogDescription` = '夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的白须大使覆命。' WHERE `ID` = 9664 AND `LogDescription` = '夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的白须大使复命。';
UPDATE `quest_template` SET `LogDescription` = '夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的高莫克大使覆命。' WHERE `ID` = 9665 AND `LogDescription` = '夺取东瘟疫之地的皇冠哨塔、东墙哨塔、北地哨塔和病木林哨塔，然后向圣光之愿礼拜堂的高莫克大使复命。';
UPDATE `quest_template` SET `LogDescription` = '前往骑士领主布拉德瓦罗所描述的那座小岛，找到洞穴，并点亮火盆。当第一个试炼完成之后，向银月城的骑士领主布拉德瓦罗覆命。' WHERE `ID` = 9678 AND `LogDescription` = '转至骑士领主布拉德瓦罗所描述的那座小岛，找到洞穴，并点亮火盆。当第一个试炼完成之后，向银月城的骑士领主布拉德瓦罗复命。';
UPDATE `quest_template` SET `LogDescription` = '用穆鲁的能量装满微光容器，然后向银月城的骑士领主布拉德瓦罗覆命。' WHERE `ID` = 9684 AND `LogDescription` = '用血精灵魔导师身上的能量装满微光容器，然后向银月城的骑士领主布拉德瓦罗复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个炎鹰间谍，然后向秘血岗哨的守备官波鲁斯覆命。' WHERE `ID` = 9694 AND `LogDescription` = '杀死10个炎鹰间谍，然后向秘血岗哨的守备官波鲁斯复命。';
UPDATE `quest_template` SET `LogDescription` = '前往太阳传送站杀死5个虚空畸能，然后向秘血岗哨的守备官波鲁斯覆命。' WHERE `ID` = 9700 AND `LogDescription` = '转至太阳传送站杀死5个虚空畸能，然后向秘血岗哨的守备官波鲁斯复命。';
UPDATE `quest_template` SET `LogDescription` = '取回12箱医疗补给品，然后向秘血岗哨的守备官库卢斯覆命。' WHERE `ID` = 9703 AND `LogDescription` = '取回12箱医疗补给品，然后向秘血岗哨的守备官库卢斯复命。';
UPDATE `quest_template` SET `LogDescription` = '和骑士领主伯洛德瓦勒谈谈，学习如何召唤你的萨拉斯战马。' WHERE `ID` = 9712 AND `LogDescription` = '与骑士领主布拉德瓦罗交谈，学习如何召唤你的萨拉斯战马。';
UPDATE `quest_template` SET `LogDescription` = '再和女公爵·莉雅淳谈谈以接受她的推荐。' WHERE `ID` = 9722 AND `LogDescription` = '再次与索拉纳·血怒交谈，接受他对你的推荐。';
UPDATE `quest_template` SET `LogDescription` = '前往毒蛇湖搜寻抽水泵的踪迹，然后向塞纳里奥庇护所的伊谢尔·风歌汇报你的发现。' WHERE `ID` = 9731 AND `LogDescription` = '转至毒蛇湖搜寻抽水泵的踪迹，然后向塞纳里奥庇护所的伊谢尔·风歌汇报你的发现。';
UPDATE `quest_template` SET `LogDescription` = '回到赞格沼泽塞纳里奥避难所的伊斯欧·风咏那里。' WHERE `ID` = 9734 AND `LogDescription` = '返回向赞加沼泽塞纳里奥庇护所的Ysiel复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死12个虚空幼体，然后向秘血岗哨的守备官伊索姆覆命。' WHERE `ID` = 9741 AND `LogDescription` = '杀死12个虚空幼体，然后向秘血岗哨的守备官伊索姆复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个炎鹰火法师和10个炎鹰防御者，然后向秘血岗哨的守备官伊索姆覆命。' WHERE `ID` = 9746 AND `LogDescription` = '杀死10个炎鹰火法师和10个炎鹰防御者，然后向秘血岗哨的守备官伊索姆复命。';
UPDATE `quest_template` SET `LogDescription` = '塞纳里奥庇护所的伊卡因希望你前往暗泽村，杀死卡塔鲁、8个暗泽先知、6个暗泽巫医和6个暗泽神谕者。' WHERE `ID` = 9747 AND `LogDescription` = '塞纳里奥庇护所的伊卡因希望你转至暗泽村，杀死卡塔鲁、8个暗泽先知、6个暗泽巫医和6个暗泽神谕者。';
UPDATE `quest_template` SET `LogDescription` = '用水样瓶取回一份秘血岛水样，然后向秘血岗哨的守备官伊索姆覆命。' WHERE `ID` = 9748 AND `LogDescription` = '用水样瓶取回一份秘血岛水样，然后向秘血岗哨的守备官伊索姆复命。';
UPDATE `quest_template` SET `LogDescription` = '与秘血岗哨的被抓住的炎鹰间谍交谈，了解炎鹰的相关信息。完成任务后向主教埃德门图斯覆命。' WHERE `ID` = 9756 AND `LogDescription` = '与秘血岗哨的被抓住的炎鹰间谍交谈，了解炎鹰的相关信息。完成任务后向主教埃德门图斯复命。';
UPDATE `quest_template` SET `LogDescription` = '在爆破专家莱戈苏尝试摧毁矢量感应器的过程中保护他，并杀死希隆娜丝。完成任务后向秘血岗哨的主教埃德门图斯覆命。' WHERE `ID` = 9759 AND `LogDescription` = '在爆破专家莱戈苏尝试摧毁矢量感应器的过程中保护他，并杀死希隆娜丝。完成任务后向秘血岗哨的主教埃德门图斯复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个炎鹰破坏者和8个炎鹰侦察兵，然后向守备官营地的守备官考尔琳覆命。' WHERE `ID` = 9761 AND `LogDescription` = '杀死8个炎鹰破坏者和8个炎鹰侦察兵，然后向守备官营地的守备官考尔琳复命。';
UPDATE `quest_template` SET `LogDescription` = '搜寻斥候尤尔巴的下落。' WHERE `ID` = 9771 AND `LogDescription` = '在赞加沼泽的死亡泥潭搜寻斥候尤尔巴的下落。';
UPDATE `quest_template` SET `LogDescription` = '将祖莱的报告交给萨布拉金的暗影猎手德恩加。' WHERE `ID` = 9775 AND `LogDescription` = '将祖莱的报告交给赞加沼泽中萨布拉金的暗影猎手德恩加。';
UPDATE `quest_template` SET `LogDescription` = '与奥雷柏尔营地的伊库提谈一谈。' WHERE `ID` = 9776 AND `LogDescription` = '与赞加沼泽中奥雷柏尔营地的伊库提谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '不断杀死炎鹰血精灵，直到你找到炎鹰信函，然后向秘血岗哨的守备官波鲁斯覆命。' WHERE `ID` = 9779 AND `LogDescription` = '不断杀死炎鹰血精灵，直到你找到炎鹰信函，然后向秘血岗哨的守备官波鲁斯复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10只泥潭多头蛇，然后向泰雷多尔的海尔伦覆命。' WHERE `ID` = 9781 AND `LogDescription` = '杀死10只泥潭多头蛇，然后向泰雷多尔的海尔伦复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉10个沼牙撕裂者，然后向泰雷多尔的诺兰妮覆命。' WHERE `ID` = 9791 AND `LogDescription` = '杀掉10个沼牙撕裂者，然后向泰雷多尔的诺兰妮复命。';
UPDATE `quest_template` SET `LogDescription` = '采集3朵被污染的花朵，然后向埃门谷坠毁点的学徒维莎尔覆命。' WHERE `ID` = 9799 AND `LogDescription` = '采集3朵被污染的花朵，然后向埃门谷坠毁点的学徒维莎尔复命。';
UPDATE `quest_template` SET `LogDescription` = '纳葛兰，元素王座的元素师罗艾柏要你摧毁瓦吐森的污染精华和8个湖水元素。' WHERE `ID` = 9810 AND `LogDescription` = '杀死瓦图苏的污染精华和8个湖水涌动者，然后向纳格兰元素王座的元素师鲁艾普复命。';
UPDATE `quest_template` SET `LogDescription` = '将达尔坎的头颅交给银月城的洛瑟玛·塞隆。' WHERE `ID` = 9811 AND `LogDescription` = '将达尔坎的徽记交给银月城的洛瑟玛·塞隆。';
UPDATE `quest_template` SET `LogDescription` = '纳葛兰，元素王座的葛尔道格要你去摧毁10个痛苦的大地之灵。' WHERE `ID` = 9819 AND `LogDescription` = '纳格兰元素王座的戈达乌要你消灭10个被折磨的地灵。';
UPDATE `quest_template` SET `LogDescription` = '将格罗阿克的头颅交给萨布拉金的暗影猎手德恩加。' WHERE `ID` = 9820 AND `LogDescription` = '将格罗阿克的徽记交给萨布拉金的暗影猎手德恩加。';
UPDATE `quest_template` SET `LogDescription` = '杀死戈尔费斯大王、10个安葛洛什殴斗者和10个安葛洛什食魂者，完成任务后向萨布拉金的暗影猎手德恩加覆命。' WHERE `ID` = 9823 AND `LogDescription` = '杀死戈尔费斯大王、10个安葛洛什殴斗者和10个安葛洛什食魂者，完成任务后向萨布拉金的暗影猎手德恩加复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死戈尔费斯大王和10个安葛洛什殴斗者，完成任务后向奥雷柏尔营地的伊库提覆命。' WHERE `ID` = 9839 AND `LogDescription` = '杀死戈尔费斯大王和10个安葛洛什殴斗者，完成任务后向奥雷柏尔营地的伊库提复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个沼光抽血者，然后向萨布拉金的加巴林卡覆命。' WHERE `ID` = 9841 AND `LogDescription` = '杀死8个沼光抽血者，然后向萨布拉金的加巴林卡复命。';
UPDATE `quest_template` SET `LogDescription` = '前往博哈姆废墟，将蛮沼图腾插在台阶底部的地面上。然后返回萨布拉金，向先知亚尼迪汇报你的发现。' WHERE `ID` = 9847 AND `LogDescription` = '转至博哈姆废墟，将蛮沼图腾插在台阶底部的地面上。然后返回萨布拉金，向先知亚尼迪汇报你的发现。';
UPDATE `quest_template` SET `LogDescription` = '和达拉然陷坑郊区的大法师赛卓克谈谈。' WHERE `ID` = 9860 AND `LogDescription` = '与达拉然巨坑外的大法师塞德瑞克谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '返回元素王座寻找某个会讲古卡林多语的人，将呼嚎之风交给他。' WHERE `ID` = 9861 AND `LogDescription` = '返回元素王座寻找某个会讲古卡利姆多语的人，将呼嚎之风交给他。';
UPDATE `quest_template` SET `LogDescription` = '纳葛兰，卡拉达尔的先知可库许要你帮他带来10个黑暗之血塑像。' WHERE `ID` = 9863 AND `LogDescription` = '将10个暗血神像交给纳格兰加拉达尔的先知古库斯。';
UPDATE `quest_template` SET `LogDescription` = '杀死20个黑暗之血拾荒者以及10个黑暗之血劫掠者。' WHERE `ID` = 9865 AND `LogDescription` = '消灭20个暗血清道夫和10个暗血掠夺者。';
UPDATE `quest_template` SET `LogDescription` = '伊谢尔·风歌要你前往盘牙水库，在入口附近搜寻塞纳里奥远征队德鲁伊的下落。' WHERE `ID` = 9876 AND `LogDescription` = '伊谢尔·风歌要你转至赞加沼泽的盘牙水库，在入口附近搜寻塞纳里奥远征队德鲁伊的下落。';
UPDATE `quest_template` SET `LogDescription` = '护送库雷尼俘虏逃离日泉岗哨，完成任务后返回塔拉，向阿雷克隆覆命。' WHERE `ID` = 9879 AND `LogDescription` = '护送库雷尼俘虏逃离日泉岗哨，完成任务后返回塔拉，向阿雷克隆复命。';
UPDATE `quest_template` SET `LogDescription` = '找到沼泽之鞭并杀死它，然后向塞纳里奥庇护所的莱森·月火覆命。' WHERE `ID` = 9895 AND `LogDescription` = '找到沼泽之鞭并杀死它，然后向塞纳里奥庇护所的莱森·月火复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死恐爪，然后向奥雷柏尔营地的普尔鲁覆命。' WHERE `ID` = 9902 AND `LogDescription` = '杀死恐爪，然后向奥雷柏尔营地的普尔鲁复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死穆拉格什，然后向萨布拉金的苏尔加亚覆命。' WHERE `ID` = 9903 AND `LogDescription` = '杀死穆拉格什，然后向萨布拉金的苏尔加亚复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死恐爪，然后向萨布拉金的苏尔加亚覆命。' WHERE `ID` = 9904 AND `LogDescription` = '杀死恐爪，然后向萨布拉金的苏尔加亚复命。';
UPDATE `quest_template` SET `LogDescription` = '找到穆拉格什并杀死他，然后返回奥雷柏尔营地向玛克图覆命。' WHERE `ID` = 9905 AND `LogDescription` = '找到穆拉格什并杀死他，然后返回奥雷柏尔营地向玛克图复命。';
UPDATE `quest_template` SET `LogDescription` = '纳葛兰，卡拉达尔的乔林·亡眼要你杀死8个石拳粉碎者和8个石拳秘法师。' WHERE `ID` = 9906 AND `LogDescription` = '纳格兰加拉达尔的约林·死眼要你杀死8个石拳打击者和8个石拳秘术师。';
UPDATE `quest_template` SET `LogDescription` = '找到石拳钥匙，解救考尔奇，然后向塔拉的阿雷克隆覆命。' WHERE `ID` = 9923 AND `LogDescription` = '找到石拳钥匙，解救考尔奇，然后向塔拉的阿雷克隆复命。';
UPDATE `quest_template` SET `LogDescription` = '燃烧之剑氏族废墟的‘剑刃’兰崔索要你将10个吉尔索洛旌旗插在狞笑骷髅氏族废墟的战槌巨魔尸体上。$B$B交回未使用的吉尔索洛旌旗。' WHERE `ID` = 9931 AND `LogDescription` = '纳格兰火刃废墟的兰特瑞索·火刃要你杀入嘲颅废墟，将10面基尔索罗军旗插在战槌食人魔的尸体上。$B$B将没有用完的基尔索罗军旗还给兰特瑞索。';
UPDATE `quest_template` SET `LogDescription` = '将火刃的议和礼物交给塔拉的阿雷克隆。' WHERE `ID` = 9933 AND `LogDescription` = '将火刃的议和礼物交给纳格兰的塔拉的阿雷克隆。';
UPDATE `quest_template` SET `LogDescription` = '带着你发现的消息回到艾兰里堡垒找萨德尔。' WHERE `ID` = 9943 AND `LogDescription` = '将你的发现回报给奥蕾莉亚要塞的萨德尔。';
UPDATE `quest_template` SET `LogDescription` = '纳葛兰，玛格哈利队伍的长老优儿利要你去杀死8个战槌蛮卒和8个战槌术士。' WHERE `ID` = 9945 AND `LogDescription` = '纳格兰玛格汉车队的长者尤尔雷要求你杀死8个战槌蛮兵和8个战槌术士。';
UPDATE `quest_template` SET `LogDescription` = '带着你发现的消息回到碎石堡找瑞克格。' WHERE `ID` = 9947 AND `LogDescription` = '将你的发现回报给裂石堡的瑞克格。';
UPDATE `quest_template` SET `LogDescription` = '纳葛兰，玛格哈利队伍的长老昂古力斯要你释放5名玛格哈囚犯。' WHERE `ID` = 9948 AND `LogDescription` = '纳格兰玛格汉车队的长者安格雷兹要求你去释放5个玛格汉俘虏。';
UPDATE `quest_template` SET `LogDescription` = '将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给艾兰里堡垒的安达尔欧。' WHERE `ID` = 9949 AND `LogDescription` = '将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给奥蕾莉亚要塞的安达尔欧。';
UPDATE `quest_template` SET `LogDescription` = '将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给碎石堡的库尔卡拓克。' WHERE `ID` = 9950 AND `LogDescription` = '将迷雾斯奇司之眼，迷雾辛诺之眼，和迷雾瑞斯克之眼交给裂石堡的库尔卡拓克。';
UPDATE `quest_template` SET `LogDescription` = '夺得考瓦尔的钥匙，将考尔奇从牢笼中释放出来，完成任务后返回塔拉向阿雷克隆覆命。' WHERE `ID` = 9955 AND `LogDescription` = '夺得考瓦尔的钥匙，将考尔奇从牢笼中释放出来，完成任务后返回塔拉向阿雷克隆复命。';
UPDATE `quest_template` SET `LogDescription` = '收集4份巨蛾样本和4份邪恶巨蛾样本，然后向塞纳里奥树林外的缚地者塔弗格伦覆命。' WHERE `ID` = 9968 AND `LogDescription` = '收集4份巨蛾样本和4份邪恶巨蛾样本，然后向泰罗卡森林中塞纳里奥树林外的缚地者塔弗格伦复命。';
UPDATE `quest_template` SET `LogDescription` = '调查破碎者的尸体旁的奇怪物体，看看究竟是什么在滋扰塞纳里奥树林，然后向塞纳里奥树林外的缚地者塔弗格伦覆命。' WHERE `ID` = 9971 AND `LogDescription` = '调查破碎者的尸体旁的奇怪物体，看看究竟是什么在滋扰塞纳里奥树林，然后向塞纳里奥树林外的缚地者塔弗格伦复命。';
UPDATE `quest_template` SET `LogDescription` = '在守护通往迷雾撒拉斯之路的图腾旁使用可可瑞克的护符，再和勘察员波莫罗谈话。' WHERE `ID` = 9975 AND `LogDescription` = '在通向沙拉斯鸦巢的道路周围的图腾附近使用库库雷克的护符，然后与勘测员巴莫拉尔谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '在守护通往迷雾撒拉斯之路的图腾旁使用可可瑞克的护符，再和监视者诺达克谈话。' WHERE `ID` = 9976 AND `LogDescription` = '在通向沙拉斯鸦巢的道路周围的图腾附近使用库库雷克的护符，然后与斥候努达克谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '前往迷雾撒拉斯，杀了卢安卡，再释放迪罗姆。完成任务后再向艾兰里堡垒的戴娜·甘迺迪女士回报。' WHERE `ID` = 9980 AND `LogDescription` = '前往迷雾撒拉斯，杀了卢安卡，再释放迪罗姆。完成任务后再向奥蕾莉亚要塞的戴娜·甘乃迪女士回报。';
UPDATE `quest_template` SET `LogDescription` = '前往迷雾撒拉斯，杀了卢安卡，再释放杜葛尔。完成任务后再向碎石堡的瑞克格回报。' WHERE `ID` = 9981 AND `LogDescription` = '前往迷雾撒拉斯，杀了卢安卡，再释放杜葛尔。完成任务后再向裂石堡的罗卡格回报。';
UPDATE `quest_template` SET `LogDescription` = '找到莉塞蕾·火纹并杀掉她，然后向塞洛莉娅·影衣覆命。' WHERE `ID` = 10002 AND `LogDescription` = '找到莉塞蕾·火纹并杀掉她，然后向塞洛莉娅·影衣复命。';
UPDATE `quest_template` SET `LogDescription` = '找到莉塞蕾·火纹并杀掉她，然后向追踪者凯德覆命。' WHERE `ID` = 10003 AND `LogDescription` = '找到莉塞蕾·火纹并杀掉她，然后向追踪者凯德复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10名噬骨蹂躏者和6名噬骨碎脊者，然后向塞洛莉娅·影衣覆命。' WHERE `ID` = 10007 AND `LogDescription` = '杀死10名噬骨蹂躏者和6名噬骨碎脊者，然后向塞洛莉娅·影衣复命。';
UPDATE `quest_template` SET `LogDescription` = '将邪兽人的计划交给奥蕾莉亚要塞的波尔泰姆。' WHERE `ID` = 10012 AND `LogDescription` = '将邪兽人的计划交给泰罗卡森林中奥蕾莉亚要塞的波尔泰姆。';
UPDATE `quest_template` SET `LogDescription` = '将邪兽人的计划交给裂石堡的罗卡格。' WHERE `ID` = 10013 AND `LogDescription` = '将邪兽人的计划交给泰罗卡森林中裂石堡的罗卡格。';
UPDATE `quest_template` SET `LogDescription` = '杀死10只迁跃跟踪者，然后向裂石堡的玛鲁卡兹覆命。' WHERE `ID` = 10027 AND `LogDescription` = '杀死10只迁跃跟踪者，然后向裂石堡的库加托克复命。';
UPDATE `quest_template` SET `LogDescription` = '在荣耀之路上使用德莱尼圣水净化8个被践踏的骷髅，然后返回荣耀堡向位面占卜者克雷夫覆命。' WHERE `ID` = 10047 AND `LogDescription` = '在荣耀之路上使用德莱尼圣水净化8个被践踏的骷髅，然后返回荣耀堡向位面占卜者克雷夫复命。';
UPDATE `quest_template` SET `LogDescription` = '荣耀堡卫兵维斯洛要你前往南边的远征军物资库，杀死12个步兵的阴魂、10个巫师的阴魂和5个骑士的阴魂。' WHERE `ID` = 10050 AND `LogDescription` = '荣耀堡卫兵维斯洛要你转至南边的远征军物资库，杀死12个步兵的阴魂、10个巫师的阴魂和5个骑士的阴魂。';
UPDATE `quest_template` SET `LogDescription` = '击败大法师辛托尔和塔沃斯少校的鬼魂，然后向荣耀堡西北部哨塔的荣耀堡卫兵维斯洛覆命。' WHERE `ID` = 10057 AND `LogDescription` = '击败大法师辛托尔和塔沃斯少校的鬼魂，然后向荣耀堡西北部哨塔的荣耀堡卫兵维斯洛复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉10个被激怒的掠食者，然后向守备官营地的斥候约莉覆命。' WHERE `ID` = 10065 AND `LogDescription` = '杀掉10个被激怒的掠食者，然后向守备官营地的斥候约莉复命。';
UPDATE `quest_template` SET `LogDescription` = '杀掉8只变异的纠结者，然后向守备官营地的守备官考尔琳覆命。' WHERE `ID` = 10066 AND `LogDescription` = '杀掉8只变异的纠结者，然后向守备官营地的守备官考尔琳复命。';
UPDATE `quest_template` SET `LogDescription` = '除掉6个污秽的水之魂，然后向守备官营地的守备官考尔琳覆命。' WHERE `ID` = 10067 AND `LogDescription` = '除掉6个污秽的水之魂，然后向守备官营地的守备官考尔琳复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死12个甘尔葛工兵，然后向工头比格姆斯覆命。' WHERE `ID` = 10079 AND `LogDescription` = '杀死12个甘尔葛工兵，然后向工头比格姆斯复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个沼泽掘泥者和10个沼泽潜伏者，然后向塞纳里奥庇护所的劳兰娜·萨维尔覆命。' WHERE `ID` = 10096 AND `LogDescription` = '杀死10个沼泽掘泥者和10个沼泽潜伏者，然后向塞纳里奥庇护所的劳兰娜·萨维尔复命。';
UPDATE `quest_template` SET `LogDescription` = '进入荣耀堡的地下矿洞，找到并杀死兹克拉，然后向工头比格姆斯覆命。' WHERE `ID` = 10099 AND `LogDescription` = '进入荣耀堡的地下矿洞，找到并杀死兹克拉，然后向工头比格姆斯复命。';
UPDATE `quest_template` SET `LogDescription` = '找到并杀掉索尔玛底下的矿坑里的乌尔卡斯，然后向工头瑞丝坎兹回报。' WHERE `ID` = 10100 AND `LogDescription` = '找到萨尔玛矿井中的乌尔卡斯，杀掉他。然后返回向工头拉泽克拉兹复命。';
UPDATE `quest_template` SET `LogDescription` = '前往萨尔玛以东的补给车队，与斯古尔·碎颅者中士谈一谈。' WHERE `ID` = 10121 AND `LogDescription` = '转至萨尔玛以东的补给车队，与斯古尔·碎颅者中士谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '前往机甲残骸，向前线指挥官托尔克报到。' WHERE `ID` = 10124 AND `LogDescription` = '转至机甲残骸，向前线指挥官托尔克报到。';
UPDATE `quest_template` SET `LogDescription` = '奥金顿奥金尼地穴外的奥德里姆斯宗父要你进入奥金尼地穴，消灭大主教玛拉达尔。' WHERE `ID` = 10164 AND `LogDescription` = '奥金顿奥金尼地穴外的奥德里姆斯宗父要你进入奥金尼地穴，消灭大大主教玛拉达尔。';
UPDATE `quest_template` SET `LogDescription` = '前往奥格瑞玛，将盖亚安祖母的口信告诉萨尔。' WHERE `ID` = 10175 AND `LogDescription` = '转至奥格瑞玛，将盖亚安祖母的口信告诉萨尔。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个法师杀手和10个法力搜寻者，然后向肯瑞瓦村的管理者戴沃斯覆命。' WHERE `ID` = 10185 AND `LogDescription` = '杀死10个法师杀手和10个法力搜寻者，然后向肯瑞瓦村的管理器戴沃斯复命。';
UPDATE `quest_template` SET `LogDescription` = '莫迪巴要求你前往断背岗哨以西的远征军物资库，击败12个步兵的阴魂、8个骑士的阴魂和6个巫师的阴魂。' WHERE `ID` = 10220 AND `LogDescription` = '莫迪巴要求你转至断背岗哨以西的远征军物资库，击败12个步兵的阴魂、8个骑士的阴魂和6个巫师的阴魂。';
UPDATE `quest_template` SET `LogDescription` = '从邪兽人的营地中救出曼尼、莫恩和雅克，然后返回萨尔玛西北方的矿洞，向工头拉泽克拉兹覆命。' WHERE `ID` = 10238 AND `LogDescription` = '从邪兽人的营地中救出曼尼、莫恩和雅克，然后返回萨尔玛西北方的矿洞，向工头拉泽克拉兹复命。';
UPDATE `quest_template` SET `LogDescription` = '肯瑞瓦村的巫师上尉莫尔兰要你前往法力熔炉：库鲁恩，取回10块能量隔离器。' WHERE `ID` = 10239 AND `LogDescription` = '肯瑞瓦村的巫师上尉莫尔兰要你转至法力熔炉：库鲁恩，取回10块能量隔离器。';
UPDATE `quest_template` SET `LogDescription` = '在联盟战旗附近吹响顽强战斗号角。然后杀死乌尔特拉克，并向断背岗哨的史学家奥尔森覆命。' WHERE `ID` = 10250 AND `LogDescription` = '在联盟战旗附近吹响顽强战斗号角。然后杀死乌尔特拉克，并向断背岗哨的史学家奥尔森复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死6个入侵的恶魔卫士，然后向银色使者普罗维尔覆命。' WHERE `ID` = 10259 AND `LogDescription` = '杀死6个入侵的恶魔卫士，然后向银色使者普罗维尔复命。';
UPDATE `quest_template` SET `LogDescription` = '收集15枚虚空龙卵，然后向苍穹之脊的泰莉和乔拉德覆命。' WHERE `ID` = 10272 AND `LogDescription` = '收集15枚虚空龙卵，然后向苍穹之脊的泰莉和乔拉德复命。';
UPDATE `quest_template` SET `LogDescription` = '与星界商人玛里德谈一谈，诱使他离开商栈。杀死玛里德后向苍穹之脊的泰莉和乔拉德覆命。' WHERE `ID` = 10273 AND `LogDescription` = '与星界商人玛里德谈一谈，诱使他离开商栈。杀死玛里德后向苍穹之脊的泰莉和乔拉德复命。';
UPDATE `quest_template` SET `LogDescription` = '前往苍穹之脊的南端，使用蓝龙的挑战激怒维拉库。击败他后向苍穹之脊的泰莉和乔拉德覆命。' WHERE `ID` = 10274 AND `LogDescription` = '转至苍穹之脊的南端，使用蓝龙的挑战激怒维拉库。击败他后向苍穹之脊的泰莉和乔拉德复命。';
UPDATE `quest_template` SET `LogDescription` = '返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆覆命。' WHERE `ID` = 10285 AND `LogDescription` = '返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆复命。';
UPDATE `quest_template` SET `LogDescription` = '前往虚空山脉杀死当地的生物。收集40块虚空山脉灵魂碎片，把它们交给断背岗哨的疯狂的欧加斯。' WHERE `ID` = 10294 AND `LogDescription` = '转至虚空山脉杀死当地的生物。收集40块虚空山脉灵魂碎片，把它们交给断背岗哨的疯狂的欧加斯。';
UPDATE `quest_template` SET `LogDescription` = '深入时光之穴，前往正在发生黑暗之门开启这一历史事件的黑色沼泽，与萨艾特谈一谈。' WHERE `ID` = 10296 AND `LogDescription` = '深入时光之穴，转至正在发生黑暗之门开启这一历史事件的黑色沼泽，与萨艾特谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '时光之穴黑色沼泽的萨艾特要求你保护麦迪文，直到他成功开启黑暗之门。$B$B任务完成后向萨艾特覆命。' WHERE `ID` = 10297 AND `LogDescription` = '时光之穴黑色沼泽的萨艾特要求你保护麦迪文，直到他成功开启黑暗之门。$B$B任务完成后向萨艾特复命。';
UPDATE `quest_template` SET `LogDescription` = '返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆覆命。' WHERE `ID` = 10298 AND `LogDescription` = '返回塔纳利斯沙漠的时光之穴，向幼时的安多尔姆复命。';
UPDATE `quest_template` SET `LogDescription` = '从恩卡特废墟的鬼魂身上收集4块无暇的水晶碎片，将它们交给52区的拉文德维尔。' WHERE `ID` = 10300 AND `LogDescription` = '从恩卡特废墟的鬼魂身上收集4块无瑕的水晶碎片，将它们交给52区的拉文德维尔。';
UPDATE `quest_template` SET `LogDescription` = '杀死8个暴躁的变异体，然后向埃门谷坠毁点的植物学家塔蕾克丝覆命。' WHERE `ID` = 10302 AND `LogDescription` = '杀死8个暴躁的变异体，然后向埃门谷坠毁点的植物学家塔蕾克丝复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个血精灵斥候，然后向埃门谷暗影山的图兰覆命。' WHERE `ID` = 10303 AND `LogDescription` = '杀死10个血精灵斥候，然后向埃门谷暗影山的图兰复命。';
UPDATE `quest_template` SET `LogDescription` = '从肯瑞瓦村的城镇大厅中取回肯瑞瓦名册，将它交给管理者戴沃斯。' WHERE `ID` = 10312 AND `LogDescription` = '从肯瑞瓦村的城镇大厅中取回肯瑞瓦名册，将它交给管理器戴沃斯。';
UPDATE `quest_template` SET `LogDescription` = '从肯瑞瓦村礼拜堂广场中扭曲的幽灵身上收集10份令人厌恶的残留物，将它们交给管理者戴沃斯。' WHERE `ID` = 10314 AND `LogDescription` = '从肯瑞瓦村礼拜堂广场中扭曲的幽灵身上收集10份令人厌恶的残留物，将它们交给管理器戴沃斯。';
UPDATE `quest_template` SET `LogDescription` = '在肯瑞瓦村礼拜堂小丘附近的农田中找到贝希。' WHERE `ID` = 10334 AND `LogDescription` = '在虚空风暴肯瑞瓦村礼拜堂小丘附近的农田中找到贝希。';
UPDATE `quest_template` SET `LogDescription` = '前线指挥官金斯顿要求你与空军指挥官达比利交谈，搭乘狮鹫前往破碎岗哨，并向鲁恩托格·蛮锤报告。' WHERE `ID` = 10340 AND `LogDescription` = '前线指挥官金斯顿要求你与空军指挥官达比利交谈，搭乘狮鹫转至破碎岗哨，并向鲁恩托格·蛮锤报告。';
UPDATE `quest_template` SET `LogDescription` = '收集15株像牙铃笼草，然后向中央圆顶哨站的玛尔达德覆命。' WHERE `ID` = 10348 AND `LogDescription` = '收集15株象牙铃笼草，然后向中央圆顶哨站的玛尔达德复命。';
UPDATE `quest_template` SET `LogDescription` = '搭救被囚禁在沙纳尔废墟的抚风者莫洛德、召火者阿库鲁和唤水者埃伊兰。完成任务后向纳拉杜覆命。' WHERE `ID` = 10368 AND `LogDescription` = '搭救被囚禁在沙纳尔废墟的抚风者莫洛德、召火者阿库鲁和唤水者埃伊兰。完成任务后向纳拉杜复命。';
UPDATE `quest_template` SET `LogDescription` = '对无情的阿尔泽斯使用残冠长者法杖，趁阿尔泽斯失去力量时杀死他。完成任务后向沙纳尔废墟的纳拉杜覆命。' WHERE `ID` = 10369 AND `LogDescription` = '对无情的阿尔泽斯使用残冠长者法杖，趁阿尔泽斯失去力量时杀死他。完成任务后向沙纳尔废墟的纳拉杜复命。';
UPDATE `quest_template` SET `LogDescription` = '与犹鲁斯·麦酒谈话。' WHERE `ID` = 10371 AND `LogDescription` = '与赤脊山湖畔镇的犹鲁斯·麦酒谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '找到指挥官阿胥拉姆·瓦罗菲斯特。他的大本营位于奥特兰克山脉以北的冰风岗。' WHERE `ID` = 10373 AND `LogDescription` = '找到指挥官阿什拉姆·瓦罗菲斯特。他的大本营位于奥特兰克山脉以北的冰风岗。';
UPDATE `quest_template` SET `LogDescription` = '找到高级执行官德灵顿。他将自己的大本营建在提里斯法林地和幽暗城以东的亡灵壁垒。' WHERE `ID` = 10374 AND `LogDescription` = '找到高级执行官德灵顿。他将自己的大本营建在提瑞斯法林地和幽暗城以东的亡灵壁垒。';
UPDATE `quest_template` SET `LogDescription` = '萨尔玛的纳兹格雷尔命令你攻击铸魔营地：暴虐，杀死10个甘尔葛仆从，然后将剃刀电锯的头颅带回去交给纳兹格雷尔。' WHERE `ID` = 10390 AND `LogDescription` = '萨尔玛的纳兹格雷尔命令你攻击铸魔营地：暴虐，杀死10个甘尔葛仆从，然后将剃刀电锯的徽记带回去交给纳兹格雷尔。';
UPDATE `quest_template` SET `LogDescription` = '杀掉铸魔营地：暴虐的剃刀电锯和10个甘尔葛仆从，然后返回荣耀岗哨向巴洛克元帅覆命。' WHERE `ID` = 10394 AND `LogDescription` = '杀掉铸魔营地：暴虐的剃刀电锯和10个甘尔葛仆从，然后返回荣耀岗哨向巴洛克元帅复命。';
UPDATE `quest_template` SET `LogDescription` = '在阿茍纳之池杀掉10个恐惧魔，然后向荣耀堡的位面占卜者克雷夫覆命。' WHERE `ID` = 10399 AND `LogDescription` = '在阿苟纳之池杀掉10个恐惧魔，然后向荣耀堡的位面占卜者克雷夫复命。';
UPDATE `quest_template` SET `LogDescription` = '复仇军前沿基地中的复仇军发射器 - 塞塔所投射出来的指挥官阿米尔的影像要你护送维序派爆破师前往法力熔炉：乌提斯的管道，并在他破坏时保护他的安全。' WHERE `ID` = 10406 AND `LogDescription` = '复仇军前沿基地中的复仇军发射器 - 塞塔所投射出来的指挥官阿米尔的影像要你护送维序派爆破师转至法力熔炉：乌提斯的管道，并在他破坏时保护他的安全。';
UPDATE `quest_template` SET `LogDescription` = '当你的流沙之鳞声望值到达崇拜之后带着你的永恒指环给在时光之穴的索芮朵蜜。' WHERE `ID` = 10474 AND `LogDescription` = '当你在流沙之鳞中的声望达到崇拜后，将永恒之戒交给时空之穴的索莉多米。';
UPDATE `quest_template` SET `LogDescription` = '杀死20个噬骨兽人，然后向荣耀堡的阿曼蒂覆命。' WHERE `ID` = 10482 AND `LogDescription` = '杀死20个噬骨兽人，然后向荣耀堡的阿曼蒂复命。';
UPDATE `quest_template` SET `LogDescription` = '将元素之索以及一双元素护手带给铁炉堡的德莉娜。' WHERE `ID` = 10494 AND `LogDescription` = '将一条元素腰带和一副元素护手交给铁炉堡的德莉亚娜。';
UPDATE `quest_template` SET `LogDescription` = '将光铸腰带和一双光铸护手给奥格玛的莫克瓦。' WHERE `ID` = 10495 AND `LogDescription` = '将一条光铸腰带和一副光铸护手交给奥格瑞玛的莫克瓦尔。';
UPDATE `quest_template` SET `LogDescription` = '将你的元素头巾和元素外衣交给德莉娜。' WHERE `ID` = 10498 AND `LogDescription` = '将你的元素罩帽与元素外衣交给德莉亚娜。';
UPDATE `quest_template` SET `LogDescription` = '将你的光铸头盔和光铸胸甲交给莫克瓦。' WHERE `ID` = 10499 AND `LogDescription` = '将你的光铸头盔与光铸胸甲交给莫克瓦尔。';
UPDATE `quest_template` SET `LogDescription` = '和奥格玛精神谷的督军格尔库克交谈。' WHERE `ID` = 10500 AND `LogDescription` = '和奥格瑞玛精神谷的督军格尔库克谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '和铁炉堡军事区的战场元帅斯诺·落雪交谈。' WHERE `ID` = 10501 AND `LogDescription` = '和铁炉堡军事区的大元帅斯诺·落雪谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '希尔瓦纳的伯格瑞姆·硬锤要求你帮他收集11桶血槌烈酒。' WHERE `ID` = 10511 AND `LogDescription` = '收集11桶血槌烈酒。';
UPDATE `quest_template` SET `LogDescription` = '前往库斯卡水池北边的破碎岩床寻找欧鲁诺克·裂心。' WHERE `ID` = 10513 AND `LogDescription` = '转至库斯卡水池北边的破碎岩床寻找欧鲁诺克·裂心。';
UPDATE `quest_template` SET `LogDescription` = '夺回守备官乌里恩之剑和守备官乌里恩之盾，将它们交给刀塔要塞的守备官乌里恩。' WHERE `ID` = 10516 AND `LogDescription` = '夺回守备官乌里恩之剑和守备官乌里恩之盾。';
UPDATE `quest_template` SET `LogDescription` = '利用炽热灵魂碎块将你的灵魂转变为指引你方向的幻像。当你找到最后一个雷神圣物的位置后，与雷神要塞的洛克加·血握谈一谈。' WHERE `ID` = 10525 AND `LogDescription` = '利用炽热灵魂碎块将你的灵魂转变为指引你方向的幻像。找到最后一个雷神圣物的位置。';
UPDATE `quest_template` SET `LogDescription` = '与远行者居所的晨奔中尉谈谈。' WHERE `ID` = 10529 AND `LogDescription` = '与永歌森林中远行者居所的达恩·晨行者中尉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与远行者居所的晨奔中尉谈谈。' WHERE `ID` = 10530 AND `LogDescription` = '与永歌森林中远行者居所的达恩·晨行者中尉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '进攻矿坑、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅覆命。' WHERE `ID` = 10531 AND `LogDescription` = '进攻矿洞、伐木场、铁匠铺和农场，然后向避难谷地的奥斯莱特元帅复命。';
UPDATE `quest_template` SET `LogDescription` = '进入阿拉希盆地，获得一箱阿拉希资源木箱，然后将它交给落锤镇的亡灵哨兵莫提斯。' WHERE `ID` = 10532 AND `LogDescription` = '进入阿拉希盆地，获得一箱阿拉希资源箱，然后将它交给落锤镇的亡灵哨兵莫提斯。';
UPDATE `quest_template` SET `LogDescription` = '你拿到资源了!干得好!我会把这些资源送到我们的军需官那里，然后让他迅速把它们分配给我们的军队。$B$B谢谢你，<玩家>。事实上，不断地完成这样的任务将是获得最终胜利的关键要素。' WHERE `ID` = 10535 AND `LogDescription` = '获得阿拉希盆地战斗的胜利，获取一只阿拉希资源箱，然后向避难谷地的玛克里尔中士复命。';
UPDATE `quest_template` SET `LogDescription` = '艾克索达的希德摩斯要你去见他。' WHERE `ID` = 10539 AND `LogDescription` = '埃索达的凯德莫斯要你回去与他会面。';
UPDATE `quest_template` SET `LogDescription` = '从塞布提拉或是塞布努瓦的某个箱子中取出考古学家的头颅，然后向塔奎林的艾拉兰覆命。' WHERE `ID` = 10548 AND `LogDescription` = '从塞布提拉或是塞布努瓦的某个箱子中取出考古学家的徽记，然后向塔奎林的艾拉兰复命。';
UPDATE `quest_template` SET `LogDescription` = '安宁地的依兰儿要你从札布泰拉还有札布诺瓦其中的一个箱子取得考古学家的皱缩头颅。' WHERE `ID` = 10549 AND `LogDescription` = '塔奎林的依兰儿要你从札布泰拉还有札布诺瓦其中的一个箱子取得考古学家的皱缩头颅。';
UPDATE `quest_template` SET `LogDescription` = '收集18片拉什鸦人的羽毛，然后阅读放置在拉什鸦巢顶部的拉什鸦巢宝典。' WHERE `ID` = 10555 AND `LogDescription` = '收集18片拉什鸦人的羽毛。';
UPDATE `quest_template` SET `LogDescription` = '在拉什鸦巢法阵使用一把羽毛，在卡利鸟的灵魂消失前返回希尔瓦纳，向达兰妮尔覆命。' WHERE `ID` = 10556 AND `LogDescription` = '在拉什鸦巢法阵使用一把羽毛。';
UPDATE `quest_template` SET `LogDescription` = '与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。' WHERE `ID` = 10557 AND `LogDescription` = '与拉雷·萨普纳波谈一谈，并使用风动电容器。';
UPDATE `quest_template` SET `LogDescription` = '站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向蛮锤要塞的空军指挥官努埃恩覆命。' WHERE `ID` = 10564 AND `LogDescription` = '站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向蛮锤要塞的空军指挥官努埃恩复命。';
UPDATE `quest_template` SET `LogDescription` = '在维克鸦巢法阵使用维克鸦巢水晶，然后将充能的维克鸦巢水晶交给莫克纳萨村的德尔托克。' WHERE `ID` = 10565 AND `LogDescription` = '在维克鸦巢法阵使用维克鸦巢水晶，来制造充能的维克鸦巢水晶。';
UPDATE `quest_template` SET `LogDescription` = '前往死亡熔炉哨塔向伊万·蛮翼报到。' WHERE `ID` = 10573 AND `LogDescription` = '转至死亡熔炉哨塔向伊万·蛮翼报到。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向死亡熔炉哨塔的伊万·蛮翼覆命。' WHERE `ID` = 10582 AND `LogDescription` = '杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向死亡熔炉哨塔的伊万·蛮翼复命。';
UPDATE `quest_template` SET `LogDescription` = '死亡熔炉哨塔的伊万·蛮翼要你前往死亡熔炉寻找弗兰尼斯·迅翼，并找回弗兰尼斯的背包。' WHERE `ID` = 10583 AND `LogDescription` = '死亡熔炉哨塔的伊万·蛮翼要你转至死亡熔炉寻找弗兰尼斯·迅翼，并找回弗兰尼斯的背包。';
UPDATE `quest_template` SET `LogDescription` = '托什雷要你使用电磁收集器收集5个电荷元素，完成之后回到托什雷的基地向他覆命。' WHERE `ID` = 10584 AND `LogDescription` = '使用电磁收集器收集5个电荷元素。';
UPDATE `quest_template` SET `LogDescription` = '从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回死亡熔炉哨塔向伊万·蛮翼覆命。' WHERE `ID` = 10585 AND `LogDescription` = '从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回死亡熔炉哨塔向伊万·蛮翼复命。';
UPDATE `quest_template` SET `LogDescription` = '击败战争使者拉索恩，取回拉索恩的命令，然后返回蛮锤要塞向空军指挥官努埃恩覆命。' WHERE `ID` = 10586 AND `LogDescription` = '击败战争使者拉索恩，取回拉索恩的命令，然后返回蛮锤要塞向空军指挥官努埃恩复命。';
UPDATE `quest_template` SET `LogDescription` = '将天谴石碎片交给幽暗城的希瓦娜斯·风行者。' WHERE `ID` = 10592 AND `LogDescription` = '转至幽暗城，将天灾石碎片交给希尔瓦娜斯女王。';
UPDATE `quest_template` SET `LogDescription` = '测量者尼克维克要你将振荡频率扫瞄器按照一定方式摆放在地上，当你站进中央时，你必须能够同时受到5个重叠扫瞄场的影响。$B$B完成任务之后回到托什雷的基地向他覆命。' WHERE `ID` = 10594 AND `LogDescription` = '测量者尼克维克要你将振荡频率扫描器按照一定方式摆放在地上，当你站进中央时，你必须能够同时受到5个重叠扫描场的影响。';
UPDATE `quest_template` SET `LogDescription` = '站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向影月村的血卫士古尔穆克覆命。' WHERE `ID` = 10598 AND `LogDescription` = '站在军团要塞的绿色雕文上使用魔能炸弹消灭地狱火，然后向影月村的血卫士古尔穆克复命。';
UPDATE `quest_template` SET `LogDescription` = '前往熔渣哨塔向斥候萨格兰报到。' WHERE `ID` = 10599 AND `LogDescription` = '转至熔渣哨塔向斥候萨格兰报到。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向熔渣哨塔的斥候萨格兰覆命。' WHERE `ID` = 10600 AND `LogDescription` = '杀死10个死亡熔炉守护者和5个死亡熔炉召唤者，然后向熔渣哨塔的斥候萨格兰复命。';
UPDATE `quest_template` SET `LogDescription` = '熔渣哨塔的斥候萨格兰要你前往死亡熔炉寻找卡格罗什，并找回卡格罗什的背包。' WHERE `ID` = 10601 AND `LogDescription` = '熔渣哨塔的斥候萨格兰要你转至死亡熔炉寻找卡格罗什，并找回卡格罗什的背包。';
UPDATE `quest_template` SET `LogDescription` = '从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回熔渣哨塔向斥候萨格兰覆命。' WHERE `ID` = 10602 AND `LogDescription` = '从死亡熔炉铁匠或死亡熔炉杂役身上取得元素置换器，用它打断召唤大厅中的召唤仪式。完成任务后返回熔渣哨塔向斥候萨格兰复命。';
UPDATE `quest_template` SET `LogDescription` = '击败战争使者拉索恩，取回拉索恩的命令，然后返回影月村向血卫士古尔穆克覆命。' WHERE `ID` = 10603 AND `LogDescription` = '击败战争使者拉索恩，取回拉索恩的命令，然后返回影月村向血卫士古尔穆克复命。';
UPDATE `quest_template` SET `LogDescription` = '测量者尼克维克要求你杀死10只水晶剥石者，完成任务之后回到托什雷的基地向他覆命。' WHERE `ID` = 10608 AND `LogDescription` = '杀死10只水晶剥石者。';
UPDATE `quest_template` SET `LogDescription` = '使用魔能机甲控制台控制一台魔能机甲斥候，并在控制失效之前杀死60个死亡熔炉地狱火。完成任务后向登陆场：灾难的普雷西覆命。' WHERE `ID` = 10612 AND `LogDescription` = '使用魔能机甲控制台控制一台魔能机甲斥候，并在控制失效之前杀死60个死亡熔炉地狱火。完成任务后向登陆场：灾难的普雷西复命。';
UPDATE `quest_template` SET `LogDescription` = '莫克纳萨村的塔耶雷克要你从丝翼幼虫身上收集8个丝翼蛾茧。$B$B迅速杀死幼虫，否则它们就会蜕变成丝翼巨蛾，破坏蛾茧。' WHERE `ID` = 10617 AND `LogDescription` = '从丝翼幼虫身上收集8个丝翼蛾茧。$b$b迅速杀死幼虫，否则它们就会蜕变成丝翼巨蛾，破坏蛾茧。';
UPDATE `quest_template` SET `LogDescription` = '莫克纳萨村的希尔玛拉要你收集12片虹光之翼。' WHERE `ID` = 10618 AND `LogDescription` = '收集12片虹光之翼。';
UPDATE `quest_template` SET `LogDescription` = '晕乎乎的迪娜要求你杀死10只山脊捕猎者。完成任务之后回到托什雷的基地向她覆命。' WHERE `ID` = 10620 AND `LogDescription` = '杀死10只山脊捕猎者。';
UPDATE `quest_template` SET `LogDescription` = '获取一些矿石。' WHERE `ID` = 10631 AND `LogDescription` = '取一些矿石。';
UPDATE `quest_template` SET `LogDescription` = '拉沙克·铁墙要求你收集5颗非常锐利的刃喉龙牙，将这些东西带回托什雷的基地交给他。' WHERE `ID` = 10632 AND `LogDescription` = '收集5颗非常锐利的刃喉龙牙。';
UPDATE `quest_template` SET `LogDescription` = '晕乎乎的迪娜要求你收集5份以太能量肉块，并把它们带回托什雷的基地交给她。' WHERE `ID` = 10671 AND `LogDescription` = '收集5份以太能量肉块。';
UPDATE `quest_template` SET `LogDescription` = '托什雷要求你使用多光谱光能陷阱捕获15颗拉扎安光球，完成之后回托什雷的基地向他覆命。' WHERE `ID` = 10674 AND `LogDescription` = '用多光谱光能陷阱捕获15颗拉扎安光球。';
UPDATE `quest_template` SET `LogDescription` = '签署塔利的声明，然后与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。' WHERE `ID` = 10710 AND `LogDescription` = '签署塔利的声明，然后与拉雷·萨普纳波谈一谈，并使用风动电容器。';
UPDATE `quest_template` SET `LogDescription` = '与拉雷·萨普纳波谈一谈，并使用风动电容器。然后返回托什雷的基地，向塔利·萨普纳波覆命。' WHERE `ID` = 10711 AND `LogDescription` = '与拉雷·萨普纳波谈一谈，并使用风动电容器。';
UPDATE `quest_template` SET `LogDescription` = '与拉雷·萨普纳波谈一谈，并使用风动电容器。在飞往卢安荒野的过程中旋转虚空风向标，着陆后将旋转的虚空风向标交给卢安荒野的欧玛利·萨普纳波。' WHERE `ID` = 10712 AND `LogDescription` = '与拉雷·萨普纳波谈一谈，并使用风动电容器。在飞往卢安荒野的过程中旋转虚空风向标，着陆后将旋转的虚空风向标交给常青林的欧玛利·萨普纳波。';
UPDATE `quest_template` SET `LogDescription` = '杀死20名日蚀士兵、10名日蚀骑兵和10名日蚀缚法者，然后使用库卡隆信号枪召唤一名库卡隆驭风者，告诉他你已经完成了任务。$B$B如果你不慎丢失了库卡隆信号枪，可以向奥巴洛恩大王另要一支。' WHERE `ID` = 10751 AND `LogDescription` = '杀死20名日蚀士兵、10名日蚀骑兵和10名日蚀缚法者。';
UPDATE `quest_template` SET `LogDescription` = '从斯克瑟隆废墟黑暗教团的鸦人身上夺得斯克瑟隆指挥官的日记 - 第1页、斯克瑟隆指挥官的日记 - 第2页，以及斯克瑟隆指挥官的日记 - 第3页，将它们交给影月村的卡戈鲁尔中士。' WHERE `ID` = 10760 AND `LogDescription` = '从斯克瑟隆废墟黑暗教团的鸦人身上夺得斯克瑟隆指挥官的日记 - 第1页、斯克瑟隆指挥官的日记 - 第2页，以及斯克瑟隆指挥官的日记 - 第3页，将它们交给影月村的卡格鲁尔中士。';
UPDATE `quest_template` SET `LogDescription` = '古树莫斯伍德要求你杀死8只灼烧小鬼，然后回去向他覆命。' WHERE `ID` = 10770 AND `LogDescription` = '古树莫斯伍德要求你杀死8只灼烧小鬼，然后回去向他复命。';
UPDATE `quest_template` SET `LogDescription` = '古树莫斯伍德要求你前往焦火荒野，将铁根种子植入那里三堆不同的肥沃的火山灰中，然后回到卢安荒野向他覆命。' WHERE `ID` = 10771 AND `LogDescription` = '古树莫斯伍德要求你转至焦火荒野，将铁根种子植入那里三堆不同的肥沃的火山灰中，然后回到卢安荒野向他复命。';
UPDATE `quest_template` SET `LogDescription` = '从日蚀岗哨的血精灵身上夺得莉安丝的钥匙，用它打开莉安丝的保险箱并取出莉安丝魔棒。然后向熔岩平原的帕沙恩覆命。' WHERE `ID` = 10778 AND `LogDescription` = '从日蚀岗哨的血精灵身上夺得莉安丝的钥匙，用它打开莉安丝的保险箱并取出莉安丝魔棒。然后向熔岩平原的帕沙恩复命。';
UPDATE `quest_template` SET `LogDescription` = '收集8片斯克瑟隆羽毛，然后向熔岩平原的帕沙恩覆命。' WHERE `ID` = 10780 AND `LogDescription` = '收集8片斯克瑟隆羽毛，然后向熔岩平原的帕沙恩复命。';
UPDATE `quest_template` SET `LogDescription` = '带上未完成的杖头，前往诅咒祭坛，在古尔丹附近使用未完成的杖头。将充满能量的杖头交给熔岩平原的帕沙恩。' WHERE `ID` = 10782 AND `LogDescription` = '带上未完成的杖头，转至诅咒祭坛，在古尔丹附近使用未完成的杖头。将充满能量的杖头交给熔岩平原的帕沙恩。';
UPDATE `quest_template` SET `LogDescription` = '雷克萨已经要求你跟他讲关于骑乘&&&出去到飞龙之末去收回一具黑龙尸体的事。当你收回尸体时，返回到剑刃山脉之雷霆王村的他那里。' WHERE `ID` = 10787 AND `LogDescription` = '雷克萨已经要求你跟他讲关于骑乘&&&出去到飞龙之末去收回一具黑龙尸体的事。当你收回尸体时，返回到刀锋山之雷神要塞的他那里。';
UPDATE `quest_template` SET `LogDescription` = '前往银月城，与塔莱尼娅谈一谈。' WHERE `ID` = 10788 AND `LogDescription` = '转至银月城，与塔莱尼娅谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '在玛鲁卡兹的棚屋中靠近烛台的地方使用仪祭薰香，并观看仪式。仪式完成之后，与玛鲁卡兹谈一谈。' WHERE `ID` = 10791 AND `LogDescription` = '在玛鲁卡兹的棚屋中靠近烛台的地方使用仪祭熏香，并观看仪式。仪式完成之后，与玛鲁卡兹谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死黑暗教团仪祭者，然后使用帕沙恩的法杖破坏黑暗教团的召唤仪式。完成任务之后向熔岩平原的帕沙恩覆命。' WHERE `ID` = 10808 AND `LogDescription` = '杀死黑暗教团仪祭者，然后使用帕沙恩的法杖破坏黑暗教团的召唤仪式。完成任务之后向熔岩平原的帕沙恩复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死座狼主宰卡鲁什，将他的头颅交给断背岗哨的达克霍尔上尉。' WHERE `ID` = 10809 AND `LogDescription` = '杀死座狼主宰卡鲁什，将他的徽记交给断背岗哨的达克霍尔上尉。';
UPDATE `quest_template` SET `LogDescription` = '将神秘的面具交给卢安荒野的荒野之王安塔里恩。' WHERE `ID` = 10812 AND `LogDescription` = '将神秘的面具交给刀锋山常青林的荒野之王安塔里恩。';
UPDATE `quest_template` SET `LogDescription` = '杀死厄运传令者，然后向常青林的荒野之王安塔里恩覆命。' WHERE `ID` = 10821 AND `LogDescription` = '杀死厄运传令者。';
UPDATE `quest_template` SET `LogDescription` = '高阶祭司奥戈鲁要你去圣光之墓，杀死10名虚灵邪术师和10名虚灵掠夺者，然后回到难民车队向他覆命。' WHERE `ID` = 10840 AND `LogDescription` = '高阶祭司奥戈鲁要你去圣光之墓，杀死10名虚灵邪术师和10名虚灵掠夺者，然后回到难民车队向他复命。';
UPDATE `quest_template` SET `LogDescription` = '莱欧洛克斯要你杀死恐惧之翼。完成任务后返回莫克纳萨村向他覆命。' WHERE `ID` = 10845 AND `LogDescription` = '杀死恐惧之翼。';
UPDATE `quest_template` SET `LogDescription` = '伊森要你去基斯鸦巢找到12位失踪的伙伴，然后回难民车队向他覆命。' WHERE `ID` = 10852 AND `LogDescription` = '伊森要你去基斯鸦巢找到12位失踪的伙伴，然后回难民车队向他复命。';
UPDATE `quest_template` SET `LogDescription` = '虚空猎手纳乌希思要你前往风暴尖塔以北的铸魔基地：炼狱，消灭12名天罚使者。' WHERE `ID` = 10856 AND `LogDescription` = '虚空猎手纳乌希思要你转至风暴尖塔以北的铸魔基地：炼狱，消灭12名天罚使者。';
UPDATE `quest_template` SET `LogDescription` = '虚空猎手纳乌希思要你前往铸魔基地：炼狱，对莫尔葛恶魔使用精神干涉魔杖，然后对铸魔基地内的三处传送装置使用他们的引爆传送器能力。' WHERE `ID` = 10857 AND `LogDescription` = '虚空猎手纳乌希思要你转至铸魔基地：炼狱，对莫尔葛恶魔使用精神干涉魔杖，然后对铸魔基地内的三处传送装置使用他们的引爆传送器能力。';
UPDATE `quest_template` SET `LogDescription` = '打破雷希鸦巢中被诅咒的鸟蛋。解救3只雏鸟，并杀死3只邪恶的雏鸟，然后向难民车队的基尔利克覆命。' WHERE `ID` = 10861 AND `LogDescription` = '打破雷希鸦巢中被诅咒的鸟蛋。解救3只雏鸟，并杀死3只邪恶的雏鸟，然后向难民车队的基尔利克复命。';
UPDATE `quest_template` SET `LogDescription` = '顾问菲埃拉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回裂石堡向她覆命。' WHERE `ID` = 10868 AND `LogDescription` = '顾问菲埃拉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回裂石堡向她复命。';
UPDATE `quest_template` SET `LogDescription` = '加维·砂锤中尉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回奥蕾莉亚要塞向他覆命。' WHERE `ID` = 10869 AND `LogDescription` = '加维·砂锤中尉要你杀掉14个西诺鸦爪战士和6个西诺巫师，然后返回奥蕾莉亚要塞向他复命。';
UPDATE `quest_template` SET `LogDescription` = '杀死指挥官戈拉克斯，将部落的挑战插在他的尸体上。然后杀死卡加斯之手，将卡加斯之手的头颅交给萨尔玛的纳兹格雷尔。' WHERE `ID` = 10876 AND `LogDescription` = '杀死指挥官戈拉克斯，将部落的挑战插在他旁边。然后杀死卡加斯之手，将卡加斯之手的徽记交给萨尔玛的纳兹格雷尔。';
UPDATE `quest_template` SET `LogDescription` = '前往加基森，与德罗泰恩谈一谈。' WHERE `ID` = 10891 AND `LogDescription` = '转至塔纳利斯的加基森，与德罗泰恩谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '将烟雾信标放置在塞斯高的四座哨塔下，然后向远征军岗哨的空军指挥官达比利覆命。' WHERE `ID` = 10895 AND `LogDescription` = '将烟雾信标放置在塞斯高的四座哨塔下，然后向远征军岗哨的空军指挥官达比利复命。';
UPDATE `quest_template` SET `LogDescription` = '守备官海雷恩要你杀掉20只巨牙寡妇蛛，然后返回灵网山脊西边向他覆命。' WHERE `ID` = 10920 AND `LogDescription` = '守备官海雷恩要你杀掉20只巨牙寡妇蛛，然后返回灵网山脊西边向他复命。';
UPDATE `quest_template` SET `LogDescription` = '跟银月城的艾尔崔谈话。' WHERE `ID` = 10933 AND `LogDescription` = '转至银月城，与奥德兰谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '使用血精灵孤儿哨呼唤你在儿童周领养的小孩。 ' WHERE `ID` = 10942 AND `LogDescription` = '使用血精灵孤儿哨召唤出你将在儿童周期间照看的小孩。';
UPDATE `quest_template` SET `LogDescription` = '使用德莱尼孤儿哨呼唤你在儿童周领养的小孩。 ' WHERE `ID` = 10943 AND `LogDescription` = '使用德莱尼孤儿哨召唤出你将在儿童周期间照看的小孩。';
UPDATE `quest_template` SET `LogDescription` = '将怒水河月亮石交给塞纳里奥避难所的莫西斯·语翼。' WHERE `ID` = 10994 AND `LogDescription` = '将一块南国之怒月亮石交给塞纳里奥庇护所的莫希斯·轻翼。';
UPDATE `quest_template` SET `LogDescription` = '将哈吉克准备好的失落的祭品带到斯克提斯中央的颅骨堆，召唤出泰罗克并击败它。完成这个任务之后回去向空军指挥官阿达利斯覆命。' WHERE `ID` = 11073 AND `LogDescription` = '将哈吉克准备好的失落的祭品带到斯克提斯中央的徽记堆，召唤出泰罗克并击败它。完成这个任务之后回去向空军指挥官阿达利斯复命。';
UPDATE `quest_template` SET `LogDescription` = '血蹄村的阿哈布·麦蹄希望你帮他给小狗凯雷喂食。$B$B让凯雷吃过鲜嫩的陆行鸟肉之后回去向阿哈布·麦蹄覆命。' WHERE `ID` = 11129 AND `LogDescription` = '血蹄村的阿哈布·麦蹄希望你帮他给小狗凯雷喂食。$B$B让凯雷吃过鲜嫩的陆行鸟肉之后回去向阿哈布·麦蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '战斧岭的巴德·奈德雷克要你前往祖阿曼的高阶祭司纳洛拉克所在的平台，找回他的地图。' WHERE `ID` = 11132 AND `LogDescription` = '战斧岭的巴德·奈德雷克要你转至祖阿曼的高阶祭司纳洛拉克所在的平台，找回他的地图。';
UPDATE `quest_template` SET `LogDescription` = '加莉亚·哈斯汀希望你向6个塞拉摩卫兵发放修改过的传单，然后返回塞拉摩码头附近向她覆命。' WHERE `ID` = 11133 AND `LogDescription` = '加莉亚·哈斯汀希望你向6个塞拉摩卫兵发放修改过的传单，然后返回塞拉摩码头附近向她复命。';
UPDATE `quest_template` SET `LogDescription` = '抓住贾维斯·格雷希德，然后向塞拉摩码头附近的加莉亚·哈斯汀覆命。' WHERE `ID` = 11134 AND `LogDescription` = '抓住贾维斯·格雷希德，然后向塞拉摩码头附近的加莉亚·哈斯汀复命。';
UPDATE `quest_template` SET `LogDescription` = '烧毁恐角岗哨的北部帐篷、东部帐篷和东北部帐篷，然后回到塔贝萨的农场，向塔贝萨覆命。' WHERE `ID` = 11150 AND `LogDescription` = '烧毁恐角岗哨的北部帐篷、东部帐篷和东北部帐篷，然后回到塔贝萨的农场，向塔贝萨复命。';
UPDATE `quest_template` SET `LogDescription` = '在恐角岗哨消灭12个恐怖图腾成员，然后向塔贝萨农场的学徒莫兰恩覆命。' WHERE `ID` = 11156 AND `LogDescription` = '在恐角岗哨消灭12个恐怖图腾成员，然后向塔贝萨农场的学徒莫兰恩复命。';
UPDATE `quest_template` SET `LogDescription` = '将石槌战旗插在奥妮克希亚的巢穴入口附近，然后回去向泥链镇的布洛格覆命。' WHERE `ID` = 11162 AND `LogDescription` = '将石槌战旗插在奥妮克希亚的巢穴入口附近，等待奥妮克希亚的回应，然后回去向泥链镇的布洛格复命。';
UPDATE `quest_template` SET `LogDescription` = '战斧岭的巴德·奈德雷克要你前往祖阿曼，杀死妖术领主玛拉卡斯。' WHERE `ID` = 11171 AND `LogDescription` = '战斧岭的巴德·奈德雷克要你转至祖阿曼，杀死妖术领主玛拉卡斯。';
UPDATE `quest_template` SET `LogDescription` = '莫希·斯蒂格里希望你去溶解10只软泥怪，然后回到比吉尔的飞艇残骸旁向她覆命。' WHERE `ID` = 11174 AND `LogDescription` = '莫希·斯蒂格里希望你去溶解10只软泥怪，然后回到比吉尔的飞艇残骸旁向她复命。';
UPDATE `quest_template` SET `LogDescription` = '石衣老者请你去寻找他的女儿，监督者艾琳娜·石衣，就在钢铁之门。' WHERE `ID` = 11175 AND `LogDescription` = '转至钢铁之门找到石衣老爹的女儿，工头伊蕾娜·石衣。';
UPDATE `quest_template` SET `LogDescription` = '收集7个新鲜的雾刃豹肠线，然后回到镇西要塞向芬雷·伏莱齐回报。' WHERE `ID` = 11179 AND `LogDescription` = '收集7个新鲜的雾刃豹肠线，然后回到西部卫戍要塞向芬雷·伏莱齐回报。';
UPDATE `quest_template` SET `LogDescription` = '杀死贪婪的血爪，然后向泥链镇的德拉兹特·迪普瓦尔覆命。' WHERE `ID` = 11184 AND `LogDescription` = '杀死贪婪的血爪，然后向泥链镇的德拉兹特·迪普瓦尔复命。';
UPDATE `quest_template` SET `LogDescription` = '护送探险者贾伦的鬼魂安全地送到探险者艾琳娜·石衣身边，她就在凛风峡湾的钢铁之门。' WHERE `ID` = 11189 AND `LogDescription` = '护送探险者贾伦的鬼魂安全地送到探险者艾琳娜·石衣身边，她就在嚎风峡湾的钢铁之门。';
UPDATE `quest_template` SET `LogDescription` = '前往狂潮湾的纳特的码头，与纳特·帕格谈一谈。' WHERE `ID` = 11194 AND `LogDescription` = '转至狂潮湾的纳特的码头，与纳特·帕格谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '前往泥潭沼泽的农场，与那里的塔贝萨谈一谈。' WHERE `ID` = 11203 AND `LogDescription` = '转至泥潭沼泽的农场，与那里的塔贝萨谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '回到蕨墙村的克罗格那里覆命。' WHERE `ID` = 11206 AND `LogDescription` = '回到蕨墙村的克罗格那里复命。';
UPDATE `quest_template` SET `LogDescription` = '和水光庄园的‘沼泽之眼’加尔谈谈。' WHERE `ID` = 11225 AND `LogDescription` = '与水光庄园的“沼泽之眼”加尔谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与复仇台地的蝙蝠管理员卡蜜儿谈谈，并取得前往风行者号的路线。回报给船上的哈克船长。' WHERE `ID` = 11229 AND `LogDescription` = '与复仇港的蝙蝠管理员卡米蕾交谈，然后转至风行者号，向甲板上的哈克尔船长报到。';
UPDATE `quest_template` SET `LogDescription` = '在复仇台地的瘟疫猎犬铁笼附近使用瘟疫猎犬之炼，然后在瘟疫追踪猎犬所带你去的地点寻找线索。' WHERE `ID` = 11253 AND `LogDescription` = '在复仇港的天灾犬笼子附近使用天灾犬绳，然后在天灾猎犬的带领下仔细搜寻线索。';
UPDATE `quest_template` SET `LogDescription` = '冬蹄营地的诺可玛·雪先知要你带6个未受损伤的山羊角给她。' WHERE `ID` = 11275 AND `LogDescription` = '冬蹄营地的诺库玛·雪眼要你将6只完整的羊角交给她。';
UPDATE `quest_template` SET `LogDescription` = '钢铁之门的贤者雾行建议你去霜刃圣坛冥想，好净化你的内在骚动。' WHERE `ID` = 11317 AND `LogDescription` = '钢铁之门的先知拉瑞恩·迷雾行者建议你转至霜刃神龛，通过冥想净化你内心的杂念。';
UPDATE `quest_template` SET `LogDescription` = '把啤酒节酒杯兑换券交给啤酒节营地的贝尔碧·迅移。' WHERE `ID` = 11321 AND `LogDescription` = '在美酒节营地的贝尔比处兑换礼品券。';
UPDATE `quest_template` SET `LogDescription` = '钢铁之门的看守者月叶建议你去霜刃圣坛冥想，好净化你的内在骚动。' WHERE `ID` = 11322 AND `LogDescription` = '钢铁之门的观察者莉莎·月叶建议你转至霜刃神龛，通过冥想净化你内心的杂念。';
UPDATE `quest_template` SET `LogDescription` = '斥候诺雷斯要求你将药剂师的包裹送给镇西要塞的派比·错鼻。' WHERE `ID` = 11328 AND `LogDescription` = '斥候诺勒斯要你将药剂师的包裹送往西部卫戍要塞，交给贝比·鲁诺兹。';
UPDATE `quest_template` SET `LogDescription` = '威德瓦堡垒的勘察员贝尔瓦要你将符文之书带去给他。' WHERE `ID` = 11346 AND `LogDescription` = '维德瓦堡垒的勘测员贝瓦尔要你将符文之书交给他。';
UPDATE `quest_template` SET `LogDescription` = '冬蹄营地的远侦斥候潘比要你把符文之书带给他。' WHERE `ID` = 11350 AND `LogDescription` = '冬蹄营地的远行者贝姆比要你将符文之书交给他。';
UPDATE `quest_template` SET `LogDescription` = '带着一根阴郁蜡烛去零散翻覆的泥土那边。' WHERE `ID` = 11392 AND `LogDescription` = '将一根悲伤蜡烛插入翻过的泥土。';
UPDATE `quest_template` SET `LogDescription` = '带着一根阴郁蜡烛去零散翻覆的泥土那边。' WHERE `ID` = 11401 AND `LogDescription` = '将一根悲伤蜡烛插入翻过的泥土。';
UPDATE `quest_template` SET `LogDescription` = '把啤酒节酒杯兑换券交给啤酒节营地的布力克斯·修械。' WHERE `ID` = 11413 AND `LogDescription` = '在美酒节营地背后的布利克斯·菲克维特处兑换礼品券。';
UPDATE `quest_template` SET `LogDescription` = '巫牙要求你杀掉背叛他的座狼，毕欧莫夫和瓦尔格。成功以后，在伪装的情况下向巫牙回报，他就在裂木森林里。$B$B如果你遗失了你的座狼伪装，向看守者月叶要一个替代品。' WHERE `ID` = 11414 AND `LogDescription` = '乌尔芬要你去杀死背叛他的座狼，比奥莫弗和瓦尔戈。完成任务后，穿着斗篷回到裂木森林向他复命。$B$B如果你弄丢了座狼伪装，可以去找观察者莉莎·月叶再要一件。';
UPDATE `quest_template` SET `LogDescription` = '巫牙要求你杀掉背叛他的座狼，毕欧莫夫和瓦尔格。成功以后，在伪装的情况下向巫牙回报，他就在裂木森林里。$B$B如果你遗失了你的座狼伪装，向贤者雾行要一个替代品。' WHERE `ID` = 11415 AND `LogDescription` = '乌尔芬要你去杀死背叛他的座狼，比奥莫弗和瓦尔戈。完成任务后，穿着斗篷回到裂木森林向他复命。$B$B如果你弄丢了座狼伪装，可以去找先知拉瑞恩·迷雾行者再要一件。';
UPDATE `quest_template` SET `LogDescription` = '匕鞘海湾底部的哈洛德·拉格锐思要你收集10个沃尔加德补给木箱。' WHERE `ID` = 11443 AND `LogDescription` = '匕鞘湾海底的哈洛德·拉格拉斯要你打捞10只瓦加德补给箱。';
UPDATE `quest_template` SET `LogDescription` = '找到格瑞希克斯·断纺，他在凛风峡湾的西南边海岸，加尔文暗礁的最北端。' WHERE `ID` = 11463 AND `LogDescription` = '找到格瑞希克斯·断纺，他在嚎风峡湾的西南边海岸，加尔文暗礁的最北端。';
UPDATE `quest_template` SET `LogDescription` = '无赖角的塔庐克要你去拿回‘银月’哈利的欠款。' WHERE `ID` = 11464 AND `LogDescription` = '无赖港的塔鲁克希望你帮他讨回“银月”哈瑞的赌债。';
UPDATE `quest_template` SET `LogDescription` = '去挑战‘鸦腿’丹，他就在无赖角的其中一条船上。完成之后和帅哥泰瑞谈谈。' WHERE `ID` = 11479 AND `LogDescription` = '打倒“火柴腿”丹，他就在无赖港内的某条船上。完成任务后去找帅哥泰里谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '撒塔斯城，奥多尔阶梯的‘护光者’艾德伊恩要求你前往太阳之井高地，和雷索尔谈谈。' WHERE `ID` = 11481 AND `LogDescription` = '沙塔斯城奥尔多高地的圣光护卫者阿德因要求你转至太阳之井高地，与主教拉雷索尔谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '无赖角的‘银月’哈利要你从虎鲸‘史酷朵斯’的身上取回辛多雷占卜水晶。' WHERE `ID` = 11510 AND `LogDescription` = '无赖港的“银月”哈瑞希望你能从逆戟鲸斯库德那里夺回他的辛多雷占卜水晶。';
UPDATE `quest_template` SET `LogDescription` = '日境军械库的复仇者卡蓝要你和埃伦·破云者谈谈，并且飞往曦刃的支援舰队。使用燃油点燃那些船帆，等你降落后，杀死6名曦刃后备兵。' WHERE `ID` = 11542 AND `LogDescription` = '阳湾军械库的守备官凯兰要求你去跟艾雷·碎云谈一谈，并飞越晨锋部队的增援舰队。将火油投掷到对方的船帆上，使之引燃。落地后，再杀死6名晨锋预备兵。';
UPDATE `quest_template` SET `LogDescription` = '莫戈莫戈大王给你一个海螺要你对史卡德的尸体使用。之后回到冬鳍避居地把国王的盛满海螺交给他。' WHERE `ID` = 11571 AND `LogDescription` = '冬鳞避难所的国王姆嘎姆嘎要你对斯卡德尔的尸体使用空贝壳，然后将国王的充盈贝壳交给他。';
UPDATE `quest_template` SET `LogDescription` = '杀死两个狗头人恶党。' WHERE `ID` = 11579 AND `LogDescription` = '杀死两个狗头人歹徒。';
UPDATE `quest_template` SET `LogDescription` = '让20个坦卡灵魂安息，不论是鬼魅贤者或者复活的远侦斥候都行，完成后回报钢颚商队的蛮兵怒拳。' WHERE `ID` = 11594 AND `LogDescription` = '让20个牦牛人的灵魂安息，幽灵先知或者复苏的远行者都可以。完成任务之后回到钢腭的车队，向步兵沃塔·怒拳复命。';
UPDATE `quest_template` SET `LogDescription` = '在裂鞭水岸的群鳞圣坛找到薇迦。' WHERE `ID` = 11620 AND `LogDescription` = '转至裂鞭海岸的蛇鳞神殿寻找维赫亚。';
UPDATE `quest_template` SET `LogDescription` = '英波里安要你把‘沸滚’和‘翻涌’打倒屈服。等他们屈服之后再回到艾卓纳斯遗迹找她。' WHERE `ID` = 11627 AND `LogDescription` = '因波莉安要你用武力让西米尔和卓恩握手言和，完成任务后返回埃德拉纳斯废墟向她复命。';
UPDATE `quest_template` SET `LogDescription` = '调查鲜血尖塔寻找更多关于新鲜的血瓶的情报。' WHERE `ID` = 11654 AND `LogDescription` = '搜寻鲜血尖塔，找到这瓶新鲜血液的更多线索。';
UPDATE `quest_template` SET `LogDescription` = '贤者高台就站在垂死兽穴的南方，要求你使用高台的净化种子将垂死兽穴的瘟疫之锅中和。' WHERE `ID` = 11677 AND `LogDescription` = '亡者之穴以南的先知赫米萨要你进入亡者之穴，对一口瘟疫之锅使用赫米萨的净化之种。';
UPDATE `quest_template` SET `LogDescription` = '唐纳森希望你去和琥珀岩台的瑟利斯塔兹谈谈。' WHERE `ID` = 11679 AND `LogDescription` = '多纳森要你与琥珀崖的苏雷斯塔兹谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '带5个元素之心给坦卡雷村的驯风者巴拉。' WHERE `ID` = 11685 AND `LogDescription` = '将5份元素之心交给牦牛村的驯风者巴兰。';
UPDATE `quest_template` SET `LogDescription` = '战歌农场前哨的巡影者艾寇里斯要你去侦察战歌谷仓，托普的农场，及战歌屠宰场。' WHERE `ID` = 11686 AND `LogDescription` = '战歌农场哨站的暗影密探伊克里斯要你去侦察战歌粮仓、托普的农场和战歌屠宰场的情况。';
UPDATE `quest_template` SET `LogDescription` = '先驱者瓦锐恩要你去挑战骁勇要塞的北边，远郡附近的教徒通灵师，并从他们身上取得教徒公报。' WHERE `ID` = 11792 AND `LogDescription` = '先驱者乌尔雷要你到无畏要塞北方的致远郡去寻找诅咒教徒通灵师，并从他们手上夺取诅咒教徒公报。';
UPDATE `quest_template` SET `LogDescription` = '跟任一个何联盟主城的吞火者大师谈谈。' WHERE `ID` = 11882 AND `LogDescription` = '与任意联盟主城的吞火大师谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '坦卡雷村的杜然·霜蹄希望你使用风魂图用收集10个蒸汽狂怒者的能量。' WHERE `ID` = 11893 AND `LogDescription` = '牦牛村的多莱安·霜蹄要你利用风魂图腾收集10只蒸汽狂怒者的能量。';
UPDATE `quest_template` SET `LogDescription` = '前往远郡的矿坑，从杰考伯司上尉身上取得货车启动手把钥匙，并用它来启动运矿车。完成任务后回到远郡找吉罗德·葛林。' WHERE `ID` = 11904 AND `LogDescription` = '转至致远郡的矿井，从亚克布上尉身上夺取矿石车钥匙，并用它开启矿石车。完成任务后向致远郡的吉拉德·格林复命。';
UPDATE `quest_template` SET `LogDescription` = '收集15个嘶轴的备用零件，然后交给坦卡雷村的铁眼。' WHERE `ID` = 11906 AND `LogDescription` = '将15个菲兹兰克备用零件交给北风苔原牦牛村的铁眼。';
UPDATE `quest_template` SET `LogDescription` = '隘境之盾的大法师贝瑞那德希望你从凛惧岛的古树身上收集3个冰川裂块和3个咒缚裂块。' WHERE `ID` = 11910 AND `LogDescription` = '永生之盾的大法师伯林纳德要你从考达拉的古树身上收集3块冰川古树碎片和3块魔缚古树碎片。';
UPDATE `quest_template` SET `LogDescription` = '跟任一个何部落主城的吞火者大师谈谈。' WHERE `ID` = 11915 AND `LogDescription` = '与任意部落主城的食焰大师谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '把冰石召唤出来的霜浪副官杀死，冰石就在梣谷的佐拉姆海岸。然后向主城中的陶土议会长老回报。' WHERE `ID` = 11917 AND `LogDescription` = '转至灰谷的佐拉姆海岸，杀死从寒冰之石中召唤出来的冰浪上尉，然后返回任意主城中的大地之环长者处复命。';
UPDATE `quest_template` SET `LogDescription` = '瑞洛拉兹要你使用瑞洛拉兹之矛来制服一只奥核雏龙，然后带回隘境之盾给他。' WHERE `ID` = 11919 AND `LogDescription` = '莱洛拉斯要你使用他的长矛驯服一只魔枢雏龙，并把它带回永生之盾交给他。';
UPDATE `quest_template` SET `LogDescription` = '北风冻原上悲啸通灵塔中的萨沙理安要你对恩吉拉圣城中的天谴军团造成20人的伤亡。你可以使用路瑞德的骨头来协助你。' WHERE `ID` = 11938 AND `LogDescription` = '悲叹通灵塔里的萨萨里安要求你杀进圣城恩其拉，消灭20名天灾军团士兵。如果你需要帮助，就使用鲁瑞德的骨头。';
UPDATE `quest_template` SET `LogDescription` = '瑞洛拉兹要你使用染血的长矛来制服一只奥核雏龙，然后带回隘境之盾交给他。' WHERE `ID` = 11940 AND `LogDescription` = '莱洛拉斯要你使用他的长矛驯服一只魔枢雏龙，并把它带回永生之盾交给他。';
UPDATE `quest_template` SET `LogDescription` = '把冰石召唤出来的冰雹副官杀死，冰石就在凄凉之地的艾瑟雷索。然后向主城中的陶土议会长老回报。' WHERE `ID` = 11947 AND `LogDescription` = '转至凄凉之地的艾瑟雷索，杀死从寒冰之石中召唤出来的冰雹上尉，然后返回任意主城中的大地之环长者处复命。';
UPDATE `quest_template` SET `LogDescription` = '把冰石召唤出来的冰风副官杀死，冰石就在荆棘谷西边的水元素小岛。然后向主城中的陶土议会长老回报。' WHERE `ID` = 11948 AND `LogDescription` = '转至荆棘谷西部那座有水元素出没的岛屿，杀死从寒冰之石中召唤出来的寒风上尉，然后返回任意主城中的大地之环长者处复命。';
UPDATE `quest_template` SET `LogDescription` = '把冰石召唤出来的严寒副官杀死，冰石就在灼热峡谷的西北部，观火岭底下的洞穴。然后向主城中的陶土议会长老回报。' WHERE `ID` = 11952 AND `LogDescription` = '转至灼热峡谷西北部观火岭下的洞穴，杀死从寒冰之石中召唤出来的严寒上尉，然后返回任意主城中的大地之环长者处复命。';
UPDATE `quest_template` SET `LogDescription` = '把冰石召唤出来的冰川副官杀死，冰石就在希利苏斯北部的暮光小径。然后向主城中的陶土议会长老回报。' WHERE `ID` = 11953 AND `LogDescription` = '转至希利苏斯北部的暮光小径，杀死从寒冰之石中召唤出来的冰川上尉，然后返回任意主城中的大地之环长者处复命。';
UPDATE `quest_template` SET `LogDescription` = '和库伦交谈，他就在可以俯瞰铎尔莫丹的山丘上。' WHERE `ID` = 11981 AND `LogDescription` = '转至俯瞰索尔莫丹的丘陵地带，在那里找到库伦。';
UPDATE `quest_template` SET `LogDescription` = '和西风难民营中的坦卡族交谈，让他们其中5个人宣誓加入部落。$B$B完成之后带着部落的血誓回去找特使亮蹄。' WHERE `ID` = 11983 AND `LogDescription` = '与西风避难营的牛头人交谈，并收集5份他们对部落的效忠宣誓书。$B$B完成任务之后，带着部落的血誓向特使艾米萨·闪蹄复命。';
UPDATE `quest_template` SET `LogDescription` = '将风之贸易者穆法的残骸和戈拉莫什的鳞片带去繁星之眠给大法师莫德菈的影像。' WHERE `ID` = 12004 AND `LogDescription` = '将商人穆法赫的遗骸和古拉莫什的鳞片带回群星之墓，交给大法师茉德拉的影像。';
UPDATE `quest_template` SET `LogDescription` = '将风之贸易者穆法的残骸和戈拉莫什的鳞片交给大法师埃萨·夺日者的影像，位在阿格玛之锤。' WHERE `ID` = 12005 AND `LogDescription` = '将商人穆法赫的遗骸和古拉莫什的鳞片带回阿格玛之锤，交给大法师艾萨斯·夺日者的影像。';
UPDATE `quest_template` SET `LogDescription` = '取得‘双巨螯’之肉，并且把它交给默亚基港的突凯亚。' WHERE `ID` = 12016 AND `LogDescription` = '取得“双钳巨蟹”的肉，把它交给莫亚基港口的图尔凯。';
UPDATE `quest_template` SET `LogDescription` = '搜索腐尸农地上的骨骸，寻找联盟居住地文件。' WHERE `ID` = 12024 AND `LogDescription` = '在腐臭平原的骸骨中寻找联盟居民名单。';
UPDATE `quest_template` SET `LogDescription` = '将齐力克斯的作战计划交给霸主阿格玛，他就在东边的阿格玛之锤。' WHERE `ID` = 12041 AND `LogDescription` = '将基里克斯的作战计划带到东边的阿格玛之锤去，交给阿格玛大王。';
UPDATE `quest_template` SET `LogDescription` = '在锈鼻岗哨东边的龙骨中搜寻12根断裂的大骨。' WHERE `ID` = 12047 AND `LogDescription` = '在诺兹拉斯哨站东边的巨龙骸骨堆里收集12块破碎的骨片。';
UPDATE `quest_template` SET `LogDescription` = '到锈鼻岗哨的东边，和一头笨重的蛰猛巨虫战斗，直到它张嘴之际，将高效爆破炸药丢进他的喉咙里。当虫爆炸以后，从地面上收集6片烧焦的蛰猛巨虫肉带回去给辛克。' WHERE `ID` = 12049 AND `LogDescription` = '在诺兹拉斯哨站东面与巨大的冰虫作战，直到它张开嘴，然后将高能炸药扔进它的嘴里。爆炸之后，收集6块烧焦的冰虫肉，把它们交给辛克。';
UPDATE `quest_template` SET `LogDescription` = '在冰雾村寻找班索克·冰雾。' WHERE `ID` = 12063 AND `LogDescription` = '在冰雾村内找到班索克·冰雾。';
UPDATE `quest_template` SET `LogDescription` = '把马林队长的信带给繁星之眠的指挥官赛雅·苍钢。' WHERE `ID` = 12067 AND `LogDescription` = '将艾米·马林的信交给群星之墓的指挥官塞雅·蓝钢。';
UPDATE `quest_template` SET `LogDescription` = '越过昂纽沛，前往东方的死亡看台。' WHERE `ID` = 12086 AND `LogDescription` = '转至乌努比东边的死亡营地。';
UPDATE `quest_template` SET `LogDescription` = '对3个洛萨罗古树使用行者树皮以强化他们，然后向繁星之眠的萨瑞翠亚纳回报。' WHERE `ID` = 12092 AND `LogDescription` = '使用树人的树皮让3个罗萨洛尔古树恢复力量，然后向群星之墓的萨蕾德亚娜复命。';
UPDATE `quest_template` SET `LogDescription` = '对3个洛萨罗古树使用行者树皮以强化他们，然后向阿格玛之锤的大地守望者格里夫回报。' WHERE `ID` = 12096 AND `LogDescription` = '使用树人的树皮让3个罗萨洛尔古树恢复力量，然后向阿格玛之锤的大地看守者格莱弗复命。';
UPDATE `quest_template` SET `LogDescription` = '寻找因度雷村和因度雷湖的狩法猎人指挥者。' WHERE `ID` = 12098 AND `LogDescription` = '在因度雷村和因度雷湖寻找法师猎手部队的指挥官。';
UPDATE `quest_template` SET `LogDescription` = '调查因度雷村中狩法猎人部队的指挥官，以及因度雷湖。' WHERE `ID` = 12106 AND `LogDescription` = '在因度雷村和因度雷湖寻找法师猎手部队的指挥官。';
UPDATE `quest_template` SET `LogDescription` = '变装的孤儿监护员希望你在无头骑士纵火之后，帮助扑灭村庄中的火势。等火完全扑灭之后，再和变装的孤儿监护员交谈。' WHERE `ID` = 12135 AND `LogDescription` = '穿戏服的孤儿院长希望你在无头骑士发动攻击时帮忙扑灭村子里的所有火焰。完成任务后与穿戏服的孤儿院长谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '戴面具的孤儿监护员要你帮忙扑灭村庄中的火势。等火完全扑灭之后，再和镇上的戴面具的孤儿监护员交谈。' WHERE `ID` = 12139 AND `LogDescription` = '戴面具的孤儿院长希望你在无头骑士发动攻击时帮忙扑灭村子里的所有火焰。完成任务后与戴面具的孤儿院长谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '与卡鲁克交谈，他就在骁勇要塞西南方的裂鞭水岸。' WHERE `ID` = 12141 AND `LogDescription` = '转至无畏要塞西南方的裂鞭海岸，与卡鲁克谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '繁星之眠的看守者裘迪·月歌要求你杀死高阶教徒赞古司。' WHERE `ID` = 12169 AND `LogDescription` = '群星之墓的典狱官朱蒂·月歌要你杀死高阶教徒扎古斯。';
UPDATE `quest_template` SET `LogDescription` = '把5根成年鹿角带给欧尼克瓦营地的‘刀疤’托迈克。' WHERE `ID` = 12195 AND `LogDescription` = '将5根成熟的雄鹿角交给欧尼瓦营地的托尔玛克。';
UPDATE `quest_template` SET `LogDescription` = '琥珀松小屋的祭师赛苓需要你前往沃达希尔之枝、沃达希尔之心与沃达希尔之泪三处，在其地表之下深处使用地卜师宝珠。' WHERE `ID` = 12220 AND `LogDescription` = '琥珀松木营地的圣职者塞瑞恩希望你转至沃达希尔之臂、沃达希尔之心和沃达希尔之泪，然后在地表之下使用地占师的宝珠。';
UPDATE `quest_template` SET `LogDescription` = '征服堡的风先知灰角需要你从怒牙圣坛和心之血圣坛的熊怪身上获取8瓶疯狂熊怪之血。' WHERE `ID` = 12229 AND `LogDescription` = '征服堡的风之先知希尔·灰角要你从心血神殿和怒牙神殿的熊怪身上收集8份疯狂熊怪的血液。';
UPDATE `quest_template` SET `LogDescription` = '毒怨之地的亡灵卫兵莫尔德要你使用攻城铁匠炸弹轰炸5台新壁炉谷弩炮。' WHERE `ID` = 12232 AND `LogDescription` = '怨毒镇的亡灵卫兵莫德尔要你转至新壁炉谷，利用攻城锻造师的炸弹炸毁5台新壁炉谷弩炮。';
UPDATE `quest_template` SET `LogDescription` = '征服堡的风先知灰角需要你拿着嫩绿火炬，使用它烧尽沃达希尔树苗。将沃达希尔灰烬交给风先知灰角。' WHERE `ID` = 12241 AND `LogDescription` = '征服堡的风之先知希尔·灰角希望你用翠绿火炬去焚烧沃达希尔的树苗。将沃达希尔的灰烬带回去交给风之先知希尔·灰角。';
UPDATE `quest_template` SET `LogDescription` = '返回龙眠神殿，并且让纳丽丝知道赛瑞纳尔的任务已经完成了。' WHERE `ID` = 12266 AND `LogDescription` = '返回龙眠神殿，告诉纳莉丝你已经完成了瑟里纳尔的任务。';
UPDATE `quest_template` SET `LogDescription` = '打开木笼，然后帮助获释的联盟斥候逃离银溪镇。当你抵达琥珀松小屋之后，向都蒙特中尉报告。' WHERE `ID` = 12308 AND `LogDescription` = '打开木笼，帮助联盟斥候逃出银溪镇。抵达琥珀松木营地后向杜蒙特中尉汇报情况。';
UPDATE `quest_template` SET `LogDescription` = '都蒙特中尉要你去林边岗哨杀死弗拉戴克，以及7名银溪猎人。' WHERE `ID` = 12310 AND `LogDescription` = '杜蒙特中尉要你转至林边哨站，杀死弗拉德克以及7名银溪镇猎人。';
UPDATE `quest_template` SET `LogDescription` = '和黑铁酒吧的啤酒节间谍交谈。' WHERE `ID` = 12313 AND `LogDescription` = '进入黑石深渊，与黑铁酒吧的美酒节间谍谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '使用烟雾弹来把20个风险投资公司离群者从建筑物驱逐出去，然后向士官当尼报告。' WHERE `ID` = 12323 AND `LogDescription` = '利用烟雾炸弹迫使20名风险投资公司游荡者逃出他们的藏身之地，然后向杜内恩中士复命。';
UPDATE `quest_template` SET `LogDescription` = '用烟雾弹把20个风险投资公司离群者从建筑物驱逐出去，然后向石卫士狂暴图腾报告。' WHERE `ID` = 12324 AND `LogDescription` = '利用烟雾炸弹迫使20名风险投资公司游荡者逃出他们的藏身之地，然后向石头守卫诺卡·怒火图腾复命。';
UPDATE `quest_template` SET `LogDescription` = '与白松贸易站的莎夏交谈。' WHERE `ID` = 12329 AND `LogDescription` = '与白松商栈的萨莎谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '翡翠龙殿的‘花园看守者’尼夏拉请求你杀死5头翡翠天爪。' WHERE `ID` = 12454 AND `LogDescription` = '翡翠巨龙圣地的护园者尼瑟拉要你去杀死5只翡翠天爪枭。';
UPDATE `quest_template` SET `LogDescription` = '杀死‘无心者’阿楚依思。$B$B进行援救的过程中，强烈建议需要朋友的协助，穆斗没有办法陪你进行这项任务。' WHERE `ID` = 12581 AND `LogDescription` = '杀死残忍的阿图里斯。$B$B莫乌德不能陪你执行这项任务，因此你最好召集其它伙伴帮忙。';
UPDATE `quest_template` SET `LogDescription` = '与的交谈。' WHERE `ID` = 12586 AND `LogDescription` = '与<x>的<x>交谈。';
UPDATE `quest_template` SET `LogDescription` = '到奎兹伦祭坛找出奎兹伦之灵。' WHERE `ID` = 12667 AND `LogDescription` = '转至奎丝鲁恩祭坛，寻找奎丝鲁恩之魂。';
UPDATE `quest_template` SET `LogDescription` = '奎兹伦之灵要你在她的灵魂圣水器附近毁灭12个食人妖，不管是奎兹伦崇拜者或蛇触狂战士都可以。$B$B你只能在完成这任务之后才回去她的祭坛找她。' WHERE `ID` = 12668 AND `LogDescription` = '奎丝鲁恩之魂要你在她的灵魂之泉附近杀死12个巨魔，奎丝鲁恩崇拜者或蛇灵狂暴者都可以。$B$B完成任务之后回到奎丝鲁恩祭坛向她复命。';
UPDATE `quest_template` SET `LogDescription` = '从附近的休拉萨守护者身上取得巨型石头钥匙然后带到造物者瞰台的古旧石箱处。' WHERE `ID` = 12691 AND `LogDescription` = '从索拉查卫士身上取得巨型石钥匙，用它打开造物者悬台上的古旧石箱。';
UPDATE `quest_template` SET `LogDescription` = '黯黑守望的史戴芬要你击败德拉库鲁。$B$B如果你把迷惑颈饰搞丢了，返回黯黑守望的史戴芬处再拿一个。' WHERE `ID` = 12713 AND `LogDescription` = '黑锋哨站的斯特凡要求你击败达库鲁。$b$b如果你丢失了迷惑项圈，可以返回黑锋哨站的斯特凡那里去再要一个。';
UPDATE `quest_template` SET `LogDescription` = '返回死亡止境，向瓦拉纳尔王子报到。' WHERE `ID` = 12714 AND `LogDescription` = '回到死亡裂口，向瓦拉纳王子报到。';
UPDATE `quest_template` SET `LogDescription` = '苏睨要你到风暴工匠沙洲用暴风雨之鼓帮助骇风吞噬3个风暴亡魄和3个季风亡魄。' WHERE `ID` = 12726 AND `LogDescription` = '索乌尼要你在雷暴台地使用雷雨之鼓，帮助海波恩吞噬3个风暴亡魂和3个流水之魂。';
UPDATE `quest_template` SET `LogDescription` = '雨颂者之蓬的苏睨要你前往造物者栖所西北边的风暴工匠沙洲，并在8堆湿润的肥沃土堆附近演奏丰饶号角。' WHERE `ID` = 12737 AND `LogDescription` = '雨声树屋的索乌尼要你转至造物者之座西北方的雷暴台地，在8堆肥沃的土堆附近吹响丰饶号角。';
UPDATE `quest_template` SET `LogDescription` = '到赤红之焰礼拜堂向骑士指挥官瘟疫之拳报到。' WHERE `ID` = 12738 AND `LogDescription` = '到赤色烈焰礼拜堂去，向骑士团指挥官普雷菲斯特报到。';
UPDATE `quest_template` SET `LogDescription` = '从诈咧挖掘场的风险投资公司装置上取得风险投资公司爆裂物，使用它们来取得风暴看守者的头颅。将风暴看守者的头颅带到狂心之丘交给瑞杰克。' WHERE `ID` = 12758 AND `LogDescription` = '转至斯温迪格林挖掘场，从风险投资公司的驻地搞到风险投资公司炸药，然后使用它们获得风暴看守的头盔。将风暴看守的头盔交给狂心岭的雷耶克。';
UPDATE `quest_template` SET `LogDescription` = '大药剂师普崔司要你把这颗双重染疫的大脑交给雷霆崖的炼金师夏睨。' WHERE `ID` = 12786 AND `LogDescription` = '大药剂师普特雷斯要求你将双天灾脑质交给雷霆崖的药剂师查恩尼。';
UPDATE `quest_template` SET `LogDescription` = '大药剂师普崔司要你把这颗双重染疫的大脑交给幽暗城的药剂大师法拉尼尔。' WHERE `ID` = 12787 AND `LogDescription` = '大药剂师普特雷斯要求你将双天灾脑质交给幽暗城的大药剂师法拉尼尔。';
UPDATE `quest_template` SET `LogDescription` = '大药剂师普崔司要你把这颗双重染疫的大脑交给银月城的药剂师提琵希。' WHERE `ID` = 12788 AND `LogDescription` = '大药剂师普特雷斯要求你将双天灾脑质交给银月城的药剂师泰比丝。';
UPDATE `quest_template` SET `LogDescription` = '希伯伐洛克的阿尔纳斯上尉要你去萨金之池从迷失的德拉克瑞灵魂身上收集5个上古魂能。' WHERE `ID` = 12799 AND `LogDescription` = '赫布瓦罗的阿纳斯上尉要求你转至扎尔金之池，从迷失的达卡莱灵魂身上收集5份上古灵质。';
UPDATE `quest_template` SET `LogDescription` = '到布洛米尔向天谴指挥官萨拉诺报到。' WHERE `ID` = 12800 AND `LogDescription` = '向布洛米尔的天灾指挥官萨拉诺尔报到。';
UPDATE `quest_template` SET `LogDescription` = '击败银色黎明的部队，并且发现黎明之光。$B$B要是你成功活了下来，就向大领主达瑞安·莫格莱尼报告。' WHERE `ID` = 12801 AND `LogDescription` = '击败银色黎明的部队，揭开黎明之光的秘密。$B$B如果你活着从战场上归来，就去向大领主达里安·莫格莱尼复命。';
UPDATE `quest_template` SET `LogDescription` = '死亡高岗的指挥统领艾睿特要你用血囊装满10只极饿的大白鲨的鲜血。' WHERE `ID` = 12810 AND `LogDescription` = '死亡高地的高级指挥官埃雷特要求你用10只饥饿的巨鲨的血装满血囊。';
UPDATE `quest_template` SET `LogDescription` = '回去K3找瑞基特。' WHERE `ID` = 12824 AND `LogDescription` = '回K3向莉吉特复命。';
UPDATE `quest_template` SET `LogDescription` = '在希弗尔达村的北部找出凋落矿坑的入口，然后找出关于奇夫·炫嘶所在位置的线索。' WHERE `ID` = 12846 AND `LogDescription` = '转至希弗列尔达村的北部，找到荒弃矿洞的入口，并寻找西弗·菲兹巴克的下落。';
UPDATE `quest_template` SET `LogDescription` = '杀死大主教兰格瑞，然后在他的尸体旁召唤艾睿特之门。等指挥统领艾睿特讯问完大主教的灵魂之后，在赤红大教堂与他交谈。' WHERE `ID` = 12847 AND `LogDescription` = '杀死大主教兰德雷，并在他的尸体旁召唤出埃雷特之门。等高级指挥官埃雷特从大主教的灵魂那里拷问出情报以后，在赤色大教堂内与他谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '在霜堡的弗尤林·霜眉要求你，猎取8片新鲜寒冰犀牛肉，并用来喂饱镇上的风暴顶雄鹰。' WHERE `ID` = 12865 AND `LogDescription` = '冰霜堡的弗亚林·霜眉希望你收集8块新鲜的冰犀牛肉，然后将它们喂食给小镇上方的雷羽鹰。';
UPDATE `quest_template` SET `LogDescription` = '从管理员梅查顿那取回诺甘农之壳。拿到之后立刻使用布莱恩的通讯器联络布莱恩·铜须。$B$B要是你弄丢了布莱恩的通讯器，跟霜堡的考古学家安多林再拿一个。' WHERE `ID` = 12872 AND `LogDescription` = '从文件员麦卡顿那里拿到诺甘农之壳。';
UPDATE `quest_template` SET `LogDescription` = '霜堡的弗尤林·霜眉要你杀死10个风暴冶炼入侵者。' WHERE `ID` = 12876 AND `LogDescription` = '冰霜堡的弗亚林·霜眉要你杀死10个雷铸铁矮人入侵者。';
UPDATE `quest_template` SET `LogDescription` = '足迹冷原的克里图斯，向你提供了关于找到诺甘农之核的资讯。' WHERE `ID` = 12878 AND `LogDescription` = '山底平原的克莱特乌斯已经把诺甘农之核的位置告诉了你。';
UPDATE `quest_template` SET `LogDescription` = '凋落矿坑的残酷的米欧瑞德要你杀死贾尔赫。' WHERE `ID` = 12907 AND `LogDescription` = '荒弃矿洞内的残酷的米尔德蕾命令你去处死加哈尔。';
UPDATE `quest_template` SET `LogDescription` = '你必须从霜域湖的沸腾亡魄身上收集10个狂烈火花，然后在斐雍之砧使用它们。' WHERE `ID` = 12922 AND `LogDescription` = '从霜原湖的火热的亡魂身上收集10份狂怒火花，然后转至弗约恩之砧，使用那里的铁砧。';
UPDATE `quest_template` SET `LogDescription` = '从管理员梅查顿那取回诺甘农之壳。一旦你完成了以后，就用布莱恩的通讯器联络布莱恩·铜须。$B$B如果你弄丢了布莱恩的通讯器，去找葛罗姆亚什失事地的摩特哈·风诞谈谈。' WHERE `ID` = 12928 AND `LogDescription` = '从文件员麦卡顿那里拿到诺甘农之壳。';
UPDATE `quest_template` SET `LogDescription` = '‘塑岩者’石崖要你杀死10个风暴冶炼进攻者，然后回到石崖避难所向他回报。杀死风暴冶炼劫掠者或风暴冶炼劫夺者都可以。' WHERE `ID` = 12931 AND `LogDescription` = '塑石者布德克拉格希望你杀死总计10名雷铸袭击者或雷铸掠夺者，然后返回布德克拉格庇护所向他复命。';
UPDATE `quest_template` SET `LogDescription` = '挑战艾格奈塔·泰斯多达以拯救奇夫·嘶炫。成功之后回去找布伦希尔达村的‘巫婆’洛莉拉。' WHERE `ID` = 12969 AND `LogDescription` = '向安格妮塔·泰斯多达尔发起挑战，救出西弗·菲兹巴克。成功之后，向布伦希尔达村的女巫洛莉拉复命。';
UPDATE `quest_template` SET `LogDescription` = '陪同布莱恩·铜须，搭乘其飞行器前往霜堡。' WHERE `ID` = 12973 AND `LogDescription` = '与布莱恩·铜须及其飞行器一起返回冰霜堡。';
UPDATE `quest_template` SET `LogDescription` = '用石崖的炸弹摧毁北方电光熔炉、中央电光熔炉以及南方电光熔炉，然后回到石崖避难所向‘塑岩者’石崖回报。' WHERE `ID` = 12988 AND `LogDescription` = '使用布德克拉格的炸弹摧毁北部闪电熔炉、中部闪电熔炉和南部闪电熔炉，然后回到布德克拉格庇护所，向塑石者布德克拉格复命。';
UPDATE `quest_template` SET `LogDescription` = '把约恩·乐卡夫特要的材料带给他，避免一死，并且学会一个很酷的新法术。' WHERE `ID` = 12990 AND `LogDescription` = '为Jon LeCraft带一些材料来，防止他迅速死亡，然后学会一个很棒的新法术。';
UPDATE `quest_template` SET `LogDescription` = '血卫士洛嘉要你去东边的吉摩拉克兽穴，并取得6张座狼毛皮。' WHERE `ID` = 13000 AND `LogDescription` = '血卫士洛尔加要你转至东边的基莫拉克之巢，收集6张座狼的毛皮。';
UPDATE `quest_template` SET `LogDescription` = '在寒冰皇冠的先锋驻地，向攻城大师费兹克报到。' WHERE `ID` = 13070 AND `LogDescription` = '转至冰冠冰川的银色前线基地，向攻城大师菲斯克报到。';
UPDATE `quest_template` SET `LogDescription` = '杀掉召唤大师札洛德，并使用他的召唤法杖摧毁四座召唤祭坛。完成之后，回到黑色守望，向黑骑兵亚尔利回报。' WHERE `ID` = 13119 AND `LogDescription` = '杀死召唤大师扎洛德，用他的法杖摧毁第一座、第二座、第三座和第四座召唤祭坛。完成任务后返回黑色观察站，向黑暗骑士阿尔蕾复命。';
UPDATE `quest_template` SET `LogDescription` = '苦难高岗上奸诈的维瑞希要你杀死冰霜骑士萨弗。' WHERE `ID` = 13162 AND `LogDescription` = '苦难高地的狡诈者维雷斯要你杀死萨芙，冰霜骑士。';
UPDATE `quest_template` SET `LogDescription` = '布莱恩·铜须要求你和他一道寻找岩石大厅里的秘密。' WHERE `ID` = 13207 AND `LogDescription` = '布莱恩·铜须希望你能与他结伴而行，揭开岩石大厅的秘密。';
UPDATE `quest_template` SET `LogDescription` = '护送卡玛洛斯神父至安全之处，并向破天者号上的虔诚的亚柏萨伦回报。' WHERE `ID` = 13221 AND `LogDescription` = '护送卡玛洛斯神父逃离险境，然后向破天号上的虔诚的阿布萨兰报告。';
UPDATE `quest_template` SET `LogDescription` = '搭乘着奥格林之锤的寇姆·黑疤要求你，前往破碎前线并询问垂死的狂战士，以了解发生的事。' WHERE `ID` = 13228 AND `LogDescription` = '奥格瑞姆之锤的考尔姆·黑痕要你转至破碎前线，询问一名濒死的狂战士，然后向他汇报你收集到的情报。';
UPDATE `quest_template` SET `LogDescription` = '护送卡玛洛斯神父至安全之处，并向奥格林之锤上的凯尔坦修士回报。' WHERE `ID` = 13229 AND `LogDescription` = '护送卡玛洛斯神父逃离险境，然后向奥格瑞姆之锤的凯尔坦修士报告。';
UPDATE `quest_template` SET `LogDescription` = '达拉然的大法师朗达拉克要求你，带回纳斯雷兹姆家乡的神器。$B$B这个任务只能在英雄难度下完成。' WHERE `ID` = 13251 AND `LogDescription` = '达拉然的大法师兰达洛克要你将纳斯雷兹姆家园的圣物交给他。$B$B该任务必须在英雄难度下完成。';
UPDATE `quest_template` SET `LogDescription` = '达拉然的大法师朗达拉克要求你，带回阿努巴拉克的空王冠。$B$B这个任务只能在英雄难度下完成。' WHERE `ID` = 13254 AND `LogDescription` = '达拉然的大法师兰达洛克要你将阿努巴拉克的王冠交给他。$B$B该任务必须在英雄难度下完成。';
UPDATE `quest_template` SET `LogDescription` = '协助索尔与希瓦娜斯夺回部落的幽暗城。成功以后向索尔回报。' WHERE `ID` = 13267 AND `LogDescription` = '帮助萨尔和希尔瓦娜斯为部落夺回幽暗城。$B$B完成任务后向萨尔复命。';
UPDATE `quest_template` SET `LogDescription` = '在纳兹安那克:遗忘深渊中调查，找出那个附近声音的来源。' WHERE `ID` = 13271 AND `LogDescription` = '在纳扎纳克：遗忘深渊里调查这个声音的来源。';
UPDATE `quest_template` SET `LogDescription` = '击败邪恶的葛林克尔然后回报奥格林之锤上的寇尔提拉·亡织者。' WHERE `ID` = 13312 AND `LogDescription` = '击败邪恶的格姆克尔，然后向奥格瑞姆之锤的库尔迪拉·织亡者复命。';
UPDATE `quest_template` SET `LogDescription` = '将破损的惊怖裂片、破损的绝望裂片、破损的苦难裂片，带回来给奥格林之锤上的寇尔提拉·亡织者。' WHERE `ID` = 13328 AND `LogDescription` = '将破损的绝望碎片、破损的恐惧碎片和破损的苦难碎片交给奥格瑞姆之锤的库尔迪拉·织亡者。';
UPDATE `quest_template` SET `LogDescription` = '击败邪恶的葛林克尔然后回报破天者号上的萨沙理安。' WHERE `ID` = 13337 AND `LogDescription` = '击败邪恶的格姆克尔，然后向破天号的萨萨里安复命。';
UPDATE `quest_template` SET `LogDescription` = '将破损的惊怖裂片、破损的绝望裂片、破损的苦难裂片，带回来给破天者号上的萨沙理安。' WHERE `ID` = 13339 AND `LogDescription` = '将破损的绝望碎片、破损的恐惧碎片和破损的苦难碎片交给破天号的萨萨里安。';
UPDATE `quest_template` SET `LogDescription` = '利用暴风要塞内的传送门前往幽暗城，抵达目的地时向布洛·熊皮报到。' WHERE `ID` = 13371 AND `LogDescription` = '使用暴风要塞内的通往幽暗城的传送门转至幽暗城。到达目的地之后，向布罗尔·熊皮报到。';
UPDATE `quest_template` SET `LogDescription` = '协助瓦里安·乌瑞恩国王与珍娜·普劳德摩尔女士逮捕大药剂师普崔司!成功之后向瓦里安·乌瑞恩国王回报。' WHERE `ID` = 13377 AND `LogDescription` = '协助瓦里安·乌瑞恩国王和吉安娜·普罗德摩尔，剿灭大药剂师普特雷斯！$B$B成功之后，向瓦里安·乌瑞恩国王报告。';
UPDATE `quest_template` SET `LogDescription` = '与偏激工程师泰兹菈谈话。' WHERE `ID` = 13379 AND `LogDescription` = '与边缘技师塔兹拉谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '冰冠城塞底下的坎达尔上尉要你去附近的萨钢炸弹堆点燃引信。' WHERE `ID` = 13388 AND `LogDescription` = '冰冠堡垒下面的肯达尔上尉要你转至附近的萨隆邪铁炸弹堆旁边，点燃引线。';
UPDATE `quest_template` SET `LogDescription` = '打开木笼，然后帮助获释的联盟斥候逃离银溪镇。当你抵达琥珀松小屋之后，向都蒙特中尉报告。' WHERE `ID` = 13524 AND `LogDescription` = '打开木笼，帮助联盟斥候逃出银溪镇。抵达琥珀松木营地后向杜蒙特中尉汇报情况。';
UPDATE `quest_template` SET `LogDescription` = '水晶之歌森林的老人巴洛要你帮他找回骑士位阶之剑。' WHERE `ID` = 13692 AND `LogDescription` = '晶歌森林的老渔夫巴尔洛要你把骑士之剑交给他。';
UPDATE `quest_template` SET `LogDescription` = '把这个密封的毒药瓶交给达拉然下水道的炼金师席尼斯拉。' WHERE `ID` = 13845 AND `LogDescription` = '将密封的毒药瓶交给达拉然下水道的炼金师辛奈斯拉。';
UPDATE `quest_template` SET `LogDescription` = '带4个毒皮暴掠龙蛋给沼泽地东南边的莫维克。' WHERE `ID` = 13887 AND `LogDescription` = '把4枚毒皮暴掠龙蛋带给位于沼泽地东南的莫维克。';
UPDATE `quest_template` SET `LogDescription` = '你的毒皮小暴掠龙要你喂它10片异种虫肉。' WHERE `ID` = 13903 AND `LogDescription` = '你的毒皮暴掠龙幼崽想要你喂它10块异种蝎肉。';
UPDATE `quest_template` SET `LogDescription` = '你的毒皮小暴掠龙要你喂它10片异种虫肉。' WHERE `ID` = 13917 AND `LogDescription` = '你的毒皮暴掠龙幼崽想要你喂它10块异种蝎肉。';
UPDATE `quest_template` SET `LogDescription` = '前往北海杀掉正在攻击浪峰号的8个科瓦迪尔狂战士及3个科瓦迪尔鱼叉手。' WHERE `ID` = 14152 AND `LogDescription` = '转至北海，消灭攻击浪巅号的8个克瓦迪尔狂暴者和3个克瓦迪尔持戟者。';
UPDATE `quest_template` SET `LogDescription` = '向西部荒野哨兵岭的格莱恩·硬斗篷汇报。' WHERE `ID` = 14204 AND `LogDescription` = '向西部荒野哨兵岭的格里安·斯托曼报到。';
UPDATE `quest_template` SET `LogDescription` = '向荆棘谷北部叛军营地的约瓦中士汇报。' WHERE `ID` = 14205 AND `LogDescription` = '向北荆棘谷反抗军营地的约瓦中士报到。';
UPDATE `quest_template` SET `LogDescription` = '向荆棘谷南部藏宝海湾的克兰克·嘶泡汇报。' WHERE `ID` = 14206 AND `LogDescription` = '向荆棘谷南部藏宝海湾的克兰克·菲兹巴布报到。';
UPDATE `quest_template` SET `LogDescription` = '去找守望堡的军需官朗格尔斯。' WHERE `ID` = 14207 AND `LogDescription` = '向守望堡的军需官朗格兹报到。';
UPDATE `quest_template` SET `LogDescription` = '去找暮色森林夜色镇的指挥官阿尔泰娅·埃伯洛克。' WHERE `ID` = 14208 AND `LogDescription` = '向暮色森林夜色镇的指挥官阿尔泰娅·埃伯洛克报到。';
UPDATE `quest_template` SET `LogDescription` = '向红脊山脉湖畔镇的黑夫卫兵汇报。' WHERE `ID` = 14209 AND `LogDescription` = '向赤脊山湖畔镇的守卫豪伊报到。';
UPDATE `quest_template` SET `LogDescription` = '出发到幽暗城找希瓦娜斯·风行者谈话。' WHERE `ID` = 14349 AND `LogDescription` = '到幽暗城去与希尔瓦娜斯女王谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '把达萨利亚的奖状交给幽暗城的贝拉戈·血拳。' WHERE `ID` = 14351 AND `LogDescription` = '把达萨利亚的密封褒奖状交给幽暗城的布拉贡·血拳。';
UPDATE `quest_template` SET `LogDescription` = '把小卷轴交给幽暗城的贝拉戈·血拳。' WHERE `ID` = 14352 AND `LogDescription` = '把小卷轴交给幽暗城的布拉贡·血拳。';
UPDATE `quest_template` SET `LogDescription` = '把玛克林大使的头颅交给幽暗城的贝拉戈·血拳。' WHERE `ID` = 14353 AND `LogDescription` = '将玛克林大师的信物交给幽暗城的布拉贡·血拳。';
UPDATE `quest_template` SET `LogDescription` = '将安德隆的帐本交给幽暗城黑暗女王大厅里的艾尔瑞克·霍金斯。' WHERE `ID` = 14418 AND `LogDescription` = '将安德隆的账本交给幽暗城黑暗女王大厅里的霍克金斯。';
UPDATE `quest_template` SET `LogDescription` = '取得阿斯托的介绍信，并将其交给盗贼区的米奈特·卡加德。' WHERE `ID` = 14420 AND `LogDescription` = '得到阿斯托的介绍信，并将其交给盗贼区的米奈特·卡加德。';
UPDATE `quest_template` SET `LogDescription` = '将安德隆的帐本交给幽暗城盗贼区的米奈特·卡加德' WHERE `ID` = 14421 AND `LogDescription` = '将阿斯托的账本交给幽暗城盗贼区的米奈特·卡加德。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村找奥莫·雷角。' WHERE `ID` = 14438 AND `LogDescription` = '杀死10个白鬃制革工、8个白鬃剥皮工和5个白鬃偷猎者，然后回到血蹄村向艾莫·雷角复命。';
UPDATE `quest_template` SET `LogDescription` = '与雷霆崖的贝恩·血蹄交谈。' WHERE `ID` = 14439 AND `LogDescription` = '和雷霆崖的贝恩·血蹄谈一谈。';
UPDATE `quest_template` SET `LogDescription` = '把褪色的可爱邀请卡拿给奥格玛的警探史内卜·凸栓。' WHERE `ID` = 14483 AND `LogDescription` = '将褪色的情人节卡片交给奥格瑞玛的侦探斯奈普·滑栓。';
UPDATE `quest_template` SET `LogDescription` = '该死的迪菲亚盗贼来了，把我们的补给洗劫一空！我们对他们做了什么?当然，除了在他们决定背叛我们之前喂饱了他们。我不能容忍！$B$B你可以在离这里不远的东面找到他们的营地，在加洛德登陆点。让他们见鬼去吧，然后归还那些物资，我会给你们适当的补偿。' WHERE `ID` = 17000 AND `LogDescription` = '将失窃的补给品归还给麦克卢尔老爹。';
UPDATE `quest_template` SET `LogDescription` = '将4条镶嵌宝石的蜘蛛丝交还给萨瑞恩・博丁<商人>.' WHERE `ID` = 17001 AND `LogDescription` = '将4份宝石镶嵌的蜘蛛丝交给萨林·布登。';
UPDATE `quest_template` SET `LogDescription` = '你好，思考者。我的主人要求我寻找一艘船，来完成我们仆人无法完成的任务。$B$B你看起来是个能干的人$R。你能前往石板湖，从流浪巫师那里为主人找回10颗耗尽的法力宝石吗?主人总是对那些愿意帮助他的人慷慨大方。' WHERE `ID` = 17002 AND `LogDescription` = '找回10颗耗尽的法力宝石，并回到阿佐拉之塔。';
UPDATE `quest_template` SET `LogDescription` = '好像鱼人的侵扰还不够糟糕，我们的边境上还有豺狼人在啃食。如果这不是一个问题，那就是另一个问题！$B$B为了王国和艾尔文人民讨回公道，在这个威胁成为真正的问题之前解决它。从豺狼人步兵那里给我带来6把豺狼人之刃，从他们的溃兵那里给我带来10把豺狼人之斧。$B$B你可以沿着石板湖的北面和西北面找到他们的营地。如果你这样做了，暴风城军队一定会给你相应的奖励。' WHERE `ID` = 17004 AND `LogDescription` = '取回6把豺狼人利刃和10把豺狼人斧头，并回到东艾尔文桥的守卫托马斯那里。';
UPDATE `quest_template` SET `LogDescription` = '我最亲爱的伊迈尔达，虽然你已经搬到了暴风城，但我希望你知道，任何距离都无法将我们分开。我对你的爱就像燃烧的太阳。你将永远拥有我的一片心。永远不要忘记$B$B-伊森$B$B我应该尝试把这张纸条还给伊迈尔达。她可能会想知道伊森的感受。' WHERE `ID` = 17005 AND `LogDescription` = '将污迹斑斑的便条归还给暴风城的伊梅尔达。';
UPDATE `quest_template` SET `LogDescription` = '英雄，我有麻烦了。我们的斥候报告说，有一批运往湖畔镇的货物，被迪菲亚盗贼截获了。我需要你去把那批货取回来，给迪菲亚盗贼一点颜色看看。$B$B我认为他们没有时间把那批货转移到安全屋。似乎有一小队迪菲亚盗贼，正在这里的东面看守货物。$B$B我很遗憾不能分出人手，但如果你消灭8个强盗并带着货物回到我这里，我会确保你得到适当的补偿。' WHERE `ID` = 17006 AND `LogDescription` = '杀死8名迪菲亚强盗，并将补给藏匿处交还给山脊哨塔的守卫雅各布。';
UPDATE `quest_template` SET `LogDescription` = '等一下，英雄听着，我不想再请你帮忙了。但我现在实在抽不出人手了。您能否慷慨将这批物资，运送到湖畔镇。$B$B我想所罗门镇长一定想知道你为他的人民所做的一切，我相信他会看到你的善行，你会得到回报的。' WHERE `ID` = 17007 AND `LogDescription` = '将补给藏匿处交给湖畔镇的法官所罗门。';
UPDATE `quest_template` SET `LogDescription` = '地图被海藻和泥土弄脏了。幸运的是，底部似乎有一些潦草的文字，但几乎看不清楚。$B$B真不敢相信，我们居然能逃过那些可怕的鱼''东西''的追杀，还带着它们的财宝逃了出来！我在地图上做了标记，以免忘记把战利品藏在哪里。如果走了这么远，却忘了把箱子扔在哪艘船上，那就太可惜了。我一定会把地图放在安全的地方，不让别人发现。似乎还有更多潦草的字迹，但你看不清楚。$B$B虽然没有太多的依据，但这张地图所说的宝藏，似乎就藏在波涛之下的一艘沉船里。' WHERE `ID` = 17009 AND `LogDescription` = '在西部荒野海岸外找到浸水的行李箱。';
UPDATE `quest_template` SET `LogDescription` = '杀死8只河爪蛮兵,12只混血河爪豺狼人和10只河爪草药师.' WHERE `ID` = 17011 AND `LogDescription` = '杀死 8 名河爪蛮兵、12 只河爪混血豺狼人和 10 名河爪草药师。';
UPDATE `quest_template` SET `LogDescription` = '你已经帮了一个可怜的农夫一个大忙，<玩家>，但我的复仇还没有结束。$B$B我知道在东面还有一个狼人营地。我要他们死！在东面消灭12个河爪强盗，10个河爪监工和8个河爪秘法师，也许这样我就能安息了。一个人的希望和梦想摆在面前，他能有多平静，东面就能有多平静。' WHERE `ID` = 17012 AND `LogDescription` = '杀死 12 名河爪强盗、10 名河爪工头和 8 名河爪秘术师。';
UPDATE `quest_template` SET `LogDescription` = '击杀6只铁树践踏者和6只剧毒恐怖兽。' WHERE `ID` = 18018 AND `LogDescription` = '杀死 6 只铁树践踏者和 6 只毒性恐魔。';
UPDATE `quest_template` SET `LogDescription` = '消灭4只狂乱瘟疫犬、6只食腐吞噬者和6只巨型瘟疫蝙蝠。' WHERE `ID` = 18030 AND `LogDescription` = '消灭 4 只狂乱瘟疫犬、6 只腐肉吞噬者和 6 只 巨型瘟疫蝙蝠。';
UPDATE `quest_template` SET `LogDescription` = '消灭6名血色看守者、6名血色附魔师和6名血色牧师。' WHERE `ID` = 18034 AND `LogDescription` = '消灭 6 名血色典狱官、6 名血色附魔师和 6 名血色牧师。';
UPDATE `quest_template` SET `LogDescription` = '击败6名血色执政官、6名血色副牧师和6名血色大法师。' WHERE `ID` = 18036 AND `LogDescription` = '击败 6 名血色禁卫军、6 名血色牧师和 6 名血色大法师。';
UPDATE `quest_template` SET `LogDescription` = '前往奎尔林斯小屋，击杀8名护林者、8名游侠和4名步行者。' WHERE `ID` = 18044 AND `LogDescription` = '前往奎尔林斯小屋并杀死 8 名伐木工、8 名游侠和 4 名寻路者。';
UPDATE `quest_template` SET `LogDescription` = '穿越东瘟疫之地，击杀6只地穴恶魔、6只地穴步行者和4只地穴恐兽。' WHERE `ID` = 18045 AND `LogDescription` = '穿越东瘟疫之地，杀死 6 只地穴恶魔、6 只地穴行者和 4 只地穴恐魔。';
UPDATE `quest_template` SET `LogDescription` = '在东瘟疫之地搜寻并击杀6只缝合恐兽、6只食尸鬼和4名诅咒法师。' WHERE `ID` = 18046 AND `LogDescription` = '在东瘟疫之地寻找并杀死 6 只缝合恐魔、6 只食尸鬼和 4 名被诅咒的法师。';
UPDATE `quest_template` SET `LogDescription` = '在西瘟疫之地击杀6只哀嚎死亡者、6只饥饿幽灵和6只幻影魅影。' WHERE `ID` = 18054 AND `LogDescription` = '在西瘟疫之地杀死 6 只哀嚎亡魂、6 只饥饿怨灵和 6 只萦绕幻影。';
UPDATE `quest_template` SET `LogDescription` = '在西瘟疫之地的哭泣洞穴击杀6只吞噬软泥、6只腐烂巨兽和6只邪恶淤泥。' WHERE `ID` = 18056 AND `LogDescription` = '在西瘟疫之地的哭泣洞穴中杀死 6 只吞噬软泥怪、6 只腐烂巨兽和 6 只邪恶黏泥怪。';
UPDATE `quest_template` SET `LogDescription` = '削减真菌石的猩猩数量，击杀安戈洛雷鬃猩猩、安戈洛猩猩和安戈洛践踏者。' WHERE `ID` = 18065 AND `LogDescription` = '在蘑菇石杀死安戈洛雷霆者、安戈洛大猩猩和安戈洛践踏者，削减大猩猩的数量。';
UPDATE `quest_template` SET `LogDescription` = '在艾萨拉的森林区域击杀6名雷加西萨特、6名雷加西唤魔者和6名雷加西盗贼。' WHERE `ID` = 18090 AND `LogDescription` = '在艾萨拉的森林区域杀死 6 名雷加什萨特、6 名雷加什唤魔者和 6 名雷加什盗贼。';
UPDATE `quest_template` SET `LogDescription` = '在艾萨拉击杀6名血精灵测绘者和6名血精灵回收者。' WHERE `ID` = 18091 AND `LogDescription` = '在艾萨拉杀死 6 名血精灵勘测员和 6 名血精灵回收者。';
UPDATE `quest_template` SET `LogDescription` = '在希利苏斯击杀4名佐拉掠夺者、8只佐拉黄蜂和6名佐拉姐妹。' WHERE `ID` = 18104 AND `LogDescription` = '在希利苏斯被异种虫侵染的区域杀死 4 只佐拉虫巢劫掠者、8 只佐拉虫巢黄蜂和 6 只佐拉虫巢姐妹。';
UPDATE `quest_template` SET `LogDescription` = '在希利苏斯各处的暮光营地击杀6名暮光地王、6名暮光复仇者和4名暮光唤石者。' WHERE `ID` = 18105 AND `LogDescription` = '在遍布希利苏斯的暮光营地中杀死 6 名暮光地王、6 名暮光复仇者和 4 名暮光唤石者。';
UPDATE `quest_template` SET `LogDescription` = '在希利苏斯的干旱平原击杀5只岩石潜伏者、5只挖掘粉碎者和5只石鞭钳嘴龟。' WHERE `ID` = 18106 AND `LogDescription` = '在希利苏斯干旱的平原上杀死 5 只岩石潜伏者、5 只挖掘粉碎者和 5 只石鞭钳虫。';
UPDATE `quest_template` SET `LogDescription` = '在希利苏斯击杀6名雷戈喷毒者、6名雷戈虫巢领主和4名雷戈奴役者。' WHERE `ID` = 18109 AND `LogDescription` = '杀死 6 只雷加虫巢喷火者、6 只雷加虫巢巢主和 4 只雷加虫巢奴隶制造者。';
UPDATE `quest_template` SET `LogDescription` = '击杀6名暮光地王、6名暮光复仇者和4名暮光唤石者。' WHERE `ID` = 18110 AND `LogDescription` = '杀死 6 名暮光地王、6 名暮光复仇者和 4 名暮光唤石者。';
UPDATE `quest_template` SET `LogDescription` = '击杀6名受折磨的哨兵和6名受折磨的德鲁伊。' WHERE `ID` = 18111 AND `LogDescription` = '杀死 6 名受折磨的哨兵和 6 名受折磨的德鲁伊。';
UPDATE `quest_template` SET `LogDescription` = '卡兹里克·深掘想要你减少湖中的幼年threshadon数量。杀死8只幼年threshadon。' WHERE `ID` = 18174 AND `LogDescription` = '卡兹里克·深掘要你消灭湖畔的幼颚鱼。击杀 8 只幼颚鱼。';
UPDATE `quest_template` SET `LogDescription` = '瓦格·深水想要你在湖中追捕老斯卡特尔斯。召集一小群人，击败老斯卡特尔斯。' WHERE `ID` = 18175 AND `LogDescription` = '沃格·深水要你猎杀湖畔的老碎爪。组上一小队人马，击败老碎爪。';
UPDATE `quest_template` SET `LogDescription` = '莱玛需要你把她的信送到洛克莫丹的索格鲁姆·博雷尔森。' WHERE `ID` = 18176 AND `LogDescription` = '莱玛要你把她的便条带给洛克莫丹的索格伦·博雷尔森。';
UPDATE `quest_template` SET `LogDescription` = '索格鲁姆想要你把莱玛的信送到铁炉堡的齿轮切割者科格斯宾。' WHERE `ID` = 18177 AND `LogDescription` = '索格伦要你把莱玛的便条带给铁炉堡的齿轮切削者·科格斯平纳。';
UPDATE `quest_template` SET `LogDescription` = '齿轮切割者想要你把莱玛的包裹带回格里斯·瑟尔登。' WHERE `ID` = 18178 AND `LogDescription` = '齿轮切削者要你把莱玛的包裹带回给格莱斯·瑟登。';
UPDATE `quest_template` SET `LogDescription` = '格里斯要你带着莱玛的包裹回到湿地，交给莱玛·铜栓。' WHERE `ID` = 18179 AND `LogDescription` = '格莱斯要你把莱玛的包裹带回给洛克莫丹的莱玛·黄铜齿轮。';
UPDATE `quest_template` SET `LogDescription` = '找出珍娜．普劳德摩尔女士并且逃离倒影大厅。' WHERE `ID` = 24500 AND `LogDescription` = '找到吉安娜·普罗德摩尔，并逃出映像大厅。';
UPDATE `quest_template` SET `LogDescription` = '在倒影大厅入口与珍娜·普劳德摩尔女士会合。' WHERE `ID` = 24711 AND `LogDescription` = '在映像大厅的入口与吉安娜女士汇合。';
UPDATE `quest_template` SET `LogDescription` = '在倒影大厅里面与希瓦娜斯·风行者女士会合' WHERE `ID` = 24713 AND `LogDescription` = '在映像大厅的入口与希尔瓦娜斯汇合。';
UPDATE `quest_template` SET `LogDescription` = '把褪色的可爱邀请卡拿给暴风城的巡官史尼卜·凸栓。' WHERE `ID` = 24745 AND `LogDescription` = '将褪色的情人节卡片交给暴风城的探员斯尼普·滑栓。';
UPDATE `quest_template` SET `LogDescription` = '找出希瓦娜斯·风行者女士并且逃离倒影大厅。' WHERE `ID` = 24802 AND `LogDescription` = '找到希尔瓦娜斯·风行者，并逃出映像大厅。';
UPDATE `quest_template` SET `LogDescription` = '完成教官汽轴的命令，然后回去向崔德·火钻队长报告。' WHERE `ID` = 25199 AND `LogDescription` = '完成军士教练斯蒂姆兰克的命令，然后回去向崔德·火钻队长报告。';
UPDATE `quest_template` SET `LogDescription` = '英雄，我们需要你的帮助！$B$B我们的冶炼厂在应付刚刚接到的大订单时遇到了困难！$B$B收集15份魔铁锭。当然，你的帮助会得到丰厚的回报，英雄。' WHERE `ID` = 26053 AND `LogDescription` = '收集 15 个魔铁锭';
UPDATE `quest_template` SET `LogDescription` = '杀死10个生锈的收割傀儡，然后回到詹森农场的弗尔布劳农民那里。' WHERE `ID` = 26993 AND `LogDescription` = '杀死 10 个生锈的收割魔像，回到简森农场的农夫弗尔布罗那里。';
UPDATE `quest_template` SET `LogDescription` = '和萨尔迪恩农场的萨尔迪恩农民谈谈。' WHERE `ID` = 26994 AND `LogDescription` = '与萨尔迪恩农场的农夫萨尔迪恩交谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个收割傀儡，然后回到萨尔迪恩农场的萨尔迪恩农民那里。' WHERE `ID` = 26995 AND `LogDescription` = '杀死 10 个收割魔像，回到萨尔迪恩农场的农夫萨尔迪恩那里。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个收割监视者，然后回到萨尔迪恩农场的萨尔迪恩农民那里。' WHERE `ID` = 26996 AND `LogDescription` = '杀死 10 个收割看守，回到萨尔迪恩农场的农夫萨尔迪恩那里。';
UPDATE `quest_template` SET `LogDescription` = '杀死10个收割割草机，然后回到萨尔迪恩农场的萨尔迪恩农民那里。' WHERE `ID` = 26997 AND `LogDescription` = '杀死 10 个收割死神，回到萨尔迪恩农场的农夫萨尔迪恩那里。';
UPDATE `quest_template` SET `LogDescription` = '从洛克莫丹的黑铁工兵处收集一份爆破科技，带给丹奥加兹的丹奥加兹工程师。' WHERE `ID` = 41715 AND `LogDescription` = '把石坝附近一名黑铁工兵身上的爆破科技带给丹奥加兹的克伦库·线地。';
UPDATE `quest_template` SET `LogDescription` = '阅读风暴法典，然后前往北郡山谷寻找妮基·塞斯拉。' WHERE `ID` = 49976 AND `LogDescription` = '阅读风暴法典，前往北郡山谷寻找妮基·塞斯拉。';
UPDATE `quest_template` SET `LogDescription` = '阅读守护者的誓言，然后前往北郡山谷寻找加斯。' WHERE `ID` = 49977 AND `LogDescription` = '阅读守护者誓约，前往北郡山谷寻找格斯。';
UPDATE `quest_template` SET `LogDescription` = '阅读圣骑士的誓约，然后前往北郡山谷寻找威廉修士。' WHERE `ID` = 49978 AND `LogDescription` = '阅读圣殿骑士誓言，前往北郡山谷寻找威廉修士。';
UPDATE `quest_template` SET `LogDescription` = '阅读鲜血魔典，然后前往北郡山谷寻找"无声"威斯普。' WHERE `ID` = 49979 AND `LogDescription` = '阅读鲜血魔典，前往北郡山谷寻找沉默者维斯普。';
UPDATE `quest_template` SET `LogDescription` = '阅读游侠指南，然后前往北郡山谷寻找月溪镇的欧文。' WHERE `ID` = 49980 AND `LogDescription` = '阅读游侠指南，前往北郡山谷寻找月溪镇的欧文。';
UPDATE `quest_template` SET `LogDescription` = '阅读时空手稿，然后前往北郡山谷寻找索里多尔米。' WHERE `ID` = 49981 AND `LogDescription` = '阅读时空手稿，前往北郡山谷寻找索里多米。';
UPDATE `quest_template` SET `LogDescription` = '阅读通灵日志，然后前往北郡山谷寻找恶棍哈尔伯特。' WHERE `ID` = 49982 AND `LogDescription` = '阅读死灵日志，前往北郡山谷寻找恶棍哈尔伯特。';
UPDATE `quest_template` SET `LogDescription` = '阅读烈焰法典，然后前往北郡山谷寻找火焰之王科比。' WHERE `ID` = 49983 AND `LogDescription` = '阅读火焰法典，前往北郡山谷寻找焚化者科比。';
UPDATE `quest_template` SET `LogDescription` = '阅读禁断论文，然后前往北郡山谷寻找疯子帕塔尔。' WHERE `ID` = 49984 AND `LogDescription` = '阅读禁忌论著，前往北郡山谷寻找疯癫的帕塔尔。';
UPDATE `quest_template` SET `LogDescription` = '阅读工程学手册，然后前往北郡山谷寻找诺曼·戈尔郡。' WHERE `ID` = 49985 AND `LogDescription` = '阅读工程手册，前往北郡山谷寻找诺曼·戈德希尔。';
UPDATE `quest_template` SET `LogDescription` = '阅读太阳圣典，然后前往北郡山谷寻找牧师尼索尼。' WHERE `ID` = 49986 AND `LogDescription` = '阅读太阳圣典，前往北郡山谷寻找随军牧师尼索尼。';
UPDATE `quest_template` SET `LogDescription` = '阅读死亡手册，然后前往北郡山谷寻找"剥离者"特罗斯。' WHERE `ID` = 49987 AND `LogDescription` = '阅读死亡手册，前往北郡山谷寻找清除者特罗斯。';
UPDATE `quest_template` SET `LogDescription` = '阅读符文铭文，然后前往北郡山谷寻找旺达·贝勒津。' WHERE `ID` = 49988 AND `LogDescription` = '阅读符文铭文，前往北郡山谷寻找旺达·贝雷津。';
UPDATE `quest_template` SET `LogDescription` = '前往北郡山谷寻找"掠夺者"阿曼达。' WHERE `ID` = 49990 AND `LogDescription` = '前往北郡山谷寻找掠夺者阿曼达。';
UPDATE `quest_template` SET `LogDescription` = '前往北郡修道院寻找亚拉医生。' WHERE `ID` = 49991 AND `LogDescription` = '前往北郡修道院寻找雅拉医生。';
UPDATE `quest_template` SET `LogDescription` = '前往北郡修道院寻找埃林·特里亚斯。' WHERE `ID` = 49992 AND `LogDescription` = '前往北郡修道院寻找艾林·特里亚斯。';
UPDATE `quest_template` SET `LogDescription` = '阅读风暴法典，然后前往冷脊山谷寻找埃伦德·风暴嗝。' WHERE `ID` = 51000 AND `LogDescription` = '寻找风暴法典，并到寒脊山谷寻找埃伦德·风暴吐息。';
UPDATE `quest_template` SET `LogDescription` = '阅读守护者的誓言，然后前往冷脊山谷寻找"铁锤"卡松。' WHERE `ID` = 51001 AND `LogDescription` = '寻找守护者誓言，并到寒脊山谷寻找卡松·巨锤。';
UPDATE `quest_template` SET `LogDescription` = '阅读圣骑士的誓约，然后前往冷脊山谷寻找西杜伊斯·普莱德。' WHERE `ID` = 51002 AND `LogDescription` = '寻找圣殿骑士誓约，并到寒脊山谷寻找西杜伊斯·普莱德。';
UPDATE `quest_template` SET `LogDescription` = '阅读游侠指南，然后前往冷脊山谷寻找巴胡尔·强鬃。' WHERE `ID` = 51003 AND `LogDescription` = '寻找游侠指南，并到寒脊山谷寻找巴鲁尔·强鬃。';
UPDATE `quest_template` SET `LogDescription` = '阅读时空手稿，然后前往冷脊山谷寻找比科。' WHERE `ID` = 51004 AND `LogDescription` = '寻找时光手稿，并到寒脊山谷寻找比科。';
UPDATE `quest_template` SET `LogDescription` = '阅读通灵日志，然后前往冷脊山谷寻找萨维娜·幽暗。' WHERE `ID` = 51005 AND `LogDescription` = '寻找死灵日志，并到寒脊山谷寻找萨维娜·幽暗。';
UPDATE `quest_template` SET `LogDescription` = '阅读烈焰法典，然后前往冷脊山谷寻找黛比·旋火。' WHERE `ID` = 51006 AND `LogDescription` = '寻找烈焰法典，并到寒脊山谷寻找黛比·旋焰。';
UPDATE `quest_template` SET `LogDescription` = '阅读禁断论文，然后前往冷脊山谷寻找克利波·末日哨。' WHERE `ID` = 51007 AND `LogDescription` = '寻找禁忌论著，并到寒脊山谷寻找克利波·末日哨。';
UPDATE `quest_template` SET `LogDescription` = '阅读太阳圣典，然后前往冷脊山谷寻找石光牧师。' WHERE `ID` = 51008 AND `LogDescription` = '寻找太阳圣典，并到寒脊山谷寻找石光教士。';
UPDATE `quest_template` SET `LogDescription` = '阅读工程学手册，然后前往冷脊山谷寻找宾克·冷栓。' WHERE `ID` = 51009 AND `LogDescription` = '寻找工程手册，并到寒脊山谷寻找宾克尔·寒矢。';
UPDATE `quest_template` SET `LogDescription` = '阅读符文铭文，然后前往冷脊山谷寻找穆尔蒙·熔炉。' WHERE `ID` = 51010 AND `LogDescription` = '寻找符文铭文，并到寒脊山谷寻找穆尔蒙·引信熔炉。';
UPDATE `quest_template` SET `LogDescription` = '阅读古代石板，然后前往冷脊山谷寻找格雷林·铁须。' WHERE `ID` = 51011 AND `LogDescription` = '寻找古老石板，并到寒脊山谷寻找格雷林·铁须。';
UPDATE `quest_template` SET `LogDescription` = '前往冷脊山谷寻找"征服者"伊洛。' WHERE `ID` = 51012 AND `LogDescription` = '到寒脊山谷寻找伊罗·征服者。';
UPDATE `quest_template` SET `LogDescription` = '阅读原始法典，然后前往冷脊山谷寻找卡索·锤拳。' WHERE `ID` = 51013 AND `LogDescription` = '寻找原始法典，并到寒脊山谷寻找卡索·锤拳。';
UPDATE `quest_template` SET `LogDescription` = '阅读死亡手册，然后前往冷脊山谷寻找齐帕克·配重。' WHERE `ID` = 51014 AND `LogDescription` = '寻找死亡手册，并到寒脊山谷寻找齐帕克·齿轮配重。';
UPDATE `quest_template` SET `LogDescription` = '在试炼谷寻找织肉者切拉。' WHERE `ID` = 52001 AND `LogDescription` = '前往试炼谷寻找织肉者切拉。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找"枯手"鲁格拉。' WHERE `ID` = 52002 AND `LogDescription` = '前往试炼谷寻找拉格拉·枯手。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找洞穴军士长戈尔穆克。' WHERE `ID` = 52004 AND `LogDescription` = '前往试炼谷寻找巢穴中士戈穆克。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找"复生者"克拉格尔。' WHERE `ID` = 52006 AND `LogDescription` = '前往试炼谷寻找复生者克拉加。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找狼骑手亚拉。' WHERE `ID` = 52009 AND `LogDescription` = '前往试炼谷寻找狼骑兵雅拉。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找吉娜·铭纹·里德。' WHERE `ID` = 52010 AND `LogDescription` = '前往试炼谷寻找齐娜·铭文解读者。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找吉姆切恩。' WHERE `ID` = 52011 AND `LogDescription` = '前往试炼谷寻找齐姆切因。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找潘贾戈·阳视。' WHERE `ID` = 52012 AND `LogDescription` = '前往试炼谷寻找潘加乔·日见者。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找"真理承载者"奥莫古格。' WHERE `ID` = 52013 AND `LogDescription` = '前往试炼谷寻找真理使者奥莫古尔格。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找机械男孩帕罗德。' WHERE `ID` = 52014 AND `LogDescription` = '前往试炼谷寻找技工小子帕罗德。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找"智者"奎斯佩。' WHERE `ID` = 52015 AND `LogDescription` = '前往试炼谷寻找智者奎斯普。';
UPDATE `quest_template` SET `LogDescription` = '前往试炼谷寻找洛尔乔库。' WHERE `ID` = 52016 AND `LogDescription` = '前往试炼谷寻找罗尔乔库。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找入殓师奇特。' WHERE `ID` = 53000 AND `LogDescription` = '前往丧钟镇寻找殡葬者奇泰。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找伊琳娜·瓦尔德。' WHERE `ID` = 53001 AND `LogDescription` = '前往丧钟镇寻找伊琳娜·瓦尔里德。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找萨迪厄斯·虚空行者。' WHERE `ID` = 53002 AND `LogDescription` = '前往丧钟镇寻找萨迪厄斯·虚空追寻者。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找达尔达尼斯。' WHERE `ID` = 53003 AND `LogDescription` = '前往丧钟镇寻找达达尼斯。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找亡灵卫兵布拉德福斯。' WHERE `ID` = 53004 AND `LogDescription` = '前往丧钟镇寻找死亡守卫布拉德福斯。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找布拉尔穆拉尔。' WHERE `ID` = 53005 AND `LogDescription` = '前往丧钟镇寻找布拉尔穆拉。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找多纳尔·瘟疫编织者。' WHERE `ID` = 53006 AND `LogDescription` = '前往丧钟镇寻找多纳尔·瘟疫编织者。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找夸多尔米。' WHERE `ID` = 53007 AND `LogDescription` = '前往丧钟镇寻找夸多弥。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找卡德穆斯·烬焰。' WHERE `ID` = 53008 AND `LogDescription` = '前往丧钟镇寻找卡德摩斯·余烬烈焰。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找古斯塔夫·疫翼。' WHERE `ID` = 53009 AND `LogDescription` = '前往丧钟镇寻找古斯塔夫·枯萎飞行。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找威廉·巴尔提尔。' WHERE `ID` = 53010 AND `LogDescription` = '前往丧钟镇寻找威廉·巴尔蒂尔。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找达伯特·斯泰兹。' WHERE `ID` = 53011 AND `LogDescription` = '前往丧钟镇寻找达伯特·斯塔兹。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找日言者塔蕾西亚。' WHERE `ID` = 53012 AND `LogDescription` = '前往丧钟镇寻找太阳低语者塔莱西亚。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找维尔利昂·宏钟。' WHERE `ID` = 53013 AND `LogDescription` = '前往丧钟镇寻找瓦利昂·宏钟。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找莱利·杰特。' WHERE `ID` = 53014 AND `LogDescription` = '前往丧钟镇寻找莱利·杰特。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找毒液收集者彭多。' WHERE `ID` = 53015 AND `LogDescription` = '前往丧钟镇寻找药剂师凯兰。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找暗影行者沃斯。' WHERE `ID` = 53016 AND `LogDescription` = '前往丧钟镇寻找暗影行者沃斯。';
UPDATE `quest_template` SET `LogDescription` = '前往亡灵镇寻找贝利·恐怖恨。' WHERE `ID` = 53017 AND `LogDescription` = '前往丧钟镇寻找贝利·恐恨。';
UPDATE `quest_template` SET `LogDescription` = '阅读星图，然后前往亡灵镇寻找兰德拉尼斯。' WHERE `ID` = 53201 AND `LogDescription` = '阅读星辰图，前往丧钟镇寻找兰德拉尼斯。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找学徒亚克·知粮。' WHERE `ID` = 55100 AND `LogDescription` = '前往纳拉其营地寻找学徒雅克·知识谷。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找乌尔萨·梦魇。' WHERE `ID` = 55101 AND `LogDescription` = '前往纳拉其营地寻找乌尔莎·梦耙。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找洛舒之子奥科乌内。' WHERE `ID` = 55102 AND `LogDescription` = '前往纳拉其营地寻找奥库恩，洛舒的选民。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找日行者雷角。' WHERE `ID` = 55103 AND `LogDescription` = '前往纳拉其营地寻找逐日者·雷角。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找戈赫罗。' WHERE `ID` = 55104 AND `LogDescription` = '前往纳拉其营地寻找戈罗。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找莫塔赫·碎岩者。' WHERE `ID` = 55106 AND `LogDescription` = '前往纳拉其营地寻找莫塔·碎石。';
UPDATE `quest_template` SET `LogDescription` = '前往纳拉其营地寻找图安图赫·云尾。' WHERE `ID` = 55107 AND `LogDescription` = '前往纳拉其营地寻找图安图·云尾。';
UPDATE `quest_template` SET `LogDescription` = '多年来，安其拉古城遗址一直处于荒芜和休眠状态。塞纳里奥议会始终密切关注着这些废墟，但除了这里和那里的几只超大型虫子外，他们的职责相当沉默。$B$B直到最近，我们才收到来自塞纳里奥议会的消息，说遗址内部活动频繁。他们目前正在准备一支探险队进行调查。$B$B加入塞纳里奥部队，调查废墟。消灭在那里发现的任何虫子和其他敌对怪物。' WHERE `ID` = 77877 AND `LogDescription` = '阻止安其拉虫人的入侵。';
UPDATE `quest_template` SET `LogDescription` = '未经练习的战士最先倒下。与其他玩家决斗，练习战斗技巧。享受这种体验，并将其带入未来的战斗中。' WHERE `ID` = 80651 AND `LogDescription` = '你已被挑战与其他五位英雄决斗。';
UPDATE `quest_template` SET `LogDescription` = '该任务将为你和你队伍中的每个人带来战场经验奖励。该任务只会在完成该内容时给予额外经验。达到最高等级并完成目标，即可获得额外的声望奖励！' WHERE `ID` = 80954 AND `LogDescription` = '在战场中转生并获得额外奖励。';
UPDATE `quest_template` SET `LogDescription` = '威望，附带地下城中的额外奖励。' WHERE `ID` = 80955 AND `LogDescription` = '在地下城中转生并获得额外奖励。';
UPDATE `quest_template` SET `LogDescription` = '这个任务会让你和你队伍中的每个人在开放世界中获得额外经验。该任务只会在完成该内容时给予额外经验。达到最高等级并完成目标，即可获得额外的声望奖励！' WHERE `ID` = 80956 AND `LogDescription` = '在开放世界中转生并获得额外奖励。';
UPDATE `quest_template` SET `LogDescription` = '与拍卖行内的Ethereals交谈。' WHERE `ID` = 81000 AND `LogDescription` = '与拍卖行内的虚灵交谈。';
UPDATE `quest_template` SET `LogDescription` = '公告板将为完成普通地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。' WHERE `ID` = 81244 AND `LogDescription` = '将成功完成普通地下城的证明带到任意主城的召唤板。';
UPDATE `quest_template` SET `LogDescription` = '公告板将为完成英雄地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。' WHERE `ID` = 81245 AND `LogDescription` = '将成功完成英雄地下城的证明带到任意主城的召唤板。';
UPDATE `quest_template` SET `LogDescription` = '公告板将为完成史诗地下城的精英冒险者提供丰厚奖励。前往地下城搜索器并加入一个小队，来证明你的价值，然后将你的成功证明，带到公告板来领取奖励。' WHERE `ID` = 81246 AND `LogDescription` = '将成功完成史诗地下城的证明带到任意主城的召唤板。';
UPDATE `quest_template` SET `LogDescription` = '在莫高雷山谷最陡峭的石柱顶端，是牛头人建造家园的地方。雷霆崖是一座与众不同的城市。烧毁它并消灭牛头人的首领凯恩・血蹄。' WHERE `ID` = 81255 AND `LogDescription` = '在雷霆崖杀死凯恩·血蹄。';
UPDATE `quest_template` SET `LogDescription` = '削弱玛塞斯特拉废墟中的纳迦数量。' WHERE `ID` = 88850 AND `LogDescription` = '削减玛塞斯特拉废墟中纳迦的数量。';
UPDATE `quest_template` SET `LogDescription` = '从黑海岸沿线的鳞牙纳迦手中收集5把纳迦弯刀、5把纳迦长刃和5把纳迦长矛。' WHERE `ID` = 88860 AND `LogDescription` = '从黑海岸沿岸的暴鳞纳迦身上收集 5 把纳迦弯刀、5 把纳迦长刃和 5 支纳迦长矛。';
UPDATE `quest_template` SET `LogDescription` = '与阿玛雅·达斯维船长交谈。' WHERE `ID` = 88870 AND `LogDescription` = '与阿玛雅·暗幕队长交谈。';
UPDATE `quest_template` SET `LogDescription` = '从闪金镇东边的强盗堡垒中找回4个被偷的补给箱。' WHERE `ID` = 100073 AND `LogDescription` = '从闪金镇以东的强盗堡垒取回4个被盗的补给箱。';
UPDATE `quest_template` SET `LogDescription` = '回到杜汉元帅处。' WHERE `ID` = 100074 AND `LogDescription` = '回到杜汉元帅那里。';
UPDATE `quest_template` SET `LogDescription` = '通过杀死暮光召唤者并击杀女祭司安达莉尔，来阻止主宰之刃的仪式。' WHERE `ID` = 100076 AND `LogDescription` = '杀掉暮光召唤者并击杀女祭司安达莉尔，阻止主宰之刃的仪式。';
UPDATE `quest_template` SET `LogDescription` = '带领任何团队击败最终团队首领。' WHERE `ID` = 100077 AND `LogDescription` = '领导任意团队击败最终团队首领。';
UPDATE `quest_template` SET `LogDescription` = '带领任意非史诗钥石的地下城队伍击败最终地下城首领。' WHERE `ID` = 100078 AND `LogDescription` = '领导任意非史诗+地下城队伍击败最终地下城首领。';
UPDATE `quest_template` SET `LogDescription` = '在奈杉德农场击杀妖术师格罗斯纳尔。' WHERE `ID` = 100082 AND `LogDescription` = '在内桑德农庄杀死妖术师幽嗥。';
UPDATE `quest_template` SET `LogDescription` = '帮助埃德蒙·克雷斯特法尔逃离敦霍尔德城堡，然后返回南海镇找希斯·维博斯。' WHERE `ID` = 100083 AND `LogDescription` = '帮助埃德蒙·克雷斯特福尔逃离敦霍尔德城堡，然后回到南海镇找希思·沃博斯。';
UPDATE `quest_template` SET `LogDescription` = '尽情探索暴风城，然后前往飞行管理员邓加·朗饮处飞往西部荒野继续你的冒险。' WHERE `ID` = 100466 AND `LogDescription` = '尽情探索暴风城，然后拜访飞行管理员杜加尔·朗德瑞克飞往西部荒野继续你的冒险。';
UPDATE `quest_template` SET `LogDescription` = '拜访试炼守护者斯通尼·塔克。' WHERE `ID` = 149181 AND `LogDescription` = '拜访 石坚·塔克，试炼守护者。';
UPDATE `quest_template` SET `LogDescription` = '拜访试炼守护者斯通尼·塔克。' WHERE `ID` = 149182 AND `LogDescription` = '拜访 石坚·塔克，试炼守护者。';
UPDATE `quest_template` SET `LogDescription` = '将每种品质的附魔各添加1个到你的收藏中。' WHERE `ID` = 149185 AND `LogDescription` = '将每种品质的各 1 个附魔加入你的收藏。';
UPDATE `quest_template` SET `LogDescription` = '在激活附魔界面中填满所有空余的神秘附魔槽位。' WHERE `ID` = 149186 AND `LogDescription` = '填满激活附魔界面中每一个空置的神秘附魔槽位。';
UPDATE `quest_template` SET `LogDescription` = '所有艾泽拉斯英雄请注意：$B$B泰拉尔也许是伊瑟拉的叛逃副官中受影响最严重的一个，他一直在吓唬艾泽拉斯的居民。他与翡翠梦境中的黑暗力量相互作用，粉碎了泰拉尔的理智和肉体。现在，这条龙以幽灵的形式存在，能够分裂成多个实体，每个实体都拥有毁灭性的魔力。泰拉尔是一个狡猾而无情的敌人，他一心想把自己的疯狂变成艾泽拉斯居民的现实。' WHERE `ID` = 170015 AND `LogDescription` = '杀死梦魇巨龙泰拉尔！';
UPDATE `quest_template` SET `LogDescription` = '在暴风城城堡庭院中找到楼梯，与申请者大厅的瑟文·达伦加尔领主交谈。' WHERE `ID` = 175000 AND `LogDescription` = '在暴风城要塞的庭院里找到阶梯，前往请愿者厅与塞文·达伦加尔领主交谈。';
UPDATE `quest_template` SET `LogDescription` = '参加贵族的聚会。' WHERE `ID` = 175001 AND `LogDescription` = '出席贵族们的集会。';
UPDATE `quest_template` SET `LogDescription` = '向斯卡德艾尔德达伦加尔庄园的阿拉松·达伦加尔报到。' WHERE `ID` = 175002 AND `LogDescription` = '前往斯卡德尔德的达伦加尔庄园，向阿拉松·达伦加尔报到。';
UPDATE `quest_template` SET `LogDescription` = '在达伦加尔庄园内找到阿拉森的日记。' WHERE `ID` = 175003 AND `LogDescription` = '在达伦加尔庄园内找到阿拉松的日志。';
UPDATE `quest_template` SET `LogDescription` = '下到达伦加尔庄园的井中，调查隐藏在内的东西。' WHERE `ID` = 175004 AND `LogDescription` = '下到达伦加尔庄园的水井深处，调查其中隐藏的事物。';
UPDATE `quest_template` SET `LogDescription` = '消灭伊尔迪尔的威胁，揭露他们在达伦加尔庄园井中策划的阴谋。' WHERE `ID` = 175005 AND `LogDescription` = '消除艾尔迪尔人的威胁，并揭露他们在达伦加尔庄园水井中酝酿的阴谋。';
UPDATE `quest_template` SET `LogDescription` = '向灰空的塞蕾妮娅·寒霜女士报告。' WHERE `ID` = 175006 AND `LogDescription` = '前往格雷斯基，向塞伦娅·冷沼女士报到。';
UPDATE `quest_template` SET `LogDescription` = '向灰空王座厅的德雷文爵士报告。' WHERE `ID` = 175007 AND `LogDescription` = '前往格雷斯基王座厅，向德雷温爵士报到。';
UPDATE `quest_template` SET `LogDescription` = '前往灰天，将货物交给杜盖恩。' WHERE `ID` = 175008 AND `LogDescription` = '前往格雷斯基，将货物交给杜尔盖恩。';
UPDATE `quest_template` SET `LogDescription` = '向邓舍尔的阿姆罗斯·达戈尔队长报告。' WHERE `ID` = 175009 AND `LogDescription` = '前往邓希尔，向阿姆罗斯·达戈尔队长报到。';
UPDATE `quest_template` SET `LogDescription` = '向国王大道灰空哨站的温德姆中士报告。' WHERE `ID` = 175010 AND `LogDescription` = '前往王者大道上的格雷斯基前哨，向温德海姆中士报到。';
UPDATE `quest_template` SET `LogDescription` = '向克雷斯特海恩的埃尔罗斯神父报告。' WHERE `ID` = 175011 AND `LogDescription` = '前往克雷斯特海恩，向埃尔罗斯神父报到。';
UPDATE `quest_template` SET `LogDescription` = '向圣风悬空修道院的阿姆罗德神父报到。' WHERE `ID` = 175012 AND `LogDescription` = '前往悬空圣风修道院，向阿姆罗德神父报到。';
UPDATE `quest_template` SET `LogDescription` = '挑战正在经历信仰危机的见习生，通过决斗让他们记住圣风的等级制度。' WHERE `ID` = 175013 AND `LogDescription` = '向陷入信仰危机的见习者发起决斗，让他们记起圣风的尊卑秩序。';
UPDATE `quest_template` SET `LogDescription` = '找到阿姆罗德神父派去对付穴居人的十字军战士。' WHERE `ID` = 175014 AND `LogDescription` = '找到阿姆罗德神父派去对付穴居怪的十字军。';
UPDATE `quest_template` SET `LogDescription` = '击败污坑的穴居人。' WHERE `ID` = 175015 AND `LogDescription` = '击败污坑的穴居怪。';
UPDATE `quest_template` SET `LogDescription` = '摧毁污坑中穴居人信仰的偶像。' WHERE `ID` = 175016 AND `LogDescription` = '摧毁污坑中穴居怪信仰的神像。';
UPDATE `quest_template` SET `LogDescription` = '击败污秽矿坑的污秽之王奥古斯都。' WHERE `ID` = 175017 AND `LogDescription` = '在污坑击败污坑之王奥古斯都。';
UPDATE `quest_template` SET `LogDescription` = '在北艾尔文森林的深石洞穴内找回被盗的货物。' WHERE `ID` = 175018 AND `LogDescription` = '在北艾尔文的深石洞窟中找回被抢的货物。';
UPDATE `quest_template` SET `LogDescription` = '击败藏匿在北艾尔文森林深石洞穴中的强盗。' WHERE `ID` = 175019 AND `LogDescription` = '击败藏身于深石洞窟的北艾尔文强盗。';
UPDATE `quest_template` SET `LogDescription` = '击败北艾尔文森林兰登湖的鱼人。' WHERE `ID` = 175020 AND `LogDescription` = '击败北艾尔文兰登湖的鱼人。';
UPDATE `quest_template` SET `LogDescription` = '在兰登湖采集钩草并交给受伤的渔夫。' WHERE `ID` = 175021 AND `LogDescription` = '在兰登湖采集钩草，交给受伤的渔夫。';
UPDATE `quest_template` SET `LogDescription` = '潜入暴风城城堡的申请者大厅，打开小米奇的烧瓶。' WHERE `ID` = 175022 AND `LogDescription` = '潜入暴风城要塞内的请愿者厅，打开小米奇的水壶。';
UPDATE `quest_template` SET `LogDescription` = '击败铁枝矿井的豺狼人，探索其隧道寻找失踪的矿工。' WHERE `ID` = 175023 AND `LogDescription` = '击败铁枝矿洞的豺狼人，探索矿道，寻找失踪的矿工。';
UPDATE `quest_template` SET `LogDescription` = '寻找住在邓舍尔上方悬崖、孤独小屋中的女巫，请她帮忙解除矿工的诅咒。' WHERE `ID` = 175024 AND `LogDescription` = '去邓希尔上方峭壁间的孤独小屋寻找那位女巫，请她帮忙解除矿工们所受的诅咒。';
UPDATE `quest_template` SET `LogDescription` = '从在邓舍尔周围游荡的精灵那里获取精灵之尘。摇动附魔的花朵来召唤他们。' WHERE `ID` = 175025 AND `LogDescription` = '从邓希尔一带游荡的小精灵身上取得妖精之尘。摇动被施了魔法的花朵即可将它们召来。';
UPDATE `quest_template` SET `LogDescription` = '在矿井中对豺狼人测试贝尔德雷德的药水。你需要先削弱他们。' WHERE `ID` = 175026 AND `LogDescription` = '在矿洞里的豺狼人身上试验贝尔德雷德的药水。你需要先削弱它们。';
UPDATE `quest_template` SET `LogDescription` = '找到穿越魔法屏障到达镀金山谷的方法。到达后，与阿玛兰茜·内米尔女士交谈。' WHERE `ID` = 175027 AND `LogDescription` = '设法穿过那道魔法屏障，抵达镀金谷。到达后与阿玛兰瑟·奈米尔女士交谈。';
UPDATE `quest_template` SET `LogDescription` = '收集制作著名邓舍尔派所需的小麦。' WHERE `ID` = 175028 AND `LogDescription` = '收集制作著名的邓希尔馅饼所需的小麦。';
UPDATE `quest_template` SET `LogDescription` = '启动风车生产制作著名邓舍尔派所需的面粉。' WHERE `ID` = 175029 AND `LogDescription` = '启动风车，磨出制作著名的邓希尔馅饼所需的面粉。';
UPDATE `quest_template` SET `LogDescription` = '从邓舍尔酒馆获取邓舍尔鸡蛋和优质风拂牛奶。' WHERE `ID` = 175030 AND `LogDescription` = '从邓希尔酒馆取得邓希尔鸡蛋和上等风袭奶。';
UPDATE `quest_template` SET `LogDescription` = '等待面包师完成制作著名的邓舍尔派。' WHERE `ID` = 175031 AND `LogDescription` = '等待面包师做好著名的邓希尔馅饼。';
UPDATE `quest_template` SET `LogDescription` = '找到属于邓舍尔搬运工达罗德的魔法护身符。' WHERE `ID` = 175032 AND `LogDescription` = '找到邓希尔搬运工达隆德遗失的魔法护符。';
UPDATE `quest_template` SET `LogDescription` = '拿起达罗德的商品，通过洞穴前往镀金山谷。到达后，前往纳玛瑞安圣所找到哈尔丁·绿歌。' WHERE `ID` = 175033 AND `LogDescription` = '取走达隆德的货物，穿过洞穴前往镀金谷。到达后前往纳玛丽恩圣所，找到哈尔丁·绿歌。';
UPDATE `quest_template` SET `LogDescription` = '杀死斯卡代尔德熊，把它们的毛皮带给约恩·萨尔or。' WHERE `ID` = 175034 AND `LogDescription` = '杀死斯卡德尔德熊，把它们的毛皮带给约南·塔洛尔。';
UPDATE `quest_template` SET `LogDescription` = '寻找线索追踪阿贝隆和凯恩，看看他们遭遇了什么。' WHERE `ID` = 175035 AND `LogDescription` = '寻找线索，追踪阿贝隆与凯恩，查明他们遭遇了什么。';
UPDATE `quest_template` SET `LogDescription` = '检查兰德克旁边的尸体，伪装成伊尔迪尔潜入埃尔德梅恩洞穴。' WHERE `ID` = 175036 AND `LogDescription` = '检查兰德克身旁的尸体，伪装成艾尔迪尔混入艾尔德梅因洞窟。';
UPDATE `quest_template` SET `LogDescription` = '向伊尔迪尔候选人发起挑战并击败他们。' WHERE `ID` = 175037 AND `LogDescription` = '向艾尔迪尔候选者发起决斗并击败他们。';
UPDATE `quest_template` SET `LogDescription` = '在埃尔德曼矿坑击杀酋长克拉加恩，将他的头颅带给兰德克。' WHERE `ID` = 175038 AND `LogDescription` = '在艾尔德梅因矿洞中杀死克拉加恩酋长，并把他的头带给兰德克。';
UPDATE `quest_template` SET `LogDescription` = '找到打开凯恩笼子的钥匙。为此，击败附近的伊尔迪尔。' WHERE `ID` = 175039 AND `LogDescription` = '找到能打开凯恩牢笼的钥匙。为此，击败附近的艾尔迪尔。';
UPDATE `quest_template` SET `LogDescription` = '返回克雷斯特海恩的阿拉利亚，告诉她你发现的关于她儿子们命运的消息。' WHERE `ID` = 175040 AND `LogDescription` = '回到克雷斯特海恩向阿拉莉娅复命，告诉她你查到的关于她两个儿子下落的真相。';
UPDATE `quest_template` SET `LogDescription` = '在克雷斯特海恩墓地，将阿贝隆的遗物埋在诺汉·多尔门墓旁。' WHERE `ID` = 175041 AND `LogDescription` = '在克雷斯特海恩墓园，把阿贝隆的遗物埋到诺甘石棚的墓旁。';
UPDATE `quest_template` SET `LogDescription` = '击败在克雷斯特海恩教堂地穴中徘徊的亡灵。' WHERE `ID` = 175042 AND `LogDescription` = '击败在克雷斯特海恩教堂地下墓室中游荡的亡灵。';
UPDATE `quest_template` SET `LogDescription` = '在冠岩教堂的地下墓穴中找到阿兰娜的坟墓。' WHERE `ID` = 175043 AND `LogDescription` = '在克雷斯特海恩教堂的墓室中找到阿兰娜的墓。';
UPDATE `quest_template` SET `LogDescription` = '在冠岩的旅店找到艾斯琳。' WHERE `ID` = 175044 AND `LogDescription` = '到克雷斯特海恩的旅店找艾什琳。';
UPDATE `quest_template` SET `LogDescription` = '获得三位斯卡德德女巫的祝福。' WHERE `ID` = 175045 AND `LogDescription` = '获得三位斯卡德尔德女巫的祝福。';
UPDATE `quest_template` SET `LogDescription` = '为商人默塞尔捕捉斯卡代尔德鳟鱼。' WHERE `ID` = 175046 AND `LogDescription` = '为商人梅塞尔捕捉斯卡德尔德鳟鱼。';
UPDATE `quest_template` SET `LogDescription` = '消灭锯齿洞穴内的伊尔迪尔。' WHERE `ID` = 175047 AND `LogDescription` = '消灭锯齿洞窟内的艾尔迪尔。';
UPDATE `quest_template` SET `LogDescription` = '深入夜织洞穴，击败角族，关闭黑木裂隙。' WHERE `ID` = 175048 AND `LogDescription` = '进入夜织洞窟，击败有角者，并封上黑木裂隙。';
UPDATE `quest_template` SET `LogDescription` = '在急救用品中搜索厚绷带，救治伤员。' WHERE `ID` = 175049 AND `LogDescription` = '在急救物资中找出厚绷带，救治伤员。';
UPDATE `quest_template` SET `LogDescription` = '在霜鬃伏击周围找回阵亡士兵的徽章。' WHERE `ID` = 175050 AND `LogDescription` = '在霜鬃伏击地一带找回阵亡士兵的徽记。';
UPDATE `quest_template` SET `LogDescription` = '杀死在国王大道游荡的霜鬃伏击者。' WHERE `ID` = 175051 AND `LogDescription` = '杀死在王者大道上游荡的霜鬃伏击者。';
UPDATE `quest_template` SET `LogDescription` = '杀死祖拉蒙达废墟和洞穴内的霜鬃巨魔。' WHERE `ID` = 175052 AND `LogDescription` = '杀死祖拉蒙达废墟与洞窟中的霜鬃巨魔。';
UPDATE `quest_template` SET `LogDescription` = '获得主钥匙，释放祖拉蒙达洞穴内的人质。' WHERE `ID` = 175053 AND `LogDescription` = '取得万能钥匙，解救祖拉蒙达洞窟内的人质。';
UPDATE `quest_template` SET `LogDescription` = '将阿格拉莫尔的头交给弗里伦中尉。' WHERE `ID` = 175054 AND `LogDescription` = '将阿格拉莫尔的头颅交给弗里伦中尉。';
UPDATE `quest_template` SET `LogDescription` = '联系旧瞭望塔的莎拉修女。' WHERE `ID` = 175055 AND `LogDescription` = '前往旧哨塔与莎拉修女联系。';
UPDATE `quest_template` SET `LogDescription` = '向圣光祈祷为伤员带来安慰，并向篝火中投入木柴来维持它。' WHERE `ID` = 175056 AND `LogDescription` = '向圣光祈祷，为伤者带来慰藉，并向篝火中投入木柴。';
UPDATE `quest_template` SET `LogDescription` = '在卡拉多尔桥杀死晋升者阿尔塔''津。' WHERE `ID` = 175057 AND `LogDescription` = '在卡拉多尔桥击杀飞升者阿尔塔津。';
UPDATE `quest_template` SET `LogDescription` = '收集卡拉多尔桥内的医疗箱、武器和弹药。' WHERE `ID` = 175058 AND `LogDescription` = '收集卡拉多尔桥内的医疗物资箱、武器与弹药。';
UPDATE `quest_template` SET `LogDescription` = '将发生的一切告诉德雷文爵士。' WHERE `ID` = 175059 AND `LogDescription` = '向德雷温爵士禀报一切经过。';
UPDATE `quest_template` SET `LogDescription` = '点燃国王大道周围的人类和巨魔尸体。' WHERE `ID` = 175060 AND `LogDescription` = '焚烧王者大道沿途的人类与巨魔尸体。';
UPDATE `quest_template` SET `LogDescription` = '找到斯卡伊登村，消灭伊尔迪尔的存在，将他们的首领的头交给德雷文爵士。' WHERE `ID` = 175061 AND `LogDescription` = '找到斯凯德恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。';
UPDATE `quest_template` SET `LogDescription` = '击败斯卡伊登村附近河边潜伏的黑暗德鲁伊。' WHERE `ID` = 175062 AND `LogDescription` = '击败潜伏在斯凯德恩村附近河边的黑暗德鲁伊。';
UPDATE `quest_template` SET `LogDescription` = '找到加尔代恩村，消灭伊尔迪尔的存在，将他们的首领的头交给德雷文爵士。' WHERE `ID` = 175063 AND `LogDescription` = '找到加尔代恩村，清除此地的艾尔迪尔，并将他们首领的头颅交给德雷温爵士。';
UPDATE `quest_template` SET `LogDescription` = '从道莫尔峰收集野猪肉。' WHERE `ID` = 175064 AND `LogDescription` = '从道莫尔峰收集野猪的肉。';
UPDATE `quest_template` SET `LogDescription` = '清理道莫尔峰的狮鹫巢穴，收集掉落的羽毛。' WHERE `ID` = 175065 AND `LogDescription` = '清理道莫尔峰的狮鹫巢穴，并收集掉落的羽毛。';
UPDATE `quest_template` SET `LogDescription` = '在道莫尔峰骑上狮鹫达尔恩，飞越斯卡代尔德。' WHERE `ID` = 175066 AND `LogDescription` = '在道莫尔峰骑上名为达恩的狮鹫，飞越斯卡德尔德。';
UPDATE `quest_template` SET `LogDescription` = '在影牙湖畔的孤独小屋与拉尔达交谈。' WHERE `ID` = 175067 AND `LogDescription` = '与影井湖畔孤屋中的拉尔达交谈。';
UPDATE `quest_template` SET `LogDescription` = '杀死9个影牙鱼人战士和5个影牙鱼人预言者。' WHERE `ID` = 175068 AND `LogDescription` = '杀死9名影井鱼人战士和5名影井鱼人预言者。';
UPDATE `quest_template` SET `LogDescription` = '在影牙瀑布寻找关于多萝西下落的线索。' WHERE `ID` = 175069 AND `LogDescription` = '在影井瀑布搜寻多萝西下落的线索。';
UPDATE `quest_template` SET `LogDescription` = '处理影牙附近的狗头人威胁。' WHERE `ID` = 175070 AND `LogDescription` = '解决影井一带的狗头人威胁。';
UPDATE `quest_template` SET `LogDescription` = '在影牙洞穴内寻找关于多萝西下落的线索。' WHERE `ID` = 175071 AND `LogDescription` = '在影井洞窟中搜寻多萝西下落的线索。';
UPDATE `quest_template` SET `LogDescription` = '在风拂哨站与多萝西的父亲罗斯福斯对质。' WHERE `ID` = 175072 AND `LogDescription` = '到风袭哨塔质问多萝西的父亲罗斯福斯。';
UPDATE `quest_template` SET `LogDescription` = '与影牙村的奶酪大师阿尔莫交谈。' WHERE `ID` = 175073 AND `LogDescription` = '与影井村的奶酪大师阿尔莫交谈。';
UPDATE `quest_template` SET `LogDescription` = '用风拂奶牛的新鲜牛奶装满桶。' WHERE `ID` = 175074 AND `LogDescription` = '从风袭的奶牛身上挤满几桶鲜奶。';
UPDATE `quest_template` SET `LogDescription` = '从风拂洞穴收集新鲜霉菌。' WHERE `ID` = 175075 AND `LogDescription` = '从风袭洞窟采集新鲜霉菌。';
UPDATE `quest_template` SET `LogDescription` = '剪风拂绵羊的毛，收集羊毛捆。' WHERE `ID` = 175076 AND `LogDescription` = '为风袭的绵羊剪毛，收集成捆的羊毛。';
UPDATE `quest_template` SET `LogDescription` = '杀死高风狼和它们的头狼，天喉。' WHERE `ID` = 175077 AND `LogDescription` = '杀死高风狼群，以及它们的头狼天喉。';
UPDATE `quest_template` SET `LogDescription` = '前往塔脚下堤坝上的阿拉塞尔营地。' WHERE `ID` = 175078 AND `LogDescription` = '前往塔脚下堤岸旁的阿拉塞尔营地。';
UPDATE `quest_template` SET `LogDescription` = '击败从后方围攻安德拉斯特堡垒的黑石兽人战士。' WHERE `ID` = 175079 AND `LogDescription` = '从后方击败围攻安德拉斯特要塞的黑石兽人战士。';
UPDATE `quest_template` SET `LogDescription` = '在附近的树林中寻找安德拉斯特堡垒的狩猎大师凯瑟里克·萨德森。' WHERE `ID` = 175081 AND `LogDescription` = '在附近的林地中寻找安德拉斯特要塞的狩猎大师凯瑟里克·萨德森。';
UPDATE `quest_template` SET `LogDescription` = '从曲丘森林收集牦牛肉来喂养要塞的士兵。' WHERE `ID` = 175082 AND `LogDescription` = '在崎岖丘陵的森林中收集牦牛肉，以供养要塞的士兵。';
UPDATE `quest_template` SET `LogDescription` = '找到泉水边的高等精灵，获取一批附魔水。' WHERE `ID` = 175083 AND `LogDescription` = '找到泉水旁的高等精灵，取得一批魔法之水。';
UPDATE `quest_template` SET `LogDescription` = '用附魔水装满双耳瓶，击败泉水的守护灵魂，将其带回安德拉斯特要塞治疗受伤的士兵。' WHERE `ID` = 175084 AND `LogDescription` = '用魔法之水装满陶瓮，击败泉水的守护之灵，再把它带回安德拉斯特要塞治愈受伤的士兵。';
UPDATE `quest_template` SET `LogDescription` = '向安德拉斯特要塞新到的新兵发起决斗。' WHERE `ID` = 175085 AND `LogDescription` = '向安德拉斯特要塞新到的士兵发起决斗。';
UPDATE `quest_template` SET `LogDescription` = '在凯雷波尔要塞外围找到军情七处的特工。' WHERE `ID` = 175086 AND `LogDescription` = '在凯雷博尔堡垒外郊找到军情七处的特工。';
UPDATE `quest_template` SET `LogDescription` = '潜入凯雷波尔要塞，消灭马厩管理员威维尔、屠夫艾戈尔和术士卡雷戈尔。' WHERE `ID` = 175087 AND `LogDescription` = '潜入凯雷博尔堡垒，除掉兽栏管理员威维尔、屠夫埃戈尔和术士卡雷戈尔。';
UPDATE `quest_template` SET `LogDescription` = '在凯雷波尔要塞的堡垒中击杀黑石冠军库尔甘。' WHERE `ID` = 175088 AND `LogDescription` = '在凯雷博尔堡垒的棱堡中杀死黑石勇士库尔甘。';
UPDATE `quest_template` SET `LogDescription` = '击败潜伏在影泉的黑石伏击者。' WHERE `ID` = 175089 AND `LogDescription` = '击败潜伏在影井中的黑石伏击者。';
UPDATE `quest_template` SET `LogDescription` = '回到安德拉斯特要塞的摩尔指挥官那里。' WHERE `ID` = 175090 AND `LogDescription` = '回到安德拉斯特要塞，向指挥官摩尔复命。';
UPDATE `quest_template` SET `LogDescription` = '击败安德拉斯特要塞附近的黑铁矮人，揭露他们的计划。收集他们的笔记，然后拼凑起来破译他们的计划。' WHERE `ID` = 175092 AND `LogDescription` = '击败安德拉斯特要塞附近的黑铁矮人，弄清他们的图谋。收集他们留下的笔记，再将其拼合整理，以破解他们的计划。';
UPDATE `quest_template` SET `LogDescription` = '通知 Dun Kazad 的领主阿扎加尔·石歌。' WHERE `ID` = 175093 AND `LogDescription` = '通知铁炉堡的参议员巴林·红石。';
UPDATE `quest_template` SET `LogDescription` = '在镀金山谷找到梅雷迪尔·阳心，确保她安全。' WHERE `ID` = 175094 AND `LogDescription` = '在镀金谷找到梅雷迪尔·阳心，并确认她平安无事。';
UPDATE `quest_template` SET `LogDescription` = '在镀金山谷为梅雷迪尔·阳心收集贝洛莱特花。' WHERE `ID` = 175095 AND `LogDescription` = '在镀金谷为梅雷迪尔·阳心采集贝洛莱特花。';
UPDATE `quest_template` SET `LogDescription` = '使用纳马里恩水晶安抚狂怒的树人，然后找到考拉诺斯。' WHERE `ID` = 175096 AND `LogDescription` = '使用纳玛丽恩水晶安抚愤怒树人，然后找到考拉诺斯。';
UPDATE `quest_template` SET `LogDescription` = '在镀金山谷杀死血精灵法师并摧毁他们的恶魔水晶。' WHERE `ID` = 175097 AND `LogDescription` = '在镀金谷杀死血精灵魔导师，摧毁他们的恶魔水晶。';
UPDATE `quest_template` SET `LogDescription` = '使用德鲁伊琥珀治愈镀金山谷中受伤的树妖。' WHERE `ID` = 175098 AND `LogDescription` = '使用德鲁伊琥珀治疗镀金谷中受伤的树妖。';
UPDATE `quest_template` SET `LogDescription` = '回到阿玛兰斯·内米尔女士那里，警告她森林下的威胁。' WHERE `ID` = 175099 AND `LogDescription` = '回到阿玛兰瑟·奈米尔女士身边，警告她森林之下潜藏的威胁。';
UPDATE `quest_template` SET `LogDescription` = '潜入圣所下的湖泊，找到淹没的入口，进入艾尔达亚之厅。' WHERE `ID` = 175100 AND `LogDescription` = '潜入圣所之下的湖泊，找到水下的入口，进入厄尔达娅之厅。';
UPDATE `quest_template` SET `LogDescription` = '在艾尔达亚之厅内杀死"家族"的邪教徒。' WHERE `ID` = 175101 AND `LogDescription` = '杀死厄尔达娅之厅内家族的教徒。';
UPDATE `quest_template` SET `LogDescription` = '在艾尔达亚之厅深处对抗族长萨里安，结束他的疯狂。' WHERE `ID` = 175102 AND `LogDescription` = '在厄尔达娅之厅深处与塔利昂族长对峙，终结他的疯狂。';
UPDATE `quest_template` SET `LogDescription` = '将神圣的金种子带到采矿村庄，种在矿附近。' WHERE `ID` = 175103 AND `LogDescription` = '把祝福金种交给矿村里的阿尔托·比尔伯格，并将它种在矿洞旁。';
UPDATE `quest_template` SET `LogDescription` = '从镀金山谷的森林地面收集附魔松果，带给塞勒多恩。' WHERE `ID` = 175104 AND `LogDescription` = '在镀金谷的林地上采集附魔松果，交给塞勒多恩。';
UPDATE `quest_template` SET `LogDescription` = '将塞勒多恩的附魔面包分发给纳马里恩圣所的居民。' WHERE `ID` = 175105 AND `LogDescription` = '把塞勒多恩的附魔面包分发给纳玛丽恩圣所的居民。';
UPDATE `quest_template` SET `LogDescription` = '清除位于圣所北部卡拉多尔桥下的艾尔迪尔营地。' WHERE `ID` = 175106 AND `LogDescription` = '清剿圣所以北、卡拉多尔桥下的艾尔迪尔营地。';
UPDATE `quest_template` SET `LogDescription` = '前往岩碎废墟，向游侠桑德尔报告，调查艾尔迪尔的袭击。' WHERE `ID` = 175107 AND `LogDescription` = '前往碎岩废墟，向游侠坦德尔报到并调查艾尔迪尔人的袭击。';
UPDATE `quest_template` SET `LogDescription` = '在矿洞深处搜索可能在艾尔迪尔袭击中幸存的村民。' WHERE `ID` = 175108 AND `LogDescription` = '深入矿洞深处，寻找可能在艾尔迪尔袭击中幸存的村民。';
UPDATE `quest_template` SET `LogDescription` = '调查矿洞中的幸存者，消灭你遇到的任何威胁。' WHERE `ID` = 175109 AND `LogDescription` = '在矿洞中搜寻幸存者，并消灭你遇到的所有威胁。';
UPDATE `quest_template` SET `LogDescription` = '向桑德尔报告矿洞中发生的事情。' WHERE `ID` = 175110 AND `LogDescription` = '向坦德尔报告矿洞里发生的事。';
UPDATE `quest_template` SET `LogDescription` = '在树林中找到劳瑞林和泰尔佩里昂的营地。' WHERE `ID` = 175111 AND `LogDescription` = '在森林中找到劳瑞林与泰尔佩里昂的营地。';
UPDATE `quest_template` SET `LogDescription` = '在布雷卡格高地击败艾尔迪尔。' WHERE `ID` = 175112 AND `LogDescription` = '击败布赖卡格高地的艾尔迪尔。';
UPDATE `quest_template` SET `LogDescription` = '使用劳瑞林的爆炸炸药摧毁布雷卡格高地瞭望塔。' WHERE `ID` = 175113 AND `LogDescription` = '使用劳瑞林的炸药包摧毁布赖卡格高地哨塔。';
UPDATE `quest_template` SET `LogDescription` = '在布雷卡格高地击败酋长赛达恩' WHERE `ID` = 175114 AND `LogDescription` = '在布赖卡格高地击败赛达恩酋长';
UPDATE `quest_template` SET `LogDescription` = '使用泰尔佩里昂的猫科护身符潜入贝埃尔斯卡达，揭露艾尔迪尔的计划。' WHERE `ID` = 175117 AND `LogDescription` = '使用泰尔佩里昂的猫形护符潜入巴列斯卡达，查明艾尔迪尔的计划。';
UPDATE `quest_template` SET `LogDescription` = '与迪尔德丽交谈，查明裂岩人民的命运。' WHERE `ID` = 175118 AND `LogDescription` = '与黛尔德拉交谈，了解碎岩百姓的命运。';
UPDATE `quest_template` SET `LogDescription` = '在巴伊莱斯卡达山丘上击碎莫格维纳的沉默者的面具来解放他们。' WHERE `ID` = 175119 AND `LogDescription` = '在巴列斯卡达上方的山丘上击碎面具，解救摩根娜的寂静者。';
UPDATE `quest_template` SET `LogDescription` = '拜访雄鹿祭坛，献上骨制护符以获得他的祝福。' WHERE `ID` = 175120 AND `LogDescription` = '前往巨鹿祭坛，献上骨制护符以求得他的祝福。';
UPDATE `quest_template` SET `LogDescription` = '将迪尔德丽的毒药送往灰堡城堡厨房的哈格隆德·多罗斯处。' WHERE `ID` = 175121 AND `LogDescription` = '把黛尔德拉的毒药交给格雷斯基城堡厨房里的哈格隆德·多罗斯。';
UPDATE `quest_template` SET `LogDescription` = '将有毒的点心送到塞蕾尼亚女士的私人房间。' WHERE `ID` = 175122 AND `LogDescription` = '把毒点心送到塞伦娅女士的私人内室。';
UPDATE `quest_template` SET `LogDescription` = '聆听塞蕾尼亚·寒湖女士的忏悔。' WHERE `ID` = 175123 AND `LogDescription` = '聆听塞伦娅·冷沼女士的忏悔。';
UPDATE `quest_template` SET `LogDescription` = '将塞蕾尼亚女士的戒指送到巴伊莱斯卡达的迪尔德丽处。' WHERE `ID` = 175124 AND `LogDescription` = '把塞伦娅女士的戒指交给巴列斯卡达的黛尔德拉。';
UPDATE `quest_template` SET `LogDescription` = '进入莫格维纳的小屋，取回她的魔法书。' WHERE `ID` = 175125 AND `LogDescription` = '进入摩根娜的小屋，取回她的魔典。';
UPDATE `quest_template` SET `LogDescription` = '进入暗影骨渊，在莫格维娜完成仪式前击败她。' WHERE `ID` = 175126 AND `LogDescription` = '进入影骨深渊，在摩根娜完成仪式之前击败她。';
UPDATE `quest_template` SET `LogDescription` = '查明逃往凋零海岸的裂岩难民的命运。' WHERE `ID` = 175127 AND `LogDescription` = '查明逃往褪色海岸的碎岩难民的下落。';
UPDATE `quest_template` SET `LogDescription` = '深入凋零海岸的鱼人村庄，解救裂岩囚犯，然后向桑德尔报告。' WHERE `ID` = 175128 AND `LogDescription` = '深入褪色海岸的鱼人村落，救出碎岩的俘虏，然后向坦德尔复命。';
UPDATE `quest_template` SET `LogDescription` = '消灭凋零海岸的刺鳞鱼人威胁。' WHERE `ID` = 175129 AND `LogDescription` = '消灭褪色海岸的刺鳞鱼人威胁。';
UPDATE `quest_template` SET `LogDescription` = '将未知的鱼人刺尖送到灰堡的阿尔卡里安处。' WHERE `ID` = 175130 AND `LogDescription` = '把来历不明的鱼人棘刺交给格雷斯基的阿尔卡里安。';
UPDATE `quest_template` SET `LogDescription` = '侦查蜿蜒之路上的伏击地点，调查发生了什么，追踪大使萨尔加斯·安威玛尔。' WHERE `ID` = 175131 AND `LogDescription` = '侦察蜿蜒之路上的埋伏现场，调查事情的经过，并找到塔加斯·安威玛尔大使。';
UPDATE `quest_template` SET `LogDescription` = '与尼维拉恩的旅店老板达利尼尔交谈，请他帮助找一个能解读信件加密内容的人。' WHERE `ID` = 175132 AND `LogDescription` = '与尼维拉恩的旅店老板达利格尼尔交谈，请他帮忙找出能够破译信件加密内容的人。';
UPDATE `quest_template` SET `LogDescription` = '喂养尼维拉恩农场的牦牛，清理马厩中的脏稻草。' WHERE `ID` = 175133 AND `LogDescription` = '喂养尼维拉恩农场的牦牛，并清理它们畜栏里的脏稻草。';
UPDATE `quest_template` SET `LogDescription` = '与旅店的达利尼尔交谈，帮助他代表戈林为口渴的顾客提供啤酒。' WHERE `ID` = 175134 AND `LogDescription` = '在旅店里与达利格尼尔交谈，代戈林帮他给口渴的客人上酒。';
UPDATE `quest_template` SET `LogDescription` = '在丹卡赞寻找铁炉堡外交使团首领萨尔加斯·安威玛尔参议员，向他汇报你的发现。' WHERE `ID` = 175135 AND `LogDescription` = '在丹卡扎德寻找铁炉堡外交车队的首领、参议员塔加斯·安威玛尔，向他禀报你的发现。';
UPDATE `quest_template` SET `LogDescription` = '前往丹卡赞城的谒见广场，向领主阿扎加尔·石歌报到。' WHERE `ID` = 175136 AND `LogDescription` = '前往丹卡扎德的觐见广场，向阿扎加尔·石歌领主报到。';
UPDATE `quest_template` SET `LogDescription` = '与丹卡赞的博格沃尔夫将军交谈，了解如何协助城市防御。' WHERE `ID` = 175137 AND `LogDescription` = '与丹卡扎德的鲍格沃夫将军交谈，看看你能如何协助城防。';
UPDATE `quest_template` SET `LogDescription` = '前往机械天线前哨站，与机械工程师诺丁·螺丝刀交谈。' WHERE `ID` = 175138 AND `LogDescription` = '前往麦坦泰纳前哨，与机械师诺丁·螺丝刀交谈。';
UPDATE `quest_template` SET `LogDescription` = '前往机械天线站，查明正在发生的事情。' WHERE `ID` = 175140 AND `LogDescription` = '前往麦坦泰纳站，查明那里正在发生什么。';
UPDATE `quest_template` SET `LogDescription` = '在机械天线站击败裂天线穴居怪。' WHERE `ID` = 175141 AND `LogDescription` = '击败麦坦泰纳站的天线撕裂者穴居怪。';
UPDATE `quest_template` SET `LogDescription` = '在机械天线站收集机械天线零件。' WHERE `ID` = 175142 AND `LogDescription` = '在麦坦泰纳站收集麦坦泰纳零件。';
UPDATE `quest_template` SET `LogDescription` = '在机械天线站击败领导穴居怪的黑铁矮人。' WHERE `ID` = 175143 AND `LogDescription` = '击败在麦坦泰纳站率领穴居怪的黑铁矮人。';
UPDATE `quest_template` SET `LogDescription` = '护送警报机器人到机械天线前哨站。' WHERE `ID` = 175144 AND `LogDescription` = '把报警机器人搬运到麦坦泰纳前哨。';
UPDATE `quest_template` SET `LogDescription` = '前往 Dun Kazad，向鲍格沃尔夫通报元天线站的事件。' WHERE `ID` = 175145 AND `LogDescription` = '前往丹卡扎德，把麦坦泰纳站发生的事告知鲍格沃夫。';
UPDATE `quest_template` SET `LogDescription` = '击败在博雷奥斯要塞周围徘徊的霜鬃巨魔。' WHERE `ID` = 175147 AND `LogDescription` = '击败在博雷奥斯堡附近游荡的霜鬃巨魔。';
UPDATE `quest_template` SET `LogDescription` = '从冬之路博雷奥斯要塞周围的巢穴中回收狮鹫蛋。' WHERE `ID` = 175148 AND `LogDescription` = '从寒冬之路上博雷奥斯堡周边的巢穴中取回狮鹫蛋。';
UPDATE `quest_template` SET `LogDescription` = '击败霜鬃袭击者的首领，将他的头带给达尔格兰。' WHERE `ID` = 175149 AND `LogDescription` = '击败霜鬃劫掠者的首领，把他的头颅交给达格兰。';
UPDATE `quest_template` SET `LogDescription` = '摧毁冬之路霜鬃营地的部落补给。' WHERE `ID` = 175150 AND `LogDescription` = '摧毁寒冬之路上霜鬃营地里的部落补给。';
UPDATE `quest_template` SET `LogDescription` = '杀死冬之路霜鬃营地的部落特工。' WHERE `ID` = 175151 AND `LogDescription` = '杀死寒冬之路上霜鬃营地里的部落密探。';
UPDATE `quest_template` SET `LogDescription` = '沿着冬之路前往莫罗杜因山顶，保护斯里姆姆斯免受巨魔的伤害。' WHERE `ID` = 175152 AND `LogDescription` = '沿寒冬之路前往莫罗杜因山顶，保护斯里姆斯不受巨魔侵害。';
UPDATE `quest_template` SET `LogDescription` = '从冬之路霜鬃营地的巨魔那里获取精神香，前往残峰山顶。' WHERE `ID` = 175153 AND `LogDescription` = '从寒冬之路霜鬃营地的巨魔手中取得灵魂熏香，并前往瘸峰之巅。';
UPDATE `quest_template` SET `LogDescription` = '与安祖尔丁交谈，前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。' WHERE `ID` = 175154 AND `LogDescription` = '与安祖尔丁交谈以前往雪豹神殿。击败病态软泥怪，找到洛阿的祭坛。';
UPDATE `quest_template` SET `LogDescription` = '询问祖拉尼兹关于攻击斯里姆姆斯神殿的奇怪有毒巨魔。' WHERE `ID` = 175155 AND `LogDescription` = '向祖拉尼兹打听那些袭击斯里姆斯神庙的怪异毒化巨魔。';
UPDATE `quest_template` SET `LogDescription` = '回到 Dun Kazad，向鲍格沃尔夫通报病光之子的威胁。' WHERE `ID` = 175156 AND `LogDescription` = '返回丹卡扎德，向鲍格沃夫告知病光之子带来的威胁。';
UPDATE `quest_template` SET `LogDescription` = '击败驻扎在安祖拉克洞穴中的霜鬃巨魔。' WHERE `ID` = 175157 AND `LogDescription` = '击败盘踞在安祖拉克洞窟中的霜鬃巨魔。';
UPDATE `quest_template` SET `LogDescription` = '击败驻扎在安祖拉克洞穴中的霜鬃巨魔。' WHERE `ID` = 175158 AND `LogDescription` = '击败盘踞在安祖拉克洞窟中的霜鬃巨魔。';
UPDATE `quest_template` SET `LogDescription` = '击败安祖拉克洞穴中领导噬骨巨魔的女巫。' WHERE `ID` = 175159 AND `LogDescription` = '击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。';
UPDATE `quest_template` SET `LogDescription` = '击败在安祖拉克洞穴中领导噬骨巨魔的女巫。' WHERE `ID` = 175160 AND `LogDescription` = '击败在安祖拉克洞窟中统领噬骨者巨魔的女巫。';
UPDATE `quest_template` SET `LogDescription` = '在凯雷德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。' WHERE `ID` = 175161 AND `LogDescription` = '在凯莱德-扎拉姆冰湖附近猎杀山羊并收集它们的肉。';
UPDATE `quest_template` SET `LogDescription` = '登上智能蒸汽坦克，将其交给元天线哨站的机械师诺丁·螺丝刀。' WHERE `ID` = 175162 AND `LogDescription` = '登上智能蒸汽坦克，把它送到麦坦泰纳前哨的机械师诺丁·螺丝刀那里。';
UPDATE `quest_template` SET `LogDescription` = '收集旧坦克模块，从冰冻湖底回收旋转侏儒零件。' WHERE `ID` = 175163 AND `LogDescription` = '收集旧坦克模块，并从冰湖底取回旋转陀螺侏儒零件。';
UPDATE `quest_template` SET `LogDescription` = '驾驶智能蒸汽涡轮坦克前往安达斯特要塞。' WHERE `ID` = 175164 AND `LogDescription` = '驾驶智能蒸汽涡轮坦克前往安德拉斯特要塞';
UPDATE `quest_template` SET `LogDescription` = '激活钓鱼装置，收集卡扎德默湖的鱼。' WHERE `ID` = 175165 AND `LogDescription` = '启动钓鱼装置，收集卡扎德米尔湖的鱼。';
UPDATE `quest_template` SET `LogDescription` = '参加雪幕墓地英雄霍尔多尔·石拳的葬礼，与他的遗孀交谈。' WHERE `ID` = 175166 AND `LogDescription` = '前往雪幕墓地参加勇士霍尔多尔·石拳的葬礼，并与他的遗孀交谈。';
UPDATE `quest_template` SET `LogDescription` = '与主教贝恩和族长卡泽米尔交谈，了解他们的信仰和教义。' WHERE `ID` = 175167 AND `LogDescription` = '与贝奥恩主教和卡泽米尔族长交谈，了解他们的信仰与教义。';
UPDATE `quest_template` SET `LogDescription` = '告知贝恩主教你愿意协助仪式。' WHERE `ID` = 175168 AND `LogDescription` = '告知贝奥恩主教你愿意协助这场仪式。';
UPDATE `quest_template` SET `LogDescription` = '告知卡泽米尔族长你愿意协助仪式。' WHERE `ID` = 175169 AND `LogDescription` = '告知卡泽米尔族长你愿意协助这场仪式。';
UPDATE `quest_template` SET `LogDescription` = '帮忙整理雪幕墓地。' WHERE `ID` = 175170 AND `LogDescription` = '帮忙清理雪幕墓地。';
UPDATE `quest_template` SET `LogDescription` = '帮忙整理雪幕墓地' WHERE `ID` = 175171 AND `LogDescription` = '帮忙清理雪幕墓地';
UPDATE `quest_template` SET `LogDescription` = '调查墓地边缘以找到威胁的来源。然后，消除它。' WHERE `ID` = 175172 AND `LogDescription` = '前往墓地外围调查，找出威胁的源头，然后将其消除。';
UPDATE `quest_template` SET `LogDescription` = '调查墓地边缘以找到威胁的来源。然后，消除它。' WHERE `ID` = 175173 AND `LogDescription` = '前往墓地外围调查，找出威胁的源头，然后将其消除。';
UPDATE `quest_template` SET `LogDescription` = '沿着通往赫尔根峰的小路走，向火焰守护者恩里尔报到。' WHERE `ID` = 175174 AND `LogDescription` = '沿着通往赫尔根峰的山路前行，向守焰者恩里尔报到。';
UPDATE `quest_template` SET `LogDescription` = '沿着通往赫尔根峰的小路走，向火焰守护者恩里尔报到。' WHERE `ID` = 175175 AND `LogDescription` = '沿着通往赫尔根峰的山路前行，向守焰者恩里尔报到。';
UPDATE `quest_template` SET `LogDescription` = '击败在赫尔根峰徘徊的冰霜元素。' WHERE `ID` = 175176 AND `LogDescription` = '击败在赫尔根峰游荡的寒霜元素。';
UPDATE `quest_template` SET `LogDescription` = '从恩里尔的营地收集木桩，扔进团结火盆中以助长火焰。' WHERE `ID` = 175177 AND `LogDescription` = '从恩里尔的营地收集木桩，投入团结火盆中为火焰添柴。';
UPDATE `quest_template` SET `LogDescription` = '等待团结之灵点燃蜡烛，将其带回墓地。' WHERE `ID` = 175178 AND `LogDescription` = '等待团结之灵点燃蜡烛，再把它带回墓地。';
UPDATE `quest_template` SET `LogDescription` = '告知贝恩主教仪式可以开始了。' WHERE `ID` = 175179 AND `LogDescription` = '通知贝奥恩主教，仪式可以开始了。';
UPDATE `quest_template` SET `LogDescription` = '告知卡泽米尔族长仪式可以开始了。' WHERE `ID` = 175180 AND `LogDescription` = '通知卡泽米尔族长，仪式可以开始了。';
UPDATE `quest_template` SET `LogDescription` = '前往 Dun Kazad，告知德加恩主教石拳家族皈依圣光。' WHERE `ID` = 175181 AND `LogDescription` = '前往丹卡扎德，向德加恩主教禀报石拳家族已皈依圣光。';
UPDATE `quest_template` SET `LogDescription` = '前往 Dun Kazad，告知阿尔比伦族长石拳家族皈依万神殿信条。' WHERE `ID` = 175182 AND `LogDescription` = '前往丹卡扎德，向阿比伦族长禀报石拳家族已皈依万神殿信条。';
UPDATE `quest_template` SET `LogDescription` = '向阿达-贡巴德要塞的山脉卫兵队长报告，就领主的计划发出警报。' WHERE `ID` = 175183 AND `LogDescription` = '向艾达·冈巴德要塞的登山队长报到，并就领主的图谋发出警报。';
UPDATE `quest_template` SET `LogDescription` = '帮助击败阿达-贡巴德要塞附近的暗燃公会斥候和游骑兵。' WHERE `ID` = 175184 AND `LogDescription` = '协助击败艾达·冈巴德要塞附近的影燃公会斥候与游骑兵。';
UPDATE `quest_template` SET `LogDescription` = '从公会被奴役的元素生物身上收集余烬，用于烧灼阿达-贡巴德山脉卫兵的伤口。' WHERE `ID` = 175185 AND `LogDescription` = '从公会奴役的元素身上收集余烬，用它灼烧愈合艾达·冈巴德登山者的伤口。';
UPDATE `quest_template` SET `LogDescription` = '在焰嚎洞穴附近寻找公会线人恩格里姆。' WHERE `ID` = 175186 AND `LogDescription` = '在焰嚎洞穴附近寻找公会的线人恩格里姆。';
UPDATE `quest_template` SET `LogDescription` = '消灭焰嚎洞穴中的暗燃部族雪人。' WHERE `ID` = 175187 AND `LogDescription` = '消灭焰嚎洞穴内影燃部落的雪人。';
UPDATE `quest_template` SET `LogDescription` = '在焰嚎洞穴深处击败术士凯瑟里克，获取他的誓约之戒。' WHERE `ID` = 175188 AND `LogDescription` = '在焰嚎洞穴深处击败术士凯瑟里克，取得他的誓约之戒。';
UPDATE `quest_template` SET `LogDescription` = '从焰嚎洞穴中回收黑暗巫术神器。' WHERE `ID` = 175189 AND `LogDescription` = '从焰嚎洞穴内取回黑暗魔法器物。';
UPDATE `quest_template` SET `LogDescription` = '探索索尔格里姆的伤口，收集暗燃公会同丹卡赞领主之间的阴谋证据。' WHERE `ID` = 175190 AND `LogDescription` = '探索陶尔格里姆之殇，收集影燃公会与丹卡扎德领主勾结的证据。';
UPDATE `quest_template` SET `LogDescription` = '前往黑暗深渊要塞听取公会的新命令。' WHERE `ID` = 175191 AND `LogDescription` = '前往黑渊堡垒，听取公会的新命令。';
UPDATE `quest_template` SET `LogDescription` = '挑战公会新兵并击败他们。' WHERE `ID` = 175192 AND `LogDescription` = '向公会的招募兵发起挑战并击败他们。';
UPDATE `quest_template` SET `LogDescription` = '教训索尔格里姆的伤口的黑石奴隶。' WHERE `ID` = 175193 AND `LogDescription` = '惩戒陶尔格里姆之殇的黑石奴隶。';
UPDATE `quest_template` SET `LogDescription` = '在索尔格里姆的伤口击败暗燃之灵。' WHERE `ID` = 175194 AND `LogDescription` = '击败陶尔格里姆之殇中的影燃之灵。';
UPDATE `quest_template` SET `LogDescription` = '离开索尔格里姆的伤口，将你发现的关于公会阴谋和索拉津·安威玛尔参与的一切告诉恩格里姆。' WHERE `ID` = 175195 AND `LogDescription` = '离开陶尔格里姆之殇，将你发现的关于公会阴谋以及索拉津·安威玛尔涉入其中的一切告知恩格里姆。';
UPDATE `quest_template` SET `LogDescription` = '前往丹卡赞，直接告知领主阿扎加尔·石歌。' WHERE `ID` = 175196 AND `LogDescription` = '前往丹卡扎德，直接告知阿扎加尔·石歌领主。';
UPDATE `quest_template` SET `LogDescription` = '通知暴风城矮人区的相关市民，贵族议会已听到他们的诉求。' WHERE `ID` = 175198 AND `LogDescription` = '告知暴风城矮人区那些忧心的市民，贵族议会已经听到了他们的诉求。';
UPDATE `quest_template` SET `LogDescription` = '在铁枝矿洞收集阴影矿石，找一个能分析它的人。' WHERE `ID` = 175199 AND `LogDescription` = '在铁枝矿洞收集暗影矿石，并找到能分析它的人。 ';
UPDATE `quest_template` SET `LogDescription` = '在霍尔温德修道院及其周围击杀阿尔德伦修士、圣骑士阿比盖尔和塞缪尔·克劳。' WHERE `ID` = 175200 AND `LogDescription` = '在圣风修道院内外杀死奥尔德伦修士、阿比盖尔圣骑士和塞缪尔·克罗。';
UPDATE `quest_template` SET `LogDescription` = '将铁枝矿洞发生的事情告知阿姆罗斯·达格上尉。' WHERE `ID` = 175201 AND `LogDescription` = '将铁枝矿洞中发生的事告知阿姆罗斯·达戈尔队长。';
UPDATE `quest_template` SET `LogDescription` = '前往灰堡，向德雷温爵士报告。' WHERE `ID` = 175202 AND `LogDescription` = '前往格雷斯基，向德雷温爵士汇报。';
UPDATE `quest_template` SET `LogDescription` = '潜入祖母疗愈药剂的酒窖，使用秘密暗门。然后找到三姐妹。' WHERE `ID` = 175203 AND `LogDescription` = '潜入“祖母的良药”的地窖，使用那道暗门。然后找到三姐妹。';
UPDATE `quest_template` SET `LogDescription` = '深入霍尔温德修道院的墓穴，击败红衣主教罗伊斯。' WHERE `ID` = 175204 AND `LogDescription` = '深入圣风修道院的地下墓室，击败罗伊斯枢机主教。';
UPDATE `quest_template` SET `LogDescription` = '返回灰堡，向德雷温爵士报告冠岩发生的事情。' WHERE `ID` = 175205 AND `LogDescription` = '回到格雷斯基，将克雷斯特海恩发生的事报告给德雷温爵士。';
UPDATE `quest_template` SET `LogDescription` = '将精选奶酪送到暴风城公园的扎拉迪尔处。' WHERE `ID` = 175206 AND `LogDescription` = '把什锦奶酪送到暴风城公园的扎拉迪尔手中。';
UPDATE `quest_template` SET `LogDescription` = '了解更多关于斯卡迪尔德危机的信息。' WHERE `ID` = 175207 AND `LogDescription` = '了解更多关于斯卡德尔德危机的消息。';
UPDATE `quest_template` SET `LogDescription` = '前往卡拉诺斯，在山地队长基尔达尔面前报到。' WHERE `ID` = 175208 AND `LogDescription` = '前往卡拉诺斯，到登山队长基尔达面前报到。';
UPDATE `quest_template` SET `LogDescription` = '获得一只斯卡德狐的心脏' WHERE `ID` = 175323 AND `LogDescription` = '取得一颗斯卡德尔德狐狸的心脏。';
UPDATE `quest_template` SET `LogDescription` = '从老雾森林中徘徊的熊身上收集五十颗熊牙。' WHERE `ID` = 175324 AND `LogDescription` = '从旧雾森林游荡的熊身上收集五十颗熊牙。';
UPDATE `quest_template` SET `LogDescription` = '在旧雾森林获得一颗附身乌鸦之眼' WHERE `ID` = 175325 AND `LogDescription` = '在旧雾森林取得一只被附身的乌鸦之眼。';
UPDATE `quest_template` SET `LogDescription` = '杀死徘徊在悬崖脚下邓希尔附近的狼群。' WHERE `ID` = 175326 AND `LogDescription` = '杀死在崖底邓希尔一带徘徊的狼。';
UPDATE `quest_template` SET `LogDescription` = '在邓希尔附近徘徊的狐狸的胃中找到母鸡佩图尼亚的残骸。' WHERE `ID` = 175327 AND `LogDescription` = '在邓希尔一带徘徊的某只狐狸腹中，找到母鸡佩图尼亚的遗骸。';
UPDATE `quest_template` SET `LogDescription` = '前往灰空教堂，将克雷斯特海恩墓穴中发生的事告知康瑟牧师' WHERE `ID` = 175328 AND `LogDescription` = '向格雷斯基教堂的牧师康瑟尔禀报克雷斯特海恩地穴里发生的事。';
UPDATE `quest_template` SET `LogDescription` = '将拉维亚·维尔莫的挂坠盒带给风吟修道院的圣器管理员塔雷斯' WHERE `ID` = 175329 AND `LogDescription` = '把拉维娅·维尔莫的吊坠带到圣风修道院，交给圣器保管人塔雷斯。';
UPDATE `quest_template` SET `LogDescription` = '将杜尔甘·戈拉尔的卷轴交给克雷斯特海恩的法警' WHERE `ID` = 175330 AND `LogDescription` = '把杜尔盖恩·戈拉尔的卷轴交给克雷斯特海恩的村长。';
UPDATE `quest_template` SET `LogDescription` = '将雪歌花交给克雷斯特海恩的艾斯琳' WHERE `ID` = 175331 AND `LogDescription` = '把雪歌花送到克雷斯特海恩的艾什琳手中。';
UPDATE `quest_template` SET `LogDescription` = '从雪歌谷的霜鬃伏击者身上收集十件附魔小饰品' WHERE `ID` = 175332 AND `LogDescription` = '从雪歌谷的霜鬃伏击者身上收集十件附魔饰品。';
UPDATE `quest_template` SET `LogDescription` = '将霜鬃偶像交给灰天中的埃德伦·努布拉。' WHERE `ID` = 175333 AND `LogDescription` = '把霜鬃神像带到格雷斯基，交给埃德伦·努布拉。';
UPDATE `quest_template` SET `LogDescription` = '从斯卡迪尔德古冢收集鹿肉。' WHERE `ID` = 175335 AND `LogDescription` = '从斯卡德尔德墓冢一带收集鹿肉。';
UPDATE `quest_template` SET `LogDescription` = '从巴莱·埃斯卡达上方的洞穴中收集暗苔，并将其带给迪尔德丽。' WHERE `ID` = 175336 AND `LogDescription` = '从巴列斯卡达上方的洞窟中采集暗色苔藓，带给黛尔德拉。';
UPDATE `quest_template` SET `LogDescription` = '将一桶牦牛奶带给丹卡扎德的旅店老板斯通布雷德。' WHERE `ID` = 175337 AND `LogDescription` = '把那一桶牦牛奶带去丹卡扎德，交给旅店老板石辫。';
UPDATE `quest_template` SET `LogDescription` = '在丹·卡扎德附近收集一块完美的霜古狐毛皮。' WHERE `ID` = 175339 AND `LogDescription` = '在丹卡扎德一带取得一张毫无瑕疵的艾尔德弗罗斯特狐皮。';
UPDATE `quest_template` SET `LogDescription` = '将杜拉克的花带到凯雷德-扎拉姆墓地的玛莎·阿戈斯墓前。' WHERE `ID` = 175340 AND `LogDescription` = '把杜拉克的花送到凯莱德-扎拉姆墓园中玛莎·阿戈斯的墓前。';
UPDATE `quest_template` SET `LogDescription` = '在凯雷德-扎拉姆周边地区收集雪镜花。' WHERE `ID` = 175341 AND `LogDescription` = '在凯莱德-扎拉姆一带采集雪镜花';
UPDATE `quest_template` SET `LogDescription` = '在安德拉斯特和凯雷伯尔附近收集黑色座狼毛皮。' WHERE `ID` = 175342 AND `LogDescription` = '在安德拉斯特和凯雷博尔一带收集黑色座狼的毛皮。';
UPDATE `quest_template` SET `LogDescription` = '将瓦埃洛尔的信带给灰天中的阿尔卡里安。' WHERE `ID` = 175343 AND `LogDescription` = '把维洛尔的信交给格雷斯基的阿尔卡里安。';
UPDATE `quest_template` SET `LogDescription` = '击败徘徊在阴风墓穴中的亡灵怪物。' WHERE `ID` = 175344 AND `LogDescription` = '击败游荡在圣风地下墓穴中的亡灵怪物。';
UPDATE `quest_template` SET `LogDescription` = '击败在阴风修道院附近游荡的鹰。' WHERE `ID` = 175345 AND `LogDescription` = '击败在圣风修道院周围盘旋的鹰';
UPDATE `quest_template` SET `LogDescription` = '向卡拉诺斯的巡山人队长基尔达报告，以便他能传话给艾达·古姆巴德，并提醒铁炉堡在边境的探子保持警惕。' WHERE `ID` = 175346 AND `LogDescription` = '向卡拉诺斯的登山队长基尔达报到，以便他把消息转达给艾达·冈巴德，并提醒铁炉堡在边境一带的眼线。';
UPDATE `quest_template` SET `LogDescription` = '在铁枝矿场收集暗影矿石，并找到能分析它的人。' WHERE `ID` = 175347 AND `LogDescription` = '在铁枝矿洞收集影蚀矿石，并找到能分析它的人。';
UPDATE `quest_template` SET `LogDescription` = '向灰天的德莱温爵士汇报，告知他敦卡扎德的情况和面临的困境。' WHERE `ID` = 175348 AND `LogDescription` = '向格雷斯基的德雷温爵士报到，向他禀明丹卡扎德的处境以及他们面临的麻烦。';
UPDATE `quest_template` SET `LogDescription` = '将希尔达的药膏送到邓希尔的乌莉拉·格雷维尔。' WHERE `ID` = 175349 AND `LogDescription` = '把希尔达的药膏送给邓希尔的乌莉拉·格雷谷。';
UPDATE `quest_template` SET `LogDescription` = '把泽尔达的护身符带到影井塞德温马厩的牛那里。' WHERE `ID` = 175350 AND `LogDescription` = '把泽尔达的护符送给影井塞德温马厩里的那头奶牛。';
UPDATE `quest_template` SET `LogDescription` = '前往祭坛，从你的附魔收藏中选择一个神秘附魔，应用到激活的附魔槽位。' WHERE `ID` = 189190 AND `LogDescription` = '拜访一个祭坛，并将你附魔收藏中的一个神秘附魔应用到一个激活附魔槽位。';
UPDATE `quest_template` SET `LogDescription` = '在周围区域找到你的训练师的猎鹰。' WHERE `ID` = 199999 AND `LogDescription` = '在北郡山谷地区找到欧文的猎鹰。';
UPDATE `quest_template` SET `LogDescription` = '杀死那个可疑的生物。' WHERE `ID` = 200000 AND `LogDescription` = '杀死可疑的生物。';
UPDATE `quest_template` SET `LogDescription` = '在猎鹰上使用红色小瓶。' WHERE `ID` = 200001 AND `LogDescription` = '对猎鹰使用红色药瓶。';
UPDATE `quest_template` SET `LogDescription` = '在周围区域找到你的训练师的猎鹰。' WHERE `ID` = 200002 AND `LogDescription` = '在寒脊山谷找到巴鲁尔的猎鹰。';
UPDATE `quest_template` SET `LogDescription` = '杀死那个可疑的生物。' WHERE `ID` = 200003 AND `LogDescription` = '杀死可疑的生物。';
UPDATE `quest_template` SET `LogDescription` = '在猎鹰上使用红色小瓶。' WHERE `ID` = 200004 AND `LogDescription` = '对猎鹰使用红色小瓶。';
UPDATE `quest_template` SET `LogDescription` = '在周围区域找到你的训练师的猎鹰。' WHERE `ID` = 200005 AND `LogDescription` = '在暗影谷找到海德里尔的猎鹰。';
UPDATE `quest_template` SET `LogDescription` = '杀死那个可疑的生物。' WHERE `ID` = 200006 AND `LogDescription` = '杀死可疑的生物。';
UPDATE `quest_template` SET `LogDescription` = '在猎鹰上使用红色小瓶。' WHERE `ID` = 200007 AND `LogDescription` = '对猎鹰使用红色药瓶。';
UPDATE `quest_template` SET `LogDescription` = '在周围区域找到你的训练师的猎鹰。' WHERE `ID` = 200008 AND `LogDescription` = '在试炼谷找到塔敦的猎鹰。';
UPDATE `quest_template` SET `LogDescription` = '杀死那个可疑的生物。' WHERE `ID` = 200009 AND `LogDescription` = '杀死可疑的生物。';
UPDATE `quest_template` SET `LogDescription` = '在猎鹰上使用红色小瓶。' WHERE `ID` = 200010 AND `LogDescription` = '对猎鹰使用红色药瓶。';
UPDATE `quest_template` SET `LogDescription` = '在周围区域找到你的训练师的猎鹰。' WHERE `ID` = 200011 AND `LogDescription` = '在周围地区找到克拉丽丝的猎鹰。';
UPDATE `quest_template` SET `LogDescription` = '杀死那个可疑的生物。' WHERE `ID` = 200012 AND `LogDescription` = '杀死可疑的生物。';
UPDATE `quest_template` SET `LogDescription` = '在猎鹰上使用红色小瓶。' WHERE `ID` = 200013 AND `LogDescription` = '对猎鹰使用红色药瓶。';
UPDATE `quest_template` SET `LogDescription` = '在周围区域找到你的训练师的猎鹰。' WHERE `ID` = 200014 AND `LogDescription` = '在红云台地找到纳瓦特的猎鹰。';
UPDATE `quest_template` SET `LogDescription` = '杀死那个可疑的生物。' WHERE `ID` = 200015 AND `LogDescription` = '杀死可疑的生物。';
UPDATE `quest_template` SET `LogDescription` = '在猎鹰上使用红色小瓶。' WHERE `ID` = 200016 AND `LogDescription` = '对猎鹰使用红色药瓶。';
UPDATE `quest_template` SET `LogDescription` = '从迪菲亚盗贼那里收集《鲜血之书》。' WHERE `ID` = 200017 AND `LogDescription` = '从迪菲亚血巫师那里收集鲜血之书。';
UPDATE `quest_template` SET `LogDescription` = '从可疑的暗夜精灵那里收集血之书。' WHERE `ID` = 200018 AND `LogDescription` = '从可疑的暗夜精灵那里收集鲜血之书。';
UPDATE `quest_template` SET `LogDescription` = '从可疑的血精灵那里收集《血之书》。' WHERE `ID` = 200019 AND `LogDescription` = '从可疑的血精灵那里收集鲜血之书。';
UPDATE `quest_template` SET `LogDescription` = '从神秘的巨魔那里收集《血之书》。' WHERE `ID` = 200020 AND `LogDescription` = '从神秘巨魔那里收集鲜血之书。';
UPDATE `quest_template` SET `LogDescription` = '将神秘药剂泼洒在附近的市民身上。' WHERE `ID` = 200024 AND `LogDescription` = '把神秘药剂泼洒在附近的居民身上。';
UPDATE `quest_template` SET `LogDescription` = '将神秘药剂泼洒在附近的市民身上。' WHERE `ID` = 200025 AND `LogDescription` = '把神秘药剂泼洒在附近的居民身上。';
UPDATE `quest_template` SET `LogDescription` = '将神秘药剂泼洒在附近的市民身上。' WHERE `ID` = 200026 AND `LogDescription` = '把神秘药剂泼洒在附近的居民身上。';
UPDATE `quest_template` SET `LogDescription` = '击杀欺负小瓦祖的狗头人！' WHERE `ID` = 200028 AND `LogDescription` = '杀死欺负小哇祖的狗头人！';
UPDATE `quest_template` SET `LogDescription` = '击杀蝎尾猎手。' WHERE `ID` = 200030 AND `LogDescription` = '杀死蝎子潜伏者。';
UPDATE `quest_template` SET `LogDescription` = '前往附近的月井赞美艾露恩。' WHERE `ID` = 200031 AND `LogDescription` = '前往附近的月井去赞美艾露恩。';
UPDATE `quest_template` SET `LogDescription` = '前往沐莎的古老神龛赞美沐莎。' WHERE `ID` = 200032 AND `LogDescription` = '前往穆莎的古老神龛去赞美穆莎。';
UPDATE `quest_template` SET `LogDescription` = '找到倾倒的雕像并赞美艾露恩。' WHERE `ID` = 200033 AND `LogDescription` = '找到倒下的雕像并赞美艾露恩。';
UPDATE `quest_template` SET `LogDescription` = '击杀懒到无可救药的苦工。' WHERE `ID` = 200034 AND `LogDescription` = '杀死那个极度懒惰的苦工。';
UPDATE `quest_template` SET `LogDescription` = '击杀疯狂的不死族。' WHERE `ID` = 200035 AND `LogDescription` = '杀死疯狂的亡灵。';
UPDATE `quest_template` SET `LogDescription` = '击杀影歌谷的萨特戏弄者。' WHERE `ID` = 200036 AND `LogDescription` = '杀死暗影谷的萨特欺诈者。';
UPDATE `quest_template` SET `LogDescription` = '拜访北郡谷的詹金斯老爹。' WHERE `ID` = 200037 AND `LogDescription` = '拜访北郡山谷的老詹金斯。';
UPDATE `quest_template` SET `LogDescription` = '拜访奥达希尔的萨尔多。' WHERE `ID` = 200038 AND `LogDescription` = '拜访奥达希尔的萨拉多。';
UPDATE `quest_template` SET `LogDescription` = '找到并互动于仪式法阵。' WHERE `ID` = 200040 AND `LogDescription` = '找到并与仪式法阵互动。';
UPDATE `quest_template` SET `LogDescription` = '击杀迪菲亚强盗并掠夺他们的骨头、血肉与头骨。' WHERE `ID` = 200041 AND `LogDescription` = '杀死迪菲亚强盗，拾取他们的骨头、血肉和头骨。';
UPDATE `quest_template` SET `LogDescription` = '击杀不死怪物。' WHERE `ID` = 200042 AND `LogDescription` = '杀死亡灵怪物。';
UPDATE `quest_template` SET `LogDescription` = '找到并互动于仪式法阵。' WHERE `ID` = 200043 AND `LogDescription` = '找到并与仪式法阵互动。';
UPDATE `quest_template` SET `LogDescription` = '击杀穴居怪并掠夺他们的骨头、血肉与头骨。' WHERE `ID` = 200044 AND `LogDescription` = '杀死穴居人并拾取他们的骨头、血肉和头骨。';
UPDATE `quest_template` SET `LogDescription` = '击杀不死怪物。' WHERE `ID` = 200045 AND `LogDescription` = '杀死亡灵怪物。';
UPDATE `quest_template` SET `LogDescription` = '找到并互动于仪式法阵。' WHERE `ID` = 200046 AND `LogDescription` = '找到并与仪式法阵互动。';
UPDATE `quest_template` SET `LogDescription` = '击杀格雷尔并掠夺他们的骨头、血肉与头骨。' WHERE `ID` = 200047 AND `LogDescription` = '杀死格雷尔，拾取他们的骨头、血肉和头骨。';
UPDATE `quest_template` SET `LogDescription` = '击杀不死怪物。' WHERE `ID` = 200048 AND `LogDescription` = '杀死亡灵怪物。';
UPDATE `quest_template` SET `LogDescription` = '找到并互动于仪式法阵。' WHERE `ID` = 200049 AND `LogDescription` = '找到并与仪式法阵互动。';
UPDATE `quest_template` SET `LogDescription` = '击杀小鬼并掠夺他们的骨头、血肉与头骨。' WHERE `ID` = 200050 AND `LogDescription` = '杀死邪恶小鬼，拾取他们的骨头、血肉和头骨。';
UPDATE `quest_template` SET `LogDescription` = '击杀不死怪物。' WHERE `ID` = 200051 AND `LogDescription` = '杀死亡灵怪物。';
UPDATE `quest_template` SET `LogDescription` = '找到并互动于仪式法阵。' WHERE `ID` = 200052 AND `LogDescription` = '找到并与仪式法阵互动。';
UPDATE `quest_template` SET `LogDescription` = '击杀食尸鬼并掠夺他们的骨头、血肉与头骨。' WHERE `ID` = 200053 AND `LogDescription` = '杀死食尸鬼，拾取他们的骨头、血肉和头骨。';
UPDATE `quest_template` SET `LogDescription` = '击杀不死怪物。' WHERE `ID` = 200054 AND `LogDescription` = '杀死亡灵怪物。';
UPDATE `quest_template` SET `LogDescription` = '揭穿女巫并杀死她。' WHERE `ID` = 200055 AND `LogDescription` = '揭露女巫并杀死她。';
UPDATE `quest_template` SET `LogDescription` = '揭穿女巫并杀死她。' WHERE `ID` = 200056 AND `LogDescription` = '揭露女巫并杀死她。';
UPDATE `quest_template` SET `LogDescription` = '揭穿女巫并杀死她。' WHERE `ID` = 200057 AND `LogDescription` = '揭露女巫并杀死她。';
UPDATE `quest_template` SET `LogDescription` = '寻找丢失的坠饰。' WHERE `ID` = 200058 AND `LogDescription` = '找到遗失的吊坠。';
UPDATE `quest_template` SET `LogDescription` = '寻找丢失的坠饰。' WHERE `ID` = 200060 AND `LogDescription` = '找到遗失的项链。';
UPDATE `quest_template` SET `LogDescription` = '寻找丢失的坠饰。' WHERE `ID` = 200061 AND `LogDescription` = '找到遗失的吊坠。';
UPDATE `quest_template` SET `LogDescription` = '寻找丢失的坠饰。' WHERE `ID` = 200062 AND `LogDescription` = '找到遗失的吊坠。';
UPDATE `quest_template` SET `LogDescription` = '寻找丢失的坠饰。' WHERE `ID` = 200064 AND `LogDescription` = '找到遗失的吊坠。';
UPDATE `quest_template` SET `LogDescription` = '收集 3 金属碎片' WHERE `ID` = 200065 AND `LogDescription` = '收集3块废金属。';
UPDATE `quest_template` SET `LogDescription` = '收集 3 金属碎片' WHERE `ID` = 200066 AND `LogDescription` = '收集3块废金属。';
UPDATE `quest_template` SET `LogDescription` = '收集 3 金属碎片' WHERE `ID` = 200067 AND `LogDescription` = '收集3块废金属。';
UPDATE `quest_template` SET `LogDescription` = '收集 3 金属碎片' WHERE `ID` = 200068 AND `LogDescription` = '收集3块废金属。';
UPDATE `quest_template` SET `LogDescription` = '收集 3 金属碎片' WHERE `ID` = 200069 AND `LogDescription` = '收集3块废金属。';
UPDATE `quest_template` SET `LogDescription` = '击杀萨缪尔修士。' WHERE `ID` = 200071 AND `LogDescription` = '杀死萨缪尔修士。';
UPDATE `quest_template` SET `LogDescription` = '击杀布罗莫斯·格朗纳。' WHERE `ID` = 200072 AND `LogDescription` = '杀死布罗莫斯·格鲁姆纳。';
UPDATE `quest_template` SET `LogDescription` = '击杀阿莉西娅。' WHERE `ID` = 200073 AND `LogDescription` = '杀死阿莉西娅。';
UPDATE `quest_template` SET `LogDescription` = '击杀肯迦。' WHERE `ID` = 200074 AND `LogDescription` = '杀死肯贾伊。';
UPDATE `quest_template` SET `LogDescription` = '击杀丹纳尔·斯特恩。' WHERE `ID` = 200075 AND `LogDescription` = '杀死丹纳尔·斯特恩。';
UPDATE `quest_template` SET `LogDescription` = '击杀奥纳科纳·战心。' WHERE `ID` = 200076 AND `LogDescription` = '杀死奥纳科纳·战心。';
UPDATE `quest_template` SET `LogDescription` = '拜访北郡谷的瀑布。' WHERE `ID` = 200077 AND `LogDescription` = '参观北郡山谷的瀑布。';
UPDATE `quest_template` SET `LogDescription` = '拜访影歌谷乌瑟的雕像。' WHERE `ID` = 200079 AND `LogDescription` = '参观暗影谷的乌瑟尔雕像。';
UPDATE `quest_template` SET `LogDescription` = '拜访试炼谷南部山中的隐秘雕像。' WHERE `ID` = 200080 AND `LogDescription` = '参观试炼谷南部山脉中隐藏的雕像。';
UPDATE `quest_template` SET `LogDescription` = '拜访丧钟镇西部山中的隐秘雕像。' WHERE `ID` = 200081 AND `LogDescription` = '参观丧钟镇西部山脉中隐藏的雕像。';
UPDATE `quest_template` SET `LogDescription` = '拜访红云台地南部的隐秘雕像。' WHERE `ID` = 200082 AND `LogDescription` = '参观红云台地南部隐藏的雕像。';
UPDATE `quest_template` SET `LogDescription` = '拜访冷脊隘口乌瑟的雕像。' WHERE `ID` = 200083 AND `LogDescription` = '参观寒脊山口的乌瑟尔雕像。';
UPDATE `quest_template` SET `LogDescription` = '协助诺曼·诺马蒂夫捣鼓他的机械玩意。' WHERE `ID` = 200086 AND `LogDescription` = '协助诺曼·戈德希尔搞他的工匠把戏。';
UPDATE `quest_template` SET `LogDescription` = '击杀狗头人劳工，直到其中一个掉落能量核心。' WHERE `ID` = 200087 AND `LogDescription` = '杀死狗头人工人，直到其中一个掉落能量核心。';
UPDATE `quest_template` SET `LogDescription` = '向你的训练师汇报成功。' WHERE `ID` = 200088 AND `LogDescription` = '告诉你的训练师你成功了。';
UPDATE `quest_template` SET `LogDescription` = '协助伊姆科格·普尔邦捣鼓他的机械玩意。' WHERE `ID` = 200089 AND `LogDescription` = '协助宾克尔·寒矢进行他的修补恶作剧。';
UPDATE `quest_template` SET `LogDescription` = '击杀壮硕颚石穴居怪，直到其中一个掉落能量核心。' WHERE `ID` = 200090 AND `LogDescription` = '杀死壮硕的石颚穴居人，直到其中一个掉落能量核心。';
UPDATE `quest_template` SET `LogDescription` = '向你的训练师汇报成功。' WHERE `ID` = 200091 AND `LogDescription` = '告诉你的训练师你成功了。';
UPDATE `quest_template` SET `LogDescription` = '协助金布尔斯·急火捣鼓他的机械玩意。' WHERE `ID` = 200092 AND `LogDescription` = '协助金布尔斯·迅尖搞他的工匠把戏。';
UPDATE `quest_template` SET `LogDescription` = '击杀格雷尔，直到其中一个掉落能量核心。' WHERE `ID` = 200093 AND `LogDescription` = '杀死格雷尔，直到其中一个掉落能量核心。';
UPDATE `quest_template` SET `LogDescription` = '向你的训练师汇报成功。' WHERE `ID` = 200094 AND `LogDescription` = '告诉你的训练师你成功了。';
UPDATE `quest_template` SET `LogDescription` = '协助机械小子帕罗德捣鼓他的机械玩意。' WHERE `ID` = 200095 AND `LogDescription` = '协助技工小子帕罗德搞他的工匠把戏。';
UPDATE `quest_template` SET `LogDescription` = '击杀小鬼，直到其中一个掉落能量核心。' WHERE `ID` = 200096 AND `LogDescription` = '杀死邪恶小鬼，直到其中一个掉落能量核心。';
UPDATE `quest_template` SET `LogDescription` = '向你的训练师汇报成功。' WHERE `ID` = 200097 AND `LogDescription` = '告诉你的训练师你成功了。';
UPDATE `quest_template` SET `LogDescription` = '协助莱利·杰特捣鼓她的机械玩意。' WHERE `ID` = 200098 AND `LogDescription` = '协助莱利·杰特搞她的工匠把戏。';
UPDATE `quest_template` SET `LogDescription` = '击杀响骨骷髅，直到其中一个掉落能量核心。' WHERE `ID` = 200099 AND `LogDescription` = '杀死响笼骷髅，直到其中一个掉落能量核心。';
UPDATE `quest_template` SET `LogDescription` = '向你的训练师汇报成功。' WHERE `ID` = 200100 AND `LogDescription` = '告诉你的训练师你成功了。';
UPDATE `quest_template` SET `LogDescription` = '协助日行者雷角捣鼓他的日光把戏。' WHERE `ID` = 200101 AND `LogDescription` = '协助逐日者·雷角搞他的太阳把戏。';
UPDATE `quest_template` SET `LogDescription` = '击杀硬鬃野猪人，直到其中一个掉落能量核心。' WHERE `ID` = 200102 AND `LogDescription` = '杀死刺背野猪人，直到其中一个掉落能量核心。';
UPDATE `quest_template` SET `LogDescription` = '向你的训练师汇报成功。' WHERE `ID` = 200103 AND `LogDescription` = '告诉你的训练师你成功了。';
UPDATE `quest_template` SET `LogDescription` = '击杀杰拉德并返回训练师处。' WHERE `ID` = 200104 AND `LogDescription` = '杀死杰拉德，然后回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '击杀卡莉并返回训练师处。' WHERE `ID` = 200105 AND `LogDescription` = '杀死卡莉，然后回到你的训练师身边。';
UPDATE `quest_template` SET `LogDescription` = '击杀阿兰诺并将她的头颅带回训练师处。' WHERE `ID` = 200106 AND `LogDescription` = '杀死阿拉诺，并把她的头带回来给你的训练师。';
UPDATE `quest_template` SET `LogDescription` = '击杀戈克并返回训练师处。' WHERE `ID` = 200107 AND `LogDescription` = '杀死戈克，然后回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '击杀杰迪亚并将他的头颅带回训练师处。' WHERE `ID` = 200108 AND `LogDescription` = '杀死杰迪亚，并把她的头带回来给你的训练师。';
UPDATE `quest_template` SET `LogDescription` = '解开刻在符石上的谜题。' WHERE `ID` = 200109 AND `LogDescription` = '解开刻在符文石上的谜语。';
UPDATE `quest_template` SET `LogDescription` = '解开刻在符石上的谜题。' WHERE `ID` = 200110 AND `LogDescription` = '解开刻在符文石上的谜语。';
UPDATE `quest_template` SET `LogDescription` = '解开刻在符石上的谜题。' WHERE `ID` = 200111 AND `LogDescription` = '解开刻在符文石上的谜语。';
UPDATE `quest_template` SET `LogDescription` = '解开刻在符石上的谜题。' WHERE `ID` = 200112 AND `LogDescription` = '解开刻在符文石上的谜语。';
UPDATE `quest_template` SET `LogDescription` = '解开刻在符石上的谜题。' WHERE `ID` = 200113 AND `LogDescription` = '解开刻在符文石上的谜语。';
UPDATE `quest_template` SET `LogDescription` = '在狗头人矿洞找到“小瓦祖”。' WHERE `ID` = 200114 AND `LogDescription` = '在狗头人矿洞中找到“小哇祖”。';
UPDATE `quest_template` SET `LogDescription` = '击杀迪菲亚，直到为小瓦祖找到一件合适的武器。' WHERE `ID` = 200115 AND `LogDescription` = '杀死迪菲亚，直到你找到一把适合小哇祖的武器。';
UPDATE `quest_template` SET `LogDescription` = '带着成功的消息返回训练师处。' WHERE `ID` = 200116 AND `LogDescription` = '带着成功的消息回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '在铁砧镇找到埃弗里·齿轮火花。' WHERE `ID` = 200117 AND `LogDescription` = '在安威玛尔找到埃弗里·齿轮火花。';
UPDATE `quest_template` SET `LogDescription` = '击杀颚石穴居怪，直到为埃弗里·齿轮火花找到合适的武器。' WHERE `ID` = 200118 AND `LogDescription` = '杀死石颚穴居人，直到你找到一把适合埃弗里·齿轮火花的武器。';
UPDATE `quest_template` SET `LogDescription` = '带着成功的消息返回训练师处。' WHERE `ID` = 200119 AND `LogDescription` = '带着成功的消息回到你的训练师身边。';
UPDATE `quest_template` SET `LogDescription` = '击败斯科奇并取得他的心脏。' WHERE `ID` = 200120 AND `LogDescription` = '击败斯考奇并获取他的心脏。';
UPDATE `quest_template` SET `LogDescription` = '在影歌谷找到吉尔沙兰·风行者。' WHERE `ID` = 200131 AND `LogDescription` = '在暗影谷找到吉尔沙兰·风行者。';
UPDATE `quest_template` SET `LogDescription` = '击杀格雷尔，直到为吉尔沙兰·风行者找到合适的武器。' WHERE `ID` = 200132 AND `LogDescription` = '杀死格雷尔，直到你找到一把适合吉尔沙兰·风行者的武器。';
UPDATE `quest_template` SET `LogDescription` = '带着成功的消息返回训练师处。' WHERE `ID` = 200133 AND `LogDescription` = '带着成功的消息回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '在试炼谷找到工头扎兹里尔。' WHERE `ID` = 200134 AND `LogDescription` = '在试炼谷找到工头塔兹里尔。';
UPDATE `quest_template` SET `LogDescription` = '击杀小鬼，直到为工头扎兹里尔找到武器。' WHERE `ID` = 200135 AND `LogDescription` = '杀死邪恶小鬼，直到你找到一把适合工头塔兹里尔的武器。';
UPDATE `quest_template` SET `LogDescription` = '带着成功的消息返回训练师处。' WHERE `ID` = 200136 AND `LogDescription` = '带着成功的消息回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '在纳拉其营地找到先知鸦羽。' WHERE `ID` = 200137 AND `LogDescription` = '在纳拉其营地找到先知·渡鸦羽。';
UPDATE `quest_template` SET `LogDescription` = '击杀硬鬃野猪人，直到获得他们的一件武器。' WHERE `ID` = 200138 AND `LogDescription` = '杀死刺背野猪人，直到你获得他们的一把武器。';
UPDATE `quest_template` SET `LogDescription` = '带着成功的消息返回训练师处。' WHERE `ID` = 200139 AND `LogDescription` = '带着成功的消息回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '在丧钟镇找到卡德摩斯·余烬。' WHERE `ID` = 200140 AND `LogDescription` = '在丧钟镇找到卡德摩斯·余烬烈焰。';
UPDATE `quest_template` SET `LogDescription` = '击杀猩红皈依者，直到为卡德摩斯·余烬找到合适的武器。' WHERE `ID` = 200141 AND `LogDescription` = '杀死血色皈依者，直到你找到一把适合卡德摩斯·余烬烈焰的武器。';
UPDATE `quest_template` SET `LogDescription` = '带着成功的消息返回训练师处。' WHERE `ID` = 200142 AND `LogDescription` = '带着成功的消息回到你的训练师那里。';
UPDATE `quest_template` SET `LogDescription` = '击败斯科奇并取得他的心脏。' WHERE `ID` = 200143 AND `LogDescription` = '击败灼烧并获取他的心脏。';
UPDATE `quest_template` SET `LogDescription` = '击败斯科奇并取得他的心脏。' WHERE `ID` = 200144 AND `LogDescription` = '击败斯考奇并获取他的心脏。';
UPDATE `quest_template` SET `LogDescription` = '击败斯科奇并取得他的心脏。' WHERE `ID` = 200145 AND `LogDescription` = '击败斯考奇并获取他的心脏。';
UPDATE `quest_template` SET `LogDescription` = '击败斯科奇并取得他的心脏。' WHERE `ID` = 200146 AND `LogDescription` = '击败斯考奇并获取他的心脏。';
UPDATE `quest_template` SET `LogDescription` = '击杀8只霜鬃巨魔幼崽。' WHERE `ID` = 200160 AND `LogDescription` = '杀死8只霜鬃巨魔幼崽。';
UPDATE `quest_template` SET `LogDescription` = '击杀8只网木蜘蛛。' WHERE `ID` = 200161 AND `LogDescription` = '杀死8只蛛网蜘蛛。';
UPDATE `quest_template` SET `LogDescription` = '击杀4只邪尾魔。' WHERE `ID` = 200162 AND `LogDescription` = '杀死4只邪能追猎者。';
UPDATE `quest_template` SET `LogDescription` = '击杀8名硬鬃野猪人。' WHERE `ID` = 200163 AND `LogDescription` = '杀死8只刺背野猪人。';
UPDATE `quest_template` SET `LogDescription` = '在北郡修道院找到索里多姆的魔杖。' WHERE `ID` = 200165 AND `LogDescription` = '在北郡修道院找到索里多米的魔杖。';
UPDATE `quest_template` SET `LogDescription` = '在铁砧镇找到哈罗多姆的魔杖。' WHERE `ID` = 200166 AND `LogDescription` = '在安威玛尔找到哈罗多姆的魔杖。';
UPDATE `quest_template` SET `LogDescription` = '在奥达希尔找到卡拉埃多姆的魔杖。' WHERE `ID` = 200167 AND `LogDescription` = '在奥达希尔找到卡莱多姆的魔杖。';
UPDATE `quest_template` SET `LogDescription` = '在丧钟镇找到夸多姆的魔杖。' WHERE `ID` = 200168 AND `LogDescription` = '在丧钟镇找到夸多弥的魔杖。';
UPDATE `quest_template` SET `LogDescription` = '在奥特兰克山脉击杀霜爪。' WHERE `ID` = 200169 AND `LogDescription` = '在奥特兰克山脉消灭霜爪。';
UPDATE `quest_template` SET `LogDescription` = '我看到一个巨魔在布瑞纳尔和卡拉诺斯之间的山上游荡，看起来像是在躲避其他巨魔。就在那个雪人的洞穴附近，我们都叫他老冰须。为什么?他在那里有一段时间了他的胡子里有冰块。$B$B不管怎么说，你的巨魔流放者，现在可能已经死了，老冰须在我的时间里干掉了不少好矮人。我不会亲自去找他，但如果你真的要去找那个巨魔，就留意一下，离他远一点明白了吗?我可不想因为你的死而良心不安。' WHERE `ID` = 254003 AND `LogDescription` = '找到被流放的霜鬃巨魔。';
UPDATE `quest_template` SET `LogDescription` = '你想谈谈老米尔辛斯见过的事?一个金属造物向我的人民发动战争，也许也向你们的人民发动战争?是的，是的，老米尔辛斯见过很多事情，但也许你的金属造物也一样。你希望它停止对你的人民造成威胁，尽管它攻击我的人民?$B$B也许你们比老米尔辛斯的人更有远见。你们摒弃前嫌，老米尔辛斯也会的。无论如何，老米尔辛斯的人已经不再是老米尔辛斯的人了，被驱逐了，是的，就像你说的流放?为什么会这样?为什么你的金属造物不听话?和老米尔辛斯不听话的原因一样，或许恰恰相反。$B$B如果你想知道答案，就得做老米尔辛斯做不到的事。老米尔辛斯躲在这里，是因为雪人不让我们的人靠近。雪人比我们的人更容易躲，明白吗?老米尔辛斯可以躲藏，躲避，游荡，但是俊康兄弟在赶走老米尔辛斯的时候拿走了她的图腾，明白吗?如果她不是老米尔辛斯的家人，就不是他的家人。俊康哥哥是个懦夫，他躲在很深很深的山洞里。把图腾拿回来，我们就能谈谈金属人，谈谈历史，谈谈很多事情，好吗?' WHERE `ID` = 254004 AND `LogDescription` = '从霜鬃要塞的俊孔那里取回流放者米尔辛斯的图腾。';
UPDATE `quest_template` SET `LogDescription` = '我的意思是……听着，我可以解释……不是听起来那样的，我的意思是它是，但是……哦，这么糟糕。艾弗里，你真是个白痴，你应该直接告诉那个乐于助人的冒险家！我……！我……这一点用都没有，对吧?$B$B我……听着，我们的技术只能做到这么多。像我们这样的人，我们比任意机器人都聪明。但问题是，是什么让我们变成这样的?是什么改变了我们?虽然没有人知道所有的答案，但鬼魂，裹尸布之类的东西，仍然保留着他们的思想，所以那不是躯体。那么，如果区别在于灵魂本身呢?那么问题来了你怎么把它塞进机器人里?$B$B有些人设法收集到了那些灵魂留下的东西，他们称之为外质。于是我想，反正人们已经收集到了外质，如果我把它放在机器人的处理器核心中，利用外质与我们一直在创造的基本智能系统相结合，创造出更多的东西，那会怎么样呢?像我们一样的东西$B$B所以我……和妮莉莎……$B$B听着，我们可以稍后再谈，重要的是找到妮莉莎。如果这个巨魔流放者有什么计划……那我们就别无选择了，不是吗?我身上没有外质体，但南边的穴居人偷了一罐。他们肯定不知道怎么处理这些东西，所以我们只能希望他们没有弄坏它。' WHERE `ID` = 254006 AND `LogDescription` = '在石裂谷取得一罐灵质。';
UPDATE `quest_template` SET `LogDescription` = '老米尔辛斯已经完工，发现的金属是灵魂。金属就在你们称之为铁带的地方附近。老米尔辛斯只知道在哪里，不知道为什么，但哪里是你需要的，是吗?看来老米尔辛斯的任务完成了。$B$B老米尔辛斯现在也许会四处流浪。对她来说，这个世界并不是她的家。太多古老的恩怨，太多的轮回，但洛阿已经向老米尔辛斯展示了很多东西，所以她会在这个不是家的世界里流浪。$B$B老米尔辛斯已经很久没有把一个人称作朋友了。也许她太急于把这个词用在一个很少交谈的人身上了。不过，老米尔辛斯还是希望能在流浪中再次见到你，朋友。' WHERE `ID` = 254007 AND `LogDescription` = '在铁带挖掘场附近击败奈尔莉莎并收集她的部件。';
UPDATE `quest_template` SET `LogDescription` = '嗯你把宁神花和……不，不对。$B$B新来的，对吧?也许你能帮上忙，就当是你的考验吧。战斗从来不是我的强项，几年前我接受过这些考验，一只蝎子差点要了我的命，我用当地的仙人掌和一种稀有的花做了药膏才活了下来。$B$B并没有什么用。你觉得我会为失败而归的我欢呼吗?我是个失败的懦夫，是个打不完仗的胆小鬼。$B$B但无论如何，我还是回到了这里，不是因为我打算重蹈覆辙，而是因为我找到了自己的人生道路，我在努力寻找一种治愈困扰我们已久的疾病的方法。所以，如果你在试验中比我做得更好，我想再找一朵我找到的花。这次不是治疗药膏，而是别的东西在我的磨难中，我在北西面找到了它，它长在一棵树下。' WHERE `ID` = 254008 AND `LogDescription` = '找到那朵奇异的花朵。';
UPDATE `quest_template` SET `LogDescription` = '我很感谢你事实上，这朵花是我唯一的线索。我收集了很多仙人掌。周围的仙人掌够多了，我不需要在大路上冒险，但我观察到的属性一定在比大多数人发现的都要多，但我的资源有限，我们甚至不知道这朵花的原产地。$B$B我需要了解的是恶魔之血的特性。我已经采集了很多自己的血液作为样本，但我需要从源头上采集血液。山谷北端的山洞里有恶魔，对吧?给我找一个恶魔的血，要你能找到的最强的血。$B$B它无法与兽人很久以前喝的东西相比，但也许这只是一个开始。' WHERE `ID` = 254009 AND `LogDescription` = '从一个强大的恶魔身上收集恶魔之血。';
UPDATE `quest_template` SET `LogDescription` = '这还不够……这是一个开始，是的。但这项任务还需要更多。首先，我需要了解这种花的特性。我还没在部落里找到知道这种花的人，它们似乎不常生长。但有另一群人可能知道这种自然之物。$B$B半人马已经在杜隆塔尔生活了很多年，我们不能随便问他们知道些什么。不过，他们还是有可能对这种花有所记录。看看你能从他们的营地了解到什么。你们完成后我就去奥格瑞玛。$B$B注意安全。你已经是一个比我更强壮，更勇敢的战士，但强壮和勇敢往往伴随着愚蠢，尽管许多兽人不愿承认这一点。' WHERE `ID` = 254010 AND `LogDescription` = '在半人马营地搜寻这朵花特性的线索。';
UPDATE `quest_template` SET `LogDescription` = '姐妹们计划叛乱，是的，是的，是的，耳朵听着，听着卑鄙的叛徒之言！想要权力，想要自由，想要成为女王，是的，是的，是的！为了这个头衔被公平地消灭，姐妹们只是嫉妒，是的，是的，是的，她们是嫉妒的叛徒！$B$B让姐妹们看看谁才是真正的女王，是的，是的，是的，不是全部，很多，足够了！停止叛乱，告诉你阿维安娜玫瑰的故事！' WHERE `ID` = 254012 AND `LogDescription` = '为女王埃瑞希娜杀死鹰身女妖。';
UPDATE `quest_template` SET `LogDescription` = '好吧，我不知道起源的真实性如何，但故事总得有个出处，如果它有强大的去除诅咒的特性，那就说得通了。但如果用炼金术来代替，我也许能把它延伸，做出几种治疗方法，虽然数量不多。这朵花只有一粒种子，但如果我能想办法让它长出更多的种子……$B$B啊，我太自以为是了。我们需要确定这个方法是否有效。你已经跟我走了这么远，如果你能拿到鹰身人提到的水晶，完成后带着它来荒原见我，我相信我可以用恶魔之血作为一种方法，让它附着在我们自己的恶魔之血上，让它失效。' WHERE `ID` = 254014 AND `LogDescription` = '在贫瘠之地找到欧鲁盖水晶。';
UPDATE `quest_template` SET `LogDescription` = '辛特·维夫要你从北边岛上的豺狼人"偷猎者"那里取回鳄鱼蛋。' WHERE `ID` = 254051 AND `LogDescription` = '辛特·怀夫想让你从北边岛上的穴居人“偷猎者”手中取回鳄鱼蛋。';
UPDATE `quest_template` SET `LogDescription` = '在阿拉斯托尔神父的墓地擦亮6块墓碑，并在巴尔尼农场擦拭无敌的坟墓。' WHERE `ID` = 254053 AND `LogDescription` = '在阿拉斯托神父的墓地为6块墓碑打磨抛光，并打理巴尼尔农场的“无敌”之墓。';
UPDATE `quest_template` SET `LogDescription` = '让巴尔尼尔家族的灵魂——约鲁姆·巴尔尼尔、瓦拉·巴尔尼尔和贾里姆·巴尔尼尔安息。' WHERE `ID` = 254054 AND `LogDescription` = '让巴尼尔家族的约鲁姆·巴尼尔、瓦拉·巴尼尔和贾里姆·巴尼尔的灵魂安息。';
UPDATE `quest_template` SET `LogDescription` = '找到一个零食，喂给埃德温的猎犬。' WHERE `ID` = 254055 AND `LogDescription` = '找到一份零食，交给埃德温的猎犬。';
UPDATE `quest_template` SET `LogDescription` = '在毒蛛谷杀死桑德斯中尉，把他的头带给药剂师拉尔德伦。' WHERE `ID` = 254056 AND `LogDescription` = '在毒网谷杀死桑德斯中尉，并把他的头带给药剂师拉尔登。';
UPDATE `quest_template` SET `LogDescription` = '使用拉尔德伦的变形药水潜入血色修道院的院子，感染他们的物资。' WHERE `ID` = 254057 AND `LogDescription` = '使用拉尔登的变形药剂潜入血色修道院的庭院，并感染他们的补给品。';
UPDATE `quest_template` SET `LogDescription` = '击败第一个挑战者："低牙"' WHERE `ID` = 254059 AND `LogDescription` = '击败第一个挑战者：“低牙”';
UPDATE `quest_template` SET `LogDescription` = '击败第二个挑战者："死啸"' WHERE `ID` = 254060 AND `LogDescription` = '击败第二个挑战者：“死亡尖啸”';
UPDATE `quest_template` SET `LogDescription` = '击败第三个挑战者："粉碎者"' WHERE `ID` = 254061 AND `LogDescription` = '击败第三个挑战者：“粉碎者”';
UPDATE `quest_template` SET `LogDescription` = '击败第四个挑战者："影血"' WHERE `ID` = 254062 AND `LogDescription` = '击败第四个挑战者：“影血”';
UPDATE `quest_template` SET `LogDescription` = '在3个僵尸、3个骷髅、3个女妖和受折磨的马莱克身上测试罗德的药剂。' WHERE `ID` = 254064 AND `LogDescription` = '在3个僵尸、3个骷髅、3个女妖和受折磨的马莱克身上测试罗德·毒击的药剂。';
UPDATE `quest_template` SET `LogDescription` = '在三岔塔和湖畔镇搜索大法师米内薇娅法杖的线索。' WHERE `ID` = 254067 AND `LogDescription` = '在三角塔和湖畔镇寻找大法师米内维亚法杖的线索。';
UPDATE `quest_template` SET `LogDescription` = '调查伊尔加拉之塔，寻找大法师米内薇娅失踪的线索。' WHERE `ID` = 254068 AND `LogDescription` = '调查伊尔加拉之塔，寻找大法师米内维亚失踪的线索。';
UPDATE `quest_template` SET `LogDescription` = '找回秘密圣典丢失的书页。' WHERE `ID` = 254070 AND `LogDescription` = '找回《秘密法典》丢失的一页。';
UPDATE `quest_template` SET `LogDescription` = '获取一枚完好的黑龙蛋。' WHERE `ID` = 254071 AND `LogDescription` = '获取一枚原始黑龙蛋';
UPDATE `quest_template` SET `LogDescription` = '调查玛塞斯特拉废墟的雷鳞活动' WHERE `ID` = 254079 AND `LogDescription` = '调查玛塞斯特拉废墟中暴鳞纳迦的活动';
UPDATE `quest_template` SET `LogDescription` = '在玛塞斯特拉废墟击败雷鳞护卫' WHERE `ID` = 254080 AND `LogDescription` = '在玛塞斯特拉废墟击败暴鳞护卫';
UPDATE `quest_template` SET `LogDescription` = '护士辛加要你收集4瓶毒蝎毒液、4瓶迅猛龙血液和4个野猪獠牙。' WHERE `ID` = 254084 AND `LogDescription` = '护士辛加想让你收集4瓶蝎毒、4瓶迅猛龙血和4个野猪獠牙。';
UPDATE `quest_template` SET `LogDescription` = '守夜人的奥斯温·德雷克需要帮助审讯被捕获的狼人。' WHERE `ID` = 254086 AND `LogDescription` = '守夜人奥斯温·德雷克需要帮助审讯被俘的狼人';
UPDATE `quest_template` SET `LogDescription` = '在暗鸦旅馆找到朱莉·阿德尔。' WHERE `ID` = 254087 AND `LogDescription` = '在血色乌鸦旅店找到朱莉·阿德尔';
UPDATE `quest_template` SET `LogDescription` = '在阿德尔的农场找到阿维斯·阿德尔旧生活的痕迹。' WHERE `ID` = 254088 AND `LogDescription` = '在阿德尔的农庄寻找阿尔维斯·阿德尔旧日生活的痕迹';
UPDATE `quest_template` SET `LogDescription` = '把半成品的书和一瓶甜蜜带给被捕获的狼人。' WHERE `ID` = 254089 AND `LogDescription` = '把未完成的书和一瓶甜花蜜带给被俘的狼人';
UPDATE `quest_template` SET `LogDescription` = '与被捕获的狼人阿维斯·阿德尔交谈。' WHERE `ID` = 254091 AND `LogDescription` = '与被俘的狼人阿尔维斯·阿德尔交谈';
UPDATE `quest_template` SET `LogDescription` = '击败敦霍尔德城堡的瓦莱希尔勋爵并收集信件' WHERE `ID` = 255021 AND `LogDescription` = '在敦霍尔德城堡击败瓦莱希尔领主并搜集往来信件。';
UPDATE `quest_template` SET `LogDescription` = '调查蒸汽港以南奇怪的纳迦目击事件。' WHERE `ID` = 255028 AND `LogDescription` = '调查热砂港以南出现的奇怪纳迦目击事件。';
UPDATE `quest_template` SET `LogDescription` = '在时光之穴附近收集1个时光之沙，带给扎拉什吉。' WHERE `ID` = 255029 AND `LogDescription` = '在时光之穴附近收集1份时光之沙，并把它带给扎拉什吉。';
UPDATE `quest_template` SET `LogDescription` = '从附近的海巨人那里回收时髦的无线电。' WHERE `ID` = 255036 AND `LogDescription` = '从附近的海巨人那里找回斯纳兹的无线电。';
UPDATE `quest_template` SET `LogDescription` = '在蒸汽港交付时髦的货物。' WHERE `ID` = 255037 AND `LogDescription` = '在热砂港交付斯纳兹的货物';
UPDATE `quest_template` SET `LogDescription` = '在藏宝海湾与血帆线人当面对质。' WHERE `ID` = 255040 AND `LogDescription` = '在藏宝海湾与血帆线人对峙。';
UPDATE `quest_template` SET `LogDescription` = '站在藏宝海湾一边，向巴罗夫·雷维加兹报告线人。' WHERE `ID` = 255041 AND `LogDescription` = '站在藏宝海湾一方，向雷维尔加兹男爵报告线人的情况。';
UPDATE `quest_template` SET `LogDescription` = '站在血帆海盗一边，接受线人的贿赂。' WHERE `ID` = 255042 AND `LogDescription` = '站在血帆海盗一方，接受线人的贿赂。';
UPDATE `quest_template` SET `LogDescription` = '从蒸汽港的供应商那里取回泽贝尔的雪茄货物，然后回到泽贝尔·斯普利特那里。' WHERE `ID` = 255048 AND `LogDescription` = '从泽贝尔的供应商那里取回他的雪茄货，然后返回热砂港的泽贝尔·什普利特处。';
UPDATE `quest_template` SET `LogDescription` = '在敦霍尔德城堡附近杀死8个辛迪加盗贼、5个辛迪加暗影法师和5个辛迪加看守。' WHERE `ID` = 255049 AND `LogDescription` = '在敦霍尔德城堡附近杀死8名辛迪加盗贼、5名辛迪加暗影法师和5名辛迪加守望者。';
UPDATE `quest_template` SET `LogDescription` = '击败风生云蛟，收集飞艇的电池。' WHERE `ID` = 255055 AND `LogDescription` = '击败风暴降生云端翔龙，收集飞艇的电池。';
UPDATE `quest_template` SET `LogDescription` = '找到一个能量来源，恢复电池。' WHERE `ID` = 255056 AND `LogDescription` = '找到能量源并恢复电池';
UPDATE `quest_template` SET `LogDescription` = '练习你的技能对抗民兵新兵。' WHERE `ID` = 255057 AND `LogDescription` = '与民兵新兵练习你的技能。';
UPDATE `quest_template` SET `LogDescription` = '从乌鸦岭墓地下面收集结婚戒指。' WHERE `ID` = 255067 AND `LogDescription` = '从乌鸦岭墓地的地下收集结婚戒指。';
UPDATE `quest_template` SET `LogDescription` = '在乌尔戈食人魔山丘收集宝石。' WHERE `ID` = 255068 AND `LogDescription` = '在沃古尔食人魔山收集宝石。';
UPDATE `quest_template` SET `LogDescription` = '把交货送给埃莉诺·泽米耶。' WHERE `ID` = 255069 AND `LogDescription` = '把货送到埃莉诺·泽米尔处。';
UPDATE `quest_template` SET `LogDescription` = '为雷顿·阿尔瑟姆收集附魔之尘。' WHERE `ID` = 255070 AND `LogDescription` = '为莱顿·阿尔瑟姆收集魔法之尘。';
UPDATE `quest_template` SET `LogDescription` = '找到在城镇边缘徘徊的陌生人。' WHERE `ID` = 255071 AND `LogDescription` = '在镇边找到逗留的陌生人。';
UPDATE `quest_template` SET `LogDescription` = '在暮色森林杀死黑寡妇幼蛛。' WHERE `ID` = 255073 AND `LogDescription` = '在暮色森林击杀黑寡妇幼蛛。';
UPDATE `quest_template` SET `LogDescription` = '从年幼的黑破坏者、黑破坏者猎犬和黑破坏者那里收集肉。' WHERE `ID` = 255074 AND `LogDescription` = '从年幼的黑掠夺者、黑掠夺者獒犬和黑掠夺者那里收集肉';
UPDATE `quest_template` SET `LogDescription` = '从黑木图腾师和黑木萨满处为洛希尔收集风之图腾。' WHERE `ID` = 255075 AND `LogDescription` = '从黑木图腾师和黑木萨满身上为洛希尔收集风之图腾。';
UPDATE `quest_template` SET `LogDescription` = '为塞雷维击败黑木熊怪和黑木战士。' WHERE `ID` = 255076 AND `LogDescription` = '为塞瑞薇击败黑木熊怪和黑木战士。';
UPDATE `quest_template` SET `LogDescription` = '使用阿尔维科尔的纯净碎片净化被击杀的暮光之锤教徒。' WHERE `ID` = 255077 AND `LogDescription` = '使用阿尔维科的纯净碎片净化被杀的暮光之锤教徒。';
UPDATE `quest_template` SET `LogDescription` = '也许笛子不是正确的乐器。收集5张赫克尔犬豺狼皮、1张贫瘠之地长颈鹿皮和3块银子。然后把它交给乌娜制作一个鼓。' WHERE `ID` = 255079 AND `LogDescription` = '也许笛子是错误的乐器。收集 5 张刺鬃鬣狗皮、1 张贫瘠之地长颈鹿皮和 3 银币。然后把它们交给乌娜制作一面鼓。';
UPDATE `quest_template` SET `LogDescription` = '牛头人小屋里有一段时间一直在举行很多舞蹈的聚会。问问鼓手布伦博夫，如果他有多余的鼓棒可以借。拿到鼓棒，和鼓一起交给塔兹里。' WHERE `ID` = 255080 AND `LogDescription` = '牛头人旅店里已经开了一段时间的派对，很多人都在跳舞。问问鼓手布伦博夫是否有备用的鼓槌。获取鼓槌并连同鼓一起交给塔兹里。';
UPDATE `quest_template` SET `LogDescription` = '听说燃烧之刃邪教的力量，马丁要求你从燃烧之刃侍僧和燃烧之刃打手那里取回一些他们的恶魔经文，这样他就可以研究它们，也许能学到一些关于他们力量的东西。' WHERE `ID` = 255081 AND `LogDescription` = '听闻灼刃教派的力量后，马丁要求你从灼刃侍僧和灼刃打手那里取回一些他们的恶魔经文，以便他研究并或许能学到一些他们力量的东西。';
UPDATE `quest_template` SET `LogDescription` = '沃尔蒂克斯·斯普洛特 pop 要你杀死北部泥沼地的风险公司部队。' WHERE `ID` = 255082 AND `LogDescription` = '沃兹克斯·斯普洛克波普想让你杀死北边淤泥场的热砂财团势力。';
UPDATE `quest_template` SET `LogDescription` = '沃尔蒂克斯·斯普洛特 pop 要你杀死北部巨石矿脉的风险公司部队。' WHERE `ID` = 255083 AND `LogDescription` = '沃兹克斯·斯普洛克波普想让你杀死北边巨石矿洞的热砂财团势力。';
UPDATE `quest_template` SET `LogDescription` = '把塞莱莎的书带给角鹰兽大师凯莱斯·月羽。' WHERE `ID` = 255097 AND `LogDescription` = '把赛拉艾莎的书带给角鹰兽管理员凯莱斯·月羽。';
UPDATE `quest_template` SET `LogDescription` = '从角鹰兽管理员凯莱斯·月羽处购买角鹰兽飞行服务，然后将塞莱莎的书带给达纳苏斯工匠区的博学者金瑞拉。' WHERE `ID` = 255098 AND `LogDescription` = '向角鹰兽管理员凯莱斯·月羽购买一次角鹰兽骑乘，然后把赛拉艾莎的书交给达纳苏斯工匠区的博学者金瑞拉。';
UPDATE `quest_template` SET `LogDescription` = '把金雷拉的书带给角鹰兽大师维斯普斯特斯。' WHERE `ID` = 255099 AND `LogDescription` = '把金瑞拉的书带给角鹰兽管理员维斯普里斯图斯。';
UPDATE `quest_template` SET `LogDescription` = '从角鹰兽大师维斯普斯特斯那里买一张去奥伯丁的角鹰兽票，然后把金雷拉的书带给奥伯丁的历史学家塞莱莎。' WHERE `ID` = 255100 AND `LogDescription` = '向角鹰兽管理员维斯普里斯图斯购买前往奥伯丁的角鹰兽骑乘，然后把金瑞拉的书带给奥伯丁的博学者赛拉艾莎。';
UPDATE `quest_template` SET `LogDescription` = '在米奈希尔港找到技师巴拉尔，了解他为何还没到达丹奥加兹。' WHERE `ID` = 255102 AND `LogDescription` = '在米奈希尔港找到工匠巴拉尔，弄清他为何还没到丹奥加兹。';
UPDATE `quest_template` SET `LogDescription` = '找到技师巴拉尔丢失的零件。' WHERE `ID` = 255103 AND `LogDescription` = '找到工匠巴拉尔丢失的部件。';
UPDATE `quest_template` SET `LogDescription` = '通知丹奥加兹的侏儒们，巴拉尔很快就会和他们见面。' WHERE `ID` = 255104 AND `LogDescription` = '告知丹奥加兹的侏儒们巴拉尔很快会与他们见面。';
UPDATE `quest_template` SET `LogDescription` = '在塞尔根石找到丢失的机器人。' WHERE `ID` = 255105 AND `LogDescription` = '在瑟尔根岩找到走失的机器人。';
UPDATE `quest_template` SET `LogDescription` = '在机器人自毁前把它带到丹奥加兹工程师那里。' WHERE `ID` = 255106 AND `LogDescription` = '在机器人自毁之前把它带到丹奥加兹的工程师那里。';
UPDATE `quest_template` SET `LogDescription` = '在敦霍尔德城堡内找到埃德蒙·克雷斯特福尔。' WHERE `ID` = 255107 AND `LogDescription` = '在敦霍尔德城堡中找到埃德蒙·克雷斯特福尔。';
UPDATE `quest_template` SET `LogDescription` = '代表伊德莉亚·所罗门女士前往红法师塔会见法力追踪者赫斯托尔。' WHERE `ID` = 255111 AND `LogDescription` = '代表伊迪莉亚·所罗门女士前往赤色法师塔会见魔网追踪者赫斯特洛。';
UPDATE `quest_template` SET `LogDescription` = '带着赫斯托尔的回复回到伊德莉亚·所罗门女士处。' WHERE `ID` = 255112 AND `LogDescription` = '带着赫斯特洛的答复返回伊迪莉亚·所罗门女士处。';
UPDATE `quest_template` SET `LogDescription` = '为卢卡·廷德尔在赤脊山的豺狼人营地收集豺狼人食物补给。' WHERE `ID` = 255113 AND `LogDescription` = '为卢卡·廷德尔从赤脊山各处的豺狼人营地收集豺狼人食物补给。';
UPDATE `quest_template` SET `LogDescription` = '为诺里斯神父找回泰伦奈尔圣杯。' WHERE `ID` = 255114 AND `LogDescription` = '为诺里斯神父找回泰瑞内尔圣杯。';
UPDATE `quest_template` SET `LogDescription` = '击杀奥尔瑟磨坊周围的大狼蛛，帮助湖畔镇的人们收复该区域。' WHERE `ID` = 255116 AND `LogDescription` = '击杀奥瑟尔磨坊周围的大塔兰图拉蜘蛛，帮助湖畔镇人民夺回该区域。';
UPDATE `quest_template` SET `LogDescription` = '从奥尔瑟的磨坊为工头奥斯洛收集木板。' WHERE `ID` = 255117 AND `LogDescription` = '为工头奥斯洛从奥瑟尔磨坊收集木板。';
UPDATE `quest_template` SET `LogDescription` = '从瀑布底部为莫妮卡·森古茨取水。' WHERE `ID` = 255118 AND `LogDescription` = '为莫妮卡·森古茨从瀑布脚下取水。';
UPDATE `quest_template` SET `LogDescription` = '从河口为莫妮卡·森古茨取海水。' WHERE `ID` = 255119 AND `LogDescription` = '为莫妮卡·森古茨从河口取海水。';
UPDATE `quest_template` SET `LogDescription` = '从西部瘟疫地边界的多罗米尔湖瀑布取一桶瘟疫水。' WHERE `ID` = 255120 AND `LogDescription` = '从西瘟疫之地边界的达隆米尔湖瀑布取一桶瘟疫之水。';
UPDATE `quest_template` SET `LogDescription` = '把德拉克的饭送给塔伦米尔旅馆里的艾弗莫恩姐妹。' WHERE `ID` = 255121 AND `LogDescription` = '把德里克的菜送到塔伦米尔旅店里的埃弗莫恩姐妹手中。';
UPDATE `quest_template` SET `LogDescription` = '从河上的废墟为拉克提尔收集巨魔遗物。' WHERE `ID` = 255122 AND `LogDescription` = '为拉克提尔从河上游的废墟中收集巨魔遗物。';
UPDATE `quest_template` SET `LogDescription` = '使用法朗的注射器从被杀的雪兽那里为法朗·木边采集血液。' WHERE `ID` = 255123 AND `LogDescription` = '用法尔朗的注射器从被杀死的雪人身上为法尔朗·伍德马格采血。';
UPDATE `quest_template` SET `LogDescription` = '把贪食者带出希尔斯布莱德，通过杀死10个灰熊、苔藓爬行者饥饿的山狮来喂它。' WHERE `ID` = 255124 AND `LogDescription` = '把暴食者带出希尔斯布莱德，通过杀死10只灰熊、苔藓爬行者和饥饿的山地狮来喂它。';
UPDATE `quest_template` SET `LogDescription` = '把吞食者带出希尔斯布莱德，通过杀死10个老灰熊、巨型苔藓爬行者凶恶的山狮来喂它。' WHERE `ID` = 255125 AND `LogDescription` = '把吞噬者带出希尔斯布莱德，通过杀死10只老灰熊、巨型苔藓爬行者和野性山地狮来喂它。';
UPDATE `quest_template` SET `LogDescription` = '喝下塔伦米尔墓地里的那瓶毒药，向暗影法师证明你的价值。' WHERE `ID` = 255126 AND `LogDescription` = '在塔伦米尔墓地喝下那瓶毒药，向暗影法师们证明你的价值。';
UPDATE `quest_template` SET `LogDescription` = '在斯坦恩布莱德使用伯格蒙特·莱斯特的精华提取器对死人使用。' WHERE `ID` = 255127 AND `LogDescription` = '在斯特兰布拉德对死亡的人类使用伯格蒙特·莱斯特恩的精华提取器。';
UPDATE `quest_template` SET `LogDescription` = '使用女祭司的奥术虹吸，从奥特兰克山脉的食人魔法师那里提取魔法。' WHERE `ID` = 255128 AND `LogDescription` = '用女祭司的奥术虹吸器从奥特兰克山脉的食人魔法师身上抽取魔力。';
UPDATE `quest_template` SET `LogDescription` = '把灾祸洞守卫日志带给塔伦米尔的药剂师莱顿。' WHERE `ID` = 255136 AND `LogDescription` = '把枯萎谷守卫日志带到塔伦米尔交给药剂师莱登。';
UPDATE `quest_template` SET `LogDescription` = '在蓝矿用圣光武器油为10个希尔斯布莱德哨兵或希尔斯布莱德防御者附魔。' WHERE `ID` = 255140 AND `LogDescription` = '在碧蓝矿洞用神圣武器之油为10名希尔斯布莱德哨兵或希尔斯布莱德防御者赐福。';
UPDATE `quest_template` SET `LogDescription` = '从蓝矿的希尔斯布莱德矿工那里夺回15块蓝铜矿石。' WHERE `ID` = 255141 AND `LogDescription` = '在碧蓝矿洞从希尔斯布莱德矿工手中夺回15块碧蓝矿石。';
UPDATE `quest_template` SET `LogDescription` = '用充能水晶在北、南、东、西边缘加强奥术屏障。' WHERE `ID` = 255143 AND `LogDescription` = '用能量灌注水晶加固达拉然巨坑东、南、西、北四面的奥术屏障。';
UPDATE `quest_template` SET `LogDescription` = '在废墟堆中翻找可回收的材料，并把它们交给达拉然陨石坑周围的达拉然工人。' WHERE `ID` = 255144 AND `LogDescription` = '在达拉然巨坑周围的碎石堆中挑拣可回收的材料，交给达拉然工人。';
UPDATE `quest_template` SET `LogDescription` = '摧毁达拉然陨石坑东边缘的奥术异常。' WHERE `ID` = 255145 AND `LogDescription` = '消灭达拉然巨坑东侧的奥术异常体。';
UPDATE `quest_template` SET `LogDescription` = '回到南海镇的顾问贝尔维尤，告诉他你在达拉然陨石坑的工作。' WHERE `ID` = 255146 AND `LogDescription` = '回到南海镇找顾问贝尔维尤，告诉他你在达拉然巨坑的成果。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵击杀暗丝。' WHERE `ID` = 255149 AND `LogDescription` = '杀死希尔斯布莱德丘陵的丝影。';
UPDATE `quest_template` SET `LogDescription` = '在希尔斯布莱德丘陵杀死高爪。' WHERE `ID` = 255150 AND `LogDescription` = '杀死希尔斯布莱德丘陵的高爪。';
UPDATE `quest_template` SET `LogDescription` = '从敦霍尔德城堡的辛迪加那里取回8件被盗的遗物。' WHERE `ID` = 255151 AND `LogDescription` = '从敦霍尔德城堡的辛迪加手中取回8件被盗遗物。';
UPDATE `quest_template` SET `LogDescription` = '把这捆受损的遗物带给南海镇的探险者协会代表。' WHERE `ID` = 255152 AND `LogDescription` = '把那捆受损的遗物送到南海镇的探险者协会代表手中。';
UPDATE `quest_template` SET `LogDescription` = '将那箱非常脆弱的圣物安全送到米奈希尔港的考古学家弗拉贡古特处。' WHERE `ID` = 255153 AND `LogDescription` = '把那箱极脆弱的遗物安全送到米奈希尔港的考古学家弗拉贡古特手中。';
UPDATE `quest_template` SET `LogDescription` = '把考古学家的报酬带回给南海镇的历史学家温德尔。' WHERE `ID` = 255154 AND `LogDescription` = '把考古学家的报酬带回南海镇交给历史学家温德尔。';
UPDATE `quest_template` SET `LogDescription` = '前往奥特兰克山脉击败格隆普斯，拯救冬幕节！' WHERE `ID` = 500000 AND `LogDescription` = '前往奥特兰克山脉，击败格鲁普斯以拯救冬幕节！';
UPDATE `quest_template` SET `LogDescription` = '收集8个仪式图腾，然后将它们带给圆石之环的玛尔·萨洛克·风蹄。' WHERE `ID` = 500004 AND `LogDescription` = '收集8个仪式图腾，并把它们带给石父之环的毛尔·萨罗克·风蹄。';
UPDATE `quest_template` SET `LogDescription` = '在冷凿营地附近砍伐丹莫罗的树木，带回12根霜松原木。' WHERE `ID` = 500005 AND `LogDescription` = '在冷凿营地附近砍伐丹莫罗树木，带回12根霜松原木。';
UPDATE `quest_template` SET `LogDescription` = '你被要求追踪并击杀冰皮，那头在冷凿营地上方冷凿山脊出没的精英霜刃豹。' WHERE `ID` = 500006 AND `LogDescription` = '你被要求追踪并杀死困扰冷凿营地以上冷凿山脊的精英霜刃豹——冰皮。';
UPDATE `quest_template` SET `LogDescription` = '三头年轻的雷背科多兽与兽群走散了。引导它们安全回到平原圣所。' WHERE `ID` = 500007 AND `LogDescription` = '三头年幼的雷蹄科多走散离群了。把它们安全带回平原圣所。';
UPDATE `quest_template` SET `LogDescription` = '击杀当地的鱼人和狂暴的海洋生物，它们已经使水域变得致命。' WHERE `ID` = 500008 AND `LogDescription` = '击杀将这片水域变得致命的本地鱼人和发狂的海中生物。';
UPDATE `quest_template` SET `LogDescription` = '用附魔台从装备上萃取一个附魔。点击Extract将这个附魔永久性的保存在附魔收藏栏里。' WHERE `ID` = 580135 AND `LogDescription` = '从神秘祭坛的卷轴标签页选择一个神秘卷轴，然后点击保存到收藏。';
UPDATE `quest_template` SET `LogDescription` = '在拍卖行搜索并购买带有一件藏品标签的武器。' WHERE `ID` = 580136 AND `LogDescription` = '从拍卖行购买任意外观武器或护甲';
UPDATE `quest_template` SET `LogDescription` = '打开英雄构筑师并加载一套70的BD' WHERE `ID` = 580138 AND `LogDescription` = '打开英雄建筑师并加载一个 70 级构筑。';
UPDATE `quest_template` SET `LogDescription` = '穿戴更强力的装备,达到40物品等级。' WHERE `ID` = 580141 AND `LogDescription` = '装备更强大的装备以达到 40 物品等级。';
UPDATE `quest_template` SET `LogDescription` = '用附魔台从装备上萃取3个史诗附魔。点击Extract将这些附魔永久性的保存在附魔收藏栏里。' WHERE `ID` = 580142 AND `LogDescription` = '- 通过重铸、在世界中发现或在拍卖行获得史诗神秘附魔卷轴。  - 拜访一个祭坛并将 3 个史诗神秘附魔保存到你的附魔收藏。';
UPDATE `quest_template` SET `LogDescription` = '在任何普通副本中击败最终BOSS' WHERE `ID` = 580144 AND `LogDescription` = '击败任意终局普通地下城的最终首领';
UPDATE `quest_template` SET `LogDescription` = '在任何英雄副本中击败最终BOSS' WHERE `ID` = 580145 AND `LogDescription` = '完成任意英雄地下城';
UPDATE `quest_template` SET `LogDescription` = '在任何弹性团本中击败最终BOSS' WHERE `ID` = 580146 AND `LogDescription` = '击败任意普通难度团队副本的最终首领';
UPDATE `quest_template` SET `LogDescription` = '在任何大米副本中击败最终BOSS' WHERE `ID` = 580147 AND `LogDescription` = '击败任意史诗地下城的最终首领。';
UPDATE `quest_template` SET `LogDescription` = '在任何英雄团本中击败最终BOSS' WHERE `ID` = 580149 AND `LogDescription` = '击败任意英雄团队副本的最终首领';
UPDATE `quest_template` SET `LogDescription` = '在任何飞升团本中击败最终BOSS' WHERE `ID` = 580162 AND `LogDescription` = '击败任意飞升团队副本的最终首领';
UPDATE `quest_template` SET `LogDescription` = '完成一次战场!' WHERE `ID` = 580165 AND `LogDescription` = '完成任意战场！';
UPDATE `quest_template` SET `LogDescription` = '下次死亡时选择在最近的城镇复活。' WHERE `ID` = 580168 AND `LogDescription` = '下次死亡时在最近的城镇或城市安全复活！';
UPDATE `quest_template` SET `LogDescription` = '用附魔台从装备上萃取10个附魔。点击Extract将这些附魔永久性的保存在附魔收藏栏里。' WHERE `ID` = 580169 AND `LogDescription` = '将 10 个神秘附魔保存到你的附魔收藏。';
UPDATE `quest_template` SET `LogDescription` = '学会大师级骑术（Epic Riding）。' WHERE `ID` = 580170 AND `LogDescription` = '从骑术宝典或骑术训练师处学习熟练骑术。';
UPDATE `quest_template` SET `LogDescription` = '从虚灵商人（Ethereal Bazaar）那里购买一件道具' WHERE `ID` = 580173 AND `LogDescription` = '从虚灵集市购买任意物品。';
UPDATE `quest_template` SET `LogDescription` = '使用First Class Experimental Teleporter。' WHERE `ID` = 580174 AND `LogDescription` = '使用头等实验传送器。';
UPDATE `quest_template` SET `LogDescription` = '完成一次演习。' WHERE `ID` = 580175 AND `LogDescription` = '完成任意战争游戏。';
UPDATE `quest_template` SET `LogDescription` = '击杀任意世界BOSS。' WHERE `ID` = 580179 AND `LogDescription` = '杀死任意世界首领。';
UPDATE `quest_template` SET `LogDescription` = '击败一个入侵BOSS' WHERE `ID` = 580181 AND `LogDescription` = '击败一个入侵首领。';
UPDATE `quest_template` SET `LogDescription` = '从克罗米（Chromie）那里得到重生之书。 使用之后你将回到1级。' WHERE `ID` = 580183 AND `LogDescription` = '如果你想转生，请与主城召唤板旁的 克罗米 交谈。这会将你重置到 1 级！如果你不想转生，可以放弃此任务。';
UPDATE `quest_template` SET `LogDescription` = '在全部17个激活附魔槽中激活一道秘法附魔。' WHERE `ID` = 580186 AND `LogDescription` = '在所有 17 个激活附魔槽位中激活一个神秘附魔。';
UPDATE `quest_template` SET `LogDescription` = '激活传奇神秘附魔。' WHERE `ID` = 580187 AND `LogDescription` = '激活一个传说神秘附魔。';
UPDATE `quest_template` SET `LogDescription` = '激活3道史诗秘法附魔。' WHERE `ID` = 580188 AND `LogDescription` = '激活 3 个史诗神秘附魔。';
UPDATE `quest_template` SET `LogDescription` = '- 从角色进阶菜单中打开你的附魔收藏，或使用祭坛。$B- 点击左下角的“更改”按钮以更改你的附魔专精。$B- 选择一个不同的专精，然后激活。' WHERE `ID` = 580189 AND `LogDescription` = '- 从角色进阶菜单打开你的附魔收藏，或使用一个祭坛。  - 点击左下角的“更改”按钮以更改你的附魔专精。  - 选择另一个专精然后激活。';
UPDATE `quest_template` SET `LogDescription` = '将一个世界锻造的神秘附魔保存到你的附魔收藏里。' WHERE `ID` = 580190 AND `LogDescription` = '将一个世界铸造神秘附魔保存到你的附魔收藏。';
UPDATE `quest_template` SET `LogDescription` = '前往暴风城要塞与马库斯交谈' WHERE `ID` = 580191 AND `LogDescription` = '前往暴风城要塞并与 马库斯 交谈';
UPDATE `quest_template` SET `LogDescription` = '前往奥格瑞玛智慧谷与马尔托吉交谈' WHERE `ID` = 580192 AND `LogDescription` = '前往奥格瑞玛的智慧谷并与 玛尔托格 交谈';
UPDATE `quest_template` SET `LogDescription` = '在全部17个激活附魔槽中激活一道秘法附魔。' WHERE `ID` = 580193 AND `LogDescription` = '在所有 17 个激活附魔槽位中激活一个神秘附魔。';
UPDATE `quest_template` SET `LogDescription` = '- 在你的主城与希拉斯·暗月交谈以获取幸运卷轴。$B- 按 N 键或从菜单栏打开角色进阶菜单。$B- 点击你想重新选择的技能，然后选择“遗忘”。' WHERE `ID` = 580195 AND `LogDescription` = '- 与你主城的 塞拉斯·暗月 交谈以获得命运卷轴。  - 使用 N 或从菜单栏打开你的角色进阶菜单。  - 点击你想重掷的技能并选择遗忘。';
UPDATE `quest_template` SET `LogDescription` = '- 在你的主城与希拉斯·暗月对话以获取幸运卷轴。$B- 按 N 键或从菜单栏打开角色提升菜单。$B- 点击你想重新选择的天赋，然后选择“遗忘”。' WHERE `ID` = 580196 AND `LogDescription` = '- 与你主城的 塞拉斯·暗月 交谈以获得命运卷轴。  - 使用 N 或从菜单栏打开你的角色进阶菜单。  - 点击你想重掷的天赋并选择遗忘。';
UPDATE `quest_template` SET `LogDescription` = '- 打开角色提升菜单  $B- 选择你想要锁定的能力或天赋的锁定图标' WHERE `ID` = 580197 AND `LogDescription` = '- 打开角色进阶菜单  - 在你想锁定的技能或天赋上选择锁定图标';
UPDATE `quest_template` SET `LogDescription` = '- 在主城拜访塞拉斯·暗月$B- 完成满级命运卷轴任务以获得飞升印记，同时还能获得密封卡牌包。$B- 使用并打开你的密封卡牌包。' WHERE `ID` = 580198 AND `LogDescription` = '- 拜访主城的 塞拉斯·暗月 - 完成满级命运卷轴任务以赚取密封卡包。 - 使用你的密封卡包打开它。';
UPDATE `quest_template` SET `LogDescription` = '- 访问主城中的希拉斯·暗月$B- 选择黄金技能卡菜单并购买一个黄金包$B- 使用你的黄金密封卡包将其打开。' WHERE `ID` = 580199 AND `LogDescription` = '- 拜访主城的 塞拉斯·暗月  - 选择金色技能卡菜单并购买一个金色卡包  - 使用你的金色密封卡包打开它。';
UPDATE `quest_template` SET `LogDescription` = '- 在主城拜访塞拉斯·暗月$B- 选择暗月奖品菜单中的奖品$B- 购买暗月奖券袋(25)' WHERE `ID` = 580200 AND `LogDescription` = '- 拜访主城的 塞拉斯·暗月  - 选择暗月奖品菜单，奖品  - 购买一个暗月奖券袋（25）';
UPDATE `quest_template` SET `LogDescription` = '击败拉格纳罗斯。' WHERE `ID` = 580208 AND `LogDescription` = '在普通难度下击败熔火之心的拉格纳罗斯。';
UPDATE `quest_template` SET `LogDescription` = '击败普通难度——奥妮克希亚（经典旧世）' WHERE `ID` = 580209 AND `LogDescription` = '击败普通 - 奥妮克希亚（经典旧世）';
UPDATE `quest_template` SET `LogDescription` = '击败普通难度 - 奈法利安' WHERE `ID` = 580210 AND `LogDescription` = '在普通难度下击败黑翼之巢的奈法利安。';
UPDATE `quest_template` SET `LogDescription` = '击败普通难度 - 无疤者奥斯里安' WHERE `ID` = 580211 AND `LogDescription` = '在普通难度下击败安其拉废墟的无疤者奥斯里安。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 克苏恩' WHERE `ID` = 580212 AND `LogDescription` = '在普通难度下击败安其拉神殿的克苏恩。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 拉格纳罗斯' WHERE `ID` = 580214 AND `LogDescription` = '在英雄难度下击败熔火之心的拉格纳罗斯。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度——奥妮克希亚（经典旧世）' WHERE `ID` = 580215 AND `LogDescription` = '击败英雄 - 奥妮克希亚（经典旧世）';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度的奈法利安' WHERE `ID` = 580216 AND `LogDescription` = '在英雄难度下击败黑翼之巢的奈法利安。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度的无疤者奥斯里安' WHERE `ID` = 580217 AND `LogDescription` = '在英雄难度下击败安其拉废墟的无疤者奥斯里安。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 克苏恩' WHERE `ID` = 580218 AND `LogDescription` = '在英雄难度下击败安其拉神殿的克苏恩。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度的克尔苏加德' WHERE `ID` = 580219 AND `LogDescription` = '击败英雄 - 克尔苏加德';
UPDATE `quest_template` SET `LogDescription` = '击败史诗难度 - 拉格纳罗斯' WHERE `ID` = 580220 AND `LogDescription` = '在史诗难度下击败熔火之心的拉格纳罗斯。';
UPDATE `quest_template` SET `LogDescription` = '击败神话难度——奥妮克希亚（经典旧世）' WHERE `ID` = 580221 AND `LogDescription` = '击败史诗 - 奥妮克希亚（经典旧世）';
UPDATE `quest_template` SET `LogDescription` = '击败传奇级奈法利安' WHERE `ID` = 580222 AND `LogDescription` = '在史诗难度下击败黑翼之巢的奈法利安。';
UPDATE `quest_template` SET `LogDescription` = '击败神话难度的无疤者奥斯里安' WHERE `ID` = 580223 AND `LogDescription` = '在史诗难度下击败安其拉废墟的无疤者奥斯里安。';
UPDATE `quest_template` SET `LogDescription` = '击败史诗难度 - 克苏恩' WHERE `ID` = 580224 AND `LogDescription` = '在史诗难度下击败安其拉神殿的克苏恩。';
UPDATE `quest_template` SET `LogDescription` = '击败史诗难度的克尔苏加德' WHERE `ID` = 580225 AND `LogDescription` = '击败史诗 - 克尔苏加德';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 拉格纳罗斯' WHERE `ID` = 580226 AND `LogDescription` = '在飞升难度下击败熔火之心的拉格纳罗斯。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 奈法利安' WHERE `ID` = 580227 AND `LogDescription` = '在飞升难度下击败黑翼之巢的奈法利安。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 无疤者奥斯里安' WHERE `ID` = 580228 AND `LogDescription` = '在飞升难度下击败安其拉废墟的无疤者奥斯里安。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 克苏恩' WHERE `ID` = 580229 AND `LogDescription` = '在飞升难度下击败安其拉神殿的克苏恩。';
UPDATE `quest_template` SET `LogDescription` = '击败晋升者 - 克尔苏加德' WHERE `ID` = 580230 AND `LogDescription` = '击败飞升 - 克尔苏加德';
UPDATE `quest_template` SET `LogDescription` = '击败普通难度 - 玛克扎尔王子' WHERE `ID` = 580231 AND `LogDescription` = '在普通难度下击败卡拉赞的玛克扎尔王子。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 屠龙者格鲁尔' WHERE `ID` = 580232 AND `LogDescription` = '在普通难度下击败格鲁尔巢穴的屠龙者格鲁尔。';
UPDATE `quest_template` SET `LogDescription` = '击败普通难度 - 玛瑟里顿' WHERE `ID` = 580233 AND `LogDescription` = '在普通难度下击败玛瑟里顿巢穴的玛瑟里顿。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 瓦丝琪女士' WHERE `ID` = 580234 AND `LogDescription` = '在普通难度下击败毒蛇神殿的瓦丝琪女士。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 凯尔萨斯·逐日者' WHERE `ID` = 580235 AND `LogDescription` = '在普通难度下击败风暴要塞的凯尔萨斯·逐日者。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 祖尔金' WHERE `ID` = 580236 AND `LogDescription` = '在普通难度下击败祖阿曼的祖尔金。';
UPDATE `quest_template` SET `LogDescription` = '击败普通难度 - 阿克蒙德' WHERE `ID` = 580237 AND `LogDescription` = '在普通难度下击败海加尔山之战的阿克蒙德。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 伊利丹·怒风' WHERE `ID` = 580238 AND `LogDescription` = '在普通难度下击败黑暗神殿的伊利丹·怒风。';
UPDATE `quest_template` SET `LogDescription` = '击败普通 - 基尔加丹' WHERE `ID` = 580239 AND `LogDescription` = '在普通难度下击败太阳井高地的基尔加丹。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 玛克扎尔王子' WHERE `ID` = 580240 AND `LogDescription` = '在英雄难度下击败卡拉赞的玛克扎尔王子。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 屠龙者格鲁尔' WHERE `ID` = 580241 AND `LogDescription` = '在英雄难度下击败格鲁尔巢穴的屠龙者格鲁尔。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 玛瑟里顿' WHERE `ID` = 580242 AND `LogDescription` = '在英雄难度下击败玛瑟里顿巢穴的玛瑟里顿。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 瓦丝琪女士' WHERE `ID` = 580243 AND `LogDescription` = '在英雄难度下击败毒蛇神殿的瓦丝琪女士。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 凯尔萨斯·逐日者' WHERE `ID` = 580244 AND `LogDescription` = '在英雄难度下击败风暴要塞的凯尔萨斯·逐日者。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 祖尔金' WHERE `ID` = 580245 AND `LogDescription` = '在英雄难度下击败祖阿曼的祖尔金。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度的阿克蒙德' WHERE `ID` = 580246 AND `LogDescription` = '在英雄难度下击败海加尔山之战的阿克蒙德。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 伊利丹·怒风' WHERE `ID` = 580247 AND `LogDescription` = '在英雄难度下击败黑暗神殿的伊利丹·怒风。';
UPDATE `quest_template` SET `LogDescription` = '击败英雄难度 - 基尔加丹' WHERE `ID` = 580248 AND `LogDescription` = '在英雄难度下击败太阳井高地的基尔加丹。';
UPDATE `quest_template` SET `LogDescription` = '击败传奇难度 - 玛克扎尔王子' WHERE `ID` = 580249 AND `LogDescription` = '在史诗难度下击败卡拉赞的玛克扎尔王子。';
UPDATE `quest_template` SET `LogDescription` = '击败传说级 - 屠龙者格鲁尔' WHERE `ID` = 580250 AND `LogDescription` = '在史诗难度下击败格鲁尔巢穴的屠龙者格鲁尔。';
UPDATE `quest_template` SET `LogDescription` = '击败传奇级 - 玛瑟里顿' WHERE `ID` = 580251 AND `LogDescription` = '在史诗难度下击败玛瑟里顿巢穴的玛瑟里顿。';
UPDATE `quest_template` SET `LogDescription` = '击败传说难度 - 瓦丝琪女士' WHERE `ID` = 580252 AND `LogDescription` = '在史诗难度下击败毒蛇神殿的瓦丝琪女士。';
UPDATE `quest_template` SET `LogDescription` = '击败传说难度 - 凯尔萨斯·逐日者' WHERE `ID` = 580253 AND `LogDescription` = '在史诗难度下击败风暴要塞的凯尔萨斯·逐日者。';
UPDATE `quest_template` SET `LogDescription` = '击败传说 - 祖尔金' WHERE `ID` = 580254 AND `LogDescription` = '在史诗难度下击败祖阿曼的祖尔金。';
UPDATE `quest_template` SET `LogDescription` = '击败史诗难度的阿克蒙德' WHERE `ID` = 580255 AND `LogDescription` = '在史诗难度下击败海加尔山之战的阿克蒙德。';
UPDATE `quest_template` SET `LogDescription` = '击败传奇级 - 伊利丹·怒风' WHERE `ID` = 580256 AND `LogDescription` = '在史诗难度下击败黑暗神殿的伊利丹·怒风。';
UPDATE `quest_template` SET `LogDescription` = '击败史诗难度的基尔加丹' WHERE `ID` = 580257 AND `LogDescription` = '在史诗难度下击败太阳井高地的基尔加丹。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 玛克扎尔王子' WHERE `ID` = 580258 AND `LogDescription` = '在飞升卡拉赞中击败玛克扎尔王子。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 屠龙者格鲁尔' WHERE `ID` = 580259 AND `LogDescription` = '在飞升格鲁尔巢穴中击败屠龙者格鲁尔。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 玛瑟里顿' WHERE `ID` = 580260 AND `LogDescription` = '在飞升玛瑟里顿巢穴中击败玛瑟里顿。';
UPDATE `quest_template` SET `LogDescription` = '击败晋升者 - 瓦丝琪女士' WHERE `ID` = 580261 AND `LogDescription` = '在飞升毒蛇神殿中击败瓦丝琪女士。';
UPDATE `quest_template` SET `LogDescription` = '击败晋升者 - 凯尔萨斯·逐日者' WHERE `ID` = 580262 AND `LogDescription` = '在飞升风暴要塞中击败凯尔萨斯·逐日者。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 祖尔金' WHERE `ID` = 580263 AND `LogDescription` = '在飞升祖阿曼中击败祖尔金。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 阿克蒙德' WHERE `ID` = 580264 AND `LogDescription` = '在飞升海加尔山之战中击败阿克蒙德。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 伊利丹·怒风' WHERE `ID` = 580265 AND `LogDescription` = '在飞升黑暗神殿中击败伊利丹·怒风。';
UPDATE `quest_template` SET `LogDescription` = '击败升腾者 - 基尔加丹' WHERE `ID` = 580266 AND `LogDescription` = '在飞升太阳井高地中击败基尔加丹。';
UPDATE `quest_template` SET `LogDescription` = '- 从10级开始roll法术和天赋。$B- 每2级roll新法术，每级roll新天赋。' WHERE `ID` = 580306 AND `LogDescription` = '- 从 10 级开始掷法术和天赋。  - 每 2 级掷新法术，每级掷新天赋。';
UPDATE `quest_template` SET `LogDescription` = '- 每10级前往主城拜访塞拉斯·暗月领取命运卷轴。' WHERE `ID` = 580307 AND `LogDescription` = '- 每 10 级拜访你主城的 塞拉斯·暗月 以领取命运卷轴。';
UPDATE `quest_template` SET `LogDescription` = '- 达到满级后，前往塞拉斯·暗月处回购任何未使用的命运卷轴。' WHERE `ID` = 580308 AND `LogDescription` = '- 达到满级后，拜访 塞拉斯·暗月 回购任何未使用的命运卷轴。';
UPDATE `quest_template` SET `LogDescription` = '- 与克罗米交谈进行声望转生并将等级重置为1。' WHERE `ID` = 580309 AND `LogDescription` = '- 与 克罗米 交谈以转生你的角色并重置到 1 级。';
UPDATE `quest_template` SET `LogDescription` = '- 打开英雄构筑师并选择一套精选构筑用于快速重掷。' WHERE `ID` = 580311 AND `LogDescription` = '- 打开英雄建筑师并选择一个精选构筑用于快速重掷。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找阿曼达。' WHERE `ID` = 650141 AND `LogDescription` = '前往暗影谷寻找阿曼达。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找阿拉马杜斯。' WHERE `ID` = 650142 AND `LogDescription` = '前往暗影谷寻找阿拉马杜斯。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找卡雷多尔姆。' WHERE `ID` = 650143 AND `LogDescription` = '前往暗影谷寻找卡莱多姆。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找赛琳娜·谢达纳。' WHERE `ID` = 650144 AND `LogDescription` = '前往暗影谷寻找赛琳娜·影歌。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找"邪触"弗洛兹。' WHERE `ID` = 650145 AND `LogDescription` = '前往暗影谷寻找邪能触碰者弗洛齐。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找内德里斯·暗击。' WHERE `ID` = 650146 AND `LogDescription` = '前往暗影谷寻找内德里斯·暗击。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找阿赫拉瓦拉。' WHERE `ID` = 650147 AND `LogDescription` = '前往暗影谷寻找阿赫拉瓦拉。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找奥奇奈的巴雷兰姆。' WHERE `ID` = 650148 AND `LogDescription` = '前往暗影谷寻找奥金尼的巴雷拉姆。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找普里穆拉。' WHERE `ID` = 650149 AND `LogDescription` = '前往暗影谷寻找普里穆拉。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找海德里尔·羽翔。' WHERE `ID` = 650150 AND `LogDescription` = '前往暗影谷寻找海德里尔·羽翔。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找"幽影"坎尼。' WHERE `ID` = 650151 AND `LogDescription` = '前往暗影谷寻找幽影卡尼。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找雷瑟雷·达尔特拉尔。' WHERE `ID` = 650152 AND `LogDescription` = '前往暗影谷寻找雷瑟尔·达尔特拉尔。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找女猎手纳莉亚。' WHERE `ID` = 650153 AND `LogDescription` = '前往暗影谷寻找女猎手娜莉亚。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找库鲁。' WHERE `ID` = 650154 AND `LogDescription` = '前往暗影谷寻找库鲁。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找流亡者特鲁萨拉。' WHERE `ID` = 650155 AND `LogDescription` = '前往暗影谷寻找流放者泰卢萨拉。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找艾莉欧拉。' WHERE `ID` = 650156 AND `LogDescription` = '前往暗影谷寻找艾蕾奥拉。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找乔罗·速旋。' WHERE `ID` = 650157 AND `LogDescription` = '前往暗影谷寻找乔罗·迅尖。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找科拉尔·换牙。' WHERE `ID` = 650158 AND `LogDescription` = '前往暗影谷寻找科拉尔·毒牙。';
UPDATE `quest_template` SET `LogDescription` = '前往幽影谷寻找暗杀者哈伦多尔。' WHERE `ID` = 650159 AND `LogDescription` = '前往暗影谷寻找黑暗杀手哈伦多。';
UPDATE `quest_template` SET `LogDescription` = '在角斗场中击杀铁血·血拳。' WHERE `ID` = 760001 AND `LogDescription` = '在角斗场中击杀铁皮·血拳。';
UPDATE `quest_template` SET `LogDescription` = '在角斗场中击杀赤牙玛加拉。' WHERE `ID` = 760002 AND `LogDescription` = '在角斗场中击杀猩红之牙玛贾拉。';
UPDATE `quest_template` SET `LogDescription` = '将比尔格惠兹的订单送到加基森的泽贝尔·斯普利特处。' WHERE `ID` = 909040 AND `LogDescription` = '把比尔吉兹尔的订单送到热砂港的泽贝尔·什普利特处。';
UPDATE `quest_template` SET `LogDescription` = '从失绳港取回一本海盗日记。' WHERE `ID` = 909041 AND `LogDescription` = '从落帆海湾取回一本海盗日记。';
UPDATE `quest_template` SET `LogDescription` = '摧毁巨裂渊中的昆虫生物。' WHERE `ID` = 909042 AND `LogDescription` = '消灭裂隙深渊中的虫类生物。';
UPDATE `quest_template` SET `LogDescription` = '召集所有忠诚的成员联盟！一支远征队已被派往东面的蘑菇谷和剧毒林地，以摧毁诅咒教派。$B$B你必须拥有为了联盟！才能完成此任务。' WHERE `ID` = 967082 AND `LogDescription` = '前往东瘟疫之地的病木林并消灭天灾。你必须启用“为了联盟！”才能推进此任务。';
UPDATE `quest_template` SET `LogDescription` = '前往东瘟疫之地的提尔之手，摧毁血色十字军。$B$B你必须拥有为了联盟！才能完成此任务。' WHERE `ID` = 967083 AND `LogDescription` = '前往东瘟疫之地的提尔之手并消灭血色十字军。你必须启用“为了联盟！”才能推进此任务。';
UPDATE `quest_template` SET `LogDescription` = '前往冬泉谷的寒水村，消灭冬泉谷熊怪。$B$B你必须拥有为了联盟！才能完成此任务。' WHERE `ID` = 967084 AND `LogDescription` = '前往冬泉谷的冬泉村并消灭冬泉熊怪。你必须启用“为了联盟！”才能推进此任务。';
UPDATE `quest_template` SET `LogDescription` = '前往冬泉谷的霜刀石，消灭霜刃豹。$B$B你必须拥有为了联盟！才能完成此任务。' WHERE `ID` = 967085 AND `LogDescription` = '前往冬泉谷的霜刃石并消灭霜刃豹。你必须启用“为了联盟！”才能推进此任务。';
UPDATE `quest_template` SET `LogDescription` = '前往冬泉谷的枭翼树丛或隐私小林，消灭枭兽。$B$B你必须拥有为了联盟！才能完成此任务。' WHERE `ID` = 967097 AND `LogDescription` = '前往冬泉谷的枭翼丛林或隐秘林地并消灭枭兽。你必须启用“为了联盟！”才能推进此任务。';
UPDATE `quest_template` SET `LogDescription` = '前往冬泉谷的麦索瑞尔，摧毁深蓝龙族。$B$B你必须拥有为了联盟！才能完成此任务。' WHERE `ID` = 967098 AND `LogDescription` = '前往冬泉谷的麦索瑞尔并消灭钴蓝龙人。你必须启用“为了联盟！”才能推进此任务。';
UPDATE `quest_template` SET `LogDescription` = '萨克希斯技术就是一堆垃圾！就好像他们早就计划好了在卖给我们几个月后就会坏掉一样好吧与其说是他们卖给我们的，不如说是我们……把他们全杀了，然后洗劫一空，但这都是垃圾！事情是这样的，现在暴风城的一些有钱居民对这些垃圾上瘾了。我需要你去多买点这种技术我说的买，指的是在堆里屠杀扎克西丝团队者，然后抢走你们找到的任意技术。' WHERE `ID` = 980019 AND `LogDescription` = '杀死扎克斯突袭者并从废料堆获取虚灵科技。';
UPDATE `quest_template` SET `LogDescription` = '悬赏征服者瓦兹希尔和恐怖卫兵。请前往沃舒古并领取赏金，但要注意的是，你并不是唯一接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' WHERE `ID` = 980204 AND `LogDescription` = '收集征服者瓦兹希尔和恐怖守卫的赏金。';
UPDATE `quest_template` SET `LogDescription` = '有人悬赏顾问佐尔布。请前往嘲颅废墟领取赏金，但要注意的是，你并不是唯一接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' WHERE `ID` = 980205 AND `LogDescription` = '收集顾问佐尔博和战槌食人魔的赏金。';
UPDATE `quest_template` SET `LogDescription` = '死影追随者已被悬赏。通过铸魔营地之间的恶魔通道前往暮光山脊。但要注意的是，你并不是唯一一个接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' WHERE `ID` = 980206 AND `LogDescription` = '收集暮光岭死亡之影追随者的赏金。';
UPDATE `quest_template` SET `LogDescription` = '悬赏铸魔营地监工及其追随者。但是要注意，你并不是唯一一个接受这份合约的冒险者。你应该准备好在狩猎过程中与竞争对手一决高下！' WHERE `ID` = 980207 AND `LogDescription` = '收集锻造营地监工及其追随者的赏金。';
UPDATE `quest_template` SET `LogDescription` = '两个人进来！一人离开还是另一个穹顶?无所谓了中界生态穹顶里的野生动物已经被悬赏。狩猎愉快，不过要小心，你并不是唯一一个寻找这项赏金的英雄，而且这些狩猎场很小。' WHERE `ID` = 980220 AND `LogDescription` = '猎杀生态穹顶中间领域内的野生动物。';
UPDATE `quest_template` SET `LogDescription` = '那些巨大的岩石跺跺脚，整个岛屿都在颤抖，怎么能指望有人在风暴之海睡个安稳觉呢?克拉斯卡和法拉隆破碎者已经签订了一份合约。不过要小心，你并不是唯一一个寻求这项赏金的英雄，胜利者将获得战利品。' WHERE `ID` = 980221 AND `LogDescription` = '杀死虚空石的克拉格斯卡尔和法拉隆碎裂者。';
UPDATE `quest_template` SET `LogDescription` = '我不会骗你的，英雄。这份军团契约很危险。我们的客户要求：畅通无阻地进入法力熔炉艾拉下的矿井和法力熔炉乌提斯下的矿井。进入这两个矿井，消灭居民和他们的首领！不过要小心，你并不是唯一一个寻求这项赏金的英雄，而且一旦你进入矿井，你将很难逃脱其他猎人的追捕。' WHERE `ID` = 980222 AND `LogDescription` = '清空法力熔炉阿拉下方的特雷利姆矿和法力熔炉乌提斯下方的泽恩通道。';
UPDATE `quest_template` SET `LogDescription` = '一位富有的恩人正在资助一场针对日怒的私人战争。有兴趣成为财富战士吗?消灭法力熔炉：杜隆和法力熔炉库鲁恩的军队。消灭他们的士兵，刺杀他们的领导人！不过要小心，你并不是唯一一个寻求这项赏金的英雄，胜利者将获得战利品。' WHERE `ID` = 980223 AND `LogDescription` = '摧毁法力熔炉杜罗和法力熔炉科鲁的部队。';
UPDATE `quest_template` SET `LogDescription` = '虚空浮岛是迄今为止外域最大的虚空之藤水晶矿藏。强大的龙喉使者会在龙喉使者工作时保护他们……并劝说那些不工作的龙喉使者。前往灵翼浮岛，扰乱他们的工作！朋党很容易士气低落。消灭看守他们的飞升者，然后屠杀一些朋党。剩下的人会放弃努力，比逃跑还快。不过要小心，你并不是唯一一个寻求这项赏金的英雄。' WHERE `ID` = 980231 AND `LogDescription` = '在灵翼浮岛屠杀龙喉苦工和监管他们的龙喉晋升者。';
UPDATE `quest_template` SET `LogDescription` = '我的斥候报告说部落和联盟之间发生了冲突，你们奉命阻止任意一方在冲突地区达成目标。$B$B在堆屠杀萨克希斯掠夺者，并抢夺找到的任意技术。' WHERE `ID` = 982019 AND `LogDescription` = '杀死扎克斯西斯掠夺者，并从废料堆取回虚灵科技。';
UPDATE `quest_template` SET `LogDescription` = '在失绳港与斯纳兹·轰鸣齿轮交谈。' WHERE `ID` = 982257 AND `LogDescription` = '找到泽贝尔最南端的特工，斯纳兹·爆齿轮。';
UPDATE `quest_template` SET `LogDescription` = '击杀一个狂风漩涡并收集它的活沙。' WHERE `ID` = 982258 AND `LogDescription` = '击杀一个阵风漩涡，收集它的活沙。';
UPDATE `quest_template` SET `LogDescription` = '找到失踪巡逻员的报告。' WHERE `ID` = 999913 AND `LogDescription` = '找到失踪巡逻兵的报告。';
UPDATE `quest_template` SET `LogDescription` = '将半详细的报告送回给档案管理员塞尔诺。' WHERE `ID` = 999914 AND `LogDescription` = '把半详细的报告交回档案员塞尔诺。';
UPDATE `quest_template` SET `LogDescription` = '将唾沫浸透的报告送给档案管理员塞尔诺。' WHERE `ID` = 999933 AND `LogDescription` = '把被唾液浸湿的报告交给档案员塞尔诺。';
UPDATE `quest_template` SET `LogDescription` = '各处都在嚷着工人权利。$B$B我们需要你们这些英雄的帮助。这也许只是粗活，但矿区的农夫们成立了工会，并举行了罢工。现在情况很微妙，我们必须在最后期限前完成任务。$B$B收集20份铜矿石。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1005030 AND `LogDescription` = '收集 20 块铜矿。';
UPDATE `quest_template` SET `LogDescription` = '英雄们请注意！$B$B本市研究公会的人员，已经开始调查我们丢弃和典当的各种石头，认为这些石头或许具备珠宝和宝石的隐藏潜力。他们最近提出了一项物资申请。我们目前人手不足，但我们深知这项工作的重要性，因此希望你能帮助我们完成这项供应请求。$B$B我们的研究公会需要2份奥术水晶。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1005092 AND `LogDescription` = '收集 2 块奥术水晶。';
UPDATE `quest_template` SET `LogDescription` = '召集所有英雄！$B$B我们的炼金术士最近在进行一些未经批准的化学武器研究。总而言之，我们试图制造毒气弹。事后看来，也许我们不应该把所有的资源都用在这么荒唐的项目上……总之，我们所有的草药师现在都……身体不适。因为一些神秘的，完全不相关的集体中毒事件。$B$B我们还有最后期限要赶。我们的炼金术士需要10份跌打草。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1005109 AND `LogDescription` = '收集 10 株跌打草。';
UPDATE `quest_template` SET `LogDescription` = '英雄们请注意！$B$B我们需要你帮助完成制皮匠公会最近下达的订单。我们的剥皮匠在工作时，遭到了动物保护主义者的拦截，看来在这一切平息之前，我们无法完成任何订单。英雄，这就是你的用武之地……不管你立场如何，我们都有订单要完成，我相信他们不敢阻止你。我们的制皮匠需要20份重皮。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1005161 AND `LogDescription` = '收集 20 张重皮。';
UPDATE `quest_template` SET `LogDescription` = '所有英雄请注意！$B$B我们最近收到裁缝公会的供应请求，要求提供更多的补给。我们需要你的帮助来完成这个订单。我们觉得这样有点不对劲。当然，我知道这是为了崇高的事业，但我们不能一直把孤儿们的毯子和衣服拿去回收……总之……$B$B$B$B裁缝公会要求提供4份铁网蛛丝。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1005259 AND `LogDescription` = '收集 4 个铁网蛛丝。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要8瓶初级法力药水。' WHERE `ID` = 1005301 AND `LogDescription` = '收集 8 瓶初级法力药水。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶防御药剂。' WHERE `ID` = 1005309 AND `LogDescription` = '收集 5 瓶防御药剂。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶速游药水。' WHERE `ID` = 1005318 AND `LogDescription` = '收集 5 瓶游泳速度药水。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5瓶强效聪颖药剂。' WHERE `ID` = 1005327 AND `LogDescription` = '收集 5 瓶强效智力药剂。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份劣质青铜胸甲。' WHERE `ID` = 1005348 AND `LogDescription` = '收集 2 件粗制青铜胸甲。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份铜斧。' WHERE `ID` = 1005352 AND `LogDescription` = '收集 2 把铜斧。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份损坏的调节器。' WHERE `ID` = 1005418 AND `LogDescription` = '收集 4 个铜质调节器。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要3份飞虎护目镜。' WHERE `ID` = 1005423 AND `LogDescription` = '收集 3 副飞虎护目镜。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要8份大型铜壳炸弹。' WHERE `ID` = 1005425 AND `LogDescription` = '收集 8 枚大型铜壳炸弹。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要2份秘银火枪。' WHERE `ID` = 1005457 AND `LogDescription` = '收集 2 把秘银火枪。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要1000份瑟银弹。' WHERE `ID` = 1005474 AND `LogDescription` = '收集 1000 个瑟银弹。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份亚麻靴。' WHERE `ID` = 1005549 AND `LogDescription` = '收集 4 双亚麻靴。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要3份蓝色亚麻衬衣。' WHERE `ID` = 1005552 AND `LogDescription` = '收集 3 件蓝色亚麻衬衫。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要4份白色毛绒裙。' WHERE `ID` = 1005585 AND `LogDescription` = '收集 4 件白色毛纺连衣裙。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要5份鬼纹腰带。' WHERE `ID` = 1005624 AND `LogDescription` = '收集 5 条鬼纹腰带。';
UPDATE `quest_template` SET `LogDescription` = '你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份蟹肉蛋糕。' WHERE `ID` = 1005647 AND `LogDescription` = '收集 10 个蟹肉蛋糕。';
UPDATE `quest_template` SET `LogDescription` = '你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份水煮蚌肉。' WHERE `ID` = 1005649 AND `LogDescription` = '收集 10 份水煮蛤蜊。';
UPDATE `quest_template` SET `LogDescription` = '向你问候，英雄！$B我们最近发现自己陷入了供应短缺的困境，希望你这样的工匠能够帮助我们摆脱困境。我们需要20份厚绒线绷带。' WHERE `ID` = 1005654 AND `LogDescription` = '收集 20 卷厚毛料绷带。';
UPDATE `quest_template` SET `LogDescription` = '你好，英雄！$B我们最近陷入了供应短缺的困境，希望您这样的工匠能帮我们摆脱困境。我们需要10份抗毒药剂。' WHERE `ID` = 1005657 AND `LogDescription` = '收集 10 瓶抗毒药剂。';
UPDATE `quest_template` SET `LogDescription` = '动物权利组织正在关注我们获取皮毛的方式……$B$B我们需要你的帮助，英雄。这可能是个琐碎的工作，动物保护组织正在骚扰我们，询问我们如何获取皮毛，但现在这并不重要。重要的是，我需要你们为我收集一些毛皮！$B$B收集1份制皮匠的背包。当然，你的帮助会得到丰厚的回报，英雄。' WHERE `ID` = 1007453 AND `LogDescription` = '收集 1 个制皮工背包';
UPDATE `quest_template` SET `LogDescription` = '看来我们最新调配的草药用完了……$B$B英雄，我们需要你的帮助。这可能是个琐碎的工作，但我们最新调配的草药用完了！我们制作的是纯天然草药混合物，绝对不添加任意香料！然而，我们最新的混合草药看起来卖得很快，我们已经没有足够的供应来制作更多的草药了！你能帮我们一个忙吗?$B$B收集4份法能药剂。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1007496 AND `LogDescription` = '收集 4 瓶专家药剂';
UPDATE `quest_template` SET `LogDescription` = '看来我们最新调配的草药用完了……$B$B英雄，我们需要你的帮助。这可能是个琐碎的工作，但我们最新调配的草药用完了！我们制作的是纯天然草药混合物，绝对不添加任意香料！然而，我们最新的混合草药看起来卖得很快，我们已经没有足够的供应来制作更多的草药了！你能帮我们一个忙吗?$B$B收集4份特效力量药剂。当然，你的协助会得到丰厚的回报，英雄。' WHERE `ID` = 1007597 AND `LogDescription` = '收集 4 瓶特效力量药剂';
UPDATE `quest_template` SET `LogDescription` = '与比安卡·斯帕达的兄弟、神学院学员莫罗伊交谈。' WHERE `ID` = 1660000 AND `LogDescription` = '与修生莫罗伊交谈，他是比安卡·斯帕达的兄弟。';
UPDATE `quest_template` SET `LogDescription` = '找回莫罗伊未分类手稿中散落整个修道院的缺失书页。' WHERE `ID` = 1660001 AND `LogDescription` = '找回莫罗伊那份未分类手稿中散落在修道院各处的遗失书页。';
UPDATE `quest_template` SET `LogDescription` = '找到秘密审判地牢的地窖入口。' WHERE `ID` = 1660002 AND `LogDescription` = '找到秘密审判地下城的地窖入口。';
UPDATE `quest_template` SET `LogDescription` = '净化散落于秘密审判地牢中的前女修道院院长的遗物。' WHERE `ID` = 1660003 AND `LogDescription` = '净化前修道院长散落在秘密审判地下城各处的遗物。';
UPDATE `quest_template` SET `LogDescription` = '找到通往瀑布顶端的隐秘路径，直面北郡前任女修道院长的罪孽。' WHERE `ID` = 1660004 AND `LogDescription` = '找到通往瀑布顶端的隐秘小径，直面北郡前修道院长的罪孽。';
UPDATE `quest_template` SET `LogDescription` = '击败潜伏在废弃塔中的迪菲亚成员，穿过绳索桥削弱瀑布上方影井鱼人的数量。' WHERE `ID` = 1660005 AND `LogDescription` = '击败潜伏在废墟塔楼中的迪菲亚，并削减瀑布顶端、绳索桥对岸的影井鱼人。';
UPDATE `quest_template` SET `LogDescription` = '追随格罗达之子格雷尔宾的脚步，调查烟雾的来源。' WHERE `ID` = 1660006 AND `LogDescription` = '跟随格雷尔宾，格罗尔达之子，调查烟雾的来源。';
UPDATE `quest_template` SET `LogDescription` = '沿着山路前行，查明神秘团体的位置。' WHERE `ID` = 1660007 AND `LogDescription` = '沿着山间小路，揭开神秘团体的位置。';
UPDATE `quest_template` SET `LogDescription` = '击杀辉光镇的狂信徒，收集护甲碎片交给阿拉斯洛尔制作伪装。' WHERE `ID` = 1660008 AND `LogDescription` = '杀死辐射狂热者并收集他们的护甲碎片。交给阿拉瑟尔，让他制作伪装。';
UPDATE `quest_template` SET `LogDescription` = '准备好伪装时告诉阿拉斯洛尔，潜入辉光镇击杀邪教领袖辉光陛下。' WHERE `ID` = 1660009 AND `LogDescription` = '告诉阿拉瑟尔你准备好穿上伪装。然后潜入辐射镇，杀死邪教领袖——他的辐射陛下。';
UPDATE `quest_template` SET `LogDescription` = '在辉光镇击杀放射性软泥，并在它们的尸体上使用污染提取器采集诱变剂。' WHERE `ID` = 1660010 AND `LogDescription` = '杀死辐射镇的放射性软泥怪，并使用污染提取器从它们的尸体上采集突变原。';
UPDATE `quest_template` SET `LogDescription` = '使用辐射喷洒器给拉迪亚维尔的镇民喷洒辐射。' WHERE `ID` = 1660011 AND `LogDescription` = '使用辐射喷洒器向辐射镇的镇民喷洒辐射。';
UPDATE `quest_template` SET `LogDescription` = '行走腐尸之路，击败其守卫。' WHERE `ID` = 1660012 AND `LogDescription` = '走过腐尸之路并击败其守卫。';
UPDATE `quest_template` SET `LogDescription` = '与秃鹫教派领袖艾吉亚女士交谈，询问萨里尔的妹妹艾莉德娜出了什么事。' WHERE `ID` = 1660013 AND `LogDescription` = '与秃鹫教派首领艾吉娅女士交谈，询问塔里尔的妹妹艾莉德娜遭遇了什么。';
UPDATE `quest_template` SET `LogDescription` = '从秃鹫教派巢穴的月光藏骨堂收集五块好肉。' WHERE `ID` = 1660014 AND `LogDescription` = '从秃鹫教派鹰巢内的月光藏骨堂收集五块上好的肉。';
UPDATE `quest_template` SET `LogDescription` = '将收集的血肉带到月亮井，在水中净化。' WHERE `ID` = 1660015 AND `LogDescription` = '将收集的血肉带到月井，在井水中将其神圣化。';
UPDATE `quest_template` SET `LogDescription` = '将圣化之肉放在大秃鹫巢穴的碗中，帮助艾莉德娜完成交流。' WHERE `ID` = 1660016 AND `LogDescription` = '将神圣化的血肉放在大秃鹫巢中的供奉碗里。然后，协助艾莉德娜完成她的圣餐。';
UPDATE `quest_template` SET `LogDescription` = '引导艾尔迪亚的力量将新生者转化为蝴蝶，然后将蝴蝶引回艾尔迪亚处。' WHERE `ID` = 1660017 AND `LogDescription` = '在大巢中对新生儿引导艾尔迪亚的力量，将他们变成蝴蝶。然后引导蝴蝶回到艾尔迪亚身边。';
UPDATE `quest_template` SET `LogDescription` = '使用斯瓦利给的护符突破邪恶巢穴入口的魔法屏障。' WHERE `ID` = 1660019 AND `LogDescription` = '使用斯瓦利给你的护符突破守卫邪恶巢穴入口的魔法屏障。';
UPDATE `quest_template` SET `LogDescription` = '收集邪恶巢穴中出没野兽的精魂：一份蜘蛛、一份蝙蝠、一份蛇。' WHERE `ID` = 1660020 AND `LogDescription` = '收集萦绕在邪恶巢穴中的野兽的灵魂精髓。你需要一份来自蜘蛛的、一份来自蝙蝠的、一份来自蛇的。';
UPDATE `quest_template` SET `LogDescription` = '解救洞穴旁的元素，与埃斯格拉莫交谈告诉他希尔苏塔的真正意图。' WHERE `ID` = 1660021 AND `LogDescription` = '释放洞穴旁的元素。然后，与埃斯格拉莫尔交谈，告诉他希尔苏塔的真实意图。';
UPDATE `quest_template` SET `LogDescription` = '直面女巫希尔苏塔，终结她的黑暗仪式。' WHERE `ID` = 1660022 AND `LogDescription` = '面对女巫希尔苏塔，终结她的黑暗仪式。';
UPDATE `quest_template` SET `LogDescription` = '击败守卫通往希尔苏塔道路的巫毒信徒。' WHERE `ID` = 1660023 AND `LogDescription` = '击败守卫通往希尔苏塔之路的巫毒信徒。';
UPDATE `quest_template` SET `LogDescription` = '与传承者联盟营地的里斯凯尔·凯恩交谈。' WHERE `ID` = 1660024 AND `LogDescription` = '与遗产联盟营地的里斯塞尔·该隐交谈。';
UPDATE `quest_template` SET `LogDescription` = '在凯恩家族墓穴中净化里斯凯尔已故亲属的遗骸，将他们的灵魂送回来世。' WHERE `ID` = 1660025 AND `LogDescription` = '净化该隐家族墓穴中里斯塞尔已故亲属的遗骸，将他们的灵魂送回彼岸。';
UPDATE `quest_template` SET `LogDescription` = '取回庄园管家、女仆和马厩管理员持有的钥匙碎片。' WHERE `ID` = 1660026 AND `LogDescription` = '取回庄园总管、女仆和兽栏管理员所持的钥匙碎片。';
UPDATE `quest_template` SET `LogDescription` = '使用钥匙进入地下室，击败其中的生物。' WHERE `ID` = 1660027 AND `LogDescription` = '用钥匙进入地下室，击败里面的生物。';
UPDATE `quest_template` SET `LogDescription` = '探索凯恩家族庄园，找回剩余贵重物品交给斯瑞斯。' WHERE `ID` = 1660028 AND `LogDescription` = '探索该隐家族庄园，回收所有残留的贵重物品。然后把它们带给斯里斯。';
UPDATE `quest_template` SET `LogDescription` = '击杀凯恩庄园中潜行的生物：僵尸、食尸鬼和熊。' WHERE `ID` = 1660029 AND `LogDescription` = '杀死在该隐庄园游荡的生物：僵尸、食尸鬼和熊。';
UPDATE `quest_template` SET `LogDescription` = '在红云台地击杀七名恐怖图腾掠夺者，取走鬃毛交给红角女士的女主人。' WHERE `ID` = 1660030 AND `LogDescription` = '在红云台地杀死七名恐怖图腾掠夺者，取下他们的鬃毛作为凭证，交给红角女士的女主人。';
UPDATE `quest_template` SET `LogDescription` = '沿着恐怖图腾山道前往硬水盆地，向先知纳修尔展示莫里加虚蹄的戒指。' WHERE `ID` = 1660031 AND `LogDescription` = '沿着恐怖图腾山径前往硬盆地，把莫里加·空蹄的戒指给贤者纳乔尔看。';
UPDATE `quest_template` SET `LogDescription` = '收集三根图腾战士的护甲碎片和身份坠饰以完成伪装。' WHERE `ID` = 1660032 AND `LogDescription` = '收集三图腾战士的盔甲碎片和身份吊坠，以完成你的伪装。';
UPDATE `quest_template` SET `LogDescription` = '准备好伪装时与诺乔尔交谈，潜入三根图腾击杀马尔戈姆·空蹄。' WHERE `ID` = 1660033 AND `LogDescription` = '当你准备好接受伪装时与纳乔尔交谈，然后潜入三图腾并杀死马尔戈姆·空蹄。';
UPDATE `quest_template` SET `LogDescription` = '将大鬣狗的祝福引导入村庄图腾，击败守护之灵。' WHERE `ID` = 1660034 AND `LogDescription` = '将大鬣狗的祝福引导注入村庄图腾，并击败守护它们的守卫之灵。';
UPDATE `quest_template` SET `LogDescription` = '沿山道收集骨头，在硬水盆地的大鬣狗祭坛处供奉。' WHERE `ID` = 1660035 AND `LogDescription` = '沿着山径收集骨头，并在硬盆地的大鬣狗祭坛上献上。';
UPDATE `quest_template` SET `LogDescription` = '从影泉的鱼人先知处收集三个预言家神谕宝珠。' WHERE `ID` = 1660036 AND `LogDescription` = '从影井泉游荡的鱼人先知身上收集三个先知神谕宝珠。';
UPDATE `quest_template` SET `LogDescription` = '摧毁泽布戈罗周围会说话的提基面具。' WHERE `ID` = 1660037 AND `LogDescription` = '摧毁泽布戈罗周围的会说话的提基面具。';
UPDATE `quest_template` SET `LogDescription` = '在秘密审判官地牢击败被诅咒的审查官。' WHERE `ID` = 1660038 AND `LogDescription` = '在秘密审判地下城中击败被诅咒的审查官。';
UPDATE `quest_template` SET `LogDescription` = '在辉光镇击败陛下右手。' WHERE `ID` = 1660039 AND `LogDescription` = '在辐射镇击败陛下的右手。';
UPDATE `quest_template` SET `LogDescription` = '在月光藏骨堂击败腐烂血肉之子。' WHERE `ID` = 1660040 AND `LogDescription` = '击败月光藏骨堂中的腐烂血肉滋生体。';
UPDATE `quest_template` SET `LogDescription` = '在庄园后击败凯恩家族的猎犬。' WHERE `ID` = 1660042 AND `LogDescription` = '击败庄园后方的该隐家族猎犬。';
UPDATE `quest_template` SET `LogDescription` = '与布瑞尔的药剂师弗雷默交谈。' WHERE `ID` = 1660050 AND `LogDescription` = '与布瑞尔的药剂师弗莱默交谈。';
UPDATE `quest_template` SET `LogDescription` = '找到沿明镜湖岸固守的被遗忘者叛军并镇压。' WHERE `ID` = 1660052 AND `LogDescription` = '找到盘踞在明水湖岸边的被遗忘者叛军，并将他们消灭。';
UPDATE `quest_template` SET `LogDescription` = '找到血色十字军营地并镇压其特工。' WHERE `ID` = 1660053 AND `LogDescription` = '找到血色十字军营地，并消灭他们的特工。';
UPDATE `quest_template` SET `LogDescription` = '在闪金镇找到比安卡的女仆杜尔西尼亚。' WHERE `ID` = 1660055 AND `LogDescription` = '在闪金镇找到比安卡的女仆杜尔西内娅。';
UPDATE `quest_template` SET `LogDescription` = '在闪金镇市场购买药水原料：艾尔格里斯花瓣、丹卡赞烈酒浓缩液、南瓜汁和鱼人眼球。' WHERE `ID` = 1660056 AND `LogDescription` = '在闪金镇市场购买药水材料：艾尔格里斯花瓣、丹卡兹烈酒浓缩液、南瓜汁和鱼人眼球。';
UPDATE `quest_template` SET `LogDescription` = '检查阿尔迪亚·克莱恩指责为诅咒阿格利亚·斯帕达女士的破碎镜子碎片。' WHERE `ID` = 1660057 AND `LogDescription` = '检查阿尔迪亚·克雷扬认为诅咒阿格丽亚·斯帕达女士的破碎镜片。';
UPDATE `quest_template` SET `LogDescription` = '从闪金镇周围的农场收集甜瓜、南瓜和苹果。然后交给难民领袖埃尔多·汉默。' WHERE `ID` = 1660059 AND `LogDescription` = '从闪金镇周围的农场收集瓜果、南瓜和苹果。然后将它们交给难民领袖埃尔多·锤子。';
UPDATE `quest_template` SET `LogDescription` = '与剃刀岭的卡拉加尔交谈。' WHERE `ID` = 1660061 AND `LogDescription` = '与剃刀岭的卡拉加交谈。';
UPDATE `quest_template` SET `LogDescription` = '在杜隆塔尔海岸的裂 ruin 洞穴中击败十名娜迦。' WHERE `ID` = 1660062 AND `LogDescription` = '在杜隆塔尔海岸的裂痕洞穴中击败纳迦。';
UPDATE `quest_template` SET `LogDescription` = '从杜隆塔尔的裂 ruin 洞穴废墟中回收远古精灵遗物和神器。' WHERE `ID` = 1660063 AND `LogDescription` = '从杜隆塔尔裂痕洞穴的废墟中找回上古精灵遗物。';
UPDATE `quest_template` SET `LogDescription` = '用剃刀岭外的水池中的水装满水罐，然后给矿坑苦工喝水。' WHERE `ID` = 1660064 AND `LogDescription` = '用水罐从剃刀岭外的水池取水，然后给矿洞里的苦工喝。';
UPDATE `quest_template` SET `LogDescription` = '与鸢尾庇护所山顶的阿姆斯·灰眼交谈。' WHERE `ID` = 1660066 AND `LogDescription` = '与艾里斯圣所山顶的灰眼阿穆斯交谈。';
UPDATE `quest_template` SET `LogDescription` = '用鸢尾花圣地的祝福之水装满双耳瓶，带给血蹄村的先知穆德伦。' WHERE `ID` = 1660067 AND `LogDescription` = '用艾里斯圣所的祝福之水装满双耳瓶，并把它带到血蹄村的贤者穆德伦那里。';
UPDATE `quest_template` SET `LogDescription` = '引导祝福削弱在阿尔敦诺小屋周围徘徊的火元素。' WHERE `ID` = 1660068 AND `LogDescription` = '引导祝福来削弱在阿尔杜诺小屋周围游荡的火元素，并将它们驱逐回元素位面。';
UPDATE `quest_template` SET `LogDescription` = '为先祖埃姆尼尔的祭坛获取熏香，需要草原鼠尾草和科多兽脂。' WHERE `ID` = 1660069 AND `LogDescription` = '为女先祖埃姆尼尔的祭坛获取熏香。你需要草原鼠尾草和科多兽油脂。';
UPDATE `quest_template` SET `LogDescription` = '与多兰纳尔的塔隆凯·迅根交谈。' WHERE `ID` = 1660071 AND `LogDescription` = '与多兰纳尔的塔隆凯·捷根交谈。';
UPDATE `quest_template` SET `LogDescription` = '与瑟伦迪翁庇护所的哨兵交谈，发起决斗以协助训练。' WHERE `ID` = 1660072 AND `LogDescription` = '与瑟伦-迪翁圣所的哨兵交谈，挑战他们进行决斗以协助他们的训练。';
UPDATE `quest_template` SET `LogDescription` = '摧毁多兰纳尔附近瑟伦迪翁庇护所周围的秃鹫蛋。' WHERE `ID` = 1660073 AND `LogDescription` = '摧毁多兰纳尔附近瑟伦-迪翁圣所周围的秃鹫蛋。';
UPDATE `quest_template` SET `LogDescription` = '进入多兰纳尔附近的泰达希尔树皮，击败深处的白蚁。' WHERE `ID` = 1660074 AND `LogDescription` = '进入多兰纳尔附近泰达希尔的树皮，击败在深处肆虐的白蚁。';
UPDATE `quest_template` SET `LogDescription` = '与卡拉诺斯的雷酒酿造厂的艾玛·雷酒交谈。' WHERE `ID` = 1660076 AND `LogDescription` = '在卡拉诺斯的雷酒酿酒厂与艾玛·雷酒交谈。';
UPDATE `quest_template` SET `LogDescription` = '击败堵塞卡拉诺斯隧道的故障自动装置，从它们的残骸中回收可用的机械零件。' WHERE `ID` = 1660078 AND `LogDescription` = '击败堵塞卡拉诺斯隧道的失控自动机，并从它们的残骸中取回可重复使用的机械零件。';
UPDATE `quest_template` SET `LogDescription` = '在卡拉诺斯上方的山脊上用训练目标测试戈尔南的火枪和弹药。' WHERE `ID` = 1660079 AND `LogDescription` = '在卡拉诺斯上方山脊上的练习靶上测试戈纳恩的大口径枪和弹药。';
UPDATE `quest_template` SET `LogDescription` = '在普通难度下击杀审判官忏悔者康拉德。' WHERE `ID` = 1660081 AND `LogDescription` = '在普通难度下杀死审判忏悔者康拉德。';
UPDATE `quest_template` SET `LogDescription` = '在普通难度下击杀审判之 vault 中的亡灵。' WHERE `ID` = 1660082 AND `LogDescription` = '在普通难度下杀死居住在审判地窖中的亡灵。';
UPDATE `quest_template` SET `LogDescription` = '在普通难度下击败亡灵巨魔兽尔津。' WHERE `ID` = 1660083 AND `LogDescription` = '在普通难度下击败沃尔辛，那个可怕的亡灵巨魔。';
UPDATE `quest_template` SET `LogDescription` = '在普通难度下击败通往彼岸之路上的蝙蝠、蜘蛛和嘶嘶者。' WHERE `ID` = 1660084 AND `LogDescription` = '在普通难度下击败通往彼界之路上的蝙蝠、蜘蛛和嘶嘶者。';
UPDATE `quest_template` SET `LogDescription` = '与萨里尔·翼击交谈，将妹妹艾丽德娜的坠饰交给他。' WHERE `ID` = 1660085 AND `LogDescription` = '与塔里尔·翼击交谈，把他妹妹艾莉德娜的吊坠交给他。';
UPDATE `quest_template` SET `LogDescription` = '组建一支由五名冒险者组成的完整队伍，深入危险的审判之 vault，在普通难度下击败欺诈者的化身。' WHERE `ID` = 1660088 AND `LogDescription` = '组建一支五名冒险者的完整队伍，深入危险的审判地窖，并在普通难度下击败欺诈者的存在。';
UPDATE `quest_template` SET `LogDescription` = '从邮件中获取你的神秘附魔用品。使用神秘祭坛重新附魔,右键单击召唤祭坛后,将破烂的神秘卷轴或任何稀有装备放置在插槽中,然后选择“重铸”. ' WHERE `ID` = 1903513 AND `LogDescription` = '- 通过击败敌人或与其他玩家交易获得一个神秘附魔卷轴。  - 与你的主城中或世界中发现的神秘附魔祭坛互动，并选择附魔卷轴标签页。  - 激活一个神秘卷轴并将其应用到一个激活附魔槽位。';
UPDATE `quest_template` SET `LogDescription` = '与奥格瑞玛的High Overlord Saurfang交谈.' WHERE `ID` = 1903521 AND `LogDescription` = '与奥格瑞玛的至高督军萨鲁法尔交谈。';
UPDATE `quest_template` SET `LogDescription` = '在暴风城中与tephanie Turner 交谈.' WHERE `ID` = 1903522 AND `LogDescription` = '与暴风城的 斯蒂芬妮·特纳 交谈。';
UPDATE `quest_template` SET `LogDescription` = '拜访在小地图上黄色？的旅店老板,你可以按M键打开地图。' WHERE `ID` = 1903540 AND `LogDescription` = '拜访最近的旅店老板以设置你的炉石。';
UPDATE `quest_template` SET `LogDescription` = '拜访初级工匠之书（Beginner''s Book of Artisans）,学习一项专业。你可以在旅店外找到他们。' WHERE `ID` = 1903542 AND `LogDescription` = '拜访工匠初学者之书并学习一个专业。';
UPDATE `quest_template` SET `LogDescription` = '和飞行管理员对话并飞往十字路口（Crossroads）。' WHERE `ID` = 1903546 AND `LogDescription` = '与奥格瑞玛银行旁塔楼顶部的飞行管理员 多拉斯 交谈。';
UPDATE `quest_template` SET `LogDescription` = '通过按下I键来打开地下城查找器,也可以在你的动作条上找到一只绿色眼睛,选择一个地下城并点击寻找队伍。' WHERE `ID` = 1903553 AND `LogDescription` = '打开地下城查找器（快捷键 i），选择你的职责，然后点击寻找队伍。';
UPDATE `quest_template` SET `LogDescription` = '完成任何每日任务板上的任务' WHERE `ID` = 1903600 AND `LogDescription` = '完成任意每日召唤板任务';
UPDATE `quest_template` SET `LogDescription` = '与PvP进度商人交谈' WHERE `ID` = 1903601 AND `LogDescription` = '与 PvP 进阶商人交谈';
UPDATE `quest_template` SET `LogDescription` = '与PvP进度商人交谈' WHERE `ID` = 1903604 AND `LogDescription` = '与 PvP 进阶商人交谈';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420430 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420431 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420432 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420433 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420434 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420435 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420436 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420437 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420438 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';
UPDATE `quest_template` SET `LogDescription` = '领取你的第一只坐骑。' WHERE `ID` = 4420439 AND `LogDescription` = '学习如何骑乘并领取你的第一匹坐骑。';

COMMIT;
