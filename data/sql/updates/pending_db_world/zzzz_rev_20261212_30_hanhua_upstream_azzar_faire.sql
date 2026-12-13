-- Hanhua overlay for the player-visible English text introduced by the two upstream merges
-- f6efe283a3 and db4ad89efc (Azzar Faire: creeps, props, quests, gossip, npc_text, page_text,
-- points of interest, creature_text lines, four spell_dbc rows and two client tooltips).
--
-- Every base write is an UPDATE guarded by the English value this patch translates: a row whose
-- text already differs (localised earlier, or changed by a later upstream merge) is left alone,
-- so re-running the file is a no-op. Each localised row is rebuilt for 'zhCN' only (DELETE by
-- key, then INSERT), so no other locale is touched and the file owns exactly these keys.
-- Placeholders ($B, $b, $N, $R, ${...}, $?s..., |cff...|r, \r\n) are kept verbatim.

START TRANSACTION;

-- creature_template: 1 field(s) on key {'entry': '161508'}
UPDATE `creature_template` SET `name` = '阿扎尔爬行者' WHERE `entry` = 161508 AND `name` = 'Azzar Crawler';
DELETE FROM `creature_template_locale` WHERE `entry` = 161508 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161508, 'zhCN', '阿扎尔爬行者');

-- creature_template: 1 field(s) on key {'entry': '161509'}
UPDATE `creature_template` SET `name` = '阿扎尔隐士' WHERE `entry` = 161509 AND `name` = 'Hermit of Azzar';
DELETE FROM `creature_template_locale` WHERE `entry` = 161509 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161509, 'zhCN', '阿扎尔隐士');

-- creature_template: 1 field(s) on key {'entry': '161513'}
UPDATE `creature_template` SET `name` = '阿扎尔岩跳者' WHERE `entry` = 161513 AND `name` = 'Azzar Craghopper';
DELETE FROM `creature_template_locale` WHERE `entry` = 161513 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161513, 'zhCN', '阿扎尔岩跳者');

-- creature_template: 1 field(s) on key {'entry': '161575'}
UPDATE `creature_template` SET `name` = '阿扎尔雄鹿' WHERE `entry` = 161575 AND `name` = 'Azzar Stag';
DELETE FROM `creature_template_locale` WHERE `entry` = 161575 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161575, 'zhCN', '阿扎尔雄鹿');

-- creature_template: 1 field(s) on key {'entry': '161576'}
UPDATE `creature_template` SET `name` = '阿扎尔蜜蜂' WHERE `entry` = 161576 AND `name` = 'Azzar Bee';
DELETE FROM `creature_template_locale` WHERE `entry` = 161576 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161576, 'zhCN', '阿扎尔蜜蜂');

-- creature_template: 1 field(s) on key {'entry': '161578'}
UPDATE `creature_template` SET `name` = '阿扎尔嚎叫者' WHERE `entry` = 161578 AND `name` = 'Azzar Howler';
DELETE FROM `creature_template_locale` WHERE `entry` = 161578 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161578, 'zhCN', '阿扎尔嚎叫者');

-- creature_template: 1 field(s) on key {'entry': '161610'}
UPDATE `creature_template` SET `name` = '阿扎尔雌鹿' WHERE `entry` = 161610 AND `name` = 'Azzar Doe';
DELETE FROM `creature_template_locale` WHERE `entry` = 161610 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (161610, 'zhCN', '阿扎尔雌鹿');

-- creature_template: 2 field(s) on key {'entry': '371898'}
UPDATE `creature_template` SET `name` = '首席工程师格拉克' WHERE `entry` = 371898 AND `name` = 'Master Engineer Grak';
UPDATE `creature_template` SET `subname` = '土方工程总监督' WHERE `entry` = 371898 AND `subname` = 'Chief Supervisor of Earthworks';
DELETE FROM `creature_template_locale` WHERE `entry` = 371898 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371898, 'zhCN', '首席工程师格拉克', '土方工程总监督');

-- creature_template: 2 field(s) on key {'entry': '371899'}
UPDATE `creature_template` SET `name` = '特里克茜' WHERE `entry` = 371899 AND `name` = 'Trixy';
UPDATE `creature_template` SET `subname` = '命运编织者' WHERE `entry` = 371899 AND `subname` = 'Destiny Weaver';
DELETE FROM `creature_template_locale` WHERE `entry` = 371899 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371899, 'zhCN', '特里克茜', '命运编织者');

-- creature_template: 1 field(s) on key {'entry': '371902'}
UPDATE `creature_template` SET `name` = '西尼克斯' WHERE `entry` = 371902 AND `name` = 'Synix';
DELETE FROM `creature_template_locale` WHERE `entry` = 371902 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371902, 'zhCN', '西尼克斯');

-- creature_template: 2 field(s) on key {'entry': '371903'}
UPDATE `creature_template` SET `name` = '小装置' WHERE `entry` = 371903 AND `name` = 'Gizmo';
UPDATE `creature_template` SET `subname` = '阿扎尔集市的主人' WHERE `entry` = 371903 AND `subname` = 'Owner of the Azzar Faire';
DELETE FROM `creature_template_locale` WHERE `entry` = 371903 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371903, 'zhCN', '小装置', '阿扎尔集市的主人');

-- creature_template: 1 field(s) on key {'entry': '371904'}
UPDATE `creature_template` SET `name` = '卡玛玛·莫詹巴' WHERE `entry` = 371904 AND `name` = 'Kamamaw Mojamba';
DELETE FROM `creature_template_locale` WHERE `entry` = 371904 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371904, 'zhCN', '卡玛玛·莫詹巴');

-- creature_template: 1 field(s) on key {'entry': '371905'}
UPDATE `creature_template` SET `name` = '诺哈娜·埃罗尔' WHERE `entry` = 371905 AND `name` = 'Nohana Erol';
DELETE FROM `creature_template_locale` WHERE `entry` = 371905 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371905, 'zhCN', '诺哈娜·埃罗尔');

-- creature_template: 1 field(s) on key {'entry': '371906'}
UPDATE `creature_template` SET `name` = '芬纳·旺卡' WHERE `entry` = 371906 AND `name` = 'Finner Wonka';
DELETE FROM `creature_template_locale` WHERE `entry` = 371906 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371906, 'zhCN', '芬纳·旺卡');

-- creature_template: 1 field(s) on key {'entry': '371907'}
UPDATE `creature_template` SET `name` = '斯维普兹·安达鲁格' WHERE `entry` = 371907 AND `name` = 'Swipz Undarug';
DELETE FROM `creature_template_locale` WHERE `entry` = 371907 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371907, 'zhCN', '斯维普兹·安达鲁格');

-- creature_template: 1 field(s) on key {'entry': '371908'}
UPDATE `creature_template` SET `name` = '莉丝薇' WHERE `entry` = 371908 AND `name` = 'Lyswy';
DELETE FROM `creature_template_locale` WHERE `entry` = 371908 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371908, 'zhCN', '莉丝薇');

-- creature_template: 1 field(s) on key {'entry': '371909'}
UPDATE `creature_template` SET `name` = '薇克茜' WHERE `entry` = 371909 AND `name` = 'Wixie';
DELETE FROM `creature_template_locale` WHERE `entry` = 371909 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371909, 'zhCN', '薇克茜');

-- creature_template: 1 field(s) on key {'entry': '371910'}
UPDATE `creature_template` SET `name` = '赞凯特' WHERE `entry` = 371910 AND `name` = 'Zanket';
DELETE FROM `creature_template_locale` WHERE `entry` = 371910 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371910, 'zhCN', '赞凯特');

-- creature_template: 1 field(s) on key {'entry': '371911'}
UPDATE `creature_template` SET `name` = '佐克西斯' WHERE `entry` = 371911 AND `name` = 'Xoxis';
DELETE FROM `creature_template_locale` WHERE `entry` = 371911 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371911, 'zhCN', '佐克西斯');

-- creature_template: 2 field(s) on key {'entry': '371912'}
UPDATE `creature_template` SET `name` = '纳茨' WHERE `entry` = 371912 AND `name` = 'Nats';
UPDATE `creature_template` SET `subname` = '安保总管' WHERE `entry` = 371912 AND `subname` = 'The Security Chief';
DELETE FROM `creature_template_locale` WHERE `entry` = 371912 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371912, 'zhCN', '纳茨', '安保总管');

-- creature_template: 1 field(s) on key {'entry': '371913'}
UPDATE `creature_template` SET `name` = '米基·齐波夫' WHERE `entry` = 371913 AND `name` = 'Miki Xipoff';
DELETE FROM `creature_template_locale` WHERE `entry` = 371913 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371913, 'zhCN', '米基·齐波夫');

-- creature_template: 1 field(s) on key {'entry': '371914'}
UPDATE `creature_template` SET `name` = '默菲·齐波夫' WHERE `entry` = 371914 AND `name` = 'Murfe Xipoff';
DELETE FROM `creature_template_locale` WHERE `entry` = 371914 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371914, 'zhCN', '默菲·齐波夫');

-- creature_template: 1 field(s) on key {'entry': '371915'}
UPDATE `creature_template` SET `name` = '戈比什' WHERE `entry` = 371915 AND `name` = 'Gobish';
DELETE FROM `creature_template_locale` WHERE `entry` = 371915 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371915, 'zhCN', '戈比什');

-- creature_template: 1 field(s) on key {'entry': '371916'}
UPDATE `creature_template` SET `name` = '拉布蕾' WHERE `entry` = 371916 AND `name` = 'Labley';
DELETE FROM `creature_template_locale` WHERE `entry` = 371916 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371916, 'zhCN', '拉布蕾');

-- creature_template: 2 field(s) on key {'entry': '371917'}
UPDATE `creature_template` SET `name` = '莫乔朱朱' WHERE `entry` = 371917 AND `name` = 'Mojojuju';
UPDATE `creature_template` SET `subname` = '占卜师' WHERE `entry` = 371917 AND `subname` = 'The Fortune Teller';
DELETE FROM `creature_template_locale` WHERE `entry` = 371917 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371917, 'zhCN', '莫乔朱朱', '占卜师');

-- creature_template: 1 field(s) on key {'entry': '371918'}
UPDATE `creature_template` SET `name` = '阿玛迪斯的奥术投影' WHERE `entry` = 371918 AND `name` = 'Arcane Projection of Amadeus';
DELETE FROM `creature_template_locale` WHERE `entry` = 371918 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371918, 'zhCN', '阿玛迪斯的奥术投影');

-- creature_template: 2 field(s) on key {'entry': '371920'}
UPDATE `creature_template` SET `name` = '米兹尔' WHERE `entry` = 371920 AND `name` = 'Mizzle';
UPDATE `creature_template` SET `subname` = '漩涡公司' WHERE `entry` = 371920 AND `subname` = 'Vortex INC';
DELETE FROM `creature_template_locale` WHERE `entry` = 371920 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371920, 'zhCN', '米兹尔', '漩涡公司');

-- creature_template: 1 field(s) on key {'entry': '371921'}
UPDATE `creature_template` SET `name` = '里基' WHERE `entry` = 371921 AND `name` = 'Rikky';
DELETE FROM `creature_template_locale` WHERE `entry` = 371921 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371921, 'zhCN', '里基');

-- creature_template: 1 field(s) on key {'entry': '371922'}
UPDATE `creature_template` SET `name` = '斯纳格' WHERE `entry` = 371922 AND `name` = 'Snagg';
DELETE FROM `creature_template_locale` WHERE `entry` = 371922 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371922, 'zhCN', '斯纳格');

-- creature_template: 1 field(s) on key {'entry': '371923'}
UPDATE `creature_template` SET `name` = '布鲁姆' WHERE `entry` = 371923 AND `name` = 'Brumm';
DELETE FROM `creature_template_locale` WHERE `entry` = 371923 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371923, 'zhCN', '布鲁姆');

-- creature_template: 1 field(s) on key {'entry': '371924'}
UPDATE `creature_template` SET `name` = '贝蒂' WHERE `entry` = 371924 AND `name` = 'Betty';
DELETE FROM `creature_template_locale` WHERE `entry` = 371924 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371924, 'zhCN', '贝蒂');

-- creature_template: 1 field(s) on key {'entry': '371925'}
UPDATE `creature_template` SET `name` = '尼克斯·温凯特' WHERE `entry` = 371925 AND `name` = 'Nix Winncket';
DELETE FROM `creature_template_locale` WHERE `entry` = 371925 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371925, 'zhCN', '尼克斯·温凯特');

-- creature_template: 2 field(s) on key {'entry': '371926'}
UPDATE `creature_template` SET `name` = '格里利·诺根福格' WHERE `entry` = 371926 AND `name` = 'Greely Noggenfogger';
UPDATE `creature_template` SET `subname` = '阿扎尔集市投资人' WHERE `entry` = 371926 AND `subname` = 'Azzar Faire Investor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371926 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371926, 'zhCN', '格里利·诺根福格', '阿扎尔集市投资人');

-- creature_template: 2 field(s) on key {'entry': '371927'}
UPDATE `creature_template` SET `name` = '阿尔达拉·萎叶之歌' WHERE `entry` = 371927 AND `name` = 'Aldara Wiltedsong';
UPDATE `creature_template` SET `subname` = '阿扎尔集市投资人' WHERE `entry` = 371927 AND `subname` = 'Azzar Faire Investor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371927 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371927, 'zhCN', '阿尔达拉·萎叶之歌', '阿扎尔集市投资人');

-- creature_template: 2 field(s) on key {'entry': '371928'}
UPDATE `creature_template` SET `name` = '皮帕，方块女王' WHERE `entry` = 371928 AND `name` = 'Pipa, Queen of Diamonds';
UPDATE `creature_template` SET `subname` = '阿扎尔集市投资人' WHERE `entry` = 371928 AND `subname` = 'Azzar Faire Investor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371928 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371928, 'zhCN', '皮帕，方块女王', '阿扎尔集市投资人');

-- creature_template: 2 field(s) on key {'entry': '371929'}
UPDATE `creature_template` SET `name` = '霍巴特' WHERE `entry` = 371929 AND `name` = 'Hobart';
UPDATE `creature_template` SET `subname` = '阿扎尔集市投资人' WHERE `entry` = 371929 AND `subname` = 'Azzar Faire Investor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371929 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371929, 'zhCN', '霍巴特', '阿扎尔集市投资人');

-- creature_template: 1 field(s) on key {'entry': '371931'}
UPDATE `creature_template` SET `name` = '暗月马戏团助手' WHERE `entry` = 371931 AND `name` = 'Azzar Faire Assistant';
DELETE FROM `creature_template_locale` WHERE `entry` = 371931 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371931, 'zhCN', '暗月马戏团助手');

-- creature_template: 1 field(s) on key {'entry': '371932'}
UPDATE `creature_template` SET `name` = '海滩酒吧经理' WHERE `entry` = 371932 AND `name` = 'Beach Bar Manager';
DELETE FROM `creature_template_locale` WHERE `entry` = 371932 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371932, 'zhCN', '海滩酒吧经理');

-- creature_template: 1 field(s) on key {'entry': '371933'}
UPDATE `creature_template` SET `name` = '过山车建造师' WHERE `entry` = 371933 AND `name` = 'Roller Coaster Builder';
DELETE FROM `creature_template_locale` WHERE `entry` = 371933 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371933, 'zhCN', '过山车建造师');

-- creature_template: 1 field(s) on key {'entry': '371934'}
UPDATE `creature_template` SET `name` = '尼克茜' WHERE `entry` = 371934 AND `name` = 'Nixy';
DELETE FROM `creature_template_locale` WHERE `entry` = 371934 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371934, 'zhCN', '尼克茜');

-- creature_template: 2 field(s) on key {'entry': '371935'}
UPDATE `creature_template` SET `name` = '法尔达·凋零之歌' WHERE `entry` = 371935 AND `name` = 'Faälda Wiltedsong';
UPDATE `creature_template` SET `subname` = '兽栏管理员' WHERE `entry` = 371935 AND `subname` = 'Stable Master';
DELETE FROM `creature_template_locale` WHERE `entry` = 371935 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371935, 'zhCN', '法尔达·凋零之歌', '兽栏管理员');

-- creature_template: 1 field(s) on key {'entry': '371936'}
UPDATE `creature_template` SET `name` = '塔克' WHERE `entry` = 371936 AND `name` = 'Takk';
DELETE FROM `creature_template_locale` WHERE `entry` = 371936 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371936, 'zhCN', '塔克');

-- creature_template: 1 field(s) on key {'entry': '371937'}
UPDATE `creature_template` SET `name` = '贝儿' WHERE `entry` = 371937 AND `name` = 'Belle';
DELETE FROM `creature_template_locale` WHERE `entry` = 371937 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371937, 'zhCN', '贝儿');

-- creature_template: 1 field(s) on key {'entry': '371945'}
UPDATE `creature_template` SET `name` = '嘉年华护士' WHERE `entry` = 371945 AND `name` = 'Faire Nurse';
DELETE FROM `creature_template_locale` WHERE `entry` = 371945 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371945, 'zhCN', '嘉年华护士');

-- creature_template: 1 field(s) on key {'entry': '371950'}
UPDATE `creature_template` SET `name` = '布灵菲兹·斯廷迪' WHERE `entry` = 371950 AND `name` = 'Blingfizz Stindy';
DELETE FROM `creature_template_locale` WHERE `entry` = 371950 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371950, 'zhCN', '布灵菲兹·斯廷迪');

-- creature_template: 1 field(s) on key {'entry': '371951'}
UPDATE `creature_template` SET `name` = '格林科拉' WHERE `entry` = 371951 AND `name` = 'Glinkora';
DELETE FROM `creature_template_locale` WHERE `entry` = 371951 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371951, 'zhCN', '格林科拉');

-- creature_template: 2 field(s) on key {'entry': '371952'}
UPDATE `creature_template` SET `name` = '卡尔·古达普' WHERE `entry` = 371952 AND `name` = 'Carl Goodup';
UPDATE `creature_template` SET `subname` = '气球商人' WHERE `entry` = 371952 AND `subname` = 'Balloon Vendor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371952 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371952, 'zhCN', '卡尔·古达普', '气球商人');

-- creature_template: 1 field(s) on key {'entry': '371953'}
UPDATE `creature_template` SET `name` = '布米·斯帕克斯' WHERE `entry` = 371953 AND `name` = 'Boomie Sparks';
DELETE FROM `creature_template_locale` WHERE `entry` = 371953 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371953, 'zhCN', '布米·斯帕克斯');

-- creature_template: 1 field(s) on key {'entry': '371954'}
UPDATE `creature_template` SET `name` = '格里伏塔' WHERE `entry` = 371954 AND `name` = 'Griftah';
DELETE FROM `creature_template_locale` WHERE `entry` = 371954 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371954, 'zhCN', '格里伏塔');

-- creature_template: 1 field(s) on key {'entry': '371959'}
UPDATE `creature_template` SET `name` = '化装表演者' WHERE `entry` = 371959 AND `name` = 'Costumed Entertainer';
DELETE FROM `creature_template_locale` WHERE `entry` = 371959 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371959, 'zhCN', '化装表演者');

-- creature_template: 1 field(s) on key {'entry': '371960'}
UPDATE `creature_template` SET `name` = '洛克·洛克莫申' WHERE `entry` = 371960 AND `name` = 'Locko Locomotion';
DELETE FROM `creature_template_locale` WHERE `entry` = 371960 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371960, 'zhCN', '洛克·洛克莫申');

-- creature_template: 2 field(s) on key {'entry': '371962'}
UPDATE `creature_template` SET `name` = '梅加' WHERE `entry` = 371962 AND `name` = 'Mega';
UPDATE `creature_template` SET `subname` = '奖励管理员' WHERE `entry` = 371962 AND `subname` = 'Reward Manager';
DELETE FROM `creature_template_locale` WHERE `entry` = 371962 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371962, 'zhCN', '梅加', '奖励管理员');

-- creature_template: 1 field(s) on key {'entry': '371963'}
UPDATE `creature_template` SET `name` = '佐克尔' WHERE `entry` = 371963 AND `name` = 'Zorkle';
DELETE FROM `creature_template_locale` WHERE `entry` = 371963 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371963, 'zhCN', '佐克尔');

-- creature_template: 1 field(s) on key {'entry': '371964'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 371964 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 371964 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371964, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '371965'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 371965 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 371965 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371965, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '371968'}
UPDATE `creature_template` SET `name` = '丹尼·麦克比夫' WHERE `entry` = 371968 AND `name` = 'Danny McBeef';
DELETE FROM `creature_template_locale` WHERE `entry` = 371968 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371968, 'zhCN', '丹尼·麦克比夫');

-- creature_template: 1 field(s) on key {'entry': '371972'}
UPDATE `creature_template` SET `name` = '受伤的游客' WHERE `entry` = 371972 AND `name` = 'Injured Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371972 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371972, 'zhCN', '受伤的游客');

-- creature_template: 1 field(s) on key {'entry': '371973'}
UPDATE `creature_template` SET `name` = '受伤的游客' WHERE `entry` = 371973 AND `name` = 'Injured Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371973 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371973, 'zhCN', '受伤的游客');

-- creature_template: 1 field(s) on key {'entry': '371974'}
UPDATE `creature_template` SET `name` = '嘉年华牧师' WHERE `entry` = 371974 AND `name` = 'Faire Priest';
DELETE FROM `creature_template_locale` WHERE `entry` = 371974 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371974, 'zhCN', '嘉年华牧师');

-- creature_template: 1 field(s) on key {'entry': '371975'}
UPDATE `creature_template` SET `name` = '酒保纳兹里姆' WHERE `entry` = 371975 AND `name` = 'Barkeep Nazrim';
DELETE FROM `creature_template_locale` WHERE `entry` = 371975 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371975, 'zhCN', '酒保纳兹里姆');

-- creature_template: 1 field(s) on key {'entry': '371976'}
UPDATE `creature_template` SET `name` = '嘉年华游客' WHERE `entry` = 371976 AND `name` = 'Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371976 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371976, 'zhCN', '嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '371977'}
UPDATE `creature_template` SET `name` = '嘉年华游客' WHERE `entry` = 371977 AND `name` = 'Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371977 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371977, 'zhCN', '嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '371978'}
UPDATE `creature_template` SET `name` = '嘉年华游客' WHERE `entry` = 371978 AND `name` = 'Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371978 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371978, 'zhCN', '嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '371979'}
UPDATE `creature_template` SET `name` = '嘉年华游客' WHERE `entry` = 371979 AND `name` = 'Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 371979 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371979, 'zhCN', '嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '371980'}
UPDATE `creature_template` SET `name` = '诺格弗格炼金师' WHERE `entry` = 371980 AND `name` = 'Noggenfogger Alchemist';
DELETE FROM `creature_template_locale` WHERE `entry` = 371980 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371980, 'zhCN', '诺格弗格炼金师');

-- creature_template: 1 field(s) on key {'entry': '371981'}
UPDATE `creature_template` SET `name` = '诺格弗格炼金师' WHERE `entry` = 371981 AND `name` = 'Noggenfogger Alchemist';
DELETE FROM `creature_template_locale` WHERE `entry` = 371981 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371981, 'zhCN', '诺格弗格炼金师');

-- creature_template: 1 field(s) on key {'entry': '371982'}
UPDATE `creature_template` SET `name` = '诺格弗格商人' WHERE `entry` = 371982 AND `name` = 'Noggenfogger Dealer';
DELETE FROM `creature_template_locale` WHERE `entry` = 371982 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371982, 'zhCN', '诺格弗格商人');

-- creature_template: 2 field(s) on key {'entry': '371983'}
UPDATE `creature_template` SET `name` = '马可' WHERE `entry` = 371983 AND `name` = 'Marco';
UPDATE `creature_template` SET `subname` = '皮帕的保镖' WHERE `entry` = 371983 AND `subname` = 'Pipa\'s Bodyguard';
DELETE FROM `creature_template_locale` WHERE `entry` = 371983 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371983, 'zhCN', '马可', '皮帕的保镖');

-- creature_template: 2 field(s) on key {'entry': '371984'}
UPDATE `creature_template` SET `name` = '莱昂内尔' WHERE `entry` = 371984 AND `name` = 'Leonel';
UPDATE `creature_template` SET `subname` = '皮帕的保镖' WHERE `entry` = 371984 AND `subname` = 'Pipa\'s Bodyguard';
DELETE FROM `creature_template_locale` WHERE `entry` = 371984 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (371984, 'zhCN', '莱昂内尔', '皮帕的保镖');

-- creature_template: 1 field(s) on key {'entry': '371985'}
UPDATE `creature_template` SET `name` = '阿扎尔·博览会向导' WHERE `entry` = 371985 AND `name` = 'Azzar Faire Guide';
DELETE FROM `creature_template_locale` WHERE `entry` = 371985 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371985, 'zhCN', '阿扎尔·博览会向导');

-- creature_template: 1 field(s) on key {'entry': '371987'}
UPDATE `creature_template` SET `name` = '阿扎尔·博览会向导' WHERE `entry` = 371987 AND `name` = 'Azzar Faire Guide';
DELETE FROM `creature_template_locale` WHERE `entry` = 371987 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371987, 'zhCN', '阿扎尔·博览会向导');

-- creature_template: 1 field(s) on key {'entry': '371988'}
UPDATE `creature_template` SET `name` = '阿扎尔·博览会向导' WHERE `entry` = 371988 AND `name` = 'Azzar Faire Guide';
DELETE FROM `creature_template_locale` WHERE `entry` = 371988 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371988, 'zhCN', '阿扎尔·博览会向导');

-- creature_template: 1 field(s) on key {'entry': '371989'}
UPDATE `creature_template` SET `name` = '阿扎尔·博览会向导' WHERE `entry` = 371989 AND `name` = 'Azzar Faire Guide';
DELETE FROM `creature_template_locale` WHERE `entry` = 371989 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371989, 'zhCN', '阿扎尔·博览会向导');

-- creature_template: 1 field(s) on key {'entry': '371992'}
UPDATE `creature_template` SET `name` = '阿扎尔·博览会向导' WHERE `entry` = 371992 AND `name` = 'Azzar Faire Guide';
DELETE FROM `creature_template_locale` WHERE `entry` = 371992 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371992, 'zhCN', '阿扎尔·博览会向导');

-- creature_template: 1 field(s) on key {'entry': '371996'}
UPDATE `creature_template` SET `name` = '阿扎尔嘉年华服务员' WHERE `entry` = 371996 AND `name` = 'Azzar Faire Server';
DELETE FROM `creature_template_locale` WHERE `entry` = 371996 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371996, 'zhCN', '阿扎尔嘉年华服务员');

-- creature_template: 1 field(s) on key {'entry': '371997'}
UPDATE `creature_template` SET `name` = '阿扎尔嘉年华服务员' WHERE `entry` = 371997 AND `name` = 'Azzar Faire Server';
DELETE FROM `creature_template_locale` WHERE `entry` = 371997 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (371997, 'zhCN', '阿扎尔嘉年华服务员');

-- creature_template: 1 field(s) on key {'entry': '372010'}
UPDATE `creature_template` SET `name` = '狂野旺卡' WHERE `entry` = 372010 AND `name` = 'Wild Wonka';
DELETE FROM `creature_template_locale` WHERE `entry` = 372010 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372010, 'zhCN', '狂野旺卡');

-- creature_template: 1 field(s) on key {'entry': '372011'}
UPDATE `creature_template` SET `name` = '黏人旺卡' WHERE `entry` = 372011 AND `name` = 'Clingy Wonka';
DELETE FROM `creature_template_locale` WHERE `entry` = 372011 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372011, 'zhCN', '黏人旺卡');

-- creature_template: 1 field(s) on key {'entry': '372012'}
UPDATE `creature_template` SET `name` = '幽暗城蟑螂' WHERE `entry` = 372012 AND `name` = 'Cockroach';
DELETE FROM `creature_template_locale` WHERE `entry` = 372012 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372012, 'zhCN', '幽暗城蟑螂');

-- creature_template: 1 field(s) on key {'entry': '372013'}
UPDATE `creature_template` SET `name` = '老鼠' WHERE `entry` = 372013 AND `name` = 'Rat';
DELETE FROM `creature_template_locale` WHERE `entry` = 372013 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372013, 'zhCN', '老鼠');

-- creature_template: 1 field(s) on key {'entry': '372014'}
UPDATE `creature_template` SET `name` = '卡尼瓦鲁兹' WHERE `entry` = 372014 AND `name` = 'Carnivaruz';
DELETE FROM `creature_template_locale` WHERE `entry` = 372014 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372014, 'zhCN', '卡尼瓦鲁兹');

-- creature_template: 1 field(s) on key {'entry': '372015'}
UPDATE `creature_template` SET `name` = '苔藓元素' WHERE `entry` = 372015 AND `name` = 'Moss Elemental';
DELETE FROM `creature_template_locale` WHERE `entry` = 372015 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372015, 'zhCN', '苔藓元素');

-- creature_template: 1 field(s) on key {'entry': '372016'}
UPDATE `creature_template` SET `name` = '阿扎尔爬行者' WHERE `entry` = 372016 AND `name` = 'Azzar Crawler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372016 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372016, 'zhCN', '阿扎尔爬行者');

-- creature_template: 1 field(s) on key {'entry': '372017'}
UPDATE `creature_template` SET `name` = '杂耍志愿者' WHERE `entry` = 372017 AND `name` = 'Juggling Volunteer';
DELETE FROM `creature_template_locale` WHERE `entry` = 372017 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372017, 'zhCN', '杂耍志愿者');

-- creature_template: 1 field(s) on key {'entry': '372018'}
UPDATE `creature_template` SET `name` = '拯救旺卡' WHERE `entry` = 372018 AND `name` = 'Saving Wonka';
DELETE FROM `creature_template_locale` WHERE `entry` = 372018 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372018, 'zhCN', '拯救旺卡');

-- creature_template: 1 field(s) on key {'entry': '372029'}
UPDATE `creature_template` SET `name` = '阿扎尔集市惊喜盒已购买' WHERE `entry` = 372029 AND `name` = 'Azzar Faire Lucky Box bought';
DELETE FROM `creature_template_locale` WHERE `entry` = 372029 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372029, 'zhCN', '阿扎尔集市惊喜盒已购买');

-- creature_template: 1 field(s) on key {'entry': '372032'}
UPDATE `creature_template` SET `name` = '怀疑之魂' WHERE `entry` = 372032 AND `name` = 'Skeptic Spirit';
DELETE FROM `creature_template_locale` WHERE `entry` = 372032 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372032, 'zhCN', '怀疑之魂');

-- creature_template: 1 field(s) on key {'entry': '372033'}
UPDATE `creature_template` SET `name` = '考古学家' WHERE `entry` = 372033 AND `name` = 'Archaeologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 372033 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372033, 'zhCN', '考古学家');

-- creature_template: 1 field(s) on key {'entry': '372034'}
UPDATE `creature_template` SET `name` = '已种下种子' WHERE `entry` = 372034 AND `name` = 'Seeds planted';
DELETE FROM `creature_template_locale` WHERE `entry` = 372034 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372034, 'zhCN', '已种下种子');

-- creature_template: 1 field(s) on key {'entry': '372035'}
UPDATE `creature_template` SET `name` = '已消灭被腐化的动物' WHERE `entry` = 372035 AND `name` = 'Corrupted animals eliminated';
DELETE FROM `creature_template_locale` WHERE `entry` = 372035 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372035, 'zhCN', '已消灭被腐化的动物');

-- creature_template: 1 field(s) on key {'entry': '372036'}
UPDATE `creature_template` SET `name` = '食肉植物' WHERE `entry` = 372036 AND `name` = 'Carnivorous plant';
DELETE FROM `creature_template_locale` WHERE `entry` = 372036 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372036, 'zhCN', '食肉植物');

-- creature_template: 1 field(s) on key {'entry': '372037'}
UPDATE `creature_template` SET `name` = '伊斯克瓦的畸变憎恶' WHERE `entry` = 372037 AND `name` = 'Yth\'qwa\'s Misfit Abomination';
DELETE FROM `creature_template_locale` WHERE `entry` = 372037 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372037, 'zhCN', '伊斯克瓦的畸变憎恶');

-- creature_template: 1 field(s) on key {'entry': '372038'}
UPDATE `creature_template` SET `name` = '厄尔基' WHERE `entry` = 372038 AND `name` = 'Erky';
DELETE FROM `creature_template_locale` WHERE `entry` = 372038 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372038, 'zhCN', '厄尔基');

-- creature_template: 1 field(s) on key {'entry': '372039'}
UPDATE `creature_template` SET `name` = '阿扎尔岩跳者' WHERE `entry` = 372039 AND `name` = 'Azzar Craghopper';
DELETE FROM `creature_template_locale` WHERE `entry` = 372039 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372039, 'zhCN', '阿扎尔岩跳者');

-- creature_template: 1 field(s) on key {'entry': '372040'}
UPDATE `creature_template` SET `name` = '阿扎尔嚎叫者' WHERE `entry` = 372040 AND `name` = 'Azzar Howler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372040 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372040, 'zhCN', '阿扎尔嚎叫者');

-- creature_template: 1 field(s) on key {'entry': '372041'}
UPDATE `creature_template` SET `name` = '阿扎尔猛禽' WHERE `entry` = 372041 AND `name` = 'Azzar Swoop';
DELETE FROM `creature_template_locale` WHERE `entry` = 372041 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372041, 'zhCN', '阿扎尔猛禽');

-- creature_template: 1 field(s) on key {'entry': '372042'}
UPDATE `creature_template` SET `name` = '阿扎尔蟾蜍' WHERE `entry` = 372042 AND `name` = 'Azzar Toad';
DELETE FROM `creature_template_locale` WHERE `entry` = 372042 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372042, 'zhCN', '阿扎尔蟾蜍');

-- creature_template: 1 field(s) on key {'entry': '372043'}
UPDATE `creature_template` SET `name` = '被腐化的阿扎尔岩跳者' WHERE `entry` = 372043 AND `name` = 'Corrupted Azzar Craghopper';
DELETE FROM `creature_template_locale` WHERE `entry` = 372043 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372043, 'zhCN', '被腐化的阿扎尔岩跳者');

-- creature_template: 1 field(s) on key {'entry': '372044'}
UPDATE `creature_template` SET `name` = '被腐化的阿扎尔嚎兽' WHERE `entry` = 372044 AND `name` = 'Corrupted Azzar Howler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372044 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372044, 'zhCN', '被腐化的阿扎尔嚎兽');

-- creature_template: 1 field(s) on key {'entry': '372045'}
UPDATE `creature_template` SET `name` = '腐化的阿扎尔迅猛龙' WHERE `entry` = 372045 AND `name` = 'Corrupted Azzar Swoop';
DELETE FROM `creature_template_locale` WHERE `entry` = 372045 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372045, 'zhCN', '腐化的阿扎尔迅猛龙');

-- creature_template: 1 field(s) on key {'entry': '372046'}
UPDATE `creature_template` SET `name` = '被腐化的阿扎尔蟾蜍' WHERE `entry` = 372046 AND `name` = 'Corrupted Azzar Toad';
DELETE FROM `creature_template_locale` WHERE `entry` = 372046 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372046, 'zhCN', '被腐化的阿扎尔蟾蜍');

-- creature_template: 1 field(s) on key {'entry': '372047'}
UPDATE `creature_template` SET `name` = '醉酒的嘉年华游客' WHERE `entry` = 372047 AND `name` = 'Intoxicated Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 372047 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372047, 'zhCN', '醉酒的嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '372048'}
UPDATE `creature_template` SET `name` = '海滩爱好者' WHERE `entry` = 372048 AND `name` = 'Beach Lover';
DELETE FROM `creature_template_locale` WHERE `entry` = 372048 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372048, 'zhCN', '海滩爱好者');

-- creature_template: 1 field(s) on key {'entry': '372049'}
UPDATE `creature_template` SET `name` = '海滩爱好者' WHERE `entry` = 372049 AND `name` = 'Beach Lover';
DELETE FROM `creature_template_locale` WHERE `entry` = 372049 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372049, 'zhCN', '海滩爱好者');

-- creature_template: 1 field(s) on key {'entry': '372050'}
UPDATE `creature_template` SET `name` = '海滩爱好者' WHERE `entry` = 372050 AND `name` = 'Beach Lover';
DELETE FROM `creature_template_locale` WHERE `entry` = 372050 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372050, 'zhCN', '海滩爱好者');

-- creature_template: 1 field(s) on key {'entry': '372051'}
UPDATE `creature_template` SET `name` = '海滩爱好者' WHERE `entry` = 372051 AND `name` = 'Beach Lover';
DELETE FROM `creature_template_locale` WHERE `entry` = 372051 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372051, 'zhCN', '海滩爱好者');

-- creature_template: 1 field(s) on key {'entry': '372054'}
UPDATE `creature_template` SET `name` = '粪蝇' WHERE `entry` = 372054 AND `name` = 'Dung Flies';
DELETE FROM `creature_template_locale` WHERE `entry` = 372054 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372054, 'zhCN', '粪蝇');

-- creature_template: 1 field(s) on key {'entry': '372061'}
UPDATE `creature_template` SET `name` = '过山车螺丝工' WHERE `entry` = 372061 AND `name` = 'Roller Coaster Nut-Tightener';
DELETE FROM `creature_template_locale` WHERE `entry` = 372061 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372061, 'zhCN', '过山车螺丝工');

-- creature_template: 1 field(s) on key {'entry': '372062'}
UPDATE `creature_template` SET `name` = '过山车螺丝工' WHERE `entry` = 372062 AND `name` = 'Roller Coaster Nut-Tightener';
DELETE FROM `creature_template_locale` WHERE `entry` = 372062 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372062, 'zhCN', '过山车螺丝工');

-- creature_template: 1 field(s) on key {'entry': '372063'}
UPDATE `creature_template` SET `name` = '过山车螺丝工' WHERE `entry` = 372063 AND `name` = 'Roller Coaster Nut-Tightener';
DELETE FROM `creature_template_locale` WHERE `entry` = 372063 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372063, 'zhCN', '过山车螺丝工');

-- creature_template: 1 field(s) on key {'entry': '372064'}
UPDATE `creature_template` SET `name` = '过山车螺丝工' WHERE `entry` = 372064 AND `name` = 'Roller Coaster Nut-Tightener';
DELETE FROM `creature_template_locale` WHERE `entry` = 372064 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372064, 'zhCN', '过山车螺丝工');

-- creature_template: 1 field(s) on key {'entry': '372065'}
UPDATE `creature_template` SET `name` = '过山车螺丝工' WHERE `entry` = 372065 AND `name` = 'Roller Coaster Nut-Tightener';
DELETE FROM `creature_template_locale` WHERE `entry` = 372065 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372065, 'zhCN', '过山车螺丝工');

-- creature_template: 1 field(s) on key {'entry': '372072'}
UPDATE `creature_template` SET `name` = '微醺的嘉年华游客' WHERE `entry` = 372072 AND `name` = 'Buzzed Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 372072 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372072, 'zhCN', '微醺的嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '372073'}
UPDATE `creature_template` SET `name` = '微醺的嘉年华游客' WHERE `entry` = 372073 AND `name` = 'Buzzed Faire Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 372073 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372073, 'zhCN', '微醺的嘉年华游客');

-- creature_template: 1 field(s) on key {'entry': '372074'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372074 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372074 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372074, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372075'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372075 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372075 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372075, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372076'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372076 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372076 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372076, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372077'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372077 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372077 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372077, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372078'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372078 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372078 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372078, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372079'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372079 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372079 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372079, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372080'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372080 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372080 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372080, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372081'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372081 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372081 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372081, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372082'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372082 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372082 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372082, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372083'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372083 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372083 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372083, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372084'}
UPDATE `creature_template` SET `name` = '爬行影牙' WHERE `entry` = 372084 AND `name` = 'Skittering Shadowfang';
DELETE FROM `creature_template_locale` WHERE `entry` = 372084 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372084, 'zhCN', '爬行影牙');

-- creature_template: 1 field(s) on key {'entry': '372085'}
UPDATE `creature_template` SET `name` = '影牙雏龙' WHERE `entry` = 372085 AND `name` = 'Shadowfang Hatchling';
DELETE FROM `creature_template_locale` WHERE `entry` = 372085 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372085, 'zhCN', '影牙雏龙');

-- creature_template: 2 field(s) on key {'entry': '372086'}
UPDATE `creature_template` SET `name` = '玛拉克娜拉' WHERE `entry` = 372086 AND `name` = 'Malacnara';
UPDATE `creature_template` SET `subname` = '饥饿的塔兰图拉' WHERE `entry` = 372086 AND `subname` = 'The Starving Tarantula';
DELETE FROM `creature_template_locale` WHERE `entry` = 372086 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (372086, 'zhCN', '玛拉克娜拉', '饥饿的塔兰图拉');

-- creature_template: 1 field(s) on key {'entry': '372088'}
UPDATE `creature_template` SET `name` = '热情的游客' WHERE `entry` = 372088 AND `name` = 'Enthusiastic Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 372088 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372088, 'zhCN', '热情的游客');

-- creature_template: 1 field(s) on key {'entry': '372089'}
UPDATE `creature_template` SET `name` = '热情的游客' WHERE `entry` = 372089 AND `name` = 'Enthusiastic Visitor';
DELETE FROM `creature_template_locale` WHERE `entry` = 372089 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372089, 'zhCN', '热情的游客');

-- creature_template: 1 field(s) on key {'entry': '372090'}
UPDATE `creature_template` SET `name` = '猪' WHERE `entry` = 372090 AND `name` = 'Pig';
DELETE FROM `creature_template_locale` WHERE `entry` = 372090 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372090, 'zhCN', '猪');

-- creature_template: 1 field(s) on key {'entry': '372091'}
UPDATE `creature_template` SET `name` = '马' WHERE `entry` = 372091 AND `name` = 'Horse';
DELETE FROM `creature_template_locale` WHERE `entry` = 372091 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372091, 'zhCN', '马');

-- creature_template: 1 field(s) on key {'entry': '372092'}
UPDATE `creature_template` SET `name` = '小鸟' WHERE `entry` = 372092 AND `name` = 'Bird';
DELETE FROM `creature_template_locale` WHERE `entry` = 372092 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372092, 'zhCN', '小鸟');

-- creature_template: 1 field(s) on key {'entry': '372093'}
UPDATE `creature_template` SET `name` = '狼' WHERE `entry` = 372093 AND `name` = 'Wolf';
DELETE FROM `creature_template_locale` WHERE `entry` = 372093 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372093, 'zhCN', '狼');

-- creature_template: 1 field(s) on key {'entry': '372094'}
UPDATE `creature_template` SET `name` = '艾露恩' WHERE `entry` = 372094 AND `name` = 'Elune';
DELETE FROM `creature_template_locale` WHERE `entry` = 372094 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372094, 'zhCN', '艾露恩');

-- creature_template: 1 field(s) on key {'entry': '372095'}
UPDATE `creature_template` SET `name` = '阿扎尔老鼠' WHERE `entry` = 372095 AND `name` = 'Azzar Rat';
DELETE FROM `creature_template_locale` WHERE `entry` = 372095 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372095, 'zhCN', '阿扎尔老鼠');

-- creature_template: 1 field(s) on key {'entry': '372096'}
UPDATE `creature_template` SET `name` = '阿扎尔蟑螂' WHERE `entry` = 372096 AND `name` = 'Azzar Roach';
DELETE FROM `creature_template_locale` WHERE `entry` = 372096 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372096, 'zhCN', '阿扎尔蟑螂');

-- creature_template: 1 field(s) on key {'entry': '372097'}
UPDATE `creature_template` SET `name` = '阿扎尔蝮蛇' WHERE `entry` = 372097 AND `name` = 'Azzar Moccasin';
DELETE FROM `creature_template_locale` WHERE `entry` = 372097 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372097, 'zhCN', '阿扎尔蝮蛇');

-- creature_template: 1 field(s) on key {'entry': '372098'}
UPDATE `creature_template` SET `name` = '阿扎尔松鼠' WHERE `entry` = 372098 AND `name` = 'Azzar Squirrel';
DELETE FROM `creature_template_locale` WHERE `entry` = 372098 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372098, 'zhCN', '阿扎尔松鼠');

-- creature_template: 1 field(s) on key {'entry': '372099'}
UPDATE `creature_template` SET `name` = '阿扎尔鹦鹉' WHERE `entry` = 372099 AND `name` = 'Azzar Parrot';
DELETE FROM `creature_template_locale` WHERE `entry` = 372099 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372099, 'zhCN', '阿扎尔鹦鹉');

-- creature_template: 1 field(s) on key {'entry': '372100'}
UPDATE `creature_template` SET `name` = '阿扎尔蜘蛛幼崽' WHERE `entry` = 372100 AND `name` = 'Azzar Spiderling';
DELETE FROM `creature_template_locale` WHERE `entry` = 372100 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372100, 'zhCN', '阿扎尔蜘蛛幼崽');

-- creature_template: 1 field(s) on key {'entry': '372101'}
UPDATE `creature_template` SET `name` = '阿扎尔浣熊' WHERE `entry` = 372101 AND `name` = 'Azzar Raccoon';
DELETE FROM `creature_template_locale` WHERE `entry` = 372101 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372101, 'zhCN', '阿扎尔浣熊');

-- creature_template: 1 field(s) on key {'entry': '372104'}
UPDATE `creature_template` SET `name` = '阿扎尔蛇' WHERE `entry` = 372104 AND `name` = 'Azzar Snake';
DELETE FROM `creature_template_locale` WHERE `entry` = 372104 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372104, 'zhCN', '阿扎尔蛇');

-- creature_template: 1 field(s) on key {'entry': '372105'}
UPDATE `creature_template` SET `name` = '过山车螺丝工' WHERE `entry` = 372105 AND `name` = 'Roller Coaster Nut-Tightener';
DELETE FROM `creature_template_locale` WHERE `entry` = 372105 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372105, 'zhCN', '过山车螺丝工');

-- creature_template: 1 field(s) on key {'entry': '372114'}
UPDATE `creature_template` SET `name` = '塞格' WHERE `entry` = 372114 AND `name` = 'Sayge';
DELETE FROM `creature_template_locale` WHERE `entry` = 372114 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372114, 'zhCN', '塞格');

-- creature_template: 1 field(s) on key {'entry': '372115'}
UPDATE `creature_template` SET `name` = '觉醒的暴怒守护者' WHERE `entry` = 372115 AND `name` = 'Awakened Wrathful Guardian';
DELETE FROM `creature_template_locale` WHERE `entry` = 372115 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372115, 'zhCN', '觉醒的暴怒守护者');

-- creature_template: 1 field(s) on key {'entry': '372119'}
UPDATE `creature_template` SET `name` = '被蛛网缠住的集市游客' WHERE `entry` = 372119 AND `name` = 'Webbed Faire-goer';
DELETE FROM `creature_template_locale` WHERE `entry` = 372119 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372119, 'zhCN', '被蛛网缠住的集市游客');

-- creature_template: 1 field(s) on key {'entry': '372120'}
UPDATE `creature_template` SET `name` = '泥浆软泥怪' WHERE `entry` = 372120 AND `name` = 'Mud Slime';
DELETE FROM `creature_template_locale` WHERE `entry` = 372120 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372120, 'zhCN', '泥浆软泥怪');

-- creature_template: 1 field(s) on key {'entry': '372121'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 372121 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 372121 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372121, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '372122'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 372122 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 372122 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372122, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '372124'}
UPDATE `creature_template` SET `name` = '海滩爱好者' WHERE `entry` = 372124 AND `name` = 'Beach Lover';
DELETE FROM `creature_template_locale` WHERE `entry` = 372124 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372124, 'zhCN', '海滩爱好者');

-- creature_template: 1 field(s) on key {'entry': '372125'}
UPDATE `creature_template` SET `name` = '海滩爱好者' WHERE `entry` = 372125 AND `name` = 'Beach Lover';
DELETE FROM `creature_template_locale` WHERE `entry` = 372125 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372125, 'zhCN', '海滩爱好者');

-- creature_template: 1 field(s) on key {'entry': '372128'}
UPDATE `creature_template` SET `name` = '好奇的贝尔莫' WHERE `entry` = 372128 AND `name` = 'Bearmo the Curious';
DELETE FROM `creature_template_locale` WHERE `entry` = 372128 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372128, 'zhCN', '好奇的贝尔莫');

-- creature_template: 1 field(s) on key {'entry': '372162'}
UPDATE `creature_template` SET `name` = '阿扎尔猛禽' WHERE `entry` = 372162 AND `name` = 'Azzar Swoop';
DELETE FROM `creature_template_locale` WHERE `entry` = 372162 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372162, 'zhCN', '阿扎尔猛禽');

-- creature_template: 1 field(s) on key {'entry': '372163'}
UPDATE `creature_template` SET `name` = '暗月马戏团守卫' WHERE `entry` = 372163 AND `name` = 'Azzar Faire Guard';
DELETE FROM `creature_template_locale` WHERE `entry` = 372163 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372163, 'zhCN', '暗月马戏团守卫');

-- creature_template: 1 field(s) on key {'entry': '372164'}
UPDATE `creature_template` SET `name` = '品酒师' WHERE `entry` = 372164 AND `name` = 'Sommelier';
DELETE FROM `creature_template_locale` WHERE `entry` = 372164 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372164, 'zhCN', '品酒师');

-- creature_template: 1 field(s) on key {'entry': '372165'}
UPDATE `creature_template` SET `name` = '品酒师' WHERE `entry` = 372165 AND `name` = 'Sommelier';
DELETE FROM `creature_template_locale` WHERE `entry` = 372165 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372165, 'zhCN', '品酒师');

-- creature_template: 1 field(s) on key {'entry': '372166'}
UPDATE `creature_template` SET `name` = '醉酒的狂欢者' WHERE `entry` = 372166 AND `name` = 'Drunken Reveler';
DELETE FROM `creature_template_locale` WHERE `entry` = 372166 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372166, 'zhCN', '醉酒的狂欢者');

-- creature_template: 1 field(s) on key {'entry': '372168'}
UPDATE `creature_template` SET `name` = '暗月马戏团守卫' WHERE `entry` = 372168 AND `name` = 'Azzar Faire Guard';
DELETE FROM `creature_template_locale` WHERE `entry` = 372168 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372168, 'zhCN', '暗月马戏团守卫');

-- creature_template: 1 field(s) on key {'entry': '372169'}
UPDATE `creature_template` SET `name` = '凶恶的老鼠' WHERE `entry` = 372169 AND `name` = 'Vicious Rat';
DELETE FROM `creature_template_locale` WHERE `entry` = 372169 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372169, 'zhCN', '凶恶的老鼠');

-- creature_template: 1 field(s) on key {'entry': '372175'}
UPDATE `creature_template` SET `name` = '塞尔玛' WHERE `entry` = 372175 AND `name` = 'Selma';
DELETE FROM `creature_template_locale` WHERE `entry` = 372175 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372175, 'zhCN', '塞尔玛');

-- creature_template: 1 field(s) on key {'entry': '372176'}
UPDATE `creature_template` SET `name` = '阿玛迪斯' WHERE `entry` = 372176 AND `name` = 'Amadeus';
DELETE FROM `creature_template_locale` WHERE `entry` = 372176 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372176, 'zhCN', '阿玛迪斯');

-- creature_template: 2 field(s) on key {'entry': '372177'}
UPDATE `creature_template` SET `name` = '基拉格' WHERE `entry` = 372177 AND `name` = 'Kilag';
UPDATE `creature_template` SET `subname` = '薇克西的学徒' WHERE `entry` = 372177 AND `subname` = 'Wixie\'s Pupil';
DELETE FROM `creature_template_locale` WHERE `entry` = 372177 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (372177, 'zhCN', '基拉格', '薇克西的学徒');

-- creature_template: 1 field(s) on key {'entry': '372179'}
UPDATE `creature_template` SET `name` = '已送达清凉水瓶' WHERE `entry` = 372179 AND `name` = 'Refreshing Water Delivered';
DELETE FROM `creature_template_locale` WHERE `entry` = 372179 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372179, 'zhCN', '已送达清凉水瓶');

-- creature_template: 1 field(s) on key {'entry': '372180'}
UPDATE `creature_template` SET `name` = '布丽达' WHERE `entry` = 372180 AND `name` = 'Bridda';
DELETE FROM `creature_template_locale` WHERE `entry` = 372180 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372180, 'zhCN', '布丽达');

-- creature_template: 2 field(s) on key {'entry': '372790'}
UPDATE `creature_template` SET `name` = '希米尔' WHERE `entry` = 372790 AND `name` = 'Hymir';
UPDATE `creature_template` SET `subname` = '长者' WHERE `entry` = 372790 AND `subname` = 'the Old';
DELETE FROM `creature_template_locale` WHERE `entry` = 372790 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (372790, 'zhCN', '希米尔', '长者');

-- creature_template: 1 field(s) on key {'entry': '372792'}
UPDATE `creature_template` SET `name` = '茧壳残骸' WHERE `entry` = 372792 AND `name` = 'Cocoon Remains';
DELETE FROM `creature_template_locale` WHERE `entry` = 372792 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372792, 'zhCN', '茧壳残骸');

-- creature_template: 1 field(s) on key {'entry': '372793'}
UPDATE `creature_template` SET `name` = '获救的集市游客' WHERE `entry` = 372793 AND `name` = 'Rescued Faire-goer';
DELETE FROM `creature_template_locale` WHERE `entry` = 372793 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372793, 'zhCN', '获救的集市游客');

-- creature_template: 1 field(s) on key {'entry': '372794'}
UPDATE `creature_template` SET `name` = '老雷利克斯' WHERE `entry` = 372794 AND `name` = 'Old Reelix';
DELETE FROM `creature_template_locale` WHERE `entry` = 372794 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372794, 'zhCN', '老雷利克斯');

-- creature_template: 2 field(s) on key {'entry': '372795'}
UPDATE `creature_template` SET `name` = '克拉克尔' WHERE `entry` = 372795 AND `name` = 'Krakkle';
UPDATE `creature_template` SET `subname` = '派对破坏者' WHERE `entry` = 372795 AND `subname` = 'Party Crasher';
DELETE FROM `creature_template_locale` WHERE `entry` = 372795 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (372795, 'zhCN', '克拉克尔', '派对破坏者');

-- creature_template: 1 field(s) on key {'entry': '372796'}
UPDATE `creature_template` SET `name` = '倒霉的集市游客' WHERE `entry` = 372796 AND `name` = 'Unlucky Faire-goer';
DELETE FROM `creature_template_locale` WHERE `entry` = 372796 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372796, 'zhCN', '倒霉的集市游客');

-- creature_template: 1 field(s) on key {'entry': '372797'}
UPDATE `creature_template` SET `name` = '倒霉的集市游客' WHERE `entry` = 372797 AND `name` = 'Unlucky Faire-goer';
DELETE FROM `creature_template_locale` WHERE `entry` = 372797 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372797, 'zhCN', '倒霉的集市游客');

-- creature_template: 1 field(s) on key {'entry': '372798'}
UPDATE `creature_template` SET `name` = '倒霉的集市游客' WHERE `entry` = 372798 AND `name` = 'Unlucky Faire-goer';
DELETE FROM `creature_template_locale` WHERE `entry` = 372798 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (372798, 'zhCN', '倒霉的集市游客');

-- creature_template: 1 field(s) on key {'entry': '373386'}
UPDATE `creature_template` SET `name` = '蘑菇蜕变体' WHERE `entry` = 373386 AND `name` = 'Mushroomorphosis';
DELETE FROM `creature_template_locale` WHERE `entry` = 373386 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (373386, 'zhCN', '蘑菇蜕变体');

-- creature_template: 1 field(s) on key {'entry': '379183'}
UPDATE `creature_template` SET `name` = '光明水晶' WHERE `entry` = 379183 AND `name` = 'Light Crystal';
DELETE FROM `creature_template_locale` WHERE `entry` = 379183 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (379183, 'zhCN', '光明水晶');

-- creature_template: 1 field(s) on key {'entry': '379403'}
UPDATE `creature_template` SET `name` = '催眠效果' WHERE `entry` = 379403 AND `name` = 'Hypnagogic effect';
DELETE FROM `creature_template_locale` WHERE `entry` = 379403 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (379403, 'zhCN', '催眠效果');

-- creature_template: 1 field(s) on key {'entry': '99508'}
UPDATE `creature_template` SET `name` = '魔能机甲' WHERE `entry` = 99508 AND `name` = 'Fel Reaver';
DELETE FROM `creature_template_locale` WHERE `entry` = 99508 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99508, 'zhCN', '魔能机甲');

-- creature_template: 1 field(s) on key {'entry': '99509'}
UPDATE `creature_template` SET `name` = '弹幕破坏者机甲' WHERE `entry` = 99509 AND `name` = 'Bullet Romper Mecha';
DELETE FROM `creature_template_locale` WHERE `entry` = 99509 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99509, 'zhCN', '弹幕破坏者机甲');

-- creature_template: 1 field(s) on key {'entry': '99514'}
UPDATE `creature_template` SET `name` = '暴怒的邪能毁灭者' WHERE `entry` = 99514 AND `name` = 'Wrathful Fel Reaver';
DELETE FROM `creature_template_locale` WHERE `entry` = 99514 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99514, 'zhCN', '暴怒的邪能毁灭者');

-- creature_template: 1 field(s) on key {'entry': '99517'}
UPDATE `creature_template` SET `name` = '弹幕破坏者吸收爆炸' WHERE `entry` = 99517 AND `name` = 'Bullet Romper Soak Explosion';
DELETE FROM `creature_template_locale` WHERE `entry` = 99517 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99517, 'zhCN', '弹幕破坏者吸收爆炸');

-- creature_template: 1 field(s) on key {'entry': '99518'}
UPDATE `creature_template` SET `name` = '弹幕破坏者机甲' WHERE `entry` = 99518 AND `name` = 'Bullet Romper Mecha';
DELETE FROM `creature_template_locale` WHERE `entry` = 99518 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99518, 'zhCN', '弹幕破坏者机甲');

-- creature_template: 1 field(s) on key {'entry': '99520'}
UPDATE `creature_template` SET `name` = '邪能之柱' WHERE `entry` = 99520 AND `name` = 'Fel Pillar';
DELETE FROM `creature_template_locale` WHERE `entry` = 99520 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99520, 'zhCN', '邪能之柱');

-- creature_template: 1 field(s) on key {'entry': '99521'}
UPDATE `creature_template` SET `name` = '弹幕破坏者火焰激光' WHERE `entry` = 99521 AND `name` = 'Bullet Romper Fire Laser';
DELETE FROM `creature_template_locale` WHERE `entry` = 99521 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99521, 'zhCN', '弹幕破坏者火焰激光');

-- creature_template: 1 field(s) on key {'entry': '99522'}
UPDATE `creature_template` SET `name` = '弹幕破坏者火焰中心' WHERE `entry` = 99522 AND `name` = 'Bullet Romper Fire Center';
DELETE FROM `creature_template_locale` WHERE `entry` = 99522 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99522, 'zhCN', '弹幕破坏者火焰中心');

-- creature_template: 1 field(s) on key {'entry': '99524'}
UPDATE `creature_template` SET `name` = '虚空天空效果' WHERE `entry` = 99524 AND `name` = 'Void Sky Visual';
DELETE FROM `creature_template_locale` WHERE `entry` = 99524 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99524, 'zhCN', '虚空天空效果');

-- creature_template: 1 field(s) on key {'entry': '99525'}
UPDATE `creature_template` SET `name` = '虚空之眼' WHERE `entry` = 99525 AND `name` = 'Void eye';
DELETE FROM `creature_template_locale` WHERE `entry` = 99525 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99525, 'zhCN', '虚空之眼');

-- creature_template: 1 field(s) on key {'entry': '99526'}
UPDATE `creature_template` SET `name` = '虚空触须' WHERE `entry` = 99526 AND `name` = 'Void tentacle';
DELETE FROM `creature_template_locale` WHERE `entry` = 99526 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99526, 'zhCN', '虚空触须');

-- creature_template: 1 field(s) on key {'entry': '99527'}
UPDATE `creature_template` SET `name` = '虚空波' WHERE `entry` = 99527 AND `name` = 'Void Wave';
DELETE FROM `creature_template_locale` WHERE `entry` = 99527 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99527, 'zhCN', '虚空波');

-- creature_template: 1 field(s) on key {'entry': '99528'}
UPDATE `creature_template` SET `name` = '虚空生物' WHERE `entry` = 99528 AND `name` = 'Void Mob';
DELETE FROM `creature_template_locale` WHERE `entry` = 99528 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99528, 'zhCN', '虚空生物');

-- creature_template: 1 field(s) on key {'entry': '99529'}
UPDATE `creature_template` SET `name` = '重力锚定服' WHERE `entry` = 99529 AND `name` = 'Gravitational Anchoring Suit';
DELETE FROM `creature_template_locale` WHERE `entry` = 99529 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99529, 'zhCN', '重力锚定服');

-- creature_template: 1 field(s) on key {'entry': '99530'}
UPDATE `creature_template` SET `name` = '火炮' WHERE `entry` = 99530 AND `name` = 'Cannon';
DELETE FROM `creature_template_locale` WHERE `entry` = 99530 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99530, 'zhCN', '火炮');

-- creature_template: 1 field(s) on key {'entry': '99531'}
UPDATE `creature_template` SET `name` = '鸭子' WHERE `entry` = 99531 AND `name` = 'Duck';
DELETE FROM `creature_template_locale` WHERE `entry` = 99531 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99531, 'zhCN', '鸭子');

-- creature_template: 1 field(s) on key {'entry': '99532'}
UPDATE `creature_template` SET `name` = '塔克' WHERE `entry` = 99532 AND `name` = 'Takk';
DELETE FROM `creature_template_locale` WHERE `entry` = 99532 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99532, 'zhCN', '塔克');

-- creature_template: 1 field(s) on key {'entry': '99534'}
UPDATE `creature_template` SET `name` = '鸭子事件灌木丛' WHERE `entry` = 99534 AND `name` = 'Duck Event Bush';
DELETE FROM `creature_template_locale` WHERE `entry` = 99534 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99534, 'zhCN', '鸭子事件灌木丛');

-- creature_template: 1 field(s) on key {'entry': '99535'}
UPDATE `creature_template` SET `name` = '鸭子事件灌木丛' WHERE `entry` = 99535 AND `name` = 'Duck Event Bush';
DELETE FROM `creature_template_locale` WHERE `entry` = 99535 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99535, 'zhCN', '鸭子事件灌木丛');

-- creature_template: 1 field(s) on key {'entry': '99536'}
UPDATE `creature_template` SET `name` = '鸭子事件灌木丛' WHERE `entry` = 99536 AND `name` = 'Duck Event Bush';
DELETE FROM `creature_template_locale` WHERE `entry` = 99536 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99536, 'zhCN', '鸭子事件灌木丛');

-- creature_template: 1 field(s) on key {'entry': '99537'}
UPDATE `creature_template` SET `name` = '鸭子事件灌木丛' WHERE `entry` = 99537 AND `name` = 'Duck Event Bush';
DELETE FROM `creature_template_locale` WHERE `entry` = 99537 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99537, 'zhCN', '鸭子事件灌木丛');

-- creature_template: 1 field(s) on key {'entry': '99538'}
UPDATE `creature_template` SET `name` = '鸭子事件灌木丛' WHERE `entry` = 99538 AND `name` = 'Duck Event Bush';
DELETE FROM `creature_template_locale` WHERE `entry` = 99538 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99538, 'zhCN', '鸭子事件灌木丛');

-- creature_template: 1 field(s) on key {'entry': '99546'}
UPDATE `creature_template` SET `name` = '小青蛙' WHERE `entry` = 99546 AND `name` = 'Frog';
DELETE FROM `creature_template_locale` WHERE `entry` = 99546 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99546, 'zhCN', '小青蛙');

-- creature_template: 1 field(s) on key {'entry': '99547'}
UPDATE `creature_template` SET `name` = '鸭子' WHERE `entry` = 99547 AND `name` = 'Duck';
DELETE FROM `creature_template_locale` WHERE `entry` = 99547 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99547, 'zhCN', '鸭子');

-- creature_template: 1 field(s) on key {'entry': '99548'}
UPDATE `creature_template` SET `name` = '裸熊' WHERE `entry` = 99548 AND `name` = 'Bare Bear';
DELETE FROM `creature_template_locale` WHERE `entry` = 99548 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99548, 'zhCN', '裸熊');

-- creature_template: 1 field(s) on key {'entry': '99549'}
UPDATE `creature_template` SET `name` = '炸弹' WHERE `entry` = 99549 AND `name` = 'Bomb';
DELETE FROM `creature_template_locale` WHERE `entry` = 99549 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99549, 'zhCN', '炸弹');

-- creature_template: 1 field(s) on key {'entry': '99550'}
UPDATE `creature_template` SET `name` = '载具竞速' WHERE `entry` = 99550 AND `name` = 'Vehicle Race';
DELETE FROM `creature_template_locale` WHERE `entry` = 99550 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99550, 'zhCN', '载具竞速');

-- creature_template: 1 field(s) on key {'entry': '99551'}
UPDATE `creature_template` SET `name` = '载具竞速' WHERE `entry` = 99551 AND `name` = 'Tentacle Void Visual';
DELETE FROM `creature_template_locale` WHERE `entry` = 99551 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99551, 'zhCN', '载具竞速');

-- creature_template: 1 field(s) on key {'entry': '99554'}
UPDATE `creature_template` SET `name` = '竞速事件控制器' WHERE `entry` = 99554 AND `name` = 'Race Event Controller';
DELETE FROM `creature_template_locale` WHERE `entry` = 99554 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99554, 'zhCN', '竞速事件控制器');

-- creature_template: 1 field(s) on key {'entry': '99555'}
UPDATE `creature_template` SET `name` = '小游戏盒子' WHERE `entry` = 99555 AND `name` = 'Minigame Box';
DELETE FROM `creature_template_locale` WHERE `entry` = 99555 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99555, 'zhCN', '小游戏盒子');

-- creature_template: 1 field(s) on key {'entry': '99560'}
UPDATE `creature_template` SET `name` = '虚空之眼' WHERE `entry` = 99560 AND `name` = 'Eye void';
DELETE FROM `creature_template_locale` WHERE `entry` = 99560 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99560, 'zhCN', '虚空之眼');

-- creature_template: 1 field(s) on key {'entry': '99564'}
UPDATE `creature_template` SET `name` = '虚空落石' WHERE `entry` = 99564 AND `name` = 'Void Falling Rocks';
DELETE FROM `creature_template_locale` WHERE `entry` = 99564 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99564, 'zhCN', '虚空落石');

-- creature_template: 1 field(s) on key {'entry': '99575'}
UPDATE `creature_template` SET `name` = '焦油池' WHERE `entry` = 99575 AND `name` = 'Pool of Tar';
DELETE FROM `creature_template_locale` WHERE `entry` = 99575 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99575, 'zhCN', '焦油池');

-- creature_template: 1 field(s) on key {'entry': '99576'}
UPDATE `creature_template` SET `name` = '竞速硬币' WHERE `entry` = 99576 AND `name` = 'Race Coin';
DELETE FROM `creature_template_locale` WHERE `entry` = 99576 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99576, 'zhCN', '竞速硬币');

-- creature_template: 1 field(s) on key {'entry': '99577'}
UPDATE `creature_template` SET `name` = '背后炸弹' WHERE `entry` = 99577 AND `name` = 'Back Bomb';
DELETE FROM `creature_template_locale` WHERE `entry` = 99577 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99577, 'zhCN', '背后炸弹');

-- creature_template: 1 field(s) on key {'entry': '99579'}
UPDATE `creature_template` SET `name` = '大型导弹' WHERE `entry` = 99579 AND `name` = 'Big Missile';
DELETE FROM `creature_template_locale` WHERE `entry` = 99579 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99579, 'zhCN', '大型导弹');

-- creature_template: 1 field(s) on key {'entry': '99592'}
UPDATE `creature_template` SET `name` = '跑酷：检查点' WHERE `entry` = 99592 AND `name` = 'Parkour: CheckPoint';
DELETE FROM `creature_template_locale` WHERE `entry` = 99592 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99592, 'zhCN', '跑酷：检查点');

-- creature_template: 1 field(s) on key {'entry': '99593'}
UPDATE `creature_template` SET `name` = '跑酷：终点' WHERE `entry` = 99593 AND `name` = 'Parkour: Goal';
DELETE FROM `creature_template_locale` WHERE `entry` = 99593 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99593, 'zhCN', '跑酷：终点');

-- creature_template: 2 field(s) on key {'entry': '99608'}
UPDATE `creature_template` SET `name` = '觉醒的暴怒守护者' WHERE `entry` = 99608 AND `name` = 'Awakened Wrathful Guardian';
UPDATE `creature_template` SET `subname` = '火焰地面触发器' WHERE `entry` = 99608 AND `subname` = 'Trigger Fire Floor';
DELETE FROM `creature_template_locale` WHERE `entry` = 99608 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (99608, 'zhCN', '觉醒的暴怒守护者', '火焰地面触发器');

-- creature_template: 2 field(s) on key {'entry': '99610'}
UPDATE `creature_template` SET `name` = '火元素' WHERE `entry` = 99610 AND `name` = 'Fire Elemental';
UPDATE `creature_template` SET `subname` = '觉醒的暴怒守护者' WHERE `entry` = 99610 AND `subname` = 'Awakened Wrathful Guardian';
DELETE FROM `creature_template_locale` WHERE `entry` = 99610 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `Title`) VALUES (99610, 'zhCN', '火元素', '觉醒的暴怒守护者');

-- creature_template: 1 field(s) on key {'entry': '99640'}
UPDATE `creature_template` SET `name` = '贝儿' WHERE `entry` = 99640 AND `name` = 'Belle';
DELETE FROM `creature_template_locale` WHERE `entry` = 99640 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99640, 'zhCN', '贝儿');

-- creature_template: 1 field(s) on key {'entry': '99652'}
UPDATE `creature_template` SET `name` = '传送门' WHERE `entry` = 99652 AND `name` = 'Portal';
DELETE FROM `creature_template_locale` WHERE `entry` = 99652 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99652, 'zhCN', '传送门');

-- creature_template: 1 field(s) on key {'entry': '99677'}
UPDATE `creature_template` SET `name` = '旺卡食物' WHERE `entry` = 99677 AND `name` = 'Wonka Food';
DELETE FROM `creature_template_locale` WHERE `entry` = 99677 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99677, 'zhCN', '旺卡食物');

-- creature_template: 1 field(s) on key {'entry': '99678'}
UPDATE `creature_template` SET `name` = '掠食者' WHERE `entry` = 99678 AND `name` = 'Depredator';
DELETE FROM `creature_template_locale` WHERE `entry` = 99678 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99678, 'zhCN', '掠食者');

-- creature_template: 1 field(s) on key {'entry': '99679'}
UPDATE `creature_template` SET `name` = '木桶' WHERE `entry` = 99679 AND `name` = 'Barrel';
DELETE FROM `creature_template_locale` WHERE `entry` = 99679 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99679, 'zhCN', '木桶');

-- creature_template: 1 field(s) on key {'entry': '99710'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 99710 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 99710 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99710, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '99711'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 99711 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 99711 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99711, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '99715'}
UPDATE `creature_template` SET `name` = '诺格弗格药剂师' WHERE `entry` = 99715 AND `name` = 'Noggenfogger Mycologist';
DELETE FROM `creature_template_locale` WHERE `entry` = 99715 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99715, 'zhCN', '诺格弗格药剂师');

-- creature_template: 1 field(s) on key {'entry': '99730'}
UPDATE `creature_template` SET `name` = '奥托·旺卡' WHERE `entry` = 99730 AND `name` = 'Otto Wonka';
DELETE FROM `creature_template_locale` WHERE `entry` = 99730 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99730, 'zhCN', '奥托·旺卡');

-- creature_template: 1 field(s) on key {'entry': '99734'}
UPDATE `creature_template` SET `name` = '旺卡游戏' WHERE `entry` = 99734 AND `name` = 'Wonka Game';
DELETE FROM `creature_template_locale` WHERE `entry` = 99734 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99734, 'zhCN', '旺卡游戏');

-- creature_template: 1 field(s) on key {'entry': '99735'}
UPDATE `creature_template` SET `name` = '布莱恩·铜须' WHERE `entry` = 99735 AND `name` = 'Brann Bronzebeard';
DELETE FROM `creature_template_locale` WHERE `entry` = 99735 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99735, 'zhCN', '布莱恩·铜须');

-- creature_template: 1 field(s) on key {'entry': '99741'}
UPDATE `creature_template` SET `name` = '黄色旺卡坐骑' WHERE `entry` = 99741 AND `name` = 'Yellow Wonka Mount';
DELETE FROM `creature_template_locale` WHERE `entry` = 99741 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99741, 'zhCN', '黄色旺卡坐骑');

-- creature_template: 1 field(s) on key {'entry': '99742'}
UPDATE `creature_template` SET `name` = '绿色旺卡坐骑' WHERE `entry` = 99742 AND `name` = 'Green Wonka Mount';
DELETE FROM `creature_template_locale` WHERE `entry` = 99742 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99742, 'zhCN', '绿色旺卡坐骑');

-- creature_template: 1 field(s) on key {'entry': '99743'}
UPDATE `creature_template` SET `name` = '橙色旺卡坐骑' WHERE `entry` = 99743 AND `name` = 'Orange Wonka Mount';
DELETE FROM `creature_template_locale` WHERE `entry` = 99743 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99743, 'zhCN', '橙色旺卡坐骑');

-- creature_template: 1 field(s) on key {'entry': '99744'}
UPDATE `creature_template` SET `name` = '紫色旺卡坐骑' WHERE `entry` = 99744 AND `name` = 'Purple Wonka Mount';
DELETE FROM `creature_template_locale` WHERE `entry` = 99744 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99744, 'zhCN', '紫色旺卡坐骑');

-- creature_template: 1 field(s) on key {'entry': '99745'}
UPDATE `creature_template` SET `name` = '蓝色旺卡坐骑' WHERE `entry` = 99745 AND `name` = 'Blue Wonka Mount';
DELETE FROM `creature_template_locale` WHERE `entry` = 99745 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99745, 'zhCN', '蓝色旺卡坐骑');

-- creature_template: 1 field(s) on key {'entry': '99749'}
UPDATE `creature_template` SET `name` = '旺卡' WHERE `entry` = 99749 AND `name` = 'Wonka';
DELETE FROM `creature_template_locale` WHERE `entry` = 99749 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99749, 'zhCN', '旺卡');

-- creature_template: 1 field(s) on key {'entry': '99751'}
UPDATE `creature_template` SET `name` = '手榴弹' WHERE `entry` = 99751 AND `name` = 'Hand grenade';
DELETE FROM `creature_template_locale` WHERE `entry` = 99751 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99751, 'zhCN', '手榴弹');

-- creature_template: 1 field(s) on key {'entry': '99752'}
UPDATE `creature_template` SET `name` = '旺卡蛋' WHERE `entry` = 99752 AND `name` = 'Wonka Egg';
DELETE FROM `creature_template_locale` WHERE `entry` = 99752 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99752, 'zhCN', '旺卡蛋');

-- creature_template: 1 field(s) on key {'entry': '99754'}
UPDATE `creature_template` SET `name` = '植物' WHERE `entry` = 99754 AND `name` = 'Plant';
DELETE FROM `creature_template_locale` WHERE `entry` = 99754 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99754, 'zhCN', '植物');

-- creature_template: 1 field(s) on key {'entry': '99755'}
UPDATE `creature_template` SET `name` = '风暴' WHERE `entry` = 99755 AND `name` = 'Storm';
DELETE FROM `creature_template_locale` WHERE `entry` = 99755 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99755, 'zhCN', '风暴');

-- creature_template: 1 field(s) on key {'entry': '99756'}
UPDATE `creature_template` SET `name` = '风暴' WHERE `entry` = 99756 AND `name` = 'Storm';
DELETE FROM `creature_template_locale` WHERE `entry` = 99756 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99756, 'zhCN', '风暴');

-- creature_template: 1 field(s) on key {'entry': '99757'}
UPDATE `creature_template` SET `name` = '吞噬旺卡' WHERE `entry` = 99757 AND `name` = 'Devourawonkas';
DELETE FROM `creature_template_locale` WHERE `entry` = 99757 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99757, 'zhCN', '吞噬旺卡');

-- creature_template: 1 field(s) on key {'entry': '99758'}
UPDATE `creature_template` SET `name` = '虚空尖刺' WHERE `entry` = 99758 AND `name` = 'Void Spike';
DELETE FROM `creature_template_locale` WHERE `entry` = 99758 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99758, 'zhCN', '虚空尖刺');

-- creature_template: 1 field(s) on key {'entry': '99763'}
UPDATE `creature_template` SET `name` = '漩涡变形' WHERE `entry` = 99763 AND `name` = 'Vortex Transform';
DELETE FROM `creature_template_locale` WHERE `entry` = 99763 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99763, 'zhCN', '漩涡变形');

-- creature_template: 1 field(s) on key {'entry': '99764'}
UPDATE `creature_template` SET `name` = '天界蛇' WHERE `entry` = 99764 AND `name` = 'Celestial Serpent';
DELETE FROM `creature_template_locale` WHERE `entry` = 99764 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99764, 'zhCN', '天界蛇');

-- creature_template: 1 field(s) on key {'entry': '99775'}
UPDATE `creature_template` SET `name` = '漩涡 - 视觉辅助' WHERE `entry` = 99775 AND `name` = 'Vortex - Visual Helper';
DELETE FROM `creature_template_locale` WHERE `entry` = 99775 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99775, 'zhCN', '漩涡 - 视觉辅助');

-- creature_template: 1 field(s) on key {'entry': '99778'}
UPDATE `creature_template` SET `name` = '漩涡 - 辅助' WHERE `entry` = 99778 AND `name` = 'Vortex - Helper';
DELETE FROM `creature_template_locale` WHERE `entry` = 99778 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (99778, 'zhCN', '漩涡 - 辅助');

-- creature_template: 1 field(s) on key {'entry': '9997102'}
UPDATE `creature_template` SET `name` = '已使用阿扎尔集市传送门' WHERE `entry` = 9997102 AND `name` = 'Azzar Faire Portal Used';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997102 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997102, 'zhCN', '已使用阿扎尔集市传送门');

-- creature_template: 1 field(s) on key {'entry': '9997103'}
UPDATE `creature_template` SET `name` = '已扫描' WHERE `entry` = 9997103 AND `name` = 'Scanned';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997103 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997103, 'zhCN', '已扫描');

-- creature_template: 1 field(s) on key {'entry': '9997600'}
UPDATE `creature_template` SET `name` = '吞火者' WHERE `entry` = 9997600 AND `name` = 'Fire Eater';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997600 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997600, 'zhCN', '吞火者');

-- creature_template: 1 field(s) on key {'entry': '9997601'}
UPDATE `creature_template` SET `name` = '吞火者' WHERE `entry` = 9997601 AND `name` = 'Fire Eater';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997601 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997601, 'zhCN', '吞火者');

-- creature_template: 1 field(s) on key {'entry': '9997602'}
UPDATE `creature_template` SET `name` = '吞火者' WHERE `entry` = 9997602 AND `name` = 'Fire Eater';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997602 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997602, 'zhCN', '吞火者');

-- creature_template: 1 field(s) on key {'entry': '9997603'}
UPDATE `creature_template` SET `name` = '暗月马戏团助手' WHERE `entry` = 9997603 AND `name` = 'Azzar Faire Assistant';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997603 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997603, 'zhCN', '暗月马戏团助手');

-- creature_template: 1 field(s) on key {'entry': '9997796'}
UPDATE `creature_template` SET `name` = '深海龟' WHERE `entry` = 9997796 AND `name` = 'Deep Sea Turtle';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997796 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997796, 'zhCN', '深海龟');

-- creature_template: 1 field(s) on key {'entry': '9997810'}
UPDATE `creature_template` SET `name` = '阿扎尔集市传送门' WHERE `entry` = 9997810 AND `name` = 'Azzar Faire Portal';
DELETE FROM `creature_template_locale` WHERE `entry` = 9997810 AND `locale` = 'zhCN';
INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`) VALUES (9997810, 'zhCN', '阿扎尔集市传送门');

-- creature_text: 1 field(s) on key {'CreatureID': '371902', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '别动……' WHERE `CreatureID` = 371902 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Don\'t move...';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371902 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371902, 0, 0, 'zhCN', '别动……');

-- creature_text: 1 field(s) on key {'CreatureID': '371910', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '哈！来得正是时候。把它滚到吧台后面，接下来交给我。' WHERE `CreatureID` = 371910 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Ha! Right on time. Roll it behind the bar, I\'ll take it from here.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371910 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371910, 0, 0, 'zhCN', '哈！来得正是时候。把它滚到吧台后面，接下来交给我。');

-- creature_text: 1 field(s) on key {'CreatureID': '371911', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '它动起来了！亲爱的，让它一直滚过金环，否则它就会失去动力。' WHERE `CreatureID` = 371911 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'There she goes! Keep her rolling over the golden rings, sweetheart, or she\'ll run out of steam.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371911 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371911, 0, 0, 'zhCN', '它动起来了！亲爱的，让它一直滚过金环，否则它就会失去动力。');

-- creature_text: 1 field(s) on key {'CreatureID': '371911', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '又弄丢了？算你走运，亲爱的，我总是备着备用的。这一回可要让它留在轨道上！' WHERE `CreatureID` = 371911 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'Lost it already? Lucky for you, darling, I always keep a spare. Try to keep this one on the path!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371911 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371911, 1, 0, 'zhCN', '又弄丢了？算你走运，亲爱的，我总是备着备用的。这一回可要让它留在轨道上！');

-- creature_text: 1 field(s) on key {'CreatureID': '371917', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '船长牌！一位率领远征或旅程的权威人物。旅程只是比喻，不过放在你身上，我可就不太确定了……' WHERE `CreatureID` = 371917 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Da Captain card! An authority figure leadin\' an expedition or a journey. Da journey is figurative, though in ya case I\'m not so sure...';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371917 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371917, 0, 0, 'zhCN', '船长牌！一位率领远征或旅程的权威人物。旅程只是比喻，不过放在你身上，我可就不太确定了……');

-- creature_text: 1 field(s) on key {'CreatureID': '371917', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '匕首牌。一种预示你即将踏上的旅程中会出现背叛的象征。' WHERE `CreatureID` = 371917 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'Da Knife card. A rhetorical figure dat predicts betrayal in da journey ya about to undertake.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371917 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371917, 1, 0, 'zhCN', '匕首牌。一种预示你即将踏上的旅程中会出现背叛的象征。');

-- creature_text: 1 field(s) on key {'CreatureID': '371917', 'GroupID': '2', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '第三张也是最后一张是……战士？掐我一下，我真不敢相信。塔罗牌从来没有这么直白过。' WHERE `CreatureID` = 371917 AND `GroupID` = 2 AND `ID` = 0 AND `Text` = 'Da third and final card is... da Warrior? Pinch me, I can\'t believe it. Da tarot has never been so literal before.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371917 AND `GroupID` = 2 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371917, 2, 0, 'zhCN', '第三张也是最后一张是……战士？掐我一下，我真不敢相信。塔罗牌从来没有这么直白过。');

-- creature_text: 1 field(s) on key {'CreatureID': '371931', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '欢迎来到集市边缘！要地图、要零食，还是只想找个好借口开溜？' WHERE `CreatureID` = 371931 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Welcome to the edge of the faire! Need a map, a snack, or just a good excuse to escape?';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371931 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371931, 0, 0, 'zhCN', '欢迎来到集市边缘！要地图、要零食，还是只想找个好借口开溜？');

-- creature_text: 1 field(s) on key {'CreatureID': '371932', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我猜你渴了。我们这儿的饮料能把你袜子都震飞——字面意思！概不退款！' WHERE `CreatureID` = 371932 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Thirsty, I bet. Well, we\'ve got drinks that\'ll knock your socks off-literally! No refunds!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371932 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371932, 0, 0, 'zhCN', '我猜你渴了。我们这儿的饮料能把你袜子都震飞——字面意思！概不退款！');

-- creature_text: 1 field(s) on key {'CreatureID': '371962', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '喂，你有门票吗？我这儿有货！赶紧过来，趁我还没改主意！' WHERE `CreatureID` = 371962 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Oi, you got tickets? I got stuff! Step right up, before I change my mind!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371962 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371962, 0, 0, 'zhCN', '喂，你有门票吗？我这儿有货！赶紧过来，趁我还没改主意！');

-- creature_text: 1 field(s) on key {'CreatureID': '371964', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '啊啊啊啊啊' WHERE `CreatureID` = 371964 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Ahhhhhh';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371964 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371964, 0, 0, 'zhCN', '啊啊啊啊啊');

-- creature_text: 1 field(s) on key {'CreatureID': '371965', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '啊啊啊啊啊' WHERE `CreatureID` = 371965 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Ahhhhhh';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 371965 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (371965, 0, 0, 'zhCN', '啊啊啊啊啊');

-- creature_text: 1 field(s) on key {'CreatureID': '372038', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '你、你救了我！我还以为我要变成蜘蛛的点心了！' WHERE `CreatureID` = 372038 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Y-You\'ve saved me! I thought I was gonna end up as a spider snack!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372038 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372038, 0, 0, 'zhCN', '你、你救了我！我还以为我要变成蜘蛛的点心了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372074', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372074 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372074 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372074, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372074', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372074 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372074 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372074, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372074', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372074 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372074 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372074, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372074', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372074 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372074 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372074, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372074', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372074 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372074 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372074, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372074', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372074 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372074 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372074, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372075', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372075 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372075 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372075, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372075', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372075 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372075 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372075, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372075', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372075 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372075 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372075, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372075', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372075 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372075 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372075, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372075', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372075 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372075 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372075, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372075', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372075 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372075 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372075, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372076', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372076 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372076 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372076, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372076', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372076 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372076 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372076, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372076', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372076 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372076 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372076, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372076', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372076 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372076 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372076, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372076', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372076 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372076 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372076, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372076', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372076 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372076 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372076, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372077', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372077 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372077 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372077, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372077', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372077 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372077 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372077, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372077', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372077 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372077 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372077, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372077', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372077 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372077 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372077, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372077', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372077 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372077 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372077, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372077', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372077 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372077 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372077, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372078', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372078 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372078 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372078, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372078', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372078 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372078 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372078, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372078', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372078 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372078 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372078, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372078', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372078 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372078 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372078, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372078', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372078 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372078 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372078, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372078', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372078 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372078 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372078, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372079', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372079 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372079 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372079, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372079', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372079 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372079 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372079, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372079', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372079 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372079 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372079, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372079', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372079 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372079 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372079, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372079', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372079 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372079 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372079, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372079', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372079 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372079 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372079, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372080', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372080 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372080 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372080, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372080', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372080 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372080 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372080, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372080', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372080 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372080 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372080, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372080', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372080 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372080 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372080, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372080', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372080 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372080 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372080, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372080', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372080 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372080 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372080, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372081', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372081 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372081 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372081, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372081', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372081 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372081 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372081, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372081', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372081 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372081 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372081, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372081', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372081 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372081 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372081, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372081', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372081 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372081 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372081, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372081', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372081 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372081 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372081, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372082', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372082 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372082 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372082, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372082', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372082 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372082 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372082, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372082', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372082 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372082 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372082, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372082', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372082 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372082 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372082, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372082', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372082 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372082 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372082, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372082', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372082 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372082 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372082, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372083', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372083 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372083 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372083, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372083', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372083 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372083 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372083, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372083', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372083 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372083 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372083, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372083', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372083 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372083 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372083, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372083', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372083 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372083 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372083, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372083', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372083 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372083 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372083, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372115', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '主人……死了……神殿……已成废墟……意志不移。' WHERE `CreatureID` = 372115 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Masters... dead... Temple... in ruins... Unwavering purpose.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372115 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372115, 0, 0, 'zhCN', '主人……死了……神殿……已成废墟……意志不移。');

-- creature_text: 1 field(s) on key {'CreatureID': '372115', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '灰烬……把你的灰烬给我！' WHERE `CreatureID` = 372115 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'Ashes... Give me your ashes!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372115 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372115, 1, 0, 'zhCN', '灰烬……把你的灰烬给我！');

-- creature_text: 1 field(s) on key {'CreatureID': '372121', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '啊啊啊啊啊' WHERE `CreatureID` = 372121 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Ahhhhhh';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372121 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372121, 0, 0, 'zhCN', '啊啊啊啊啊');

-- creature_text: 1 field(s) on key {'CreatureID': '372122', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '啊啊啊啊啊' WHERE `CreatureID` = 372122 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Ahhhhhh';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372122 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372122, 0, 0, 'zhCN', '啊啊啊啊啊');

-- creature_text: 1 field(s) on key {'CreatureID': '372166', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我不是故意惹麻烦的！' WHERE `CreatureID` = 372166 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'I wasn\'t trying to cause any trouble!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372166 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372166, 0, 0, 'zhCN', '我不是故意惹麻烦的！');

-- creature_text: 1 field(s) on key {'CreatureID': '372166', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '放开我！我能控制自己，我发誓。' WHERE `CreatureID` = 372166 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'Let me go! I can control myself, I swear.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372166 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372166, 0, 1, 'zhCN', '放开我！我能控制自己，我发誓。');

-- creature_text: 1 field(s) on key {'CreatureID': '372166', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '等等，我不是那个意思！就当没发生过吧！' WHERE `CreatureID` = 372166 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Hold on, I didn\'t mean it like that! Let\'s just forget it!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372166 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372166, 0, 2, 'zhCN', '等等，我不是那个意思！就当没发生过吧！');

-- creature_text: 1 field(s) on key {'CreatureID': '372166', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '我这辈子再也不碰酒了！' WHERE `CreatureID` = 372166 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'I\'ll never touch alcohol again in my life!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372166 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372166, 1, 0, 'zhCN', '我这辈子再也不碰酒了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372166', 'GroupID': '1', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '好啦，我明白了！我这就走，别担心！' WHERE `CreatureID` = 372166 AND `GroupID` = 1 AND `ID` = 1 AND `Text` = 'Alright, I got it! I\'m gone, don\'t worry!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372166 AND `GroupID` = 1 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372166, 1, 1, 'zhCN', '好啦，我明白了！我这就走，别担心！');

-- creature_text: 1 field(s) on key {'CreatureID': '372166', 'GroupID': '1', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我走了，看到了吗？别再打我了！！' WHERE `CreatureID` = 372166 AND `GroupID` = 1 AND `ID` = 2 AND `Text` = 'I\'m leaving, see? No need to hit me again!!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372166 AND `GroupID` = 1 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372166, 1, 2, 'zhCN', '我走了，看到了吗？别再打我了！！');

-- creature_text: 1 field(s) on key {'CreatureID': '372793', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '感谢圣光！我还以为我要变成蜘蛛的食物了！' WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Thank the Light! I thought I was going to be spider food!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372793, 0, 0, 'zhCN', '感谢圣光！我还以为我要变成蜘蛛的食物了！');

-- creature_text: 1 field(s) on key {'CreatureID': '372793', 'GroupID': '0', 'ID': '1'}
UPDATE `creature_text` SET `Text` = '你把我救出来了！集市酒馆的第一轮我请！' WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 1 AND `Text` = 'You got me out! First round at the Faire tavern is on me!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 1 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372793, 0, 1, 'zhCN', '你把我救出来了！集市酒馆的第一轮我请！');

-- creature_text: 1 field(s) on key {'CreatureID': '372793', 'GroupID': '0', 'ID': '2'}
UPDATE `creature_text` SET `Text` = '我再也不抄这些废墟的近路了……' WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 2 AND `Text` = 'Never again am I taking the shortcut through these ruins...';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 2 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372793, 0, 2, 'zhCN', '我再也不抄这些废墟的近路了……');

-- creature_text: 1 field(s) on key {'CreatureID': '372793', 'GroupID': '0', 'ID': '3'}
UPDATE `creature_text` SET `Text` = '自由了！我自由了！集市往哪边走？！' WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 3 AND `Text` = 'Free! I\'m free! Which way is the Faire?!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 3 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372793, 0, 3, 'zhCN', '自由了！我自由了！集市往哪边走？！');

-- creature_text: 1 field(s) on key {'CreatureID': '372793', 'GroupID': '0', 'ID': '4'}
UPDATE `creature_text` SET `Text` = '头发上全是蛛网，但还活着！谢谢你，朋友！' WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 4 AND `Text` = 'Webs in my hair, but alive! Thank you, friend!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 372793 AND `GroupID` = 0 AND `ID` = 4 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (372793, 0, 4, 'zhCN', '头发上全是蛛网，但还活着！谢谢你，朋友！');

-- creature_text: 1 field(s) on key {'CreatureID': '99679', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '让酒桶滚过金环，以维持它的能量！' WHERE `CreatureID` = 99679 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Roll over the golden rings to keep the barrel\'s energy up!';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 99679 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (99679, 0, 0, 'zhCN', '让酒桶滚过金环，以维持它的能量！');

-- creature_text: 1 field(s) on key {'CreatureID': '99679', 'GroupID': '1', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '酒桶能量耗尽，滚着停了下来。海滩酒吧的佐克西斯那里还有一桶。' WHERE `CreatureID` = 99679 AND `GroupID` = 1 AND `ID` = 0 AND `Text` = 'The barrel has run out of energy and rolls to a stop. Xoxis at the Beach Bar will have another one.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 99679 AND `GroupID` = 1 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (99679, 1, 0, 'zhCN', '酒桶能量耗尽，滚着停了下来。海滩酒吧的佐克西斯那里还有一桶。');

-- creature_text: 1 field(s) on key {'CreatureID': '99679', 'GroupID': '2', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '你把酒桶弄丢了！海滩酒吧的佐克西斯那里还有一桶。' WHERE `CreatureID` = 99679 AND `GroupID` = 2 AND `ID` = 0 AND `Text` = 'You lost the barrel! Xoxis at the Beach Bar will have another one.';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 99679 AND `GroupID` = 2 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (99679, 2, 0, 'zhCN', '你把酒桶弄丢了！海滩酒吧的佐克西斯那里还有一桶。');

-- creature_text: 1 field(s) on key {'CreatureID': '99715', 'GroupID': '0', 'ID': '0'}
UPDATE `creature_text` SET `Text` = '啊啊啊啊啊' WHERE `CreatureID` = 99715 AND `GroupID` = 0 AND `ID` = 0 AND `Text` = 'Ahhhhhh';
DELETE FROM `creature_text_locale` WHERE `CreatureID` = 99715 AND `GroupID` = 0 AND `ID` = 0 AND `locale` = 'zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`, `GroupID`, `ID`, `locale`, `Text`) VALUES (99715, 0, 0, 'zhCN', '啊啊啊啊啊');

-- gameobject_template: 2 field(s) on key {'entry': '2300134'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300134 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '沉眠者蘑菇' WHERE `entry` = 2300134 AND `name` = 'Sleeper\'s Mushroom';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300134 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300134, 'zhCN', '采集', '沉眠者蘑菇');

-- gameobject_template: 2 field(s) on key {'entry': '2300135'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300135 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '废料' WHERE `entry` = 2300135 AND `name` = 'Trash';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300135 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300135, 'zhCN', '采集', '废料');

-- gameobject_template: 2 field(s) on key {'entry': '2300137'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300137 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '巨魔骨头' WHERE `entry` = 2300137 AND `name` = 'Troll Bone';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300137 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300137, 'zhCN', '采集', '巨魔骨头');

-- gameobject_template: 2 field(s) on key {'entry': '2300138'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300138 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '被诅咒的维库骨头' WHERE `entry` = 2300138 AND `name` = 'Cursed Vrykul Bone';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300138 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300138, 'zhCN', '采集', '被诅咒的维库骨头');

-- gameobject_template: 2 field(s) on key {'entry': '2300139'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300139 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '当代骸骨' WHERE `entry` = 2300139 AND `name` = 'Contemporary Bone';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300139 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300139, 'zhCN', '采集', '当代骸骨');

-- gameobject_template: 2 field(s) on key {'entry': '2300141'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300141 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300141 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300141 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300141, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300146'}
UPDATE `gameobject_template` SET `castBarCaption` = '搜寻' WHERE `entry` = 2300146 AND `castBarCaption` = 'Searching';
UPDATE `gameobject_template` SET `name` = '啤酒杯' WHERE `entry` = 2300146 AND `name` = 'Beer Mug';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300146 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300146, 'zhCN', '搜寻', '啤酒杯');

-- gameobject_template: 2 field(s) on key {'entry': '2300150'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300150 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '玻璃碎片' WHERE `entry` = 2300150 AND `name` = 'Glass Shards';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300150 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300150, 'zhCN', '采集', '玻璃碎片');

-- gameobject_template: 2 field(s) on key {'entry': '2300176'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300176 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300176 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300176 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300176, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300177'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300177 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300177 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300177 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300177, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300178'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300178 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300178 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300178 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300178, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300179'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300179 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300179 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300179 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300179, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300180'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300180 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300180 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300180 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300180, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300181'}
UPDATE `gameobject_template` SET `castBarCaption` = '调查' WHERE `entry` = 2300181 AND `castBarCaption` = 'Investigating';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦样本' WHERE `entry` = 2300181 AND `name` = 'Yth\'qwa sample';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300181 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300181, 'zhCN', '调查', '伊斯克瓦样本');

-- gameobject_template: 2 field(s) on key {'entry': '2300250'}
UPDATE `gameobject_template` SET `castBarCaption` = '采集' WHERE `entry` = 2300250 AND `castBarCaption` = 'Collecting';
UPDATE `gameobject_template` SET `name` = '一串香蕉' WHERE `entry` = 2300250 AND `name` = 'Banana Bunch';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300250 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300250, 'zhCN', '采集', '一串香蕉');

-- gameobject_template: 2 field(s) on key {'entry': '2300594'}
UPDATE `gameobject_template` SET `castBarCaption` = '打开' WHERE `entry` = 2300594 AND `castBarCaption` = 'Opening';
UPDATE `gameobject_template` SET `name` = '古老的巨魔宝箱' WHERE `entry` = 2300594 AND `name` = 'Ancient Troll Chest';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300594 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300594, 'zhCN', '打开', '古老的巨魔宝箱');

-- gameobject_template: 2 field(s) on key {'entry': '2300595'}
UPDATE `gameobject_template` SET `castBarCaption` = '搜寻' WHERE `entry` = 2300595 AND `castBarCaption` = 'Searching';
UPDATE `gameobject_template` SET `name` = '伊斯克瓦的化石遗骸' WHERE `entry` = 2300595 AND `name` = 'Fossilized Remains of Yth\'qwa';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300595 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `castBarCaption`, `name`) VALUES (2300595, 'zhCN', '搜寻', '伊斯克瓦的化石遗骸');

-- gameobject_template: 1 field(s) on key {'entry': '2300140'}
UPDATE `gameobject_template` SET `name` = '磨损的石板' WHERE `entry` = 2300140 AND `name` = 'Worn Tablet';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300140 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300140, 'zhCN', '磨损的石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300142'}
UPDATE `gameobject_template` SET `name` = '积尘的残骸' WHERE `entry` = 2300142 AND `name` = 'Dusty Remnants';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300142 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300142, 'zhCN', '积尘的残骸');

-- gameobject_template: 1 field(s) on key {'entry': '2300144'}
UPDATE `gameobject_template` SET `name` = '肥沃的土壤' WHERE `entry` = 2300144 AND `name` = 'Fertile Soil';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300144 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300144, 'zhCN', '肥沃的土壤');

-- gameobject_template: 1 field(s) on key {'entry': '2300145'}
UPDATE `gameobject_template` SET `name` = '邮箱' WHERE `entry` = 2300145 AND `name` = 'Mailbox';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300145 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300145, 'zhCN', '邮箱');

-- gameobject_template: 1 field(s) on key {'entry': '2300169'}
UPDATE `gameobject_template` SET `name` = '儿童安全毒药' WHERE `entry` = 2300169 AND `name` = 'Kid-safe posion';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300169 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300169, 'zhCN', '儿童安全毒药');

-- gameobject_template: 1 field(s) on key {'entry': '2300182'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 2300182 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300182 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300182, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '2300183'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 2300183 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300183 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300183, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '2300184'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 2300184 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300184 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300184, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '2300185'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 2300185 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300185 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300185, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '2300186'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 2300186 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300186 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300186, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '2300187'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 2300187 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300187 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300187, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '2300282'}
UPDATE `gameobject_template` SET `name` = '远古纪念碑遗迹' WHERE `entry` = 2300282 AND `name` = 'Remains of an Ancient Monument';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300282 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300282, 'zhCN', '远古纪念碑遗迹');

-- gameobject_template: 1 field(s) on key {'entry': '2300287'}
UPDATE `gameobject_template` SET `name` = '地精遮阳伞' WHERE `entry` = 2300287 AND `name` = 'Goblin parasol';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300287 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300287, 'zhCN', '地精遮阳伞');

-- gameobject_template: 1 field(s) on key {'entry': '2300288'}
UPDATE `gameobject_template` SET `name` = '沙滩毯' WHERE `entry` = 2300288 AND `name` = 'Beach Blanket';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300288 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300288, 'zhCN', '沙滩毯');

-- gameobject_template: 1 field(s) on key {'entry': '2300289'}
UPDATE `gameobject_template` SET `name` = '沙滩篮' WHERE `entry` = 2300289 AND `name` = 'Beach Basket';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300289 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300289, 'zhCN', '沙滩篮');

-- gameobject_template: 1 field(s) on key {'entry': '2300290'}
UPDATE `gameobject_template` SET `name` = '阿扎尔集市沙滩椅' WHERE `entry` = 2300290 AND `name` = 'Azzar Faire Beach Chair';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300290 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300290, 'zhCN', '阿扎尔集市沙滩椅');

-- gameobject_template: 1 field(s) on key {'entry': '2300305'}
UPDATE `gameobject_template` SET `name` = '空虚的古老石板' WHERE `entry` = 2300305 AND `name` = 'Ancient Tablet of Hollowness';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300305 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300305, 'zhCN', '空虚的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300306'}
UPDATE `gameobject_template` SET `name` = '无知的古老石板' WHERE `entry` = 2300306 AND `name` = 'Ancient Tablet of Ignorance';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300306 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300306, 'zhCN', '无知的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300307'}
UPDATE `gameobject_template` SET `name` = '傲慢的古老石板' WHERE `entry` = 2300307 AND `name` = 'Ancient Tablet of Arrogance';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300307 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300307, 'zhCN', '傲慢的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300308'}
UPDATE `gameobject_template` SET `name` = '伤痕的古老石板' WHERE `entry` = 2300308 AND `name` = 'Ancient Tablet of Scars';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300308 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300308, 'zhCN', '伤痕的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300309'}
UPDATE `gameobject_template` SET `name` = '悔恨的古老石板' WHERE `entry` = 2300309 AND `name` = 'Ancient Tablet of Regret';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300309 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300309, 'zhCN', '悔恨的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300310'}
UPDATE `gameobject_template` SET `name` = '赎罪的古老石板' WHERE `entry` = 2300310 AND `name` = 'Ancient Tablet of Atonement';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300310 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300310, 'zhCN', '赎罪的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300311'}
UPDATE `gameobject_template` SET `name` = '追忆的古老石板' WHERE `entry` = 2300311 AND `name` = 'Ancient Tablet of Remembrance';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300311 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300311, 'zhCN', '追忆的古老石板');

-- gameobject_template: 1 field(s) on key {'entry': '2300312'}
UPDATE `gameobject_template` SET `name` = '大树秘密容器' WHERE `entry` = 2300312 AND `name` = 'Secret Vessel of the Tree';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300312 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300312, 'zhCN', '大树秘密容器');

-- gameobject_template: 1 field(s) on key {'entry': '2300313'}
UPDATE `gameobject_template` SET `name` = '根须秘密容器' WHERE `entry` = 2300313 AND `name` = 'Secret Vessel of the Roots';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300313 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300313, 'zhCN', '根须秘密容器');

-- gameobject_template: 1 field(s) on key {'entry': '2300314'}
UPDATE `gameobject_template` SET `name` = '巨魔废墟秘密容器' WHERE `entry` = 2300314 AND `name` = 'Secret Vessel of the Troll Ruins';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300314 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300314, 'zhCN', '巨魔废墟秘密容器');

-- gameobject_template: 1 field(s) on key {'entry': '2300315'}
UPDATE `gameobject_template` SET `name` = '大海秘密容器' WHERE `entry` = 2300315 AND `name` = 'Secret Vessel of the Sea';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300315 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300315, 'zhCN', '大海秘密容器');

-- gameobject_template: 1 field(s) on key {'entry': '2300316'}
UPDATE `gameobject_template` SET `name` = '瀑布秘密容器' WHERE `entry` = 2300316 AND `name` = 'Secret Vessel of the Waterfall';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300316 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300316, 'zhCN', '瀑布秘密容器');

-- gameobject_template: 1 field(s) on key {'entry': '2300317'}
UPDATE `gameobject_template` SET `name` = '垃圾场秘密容器' WHERE `entry` = 2300317 AND `name` = 'Secret Vessel of the Dump';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300317 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300317, 'zhCN', '垃圾场秘密容器');

-- gameobject_template: 1 field(s) on key {'entry': '2300600'}
UPDATE `gameobject_template` SET `name` = '通往阿扎尔集市的传送门' WHERE `entry` = 2300600 AND `name` = 'Portal to the Azzar Faire';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2300600 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2300600, 'zhCN', '通往阿扎尔集市的传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310452'}
UPDATE `gameobject_template` SET `name` = '暴风城下水道传送门' WHERE `entry` = 2310452 AND `name` = 'Stormwind Sewers Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310452 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310452, 'zhCN', '暴风城下水道传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310453'}
UPDATE `gameobject_template` SET `name` = '奥格瑞玛深处传送门' WHERE `entry` = 2310453 AND `name` = 'Orgrimmar Depths Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310453 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310453, 'zhCN', '奥格瑞玛深处传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310454'}
UPDATE `gameobject_template` SET `name` = '消逝之岛传送门' WHERE `entry` = 2310454 AND `name` = 'Fading Island Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310454 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310454, 'zhCN', '消逝之岛传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310455'}
UPDATE `gameobject_template` SET `name` = '冥界传送门' WHERE `entry` = 2310455 AND `name` = 'Underworld Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310455 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310455, 'zhCN', '冥界传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310456'}
UPDATE `gameobject_template` SET `name` = '悔恨裂谷传送门' WHERE `entry` = 2310456 AND `name` = 'Regret\'s Chasm Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310456 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310456, 'zhCN', '悔恨裂谷传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310457'}
UPDATE `gameobject_template` SET `name` = '余烬神殿传送门' WHERE `entry` = 2310457 AND `name` = 'Temple of Embers Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310457 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310457, 'zhCN', '余烬神殿传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310458'}
UPDATE `gameobject_template` SET `name` = '必然未来传送门' WHERE `entry` = 2310458 AND `name` = 'Inevitable Future Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310458 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310458, 'zhCN', '必然未来传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310459'}
UPDATE `gameobject_template` SET `name` = '暗影骨渊传送门' WHERE `entry` = 2310459 AND `name` = 'Shadow Bone Depths Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310459 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310459, 'zhCN', '暗影骨渊传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2310462'}
UPDATE `gameobject_template` SET `name` = '德鲁克塔尔传送门' WHERE `entry` = 2310462 AND `name` = 'Druk\'Thar Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2310462 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2310462, 'zhCN', '德鲁克塔尔传送门');

-- gameobject_template: 1 field(s) on key {'entry': '2399900'}
UPDATE `gameobject_template` SET `name` = '传送门' WHERE `entry` = 2399900 AND `name` = 'Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 2399900 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (2399900, 'zhCN', '传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9000008'}
UPDATE `gameobject_template` SET `name` = '阿扎尔集市升降梯' WHERE `entry` = 9000008 AND `name` = 'Azzar Faire Elevator';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9000008 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9000008, 'zhCN', '阿扎尔集市升降梯');

-- gameobject_template: 1 field(s) on key {'entry': '9997170'}
UPDATE `gameobject_template` SET `name` = '黎明岛幼苗' WHERE `entry` = 9997170 AND `name` = 'Dawnrise Sprout';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997170 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997170, 'zhCN', '黎明岛幼苗');

-- gameobject_template: 1 field(s) on key {'entry': '9997184'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 9997184 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997184 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997184, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '9997185'}
UPDATE `gameobject_template` SET `name` = '梯子' WHERE `entry` = 9997185 AND `name` = 'Ladder';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997185 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997185, 'zhCN', '梯子');

-- gameobject_template: 1 field(s) on key {'entry': '9997186'}
UPDATE `gameobject_template` SET `name` = '通往阿扎尔集市的传送门' WHERE `entry` = 9997186 AND `name` = 'Portal to the Azzar Faire';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997186 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997186, 'zhCN', '通往阿扎尔集市的传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997190'}
UPDATE `gameobject_template` SET `name` = '必然未来传送门' WHERE `entry` = 9997190 AND `name` = 'Inevitable Future Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997190 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997190, 'zhCN', '必然未来传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997191'}
UPDATE `gameobject_template` SET `name` = '奥格瑞玛深处传送门' WHERE `entry` = 9997191 AND `name` = 'Orgrimmar Depths Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997191 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997191, 'zhCN', '奥格瑞玛深处传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997192'}
UPDATE `gameobject_template` SET `name` = '暴风城下水道传送门' WHERE `entry` = 9997192 AND `name` = 'Stormwind Sewers Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997192 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997192, 'zhCN', '暴风城下水道传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997193'}
UPDATE `gameobject_template` SET `name` = '消逝之岛传送门' WHERE `entry` = 9997193 AND `name` = 'Fading Island Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997193 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997193, 'zhCN', '消逝之岛传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997194'}
UPDATE `gameobject_template` SET `name` = '德鲁克塔尔传送门' WHERE `entry` = 9997194 AND `name` = 'Druk\'Thar Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997194 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997194, 'zhCN', '德鲁克塔尔传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997195'}
UPDATE `gameobject_template` SET `name` = '暗影骨渊传送门' WHERE `entry` = 9997195 AND `name` = 'Shadow Bone Depths Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997195 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997195, 'zhCN', '暗影骨渊传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997196'}
UPDATE `gameobject_template` SET `name` = '余烬神殿传送门' WHERE `entry` = 9997196 AND `name` = 'Temple of Embers Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997196 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997196, 'zhCN', '余烬神殿传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997197'}
UPDATE `gameobject_template` SET `name` = '冥界传送门' WHERE `entry` = 9997197 AND `name` = 'Underworld Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997197 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997197, 'zhCN', '冥界传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997198'}
UPDATE `gameobject_template` SET `name` = '悔恨裂谷传送门' WHERE `entry` = 9997198 AND `name` = 'Regret\'s Chasm Portal';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997198 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997198, 'zhCN', '悔恨裂谷传送门');

-- gameobject_template: 1 field(s) on key {'entry': '9997797'}
UPDATE `gameobject_template` SET `name` = '地精起重机' WHERE `entry` = 9997797 AND `name` = 'Goblin Crane';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997797 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997797, 'zhCN', '地精起重机');

-- gameobject_template: 1 field(s) on key {'entry': '9997798'}
UPDATE `gameobject_template` SET `name` = '地精起重机' WHERE `entry` = 9997798 AND `name` = 'Goblin Crane';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997798 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997798, 'zhCN', '地精起重机');

-- gameobject_template: 1 field(s) on key {'entry': '9997799'}
UPDATE `gameobject_template` SET `name` = '港口起重机' WHERE `entry` = 9997799 AND `name` = 'Harbor Crane';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997799 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997799, 'zhCN', '港口起重机');

-- gameobject_template: 1 field(s) on key {'entry': '9997810'}
UPDATE `gameobject_template` SET `name` = '彩虹竞速领奖台' WHERE `entry` = 9997810 AND `name` = 'Rainbow Race Podium';
DELETE FROM `gameobject_template_locale` WHERE `entry` = 9997810 AND `locale` = 'zhCN';
INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`) VALUES (9997810, 'zhCN', '彩虹竞速领奖台');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997102', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '阿扎尔集市有哪些活动？' WHERE `MenuID` = 9997102 AND `OptionID` = 0 AND `OptionText` = 'What activities does the Azzar Faire offer?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997102 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997102, 0, 'zhCN', '阿扎尔集市有哪些活动？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997102', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '阿扎尔集市门票有什么用？' WHERE `MenuID` = 9997102 AND `OptionID` = 1 AND `OptionText` = 'What are the Azzar Faire Tickets for?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997102 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997102, 1, 'zhCN', '阿扎尔集市门票有什么用？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997110', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r我是新来的。这里是奖励台吗？' WHERE `MenuID` = 9997110 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|rI\'m new here. Is this the Rewards Stand?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997110 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997110, 0, 'zhCN', '|cFF0000FF(任务)|r我是新来的。这里是奖励台吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997110', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '让我看看奖励。' WHERE `MenuID` = 9997110 AND `OptionID` = 1 AND `OptionText` = 'Let me see the rewards.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997110 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997110, 1, 'zhCN', '让我看看奖励。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997111', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '让我看看奖励。' WHERE `MenuID` = 9997111 AND `OptionID` = 0 AND `OptionText` = 'Let me see the rewards.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997111 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997111, 0, 'zhCN', '让我看看奖励。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997120', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r赛尼克斯让我来的。这就是那座著名的过山车？' WHERE `MenuID` = 9997120 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|rSynix sent me. So this is the famous roller coaster?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997120 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997120, 0, 'zhCN', '|cFF0000FF(任务)|r赛尼克斯让我来的。这就是那座著名的过山车？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997121', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r赛尼克斯让我来的。这附近有什么可看的？' WHERE `MenuID` = 9997121 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|rSynix sent me. What is there to see around here?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997121 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997121, 0, 'zhCN', '|cFF0000FF(任务)|r赛尼克斯让我来的。这附近有什么可看的？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997122', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r我是新来的。集市这一片有什么好玩的？' WHERE `MenuID` = 9997122 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|rI\'m new here. What does this area of the faire offer?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997122 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997122, 0, 'zhCN', '|cFF0000FF(任务)|r我是新来的。集市这一片有什么好玩的？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997122', 'OptionID': '9'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的饮品。' WHERE `MenuID` = 9997122 AND `OptionID` = 9 AND `OptionText` = 'I\'d like to browse your drinks.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997122 AND `OptionID` = 9 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997122, 9, 'zhCN', '我想看看你们的饮品。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997123', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997123 AND `OptionID` = 1 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997123 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997123, 1, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997123', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '（任务）我把酒桶弄丢了。它会不会滚到这儿来了？' WHERE `MenuID` = 9997123 AND `OptionID` = 2 AND `OptionText` = '(Quest) I\'ve lost the barrel. By any chance, did it roll down here?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997123 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997123, 2, 'zhCN', '（任务）我把酒桶弄丢了。它会不会滚到这儿来了？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997124', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997124 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997124 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997124, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997130', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '建这座集市的想法是从哪来的？' WHERE `MenuID` = 9997130 AND `OptionID` = 0 AND `OptionText` = 'Where did the idea of building a faire come from?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997130 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997130, 0, 'zhCN', '建这座集市的想法是从哪来的？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997130', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '你为什么把集市选在这个位置？' WHERE `MenuID` = 9997130 AND `OptionID` = 1 AND `OptionText` = 'Why did you choose this location for the faire?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997130 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997130, 1, 'zhCN', '你为什么把集市选在这个位置？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997130', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '集市还需要更多投资人吗？' WHERE `MenuID` = 9997130 AND `OptionID` = 2 AND `OptionText` = 'Does the fair need more investors?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997130 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997130, 2, 'zhCN', '集市还需要更多投资人吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997140', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997140 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997140 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997140, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997142', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '<坐下，听莫乔朱朱解读塔罗牌。>' WHERE `MenuID` = 9997142 AND `OptionID` = 0 AND `OptionText` = '<Sit down and listen to Mojojuju\'s tarot reading.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997142 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997142, 0, 'zhCN', '<坐下，听莫乔朱朱解读塔罗牌。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997144', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r我买了一个幸运盒！吉兹莫说第一个免费。' WHERE `MenuID` = 9997144 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|rI bought a Lucky Box! Gizmo said the first one is on the house.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997144 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997144, 0, 'zhCN', '|cFF0000FF(任务)|r我买了一个幸运盒！吉兹莫说第一个免费。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997144', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '让我看看你有什么可买的。' WHERE `MenuID` = 9997144 AND `OptionID` = 1 AND `OptionText` = 'Let me see what you have for sale.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997144 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997144, 1, 'zhCN', '让我看看你有什么可买的。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997150', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>' WHERE `MenuID` = 9997150 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|r<You offer a pin while thanking them for the investment in the Azzar Faire.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997150 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997150, 0, 'zhCN', '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997151', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>' WHERE `MenuID` = 9997151 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|r<You offer a pin while thanking them for the investment in the Azzar Faire.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997151 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997151, 0, 'zhCN', '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997152', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>' WHERE `MenuID` = 9997152 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|r<You offer a pin while thanking them for the investment in the Azzar Faire.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997152 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997152, 0, 'zhCN', '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997153', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>' WHERE `MenuID` = 9997153 AND `OptionID` = 0 AND `OptionText` = '|cFF0000FF(Quest)|r<You offer a pin while thanking them for the investment in the Azzar Faire.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997153 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997153, 0, 'zhCN', '|cFF0000FF(任务)|r<你递上一枚徽章，并感谢他们对阿扎尔集市的投资。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997159', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997159 AND `OptionID` = 0 AND `OptionText` = 'I want to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997159 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997159, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997160', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '把这间旅店设为你的家。' WHERE `MenuID` = 9997160 AND `OptionID` = 0 AND `OptionText` = 'Make this inn your home.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997160 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997160, 0, 'zhCN', '把这间旅店设为你的家。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997162', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '能多给我讲讲旺卡旺卡吗！？' WHERE `MenuID` = 9997162 AND `OptionID` = 0 AND `OptionText` = 'Can you tell me more about Wonka Wonka!?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997162 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997162, 0, 'zhCN', '能多给我讲讲旺卡旺卡吗！？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997162', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997162 AND `OptionID` = 1 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997162 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997162, 1, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997164', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997164 AND `OptionID` = 0 AND `OptionText` = 'I want to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997164 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997164, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997164', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997164 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997164 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997164, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997165', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997165 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997165 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997165, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997165', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997165 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997165 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997165, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997167', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '凋零之歌？和那种酒同名？' WHERE `MenuID` = 9997167 AND `OptionID` = 0 AND `OptionText` = 'Wiltedsong? Like the drinks?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997167 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997167, 0, 'zhCN', '凋零之歌？和那种酒同名？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997167', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '你好像很喜欢动物。' WHERE `MenuID` = 9997167 AND `OptionID` = 1 AND `OptionText` = 'You seem fond of animals.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997167 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997167, 1, 'zhCN', '你好像很喜欢动物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997167', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想把我的宠物寄养在这里。' WHERE `MenuID` = 9997167 AND `OptionID` = 2 AND `OptionText` = 'I\'d like to stable my pet here.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997167 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997167, 2, 'zhCN', '我想把我的宠物寄养在这里。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997187', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '这里有什么可玩的？' WHERE `MenuID` = 9997187 AND `OptionID` = 0 AND `OptionText` = 'What is there to do here?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997187 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997187, 0, 'zhCN', '这里有什么可玩的？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997187', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '门票有什么用？' WHERE `MenuID` = 9997187 AND `OptionID` = 1 AND `OptionText` = 'What are the tickets for?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997187 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997187, 1, 'zhCN', '门票有什么用？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997203', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '<把拉布利的魔法火炬扔给志愿者。>' WHERE `MenuID` = 9997203 AND `OptionID` = 0 AND `OptionText` = '<Toss Labley\'s Magic Torch to the volunteer.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997203 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997203, 0, 'zhCN', '<把拉布利的魔法火炬扔给志愿者。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997205', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '<你把塞尔玛的清爽水瓶交给那位拧螺栓的工人。>' WHERE `MenuID` = 9997205 AND `OptionID` = 0 AND `OptionText` = '<You give Selma\'s refreshing bottle of water to the nut-tightening worker.>';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997205 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997205, 0, 'zhCN', '<你把塞尔玛的清爽水瓶交给那位拧螺栓的工人。>');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997207', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '能多给我讲讲垂直攀登吗？' WHERE `MenuID` = 9997207 AND `OptionID` = 0 AND `OptionText` = 'Can you tell me more about Vertical Ascent?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997207 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997207, 0, 'zhCN', '能多给我讲讲垂直攀登吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997207', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '对于通过那些关卡，你有什么窍门吗？' WHERE `MenuID` = 9997207 AND `OptionID` = 1 AND `OptionText` = 'Do you have any tips for overcoming the scenarios?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997207 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997207, 1, 'zhCN', '对于通过那些关卡，你有什么窍门吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997207', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997207 AND `OptionID` = 2 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997207 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997207, 2, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997210', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '奖励台在哪里？' WHERE `MenuID` = 9997210 AND `OptionID` = 0 AND `OptionText` = 'Where is the Reward Stand?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997210 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997210, 0, 'zhCN', '奖励台在哪里？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997210', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '旅店' WHERE `MenuID` = 9997210 AND `OptionID` = 1 AND `OptionText` = 'The Inn';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997210 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997210, 1, 'zhCN', '旅店');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997210', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '抽奖台' WHERE `MenuID` = 9997210 AND `OptionID` = 2 AND `OptionText` = 'The Raffle Stand';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997210 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997210, 2, 'zhCN', '抽奖台');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997210', 'OptionID': '3'}
UPDATE `gossip_menu_option` SET `OptionText` = '邮箱' WHERE `MenuID` = 9997210 AND `OptionID` = 3 AND `OptionText` = 'The Mailbox';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997210 AND `OptionID` = 3 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997210, 3, 'zhCN', '邮箱');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997210', 'OptionID': '6'}
UPDATE `gossip_menu_option` SET `OptionText` = '海滩酒吧' WHERE `MenuID` = 9997210 AND `OptionID` = 6 AND `OptionText` = 'The Beach Bar';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997210 AND `OptionID` = 6 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997210, 6, 'zhCN', '海滩酒吧');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997220', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997220 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997220 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997220, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997220', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997220 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997220 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997220, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997221', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997221 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997221 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997221, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997221', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997221 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997221 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997221, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997222', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997222 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997222 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997222, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997222', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997222 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997222 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997222, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997223', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997223 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997223 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997223, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997223', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997223 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997223 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997223, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997224', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997224 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997224 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997224, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997224', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997224 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997224 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997224, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997225', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997225 AND `OptionID` = 0 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997225 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997225, 0, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997225', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997225 AND `OptionID` = 1 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997225 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997225, 1, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997226', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '能多给我讲讲弹壳破袭战机甲吗？' WHERE `MenuID` = 9997226 AND `OptionID` = 0 AND `OptionText` = 'Can you tell me more about Bullet Romper?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997226 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997226, 0, 'zhCN', '能多给我讲讲弹壳破袭战机甲吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997226', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997226 AND `OptionID` = 1 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997226 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997226, 1, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997226', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '只是看看。' WHERE `MenuID` = 9997226 AND `OptionID` = 2 AND `OptionText` = 'Just looking.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997226 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997226, 2, 'zhCN', '只是看看。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997228', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '能多给我讲讲猎鸭吗？' WHERE `MenuID` = 9997228 AND `OptionID` = 0 AND `OptionText` = 'Can you tell me more about The Duck Hunt?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997228 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997228, 0, 'zhCN', '能多给我讲讲猎鸭吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997228', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997228 AND `OptionID` = 1 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997228 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997228, 1, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997231', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '能多给我讲讲竞速赛吗？' WHERE `MenuID` = 9997231 AND `OptionID` = 0 AND `OptionText` = 'Can you tell me more about The Race?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997231 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997231, 0, 'zhCN', '能多给我讲讲竞速赛吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997231', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997231 AND `OptionID` = 1 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997231 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997231, 1, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997233', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '能多给我讲讲暗影之眼吗？' WHERE `MenuID` = 9997233 AND `OptionID` = 0 AND `OptionText` = 'Can you tell me more about The Shadoweye?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997233 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997233, 0, 'zhCN', '能多给我讲讲暗影之眼吗？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997233', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '我想看看你们的货物。' WHERE `MenuID` = 9997233 AND `OptionID` = 1 AND `OptionText` = 'I\'d like to browse your goods.';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997233 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997233, 1, 'zhCN', '我想看看你们的货物。');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997240', 'OptionID': '0'}
UPDATE `gossip_menu_option` SET `OptionText` = '奖励台在哪里？' WHERE `MenuID` = 9997240 AND `OptionID` = 0 AND `OptionText` = 'Where is the Reward Stand?';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997240 AND `OptionID` = 0 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997240, 0, 'zhCN', '奖励台在哪里？');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997240', 'OptionID': '1'}
UPDATE `gossip_menu_option` SET `OptionText` = '旅店' WHERE `MenuID` = 9997240 AND `OptionID` = 1 AND `OptionText` = 'The Inn';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997240 AND `OptionID` = 1 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997240, 1, 'zhCN', '旅店');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997240', 'OptionID': '2'}
UPDATE `gossip_menu_option` SET `OptionText` = '抽奖台' WHERE `MenuID` = 9997240 AND `OptionID` = 2 AND `OptionText` = 'The Raffle Stand';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997240 AND `OptionID` = 2 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997240, 2, 'zhCN', '抽奖台');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997240', 'OptionID': '3'}
UPDATE `gossip_menu_option` SET `OptionText` = '邮箱' WHERE `MenuID` = 9997240 AND `OptionID` = 3 AND `OptionText` = 'The Mailbox';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997240 AND `OptionID` = 3 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997240, 3, 'zhCN', '邮箱');

-- gossip_menu_option: 1 field(s) on key {'MenuID': '9997240', 'OptionID': '6'}
UPDATE `gossip_menu_option` SET `OptionText` = '海滩酒吧' WHERE `MenuID` = 9997240 AND `OptionID` = 6 AND `OptionText` = 'The Beach Bar';
DELETE FROM `gossip_menu_option_locale` WHERE `MenuID` = 9997240 AND `OptionID` = 6 AND `locale` = 'zhCN';
INSERT INTO `gossip_menu_option_locale` (`MenuID`, `OptionID`, `locale`, `OptionText`) VALUES (9997240, 6, 'zhCN', '海滩酒吧');

-- item_template: 2 field(s) on key {'entry': '9997101'}
UPDATE `item_template` SET `description` = '把这张优惠券交给阿扎尔集市正门的赛尼克斯。' WHERE `entry` = 9997101 AND `description` = 'Hand this coupon to Synix at the main entrance of the Azzar Faire.';
UPDATE `item_template` SET `name` = '促销券' WHERE `entry` = 9997101 AND `name` = 'Promotional Ticket';
DELETE FROM `item_template_locale` WHERE `ID` = 9997101 AND `locale` = 'zhCN';
INSERT INTO `item_template_locale` (`ID`, `locale`, `Description`, `Name`) VALUES (9997101, 'zhCN', '把这张优惠券交给阿扎尔集市正门的赛尼克斯。', '促销券');

-- npc_text: 2 field(s) on key {'ID': '1200123'}
UPDATE `npc_text` SET `text0_0` = '欢迎来到光荣的阿扎尔集市……<她用你能想象到的最单调、最不友好的语气说道。>' WHERE `ID` = 1200123 AND `text0_0` = 'Welcome to the glorious Azzar Faire… <she says in the most monotonous and unfriendly voice imaginable.>';
UPDATE `npc_text` SET `text0_1` = '欢迎来到光荣的阿扎尔集市……<她用你能想象到的最单调、最不友好的语气说道。>' WHERE `ID` = 1200123 AND `text0_1` = 'Welcome to the glorious Azzar Faire… <she says in the most monotonous and unfriendly voice imaginable.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200123 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200123, 'zhCN', '欢迎来到光荣的阿扎尔集市……<她用你能想象到的最单调、最不友好的语气说道。>', '欢迎来到光荣的阿扎尔集市……<她用你能想象到的最单调、最不友好的语气说道。>');

-- npc_text: 2 field(s) on key {'ID': '1200124'}
UPDATE `npc_text` SET `text0_0` = '这座集市更像是一处退休疗养地，所以别指望太多。$B$B外圈的帐篷里设着各种游戏：弹壳破袭战机甲、彩虹竞速、垂直攀登、猎鸭、暗影之眼和旺卡旺卡。哦，还有那顶长方形帐篷里，你会看到米兹尔和齐克的项目——名为 A.B.Y.S.S. 的平台模拟。$B$B我们也有食品摊，饿了随时可以去。凋零之歌家的酒还过得去，至少能让这地方稍微好受一点。当然，我们也卖诺格弗格的糖果……那家公司肯定花了不少钱，才把这么个、呃、可疑的产品摆到这里来。想吃就吃吧，我不会替你拿主意。$B$B如果你对集市还有别的问题，可以去问赛尼克斯。' WHERE `ID` = 1200124 AND `text0_0` = 'This faire is more like a retirement retreat, so don\'t expect much.$B$BThe tents on the outer circle host the games: Bullet Romper, Raibow Race, Vertical Ascent, Duck Hunt, Shadow Eye and Wonka Wonka. Oh, and in the rectangular tent, you\'ll find Mizzle and Zikk\'s project, the platform simulation called A.B.Y.S.S.$B$BWe have food stalls in case you get hungry. The alcohol from Wiltedsong is decent; at least it makes this place a bit more bearable. And yes, we also sell Noggenfogger candies... the company must have spent a pretty penny to sell such a, uh, questionable product here. Go ahead and try one if you want; I’m not going to tell you what to do.$B$BIf you have any more questions about the Faire, you can ask Synix.';
UPDATE `npc_text` SET `text0_1` = '这座集市更像是一处退休疗养地，所以别指望太多。$B$B外圈的帐篷里设着各种游戏：弹壳破袭战机甲、彩虹竞速、垂直攀登、猎鸭、暗影之眼和旺卡旺卡。哦，还有那顶长方形帐篷里，你会看到米兹尔和齐克的项目——名为 A.B.Y.S.S. 的平台模拟。$B$B我们也有食品摊，饿了随时可以去。凋零之歌家的酒还过得去，至少能让这地方稍微好受一点。当然，我们也卖诺格弗格的糖果……那家公司肯定花了不少钱，才把这么个、呃、可疑的产品摆到这里来。想吃就吃吧，我不会替你拿主意。$B$B如果你对集市还有别的问题，可以去问赛尼克斯。' WHERE `ID` = 1200124 AND `text0_1` = 'This faire is more like a retirement retreat, so don\'t expect much.$B$BThe tents on the outer circle host the games: Bullet Romper, Raibow Race, Vertical Ascent, Duck Hunt, Shadow Eye and Wonka Wonka. Oh, and in the rectangular tent, you\'ll find Mizzle and Zikk\'s project, the platform simulation called A.B.Y.S.S.$B$BWe have food stalls in case you get hungry. The alcohol from Wiltedsong is decent; at least it makes this place a bit more bearable. And yes, we also sell Noggenfogger candies... the company must have spent a pretty penny to sell such a, uh, questionable product here. Go ahead and try one if you want; I’m not going to tell you what to do.$B$BIf you have any more questions about the Faire, you can ask Synix.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200124 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200124, 'zhCN', '这座集市更像是一处退休疗养地，所以别指望太多。$B$B外圈的帐篷里设着各种游戏：弹壳破袭战机甲、彩虹竞速、垂直攀登、猎鸭、暗影之眼和旺卡旺卡。哦，还有那顶长方形帐篷里，你会看到米兹尔和齐克的项目——名为 A.B.Y.S.S. 的平台模拟。$B$B我们也有食品摊，饿了随时可以去。凋零之歌家的酒还过得去，至少能让这地方稍微好受一点。当然，我们也卖诺格弗格的糖果……那家公司肯定花了不少钱，才把这么个、呃、可疑的产品摆到这里来。想吃就吃吧，我不会替你拿主意。$B$B如果你对集市还有别的问题，可以去问赛尼克斯。', '这座集市更像是一处退休疗养地，所以别指望太多。$B$B外圈的帐篷里设着各种游戏：弹壳破袭战机甲、彩虹竞速、垂直攀登、猎鸭、暗影之眼和旺卡旺卡。哦，还有那顶长方形帐篷里，你会看到米兹尔和齐克的项目——名为 A.B.Y.S.S. 的平台模拟。$B$B我们也有食品摊，饿了随时可以去。凋零之歌家的酒还过得去，至少能让这地方稍微好受一点。当然，我们也卖诺格弗格的糖果……那家公司肯定花了不少钱，才把这么个、呃、可疑的产品摆到这里来。想吃就吃吧，我不会替你拿主意。$B$B如果你对集市还有别的问题，可以去问赛尼克斯。');

-- npc_text: 2 field(s) on key {'ID': '1200125'}
UPDATE `npc_text` SET `text0_0` = '嗯……拿来擦屁股？当然啦！比如说奖励商店，前提是你能攒够门票。阿扎尔集市的组织方希望让你一直有乐子、一直待下去。$B$B啊，你是想让我解释怎么拿到更多门票？<尼克斯上下打量了你一番，叹了口气。>$B$B抱歉，只是你看起来像那种演出结束后才鼓掌的人。说不定你还会让我意外；你看，门票是靠「玩」挣来的。谁能想到呢，对吧？你玩得越好，集市奖励你的门票就越多。简单到连纳斯特都能明白……我猜你也可以去帮岛上那些四处求助的倒霉蛋，从而多拿几张票。反正我是不会去帮他们的；你要是愿意低声下气换两张票，那是你的事。$B$B你还想知道什么？你就不觉得累吗？门票去哪兑换？去中央帐篷找梅加。她会讲得更清楚，也让我清净清净。' WHERE `ID` = 1200125 AND `text0_0` = 'Hm... for wiping your butt? Well, duh! For the reward shop, for example, if you ever manage to gather enough tickets. The organization of the Azzar Faire wants to keep you entertained and playing for as long as possible.$B$BAh, you want me to explain how to get more Tickets? <Nixy looks you up and down and sighs.>$B$BSorry, it\'s just that you look like the type who claps when the attraction ends. You might even surprise me; you see, tickets are earned by p-l-a-y-i-n-g. Who would\'ve thought, right? The better you are, the more tickets the faire rewards you with. It\'s so simple that even Nast would understand... I suppose you can also get a few more tickets by taking advantage of the unfortunate souls around the island desperately looking for help. I won\'t be the one helping them, that\'s for sure; if you want to grovel for a couple of tickets, that\'s your problem.$B$BWhat else do you want to know? Don\'t you ever get tired? Where to redeem the tickets? Go see Mega, in the central tent. She\'ll inform you better, and you can leave me in peace.';
UPDATE `npc_text` SET `text0_1` = '嗯……拿来擦屁股？当然啦！比如说奖励商店，前提是你能攒够门票。阿扎尔集市的组织方希望让你一直有乐子、一直待下去。$B$B啊，你是想让我解释怎么拿到更多门票？<尼克斯上下打量了你一番，叹了口气。>$B$B抱歉，只是你看起来像那种演出结束后才鼓掌的人。说不定你还会让我意外；你看，门票是靠「玩」挣来的。谁能想到呢，对吧？你玩得越好，集市奖励你的门票就越多。简单到连纳斯特都能明白……我猜你也可以去帮岛上那些四处求助的倒霉蛋，从而多拿几张票。反正我是不会去帮他们的；你要是愿意低声下气换两张票，那是你的事。$B$B你还想知道什么？你就不觉得累吗？门票去哪兑换？去中央帐篷找梅加。她会讲得更清楚，也让我清净清净。' WHERE `ID` = 1200125 AND `text0_1` = 'Hm... for wiping your butt? Well, duh! For the reward shop, for example, if you ever manage to gather enough tickets. The organization of the Azzar Faire wants to keep you entertained and playing for as long as possible.$B$BAh, you want me to explain how to get more Tickets? <Nixy looks you up and down and sighs.>$B$BSorry, it\'s just that you look like the type who claps when the attraction ends. You might even surprise me; you see, tickets are earned by p-l-a-y-i-n-g. Who would\'ve thought, right? The better you are, the more tickets the faire rewards you with. It\'s so simple that even Nast would understand... I suppose you can also get a few more tickets by taking advantage of the unfortunate souls around the island desperately looking for help. I won\'t be the one helping them, that\'s for sure; if you want to grovel for a couple of tickets, that\'s your problem.$B$BWhat else do you want to know? Don\'t you ever get tired? Where to redeem the tickets? Go see Mega, in the central tent. She\'ll inform you better, and you can leave me in peace.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200125 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200125, 'zhCN', '嗯……拿来擦屁股？当然啦！比如说奖励商店，前提是你能攒够门票。阿扎尔集市的组织方希望让你一直有乐子、一直待下去。$B$B啊，你是想让我解释怎么拿到更多门票？<尼克斯上下打量了你一番，叹了口气。>$B$B抱歉，只是你看起来像那种演出结束后才鼓掌的人。说不定你还会让我意外；你看，门票是靠「玩」挣来的。谁能想到呢，对吧？你玩得越好，集市奖励你的门票就越多。简单到连纳斯特都能明白……我猜你也可以去帮岛上那些四处求助的倒霉蛋，从而多拿几张票。反正我是不会去帮他们的；你要是愿意低声下气换两张票，那是你的事。$B$B你还想知道什么？你就不觉得累吗？门票去哪兑换？去中央帐篷找梅加。她会讲得更清楚，也让我清净清净。', '嗯……拿来擦屁股？当然啦！比如说奖励商店，前提是你能攒够门票。阿扎尔集市的组织方希望让你一直有乐子、一直待下去。$B$B啊，你是想让我解释怎么拿到更多门票？<尼克斯上下打量了你一番，叹了口气。>$B$B抱歉，只是你看起来像那种演出结束后才鼓掌的人。说不定你还会让我意外；你看，门票是靠「玩」挣来的。谁能想到呢，对吧？你玩得越好，集市奖励你的门票就越多。简单到连纳斯特都能明白……我猜你也可以去帮岛上那些四处求助的倒霉蛋，从而多拿几张票。反正我是不会去帮他们的；你要是愿意低声下气换两张票，那是你的事。$B$B你还想知道什么？你就不觉得累吗？门票去哪兑换？去中央帐篷找梅加。她会讲得更清楚，也让我清净清净。');

-- npc_text: 2 field(s) on key {'ID': '1200128'}
UPDATE `npc_text` SET `text0_0` = '欢迎来到集市，访客。我叫法尔达。我在这里管理兽栏，因为这是我的天职。如果你需要有人照顾你的坐骑或宠物，找不到比我更尽心的人了。' WHERE `ID` = 1200128 AND `text0_0` = 'Welcome to the faire, visitor. My name is Faälda. I manage the stables here as it\'s my calling. If you need someone to take care of your mounts or pets, you won\'t find a more dedicated soul.';
UPDATE `npc_text` SET `text0_1` = '欢迎来到集市，访客。我叫法尔达。我在这里管理兽栏，因为这是我的天职。如果你需要有人照顾你的坐骑或宠物，找不到比我更尽心的人了。' WHERE `ID` = 1200128 AND `text0_1` = 'Welcome to the faire, visitor. My name is Faälda. I manage the stables here as it\'s my calling. If you need someone to take care of your mounts or pets, you won\'t find a more dedicated soul.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200128 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200128, 'zhCN', '欢迎来到集市，访客。我叫法尔达。我在这里管理兽栏，因为这是我的天职。如果你需要有人照顾你的坐骑或宠物，找不到比我更尽心的人了。', '欢迎来到集市，访客。我叫法尔达。我在这里管理兽栏，因为这是我的天职。如果你需要有人照顾你的坐骑或宠物，找不到比我更尽心的人了。');

-- npc_text: 2 field(s) on key {'ID': '1200129'}
UPDATE `npc_text` SET `text0_0` = '<这名精灵带着轻蔑打量你，仿佛在考虑拍死一只蚊子值不值得费这个劲。>$B$B一般情况下，我尽量避免提起自己的姓氏。我家里人希望如此。$B$B是阿尔达拉派你来嘲笑我的吗？' WHERE `ID` = 1200129 AND `text0_0` = '<The elf looks at you with disdain, like she\'s deciding if it\'s worth the effort to swat a mosquito.>$B$BI don\'t usually flaunt my surname if I can avoid it. My family prefers it that way.$B$BDid Aldara send you to mock me?';
UPDATE `npc_text` SET `text0_1` = '<这名精灵带着轻蔑打量你，仿佛在考虑拍死一只蚊子值不值得费这个劲。>$B$B一般情况下，我尽量避免提起自己的姓氏。我家里人希望如此。$B$B是阿尔达拉派你来嘲笑我的吗？' WHERE `ID` = 1200129 AND `text0_1` = '<The elf looks at you with disdain, like she\'s deciding if it\'s worth the effort to swat a mosquito.>$B$BI don\'t usually flaunt my surname if I can avoid it. My family prefers it that way.$B$BDid Aldara send you to mock me?';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200129 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200129, 'zhCN', '<这名精灵带着轻蔑打量你，仿佛在考虑拍死一只蚊子值不值得费这个劲。>$B$B一般情况下，我尽量避免提起自己的姓氏。我家里人希望如此。$B$B是阿尔达拉派你来嘲笑我的吗？', '<这名精灵带着轻蔑打量你，仿佛在考虑拍死一只蚊子值不值得费这个劲。>$B$B一般情况下，我尽量避免提起自己的姓氏。我家里人希望如此。$B$B是阿尔达拉派你来嘲笑我的吗？');

-- npc_text: 2 field(s) on key {'ID': '1200130'}
UPDATE `npc_text` SET `text0_0` = '动物是我能想到的最好的陪伴。哪怕是最凶猛的野兽，也比大多数人更懂得爱。$B$B<法尔达的话语里满是深深的怨恨。>' WHERE `ID` = 1200130 AND `text0_0` = 'Animals are the best company I could ask for. Even the most violent beasts are better equipped for love than most people.$B$B<Faälda\'s words are filled with deep resentment.>';
UPDATE `npc_text` SET `text0_1` = '动物是我能想到的最好的陪伴。哪怕是最凶猛的野兽，也比大多数人更懂得爱。$B$B<法尔达的话语里满是深深的怨恨。>' WHERE `ID` = 1200130 AND `text0_1` = 'Animals are the best company I could ask for. Even the most violent beasts are better equipped for love than most people.$B$B<Faälda\'s words are filled with deep resentment.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200130 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200130, 'zhCN', '动物是我能想到的最好的陪伴。哪怕是最凶猛的野兽，也比大多数人更懂得爱。$B$B<法尔达的话语里满是深深的怨恨。>', '动物是我能想到的最好的陪伴。哪怕是最凶猛的野兽，也比大多数人更懂得爱。$B$B<法尔达的话语里满是深深的怨恨。>');

-- npc_text: 2 field(s) on key {'ID': '1200144'}
UPDATE `npc_text` SET `text0_0` = '在 A.B.Y.S.S. 里，目标只有一个：不惜一切代价活下来！$B$B每场比赛开始时你都有三条命。每次掉进深渊就会失去一条。命全没了……游戏就结束了！$B$B但最妙的是：没有两场比赛是相同的！$B$B每局开始都会随机出现一种敌方实体。每一种都有自己的能力、行为和攻击模式，且会随着比赛推进而进化。你最好保持警觉、随机应变！$B$B浮空平台每局也不一样。而且别太放松，它们可能在你脚下崩塌，逼你认真斟酌每一次跳跃。不过别担心！过一会儿它们会重新出现。即便如此，想活下来，你仍然需要快速的反应、良好的站位和精准的跳跃。$B$B还不止这些！小游戏的环境也每局不同，让每次体验都更精彩。$B$B以为这样就够随机了？哈！最精彩的部分还没来呢。你会和其他玩家同场竞技，而且是很多人！每个人都有各自的打法，行为也各不相同。他们的选择可能帮你……也可能在你最意想不到的时候让你丢一条命。$B$B这就是 A.B.Y.S.S.！一场真正了不起的模拟！' WHERE `ID` = 1200144 AND `text0_0` = 'In A.B.Y.S.S., there\'s only one goal: survive at all costs!$B$BYou start each match with three lives. Every time you fall into the abyss, you\'ll lose one. And once they\'re gone... it\'s game over for you!$B$BBut here\'s the best part: no two matches are ever the same!$B$BAt the start of every game, a random enemy entity will appear. Each one has its own unique abilities, behaviors, and attack patterns, which evolve as the match progresses. You\'d better stay sharp and adapt on the fly!$B$BThe floating platforms are also different every game. And don\'t get too comfortable, they can collapse beneath your feet, forcing you to carefully think through every jump. Don\'t worry, though! After a while, they\'ll reappear. Even so, you\'ll need quick reflexes, good positioning, and precise jumping skills if you want to survive.$B$BAnd that\'s not all! The minigame\'s environment also changes from match to match, making every experience even more spectacular.$B$BThink that\'s enough randomness? Ha! The best part is yet to come. You\'ll be playing alongside other players. Lots of them! And since everyone has their own way of playing, they\'ll all behave differently. Their decisions might help you... or cost you a life when you least expect it.$B$BThat\'s A.B.Y.S.S.! A truly awesome simulation!';
UPDATE `npc_text` SET `text0_1` = '在 A.B.Y.S.S. 里，目标只有一个：不惜一切代价活下来！$B$B每场比赛开始时你都有三条命。每次掉进深渊就会失去一条。命全没了……游戏就结束了！$B$B但最妙的是：没有两场比赛是相同的！$B$B每局开始都会随机出现一种敌方实体。每一种都有自己的能力、行为和攻击模式，且会随着比赛推进而进化。你最好保持警觉、随机应变！$B$B浮空平台每局也不一样。而且别太放松，它们可能在你脚下崩塌，逼你认真斟酌每一次跳跃。不过别担心！过一会儿它们会重新出现。即便如此，想活下来，你仍然需要快速的反应、良好的站位和精准的跳跃。$B$B还不止这些！小游戏的环境也每局不同，让每次体验都更精彩。$B$B以为这样就够随机了？哈！最精彩的部分还没来呢。你会和其他玩家同场竞技，而且是很多人！每个人都有各自的打法，行为也各不相同。他们的选择可能帮你……也可能在你最意想不到的时候让你丢一条命。$B$B这就是 A.B.Y.S.S.！一场真正了不起的模拟！' WHERE `ID` = 1200144 AND `text0_1` = 'In A.B.Y.S.S., there\'s only one goal: survive at all costs!$B$BYou start each match with three lives. Every time you fall into the abyss, you\'ll lose one. And once they\'re gone... it\'s game over for you!$B$BBut here\'s the best part: no two matches are ever the same!$B$BAt the start of every game, a random enemy entity will appear. Each one has its own unique abilities, behaviors, and attack patterns, which evolve as the match progresses. You\'d better stay sharp and adapt on the fly!$B$BThe floating platforms are also different every game. And don\'t get too comfortable, they can collapse beneath your feet, forcing you to carefully think through every jump. Don\'t worry, though! After a while, they\'ll reappear. Even so, you\'ll need quick reflexes, good positioning, and precise jumping skills if you want to survive.$B$BAnd that\'s not all! The minigame\'s environment also changes from match to match, making every experience even more spectacular.$B$BThink that\'s enough randomness? Ha! The best part is yet to come. You\'ll be playing alongside other players. Lots of them! And since everyone has their own way of playing, they\'ll all behave differently. Their decisions might help you... or cost you a life when you least expect it.$B$BThat\'s A.B.Y.S.S.! A truly awesome simulation!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200144 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200144, 'zhCN', '在 A.B.Y.S.S. 里，目标只有一个：不惜一切代价活下来！$B$B每场比赛开始时你都有三条命。每次掉进深渊就会失去一条。命全没了……游戏就结束了！$B$B但最妙的是：没有两场比赛是相同的！$B$B每局开始都会随机出现一种敌方实体。每一种都有自己的能力、行为和攻击模式，且会随着比赛推进而进化。你最好保持警觉、随机应变！$B$B浮空平台每局也不一样。而且别太放松，它们可能在你脚下崩塌，逼你认真斟酌每一次跳跃。不过别担心！过一会儿它们会重新出现。即便如此，想活下来，你仍然需要快速的反应、良好的站位和精准的跳跃。$B$B还不止这些！小游戏的环境也每局不同，让每次体验都更精彩。$B$B以为这样就够随机了？哈！最精彩的部分还没来呢。你会和其他玩家同场竞技，而且是很多人！每个人都有各自的打法，行为也各不相同。他们的选择可能帮你……也可能在你最意想不到的时候让你丢一条命。$B$B这就是 A.B.Y.S.S.！一场真正了不起的模拟！', '在 A.B.Y.S.S. 里，目标只有一个：不惜一切代价活下来！$B$B每场比赛开始时你都有三条命。每次掉进深渊就会失去一条。命全没了……游戏就结束了！$B$B但最妙的是：没有两场比赛是相同的！$B$B每局开始都会随机出现一种敌方实体。每一种都有自己的能力、行为和攻击模式，且会随着比赛推进而进化。你最好保持警觉、随机应变！$B$B浮空平台每局也不一样。而且别太放松，它们可能在你脚下崩塌，逼你认真斟酌每一次跳跃。不过别担心！过一会儿它们会重新出现。即便如此，想活下来，你仍然需要快速的反应、良好的站位和精准的跳跃。$B$B还不止这些！小游戏的环境也每局不同，让每次体验都更精彩。$B$B以为这样就够随机了？哈！最精彩的部分还没来呢。你会和其他玩家同场竞技，而且是很多人！每个人都有各自的打法，行为也各不相同。他们的选择可能帮你……也可能在你最意想不到的时候让你丢一条命。$B$B这就是 A.B.Y.S.S.！一场真正了不起的模拟！');

-- npc_text: 2 field(s) on key {'ID': '1200145'}
UPDATE `npc_text` SET `text0_0` = '好坚定的眼神！你准备好挑战弹壳破袭战机甲了，对吧？' WHERE `ID` = 1200145 AND `text0_0` = 'What a determined look! You\'re ready to tackle Bullet Romper, aren\'t you?';
UPDATE `npc_text` SET `text0_1` = '好坚定的眼神！你准备好挑战弹壳破袭战机甲了，对吧？' WHERE `ID` = 1200145 AND `text0_1` = 'What a determined look! You\'re ready to tackle Bullet Romper, aren\'t you?';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200145 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200145, 'zhCN', '好坚定的眼神！你准备好挑战弹壳破袭战机甲了，对吧？', '好坚定的眼神！你准备好挑战弹壳破袭战机甲了，对吧？');

-- npc_text: 2 field(s) on key {'ID': '1200146'}
UPDATE `npc_text` SET `text0_0` = '驾驶机甲，你的目标是击倒敌方恶魔——但别指望这轻松愉快！那个恶魔袖子里藏着几招阴的。它会用邪能球轰你，你得拼命躲开（因为不躲就没命了），还会放出火焰漩涡，你得把它们扑灭，否则就等着被烤焦吧。$B$B你的机甲配有两种火力：基本射击用于常规开火，超级射击则用于真正需要爆发的时候。另外你还有一个推进器，能让机甲升空几秒钟。你得掌握时机，并为每种情况找出最佳应对！等你熟练掌握普通模式后，如果自觉够胆，就调成极限模式，看看你到底是什么成色！' WHERE `ID` = 1200146 AND `text0_0` = 'Piloting a mecha, your purpose is to take down the enemy demon—but don’t expect it to be a walk in the park! That demon’s got a few nasty tricks up its sleeve. It’ll bombard you with fel energy orbs that you’ll need to dodge like your life depends on it (because it does), and it’ll unleash fiery vortices that you’ll have to smother unless you want to end up extra crispy.$B$BYour mecha’s armed with two types of firepower: the basic shot for regular pew-pew action, and the super shot for when you really need to pack a punch. Plus, you’ve got a boost that lets your mecha take to the skies for a few precious seconds. You’ll need to master the timing and figure out the best move for every situation! Once you’ve got normal mode down, if you’re feeling brave, crank it up to extreme mode and see what you’re really made of!';
UPDATE `npc_text` SET `text0_1` = '驾驶机甲，你的目标是击倒敌方恶魔——但别指望这轻松愉快！那个恶魔袖子里藏着几招阴的。它会用邪能球轰你，你得拼命躲开（因为不躲就没命了），还会放出火焰漩涡，你得把它们扑灭，否则就等着被烤焦吧。$B$B你的机甲配有两种火力：基本射击用于常规开火，超级射击则用于真正需要爆发的时候。另外你还有一个推进器，能让机甲升空几秒钟。你得掌握时机，并为每种情况找出最佳应对！等你熟练掌握普通模式后，如果自觉够胆，就调成极限模式，看看你到底是什么成色！' WHERE `ID` = 1200146 AND `text0_1` = 'Piloting a mecha, your purpose is to take down the enemy demon—but don’t expect it to be a walk in the park! That demon’s got a few nasty tricks up its sleeve. It’ll bombard you with fel energy orbs that you’ll need to dodge like your life depends on it (because it does), and it’ll unleash fiery vortices that you’ll have to smother unless you want to end up extra crispy.$B$BYour mecha’s armed with two types of firepower: the basic shot for regular pew-pew action, and the super shot for when you really need to pack a punch. Plus, you’ve got a boost that lets your mecha take to the skies for a few precious seconds. You’ll need to master the timing and figure out the best move for every situation! Once you’ve got normal mode down, if you’re feeling brave, crank it up to extreme mode and see what you’re really made of!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200146 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200146, 'zhCN', '驾驶机甲，你的目标是击倒敌方恶魔——但别指望这轻松愉快！那个恶魔袖子里藏着几招阴的。它会用邪能球轰你，你得拼命躲开（因为不躲就没命了），还会放出火焰漩涡，你得把它们扑灭，否则就等着被烤焦吧。$B$B你的机甲配有两种火力：基本射击用于常规开火，超级射击则用于真正需要爆发的时候。另外你还有一个推进器，能让机甲升空几秒钟。你得掌握时机，并为每种情况找出最佳应对！等你熟练掌握普通模式后，如果自觉够胆，就调成极限模式，看看你到底是什么成色！', '驾驶机甲，你的目标是击倒敌方恶魔——但别指望这轻松愉快！那个恶魔袖子里藏着几招阴的。它会用邪能球轰你，你得拼命躲开（因为不躲就没命了），还会放出火焰漩涡，你得把它们扑灭，否则就等着被烤焦吧。$B$B你的机甲配有两种火力：基本射击用于常规开火，超级射击则用于真正需要爆发的时候。另外你还有一个推进器，能让机甲升空几秒钟。你得掌握时机，并为每种情况找出最佳应对！等你熟练掌握普通模式后，如果自觉够胆，就调成极限模式，看看你到底是什么成色！');

-- npc_text: 2 field(s) on key {'ID': '1200147'}
UPDATE `npc_text` SET `text0_0` = '这座岛屿的魔力，在其石质深处带着暗影的色彩。黑暗之源在它的梦境中躁动，潜行着、嗅探着。$b$b你渴望一场与众不同的体验吗？地精们资助了我对这些暗影的研究，条件是必须把我的发现变成一项能赚钱的游乐项目。$b$b我的旅程还远未结束。也许你可以帮我一把？' WHERE `ID` = 1200147 AND `text0_0` = 'The magic emanating from this island is tinged with shadows in its stony depths. The source of darkness stirs in its dreams, slinking and nosing about.$b$bDo you crave an experience unlike any other? The goblins have funded my research into these shadows, with the condition that my discoveries turn into a profitable attraction.$b$bMy journey is far from over. Perhaps you could assist me?';
UPDATE `npc_text` SET `text0_1` = '这座岛屿的魔力，在其石质深处带着暗影的色彩。黑暗之源在它的梦境中躁动，潜行着、嗅探着。$b$b你渴望一场与众不同的体验吗？地精们资助了我对这些暗影的研究，条件是必须把我的发现变成一项能赚钱的游乐项目。$b$b我的旅程还远未结束。也许你可以帮我一把？' WHERE `ID` = 1200147 AND `text0_1` = 'The magic emanating from this island is tinged with shadows in its stony depths. The source of darkness stirs in its dreams, slinking and nosing about.$b$bDo you crave an experience unlike any other? The goblins have funded my research into these shadows, with the condition that my discoveries turn into a profitable attraction.$b$bMy journey is far from over. Perhaps you could assist me?';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200147 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200147, 'zhCN', '这座岛屿的魔力，在其石质深处带着暗影的色彩。黑暗之源在它的梦境中躁动，潜行着、嗅探着。$b$b你渴望一场与众不同的体验吗？地精们资助了我对这些暗影的研究，条件是必须把我的发现变成一项能赚钱的游乐项目。$b$b我的旅程还远未结束。也许你可以帮我一把？', '这座岛屿的魔力，在其石质深处带着暗影的色彩。黑暗之源在它的梦境中躁动，潜行着、嗅探着。$b$b你渴望一场与众不同的体验吗？地精们资助了我对这些暗影的研究，条件是必须把我的发现变成一项能赚钱的游乐项目。$b$b我的旅程还远未结束。也许你可以帮我一把？');

-- npc_text: 2 field(s) on key {'ID': '1200148'}
UPDATE `npc_text` SET `text0_0` = '这款游戏的阴郁灵感来自远在岛屿被测绘之前的那场惨剧。它重现了一群大胆——或许该说是愚蠢——的矮人考古学家深入这片被诅咒之地的深处、直视虚空深渊的那一刻。$b$b暗影之眼正是一场以此为基础的合作玩法。进入帐篷后，目标是在虚空追上你之前收集尽可能多的光明水晶。你必须坚持到虚空那贪婪的注视最终消散。$b$b在虚空持续而压抑的注视下，你永远不能停下奔跑。如果虚空的魔爪抓住了你，只有同伴的干预才能让你脱身。记住这一点：你们之中只要有一个人活着出去，就算完成任务。$b$b' WHERE `ID` = 1200148 AND `text0_0` = 'The grim inspiration for this game stems from the tragedy that occurred long before the island was even charted. It recalls the moment when a group of daring, or perhaps foolish, Dwarven archaeologists ventured into the cursed locale\'s depths and gazed directly into the Void\'s abyss.$b$bThe Shadoweye is a cooperative experience founded upon this event. Once inside the tent, the objective is to collect the maximum number of Light Crystals before the Void reaches you. You must hold out until the Void\'s insatiable gaze finally fades away.$b$bUnder the constant and oppressive watch of the Void, you can never stop running. If the Void\'s grasp reaches you, only the intervention of your companions can set you free. Remember this: it is enough for just one of your number to emerge alive to complete the mission.$b$b';
UPDATE `npc_text` SET `text0_1` = '这款游戏的阴郁灵感来自远在岛屿被测绘之前的那场惨剧。它重现了一群大胆——或许该说是愚蠢——的矮人考古学家深入这片被诅咒之地的深处、直视虚空深渊的那一刻。$b$b暗影之眼正是一场以此为基础的合作玩法。进入帐篷后，目标是在虚空追上你之前收集尽可能多的光明水晶。你必须坚持到虚空那贪婪的注视最终消散。$b$b在虚空持续而压抑的注视下，你永远不能停下奔跑。如果虚空的魔爪抓住了你，只有同伴的干预才能让你脱身。记住这一点：你们之中只要有一个人活着出去，就算完成任务。$b$b' WHERE `ID` = 1200148 AND `text0_1` = 'The grim inspiration for this game stems from the tragedy that occurred long before the island was even charted. It recalls the moment when a group of daring, or perhaps foolish, Dwarven archaeologists ventured into the cursed locale\'s depths and gazed directly into the Void\'s abyss.$b$bThe Shadoweye is a cooperative experience founded upon this event. Once inside the tent, the objective is to collect the maximum number of Light Crystals before the Void reaches you. You must hold out until the Void\'s insatiable gaze finally fades away.$b$bUnder the constant and oppressive watch of the Void, you can never stop running. If the Void\'s grasp reaches you, only the intervention of your companions can set you free. Remember this: it is enough for just one of your number to emerge alive to complete the mission.$b$b';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200148 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200148, 'zhCN', '这款游戏的阴郁灵感来自远在岛屿被测绘之前的那场惨剧。它重现了一群大胆——或许该说是愚蠢——的矮人考古学家深入这片被诅咒之地的深处、直视虚空深渊的那一刻。$b$b暗影之眼正是一场以此为基础的合作玩法。进入帐篷后，目标是在虚空追上你之前收集尽可能多的光明水晶。你必须坚持到虚空那贪婪的注视最终消散。$b$b在虚空持续而压抑的注视下，你永远不能停下奔跑。如果虚空的魔爪抓住了你，只有同伴的干预才能让你脱身。记住这一点：你们之中只要有一个人活着出去，就算完成任务。$b$b', '这款游戏的阴郁灵感来自远在岛屿被测绘之前的那场惨剧。它重现了一群大胆——或许该说是愚蠢——的矮人考古学家深入这片被诅咒之地的深处、直视虚空深渊的那一刻。$b$b暗影之眼正是一场以此为基础的合作玩法。进入帐篷后，目标是在虚空追上你之前收集尽可能多的光明水晶。你必须坚持到虚空那贪婪的注视最终消散。$b$b在虚空持续而压抑的注视下，你永远不能停下奔跑。如果虚空的魔爪抓住了你，只有同伴的干预才能让你脱身。记住这一点：你们之中只要有一个人活着出去，就算完成任务。$b$b');

-- npc_text: 2 field(s) on key {'ID': '1200149'}
UPDATE `npc_text` SET `text0_0` = '踩下油门，点燃彩虹赛道。私下跟你说，你在里面体验到的投影，是整座集市里最逼真的，远远超过其他。$b$b不过记住，这毕竟还是地精科技，它的可靠性有时……有点不太稳定。' WHERE `ID` = 1200149 AND `text0_0` = 'Step on the gas and burn the rainbow track. Between you and me, the projection you\'ll experience in there is the most realistic in the entire faire by far.$b$bMind you, this is still goblin technology, and its reliability is, at times... a bit erratic.';
UPDATE `npc_text` SET `text0_1` = '踩下油门，点燃彩虹赛道。私下跟你说，你在里面体验到的投影，是整座集市里最逼真的，远远超过其他。$b$b不过记住，这毕竟还是地精科技，它的可靠性有时……有点不太稳定。' WHERE `ID` = 1200149 AND `text0_1` = 'Step on the gas and burn the rainbow track. Between you and me, the projection you\'ll experience in there is the most realistic in the entire faire by far.$b$bMind you, this is still goblin technology, and its reliability is, at times... a bit erratic.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200149 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200149, 'zhCN', '踩下油门，点燃彩虹赛道。私下跟你说，你在里面体验到的投影，是整座集市里最逼真的，远远超过其他。$b$b不过记住，这毕竟还是地精科技，它的可靠性有时……有点不太稳定。', '踩下油门，点燃彩虹赛道。私下跟你说，你在里面体验到的投影，是整座集市里最逼真的，远远超过其他。$b$b不过记住，这毕竟还是地精科技，它的可靠性有时……有点不太稳定。');

-- npc_text: 2 field(s) on key {'ID': '1200150'}
UPDATE `npc_text` SET `text0_0` = '亲身体验比解释容易多了，孩子。你要怎么形容明明垫底，却突然走运摸到一颗神秘骰子、把车变成火箭的感觉？$b$b或者你召唤出一场雷暴，让所有对手都变小、变慢？$b$b或者朝那个傲慢地占着第一名的人发射一枚巨型爆竹？$b$b或者在赛道上泼一片焦油，让所有人滑倒？$b$b或者送某人一颗又大又好的炸弹？$b$b或者在你正需要的时候获得速度加成？$b$b这么多能力和狂野的组合，没有两场比赛是相同的！' WHERE `ID` = 1200150 AND `text0_0` = 'It\'s easier to live it than to explain it, kid. How do you even put into words what it’s like to be dead last, then suddenly luck hands you a mystery dice that turns your car into a rocket?$b$bOr when you summon a lightning storm that shrinks and slows down all your rivals?$b$bOr launching a massive firecracker at the guy smugly holding first place?$b$bOr dropping a slick of tar on the track that trips everyone up?$b$bOr gifting someone a nice, big bomb?$b$bOr getting a speed boost just when you need it?$b$bWith so many abilities and wild combos, no two races are ever the same!';
UPDATE `npc_text` SET `text0_1` = '亲身体验比解释容易多了，孩子。你要怎么形容明明垫底，却突然走运摸到一颗神秘骰子、把车变成火箭的感觉？$b$b或者你召唤出一场雷暴，让所有对手都变小、变慢？$b$b或者朝那个傲慢地占着第一名的人发射一枚巨型爆竹？$b$b或者在赛道上泼一片焦油，让所有人滑倒？$b$b或者送某人一颗又大又好的炸弹？$b$b或者在你正需要的时候获得速度加成？$b$b这么多能力和狂野的组合，没有两场比赛是相同的！' WHERE `ID` = 1200150 AND `text0_1` = 'It\'s easier to live it than to explain it, kid. How do you even put into words what it’s like to be dead last, then suddenly luck hands you a mystery dice that turns your car into a rocket?$b$bOr when you summon a lightning storm that shrinks and slows down all your rivals?$b$bOr launching a massive firecracker at the guy smugly holding first place?$b$bOr dropping a slick of tar on the track that trips everyone up?$b$bOr gifting someone a nice, big bomb?$b$bOr getting a speed boost just when you need it?$b$bWith so many abilities and wild combos, no two races are ever the same!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200150 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200150, 'zhCN', '亲身体验比解释容易多了，孩子。你要怎么形容明明垫底，却突然走运摸到一颗神秘骰子、把车变成火箭的感觉？$b$b或者你召唤出一场雷暴，让所有对手都变小、变慢？$b$b或者朝那个傲慢地占着第一名的人发射一枚巨型爆竹？$b$b或者在赛道上泼一片焦油，让所有人滑倒？$b$b或者送某人一颗又大又好的炸弹？$b$b或者在你正需要的时候获得速度加成？$b$b这么多能力和狂野的组合，没有两场比赛是相同的！', '亲身体验比解释容易多了，孩子。你要怎么形容明明垫底，却突然走运摸到一颗神秘骰子、把车变成火箭的感觉？$b$b或者你召唤出一场雷暴，让所有对手都变小、变慢？$b$b或者朝那个傲慢地占着第一名的人发射一枚巨型爆竹？$b$b或者在赛道上泼一片焦油，让所有人滑倒？$b$b或者送某人一颗又大又好的炸弹？$b$b或者在你正需要的时候获得速度加成？$b$b这么多能力和狂野的组合，没有两场比赛是相同的！');

-- npc_text: 2 field(s) on key {'ID': '1200151'}
UPDATE `npc_text` SET `text0_0` = '哦，我可怜的蜗牛！我本来设计了一项了不起的游乐项目：让游客下注的蜗牛赛跑。可惜因为工期和预算削减，它被取消了。现在我只能想办法回本。$B$B你有兴趣买下我的一只明星样本吗？' WHERE `ID` = 1200151 AND `text0_0` = 'Oh, my poor snails! I had designed a magnificent attraction: a snail race where visitors could place bets. But, due to issues with time and budget cuts, it was canceled. Now, I\'m trying to recoup the investment.$B$BAre you interested in acquiring one of my star specimens?';
UPDATE `npc_text` SET `text0_1` = '哦，我可怜的蜗牛！我本来设计了一项了不起的游乐项目：让游客下注的蜗牛赛跑。可惜因为工期和预算削减，它被取消了。现在我只能想办法回本。$B$B你有兴趣买下我的一只明星样本吗？' WHERE `ID` = 1200151 AND `text0_1` = 'Oh, my poor snails! I had designed a magnificent attraction: a snail race where visitors could place bets. But, due to issues with time and budget cuts, it was canceled. Now, I\'m trying to recoup the investment.$B$BAre you interested in acquiring one of my star specimens?';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200151 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200151, 'zhCN', '哦，我可怜的蜗牛！我本来设计了一项了不起的游乐项目：让游客下注的蜗牛赛跑。可惜因为工期和预算削减，它被取消了。现在我只能想办法回本。$B$B你有兴趣买下我的一只明星样本吗？', '哦，我可怜的蜗牛！我本来设计了一项了不起的游乐项目：让游客下注的蜗牛赛跑。可惜因为工期和预算削减，它被取消了。现在我只能想办法回本。$B$B你有兴趣买下我的一只明星样本吗？');

-- npc_text: 2 field(s) on key {'ID': '1200153'}
UPDATE `npc_text` SET `text0_0` = '砰！该射鸭子了。十个专家里有九个都认同，这是最健康的解压方式。也能修补受伤的自尊心。' WHERE `ID` = 1200153 AND `text0_0` = 'BOOM! Time to blast ducks. Nine out of ten experts agree it\'s the healthiest way to blow off steam. And to repair a wounded ego.';
UPDATE `npc_text` SET `text0_1` = '砰！该射鸭子了。十个专家里有九个都认同，这是最健康的解压方式。也能修补受伤的自尊心。' WHERE `ID` = 1200153 AND `text0_1` = 'BOOM! Time to blast ducks. Nine out of ten experts agree it\'s the healthiest way to blow off steam. And to repair a wounded ego.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200153 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200153, 'zhCN', '砰！该射鸭子了。十个专家里有九个都认同，这是最健康的解压方式。也能修补受伤的自尊心。', '砰！该射鸭子了。十个专家里有九个都认同，这是最健康的解压方式。也能修补受伤的自尊心。');

-- npc_text: 2 field(s) on key {'ID': '1200154'}
UPDATE `npc_text` SET `text0_0` = '每射杀一只鸭子，你得到 +1 分。如果你能打倒金鸭子，得 +50 分。如果不小心打中炸弹，它会爆炸，你会被扣 -20 分。偶尔会出现青蛙，朝大炮吐口水直到把它们毁掉。你必须小心对付它们，尽快射杀。至于熊，更要小心！$B$B你的目标是在所有大炮被毁之前拿到最高分。你可以单人玩，也可以和朋友一起，但记住：玩家越多，我就把难度调得越高。$B$B青蛙可从来不会少……' WHERE `ID` = 1200154 AND `text0_0` = 'For every duck you kill, you get +1 point. If you manage to take down the golden duck, you get +50 points. If you accidentally hit a bomb, it will explode, and you lose -20 points. Occasionally, frogs will appear and spit at the cannons until they destroy them. You’ll need to be careful with them and kill them quickly. And even more careful with the bears!$B$BYour goal is to try to get the highest score before all the cannons are destroyed. You can play solo or with friends, but keep in mind that the more players, the harder I’ll make things.$B$BThere’s no shortage of frogs…';
UPDATE `npc_text` SET `text0_1` = '每射杀一只鸭子，你得到 +1 分。如果你能打倒金鸭子，得 +50 分。如果不小心打中炸弹，它会爆炸，你会被扣 -20 分。偶尔会出现青蛙，朝大炮吐口水直到把它们毁掉。你必须小心对付它们，尽快射杀。至于熊，更要小心！$B$B你的目标是在所有大炮被毁之前拿到最高分。你可以单人玩，也可以和朋友一起，但记住：玩家越多，我就把难度调得越高。$B$B青蛙可从来不会少……' WHERE `ID` = 1200154 AND `text0_1` = 'For every duck you kill, you get +1 point. If you manage to take down the golden duck, you get +50 points. If you accidentally hit a bomb, it will explode, and you lose -20 points. Occasionally, frogs will appear and spit at the cannons until they destroy them. You’ll need to be careful with them and kill them quickly. And even more careful with the bears!$B$BYour goal is to try to get the highest score before all the cannons are destroyed. You can play solo or with friends, but keep in mind that the more players, the harder I’ll make things.$B$BThere’s no shortage of frogs…';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200154 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200154, 'zhCN', '每射杀一只鸭子，你得到 +1 分。如果你能打倒金鸭子，得 +50 分。如果不小心打中炸弹，它会爆炸，你会被扣 -20 分。偶尔会出现青蛙，朝大炮吐口水直到把它们毁掉。你必须小心对付它们，尽快射杀。至于熊，更要小心！$B$B你的目标是在所有大炮被毁之前拿到最高分。你可以单人玩，也可以和朋友一起，但记住：玩家越多，我就把难度调得越高。$B$B青蛙可从来不会少……', '每射杀一只鸭子，你得到 +1 分。如果你能打倒金鸭子，得 +50 分。如果不小心打中炸弹，它会爆炸，你会被扣 -20 分。偶尔会出现青蛙，朝大炮吐口水直到把它们毁掉。你必须小心对付它们，尽快射杀。至于熊，更要小心！$B$B你的目标是在所有大炮被毁之前拿到最高分。你可以单人玩，也可以和朋友一起，但记住：玩家越多，我就把难度调得越高。$B$B青蛙可从来不会少……');

-- npc_text: 2 field(s) on key {'ID': '1200155'}
UPDATE `npc_text` SET `text0_0` = '别的游戏锻炼的是你的准头、策略或平衡，但没有一项能像我这款垂直攀登一样全面。你会发现每跑完一轮，腿都在发抖！相信我，这是最快练出我这种身材的办法。' WHERE `ID` = 1200155 AND `text0_0` = 'In other games, you\'ll exercise your aim, strategy, or balance, but none offer such a complete workout as my Vertical Ascent. You\'ll see how your legs shake at the end of each circuit! Believe me, this is the quickest way to get a booty like mine.';
UPDATE `npc_text` SET `text0_1` = '别的游戏锻炼的是你的准头、策略或平衡，但没有一项能像我这款垂直攀登一样全面。你会发现每跑完一轮，腿都在发抖！相信我，这是最快练出我这种身材的办法。' WHERE `ID` = 1200155 AND `text0_1` = 'In other games, you\'ll exercise your aim, strategy, or balance, but none offer such a complete workout as my Vertical Ascent. You\'ll see how your legs shake at the end of each circuit! Believe me, this is the quickest way to get a booty like mine.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200155 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200155, 'zhCN', '别的游戏锻炼的是你的准头、策略或平衡，但没有一项能像我这款垂直攀登一样全面。你会发现每跑完一轮，腿都在发抖！相信我，这是最快练出我这种身材的办法。', '别的游戏锻炼的是你的准头、策略或平衡，但没有一项能像我这款垂直攀登一样全面。你会发现每跑完一轮，腿都在发抖！相信我，这是最快练出我这种身材的办法。');

-- npc_text: 2 field(s) on key {'ID': '1200156'}
UPDATE `npc_text` SET `text0_0` = '当然！小时候，家里人总抱怨我像个假小子。什么都爬。我都不知道自己怎么没把脑袋摔开……$B$B总之，我一直热爱这项运动。在科赞，我经营过一家平台跳跃场地，但那里的可能性比在阿扎尔集市这里有限得多。得益于岛屿潜伏的魔力，我可以让障碍物漂浮起来，设计出复杂得多的路线。$B$B目前你可以体验八条主题路线：铁、航海、恶魔、地精、纳迦、德鲁伊、泰坦和巨魔。当然，所有障碍都只是我公司艺术家用黏土塑造的道具。弄坏了不用担心。我会给你开账单，但价格不会太离谱。' WHERE `ID` = 1200156 AND `text0_0` = 'Of course! As a child, my family always complained that I was a tomboy. I climbed everything I could. I don\'t know how I managed to not crack my skull open…$B$BAnyway, I\'ve always loved this sport. In Kezan, I managed a platform jumping facility, but the possibilities were much more limited than here, at the Azzar Faire. Thanks to the island\'s latent magic, I can levitate the obstacles and design much more intricate circuits.$B$BRight now, you can enjoy eight circuits with different themes: iron, nautical, demonic, gnomish, naga, druidic, titanic, and troll. Of course, all obstacles are just props sculpted in clay by the artists of my company. Don\'t worry if you break something. I\'ll bill you, but it won\'t be an abusive price.';
UPDATE `npc_text` SET `text0_1` = '当然！小时候，家里人总抱怨我像个假小子。什么都爬。我都不知道自己怎么没把脑袋摔开……$B$B总之，我一直热爱这项运动。在科赞，我经营过一家平台跳跃场地，但那里的可能性比在阿扎尔集市这里有限得多。得益于岛屿潜伏的魔力，我可以让障碍物漂浮起来，设计出复杂得多的路线。$B$B目前你可以体验八条主题路线：铁、航海、恶魔、地精、纳迦、德鲁伊、泰坦和巨魔。当然，所有障碍都只是我公司艺术家用黏土塑造的道具。弄坏了不用担心。我会给你开账单，但价格不会太离谱。' WHERE `ID` = 1200156 AND `text0_1` = 'Of course! As a child, my family always complained that I was a tomboy. I climbed everything I could. I don\'t know how I managed to not crack my skull open…$B$BAnyway, I\'ve always loved this sport. In Kezan, I managed a platform jumping facility, but the possibilities were much more limited than here, at the Azzar Faire. Thanks to the island\'s latent magic, I can levitate the obstacles and design much more intricate circuits.$B$BRight now, you can enjoy eight circuits with different themes: iron, nautical, demonic, gnomish, naga, druidic, titanic, and troll. Of course, all obstacles are just props sculpted in clay by the artists of my company. Don\'t worry if you break something. I\'ll bill you, but it won\'t be an abusive price.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200156 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200156, 'zhCN', '当然！小时候，家里人总抱怨我像个假小子。什么都爬。我都不知道自己怎么没把脑袋摔开……$B$B总之，我一直热爱这项运动。在科赞，我经营过一家平台跳跃场地，但那里的可能性比在阿扎尔集市这里有限得多。得益于岛屿潜伏的魔力，我可以让障碍物漂浮起来，设计出复杂得多的路线。$B$B目前你可以体验八条主题路线：铁、航海、恶魔、地精、纳迦、德鲁伊、泰坦和巨魔。当然，所有障碍都只是我公司艺术家用黏土塑造的道具。弄坏了不用担心。我会给你开账单，但价格不会太离谱。', '当然！小时候，家里人总抱怨我像个假小子。什么都爬。我都不知道自己怎么没把脑袋摔开……$B$B总之，我一直热爱这项运动。在科赞，我经营过一家平台跳跃场地，但那里的可能性比在阿扎尔集市这里有限得多。得益于岛屿潜伏的魔力，我可以让障碍物漂浮起来，设计出复杂得多的路线。$B$B目前你可以体验八条主题路线：铁、航海、恶魔、地精、纳迦、德鲁伊、泰坦和巨魔。当然，所有障碍都只是我公司艺术家用黏土塑造的道具。弄坏了不用担心。我会给你开账单，但价格不会太离谱。');

-- npc_text: 2 field(s) on key {'ID': '1200157'}
UPDATE `npc_text` SET `text0_0` = '这游戏让你为难了？别担心，这些技巧能帮到你：$B$B短距离内如果你怕跳过头，可以尝试向后跳。$B$B把视角拉近，更好地判断距离。$B$B跳到下一个障碍前，务必先看清正确的路线。$B$B深呼吸。$B$B还有一个可能有用的小提示：关卡难度顺序。$B$B第一，库尔提拉斯关。第二，黑石关。第三，麦卡贡关。第四，巨魔关。第五，火山关。第六，恶魔关。第七，翡翠梦境关。第八，纳迦关。第九，泰坦关。至少对我来说是这样！' WHERE `ID` = 1200157 AND `text0_0` = 'Is the minigame giving you trouble? Don\'t worry, these tips will help you:$B$BJumping backwards can help you in short distances when you fear jumping too far.$B$BZoom in to better measure distances.$B$BMake sure to take the right path before jumping to the next obstacle.$B$BBreath.$B$BAnother tip that might be useful is the difficulty order of the levels.$B$BFirst, Kul’Tiras Stage. Second, Blackrock Stage. Third, Mechagon Stage. Fourth, Troll Stage. Fifth, Volcanic Stage. Sixth, Demonic Stage. Seventh, Emerald Dream Stage. Eighth, Naga Stage. And ninth, Titan Stage. At least for me!';
UPDATE `npc_text` SET `text0_1` = '这游戏让你为难了？别担心，这些技巧能帮到你：$B$B短距离内如果你怕跳过头，可以尝试向后跳。$B$B把视角拉近，更好地判断距离。$B$B跳到下一个障碍前，务必先看清正确的路线。$B$B深呼吸。$B$B还有一个可能有用的小提示：关卡难度顺序。$B$B第一，库尔提拉斯关。第二，黑石关。第三，麦卡贡关。第四，巨魔关。第五，火山关。第六，恶魔关。第七，翡翠梦境关。第八，纳迦关。第九，泰坦关。至少对我来说是这样！' WHERE `ID` = 1200157 AND `text0_1` = 'Is the minigame giving you trouble? Don\'t worry, these tips will help you:$B$BJumping backwards can help you in short distances when you fear jumping too far.$B$BZoom in to better measure distances.$B$BMake sure to take the right path before jumping to the next obstacle.$B$BBreath.$B$BAnother tip that might be useful is the difficulty order of the levels.$B$BFirst, Kul’Tiras Stage. Second, Blackrock Stage. Third, Mechagon Stage. Fourth, Troll Stage. Fifth, Volcanic Stage. Sixth, Demonic Stage. Seventh, Emerald Dream Stage. Eighth, Naga Stage. And ninth, Titan Stage. At least for me!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200157 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200157, 'zhCN', '这游戏让你为难了？别担心，这些技巧能帮到你：$B$B短距离内如果你怕跳过头，可以尝试向后跳。$B$B把视角拉近，更好地判断距离。$B$B跳到下一个障碍前，务必先看清正确的路线。$B$B深呼吸。$B$B还有一个可能有用的小提示：关卡难度顺序。$B$B第一，库尔提拉斯关。第二，黑石关。第三，麦卡贡关。第四，巨魔关。第五，火山关。第六，恶魔关。第七，翡翠梦境关。第八，纳迦关。第九，泰坦关。至少对我来说是这样！', '这游戏让你为难了？别担心，这些技巧能帮到你：$B$B短距离内如果你怕跳过头，可以尝试向后跳。$B$B把视角拉近，更好地判断距离。$B$B跳到下一个障碍前，务必先看清正确的路线。$B$B深呼吸。$B$B还有一个可能有用的小提示：关卡难度顺序。$B$B第一，库尔提拉斯关。第二，黑石关。第三，麦卡贡关。第四，巨魔关。第五，火山关。第六，恶魔关。第七，翡翠梦境关。第八，纳迦关。第九，泰坦关。至少对我来说是这样！');

-- npc_text: 2 field(s) on key {'ID': '1200174'}
UPDATE `npc_text` SET `text0_0` = '既然我们已经不再被允许向病人收费，游乐设施和游戏里的事故就大幅减少了。不过你知道，相关不等于因果。$B$B<这位护士冲你眨了眨眼。他看起来不像那种在意希波克拉底誓言的人。>' WHERE `ID` = 1200174 AND `text0_0` = 'Since we\'re no longer allowed to charge patients, the accidents in the attractions and games have decreased drastically. But you know, correlation doesn\'t imply causation.$B$B<The nurse winks at you. He doesn\'t seem like the type to care much about the Hippocratic Oath.>';
UPDATE `npc_text` SET `text0_1` = '既然我们已经不再被允许向病人收费，游乐设施和游戏里的事故就大幅减少了。不过你知道，相关不等于因果。$B$B<这位护士冲你眨了眨眼。他看起来不像那种在意希波克拉底誓言的人。>' WHERE `ID` = 1200174 AND `text0_1` = 'Since we\'re no longer allowed to charge patients, the accidents in the attractions and games have decreased drastically. But you know, correlation doesn\'t imply causation.$B$B<The nurse winks at you. He doesn\'t seem like the type to care much about the Hippocratic Oath.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200174 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200174, 'zhCN', '既然我们已经不再被允许向病人收费，游乐设施和游戏里的事故就大幅减少了。不过你知道，相关不等于因果。$B$B<这位护士冲你眨了眨眼。他看起来不像那种在意希波克拉底誓言的人。>', '既然我们已经不再被允许向病人收费，游乐设施和游戏里的事故就大幅减少了。不过你知道，相关不等于因果。$B$B<这位护士冲你眨了眨眼。他看起来不像那种在意希波克拉底誓言的人。>');

-- npc_text: 2 field(s) on key {'ID': '1200233'}
UPDATE `npc_text` SET `text0_0` = '我已经数不清我们在这儿拧了多少天螺栓、抬了多少天轨道了。也数不清还剩多少没干！' WHERE `ID` = 1200233 AND `text0_0` = 'I\'ve lost track of the days we\'ve been here tightening nuts and lifting tracks. And the ones we still have left!';
UPDATE `npc_text` SET `text0_1` = '我已经数不清我们在这儿拧了多少天螺栓、抬了多少天轨道了。也数不清还剩多少没干！' WHERE `ID` = 1200233 AND `text0_1` = 'I\'ve lost track of the days we\'ve been here tightening nuts and lifting tracks. And the ones we still have left!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200233 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200233, 'zhCN', '我已经数不清我们在这儿拧了多少天螺栓、抬了多少天轨道了。也数不清还剩多少没干！', '我已经数不清我们在这儿拧了多少天螺栓、抬了多少天轨道了。也数不清还剩多少没干！');

-- npc_text: 2 field(s) on key {'ID': '1200237'}
UPDATE `npc_text` SET `text0_0` = '这太阳要把我们烤熟了，监督还一个劲叫我们干快点。要是他觉得这么容易，让他自己来拧螺栓啊！' WHERE `ID` = 1200237 AND `text0_0` = 'This sun is frying us, and the supervisor just keeps asking us to work faster. He can come tighten the nuts himself if he thinks it\'s so easy!';
UPDATE `npc_text` SET `text0_1` = '这太阳要把我们烤熟了，监督还一个劲叫我们干快点。要是他觉得这么容易，让他自己来拧螺栓啊！' WHERE `ID` = 1200237 AND `text0_1` = 'This sun is frying us, and the supervisor just keeps asking us to work faster. He can come tighten the nuts himself if he thinks it\'s so easy!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200237 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200237, 'zhCN', '这太阳要把我们烤熟了，监督还一个劲叫我们干快点。要是他觉得这么容易，让他自己来拧螺栓啊！', '这太阳要把我们烤熟了，监督还一个劲叫我们干快点。要是他觉得这么容易，让他自己来拧螺栓啊！');

-- npc_text: 2 field(s) on key {'ID': '1200239'}
UPDATE `npc_text` SET `text0_0` = '这是免费的吧？是吧？那就太感谢了！我正攒着工资票，想给我儿子换个毛绒玩具。' WHERE `ID` = 1200239 AND `text0_0` = 'It\'s free, right? Yes? A thousand thanks then! I\'m saving my paycheck tickets to exchange for a stuffed toy for my son.';
UPDATE `npc_text` SET `text0_1` = '这是免费的吧？是吧？那就太感谢了！我正攒着工资票，想给我儿子换个毛绒玩具。' WHERE `ID` = 1200239 AND `text0_1` = 'It\'s free, right? Yes? A thousand thanks then! I\'m saving my paycheck tickets to exchange for a stuffed toy for my son.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200239 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200239, 'zhCN', '这是免费的吧？是吧？那就太感谢了！我正攒着工资票，想给我儿子换个毛绒玩具。', '这是免费的吧？是吧？那就太感谢了！我正攒着工资票，想给我儿子换个毛绒玩具。');

-- npc_text: 2 field(s) on key {'ID': '1200245'}
UPDATE `npc_text` SET `text0_0` = '<传送门通向阿扎尔集市。如果你离开，之后再想进入小游戏就需要重新付钱。>' WHERE `ID` = 1200245 AND `text0_0` = '<The portal connects to the Azzar Faire. If you leave, you will have to pay again to access the mini-game.>';
UPDATE `npc_text` SET `text0_1` = '<传送门通向阿扎尔集市。如果你离开，之后再想进入小游戏就需要重新付钱。>' WHERE `ID` = 1200245 AND `text0_1` = '<The portal connects to the Azzar Faire. If you leave, you will have to pay again to access the mini-game.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200245 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200245, 'zhCN', '<传送门通向阿扎尔集市。如果你离开，之后再想进入小游戏就需要重新付钱。>', '<传送门通向阿扎尔集市。如果你离开，之后再想进入小游戏就需要重新付钱。>');

-- npc_text: 2 field(s) on key {'ID': '1200246'}
UPDATE `npc_text` SET `text0_0` = '我表弟对这些小鸟的喜爱简直让他彻底失去理智。不过嘛，我懂，和那些小生灵建立的感情是很深的，怪不得他。它们给我们带来过数不清的欢乐，我甚至可以说它们改变了我们的生活。对他来说，旺卡们填满了他的心；对我来说，它们填满了我的口袋！' WHERE `ID` = 1200246 AND `text0_0` = 'My cousin completely loses his mind with the affection he has for these little birds. But hey, I get it, because the bond with those creatures is strong, I can\'t blame him. They\'ve brought us a thousand joys, I could even say they\'ve changed our lives. For him, the Wonkas have filled his heart, and for me, they\'ve filled my pockets!';
UPDATE `npc_text` SET `text0_1` = '我表弟对这些小鸟的喜爱简直让他彻底失去理智。不过嘛，我懂，和那些小生灵建立的感情是很深的，怪不得他。它们给我们带来过数不清的欢乐，我甚至可以说它们改变了我们的生活。对他来说，旺卡们填满了他的心；对我来说，它们填满了我的口袋！' WHERE `ID` = 1200246 AND `text0_1` = 'My cousin completely loses his mind with the affection he has for these little birds. But hey, I get it, because the bond with those creatures is strong, I can\'t blame him. They\'ve brought us a thousand joys, I could even say they\'ve changed our lives. For him, the Wonkas have filled his heart, and for me, they\'ve filled my pockets!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200246 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200246, 'zhCN', '我表弟对这些小鸟的喜爱简直让他彻底失去理智。不过嘛，我懂，和那些小生灵建立的感情是很深的，怪不得他。它们给我们带来过数不清的欢乐，我甚至可以说它们改变了我们的生活。对他来说，旺卡们填满了他的心；对我来说，它们填满了我的口袋！', '我表弟对这些小鸟的喜爱简直让他彻底失去理智。不过嘛，我懂，和那些小生灵建立的感情是很深的，怪不得他。它们给我们带来过数不清的欢乐，我甚至可以说它们改变了我们的生活。对他来说，旺卡们填满了他的心；对我来说，它们填满了我的口袋！');

-- npc_text: 2 field(s) on key {'ID': '1200247'}
UPDATE `npc_text` SET `text0_0` = '当然，我全都告诉你！这顶帐篷的设计是为了给旺卡们重建完美的生态系统。小游戏一开始，我们就会在帐篷里放出许多旺卡。骑上旺卡的参与者需要在区域内四处游荡，寻找小旺卡，并把它们最爱的东西扔过去：又软又甜的香蕉。有些小鸟比我的表弟还固执，可能需要点时间才肯信任你、跟着你，但只要有点耐心、香蕉管够，你就能说服它们。成功后，你需要把它们带到帐篷中央保护起来。你想吸引多少旺卡都行，只要沿着道路走，大概不会遇到太多麻烦。不过，如果太靠近帐篷里散布的陷阱，你的旺卡可能会受惊逃走，甚至让你的旺卡坐骑瘫痪几秒钟。你有五分钟时间尽可能多地救出旺卡。五名参赛者中得分最高的人获胜！$B$B还能再告诉你什么？嗯，我们的主要任务是保护旺卡的安全，并灌输那种关爱、尊重一切生灵——尤其是最弱小者——的精神……不过你也可以朝其他玩家发射巨大的气爆，让他们炸开，在他们救下的旺卡中散播恐惧与绝望。还不止这些！我们在帐篷周围藏了食肉植物，提醒你这个世界有多残酷。另外，我们还会定期在帐篷里放出一头怪兽九头蛇来制造混乱。别忘了，任何生灵都有自己的天敌，你永远不能松懈。$B$B欢迎所有人来玩旺卡旺卡、和这些小鸟一起度过快乐时光。嗯，除了诺哈娜·埃罗尔，她被禁了。那个女人……这么说吧……我们有几周不得不关掉帐篷……我连想都不愿再想。' WHERE `ID` = 1200247 AND `text0_0` = 'Sure, let me tell you everything! The tent is designed to recreate the perfect ecosystem for the Wonkas. As soon as the minigame starts, we\'ll release a bunch of Wonkas inside the tent. Participants, mounted on a Wonka, will need to roam the area looking for the little Wonkas and throw them what they love most: soft and sweet bananas. Some of these little birds are more stubborn than my cousin, so it might take them a while to trust you and follow you, but with a little patience and lots of bananas, you\'ll convince them. Once you do, you need to take them to the center of the tent to keep them safe. You can attract as many Wonkas as you want, and if you stick to the paths, you probably won\'t run into too many problems. However, if you get too close to the traps scattered around the tent, you could make your Wonkas run away in fright or even have your Wonka mount disabled for a few seconds. You have five minutes on the clock to rescue as many Wonkas as possible. The player who scores the most points of the five competitors wins!$B$BWhat else can I tell you? Well, our main mission is to keep the Wonkas safe and instill that spirit of care and respect for all living beings, especially the most vulnerable… But you can also launch big air blasts at other players, making them explode and sowing terror and desperation among the Wonkas they\'ve rescued. And that\'s not all! We\'ve hidden carnivorous plants around the tent to remind you of how harsh the world can be. Also, periodically we release a monstrous hydra in the tent to cause chaos. Don\'t forget that every being has its predator, and you should never let your guard down.$B$BEveryone is welcome to enjoy Wonka Wonka! and experience the game while having a good time with those little birds. Well, except for Nohanna Erol, she\'s banned. That woman... let\'s just say... we had to close the tent for a few weeks... I don\'t even want to remember it.';
UPDATE `npc_text` SET `text0_1` = '当然，我全都告诉你！这顶帐篷的设计是为了给旺卡们重建完美的生态系统。小游戏一开始，我们就会在帐篷里放出许多旺卡。骑上旺卡的参与者需要在区域内四处游荡，寻找小旺卡，并把它们最爱的东西扔过去：又软又甜的香蕉。有些小鸟比我的表弟还固执，可能需要点时间才肯信任你、跟着你，但只要有点耐心、香蕉管够，你就能说服它们。成功后，你需要把它们带到帐篷中央保护起来。你想吸引多少旺卡都行，只要沿着道路走，大概不会遇到太多麻烦。不过，如果太靠近帐篷里散布的陷阱，你的旺卡可能会受惊逃走，甚至让你的旺卡坐骑瘫痪几秒钟。你有五分钟时间尽可能多地救出旺卡。五名参赛者中得分最高的人获胜！$B$B还能再告诉你什么？嗯，我们的主要任务是保护旺卡的安全，并灌输那种关爱、尊重一切生灵——尤其是最弱小者——的精神……不过你也可以朝其他玩家发射巨大的气爆，让他们炸开，在他们救下的旺卡中散播恐惧与绝望。还不止这些！我们在帐篷周围藏了食肉植物，提醒你这个世界有多残酷。另外，我们还会定期在帐篷里放出一头怪兽九头蛇来制造混乱。别忘了，任何生灵都有自己的天敌，你永远不能松懈。$B$B欢迎所有人来玩旺卡旺卡、和这些小鸟一起度过快乐时光。嗯，除了诺哈娜·埃罗尔，她被禁了。那个女人……这么说吧……我们有几周不得不关掉帐篷……我连想都不愿再想。' WHERE `ID` = 1200247 AND `text0_1` = 'Sure, let me tell you everything! The tent is designed to recreate the perfect ecosystem for the Wonkas. As soon as the minigame starts, we\'ll release a bunch of Wonkas inside the tent. Participants, mounted on a Wonka, will need to roam the area looking for the little Wonkas and throw them what they love most: soft and sweet bananas. Some of these little birds are more stubborn than my cousin, so it might take them a while to trust you and follow you, but with a little patience and lots of bananas, you\'ll convince them. Once you do, you need to take them to the center of the tent to keep them safe. You can attract as many Wonkas as you want, and if you stick to the paths, you probably won\'t run into too many problems. However, if you get too close to the traps scattered around the tent, you could make your Wonkas run away in fright or even have your Wonka mount disabled for a few seconds. You have five minutes on the clock to rescue as many Wonkas as possible. The player who scores the most points of the five competitors wins!$B$BWhat else can I tell you? Well, our main mission is to keep the Wonkas safe and instill that spirit of care and respect for all living beings, especially the most vulnerable… But you can also launch big air blasts at other players, making them explode and sowing terror and desperation among the Wonkas they\'ve rescued. And that\'s not all! We\'ve hidden carnivorous plants around the tent to remind you of how harsh the world can be. Also, periodically we release a monstrous hydra in the tent to cause chaos. Don\'t forget that every being has its predator, and you should never let your guard down.$B$BEveryone is welcome to enjoy Wonka Wonka! and experience the game while having a good time with those little birds. Well, except for Nohanna Erol, she\'s banned. That woman... let\'s just say... we had to close the tent for a few weeks... I don\'t even want to remember it.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200247 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200247, 'zhCN', '当然，我全都告诉你！这顶帐篷的设计是为了给旺卡们重建完美的生态系统。小游戏一开始，我们就会在帐篷里放出许多旺卡。骑上旺卡的参与者需要在区域内四处游荡，寻找小旺卡，并把它们最爱的东西扔过去：又软又甜的香蕉。有些小鸟比我的表弟还固执，可能需要点时间才肯信任你、跟着你，但只要有点耐心、香蕉管够，你就能说服它们。成功后，你需要把它们带到帐篷中央保护起来。你想吸引多少旺卡都行，只要沿着道路走，大概不会遇到太多麻烦。不过，如果太靠近帐篷里散布的陷阱，你的旺卡可能会受惊逃走，甚至让你的旺卡坐骑瘫痪几秒钟。你有五分钟时间尽可能多地救出旺卡。五名参赛者中得分最高的人获胜！$B$B还能再告诉你什么？嗯，我们的主要任务是保护旺卡的安全，并灌输那种关爱、尊重一切生灵——尤其是最弱小者——的精神……不过你也可以朝其他玩家发射巨大的气爆，让他们炸开，在他们救下的旺卡中散播恐惧与绝望。还不止这些！我们在帐篷周围藏了食肉植物，提醒你这个世界有多残酷。另外，我们还会定期在帐篷里放出一头怪兽九头蛇来制造混乱。别忘了，任何生灵都有自己的天敌，你永远不能松懈。$B$B欢迎所有人来玩旺卡旺卡、和这些小鸟一起度过快乐时光。嗯，除了诺哈娜·埃罗尔，她被禁了。那个女人……这么说吧……我们有几周不得不关掉帐篷……我连想都不愿再想。', '当然，我全都告诉你！这顶帐篷的设计是为了给旺卡们重建完美的生态系统。小游戏一开始，我们就会在帐篷里放出许多旺卡。骑上旺卡的参与者需要在区域内四处游荡，寻找小旺卡，并把它们最爱的东西扔过去：又软又甜的香蕉。有些小鸟比我的表弟还固执，可能需要点时间才肯信任你、跟着你，但只要有点耐心、香蕉管够，你就能说服它们。成功后，你需要把它们带到帐篷中央保护起来。你想吸引多少旺卡都行，只要沿着道路走，大概不会遇到太多麻烦。不过，如果太靠近帐篷里散布的陷阱，你的旺卡可能会受惊逃走，甚至让你的旺卡坐骑瘫痪几秒钟。你有五分钟时间尽可能多地救出旺卡。五名参赛者中得分最高的人获胜！$B$B还能再告诉你什么？嗯，我们的主要任务是保护旺卡的安全，并灌输那种关爱、尊重一切生灵——尤其是最弱小者——的精神……不过你也可以朝其他玩家发射巨大的气爆，让他们炸开，在他们救下的旺卡中散播恐惧与绝望。还不止这些！我们在帐篷周围藏了食肉植物，提醒你这个世界有多残酷。另外，我们还会定期在帐篷里放出一头怪兽九头蛇来制造混乱。别忘了，任何生灵都有自己的天敌，你永远不能松懈。$B$B欢迎所有人来玩旺卡旺卡、和这些小鸟一起度过快乐时光。嗯，除了诺哈娜·埃罗尔，她被禁了。那个女人……这么说吧……我们有几周不得不关掉帐篷……我连想都不愿再想。');

-- npc_text: 2 field(s) on key {'ID': '1200302'}
UPDATE `npc_text` SET `text0_0` = '卑微的仆人已经改行了，不再卖护身符，对吧？$B$B只卖正宗的祖传巨魔遗物，仔细……重新分配过的那种。有您感兴趣的吗？' WHERE `ID` = 1200302 AND `text0_0` = 'A humble servant has elevated his business, no more amulets, yes?$B$BOnly authentic ancestral troll relics, carefully... reappropriated. Does any of it interest you?';
UPDATE `npc_text` SET `text0_1` = '卑微的仆人已经改行了，不再卖护身符，对吧？$B$B只卖正宗的祖传巨魔遗物，仔细……重新分配过的那种。有您感兴趣的吗？' WHERE `ID` = 1200302 AND `text0_1` = 'A humble servant has elevated his business, no more amulets, yes?$B$BOnly authentic ancestral troll relics, carefully... reappropriated. Does any of it interest you?';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200302 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200302, 'zhCN', '卑微的仆人已经改行了，不再卖护身符，对吧？$B$B只卖正宗的祖传巨魔遗物，仔细……重新分配过的那种。有您感兴趣的吗？', '卑微的仆人已经改行了，不再卖护身符，对吧？$B$B只卖正宗的祖传巨魔遗物，仔细……重新分配过的那种。有您感兴趣的吗？');

-- npc_text: 2 field(s) on key {'ID': '1200303'}
UPDATE `npc_text` SET `text0_0` = '<地精凑得很近，脸上挂着扭曲的笑容，一条胳膊搂住你的脖子。他呼出的气里有火药和糖的味道。>$b$b啧，集市卖的那种诺格弗格糖果得经过很多……限制。因为要适合儿童，你懂的。要我说，真是场悲剧。$b$b但我有真货。未经处理的原版。它们全部辉煌的潜力都在里面翻涌。' WHERE `ID` = 1200303 AND `text0_0` = '<The goblin leans in close with a twisted grin, wrapping an arm around your neck. His breath smells of gunpowder and sugar.>$b$bTss, the Noggenfogger candy the faire sells had to go through many... limitations. Safe for children, you know. A tragedy, if you ask me.$b$bBut I’ve got the real ones. Untreated. With all their glorious potential bubbling inside.';
UPDATE `npc_text` SET `text0_1` = '<地精凑得很近，脸上挂着扭曲的笑容，一条胳膊搂住你的脖子。他呼出的气里有火药和糖的味道。>$b$b啧，集市卖的那种诺格弗格糖果得经过很多……限制。因为要适合儿童，你懂的。要我说，真是场悲剧。$b$b但我有真货。未经处理的原版。它们全部辉煌的潜力都在里面翻涌。' WHERE `ID` = 1200303 AND `text0_1` = '<The goblin leans in close with a twisted grin, wrapping an arm around your neck. His breath smells of gunpowder and sugar.>$b$bTss, the Noggenfogger candy the faire sells had to go through many... limitations. Safe for children, you know. A tragedy, if you ask me.$b$bBut I’ve got the real ones. Untreated. With all their glorious potential bubbling inside.';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200303 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200303, 'zhCN', '<地精凑得很近，脸上挂着扭曲的笑容，一条胳膊搂住你的脖子。他呼出的气里有火药和糖的味道。>$b$b啧，集市卖的那种诺格弗格糖果得经过很多……限制。因为要适合儿童，你懂的。要我说，真是场悲剧。$b$b但我有真货。未经处理的原版。它们全部辉煌的潜力都在里面翻涌。', '<地精凑得很近，脸上挂着扭曲的笑容，一条胳膊搂住你的脖子。他呼出的气里有火药和糖的味道。>$b$b啧，集市卖的那种诺格弗格糖果得经过很多……限制。因为要适合儿童，你懂的。要我说，真是场悲剧。$b$b但我有真货。未经处理的原版。它们全部辉煌的潜力都在里面翻涌。');

-- npc_text: 2 field(s) on key {'ID': '1200305'}
UPDATE `npc_text` SET `text0_0` = '准备好开始了就告诉我！' WHERE `ID` = 1200305 AND `text0_0` = 'Let me know when you\'re ready to start!';
UPDATE `npc_text` SET `text0_1` = '准备好开始了就告诉我！' WHERE `ID` = 1200305 AND `text0_1` = 'Let me know when you\'re ready to start!';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200305 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200305, 'zhCN', '准备好开始了就告诉我！', '准备好开始了就告诉我！');

-- npc_text: 2 field(s) on key {'ID': '1200306'}
UPDATE `npc_text` SET `text0_0` = '你参加过彩虹竞速了吗？那些废铁堆还能撑在一起，全靠我让它们没炸着跑起来。$B$B我确实给集市里那些小崽子卖玩具和小饰品，当然，当然……但真正的钢铁，那种会咆哮、会咬人的东西，我只留给有胆量踩到底的人。想看看吗？' WHERE `ID` = 1200306 AND `text0_0` = 'Have you raced in the Rainbow Race yet? If those heaps of scrap are still holding together, it\'s because I made them run without blowing up.$B$BI sell toys and trinkets to the faire brats, sure, sure... but the real metal, the kind that roars and bites, I keep for those who\'ve got the guts to floor it. You wanna see it?';
UPDATE `npc_text` SET `text0_1` = '你参加过彩虹竞速了吗？那些废铁堆还能撑在一起，全靠我让它们没炸着跑起来。$B$B我确实给集市里那些小崽子卖玩具和小饰品，当然，当然……但真正的钢铁，那种会咆哮、会咬人的东西，我只留给有胆量踩到底的人。想看看吗？' WHERE `ID` = 1200306 AND `text0_1` = 'Have you raced in the Rainbow Race yet? If those heaps of scrap are still holding together, it\'s because I made them run without blowing up.$B$BI sell toys and trinkets to the faire brats, sure, sure... but the real metal, the kind that roars and bites, I keep for those who\'ve got the guts to floor it. You wanna see it?';
DELETE FROM `npc_text_locale` WHERE `ID` = 1200306 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (1200306, 'zhCN', '你参加过彩虹竞速了吗？那些废铁堆还能撑在一起，全靠我让它们没炸着跑起来。$B$B我确实给集市里那些小崽子卖玩具和小饰品，当然，当然……但真正的钢铁，那种会咆哮、会咬人的东西，我只留给有胆量踩到底的人。想看看吗？', '你参加过彩虹竞速了吗？那些废铁堆还能撑在一起，全靠我让它们没炸着跑起来。$B$B我确实给集市里那些小崽子卖玩具和小饰品，当然，当然……但真正的钢铁，那种会咆哮、会咬人的东西，我只留给有胆量踩到底的人。想看看吗？');

-- npc_text: 2 field(s) on key {'ID': '9997100'}
UPDATE `npc_text` SET `text0_0` = '找路吗？光荣的阿扎尔集市刚刚开门，它派到这座城市的这支小小代表团只是个友好的前哨站。快去吧，赶紧的！传送门会直接把你送到黎明岛。啊，黎明岛！你非得亲眼看看不可！' WHERE `ID` = 9997100 AND `text0_0` = 'Looking for directions? The Glorious Azzar Faire has just opened its gates, and the modest delegation it has sent to this city is merely a friendly little outpost. Go on, hurry! The portal will take you straight to Dawnrise Island. Ah, Dawnrise! You simply have to see it with your own eyes!';
UPDATE `npc_text` SET `text0_1` = '找路吗？光荣的阿扎尔集市刚刚开门，它派到这座城市的这支小小代表团只是个友好的前哨站。快去吧，赶紧的！传送门会直接把你送到黎明岛。啊，黎明岛！你非得亲眼看看不可！' WHERE `ID` = 9997100 AND `text0_1` = 'Looking for directions? The Glorious Azzar Faire has just opened its gates, and the modest delegation it has sent to this city is merely a friendly little outpost. Go on, hurry! The portal will take you straight to Dawnrise Island. Ah, Dawnrise! You simply have to see it with your own eyes!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997100 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997100, 'zhCN', '找路吗？光荣的阿扎尔集市刚刚开门，它派到这座城市的这支小小代表团只是个友好的前哨站。快去吧，赶紧的！传送门会直接把你送到黎明岛。啊，黎明岛！你非得亲眼看看不可！', '找路吗？光荣的阿扎尔集市刚刚开门，它派到这座城市的这支小小代表团只是个友好的前哨站。快去吧，赶紧的！传送门会直接把你送到黎明岛。啊，黎明岛！你非得亲眼看看不可！');

-- npc_text: 2 field(s) on key {'ID': '9997102'}
UPDATE `npc_text` SET `text0_0` = '欢迎来到光荣的阿扎尔集市！' WHERE `ID` = 9997102 AND `text0_0` = 'Welcome to the glorious Azzar Faire!';
UPDATE `npc_text` SET `text0_1` = '欢迎来到光荣的阿扎尔集市！' WHERE `ID` = 9997102 AND `text0_1` = 'Welcome to the glorious Azzar Faire!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997102 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997102, 'zhCN', '欢迎来到光荣的阿扎尔集市！', '欢迎来到光荣的阿扎尔集市！');

-- npc_text: 2 field(s) on key {'ID': '9997103'}
UPDATE `npc_text` SET `text0_0` = '从哪儿说起呢？沿着演艺人员大道往下，你会找到各种游戏和它们的表演者。梅加在中央大帐篷里主持大局，过山车建造师总在鼓捣些什么，海滩酒吧则全天候营业。$B$B小游戏——彩虹竞速、猎鸭、弹壳破袭战机甲、旺卡旺卡等等——我们的团队还在搭建中。敬请期待！' WHERE `ID` = 9997103 AND `text0_0` = 'Where do I start? Down Showmen\'s Alley you\'ll find the games and their showmen. Mega runs things from the Big Central Tent, the Roller Coaster Builder is always tinkering with something, and the Beach Bar is open all day and all night.$B$BThe minigames - Rainbow Race, Duck Hunt, Bullet Romper, Wonka Wonka! and more - are still being set up by our crews. Keep an eye out!';
UPDATE `npc_text` SET `text0_1` = '从哪儿说起呢？沿着演艺人员大道往下，你会找到各种游戏和它们的表演者。梅加在中央大帐篷里主持大局，过山车建造师总在鼓捣些什么，海滩酒吧则全天候营业。$B$B小游戏——彩虹竞速、猎鸭、弹壳破袭战机甲、旺卡旺卡等等——我们的团队还在搭建中。敬请期待！' WHERE `ID` = 9997103 AND `text0_1` = 'Where do I start? Down Showmen\'s Alley you\'ll find the games and their showmen. Mega runs things from the Big Central Tent, the Roller Coaster Builder is always tinkering with something, and the Beach Bar is open all day and all night.$B$BThe minigames - Rainbow Race, Duck Hunt, Bullet Romper, Wonka Wonka! and more - are still being set up by our crews. Keep an eye out!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997103 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997103, 'zhCN', '从哪儿说起呢？沿着演艺人员大道往下，你会找到各种游戏和它们的表演者。梅加在中央大帐篷里主持大局，过山车建造师总在鼓捣些什么，海滩酒吧则全天候营业。$B$B小游戏——彩虹竞速、猎鸭、弹壳破袭战机甲、旺卡旺卡等等——我们的团队还在搭建中。敬请期待！', '从哪儿说起呢？沿着演艺人员大道往下，你会找到各种游戏和它们的表演者。梅加在中央大帐篷里主持大局，过山车建造师总在鼓捣些什么，海滩酒吧则全天候营业。$B$B小游戏——彩虹竞速、猎鸭、弹壳破袭战机甲、旺卡旺卡等等——我们的团队还在搭建中。敬请期待！');

-- npc_text: 2 field(s) on key {'ID': '9997104'}
UPDATE `npc_text` SET `text0_0` = '阿扎尔集市门票就是集市里的钱币！你在游戏中赢取它们，也能通过帮助岛上的人赚到。$B$B把它们拿去给集市的商人——卡尔·古达普那儿有让你难以置信的气球——换取奖品、宠物和各种各样的乐趣。' WHERE `ID` = 9997104 AND `text0_0` = 'Azzar Faire Tickets are the coin of the Faire! You win them in the games and earn them helping out around the island.$B$BTake them to the Faire\'s merchants - Carl Goodup has balloons you won\'t believe - and trade them for prizes, pets and all sorts of fun.';
UPDATE `npc_text` SET `text0_1` = '阿扎尔集市门票就是集市里的钱币！你在游戏中赢取它们，也能通过帮助岛上的人赚到。$B$B把它们拿去给集市的商人——卡尔·古达普那儿有让你难以置信的气球——换取奖品、宠物和各种各样的乐趣。' WHERE `ID` = 9997104 AND `text0_1` = 'Azzar Faire Tickets are the coin of the Faire! You win them in the games and earn them helping out around the island.$B$BTake them to the Faire\'s merchants - Carl Goodup has balloons you won\'t believe - and trade them for prizes, pets and all sorts of fun.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997104 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997104, 'zhCN', '阿扎尔集市门票就是集市里的钱币！你在游戏中赢取它们，也能通过帮助岛上的人赚到。$B$B把它们拿去给集市的商人——卡尔·古达普那儿有让你难以置信的气球——换取奖品、宠物和各种各样的乐趣。', '阿扎尔集市门票就是集市里的钱币！你在游戏中赢取它们，也能通过帮助岛上的人赚到。$B$B把它们拿去给集市的商人——卡尔·古达普那儿有让你难以置信的气球——换取奖品、宠物和各种各样的乐趣。');

-- npc_text: 2 field(s) on key {'ID': '9997110'}
UPDATE `npc_text` SET `text0_0` = '欢迎来到阿扎尔集市的核心。有个有趣的事：这顶帐篷搭在曾经的一座巨魔广场上。想想就在我们站的地方曾献祭过多少生灵……这让「惊悚欢乐」这个词有了全新的含义，对吧？' WHERE `ID` = 9997110 AND `text0_0` = 'Welcome to the heart of the Azzar Faire. Fun fact: this tent is set up on what used to be an ancient troll plaza. Just imagine the creatures that were sacrificed right where we\'re standing... Gives a whole new meaning to "spooky fun", doesn\'t it?';
UPDATE `npc_text` SET `text0_1` = '欢迎来到阿扎尔集市的核心。有个有趣的事：这顶帐篷搭在曾经的一座巨魔广场上。想想就在我们站的地方曾献祭过多少生灵……这让「惊悚欢乐」这个词有了全新的含义，对吧？' WHERE `ID` = 9997110 AND `text0_1` = 'Welcome to the heart of the Azzar Faire. Fun fact: this tent is set up on what used to be an ancient troll plaza. Just imagine the creatures that were sacrificed right where we\'re standing... Gives a whole new meaning to "spooky fun", doesn\'t it?';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997110 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997110, 'zhCN', '欢迎来到阿扎尔集市的核心。有个有趣的事：这顶帐篷搭在曾经的一座巨魔广场上。想想就在我们站的地方曾献祭过多少生灵……这让「惊悚欢乐」这个词有了全新的含义，对吧？', '欢迎来到阿扎尔集市的核心。有个有趣的事：这顶帐篷搭在曾经的一座巨魔广场上。想想就在我们站的地方曾献祭过多少生灵……这让「惊悚欢乐」这个词有了全新的含义，对吧？');

-- npc_text: 2 field(s) on key {'ID': '9997111'}
UPDATE `npc_text` SET `text0_0` = '简单得很！你过来，换掉门票，带着闪亮的奖励走人。门票怎么来的？那是你自己的小秘密。按官方说法，我只能说我们只收这座大帐篷周围集市游戏产生的门票。不过私下说，如果你帮对了人、对合适的人眨眨眼，说不定会有几张额外的票溜进你的口袋。你懂的，眨眨眼！' WHERE `ID` = 9997111 AND `text0_0` = 'Easy peasy! You come here, swap your tickets, and walk away with some shiny rewards. How you get those tickets? That\'s your little secret. Officially, I gotta say we only accept tickets from the faire games around this big tent. But, just between us, if you scratch the right backs and wink at the right folks, you might find a few extra tickets slipping into your pocket. Wink, wink!';
UPDATE `npc_text` SET `text0_1` = '简单得很！你过来，换掉门票，带着闪亮的奖励走人。门票怎么来的？那是你自己的小秘密。按官方说法，我只能说我们只收这座大帐篷周围集市游戏产生的门票。不过私下说，如果你帮对了人、对合适的人眨眨眼，说不定会有几张额外的票溜进你的口袋。你懂的，眨眨眼！' WHERE `ID` = 9997111 AND `text0_1` = 'Easy peasy! You come here, swap your tickets, and walk away with some shiny rewards. How you get those tickets? That\'s your little secret. Officially, I gotta say we only accept tickets from the faire games around this big tent. But, just between us, if you scratch the right backs and wink at the right folks, you might find a few extra tickets slipping into your pocket. Wink, wink!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997111 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997111, 'zhCN', '简单得很！你过来，换掉门票，带着闪亮的奖励走人。门票怎么来的？那是你自己的小秘密。按官方说法，我只能说我们只收这座大帐篷周围集市游戏产生的门票。不过私下说，如果你帮对了人、对合适的人眨眨眼，说不定会有几张额外的票溜进你的口袋。你懂的，眨眨眼！', '简单得很！你过来，换掉门票，带着闪亮的奖励走人。门票怎么来的？那是你自己的小秘密。按官方说法，我只能说我们只收这座大帐篷周围集市游戏产生的门票。不过私下说，如果你帮对了人、对合适的人眨眨眼，说不定会有几张额外的票溜进你的口袋。你懂的，眨眨眼！');

-- npc_text: 2 field(s) on key {'ID': '9997120'}
UPDATE `npc_text` SET `text0_0` = '过山车还在施工中！它复杂的设计让我们无法向公众开放，直到做完最后的调整并通过地精安全测试。过段时间再来吧，我们会让你眼珠子都瞪出来。我保证，等待是值得的！' WHERE `ID` = 9997120 AND `text0_0` = 'The roller coaster is still under construction! Its complex design prevents us from opening it to the public until we make the final adjustments and it passes goblin safety tests. Come back in a while, and we\'ll make your eyes pop out of your head. The wait will be worth it, I assure you!';
UPDATE `npc_text` SET `text0_1` = '过山车还在施工中！它复杂的设计让我们无法向公众开放，直到做完最后的调整并通过地精安全测试。过段时间再来吧，我们会让你眼珠子都瞪出来。我保证，等待是值得的！' WHERE `ID` = 9997120 AND `text0_1` = 'The roller coaster is still under construction! Its complex design prevents us from opening it to the public until we make the final adjustments and it passes goblin safety tests. Come back in a while, and we\'ll make your eyes pop out of your head. The wait will be worth it, I assure you!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997120 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997120, 'zhCN', '过山车还在施工中！它复杂的设计让我们无法向公众开放，直到做完最后的调整并通过地精安全测试。过段时间再来吧，我们会让你眼珠子都瞪出来。我保证，等待是值得的！', '过山车还在施工中！它复杂的设计让我们无法向公众开放，直到做完最后的调整并通过地精安全测试。过段时间再来吧，我们会让你眼珠子都瞪出来。我保证，等待是值得的！');

-- npc_text: 2 field(s) on key {'ID': '9997121'}
UPDATE `npc_text` SET `text0_0` = '希望你在集市玩得开心！当然，外围可能是工人们住的地方，但别以为派对就不会蔓延到这里。这一带可是手工艺小店和古怪食品摊的宝库。所以别害羞！大胆走进集市外围，和表演者们聊聊，发掘集市的隐藏宝藏。真正的乐趣就在转角处！' WHERE `ID` = 9997121 AND `text0_0` = 'I hope you\'re having a blast at the faire! Sure, the outskirts might be where the workers live, but don\'t think for a second that the party doesn\'t make its way over here too. This area is a treasure trove of craft shops and quirky food stalls. So, don\'t be shy! Venture into the faire\'s outskirts, chat up the showmen, and uncover the faire\'s hidden gems. The real fun is just around the corner!';
UPDATE `npc_text` SET `text0_1` = '希望你在集市玩得开心！当然，外围可能是工人们住的地方，但别以为派对就不会蔓延到这里。这一带可是手工艺小店和古怪食品摊的宝库。所以别害羞！大胆走进集市外围，和表演者们聊聊，发掘集市的隐藏宝藏。真正的乐趣就在转角处！' WHERE `ID` = 9997121 AND `text0_1` = 'I hope you\'re having a blast at the faire! Sure, the outskirts might be where the workers live, but don\'t think for a second that the party doesn\'t make its way over here too. This area is a treasure trove of craft shops and quirky food stalls. So, don\'t be shy! Venture into the faire\'s outskirts, chat up the showmen, and uncover the faire\'s hidden gems. The real fun is just around the corner!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997121 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997121, 'zhCN', '希望你在集市玩得开心！当然，外围可能是工人们住的地方，但别以为派对就不会蔓延到这里。这一带可是手工艺小店和古怪食品摊的宝库。所以别害羞！大胆走进集市外围，和表演者们聊聊，发掘集市的隐藏宝藏。真正的乐趣就在转角处！', '希望你在集市玩得开心！当然，外围可能是工人们住的地方，但别以为派对就不会蔓延到这里。这一带可是手工艺小店和古怪食品摊的宝库。所以别害羞！大胆走进集市外围，和表演者们聊聊，发掘集市的隐藏宝藏。真正的乐趣就在转角处！');

-- npc_text: 2 field(s) on key {'ID': '9997122'}
UPDATE `npc_text` SET `text0_0` = '海风、阳光的温暖、海浪的声音……这才是生活！也别忘了那些在水里进进出出、消暑纳凉的健美身躯。我得说，真是赏心悦目！' WHERE `ID` = 9997122 AND `text0_0` = 'The sea breeze, the sun\'s warmth, the sound of the waves... This is the life! And let\'s not forget the fit bodies going in and out of the water to cool off. Quite the eye candy, if I do say so myself!';
UPDATE `npc_text` SET `text0_1` = '海风、阳光的温暖、海浪的声音……这才是生活！也别忘了那些在水里进进出出、消暑纳凉的健美身躯。我得说，真是赏心悦目！' WHERE `ID` = 9997122 AND `text0_1` = 'The sea breeze, the sun\'s warmth, the sound of the waves... This is the life! And let\'s not forget the fit bodies going in and out of the water to cool off. Quite the eye candy, if I do say so myself!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997122 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997122, 'zhCN', '海风、阳光的温暖、海浪的声音……这才是生活！也别忘了那些在水里进进出出、消暑纳凉的健美身躯。我得说，真是赏心悦目！', '海风、阳光的温暖、海浪的声音……这才是生活！也别忘了那些在水里进进出出、消暑纳凉的健美身躯。我得说，真是赏心悦目！');

-- npc_text: 2 field(s) on key {'ID': '9997123'}
UPDATE `npc_text` SET `text0_0` = '躺下来享受阳光吧，亲爱的！如果需要喝点什么，你知道的……说一声就行！' WHERE `ID` = 9997123 AND `text0_0` = 'Lay back and enjoy the sun, sweetie! And if you need a drink, you know... Just say the word!';
UPDATE `npc_text` SET `text0_1` = '躺下来享受阳光吧，亲爱的！如果需要喝点什么，你知道的……说一声就行！' WHERE `ID` = 9997123 AND `text0_1` = 'Lay back and enjoy the sun, sweetie! And if you need a drink, you know... Just say the word!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997123 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997123, 'zhCN', '躺下来享受阳光吧，亲爱的！如果需要喝点什么，你知道的……说一声就行！', '躺下来享受阳光吧，亲爱的！如果需要喝点什么，你知道的……说一声就行！');

-- npc_text: 2 field(s) on key {'ID': '9997124'}
UPDATE `npc_text` SET `text0_0` = '欢迎来到阿扎尔集市酒馆！拉个凳子坐下。只要倒得出来，我们就卖。' WHERE `ID` = 9997124 AND `text0_0` = 'Welcome to the Azzar Faire tavern! Pull up a stool. If it pours, we serve it.';
UPDATE `npc_text` SET `text0_1` = '欢迎来到阿扎尔集市酒馆！拉个凳子坐下。只要倒得出来，我们就卖。' WHERE `ID` = 9997124 AND `text0_1` = 'Welcome to the Azzar Faire tavern! Pull up a stool. If it pours, we serve it.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997124 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997124, 'zhCN', '欢迎来到阿扎尔集市酒馆！拉个凳子坐下。只要倒得出来，我们就卖。', '欢迎来到阿扎尔集市酒馆！拉个凳子坐下。只要倒得出来，我们就卖。');

-- npc_text: 2 field(s) on key {'ID': '9997125'}
UPDATE `npc_text` SET `text0_0` = '阿罗哈，欢迎来到这座伪热带小岛！放松享受才是最重要的！在棕榈树下找个吊床，让阳光轻抚你的皮肤。这里有异国鸡尾酒、鲜榨果汁和美味小吃。$B$B海浪声和海风是最完美的放松组合。我们还有现场音乐和日落沙滩派对。保证好氛围！' WHERE `ID` = 9997125 AND `text0_0` = 'Aloha and welcome to this pseudo-tropical island! Get comfortable and enjoy, that\'s what\'s important! Grab a hammock under a palm tree and let the sun caress your skin. Here you\'ll find exotic cocktails, fresh juices, and delicious snacks.$B$BThe sound of the waves and the sea breeze are the perfect combination to relax. We also have live music and beach parties at sunset. Good vibes guaranteed!';
UPDATE `npc_text` SET `text0_1` = '阿罗哈，欢迎来到这座伪热带小岛！放松享受才是最重要的！在棕榈树下找个吊床，让阳光轻抚你的皮肤。这里有异国鸡尾酒、鲜榨果汁和美味小吃。$B$B海浪声和海风是最完美的放松组合。我们还有现场音乐和日落沙滩派对。保证好氛围！' WHERE `ID` = 9997125 AND `text0_1` = 'Aloha and welcome to this pseudo-tropical island! Get comfortable and enjoy, that\'s what\'s important! Grab a hammock under a palm tree and let the sun caress your skin. Here you\'ll find exotic cocktails, fresh juices, and delicious snacks.$B$BThe sound of the waves and the sea breeze are the perfect combination to relax. We also have live music and beach parties at sunset. Good vibes guaranteed!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997125 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997125, 'zhCN', '阿罗哈，欢迎来到这座伪热带小岛！放松享受才是最重要的！在棕榈树下找个吊床，让阳光轻抚你的皮肤。这里有异国鸡尾酒、鲜榨果汁和美味小吃。$B$B海浪声和海风是最完美的放松组合。我们还有现场音乐和日落沙滩派对。保证好氛围！', '阿罗哈，欢迎来到这座伪热带小岛！放松享受才是最重要的！在棕榈树下找个吊床，让阳光轻抚你的皮肤。这里有异国鸡尾酒、鲜榨果汁和美味小吃。$B$B海浪声和海风是最完美的放松组合。我们还有现场音乐和日落沙滩派对。保证好氛围！');

-- npc_text: 2 field(s) on key {'ID': '9997130'}
UPDATE `npc_text` SET `text0_0` = '<吉兹莫一边想一边念叨。他那双小眼睛紧张地四处乱转，留意每一个细节。>$B$B那道篱笆往左偏了一米……$B$B还有那是……泥？在地毯上？不可容忍！$B$B错太多了。疏漏太多了。集市必须是完美的。' WHERE `ID` = 9997130 AND `text0_0` = '<Gizmo is thinking out loud. His tiny eyes dart nervously around, taking note of every small detail.>$B$BThat fence is a meter too far to the left...$B$BAnd is that... mud? On the carpet? Intolerable!$B$BToo many mistakes. Too many slips. The faire has to be PERFECT.';
UPDATE `npc_text` SET `text0_1` = '<吉兹莫一边想一边念叨。他那双小眼睛紧张地四处乱转，留意每一个细节。>$B$B那道篱笆往左偏了一米……$B$B还有那是……泥？在地毯上？不可容忍！$B$B错太多了。疏漏太多了。集市必须是完美的。' WHERE `ID` = 9997130 AND `text0_1` = '<Gizmo is thinking out loud. His tiny eyes dart nervously around, taking note of every small detail.>$B$BThat fence is a meter too far to the left...$B$BAnd is that... mud? On the carpet? Intolerable!$B$BToo many mistakes. Too many slips. The faire has to be PERFECT.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997130 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997130, 'zhCN', '<吉兹莫一边想一边念叨。他那双小眼睛紧张地四处乱转，留意每一个细节。>$B$B那道篱笆往左偏了一米……$B$B还有那是……泥？在地毯上？不可容忍！$B$B错太多了。疏漏太多了。集市必须是完美的。', '<吉兹莫一边想一边念叨。他那双小眼睛紧张地四处乱转，留意每一个细节。>$B$B那道篱笆往左偏了一米……$B$B还有那是……泥？在地毯上？不可容忍！$B$B错太多了。疏漏太多了。集市必须是完美的。');

-- npc_text: 2 field(s) on key {'ID': '9997131'}
UPDATE `npc_text` SET `text0_0` = '<那位年老的巨魔一直盯着神殿的台阶。>$B$B沉眠者的神殿今天很安静，伙计。太安静了。在这儿说话小声点。' WHERE `ID` = 9997131 AND `text0_0` = '<The old troll keeps one eye on the temple steps.>$B$BDa Sleeper\'s temple be quiet today, mon. Too quiet. Ya keep ya voice down up here.';
UPDATE `npc_text` SET `text0_1` = '<那位年老的巨魔一直盯着神殿的台阶。>$B$B沉眠者的神殿今天很安静，伙计。太安静了。在这儿说话小声点。' WHERE `ID` = 9997131 AND `text0_1` = '<The old troll keeps one eye on the temple steps.>$B$BDa Sleeper\'s temple be quiet today, mon. Too quiet. Ya keep ya voice down up here.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997131 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997131, 'zhCN', '<那位年老的巨魔一直盯着神殿的台阶。>$B$B沉眠者的神殿今天很安静，伙计。太安静了。在这儿说话小声点。', '<那位年老的巨魔一直盯着神殿的台阶。>$B$B沉眠者的神殿今天很安静，伙计。太安静了。在这儿说话小声点。');

-- npc_text: 2 field(s) on key {'ID': '9997132'}
UPDATE `npc_text` SET `text0_0` = '<诺哈娜把步枪搭在肩上，冲你点了点头。>' WHERE `ID` = 9997132 AND `text0_0` = '<Nohana greets you with a nod while resting her rifle on her shoulder.>';
UPDATE `npc_text` SET `text0_1` = '<诺哈娜把步枪搭在肩上，冲你点了点头。>' WHERE `ID` = 9997132 AND `text0_1` = '<Nohana greets you with a nod while resting her rifle on her shoulder.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997132 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997132, 'zhCN', '<诺哈娜把步枪搭在肩上，冲你点了点头。>', '<诺哈娜把步枪搭在肩上，冲你点了点头。>');

-- npc_text: 2 field(s) on key {'ID': '9997133'}
UPDATE `npc_text` SET `text0_0` = '看看它们！多可爱啊……' WHERE `ID` = 9997133 AND `text0_0` = 'Just look at them! They\'re adorable...';
UPDATE `npc_text` SET `text0_1` = '看看它们！多可爱啊……' WHERE `ID` = 9997133 AND `text0_1` = 'Just look at them! They\'re adorable...';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997133 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997133, 'zhCN', '看看它们！多可爱啊……', '看看它们！多可爱啊……');

-- npc_text: 2 field(s) on key {'ID': '9997134'}
UPDATE `npc_text` SET `text0_0` = '你好，朋友。能在这附近帮我个小忙吗？' WHERE `ID` = 9997134 AND `text0_0` = 'Greetings, friend. Could ya give me a hand wit\' a little somethin\' around here?';
UPDATE `npc_text` SET `text0_1` = '你好，朋友。能在这附近帮我个小忙吗？' WHERE `ID` = 9997134 AND `text0_1` = 'Greetings, friend. Could ya give me a hand wit\' a little somethin\' around here?';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997134 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997134, 'zhCN', '你好，朋友。能在这附近帮我个小忙吗？', '你好，朋友。能在这附近帮我个小忙吗？');

-- npc_text: 2 field(s) on key {'ID': '9997135'}
UPDATE `npc_text` SET `text0_0` = '嘘，别盯着看，朋友，会引人注意的。想找点比对着游客微笑更赚钱的活儿吗？' WHERE `ID` = 9997135 AND `text0_0` = 'Psst. Don\'t stare, friend, you\'ll draw attention. Looking for a little work that pays better than smiling at tourists?';
UPDATE `npc_text` SET `text0_1` = '嘘，别盯着看，朋友，会引人注意的。想找点比对着游客微笑更赚钱的活儿吗？' WHERE `ID` = 9997135 AND `text0_1` = 'Psst. Don\'t stare, friend, you\'ll draw attention. Looking for a little work that pays better than smiling at tourists?';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997135 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997135, 'zhCN', '嘘，别盯着看，朋友，会引人注意的。想找点比对着游客微笑更赚钱的活儿吗？', '嘘，别盯着看，朋友，会引人注意的。想找点比对着游客微笑更赚钱的活儿吗？');

-- npc_text: 2 field(s) on key {'ID': '9997136'}
UPDATE `npc_text` SET `text0_0` = '集市打乱了这座岛屿动植物的平衡。$B$B它们让一些动物失去了原本的栖息之处；我们至少能给它们一个新家。' WHERE `ID` = 9997136 AND `text0_0` = 'The faire has disrupted the balance of the island\'s flora and fauna.$B$BThey have caused some animals to lose their place in their environment; the least we can do is provide them with a new home.';
UPDATE `npc_text` SET `text0_1` = '集市打乱了这座岛屿动植物的平衡。$B$B它们让一些动物失去了原本的栖息之处；我们至少能给它们一个新家。' WHERE `ID` = 9997136 AND `text0_1` = 'The faire has disrupted the balance of the island\'s flora and fauna.$B$BThey have caused some animals to lose their place in their environment; the least we can do is provide them with a new home.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997136 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997136, 'zhCN', '集市打乱了这座岛屿动植物的平衡。$B$B它们让一些动物失去了原本的栖息之处；我们至少能给它们一个新家。', '集市打乱了这座岛屿动植物的平衡。$B$B它们让一些动物失去了原本的栖息之处；我们至少能给它们一个新家。');

-- npc_text: 2 field(s) on key {'ID': '9997137'}
UPDATE `npc_text` SET `text0_0` = '我负责集市的安保。你偷东西？揍！你惹麻烦？揍！$B$B我的工作这么好玩，吉兹莫都不用给我发工资。' WHERE `ID` = 9997137 AND `text0_0` = 'I\'m in charge of security at the fair. You steal? Whack! You cause trouble? Whack!$B$BMy job is so fun, Gizmo doesn\'t have to pay me.';
UPDATE `npc_text` SET `text0_1` = '我负责集市的安保。你偷东西？揍！你惹麻烦？揍！$B$B我的工作这么好玩，吉兹莫都不用给我发工资。' WHERE `ID` = 9997137 AND `text0_1` = 'I\'m in charge of security at the fair. You steal? Whack! You cause trouble? Whack!$B$BMy job is so fun, Gizmo doesn\'t have to pay me.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997137 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997137, 'zhCN', '我负责集市的安保。你偷东西？揍！你惹麻烦？揍！$B$B我的工作这么好玩，吉兹莫都不用给我发工资。', '我负责集市的安保。你偷东西？揍！你惹麻烦？揍！$B$B我的工作这么好玩，吉兹莫都不用给我发工资。');

-- npc_text: 2 field(s) on key {'ID': '9997138'}
UPDATE `npc_text` SET `text0_0` = '<那只小地精两脚来回跳着，扫视人群。>$B$B你看到厄基了吗？他刚才还在这儿！' WHERE `ID` = 9997138 AND `text0_0` = '<The little goblin hops from foot to foot, scanning the crowd.>$B$BHave you seen Erky? He was right here a second ago!';
UPDATE `npc_text` SET `text0_1` = '<那只小地精两脚来回跳着，扫视人群。>$B$B你看到厄基了吗？他刚才还在这儿！' WHERE `ID` = 9997138 AND `text0_1` = '<The little goblin hops from foot to foot, scanning the crowd.>$B$BHave you seen Erky? He was right here a second ago!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997138 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997138, 'zhCN', '<那只小地精两脚来回跳着，扫视人群。>$B$B你看到厄基了吗？他刚才还在这儿！', '<那只小地精两脚来回跳着，扫视人群。>$B$B你看到厄基了吗？他刚才还在这儿！');

-- npc_text: 2 field(s) on key {'ID': '9997139'}
UPDATE `npc_text` SET `text0_0` = '<默夫大概第一百次拍打自己的口袋。>$B$B它明明就在这儿。我发誓刚才就在这儿……' WHERE `ID` = 9997139 AND `text0_0` = '<Murfe pats down his pockets for what must be the hundredth time.>$B$BIt was right here. I swear it was right here...';
UPDATE `npc_text` SET `text0_1` = '<默夫大概第一百次拍打自己的口袋。>$B$B它明明就在这儿。我发誓刚才就在这儿……' WHERE `ID` = 9997139 AND `text0_1` = '<Murfe pats down his pockets for what must be the hundredth time.>$B$BIt was right here. I swear it was right here...';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997139 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997139, 'zhCN', '<默夫大概第一百次拍打自己的口袋。>$B$B它明明就在这儿。我发誓刚才就在这儿……', '<默夫大概第一百次拍打自己的口袋。>$B$B它明明就在这儿。我发誓刚才就在这儿……');

-- npc_text: 2 field(s) on key {'ID': '9997140'}
UPDATE `npc_text` SET `text0_0` = '活蟹、脆蟹、还在拼命想逃跑的蟹！刚从阿扎尔险恶的水域里捞上来的。新鲜多汁！' WHERE `ID` = 9997140 AND `text0_0` = 'Live crabs, crunchy crabs, crabs that are still trying to run away! Freshly pulled from the treacherous waters of Azzar. Fresh and juicy!';
UPDATE `npc_text` SET `text0_1` = '活蟹、脆蟹、还在拼命想逃跑的蟹！刚从阿扎尔险恶的水域里捞上来的。新鲜多汁！' WHERE `ID` = 9997140 AND `text0_1` = 'Live crabs, crunchy crabs, crabs that are still trying to run away! Freshly pulled from the treacherous waters of Azzar. Fresh and juicy!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997140 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997140, 'zhCN', '活蟹、脆蟹、还在拼命想逃跑的蟹！刚从阿扎尔险恶的水域里捞上来的。新鲜多汁！', '活蟹、脆蟹、还在拼命想逃跑的蟹！刚从阿扎尔险恶的水域里捞上来的。新鲜多汁！');

-- npc_text: 2 field(s) on key {'ID': '9997141'}
UPDATE `npc_text` SET `text0_0` = '走近些，学两手！也许这样你就能讨到心上人的欢心。' WHERE `ID` = 9997141 AND `text0_0` = 'Step closer and learn! Maybe that way you\'ll be able to impress the person you like.';
UPDATE `npc_text` SET `text0_1` = '走近些，学两手！也许这样你就能讨到心上人的欢心。' WHERE `ID` = 9997141 AND `text0_1` = 'Step closer and learn! Maybe that way you\'ll be able to impress the person you like.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997141 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997141, 'zhCN', '走近些，学两手！也许这样你就能讨到心上人的欢心。', '走近些，学两手！也许这样你就能讨到心上人的欢心。');

-- npc_text: 2 field(s) on key {'ID': '9997142'}
UPDATE `npc_text` SET `text0_0` = '<那位几乎失明的巨魔探身打量你。她露出牙齿，谦卑地笑了笑。>$B$B你想知道你的未来吗？听听灵魂的低语？我恰好懂一点法术。而且最近——请别笑——我用它来为那些悲惨的、孤独的、消沉的人效力。' WHERE `ID` = 9997142 AND `text0_0` = '<The nearly blind troll leans forward, inspecting you. She flashes a humble smile with her teeth.>$B$BYa wanna know ya future? Hear da voices of da spirits? I fortunately know a little magic. And here lately, please don\'t laugh, I use it on behalf of da miserable, da lonely, and depressed.';
UPDATE `npc_text` SET `text0_1` = '<那位几乎失明的巨魔探身打量你。她露出牙齿，谦卑地笑了笑。>$B$B你想知道你的未来吗？听听灵魂的低语？我恰好懂一点法术。而且最近——请别笑——我用它来为那些悲惨的、孤独的、消沉的人效力。' WHERE `ID` = 9997142 AND `text0_1` = '<The nearly blind troll leans forward, inspecting you. She flashes a humble smile with her teeth.>$B$BYa wanna know ya future? Hear da voices of da spirits? I fortunately know a little magic. And here lately, please don\'t laugh, I use it on behalf of da miserable, da lonely, and depressed.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997142 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997142, 'zhCN', '<那位几乎失明的巨魔探身打量你。她露出牙齿，谦卑地笑了笑。>$B$B你想知道你的未来吗？听听灵魂的低语？我恰好懂一点法术。而且最近——请别笑——我用它来为那些悲惨的、孤独的、消沉的人效力。', '<那位几乎失明的巨魔探身打量你。她露出牙齿，谦卑地笑了笑。>$B$B你想知道你的未来吗？听听灵魂的低语？我恰好懂一点法术。而且最近——请别笑——我用它来为那些悲惨的、孤独的、消沉的人效力。');

-- npc_text: 2 field(s) on key {'ID': '9997143'}
UPDATE `npc_text` SET `text0_0` = '你试过我们的模拟器了吗？如果玩得不开心，我们退钱！' WHERE `ID` = 9997143 AND `text0_0` = 'Have you tried our simulator yet? If you don\'t have fun, we\'ll refund your money!';
UPDATE `npc_text` SET `text0_1` = '你试过我们的模拟器了吗？如果玩得不开心，我们退钱！' WHERE `ID` = 9997143 AND `text0_1` = 'Have you tried our simulator yet? If you don\'t have fun, we\'ll refund your money!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997143 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997143, 'zhCN', '你试过我们的模拟器了吗？如果玩得不开心，我们退钱！', '你试过我们的模拟器了吗？如果玩得不开心，我们退钱！');

-- npc_text: 2 field(s) on key {'ID': '9997144'}
UPDATE `npc_text` SET `text0_0` = '转一把，看看你赢什么！' WHERE `ID` = 9997144 AND `text0_0` = 'Take a spin, see what you win!';
UPDATE `npc_text` SET `text0_1` = '转一把，看看你赢什么！' WHERE `ID` = 9997144 AND `text0_1` = 'Take a spin, see what you win!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997144 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997144, 'zhCN', '转一把，看看你赢什么！', '转一把，看看你赢什么！');

-- npc_text: 2 field(s) on key {'ID': '9997145'}
UPDATE `npc_text` SET `text0_0` = '哦！你好。今天真热，不是吗？我一直惦记着过山车上那些可怜的工人。' WHERE `ID` = 9997145 AND `text0_0` = 'Oh! Hello there. Hot one today, isn\'t it? I keep thinking about those poor workers up on the roller coaster.';
UPDATE `npc_text` SET `text0_1` = '哦！你好。今天真热，不是吗？我一直惦记着过山车上那些可怜的工人。' WHERE `ID` = 9997145 AND `text0_1` = 'Oh! Hello there. Hot one today, isn\'t it? I keep thinking about those poor workers up on the roller coaster.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997145 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997145, 'zhCN', '哦！你好。今天真热，不是吗？我一直惦记着过山车上那些可怜的工人。', '哦！你好。今天真热，不是吗？我一直惦记着过山车上那些可怜的工人。');

-- npc_text: 2 field(s) on key {'ID': '9997146'}
UPDATE `npc_text` SET `text0_0` = '说话小声点，朋友。我有些货是不带收据的，你懂我的意思。' WHERE `ID` = 9997146 AND `text0_0` = 'Keep your voice down, friend. Some of my goods don\'t come with receipts, if you know what I mean.';
UPDATE `npc_text` SET `text0_1` = '说话小声点，朋友。我有些货是不带收据的，你懂我的意思。' WHERE `ID` = 9997146 AND `text0_1` = 'Keep your voice down, friend. Some of my goods don\'t come with receipts, if you know what I mean.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997146 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997146, 'zhCN', '说话小声点，朋友。我有些货是不带收据的，你懂我的意思。', '说话小声点，朋友。我有些货是不带收据的，你懂我的意思。');

-- npc_text: 2 field(s) on key {'ID': '9997147'}
UPDATE `npc_text` SET `text0_0` = '当然是利他！我刚好继承了母亲的财产，却完全不知道拿这么多钱做什么。我整天沉溺于挥霍，在安德麦的赌场里大把烧钱，直到我忽然想明白：艾泽拉斯真正的问题不是饥饿或暴力，而是无聊！$B$B只有无聊的人才有时间去难过。还有谁会去干发动战争这种白费力气的蠢事呢？$B$B于是我想，为什么不用欢笑和鲜明的色彩来治愈艾泽拉斯呢？我要建一个人类和兽人都能相互理解的地方，不管他们说什么语言；在那儿每个人都玩得太开心，以至于没时间去怀旧恨。$B$B利他，我的朋友。当然，如果顺带赚点钱，谁又能怪我呢？' WHERE `ID` = 9997147 AND `text0_0` = 'Altruism, of course! I had just inherited my mother\'s fortune and had no clue what to do with all that money. I spent my days indulging in vice, burning through bills in the betting houses of Undermine, when it hit me: the real problem in Azeroth wasn\'t hunger or violence; it was boredom!$B$BOnly a bored person has time to be sad. And who else would embark on the wasteful endeavor of starting a war?$B$BSo, I thought, why not heal Azeroth with laughter and bright colors? I\'d create a place where humans and orcs could understand each other, no matter their language, where everyone would have so much fun that there\'d be no time to harbor old hatreds.$B$BAltruism, my friend. And hey, if I make some money along the way, who could blame me?';
UPDATE `npc_text` SET `text0_1` = '当然是利他！我刚好继承了母亲的财产，却完全不知道拿这么多钱做什么。我整天沉溺于挥霍，在安德麦的赌场里大把烧钱，直到我忽然想明白：艾泽拉斯真正的问题不是饥饿或暴力，而是无聊！$B$B只有无聊的人才有时间去难过。还有谁会去干发动战争这种白费力气的蠢事呢？$B$B于是我想，为什么不用欢笑和鲜明的色彩来治愈艾泽拉斯呢？我要建一个人类和兽人都能相互理解的地方，不管他们说什么语言；在那儿每个人都玩得太开心，以至于没时间去怀旧恨。$B$B利他，我的朋友。当然，如果顺带赚点钱，谁又能怪我呢？' WHERE `ID` = 9997147 AND `text0_1` = 'Altruism, of course! I had just inherited my mother\'s fortune and had no clue what to do with all that money. I spent my days indulging in vice, burning through bills in the betting houses of Undermine, when it hit me: the real problem in Azeroth wasn\'t hunger or violence; it was boredom!$B$BOnly a bored person has time to be sad. And who else would embark on the wasteful endeavor of starting a war?$B$BSo, I thought, why not heal Azeroth with laughter and bright colors? I\'d create a place where humans and orcs could understand each other, no matter their language, where everyone would have so much fun that there\'d be no time to harbor old hatreds.$B$BAltruism, my friend. And hey, if I make some money along the way, who could blame me?';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997147 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997147, 'zhCN', '当然是利他！我刚好继承了母亲的财产，却完全不知道拿这么多钱做什么。我整天沉溺于挥霍，在安德麦的赌场里大把烧钱，直到我忽然想明白：艾泽拉斯真正的问题不是饥饿或暴力，而是无聊！$B$B只有无聊的人才有时间去难过。还有谁会去干发动战争这种白费力气的蠢事呢？$B$B于是我想，为什么不用欢笑和鲜明的色彩来治愈艾泽拉斯呢？我要建一个人类和兽人都能相互理解的地方，不管他们说什么语言；在那儿每个人都玩得太开心，以至于没时间去怀旧恨。$B$B利他，我的朋友。当然，如果顺带赚点钱，谁又能怪我呢？', '当然是利他！我刚好继承了母亲的财产，却完全不知道拿这么多钱做什么。我整天沉溺于挥霍，在安德麦的赌场里大把烧钱，直到我忽然想明白：艾泽拉斯真正的问题不是饥饿或暴力，而是无聊！$B$B只有无聊的人才有时间去难过。还有谁会去干发动战争这种白费力气的蠢事呢？$B$B于是我想，为什么不用欢笑和鲜明的色彩来治愈艾泽拉斯呢？我要建一个人类和兽人都能相互理解的地方，不管他们说什么语言；在那儿每个人都玩得太开心，以至于没时间去怀旧恨。$B$B利他，我的朋友。当然，如果顺带赚点钱，谁又能怪我呢？');

-- npc_text: 2 field(s) on key {'ID': '9997148'}
UPDATE `npc_text` SET `text0_0` = '我继承自母亲的机会嗅觉。我父亲娶她的时候都九十多岁了，一点不夸张！$B$B你看……这座岛是天然的天堂，但更重要的是，这片群岛注定要成为全球贸易的关键枢纽。邻近的阿扎尔城每几年人口就翻一倍，而地精卡特尔们也乐于为我们提供水和电力。不过最吸引人的资产，还是阿扎尔的市民，以及成群涌进港口、急着花钱的访客。$B$B用不了多久，比起阿扎尔这闪亮的都会，科赞就会像个山寨货。这座集市不过是锦上添花。' WHERE `ID` = 9997148 AND `text0_0` = 'My knack for opportunities, inherited from my mother. My father was in his nineties when they got married, no less!$B$BYou see... This island is a natural paradise, but more importantly, the archipelago is destined to become a key nexus for global trade. The neighboring city of Azzar doubles its population every few years, and the goblin Cartels are kind enough to provide us with water and electricity. The most attractive asset, however, is the citizens of Azzar and the myriad visitors flocking to its ports eager to spend.$B$BBefore long, Kezan will look like a knockoff compared to the shining metropolis of Azzar. This faire is just the cherry on top.';
UPDATE `npc_text` SET `text0_1` = '我继承自母亲的机会嗅觉。我父亲娶她的时候都九十多岁了，一点不夸张！$B$B你看……这座岛是天然的天堂，但更重要的是，这片群岛注定要成为全球贸易的关键枢纽。邻近的阿扎尔城每几年人口就翻一倍，而地精卡特尔们也乐于为我们提供水和电力。不过最吸引人的资产，还是阿扎尔的市民，以及成群涌进港口、急着花钱的访客。$B$B用不了多久，比起阿扎尔这闪亮的都会，科赞就会像个山寨货。这座集市不过是锦上添花。' WHERE `ID` = 9997148 AND `text0_1` = 'My knack for opportunities, inherited from my mother. My father was in his nineties when they got married, no less!$B$BYou see... This island is a natural paradise, but more importantly, the archipelago is destined to become a key nexus for global trade. The neighboring city of Azzar doubles its population every few years, and the goblin Cartels are kind enough to provide us with water and electricity. The most attractive asset, however, is the citizens of Azzar and the myriad visitors flocking to its ports eager to spend.$B$BBefore long, Kezan will look like a knockoff compared to the shining metropolis of Azzar. This faire is just the cherry on top.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997148 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997148, 'zhCN', '我继承自母亲的机会嗅觉。我父亲娶她的时候都九十多岁了，一点不夸张！$B$B你看……这座岛是天然的天堂，但更重要的是，这片群岛注定要成为全球贸易的关键枢纽。邻近的阿扎尔城每几年人口就翻一倍，而地精卡特尔们也乐于为我们提供水和电力。不过最吸引人的资产，还是阿扎尔的市民，以及成群涌进港口、急着花钱的访客。$B$B用不了多久，比起阿扎尔这闪亮的都会，科赞就会像个山寨货。这座集市不过是锦上添花。', '我继承自母亲的机会嗅觉。我父亲娶她的时候都九十多岁了，一点不夸张！$B$B你看……这座岛是天然的天堂，但更重要的是，这片群岛注定要成为全球贸易的关键枢纽。邻近的阿扎尔城每几年人口就翻一倍，而地精卡特尔们也乐于为我们提供水和电力。不过最吸引人的资产，还是阿扎尔的市民，以及成群涌进港口、急着花钱的访客。$B$B用不了多久，比起阿扎尔这闪亮的都会，科赞就会像个山寨货。这座集市不过是锦上添花。');

-- npc_text: 2 field(s) on key {'ID': '9997149'}
UPDATE `npc_text` SET `text0_0` = '嗯……<吉兹莫摸着尖尖的下巴。>$B$B这座岛比集市本身大得多。我想象茂密的森林被尖顶帐篷取代，藤蔓换成缆线，萤火虫变成霓虹灯。原本只有青草和泥土的地方铺满沥青与石板。要是由我做主，连那座山都不会放过；它那么高……想象一下从山顶一路滑到海里的大滑梯！$B$B不过，我们虽然总需要新投资人，但预测必须非常务实。而且对合作对象要非常挑剔。' WHERE `ID` = 9997149 AND `text0_0` = 'Hm... <Gizmo strokes his pointy chin.>$B$BThe island is much larger than the faire itself. I imagine the lush forest trees replaced by pointy tent roofs, vines swapped for cables, and neon lights instead of fireflies. Asphalt and stone where there was only grass and mud. If it were up to me, not even the mountain would be spared; it\'s so tall... Imagine a slide up there that went all the way down to the sea!$B$BAlthough we always need new investors, one must be very realistic in their projections. And very picky about who they partner with.';
UPDATE `npc_text` SET `text0_1` = '嗯……<吉兹莫摸着尖尖的下巴。>$B$B这座岛比集市本身大得多。我想象茂密的森林被尖顶帐篷取代，藤蔓换成缆线，萤火虫变成霓虹灯。原本只有青草和泥土的地方铺满沥青与石板。要是由我做主，连那座山都不会放过；它那么高……想象一下从山顶一路滑到海里的大滑梯！$B$B不过，我们虽然总需要新投资人，但预测必须非常务实。而且对合作对象要非常挑剔。' WHERE `ID` = 9997149 AND `text0_1` = 'Hm... <Gizmo strokes his pointy chin.>$B$BThe island is much larger than the faire itself. I imagine the lush forest trees replaced by pointy tent roofs, vines swapped for cables, and neon lights instead of fireflies. Asphalt and stone where there was only grass and mud. If it were up to me, not even the mountain would be spared; it\'s so tall... Imagine a slide up there that went all the way down to the sea!$B$BAlthough we always need new investors, one must be very realistic in their projections. And very picky about who they partner with.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997149 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997149, 'zhCN', '嗯……<吉兹莫摸着尖尖的下巴。>$B$B这座岛比集市本身大得多。我想象茂密的森林被尖顶帐篷取代，藤蔓换成缆线，萤火虫变成霓虹灯。原本只有青草和泥土的地方铺满沥青与石板。要是由我做主，连那座山都不会放过；它那么高……想象一下从山顶一路滑到海里的大滑梯！$B$B不过，我们虽然总需要新投资人，但预测必须非常务实。而且对合作对象要非常挑剔。', '嗯……<吉兹莫摸着尖尖的下巴。>$B$B这座岛比集市本身大得多。我想象茂密的森林被尖顶帐篷取代，藤蔓换成缆线，萤火虫变成霓虹灯。原本只有青草和泥土的地方铺满沥青与石板。要是由我做主，连那座山都不会放过；它那么高……想象一下从山顶一路滑到海里的大滑梯！$B$B不过，我们虽然总需要新投资人，但预测必须非常务实。而且对合作对象要非常挑剔。');

-- npc_text: 2 field(s) on key {'ID': '9997150'}
UPDATE `npc_text` SET `text0_0` = '结果好，一切都好。这座热闹的集市已经证明是我们最成功的投资之一。' WHERE `ID` = 9997150 AND `text0_0` = 'All\'s well that ends well. This bustling faire has crowned itself as one of our best investments.';
UPDATE `npc_text` SET `text0_1` = '结果好，一切都好。这座热闹的集市已经证明是我们最成功的投资之一。' WHERE `ID` = 9997150 AND `text0_1` = 'All\'s well that ends well. This bustling faire has crowned itself as one of our best investments.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997150 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997150, 'zhCN', '结果好，一切都好。这座热闹的集市已经证明是我们最成功的投资之一。', '结果好，一切都好。这座热闹的集市已经证明是我们最成功的投资之一。');

-- npc_text: 2 field(s) on key {'ID': '9997151'}
UPDATE `npc_text` SET `text0_0` = '干一杯？' WHERE `ID` = 9997151 AND `text0_0` = 'A toast?';
UPDATE `npc_text` SET `text0_1` = '干一杯？' WHERE `ID` = 9997151 AND `text0_1` = 'A toast?';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997151 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997151, 'zhCN', '干一杯？', '干一杯？');

-- npc_text: 2 field(s) on key {'ID': '9997152'}
UPDATE `npc_text` SET `text0_0` = '这里是贵宾区，亲爱的。酒馆在那边……' WHERE `ID` = 9997152 AND `text0_0` = 'This is the VIP area, darling. The tavern is over there...';
UPDATE `npc_text` SET `text0_1` = '这里是贵宾区，亲爱的。酒馆在那边……' WHERE `ID` = 9997152 AND `text0_1` = 'This is the VIP area, darling. The tavern is over there...';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997152 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997152, 'zhCN', '这里是贵宾区，亲爱的。酒馆在那边……', '这里是贵宾区，亲爱的。酒馆在那边……');

-- npc_text: 2 field(s) on key {'ID': '9997153'}
UPDATE `npc_text` SET `text0_0` = '这座集市是对光与色彩的庆典。有了这样一处所在与辉煌的阿扎尔城为邻，我想不出更好的衬托了。' WHERE `ID` = 9997153 AND `text0_0` = 'This faire is a celebration of light and color. I can\'t think of a better complement to the resplendent City of Azzar than having a place like this in its neighborhood.';
UPDATE `npc_text` SET `text0_1` = '这座集市是对光与色彩的庆典。有了这样一处所在与辉煌的阿扎尔城为邻，我想不出更好的衬托了。' WHERE `ID` = 9997153 AND `text0_1` = 'This faire is a celebration of light and color. I can\'t think of a better complement to the resplendent City of Azzar than having a place like this in its neighborhood.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997153 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997153, 'zhCN', '这座集市是对光与色彩的庆典。有了这样一处所在与辉煌的阿扎尔城为邻，我想不出更好的衬托了。', '这座集市是对光与色彩的庆典。有了这样一处所在与辉煌的阿扎尔城为邻，我想不出更好的衬托了。');

-- npc_text: 2 field(s) on key {'ID': '9997154'}
UPDATE `npc_text` SET `text0_0` = '<格里利从你手里夺过徽章，别在自己的夹克上。>$B$B谢谢。我们和吉兹莫的关系纯粹是共生。诺格弗格家族很高兴投资，并为我们独一无二的产品供应像阿扎尔集市这样的地方。发现岛上的原生蘑菇正是研发新型……娱乐物质的完美原料，真是一大乐事。而集市无疑是推广它们的最佳展示窗。$B$B<格里利狡黠地笑着敲了敲徽章。>$B$B这枚徽章，是一桩做得漂亮的生意成功的象征。' WHERE `ID` = 9997154 AND `text0_0` = '<Greely snatches the pin from your hands and puts it on their jacket.>$B$BThank you. The relationship with Gizmo has been purely symbiotic. The Noggenfogger family is delighted to invest and supply such a unique place as the Azzar Faire with our products. It was a real joy to discover that the native mushrooms of the island were the perfect raw material to develop new... recreational substances. And the Faire is undoubtedly the perfect showcase to market them.$B$B<Greely taps the pin with a cunning smile.>$B$BThis pin is a symbol of the success of a well-done business.';
UPDATE `npc_text` SET `text0_1` = '<格里利从你手里夺过徽章，别在自己的夹克上。>$B$B谢谢。我们和吉兹莫的关系纯粹是共生。诺格弗格家族很高兴投资，并为我们独一无二的产品供应像阿扎尔集市这样的地方。发现岛上的原生蘑菇正是研发新型……娱乐物质的完美原料，真是一大乐事。而集市无疑是推广它们的最佳展示窗。$B$B<格里利狡黠地笑着敲了敲徽章。>$B$B这枚徽章，是一桩做得漂亮的生意成功的象征。' WHERE `ID` = 9997154 AND `text0_1` = '<Greely snatches the pin from your hands and puts it on their jacket.>$B$BThank you. The relationship with Gizmo has been purely symbiotic. The Noggenfogger family is delighted to invest and supply such a unique place as the Azzar Faire with our products. It was a real joy to discover that the native mushrooms of the island were the perfect raw material to develop new... recreational substances. And the Faire is undoubtedly the perfect showcase to market them.$B$B<Greely taps the pin with a cunning smile.>$B$BThis pin is a symbol of the success of a well-done business.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997154 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997154, 'zhCN', '<格里利从你手里夺过徽章，别在自己的夹克上。>$B$B谢谢。我们和吉兹莫的关系纯粹是共生。诺格弗格家族很高兴投资，并为我们独一无二的产品供应像阿扎尔集市这样的地方。发现岛上的原生蘑菇正是研发新型……娱乐物质的完美原料，真是一大乐事。而集市无疑是推广它们的最佳展示窗。$B$B<格里利狡黠地笑着敲了敲徽章。>$B$B这枚徽章，是一桩做得漂亮的生意成功的象征。', '<格里利从你手里夺过徽章，别在自己的夹克上。>$B$B谢谢。我们和吉兹莫的关系纯粹是共生。诺格弗格家族很高兴投资，并为我们独一无二的产品供应像阿扎尔集市这样的地方。发现岛上的原生蘑菇正是研发新型……娱乐物质的完美原料，真是一大乐事。而集市无疑是推广它们的最佳展示窗。$B$B<格里利狡黠地笑着敲了敲徽章。>$B$B这枚徽章，是一桩做得漂亮的生意成功的象征。');

-- npc_text: 2 field(s) on key {'ID': '9997155'}
UPDATE `npc_text` SET `text0_0` = '一枚徽章？$B$B<阿尔达拉不情愿地接过。>$B$B一枚用来折磨我的徽章，因为我的酒是精炼的琼浆，是传统与卓越的象征，与这座喧嚣的集市格格不入。看到消费者如此轻视我的产品、把它当普通酒水对待，连杯中之物的珍贵都不懂就一饮而尽，真让人痛心。$B$B<阿尔达拉看了看徽章，又看了看你，神情中混杂着挫败与认命。>$B$B不过，我无法否认它带来的利润。' WHERE `ID` = 9997155 AND `text0_0` = 'A pin?$B$B<Aldara accepts it begrudgingly.>$B$BA pin to torment me, for my liquor is a refined elixir, a symbol of tradition and excellence completely out of place in this bustling faire. It\'s distressing to see how consumers trivialize and treat my product like a common drink, consuming it without even understanding the liquid jewel they hold in their glasses.$B$B<Aldara looks at the pin and then at you with a mix of frustration and resignation.>$B$BI, however, cannot deny the profits of it.';
UPDATE `npc_text` SET `text0_1` = '一枚徽章？$B$B<阿尔达拉不情愿地接过。>$B$B一枚用来折磨我的徽章，因为我的酒是精炼的琼浆，是传统与卓越的象征，与这座喧嚣的集市格格不入。看到消费者如此轻视我的产品、把它当普通酒水对待，连杯中之物的珍贵都不懂就一饮而尽，真让人痛心。$B$B<阿尔达拉看了看徽章，又看了看你，神情中混杂着挫败与认命。>$B$B不过，我无法否认它带来的利润。' WHERE `ID` = 9997155 AND `text0_1` = 'A pin?$B$B<Aldara accepts it begrudgingly.>$B$BA pin to torment me, for my liquor is a refined elixir, a symbol of tradition and excellence completely out of place in this bustling faire. It\'s distressing to see how consumers trivialize and treat my product like a common drink, consuming it without even understanding the liquid jewel they hold in their glasses.$B$B<Aldara looks at the pin and then at you with a mix of frustration and resignation.>$B$BI, however, cannot deny the profits of it.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997155 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997155, 'zhCN', '一枚徽章？$B$B<阿尔达拉不情愿地接过。>$B$B一枚用来折磨我的徽章，因为我的酒是精炼的琼浆，是传统与卓越的象征，与这座喧嚣的集市格格不入。看到消费者如此轻视我的产品、把它当普通酒水对待，连杯中之物的珍贵都不懂就一饮而尽，真让人痛心。$B$B<阿尔达拉看了看徽章，又看了看你，神情中混杂着挫败与认命。>$B$B不过，我无法否认它带来的利润。', '一枚徽章？$B$B<阿尔达拉不情愿地接过。>$B$B一枚用来折磨我的徽章，因为我的酒是精炼的琼浆，是传统与卓越的象征，与这座喧嚣的集市格格不入。看到消费者如此轻视我的产品、把它当普通酒水对待，连杯中之物的珍贵都不懂就一饮而尽，真让人痛心。$B$B<阿尔达拉看了看徽章，又看了看你，神情中混杂着挫败与认命。>$B$B不过，我无法否认它带来的利润。');

-- npc_text: 2 field(s) on key {'ID': '9997156'}
UPDATE `npc_text` SET `text0_0` = '哦，吉兹莫真是太傻了！一枚徽章当作谢礼？根本没必要！$B$B<地精带着假笑接过这枚小金属徽章，却没有别上，而是扔进了裙兜最底下。>$B$B还有别的事吗？没有？太好了！要是我资助的每家公司都得别一枚徽章……我的领口都不够用了。那可真要毁了这座集市！去问阿尔达拉、格里利或霍巴特吧。我主持的那家银行，在他们每个人的生意里都有股份。' WHERE `ID` = 9997156 AND `text0_0` = 'Oh, but Gizmo is so silly! A pin as thanks? It wasn\'t necessary!$B$B<The goblin accepts the small metal badge with a fake smile. Instead of wearing it, she throws it into the bottom of her dress pocket.>$B$BAnything else? No? Splendid! If I had to wear a pin for every company I\'ve funded... I\'d run out of neckline. And that would really ruin the faire! Ask Aldara, Greely, or Hobart. The bank I preside over has a stake in all their businesses.';
UPDATE `npc_text` SET `text0_1` = '哦，吉兹莫真是太傻了！一枚徽章当作谢礼？根本没必要！$B$B<地精带着假笑接过这枚小金属徽章，却没有别上，而是扔进了裙兜最底下。>$B$B还有别的事吗？没有？太好了！要是我资助的每家公司都得别一枚徽章……我的领口都不够用了。那可真要毁了这座集市！去问阿尔达拉、格里利或霍巴特吧。我主持的那家银行，在他们每个人的生意里都有股份。' WHERE `ID` = 9997156 AND `text0_1` = 'Oh, but Gizmo is so silly! A pin as thanks? It wasn\'t necessary!$B$B<The goblin accepts the small metal badge with a fake smile. Instead of wearing it, she throws it into the bottom of her dress pocket.>$B$BAnything else? No? Splendid! If I had to wear a pin for every company I\'ve funded... I\'d run out of neckline. And that would really ruin the faire! Ask Aldara, Greely, or Hobart. The bank I preside over has a stake in all their businesses.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997156 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997156, 'zhCN', '哦，吉兹莫真是太傻了！一枚徽章当作谢礼？根本没必要！$B$B<地精带着假笑接过这枚小金属徽章，却没有别上，而是扔进了裙兜最底下。>$B$B还有别的事吗？没有？太好了！要是我资助的每家公司都得别一枚徽章……我的领口都不够用了。那可真要毁了这座集市！去问阿尔达拉、格里利或霍巴特吧。我主持的那家银行，在他们每个人的生意里都有股份。', '哦，吉兹莫真是太傻了！一枚徽章当作谢礼？根本没必要！$B$B<地精带着假笑接过这枚小金属徽章，却没有别上，而是扔进了裙兜最底下。>$B$B还有别的事吗？没有？太好了！要是我资助的每家公司都得别一枚徽章……我的领口都不够用了。那可真要毁了这座集市！去问阿尔达拉、格里利或霍巴特吧。我主持的那家银行，在他们每个人的生意里都有股份。');

-- npc_text: 2 field(s) on key {'ID': '9997157'}
UPDATE `npc_text` SET `text0_0` = '如你所知，休闲对地精社会至关重要。我们的首都要成为世界北方最强大的力量，而要实现如此宏大的目标，就必须支持像这座集市一样精彩的文化项目。$B$B<霍巴特骄傲地看了看那枚徽章。>$B$B顺带说，徽章不错。我会乐意戴上它。' WHERE `ID` = 9997157 AND `text0_0` = 'Leisure, as you know, is essential for goblin society. Our capital aims to become the greatest power in the northern regions of the world, and to achieve such an ambitious goal, it is necessary to back splendid cultural initiatives like this faire.$B$B<Hobart takes a proud look at the pin.>$B$BNice pin, by the way. I\'ll wear it with pleasure.';
UPDATE `npc_text` SET `text0_1` = '如你所知，休闲对地精社会至关重要。我们的首都要成为世界北方最强大的力量，而要实现如此宏大的目标，就必须支持像这座集市一样精彩的文化项目。$B$B<霍巴特骄傲地看了看那枚徽章。>$B$B顺带说，徽章不错。我会乐意戴上它。' WHERE `ID` = 9997157 AND `text0_1` = 'Leisure, as you know, is essential for goblin society. Our capital aims to become the greatest power in the northern regions of the world, and to achieve such an ambitious goal, it is necessary to back splendid cultural initiatives like this faire.$B$B<Hobart takes a proud look at the pin.>$B$BNice pin, by the way. I\'ll wear it with pleasure.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997157 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997157, 'zhCN', '如你所知，休闲对地精社会至关重要。我们的首都要成为世界北方最强大的力量，而要实现如此宏大的目标，就必须支持像这座集市一样精彩的文化项目。$B$B<霍巴特骄傲地看了看那枚徽章。>$B$B顺带说，徽章不错。我会乐意戴上它。', '如你所知，休闲对地精社会至关重要。我们的首都要成为世界北方最强大的力量，而要实现如此宏大的目标，就必须支持像这座集市一样精彩的文化项目。$B$B<霍巴特骄傲地看了看那枚徽章。>$B$B顺带说，徽章不错。我会乐意戴上它。');

-- npc_text: 2 field(s) on key {'ID': '9997158'}
UPDATE `npc_text` SET `text0_0` = '<尼克斯把幸运盒在手里翻了个面，咧嘴一笑。>$B$B吉兹莫和他的促销活动……好吧好吧！第一个就按他承诺的免费。来，门票退给你。$B$B现在去开吧。愿幸运眷顾你……也眷顾本店！' WHERE `ID` = 9997158 AND `text0_0` = '<Nix flips the Lucky Box over in his hands and grins.>$B$BGizmo and his promotions... Fine, fine! The first one is on the house, just like he promised. Here, your tickets back.$B$BNow go on, open it. May luck smile on you... and on the house!';
UPDATE `npc_text` SET `text0_1` = '<尼克斯把幸运盒在手里翻了个面，咧嘴一笑。>$B$B吉兹莫和他的促销活动……好吧好吧！第一个就按他承诺的免费。来，门票退给你。$B$B现在去开吧。愿幸运眷顾你……也眷顾本店！' WHERE `ID` = 9997158 AND `text0_1` = '<Nix flips the Lucky Box over in his hands and grins.>$B$BGizmo and his promotions... Fine, fine! The first one is on the house, just like he promised. Here, your tickets back.$B$BNow go on, open it. May luck smile on you... and on the house!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997158 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997158, 'zhCN', '<尼克斯把幸运盒在手里翻了个面，咧嘴一笑。>$B$B吉兹莫和他的促销活动……好吧好吧！第一个就按他承诺的免费。来，门票退给你。$B$B现在去开吧。愿幸运眷顾你……也眷顾本店！', '<尼克斯把幸运盒在手里翻了个面，咧嘴一笑。>$B$B吉兹莫和他的促销活动……好吧好吧！第一个就按他承诺的免费。来，门票退给你。$B$B现在去开吧。愿幸运眷顾你……也眷顾本店！');

-- npc_text: 2 field(s) on key {'ID': '9997159'}
UPDATE `npc_text` SET `text0_0` = '<靠近那位戴面具的弄臣时，你感到不安。他每动一下，铃铛就发出欢快的叮当声，却像是危险的前奏。>' WHERE `ID` = 9997159 AND `text0_0` = '<You feel uneasy as you approach the masked jester. The cheerful jingle of his bells with every move seems to spell danger.>';
UPDATE `npc_text` SET `text0_1` = '<靠近那位戴面具的弄臣时，你感到不安。他每动一下，铃铛就发出欢快的叮当声，却像是危险的前奏。>' WHERE `ID` = 9997159 AND `text0_1` = '<You feel uneasy as you approach the masked jester. The cheerful jingle of his bells with every move seems to spell danger.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997159 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997159, 'zhCN', '<靠近那位戴面具的弄臣时，你感到不安。他每动一下，铃铛就发出欢快的叮当声，却像是危险的前奏。>', '<靠近那位戴面具的弄臣时，你感到不安。他每动一下，铃铛就发出欢快的叮当声，却像是危险的前奏。>');

-- npc_text: 2 field(s) on key {'ID': '9997161'}
UPDATE `npc_text` SET `text0_0` = '<奇拉格以手势要你把音量降低。>' WHERE `ID` = 9997161 AND `text0_0` = '<Kilag motions you to keep your voice down.>';
UPDATE `npc_text` SET `text0_1` = '<奇拉格以手势要你把音量降低。>' WHERE `ID` = 9997161 AND `text0_1` = '<Kilag motions you to keep your voice down.>';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997161 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997161, 'zhCN', '<奇拉格以手势要你把音量降低。>', '<奇拉格以手势要你把音量降低。>');

-- npc_text: 1 field(s) on key {'ID': '9997200'}
UPDATE `npc_text` SET `text0_0` = '你知道，那些声音说服了所有人。但我不信。我一个字都不信。一刻都没信过。我一直知道那不是洛阿在跟我们说话。怎么可能是呢？它的声音太甜美、太诱人了。洛阿不会做出那样的承诺。$B$B蠢货……时间证明我是对的。可即便我的族人被他们释放出的那头野兽撕碎，我发现自己竟从「我一早就说对了」这件事里得到一种阴暗的满足。' WHERE `ID` = 9997200 AND `text0_0` = 'Da voices convinced everywun, ya know? But not me. I didn\'t believe a word of it. Not for a second. I always knew it wasn\'t a loa speakin\' to us. How could it be? Its voice was too sweet, too temptin\'. Da loa don\'t make such promises.$B$BFools... Time proved me right. But even as my people were torn apart by da beast dey had unleashed, I found a dark satisfaction in knowin\' I had been right all along.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997200 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997200, 'zhCN', '你知道，那些声音说服了所有人。但我不信。我一个字都不信。一刻都没信过。我一直知道那不是洛阿在跟我们说话。怎么可能是呢？它的声音太甜美、太诱人了。洛阿不会做出那样的承诺。$B$B蠢货……时间证明我是对的。可即便我的族人被他们释放出的那头野兽撕碎，我发现自己竟从「我一早就说对了」这件事里得到一种阴暗的满足。');

-- npc_text: 1 field(s) on key {'ID': '9997201'}
UPDATE `npc_text` SET `text0_0` = '什么都别碰！连想都别想去碰……$B$B这些遗骸极其脆弱。这些木乃伊有一万五千多年历史。你明白那有多久吗？比你我能数的还久。$B$B这些巨魔是在他们的文明崩塌前不久被特意埋葬在这里的。我还在努力弄清这座岛上发生了什么、他们为何如此突然地消失。真令人不安。' WHERE `ID` = 9997201 AND `text0_0` = 'Don\'t touch anything! Don\'t even think about touching anything...$B$BThe remains are extraordinarily fragile. These mummies are over fifteen thousand years old. Do you realize how long that is? More than you or I can count.$B$BThey buried these trolls specifically some time before the collapse of their civilization. I\'m still trying to figure out what happened on this island and why they disappeared so abruptly. Disturbing, indeed.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997201 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997201, 'zhCN', '什么都别碰！连想都别想去碰……$B$B这些遗骸极其脆弱。这些木乃伊有一万五千多年历史。你明白那有多久吗？比你我能数的还久。$B$B这些巨魔是在他们的文明崩塌前不久被特意埋葬在这里的。我还在努力弄清这座岛上发生了什么、他们为何如此突然地消失。真令人不安。');

-- npc_text: 1 field(s) on key {'ID': '9997202'}
UPDATE `npc_text` SET `text0_0` = '<那只小地精被黏糊糊的蛛网牢牢困住。>$B$B哎哟、哎哟、哎哟……是米基让你来的吗？在那些蜘蛛回来之前把我弄出去！我保证再也不偷偷溜出集市了！' WHERE `ID` = 9997202 AND `text0_0` = '<The little goblin is stuck fast in a sticky web.>$B$BOw, ow, ow... Did Miki send you? Get me out of here before those spiders come back! I promise I\'ll never sneak out of the faire again!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997202 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997202, 'zhCN', '<那只小地精被黏糊糊的蛛网牢牢困住。>$B$B哎哟、哎哟、哎哟……是米基让你来的吗？在那些蜘蛛回来之前把我弄出去！我保证再也不偷偷溜出集市了！');

-- npc_text: 2 field(s) on key {'ID': '9997203'}
UPDATE `npc_text` SET `text0_0` = '哦！你是拉布利的杂耍演员吗？来吧，我准备好了！' WHERE `ID` = 9997203 AND `text0_0` = 'Ooh, are you one of Labley\'s jugglers? Go on then, I\'m ready!';
UPDATE `npc_text` SET `text0_1` = '哦！你是拉布利的杂耍演员吗？来吧，我准备好了！' WHERE `ID` = 9997203 AND `text0_1` = 'Ooh, are you one of Labley\'s jugglers? Go on then, I\'m ready!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997203 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997203, 'zhCN', '哦！你是拉布利的杂耍演员吗？来吧，我准备好了！', '哦！你是拉布利的杂耍演员吗？来吧，我准备好了！');

-- npc_text: 1 field(s) on key {'ID': '9997210'}
UPDATE `npc_text` SET `text0_0` = '欢迎来到阿扎尔集市！在找什么特定的地方吗？尽管问，我很乐意给你指路！' WHERE `ID` = 9997210 AND `text0_0` = 'Welcome to the Azzar Faire! Looking for something specific? Just ask, and I\'ll gladly point you in the right direction!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997210 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997210, 'zhCN', '欢迎来到阿扎尔集市！在找什么特定的地方吗？尽管问，我很乐意给你指路！');

-- npc_text: 1 field(s) on key {'ID': '9997211'}
UPDATE `npc_text` SET `text0_0` = '想兑换你的阿扎尔集市门票？超简单！奖励管理员梅加随时为你服务。她在中央帐篷里。我在地图上标出来，免得你迷路！' WHERE `ID` = 9997211 AND `text0_0` = 'Want to redeem your Azzar Faire tickets? It\'s super easy! Mega, the rewards manager, is at your service. You can find her in the central tent. I\'ll mark it on the map so you won\'t get lost!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997211 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997211, 'zhCN', '想兑换你的阿扎尔集市门票？超简单！奖励管理员梅加随时为你服务。她在中央帐篷里。我在地图上标出来，免得你迷路！');

-- npc_text: 1 field(s) on key {'ID': '9997212'}
UPDATE `npc_text` SET `text0_0` = '这里没有旅店。中央帐篷的酒馆有吃有喝。在那儿绑定炉石，就当是家。我在地图上标出来！' WHERE `ID` = 9997212 AND `text0_0` = 'No inn here. Tavern got food and drink, central tent. Set hearthstone there, call it home. Marking map!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997212 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997212, 'zhCN', '这里没有旅店。中央帐篷的酒馆有吃有喝。在那儿绑定炉石，就当是家。我在地图上标出来！');

-- npc_text: 1 field(s) on key {'ID': '9997213'}
UPDATE `npc_text` SET `text0_0` = '抽奖台？在中央区域，酒馆后面。我在地图上标出来！' WHERE `ID` = 9997213 AND `text0_0` = 'Raffle stand? Central area, behind tavern. Marking map!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997213 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997213, 'zhCN', '抽奖台？在中央区域，酒馆后面。我在地图上标出来！');

-- npc_text: 1 field(s) on key {'ID': '9997214'}
UPDATE `npc_text` SET `text0_0` = '邮箱？酒馆旁一个，演艺人员大道入口一个。我标出主要那个！' WHERE `ID` = 9997214 AND `text0_0` = 'Mailboxes? One by tavern, one at Showmens\' Alley entrance. Marking main one!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997214 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997214, 'zhCN', '邮箱？酒馆旁一个，演艺人员大道入口一个。我标出主要那个！');

-- npc_text: 1 field(s) on key {'ID': '9997216'}
UPDATE `npc_text` SET `text0_0` = '海滩酒吧在北海滩最西端。我在地图上精确标出位置，这样你就知道该去哪儿享用岛上最好的鸡尾酒了！' WHERE `ID` = 9997216 AND `text0_0` = 'The beach bar is at the far west end of the north beach. I\'ll pinpoint its location on the map so you\'ll know exactly where to enjoy the best cocktails on the island!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997216 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997216, 'zhCN', '海滩酒吧在北海滩最西端。我在地图上精确标出位置，这样你就知道该去哪儿享用岛上最好的鸡尾酒了！');

-- npc_text: 2 field(s) on key {'ID': '9997220'}
UPDATE `npc_text` SET `text0_0` = '走路当心，孩子。这座岛上每一块木板、每根柱子、每个帐篷桩都是我点头才立起来的。吉兹莫想在夏天前弄好一座集市；这座岛则想继续当丛林。猜猜谁赢了？$B$B清理这片地方的机器现在已经「退休」了。嗯，「退休」。只要门票够，其中一台可以跟你一起退休。' WHERE `ID` = 9997220 AND `text0_0` = 'Watch your step, kid. Every plank, post and tent peg on this island went in on my say-so. Gizmo wanted a faire by summer; the island wanted to stay a jungle. Guess who won?$B$BThe machines that cleared this place are retired now. Well, \'retired.\' For enough tickets, one of them can retire with you.';
UPDATE `npc_text` SET `text0_1` = '走路当心，孩子。这座岛上每一块木板、每根柱子、每个帐篷桩都是我点头才立起来的。吉兹莫想在夏天前弄好一座集市；这座岛则想继续当丛林。猜猜谁赢了？$B$B清理这片地方的机器现在已经「退休」了。嗯，「退休」。只要门票够，其中一台可以跟你一起退休。' WHERE `ID` = 9997220 AND `text0_1` = 'Watch your step, kid. Every plank, post and tent peg on this island went in on my say-so. Gizmo wanted a faire by summer; the island wanted to stay a jungle. Guess who won?$B$BThe machines that cleared this place are retired now. Well, \'retired.\' For enough tickets, one of them can retire with you.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997220 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997220, 'zhCN', '走路当心，孩子。这座岛上每一块木板、每根柱子、每个帐篷桩都是我点头才立起来的。吉兹莫想在夏天前弄好一座集市；这座岛则想继续当丛林。猜猜谁赢了？$B$B清理这片地方的机器现在已经「退休」了。嗯，「退休」。只要门票够，其中一台可以跟你一起退休。', '走路当心，孩子。这座岛上每一块木板、每根柱子、每个帐篷桩都是我点头才立起来的。吉兹莫想在夏天前弄好一座集市；这座岛则想继续当丛林。猜猜谁赢了？$B$B清理这片地方的机器现在已经「退休」了。嗯，「退休」。只要门票够，其中一台可以跟你一起退休。');

-- npc_text: 2 field(s) on key {'ID': '9997221'}
UPDATE `npc_text` SET `text0_0` = '渴了？当然。太阳、海水再加上地精的手艺，谁都会渴。$B$B我有汽水、果汁、泉水，还有给讲究口味的人准备的、来自凋零之歌酒窖的一点小东西。泡沫冲进鼻子里可概不退款。' WHERE `ID` = 9997221 AND `text0_0` = 'Thirsty? Course you are. Sun, sea and goblin cooking will do that to anybody.$B$BI\'ve got soda, juice, spring water, and a little something from the Wiltedsong cellars for those with fancier tastes. No refunds on fizz up the nose.';
UPDATE `npc_text` SET `text0_1` = '渴了？当然。太阳、海水再加上地精的手艺，谁都会渴。$B$B我有汽水、果汁、泉水，还有给讲究口味的人准备的、来自凋零之歌酒窖的一点小东西。泡沫冲进鼻子里可概不退款。' WHERE `ID` = 9997221 AND `text0_1` = 'Thirsty? Course you are. Sun, sea and goblin cooking will do that to anybody.$B$BI\'ve got soda, juice, spring water, and a little something from the Wiltedsong cellars for those with fancier tastes. No refunds on fizz up the nose.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997221 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997221, 'zhCN', '渴了？当然。太阳、海水再加上地精的手艺，谁都会渴。$B$B我有汽水、果汁、泉水，还有给讲究口味的人准备的、来自凋零之歌酒窖的一点小东西。泡沫冲进鼻子里可概不退款。', '渴了？当然。太阳、海水再加上地精的手艺，谁都会渴。$B$B我有汽水、果汁、泉水，还有给讲究口味的人准备的、来自凋零之歌酒窖的一点小东西。泡沫冲进鼻子里可概不退款。');

-- npc_text: 2 field(s) on key {'ID': '9997222'}
UPDATE `npc_text` SET `text0_0` = '快来快来！热狗、汉堡、炸鱼薯条：全都新鲜、全都滚烫、全都用门票支付！$B$B热狗里是什么？肉。什么肉？让你回头再来的那种。戈比什把他的蟹留给自己，你只好将就我的天才手艺了。' WHERE `ID` = 9997222 AND `text0_0` = 'Step up, step up! Hot dogs, burgers, fish and chips: all fresh, all hot, all paid for in tickets!$B$BWhat\'s in the hot dogs? Meat. What kind of meat? The kind that keeps you coming back. Gobish keeps his crab to himself, so you\'ll have to settle for my genius.';
UPDATE `npc_text` SET `text0_1` = '快来快来！热狗、汉堡、炸鱼薯条：全都新鲜、全都滚烫、全都用门票支付！$B$B热狗里是什么？肉。什么肉？让你回头再来的那种。戈比什把他的蟹留给自己，你只好将就我的天才手艺了。' WHERE `ID` = 9997222 AND `text0_1` = 'Step up, step up! Hot dogs, burgers, fish and chips: all fresh, all hot, all paid for in tickets!$B$BWhat\'s in the hot dogs? Meat. What kind of meat? The kind that keeps you coming back. Gobish keeps his crab to himself, so you\'ll have to settle for my genius.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997222 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997222, 'zhCN', '快来快来！热狗、汉堡、炸鱼薯条：全都新鲜、全都滚烫、全都用门票支付！$B$B热狗里是什么？肉。什么肉？让你回头再来的那种。戈比什把他的蟹留给自己，你只好将就我的天才手艺了。', '快来快来！热狗、汉堡、炸鱼薯条：全都新鲜、全都滚烫、全都用门票支付！$B$B热狗里是什么？肉。什么肉？让你回头再来的那种。戈比什把他的蟹留给自己，你只好将就我的天才手艺了。');

-- npc_text: 2 field(s) on key {'ID': '9997223'}
UPDATE `npc_text` SET `text0_0` = '糖才是阿扎尔集市真正的燃料！拐杖糖、大块硬糖、能把你的眉毛烧干净的喷火糖果……$B$B诺格弗格那些？绝对安全。基本吧。要是你开始缩小，走两步缓一缓就好。' WHERE `ID` = 9997223 AND `text0_0` = 'Sugar is the true fuel of the Azzar Faire! Candy canes, jawbreakers, fire-breathing candy that\'ll singe your eyebrows clean off...$B$BThe Noggenfogger ones? Perfectly safe. Mostly. If you start shrinking, just walk it off.';
UPDATE `npc_text` SET `text0_1` = '糖才是阿扎尔集市真正的燃料！拐杖糖、大块硬糖、能把你的眉毛烧干净的喷火糖果……$B$B诺格弗格那些？绝对安全。基本吧。要是你开始缩小，走两步缓一缓就好。' WHERE `ID` = 9997223 AND `text0_1` = 'Sugar is the true fuel of the Azzar Faire! Candy canes, jawbreakers, fire-breathing candy that\'ll singe your eyebrows clean off...$B$BThe Noggenfogger ones? Perfectly safe. Mostly. If you start shrinking, just walk it off.';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997223 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997223, 'zhCN', '糖才是阿扎尔集市真正的燃料！拐杖糖、大块硬糖、能把你的眉毛烧干净的喷火糖果……$B$B诺格弗格那些？绝对安全。基本吧。要是你开始缩小，走两步缓一缓就好。', '糖才是阿扎尔集市真正的燃料！拐杖糖、大块硬糖、能把你的眉毛烧干净的喷火糖果……$B$B诺格弗格那些？绝对安全。基本吧。要是你开始缩小，走两步缓一缓就好。');

-- npc_text: 2 field(s) on key {'ID': '9997224'}
UPDATE `npc_text` SET `text0_0` = '你见过天空亮得连沉眠者都在神殿里翻了个身吗？那是我干的。上周二。$B$B火箭、竞速舱、爆竹……这儿的每样东西都经过完整测试。至少测过一次。点的时候站远点，行吗？' WHERE `ID` = 9997224 AND `text0_0` = 'You ever seen the sky light up so bright the Sleeper rolled over in his temple? That was me. Last Tuesday.$B$BRockets, racing pods, firecrackers... everything here is fully tested. At least once. Stand back when you light them, would ya?';
UPDATE `npc_text` SET `text0_1` = '你见过天空亮得连沉眠者都在神殿里翻了个身吗？那是我干的。上周二。$B$B火箭、竞速舱、爆竹……这儿的每样东西都经过完整测试。至少测过一次。点的时候站远点，行吗？' WHERE `ID` = 9997224 AND `text0_1` = 'You ever seen the sky light up so bright the Sleeper rolled over in his temple? That was me. Last Tuesday.$B$BRockets, racing pods, firecrackers... everything here is fully tested. At least once. Stand back when you light them, would ya?';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997224 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997224, 'zhCN', '你见过天空亮得连沉眠者都在神殿里翻了个身吗？那是我干的。上周二。$B$B火箭、竞速舱、爆竹……这儿的每样东西都经过完整测试。至少测过一次。点的时候站远点，行吗？', '你见过天空亮得连沉眠者都在神殿里翻了个身吗？那是我干的。上周二。$B$B火箭、竞速舱、爆竹……这儿的每样东西都经过完整测试。至少测过一次。点的时候站远点，行吗？');

-- npc_text: 2 field(s) on key {'ID': '9997230'}
UPDATE `npc_text` SET `text0_0` = '准备好开始了就告诉我！' WHERE `ID` = 9997230 AND `text0_0` = 'Let me know when you\'re ready to start!';
UPDATE `npc_text` SET `text0_1` = '准备好开始了就告诉我！' WHERE `ID` = 9997230 AND `text0_1` = 'Let me know when you\'re ready to start!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997230 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`, `Text0_1`) VALUES (9997230, 'zhCN', '准备好开始了就告诉我！', '准备好开始了就告诉我！');

-- npc_text: 1 field(s) on key {'ID': '9997240'}
UPDATE `npc_text` SET `text0_0` = '欢迎来集市！需要什么？我给你指对方向！' WHERE `ID` = 9997240 AND `text0_0` = 'Welcome to the fair! You need something? I point you in right direction!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997240 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997240, 'zhCN', '欢迎来集市！需要什么？我给你指对方向！');

-- npc_text: 1 field(s) on key {'ID': '9997241'}
UPDATE `npc_text` SET `text0_0` = '想兑换你的阿扎尔集市门票？超简单！奖励管理员梅加随时为你服务。她在中央帐篷里。我在地图上标出来，免得你迷路！' WHERE `ID` = 9997241 AND `text0_0` = 'Want to redeem your Azzar Faire tickets? It\'s super easy! Mega, the rewards manager, is at your service. You can find her in the central tent. I\'ll mark it on the map so you won\'t get lost!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997241 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997241, 'zhCN', '想兑换你的阿扎尔集市门票？超简单！奖励管理员梅加随时为你服务。她在中央帐篷里。我在地图上标出来，免得你迷路！');

-- npc_text: 1 field(s) on key {'ID': '9997242'}
UPDATE `npc_text` SET `text0_0` = '这里没有旅店。中央帐篷的酒馆有吃有喝。在那儿绑定炉石，就当是家。我在地图上标出来！' WHERE `ID` = 9997242 AND `text0_0` = 'No inn here. Tavern got food and drink, central tent. Set hearthstone there, call it home. Marking map!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997242 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997242, 'zhCN', '这里没有旅店。中央帐篷的酒馆有吃有喝。在那儿绑定炉石，就当是家。我在地图上标出来！');

-- npc_text: 1 field(s) on key {'ID': '9997243'}
UPDATE `npc_text` SET `text0_0` = '抽奖台？在中央区域，酒馆后面。我在地图上标出来！' WHERE `ID` = 9997243 AND `text0_0` = 'Raffle stand? Central area, behind tavern. Marking map!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997243 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997243, 'zhCN', '抽奖台？在中央区域，酒馆后面。我在地图上标出来！');

-- npc_text: 1 field(s) on key {'ID': '9997244'}
UPDATE `npc_text` SET `text0_0` = '邮箱？酒馆旁一个，演艺人员大道入口一个。我标出主要那个！' WHERE `ID` = 9997244 AND `text0_0` = 'Mailboxes? One by tavern, one at Showmens’ Alley entrance. Marking main one!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997244 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997244, 'zhCN', '邮箱？酒馆旁一个，演艺人员大道入口一个。我标出主要那个！');

-- npc_text: 1 field(s) on key {'ID': '9997245'}
UPDATE `npc_text` SET `text0_0` = '海滩酒吧就在海滩上。最好的饮品！我在地图上标出来！' WHERE `ID` = 9997245 AND `text0_0` = 'Beach bar be in beach. Best drinks! Marking map!';
DELETE FROM `npc_text_locale` WHERE `ID` = 9997245 AND `locale` = 'zhCN';
INSERT INTO `npc_text_locale` (`ID`, `locale`, `Text0_0`) VALUES (9997245, 'zhCN', '海滩酒吧就在海滩上。最好的饮品！我在地图上标出来！');

-- page_text: 1 field(s) on key {'ID': '51126'}
UPDATE `page_text` SET `Text` = '时间磨损了这块石板，仿佛大自然本身也想忘掉它的恐怖。尽管风蚀严重，中央那个由巨魔召唤而来的高耸身影轮廓仍隐约可见。$b$b这里曾是一个献祭之地，而你突然意识到：集市现在就矗立在它正上方。甚至连那八根残破的石柱都刻在石板图案里。$b$b沿着边缘，巨魔们被描绘成正经历一场黑暗的蜕变。' WHERE `ID` = 51126 AND `Text` = 'Time has worn away the tablet, as if nature itself sought to forget its horrors. Despite the erosion, the faint outlines of a central, towering figure, summoned by the trolls, are still visible.$b$bThis was a sacrificial circle, and suddenly the realization hits you: the Faire now stands directly atop it. Even the eight ruined pillars are featured in the tablet\'s carvings.$b$bAlong the edges, the trolls are shown undergoing a dark metamorphosis.';
DELETE FROM `page_text_locale` WHERE `ID` = 51126 AND `locale` = 'zhCN';
INSERT INTO `page_text_locale` (`ID`, `locale`, `Text`) VALUES (51126, 'zhCN', '时间磨损了这块石板，仿佛大自然本身也想忘掉它的恐怖。尽管风蚀严重，中央那个由巨魔召唤而来的高耸身影轮廓仍隐约可见。$b$b这里曾是一个献祭之地，而你突然意识到：集市现在就矗立在它正上方。甚至连那八根残破的石柱都刻在石板图案里。$b$b沿着边缘，巨魔们被描绘成正经历一场黑暗的蜕变。');

-- page_text: 1 field(s) on key {'ID': '51127'}
UPDATE `page_text` SET `Text` = '<一堆覆满尘土和污垢的残骸，其中有陶瓷、石板和仪式器具。这座塔想必曾用于宗教目的，是凡间与神界沟通的所在。从建筑的损坏程度判断，它建成至今至少已有一万五千年。>' WHERE `ID` = 51127 AND `Text` = '<A pile of remains covered in dust and dirt. They contain ceramics, stone tablets, and ritual utensils. The Tower must have served a religious purpose as a point of communication between the earthly and the divine. Judging by the deterioration of the structure, at least fifteen thousand years must have passed since its construction.>';
DELETE FROM `page_text_locale` WHERE `ID` = 51127 AND `locale` = 'zhCN';
INSERT INTO `page_text_locale` (`ID`, `locale`, `Text`) VALUES (51127, 'zhCN', '<一堆覆满尘土和污垢的残骸，其中有陶瓷、石板和仪式器具。这座塔想必曾用于宗教目的，是凡间与神界沟通的所在。从建筑的损坏程度判断，它建成至今至少已有一万五千年。>');

-- page_text: 1 field(s) on key {'ID': '60000'}
UPDATE `page_text` SET `Text` = '一座古老维库大教堂的遗迹，为纪念泰坦而建。$b$b巨魔的愚蠢虽然释放了恐怖，却点燃了奥丁麾下最明亮天使的升华，也启发了维库传统中最恢弘的歌谣。即便是海拉那生于嫉妒、深扎森林的魔法，也无法盖过这座残破大教堂的辉煌。' WHERE `ID` = 60000 AND `Text` = 'Remains of an ancient Vrykul cathedral, built in honor of the Titans.$b$bThe folly of the trolls, despite the terror it unleashed, ignited the ascent of the brightest angel in Odyn\'s service and inspired the most epic song in Vrykul tradition. Even the magic of Helya, born of envy and rooted deep in the forest, could not eclipse the splendor of the ruined cathedral.';
DELETE FROM `page_text_locale` WHERE `ID` = 60000 AND `locale` = 'zhCN';
INSERT INTO `page_text_locale` (`ID`, `locale`, `Text`) VALUES (60000, 'zhCN', '一座古老维库大教堂的遗迹，为纪念泰坦而建。$b$b巨魔的愚蠢虽然释放了恐怖，却点燃了奥丁麾下最明亮天使的升华，也启发了维库传统中最恢弘的歌谣。即便是海拉那生于嫉妒、深扎森林的魔法，也无法盖过这座残破大教堂的辉煌。');

-- points_of_interest: 1 field(s) on key {'ID': '9997210'}
UPDATE `points_of_interest` SET `Name` = '梅加的奖励台' WHERE `ID` = 9997210 AND `Name` = 'Mega\'s Reward Stand';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997210 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997210, 'zhCN', '梅加的奖励台');

-- points_of_interest: 1 field(s) on key {'ID': '9997211'}
UPDATE `points_of_interest` SET `Name` = '阿扎尔集市酒馆' WHERE `ID` = 9997211 AND `Name` = 'Azzar Faire Tavern';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997211 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997211, 'zhCN', '阿扎尔集市酒馆');

-- points_of_interest: 1 field(s) on key {'ID': '9997212'}
UPDATE `points_of_interest` SET `Name` = '抽奖台' WHERE `ID` = 9997212 AND `Name` = 'The Raffle Stand';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997212 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997212, 'zhCN', '抽奖台');

-- points_of_interest: 1 field(s) on key {'ID': '9997213'}
UPDATE `points_of_interest` SET `Name` = '邮箱' WHERE `ID` = 9997213 AND `Name` = 'Mailbox';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997213 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997213, 'zhCN', '邮箱');

-- points_of_interest: 1 field(s) on key {'ID': '9997216'}
UPDATE `points_of_interest` SET `Name` = '海滩酒吧' WHERE `ID` = 9997216 AND `Name` = 'Beach Bar';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997216 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997216, 'zhCN', '海滩酒吧');

-- points_of_interest: 1 field(s) on key {'ID': '9997240'}
UPDATE `points_of_interest` SET `Name` = '梅加的奖励台' WHERE `ID` = 9997240 AND `Name` = 'Mega\'s Reward Stand';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997240 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997240, 'zhCN', '梅加的奖励台');

-- points_of_interest: 1 field(s) on key {'ID': '9997241'}
UPDATE `points_of_interest` SET `Name` = '阿扎尔集市酒馆' WHERE `ID` = 9997241 AND `Name` = 'Azzar Faire Tavern';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997241 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997241, 'zhCN', '阿扎尔集市酒馆');

-- points_of_interest: 1 field(s) on key {'ID': '9997242'}
UPDATE `points_of_interest` SET `Name` = '抽奖台' WHERE `ID` = 9997242 AND `Name` = 'The Raffle Stand';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997242 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997242, 'zhCN', '抽奖台');

-- points_of_interest: 1 field(s) on key {'ID': '9997243'}
UPDATE `points_of_interest` SET `Name` = '邮箱' WHERE `ID` = 9997243 AND `Name` = 'Mailbox';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997243 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997243, 'zhCN', '邮箱');

-- points_of_interest: 1 field(s) on key {'ID': '9997244'}
UPDATE `points_of_interest` SET `Name` = '海滩酒吧' WHERE `ID` = 9997244 AND `Name` = 'Beach Bar';
DELETE FROM `points_of_interest_locale` WHERE `ID` = 9997244 AND `locale` = 'zhCN';
INSERT INTO `points_of_interest_locale` (`ID`, `locale`, `Name`) VALUES (9997244, 'zhCN', '海滩酒吧');

-- quest_template: 3 field(s) on key {'ID': '1650201'}
UPDATE `quest_template` SET `LogTitle` = '阿扎尔集市' WHERE `ID` = 1650201 AND `LogTitle` = 'Azzar Faire';
UPDATE `quest_template` SET `ObjectiveText1` = '已使用阿扎尔集市传送门' WHERE `ID` = 1650201 AND `ObjectiveText1` = 'Azzar Faire Portal Used';
UPDATE `quest_template` SET `QuestDescription` = '壮观而轰动的阿扎尔集市现已向所有人开放！$B$B<宣传员向你走来。>$B$B准备好迎接一场欢乐的爆发吧——刺激的游戏、惊人的奖品，还有热带天堂岛的迷人魅力！$B$B如果你敢加入这场派对，就把这张优惠券交给阿扎尔集市正门的赛尼克斯。别再犹豫了！$B$B拿好你的票，来阿扎尔集市吧！' WHERE `ID` = 1650201 AND `QuestDescription` = 'The spectacular and sensational Azzar Faire is now open to all of you!$B$B<The promoter approaches you.>$B$BGet ready for an explosion of fun with thrilling games, amazing prizes, and the tropical charm of a paradise island!$B$BIf you dare to join the party, hand this coupon to Synix at the main entrance of the Azzar Faire. Don\'t think twice!$B$BGrab your ticket and visit the Azzar Faire!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650201 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650201, 'zhCN', '阿扎尔集市', '已使用阿扎尔集市传送门', '壮观而轰动的阿扎尔集市现已向所有人开放！$B$B<宣传员向你走来。>$B$B准备好迎接一场欢乐的爆发吧——刺激的游戏、惊人的奖品，还有热带天堂岛的迷人魅力！$B$B如果你敢加入这场派对，就把这张优惠券交给阿扎尔集市正门的赛尼克斯。别再犹豫了！$B$B拿好你的票，来阿扎尔集市吧！');

-- quest_template: 3 field(s) on key {'ID': '1650202'}
UPDATE `quest_template` SET `LogTitle` = '地精安全检查' WHERE `ID` = 1650202 AND `LogTitle` = 'Goblin Security Screening';
UPDATE `quest_template` SET `ObjectiveText1` = '已扫描' WHERE `ID` = 1650202 AND `ObjectiveText1` = 'Scanned';
UPDATE `quest_template` SET `QuestDescription` = '在放你进去之前，我得给你做一次标准的地精安全检查。纯属例行公事，你懂的；这是集市的规定。$B$B<赛尼克斯从集市地图后面走出来，拿着一个嗡嗡作响的扫描器在你身上挥过。>$B$B<扫描器一边发出滴滴声、一边从上到下扫过你。你注意到一群好奇的地精围了过来，盯着读数看。>$B$B放轻松，这技术绝对安全。基本吧。只要几秒钟，然后你就能自由自在地玩了！' WHERE `ID` = 1650202 AND `QuestDescription` = 'Before I let you loose in there, I need to give you the standard Goblin Security Screening. Nothing personal, you understand; it\'s Faire policy.$B$B<Synix steps out from behind the Faire map and waves a humming scanner over you.>$B$B<The scanner chirps and whirs as it scans you from head to toe. You notice a growing crowd of curious goblins watching the reading.>$B$BRelax, the technology is perfectly safe. Mostly. It only takes a few seconds and then you\'re free to have fun!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650202 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650202, 'zhCN', '地精安全检查', '已扫描', '在放你进去之前，我得给你做一次标准的地精安全检查。纯属例行公事，你懂的；这是集市的规定。$B$B<赛尼克斯从集市地图后面走出来，拿着一个嗡嗡作响的扫描器在你身上挥过。>$B$B<扫描器一边发出滴滴声、一边从上到下扫过你。你注意到一群好奇的地精围了过来，盯着读数看。>$B$B放轻松，这技术绝对安全。基本吧。只要几秒钟，然后你就能自由自在地玩了！');

-- quest_template: 6 field(s) on key {'ID': '1650203'}
UPDATE `quest_template` SET `LogTitle` = '集市景点' WHERE `ID` = 1650203 AND `LogTitle` = 'Faire Points of Interest';
UPDATE `quest_template` SET `ObjectiveText1` = '中央大帐篷的梅加' WHERE `ID` = 1650203 AND `ObjectiveText1` = 'Mega, at the Big Central Tent';
UPDATE `quest_template` SET `ObjectiveText2` = '过山车建造师' WHERE `ID` = 1650203 AND `ObjectiveText2` = 'Roller coaster builder';
UPDATE `quest_template` SET `ObjectiveText3` = '阿扎尔集市助手，演艺人员大道旁' WHERE `ID` = 1650203 AND `ObjectiveText3` = 'Azzar Faire Assistant, next to Showmen\'s Alley';
UPDATE `quest_template` SET `ObjectiveText4` = '海滩酒吧的经理' WHERE `ID` = 1650203 AND `ObjectiveText4` = 'Manager of the beach bar';
UPDATE `quest_template` SET `QuestDescription` = '那几乎压抑不住的兴奋、刺眼的灯光，还有其他游客纯粹欢乐的呼喊，确实会让人迷失方向，我明白。所以，在投入欢乐之前，你最好先找到几个主要景点。$B$B我们强烈推荐你去看看中央大帐篷、游乐场、海滩酒吧，当然还有过山车。$B$B等你把这些热门地点都逛遍了，再回来找我！' WHERE `ID` = 1650203 AND `QuestDescription` = 'The barely contained excitement, the blinding lights, and the shouts of pure joy from other visitors can be quite disorienting, I know. Thus, before diving into the fun, you would do well to locate the main points of interest.$B$BWe highly recommend checking out the big central tent, the fairgrounds, the beach bar, and of course, the roller coaster.$B$BOnce you\'ve hit all the hot spots, swing back here!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650203 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `Details`) VALUES (1650203, 'zhCN', '集市景点', '中央大帐篷的梅加', '过山车建造师', '阿扎尔集市助手，演艺人员大道旁', '海滩酒吧的经理', '那几乎压抑不住的兴奋、刺眼的灯光，还有其他游客纯粹欢乐的呼喊，确实会让人迷失方向，我明白。所以，在投入欢乐之前，你最好先找到几个主要景点。$B$B我们强烈推荐你去看看中央大帐篷、游乐场、海滩酒吧，当然还有过山车。$B$B等你把这些热门地点都逛遍了，再回来找我！');

-- quest_template: 2 field(s) on key {'ID': '1650204'}
UPDATE `quest_template` SET `LogTitle` = '集市之面' WHERE `ID` = 1650204 AND `LogTitle` = 'The Face of the Faire';
UPDATE `quest_template` SET `QuestDescription` = '我得说你运气真好！今天有位非常特别的人来访！$B$B吉兹莫，我们这座美妙集市的创办者与缔造者，就在园区里，他决定与所有热爱休闲、文化与欢乐的人分享一份美味点心。如果你也像他一样对集市充满热情，就别犹豫，快去见他。你会在中央大帐篷找到他。换作我，绝不会错过这个见到这一切魔法背后的天才的机会！' WHERE `ID` = 1650204 AND `QuestDescription` = 'I\'d say you\'re in luck! Today a very special person is visiting us!$B$BGizmo, the creator and founder of our wonderful faire, is here in the park and has decided to share a delightful snack with all the leisure, culture, and fun enthusiasts. If you also live the faire with the same passion as he does, don\'t think twice and go meet him. You\'ll find him in the big central tent. I wouldn\'t miss this unique opportunity to meet the genius behind all this magic if I were you!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650204 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650204, 'zhCN', '集市之面', '我得说你运气真好！今天有位非常特别的人来访！$B$B吉兹莫，我们这座美妙集市的创办者与缔造者，就在园区里，他决定与所有热爱休闲、文化与欢乐的人分享一份美味点心。如果你也像他一样对集市充满热情，就别犹豫，快去见他。你会在中央大帐篷找到他。换作我，绝不会错过这个见到这一切魔法背后的天才的机会！');

-- quest_template: 6 field(s) on key {'ID': '1650205'}
UPDATE `quest_template` SET `LogTitle` = '出钱的人' WHERE `ID` = 1650205 AND `LogTitle` = 'Those Who Bring the Dough';
UPDATE `quest_template` SET `ObjectiveText1` = '格里利·诺格弗格徽章' WHERE `ID` = 1650205 AND `ObjectiveText1` = 'Greely Noggenfogger pin';
UPDATE `quest_template` SET `ObjectiveText2` = '阿尔达拉·凋零之歌徽章' WHERE `ID` = 1650205 AND `ObjectiveText2` = 'Aldara Wiltedsong pin';
UPDATE `quest_template` SET `ObjectiveText3` = '皮帕（方块女王）徽章' WHERE `ID` = 1650205 AND `ObjectiveText3` = 'Pipa, queen of diamonds pin';
UPDATE `quest_template` SET `ObjectiveText4` = '霍巴特徽章' WHERE `ID` = 1650205 AND `ObjectiveText4` = 'Hobart pin';
UPDATE `quest_template` SET `QuestDescription` = '朋友！来，拿一枚徽章！这是阿扎尔集市最新的纪念品，免费送你。自豪地戴上它，作为这座了不起的集市的象征。$B$B<吉兹莫把纪念品别在你身上。>$B$B说实话，你不觉得这屋子少了点颜色吗？投资人那些拉长的脸……根本体现不出集市的真正精神。我明白他们只关心生意赚了多少钱，可凭我们现在取得的全球成功，他们完全能多笑一笑！$B$B让我们点亮气氛吧！帮我分发这些彩色徽章，并感谢他们把钱投在了这么好的地方。这是个破冰、顺便拓展人脉的好办法。你永远不知道将来什么时候会需要手握资源的人，对吧？' WHERE `ID` = 1650205 AND `QuestDescription` = 'Friend! Here, take a pin! It\'s the latest souvenir from the Azzar Faire, and it\'s completely free for you. Wear it proudly as a symbol of this incredible faire.$B$B<Gizmo pins the souvenir on you.>$B$BBe honest, don\'t you feel that this room lacks a bit of color? The long faces of the investors... they don\'t reflect the true spirit of the faire. I understand their focus is solely on the money the business generates, but with the global success we are experiencing, they could afford to smile a bit more!$B$BLet\'s brighten up the atmosphere! Help me distribute these colorful pins and thank them for how well-invested their money is in this faire. It will be a good way to break the ice and do some networking. You never know when you might need someone with resources in the future, right?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650205 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `ObjectiveText4`, `Details`) VALUES (1650205, 'zhCN', '出钱的人', '格里利·诺格弗格徽章', '阿尔达拉·凋零之歌徽章', '皮帕（方块女王）徽章', '霍巴特徽章', '朋友！来，拿一枚徽章！这是阿扎尔集市最新的纪念品，免费送你。自豪地戴上它，作为这座了不起的集市的象征。$B$B<吉兹莫把纪念品别在你身上。>$B$B说实话，你不觉得这屋子少了点颜色吗？投资人那些拉长的脸……根本体现不出集市的真正精神。我明白他们只关心生意赚了多少钱，可凭我们现在取得的全球成功，他们完全能多笑一笑！$B$B让我们点亮气氛吧！帮我分发这些彩色徽章，并感谢他们把钱投在了这么好的地方。这是个破冰、顺便拓展人脉的好办法。你永远不知道将来什么时候会需要手握资源的人，对吧？');

-- quest_template: 2 field(s) on key {'ID': '1650206'}
UPDATE `quest_template` SET `LogTitle` = '巨魔蘑菇' WHERE `ID` = 1650206 AND `LogTitle` = 'The Troll Mushrooms';
UPDATE `quest_template` SET `QuestDescription` = '$R！听我说一会儿，好吗？$b$b你看，我有点神志不清。那座巨魔神殿里的蘑菇能把你送上轨道。问题是，我的存货没了，需要你帮我弄点更多。麻烦的是，诺格弗格的毒理学家们控制了神殿和那里的蘑菇，根本弄不到。尤其在这种状态下。$b$b能帮我个忙吗？进神殿去拿一打蘑菇。不会太麻烦；最多几分钟就能搞定。成交？' WHERE `ID` = 1650206 AND `QuestDescription` = '$R! Listen to me for a moment, okay?$b$bLook, I be a bit outta it. Da mushrooms from da troll temple put ya in orbit. Da ting is, my stash be out and I be needin\' your help to get more. Da problem is, da Noggenfogger toxicologists be takin\' control of da temple and its mushrooms, makin\' it impossible to get any. Especially in dis state.$b$bWould ya do me da favor? Go into da temple and get a dozen mushrooms. It won\'t be too complicated; it\'ll take ya just a few minutes at most. Deal?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650206 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650206, 'zhCN', '巨魔蘑菇', '$R！听我说一会儿，好吗？$b$b你看，我有点神志不清。那座巨魔神殿里的蘑菇能把你送上轨道。问题是，我的存货没了，需要你帮我弄点更多。麻烦的是，诺格弗格的毒理学家们控制了神殿和那里的蘑菇，根本弄不到。尤其在这种状态下。$b$b能帮我个忙吗？进神殿去拿一打蘑菇。不会太麻烦；最多几分钟就能搞定。成交？');

-- quest_template: 2 field(s) on key {'ID': '1650207'}
UPDATE `quest_template` SET `LogTitle` = '猎捕旺卡' WHERE `ID` = 1650207 AND `LogTitle` = 'Hunting Wonkas';
UPDATE `quest_template` SET `QuestDescription` = '芬纳·旺卡那些该死的陆行鸟崽快把我逼疯了。它们那鼓鼓的、吱吱叫的、水煮蛋一样的眼睛，代表了我厌恶的一切。这不只是我的个人看法；那些鸟真是这座岛上的一场瘟疫。帮个忙，拿把大锤把它们的蛋壳像砸坚果一样敲开。我的步枪也能干这活。$b$b<诺哈娜脸上浮现出恶毒的笑意。>$b$b完事之后，把它们的尸体展示给芬纳·旺卡看。$b$b这座岛需要控制，而我们会用枪口来确保这一点。' WHERE `ID` = 1650207 AND `QuestDescription` = 'Those damn Finner Wonka\'s hawkstrider chicks drive me crazy. Their bulging, squeaky, boiled egg eyes represent everything I hate. It\'s not just a personal opinion; those birds are truly a plague on this island. Do me a favor and grab a sledgehammer to crack their eggshells like nuts. My rifle will also do it.$b$b<A malicious smile spreads across Nohana\'s face.>$b$bOnce you are done, display their corpses to Finner Wonka.$b$bThe island needs control, and we will ensure it at gunpoint.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650207 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650207, 'zhCN', '猎捕旺卡', '芬纳·旺卡那些该死的陆行鸟崽快把我逼疯了。它们那鼓鼓的、吱吱叫的、水煮蛋一样的眼睛，代表了我厌恶的一切。这不只是我的个人看法；那些鸟真是这座岛上的一场瘟疫。帮个忙，拿把大锤把它们的蛋壳像砸坚果一样敲开。我的步枪也能干这活。$b$b<诺哈娜脸上浮现出恶毒的笑意。>$b$b完事之后，把它们的尸体展示给芬纳·旺卡看。$b$b这座岛需要控制，而我们会用枪口来确保这一点。');

-- quest_template: 3 field(s) on key {'ID': '1650208'}
UPDATE `quest_template` SET `LogTitle` = '拯救旺卡' WHERE `ID` = 1650208 AND `LogTitle` = 'Saving Wonkas';
UPDATE `quest_template` SET `ObjectiveText1` = '已喂食旺卡' WHERE `ID` = 1650208 AND `ObjectiveText1` = 'Wonkas fed';
UPDATE `quest_template` SET `QuestDescription` = '我的陆行鸟宝宝不会伤害岛上的动物；事实上，我觉得它们给这里添了一抹色彩和魅力，正好配得上这座集市！$b$b可那位猎人——诺哈娜·埃罗尔——的存在威胁着我的小家伙们。我照看的旺卡当然是安全的，但那些离巢的……我为它们担心。$b$b趁还来得及，帮帮我。去找那些野生的旺卡，给它们喂又软又甜的香蕉，但只能用从树上掉下来的那些。$b$b然后，别错过机会，也给诺哈娜送些香蕉去，好让她知道旺卡有了新的盟友……而她在岛上也有了新的敌人。' WHERE `ID` = 1650208 AND `QuestDescription` = 'My hawkstrider babies don\'t harm the island\'s fauna; in fact, they add a touch of color and charm, perfectly fitting with the faire, I\'d say!$b$bThe presence of that hunter, however, of Nohana Erol, endangers my little ones. Take for granted that the wonkas under my care will be safe, but those who have left the nest... I fear for them.$b$bHelp me before it\'s too late. Seek out the wild wonkas and offer them tender and sweet bananas, but only those that have fallen from the tree.$b$bThen, don’t miss the opportunity and bring Nohana some bananas, so she’ll know that the wonkas have a new ally... and that she has a new enemy on this island.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650208 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650208, 'zhCN', '拯救旺卡', '已喂食旺卡', '我的陆行鸟宝宝不会伤害岛上的动物；事实上，我觉得它们给这里添了一抹色彩和魅力，正好配得上这座集市！$b$b可那位猎人——诺哈娜·埃罗尔——的存在威胁着我的小家伙们。我照看的旺卡当然是安全的，但那些离巢的……我为它们担心。$b$b趁还来得及，帮帮我。去找那些野生的旺卡，给它们喂又软又甜的香蕉，但只能用从树上掉下来的那些。$b$b然后，别错过机会，也给诺哈娜送些香蕉去，好让她知道旺卡有了新的盟友……而她在岛上也有了新的敌人。');

-- quest_template: 2 field(s) on key {'ID': '1650209'}
UPDATE `quest_template` SET `LogTitle` = '在集市回收' WHERE `ID` = 1650209 AND `LogTitle` = 'Recyclin\' at da Fair';
UPDATE `quest_template` SET `QuestDescription` = '本想找份卑微的活儿谋生，最后却拿集市门票当工资。你能信吗？$b$b你看，帮我个忙怎么样？我是集市的首席环境可持续官，说白了就是捡垃圾的。如果你帮我收集点垃圾，我保证给你奖励。就当这不仅是帮我，也算是在拯救世界之类的。$b$b如果你收集到 12 块可回收废料，我会非常高兴。' WHERE `ID` = 1650209 AND `QuestDescription` = 'One looks for a humble job to earn a livin\' and ends up bein\' paid in faire tickets. Can ya believe it?$b$bLook, how \'bout helpin\' me out? Im da chief environmental sustainability officer of da faire, which is just another way of sayin\' I pick up da trash. If ya help me a little wit\' dis by collectin\' garbage, I promise I\'ll reward ya. Think of it as not only helpin\' me but also somehow savin\' da world an\' all dat stuff.$b$bIf ya collect 12 recyclable scraps, I\'ll be more than happy.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650209 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650209, 'zhCN', '在集市回收', '本想找份卑微的活儿谋生，最后却拿集市门票当工资。你能信吗？$b$b你看，帮我个忙怎么样？我是集市的首席环境可持续官，说白了就是捡垃圾的。如果你帮我收集点垃圾，我保证给你奖励。就当这不仅是帮我，也算是在拯救世界之类的。$b$b如果你收集到 12 块可回收废料，我会非常高兴。');

-- quest_template: 4 field(s) on key {'ID': '1650210'}
UPDATE `quest_template` SET `LogTitle` = '控制虫害' WHERE `ID` = 1650210 AND `LogTitle` = 'Containin\' da Pests';
UPDATE `quest_template` SET `ObjectiveText1` = '已踩死蟑螂' WHERE `ID` = 1650210 AND `ObjectiveText1` = 'Cockroaches crushed';
UPDATE `quest_template` SET `ObjectiveText3` = '已熏杀虫蝇' WHERE `ID` = 1650210 AND `ObjectiveText3` = 'Dung flies fumigated';
UPDATE `quest_template` SET `QuestDescription` = '地精们总吹嘘自己多有效率，但我觉得把集市所有垃圾都从悬崖上扔下去算不上他们最聪明的点子。几周下来，他们堆出了一整座垃圾山。而且还在长，伙计。$b$b问题已经不只是臭味了；还有那些把垃圾场当新家的蟑螂和其他生物。所以这样吧：你帮我拍死些虫子，我就分你几枚代币？替我踩死些蟑螂，顺便用毒桶把围着垃圾嗡嗡转的顽固苍蝇也熏一熏。$b$b去垃圾场的路上你会看到几个毒药桶。' WHERE `ID` = 1650210 AND `QuestDescription` = 'Da goblins always boast \'bout dey efficiency, but I ain\'t so sure chuckin\' all da faire\'s trash off da cliff was dey brightest idea. Over da weeks, dey\'ve created a whole mountain o\' filth. And it\'s still growin\', mon.$b$bDa problem ain\'t just da smell no more; it\'s all da roaches and othah crittahs dat\'ve made dat dump deir new home. So, how \'bout dis: you give me a hand squashin\' some bugs, and I\'ll toss ya a few tokens? Stomp on a few roaches for me, and while ya at it, fumigate da stubborn flies buzzin\' \'round da garbage.$b$bYou\'ll find da barrels o\' poison on da way to da dump.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650210 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText3`, `Details`) VALUES (1650210, 'zhCN', '控制虫害', '已踩死蟑螂', '已熏杀虫蝇', '地精们总吹嘘自己多有效率，但我觉得把集市所有垃圾都从悬崖上扔下去算不上他们最聪明的点子。几周下来，他们堆出了一整座垃圾山。而且还在长，伙计。$b$b问题已经不只是臭味了；还有那些把垃圾场当新家的蟑螂和其他生物。所以这样吧：你帮我拍死些虫子，我就分你几枚代币？替我踩死些蟑螂，顺便用毒桶把围着垃圾嗡嗡转的顽固苍蝇也熏一熏。$b$b去垃圾场的路上你会看到几个毒药桶。');

-- quest_template: 2 field(s) on key {'ID': '1650211'}
UPDATE `quest_template` SET `LogTitle` = '玻璃的好用途' WHERE `ID` = 1650211 AND `LogTitle` = 'Good Use for Glass';
UPDATE `quest_template` SET `QuestDescription` = '嘘，朋友。听着，但别显得太感兴趣。想不想做件又快又轻松的小活？我有个提议给你。$b$b凋零之歌的酒瓶用的是极好的玻璃，几乎跟里面装的酒一样好。所以他们才总是看得很紧。不过算我们走运，那些喝醉的狂欢者总爱偷偷带走一两瓶，还没人知道。$b$b这就轮到你了。找到那些醉鬼，拿走他们的瓶子，然后砸得粉碎。给我……就算 12 块玻璃碎片吧，这买卖就成了。作为回报，我会重重谢你。听着不错吧？' WHERE `ID` = 1650211 AND `QuestDescription` = 'Psst, friend. Listen up, but don\'t look too interested. Would you like to do a quick and easy little job? I\'ve got a proposition for you.$b$bWiltedsong bottles are made of some seriously high-quality glass, almost as good as the booze they hold. That\'s why they\'re always under tight watch. Lucky for us, though, those drunk revelers tend to sneak off with a bottle or two, and no one\'s the wiser.$b$bThat\'s where you come in. Find those drunken fools, take their bottles, and then smash them to bits. Bring me… let\'s say, 12 glass shards, and we\'ve got ourselves a deal. In return, I\'ll reward you handsomely. Sounds good?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650211 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650211, 'zhCN', '玻璃的好用途', '嘘，朋友。听着，但别显得太感兴趣。想不想做件又快又轻松的小活？我有个提议给你。$b$b凋零之歌的酒瓶用的是极好的玻璃，几乎跟里面装的酒一样好。所以他们才总是看得很紧。不过算我们走运，那些喝醉的狂欢者总爱偷偷带走一两瓶，还没人知道。$b$b这就轮到你了。找到那些醉鬼，拿走他们的瓶子，然后砸得粉碎。给我……就算 12 块玻璃碎片吧，这买卖就成了。作为回报，我会重重谢你。听着不错吧？');

-- quest_template: 4 field(s) on key {'ID': '1650212'}
UPDATE `quest_template` SET `LogTitle` = '岛上的平衡' WHERE `ID` = 1650212 AND `LogTitle` = 'Balance on the Island';
UPDATE `quest_template` SET `ObjectiveText1` = '已消灭被腐化的动物' WHERE `ID` = 1650212 AND `ObjectiveText1` = 'Corrupted animals eliminated';
UPDATE `quest_template` SET `ObjectiveText2` = '已种下种子' WHERE `ID` = 1650212 AND `ObjectiveText2` = 'Seeds planted';
UPDATE `quest_template` SET `QuestDescription` = '我的导师薇克西，在阿扎尔的地精开始建造集市时，为保护这座岛的自然之美付出了一切。他们无情地骚扰她，最终耗尽了她继续抗争的力气。不过，她的勇气与决心让我深深敬佩。我不能让她做出的牺牲白费。$b$b岛屿东侧正在死去。植物枯萎，动物被从地下渗出的腐化逼得发疯。治愈这片受伤的土地，是我们的责任。$b$b如果你愿意帮忙，去告诉薇克西，她的战斗仍在继续。谁知道呢，也许她会用那些被游客带进森林的集市代币来奖励你。' WHERE `ID` = 1650212 AND `QuestDescription` = 'Wixie, my mentor, gave everything to protect the natural beauty of this island when the goblins of Azzar started building the faire. They harassed her relentlessly, and in the end, drained her strength to keep fighting. Still, her courage and determination are something I deeply admire. I can\'t let the sacrifices she\'s made be in vain.$b$bThe east side of the island is dying. The plants are withering, and the animals have gone mad from the corruption that seeps from within. It\'s up to us to heal this wounded land.$b$bIf you choose to help, let Wixie know that her fight goes on. And who knows, maybe she\'ll reward you with some of those faire tokens that have found their way into the forest, thanks to the tourists.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650212 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText2`, `Details`) VALUES (1650212, 'zhCN', '岛上的平衡', '已消灭被腐化的动物', '已种下种子', '我的导师薇克西，在阿扎尔的地精开始建造集市时，为保护这座岛的自然之美付出了一切。他们无情地骚扰她，最终耗尽了她继续抗争的力气。不过，她的勇气与决心让我深深敬佩。我不能让她做出的牺牲白费。$b$b岛屿东侧正在死去。植物枯萎，动物被从地下渗出的腐化逼得发疯。治愈这片受伤的土地，是我们的责任。$b$b如果你愿意帮忙，去告诉薇克西，她的战斗仍在继续。谁知道呢，也许她会用那些被游客带进森林的集市代币来奖励你。');

-- quest_template: 3 field(s) on key {'ID': '1650213'}
UPDATE `quest_template` SET `LogTitle` = '补充酒水' WHERE `ID` = 1650213 AND `LogTitle` = 'Restocking the Alcohol';
UPDATE `quest_template` SET `ObjectiveText1` = '送达酒桶' WHERE `ID` = 1650213 AND `ObjectiveText1` = 'Deliver the barrel';
UPDATE `quest_template` SET `QuestDescription` = '嘿，亲爱的！天堂里玩得开心吗？这太阳真是妙极了，不是吗？$b$b<佐克西斯冲你眨了眨眼，她那富有感染力的笑容照亮了整张脸。>$b$b听着，我有个小麻烦……他们送来一桶酒，本该送到阿扎尔集市酒馆，结果却到了我这海滩酒吧。而且，我手下的工人一个都走不开，那桶酒又差不多跟我们的烧烤师傅一样重……能麻烦你把这桶酒送到酒馆的赞克特那儿去吗？$b$b我相信他会给你应得的报酬，就算不给……我也会亲自跟他好好谈谈！' WHERE `ID` = 1650213 AND `QuestDescription` = 'Hey there, darling! Enjoying paradise? This sun works wonders, doesn\'t it?$b$b<Xoxis gives you a wink, her ever-contagious smile lighting up her face.>$b$bListen, I\'ve got a little problem... They delivered a barrel of alcohol that\'s supposed to be at the Azzar Faire tavern, but it ended up here at my beach bar instead. And, well, none of my workers can leave this place unattended, and the barrel weighs about as much as our grill master... Would you be a sweetheart and take the barrel over to Zanket at the tavern?$b$bI\'m sure he\'ll make it worth your while, and if not... well, I\'ll have a little chat with him myself!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650213 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650213, 'zhCN', '补充酒水', '送达酒桶', '嘿，亲爱的！天堂里玩得开心吗？这太阳真是妙极了，不是吗？$b$b<佐克西斯冲你眨了眨眼，她那富有感染力的笑容照亮了整张脸。>$b$b听着，我有个小麻烦……他们送来一桶酒，本该送到阿扎尔集市酒馆，结果却到了我这海滩酒吧。而且，我手下的工人一个都走不开，那桶酒又差不多跟我们的烧烤师傅一样重……能麻烦你把这桶酒送到酒馆的赞克特那儿去吗？$b$b我相信他会给你应得的报酬，就算不给……我也会亲自跟他好好谈谈！');

-- quest_template: 2 field(s) on key {'ID': '1650214'}
UPDATE `quest_template` SET `LogTitle` = '消灭卡尼瓦鲁兹' WHERE `ID` = 1650214 AND `LogTitle` = 'Eliminate Carnivaruz';
UPDATE `quest_template` SET `QuestDescription` = '我们岛上有安全问题，让游客不高兴。你知道食肉植物吗？集市东出口有很多。大多很小，像小虫子一样，不怎么危险。但有一株很大，像大地精那么大。大威胁。$b$b集市的安保队杀不了它。你能。$b$b我，安保总管，请你杀掉卡尼瓦鲁兹并把它的头带给我。你会得到好报酬。' WHERE `ID` = 1650214 AND `QuestDescription` = 'We got security problem on island, make visitors unhappy. You know carnivorous plants? There\'s lots of them at east exit of fair. Most are small, like little bugs, not very dangerous. But one is big, big like hobgoblin. Big threat.$b$bFair\'s security team can\'t kill it. You can.$b$bMe, security chief, ask you to kill Carnivaruz and bring me its head. You get good reward for that.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650214 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650214, 'zhCN', '消灭卡尼瓦鲁兹', '我们岛上有安全问题，让游客不高兴。你知道食肉植物吗？集市东出口有很多。大多很小，像小虫子一样，不怎么危险。但有一株很大，像大地精那么大。大威胁。$b$b集市的安保队杀不了它。你能。$b$b我，安保总管，请你杀掉卡尼瓦鲁兹并把它的头带给我。你会得到好报酬。');

-- quest_template: 3 field(s) on key {'ID': '1650215'}
UPDATE `quest_template` SET `LogTitle` = '清理苔藓' WHERE `ID` = 1650215 AND `LogTitle` = 'Clean Up the Moss';
UPDATE `quest_template` SET `ObjectiveText1` = '已击败苔藓元素' WHERE `ID` = 1650215 AND `ObjectiveText1` = 'Moss elemental defeated';
UPDATE `quest_template` SET `QuestDescription` = '集市的安保队总在忙，虽然很有用。你能帮我们吗？$b$b苔藓怪威胁着废墟塔附近沼泽区的客人。而且越来越多。我们得现在就消灭它们！$b$b纳斯特很强，但得留在集市处理麻烦。你能去把苔藓怪清掉吗？你会得到好报酬！' WHERE `ID` = 1650215 AND `QuestDescription` = 'Fair\'s security team always useful but very busy. Can you help us?$b$bMosslings are threat to customers in swampy area near ruined tower. More and more are appearing. We need to kill them now!$b$bNast is strong but needs to stay at fair to deal with trouble. Can you go and finish off mosslings? You get good reward for that!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650215 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650215, 'zhCN', '清理苔藓', '已击败苔藓元素', '集市的安保队总在忙，虽然很有用。你能帮我们吗？$b$b苔藓怪威胁着废墟塔附近沼泽区的客人。而且越来越多。我们得现在就消灭它们！$b$b纳斯特很强，但得留在集市处理麻烦。你能去把苔藓怪清掉吗？你会得到好报酬！');

-- quest_template: 3 field(s) on key {'ID': '1650216'}
UPDATE `quest_template` SET `LogTitle` = '无成人看管' WHERE `ID` = 1650216 AND `LogTitle` = 'Without Adult Supervision';
UPDATE `quest_template` SET `ObjectiveText1` = '已找到厄基' WHERE `ID` = 1650216 AND `ObjectiveText1` = 'Erky found';
UPDATE `quest_template` SET `QuestDescription` = '<孩子伸着舌头喘气，又累又绝望。>$b$b我需要帮忙！别告诉我爸爸，但我和我朋友厄基搞砸了……$b$b我知道我们不该那样，但……我和我朋友厄基偷偷溜出集市去周围探险。我们真的很小心……可厄基被蜘蛛网困住了。他越想挣脱，就缠得越紧。我只好把他留在被感染的废墟，跑回集市求助。$b$b求你去找到厄基，救救他！' WHERE `ID` = 1650216 AND `QuestDescription` = '<The child pants with his tongue out, exhausted and desperate.>$b$bI need help! Please don\'t tell my dad, but my friend Erky and I messed up…$b$bI know we weren\'t supposed to, but… My friend Erky and I snuck out of the faire to explore the surroundings. We were being careful, really… but Erky got stuck in a spider web. The more he tried to escape, the more stuck he got. I had to leave him there, at the Infested Ruins, and run back to the faire to get help.$b$bPlease go and find Erky and save him!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650216 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650216, 'zhCN', '无成人看管', '已找到厄基', '<孩子伸着舌头喘气，又累又绝望。>$b$b我需要帮忙！别告诉我爸爸，但我和我朋友厄基搞砸了……$b$b我知道我们不该那样，但……我和我朋友厄基偷偷溜出集市去周围探险。我们真的很小心……可厄基被蜘蛛网困住了。他越想挣脱，就缠得越紧。我只好把他留在被感染的废墟，跑回集市求助。$b$b求你去找到厄基，救救他！');

-- quest_template: 2 field(s) on key {'ID': '1650217'}
UPDATE `quest_template` SET `LogTitle` = '我不知道自己怎么到这儿来的' WHERE `ID` = 1650217 AND `LogTitle` = 'I Don\'t Know How I Ended Up Here';
UPDATE `quest_template` SET `QuestDescription` = '你、你能信发生在我身上的事吗？我本来和儿子在一起……享受着集市，他去用赢来的门票买气球。我就一眨眼的功夫没看住他，然后……噗！再回过神，我就到了酒馆，手里拿着这杯了不起的酒。这是怎么回事？也许再喝一口就能想清楚……$b$b<默夫喝干了杯里最后几滴啤酒，舔了舔嘴唇，放下杯子，抱住脑袋。>$b$b对……我把它弄丢了。我需要你帮我找回来。找不到，我老婆会杀了我的。孩子？什、什么孩子？哦对，我儿子。等等，不对，是戒指！我的结婚戒指。我几乎可以肯定它掉进这些杯子里了。$b$b求、求你帮我找回戒指。我可以当个坏父亲，但不能当个坏丈夫。' WHERE `ID` = 1650217 AND `QuestDescription` = 'C-Can you believe what happened to me? I was with my son... enjoying the faire when he went to buy a balloon with the tickets he had won. I lost sight of him for just a second, and then… poof! Next thing I know, I\'m at the tavern with this glorious alcohol in hand. How did this happen? M-Maybe another sip will clear things up…$b$b<Murfe drains the last drops of beer from the mug, licks his lips, sets it down, and holds his head.>$b$bYes... I lost it. I need your help to find it. If I don\'t find it, my wife will kill me. The kid? W-What kid? Oh, right, my son. Wait, no, it\'s the ring! My wedding ring. I\'m almost sure it fell into one of these mugs.$b$bP-Please help me recover my ring. I can allow myself to be a bad father, but not a bad husband.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650217 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650217, 'zhCN', '我不知道自己怎么到这儿来的', '你、你能信发生在我身上的事吗？我本来和儿子在一起……享受着集市，他去用赢来的门票买气球。我就一眨眼的功夫没看住他，然后……噗！再回过神，我就到了酒馆，手里拿着这杯了不起的酒。这是怎么回事？也许再喝一口就能想清楚……$b$b<默夫喝干了杯里最后几滴啤酒，舔了舔嘴唇，放下杯子，抱住脑袋。>$b$b对……我把它弄丢了。我需要你帮我找回来。找不到，我老婆会杀了我的。孩子？什、什么孩子？哦对，我儿子。等等，不对，是戒指！我的结婚戒指。我几乎可以肯定它掉进这些杯子里了。$b$b求、求你帮我找回戒指。我可以当个坏父亲，但不能当个坏丈夫。');

-- quest_template: 2 field(s) on key {'ID': '1650218'}
UPDATE `quest_template` SET `LogTitle` = '蟹肉串' WHERE `ID` = 1650218 AND `LogTitle` = 'Crab Skewers';
UPDATE `quest_template` SET `QuestDescription` = '我们菜单上的招牌就是令人兴奋的蟹肉串。它太受欢迎了，我们几乎供不应求！$b$b你看起来挺机灵。能帮我补充点食材吗？岛上的海岸到处都是螃蟹；把它们的肉带给我，我会重重谢你。另外，我还会给你做一串美味的蟹肉串当辛苦费！' WHERE `ID` = 1650218 AND `QuestDescription` = 'The specialty of our menu is none other than exciting crab skewers. They\'re so popular we can barely meet the demand!$b$bYou look sharp. Would you help me restock my supplies? The island\'s coasts are full of crabs; bring me their meat, and I\'ll reward you handsomely. Plus, I\'ll whip up a nice crab skewer for your troubles!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650218 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650218, 'zhCN', '蟹肉串', '我们菜单上的招牌就是令人兴奋的蟹肉串。它太受欢迎了，我们几乎供不应求！$b$b你看起来挺机灵。能帮我补充点食材吗？岛上的海岸到处都是螃蟹；把它们的肉带给我，我会重重谢你。另外，我还会给你做一串美味的蟹肉串当辛苦费！');

-- quest_template: 3 field(s) on key {'ID': '1650219'}
UPDATE `quest_template` SET `LogTitle` = '魔法与火焰杂耍' WHERE `ID` = 1650219 AND `LogTitle` = 'Magic and Fire Juggling';
UPDATE `quest_template` SET `ObjectiveText1` = '已投掷火炬' WHERE `ID` = 1650219 AND `ObjectiveText1` = 'Torch thrown';
UPDATE `quest_template` SET `QuestDescription` = '灵巧的双手、一点魔法，再加上团队协作，才让火焰杂耍成为一门艺术。$b$b<拉布利转了个圈，停下时优雅地握着一支点燃的火炬。>$b$b想参与演出吗？拿一支我的魔法火炬，找其他有兴趣的游客，练习抛接火炬吧。$b$b在阿扎尔集市，真正的奇观不在于技巧本身，而在于我们如何一起完成它。' WHERE `ID` = 1650219 AND `QuestDescription` = 'Agile hands, a touch of magic, and teamwork make fire juggling an art.$b$b<Labley spins around and, as he stops, gracefully holds a lit torch.>$b$bWant to be part of the show? Take one of my enchanted torches, find other interested visitors, and practice tossing the torches.$b$bAt the Azzar Faire, the real spectacle isn’t in the tricks, but in how we come together to perform them.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650219 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650219, 'zhCN', '魔法与火焰杂耍', '已投掷火炬', '灵巧的双手、一点魔法，再加上团队协作，才让火焰杂耍成为一门艺术。$b$b<拉布利转了个圈，停下时优雅地握着一支点燃的火炬。>$b$b想参与演出吗？拿一支我的魔法火炬，找其他有兴趣的游客，练习抛接火炬吧。$b$b在阿扎尔集市，真正的奇观不在于技巧本身，而在于我们如何一起完成它。');

-- quest_template: 2 field(s) on key {'ID': '1650220'}
UPDATE `quest_template` SET `LogTitle` = '微醺的命运' WHERE `ID` = 1650220 AND `LogTitle` = 'A Tipsy Destiny';
UPDATE `quest_template` SET `QuestDescription` = '你和别的客人不一样。把你引到我棚屋来的，既不是酒，也不是朋友的赌局。<先知伸出手，捏住你的下巴。她那双乳白的眼睛发着光。> 是命运。告诉我，你想知道它要说什么吗？$b$b预知未来的法子有上千种：我可以替你掷骨；或者从一杯啤酒的泡沫里看出征兆。当然还有牌，我怎么会忘了牌！$b$b让我为你占卜……$b$b明智的选择。就用啤酒。可是，哦！我手边一瓶都没有。$b$b能麻烦你去酒馆，给我买一杯他们那儿最好的啤酒吗？' WHERE `ID` = 1650220 AND `QuestDescription` = 'Ya be different from da other customers. It ain\'t da drink dat brings ya to me hut, nor a bet from ya group of friends. <The seer extends her hand and takes you by the chin. Her milky eyes glow.> It be destiny. Tell me, do ya wanna know what it has to say?$b$bDere be a thousand ways to tell da future: I can throw da bones for ya; or see it in da foam of a mug of beer. And how could I forget da cards!$b$bLemme divine for ya…$b$bWise choice. Beer it is. But, oh! I got no bottle on hand.$b$bWould ya mind goin\' to da tavern and buyin\' me a mug of da best beer dey got?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650220 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650220, 'zhCN', '微醺的命运', '你和别的客人不一样。把你引到我棚屋来的，既不是酒，也不是朋友的赌局。<先知伸出手，捏住你的下巴。她那双乳白的眼睛发着光。> 是命运。告诉我，你想知道它要说什么吗？$b$b预知未来的法子有上千种：我可以替你掷骨；或者从一杯啤酒的泡沫里看出征兆。当然还有牌，我怎么会忘了牌！$b$b让我为你占卜……$b$b明智的选择。就用啤酒。可是，哦！我手边一瓶都没有。$b$b能麻烦你去酒馆，给我买一杯他们那儿最好的啤酒吗？');

-- quest_template: 3 field(s) on key {'ID': '1650221'}
UPDATE `quest_template` SET `LogTitle` = '卡牌不肯安静' WHERE `ID` = 1650221 AND `LogTitle` = 'Da Cards Won\'t Keep Quiet';
UPDATE `quest_template` SET `ObjectiveText1` = '听莫乔朱朱解读' WHERE `ID` = 1650221 AND `ObjectiveText1` = 'Listen to Mojojuju';
UPDATE `quest_template` SET `QuestDescription` = '那就继续用塔罗牌吧。$b$b这很简单。坐下等我洗牌，同时专心想着你想让牌回答的问题。' WHERE `ID` = 1650221 AND `QuestDescription` = 'Let\'s continue with da tarot then.$b$bDis will be simple. Sit down and wait while I shuffle, but concentrate in da meantime on da question ya want da cards to answer.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650221 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650221, 'zhCN', '卡牌不肯安静', '听莫乔朱朱解读', '那就继续用塔罗牌吧。$b$b这很简单。坐下等我洗牌，同时专心想着你想让牌回答的问题。');

-- quest_template: 2 field(s) on key {'ID': '1650222'}
UPDATE `quest_template` SET `LogTitle` = '骸骨隐藏的秘密' WHERE `ID` = 1650222 AND `LogTitle` = 'Da Secrets da Bones Hide';
UPDATE `quest_template` SET `QuestDescription` = '只剩下骨卜没试过了，那是通过骨头预知未来的技艺。它是我族人最强大、最常用的方法。$b$b给我取来三种不同的遗骸：一根来自曾居住此岛的文明的巨魔骨；一根充满怨念的被诅咒的维库骨；还有一根当代骸骨。分别去最后安息之地、枯树地穴和食肉植物林取来。' WHERE `ID` = 1650222 AND `QuestDescription` = 'Only osteomancy remains to be tried, da art of foretellin\' da future through bones. It\'s da most powerful and widely used technique by my people.$b$bGet me three different remains: a troll bone from da civilization dat once inhabited dis island; a cursed vrykul bone filled with resentment; and a contemporary bone. Obtain dem in da Last Burial Ground, da Withered Tree Crypt, and da carnivorous plant forest, respectively.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650222 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650222, 'zhCN', '骸骨隐藏的秘密', '只剩下骨卜没试过了，那是通过骨头预知未来的技艺。它是我族人最强大、最常用的方法。$b$b给我取来三种不同的遗骸：一根来自曾居住此岛的文明的巨魔骨；一根充满怨念的被诅咒的维库骨；还有一根当代骸骨。分别去最后安息之地、枯树地穴和食肉植物林取来。');

-- quest_template: 5 field(s) on key {'ID': '1650223'}
UPDATE `quest_template` SET `LogTitle` = '隐秘考古学' WHERE `ID` = 1650223 AND `LogTitle` = 'Cryptoarcheology';
UPDATE `quest_template` SET `ObjectiveText1` = '调查受膏者之塔' WHERE `ID` = 1650223 AND `ObjectiveText1` = 'Investigate Tower of the Anointed';
UPDATE `quest_template` SET `ObjectiveText2` = '调查怀疑者地穴' WHERE `ID` = 1650223 AND `ObjectiveText2` = 'Investigate Crypt of the Skeptic';
UPDATE `quest_template` SET `ObjectiveText3` = '调查最后安息之地' WHERE `ID` = 1650223 AND `ObjectiveText3` = 'Investigate Last Burial Ground';
UPDATE `quest_template` SET `QuestDescription` = '被集市明亮的表演晃花了眼，但……你知道底下藏着什么吗？$b$b音乐在奏，舞者在转，可深处藏着某种黑暗。$b$b<阿玛迪斯那歌唱般的嗓音变得清醒而严肃。他不再用韵文说话了。>$b$b也许现在告诉你还太早。总之，我很高兴你来了。集市的大多数访客都只是粗心的游客，可你……你不一样。我看到你眼里有一丝好奇的火花。$b$b我要利用这份好奇。想知道集市藏着什么吗？我会在你地图上标出三个地点，这座岛的秘密答案就在那里。$b$b<阿玛迪斯清了清嗓子，你立刻听出他的声音变了。他又开口了，这次是用韵文唱：>$b$b去往这些地方，每扇门后寻觅，然后回到我这里，我会说出更多。$b$b但听我一句，小心前行，因为此地并非处处明亮而公正。' WHERE `ID` = 1650223 AND `QuestDescription` = 'Dazzled by the faire\'s bright show, but… do you know what lies below?$b$bThe music plays, the dancers spin, but something dark hides deep within.$b$b<Amadeus\'s sing-song voice takes on a sober and stern tone. He no longer speaks in rhymes.>$b$bPerhaps it\'s too soon to tell you. In any case, I\'m glad you\'re here. Most of the faire\'s visitors are just careless tourists, but you… you\'re different. I see a spark of curiosity in your eyes.$b$bI\'m going to make use of that curiosity. Would you like to know what the faire is hiding? I\'ll mark three locations on your map that hold the answers to this island\'s secrets.$b$b<Amadeus clears his throat, and you immediately notice a change in his voice. He starts speaking again, this time singing in rhymes:>$b$bSearch these places, every door, then come to me, and I\'ll share more.$b$bBut heed my words, and walk with care, for not all here is bright and fair.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650223 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText2`, `ObjectiveText3`, `Details`) VALUES (1650223, 'zhCN', '隐秘考古学', '调查受膏者之塔', '调查怀疑者地穴', '调查最后安息之地', '被集市明亮的表演晃花了眼，但……你知道底下藏着什么吗？$b$b音乐在奏，舞者在转，可深处藏着某种黑暗。$b$b<阿玛迪斯那歌唱般的嗓音变得清醒而严肃。他不再用韵文说话了。>$b$b也许现在告诉你还太早。总之，我很高兴你来了。集市的大多数访客都只是粗心的游客，可你……你不一样。我看到你眼里有一丝好奇的火花。$b$b我要利用这份好奇。想知道集市藏着什么吗？我会在你地图上标出三个地点，这座岛的秘密答案就在那里。$b$b<阿玛迪斯清了清嗓子，你立刻听出他的声音变了。他又开口了，这次是用韵文唱：>$b$b去往这些地方，每扇门后寻觅，然后回到我这里，我会说出更多。$b$b但听我一句，小心前行，因为此地并非处处明亮而公正。');

-- quest_template: 3 field(s) on key {'ID': '1650224'}
UPDATE `quest_template` SET `LogTitle` = '石板的低语' WHERE `ID` = 1650224 AND `LogTitle` = 'The Tablet\'s Whispers';
UPDATE `quest_template` SET `ObjectiveText1` = '找到磨损的石板' WHERE `ID` = 1650224 AND `ObjectiveText1` = 'Find the worn tablet';
UPDATE `quest_template` SET `QuestDescription` = '你走遍全岛，追寻每一条线索，但巨魔的覆亡仍未被读懂。想要真相，简单明了？那就去沉眠者大神殿。$b$b<阿玛迪斯那歌唱般的嗓音变得清醒而严肃。他不再用韵文说话了。>$b$b出发前提醒你一句：神殿的厅堂绝非空无一物。为了不让你在黑暗中绊倒，我就这么说：你要找的答案刻在一块石板上。$b$b啊，对了……巨魔们吞下骄傲，把自己的耻辱刻进石头，那是他们释放之物的巨大耻辱，只望后人不再重蹈覆辙。$b$b等你研读完了，再来找我。' WHERE `ID` = 1650224 AND `QuestDescription` = 'You\'ve walked the island, chasing each thread, but the trolls\' downfall remains unread. Do you want the truth, plain and clear? Then to the Great Temple of the Sleeper you must steer.$b$b<Amadeus\'s sing-song voice takes on a sober and stern tone. He no longer speaks in rhymes.>$b$bA word of caution before you go: the temple\'s halls are far from bare. To keep you from stumbling in the dark, I\'ll tell you this: the answers you seek lie on a tablet.$b$bAh, yes… The trolls swallowed their pride and etched their shame into stone, the great shame of what they unleashed, hoping none would repeat their folly.$b$bReturn to me once you\'ve had time to study it.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650224 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650224, 'zhCN', '石板的低语', '找到磨损的石板', '你走遍全岛，追寻每一条线索，但巨魔的覆亡仍未被读懂。想要真相，简单明了？那就去沉眠者大神殿。$b$b<阿玛迪斯那歌唱般的嗓音变得清醒而严肃。他不再用韵文说话了。>$b$b出发前提醒你一句：神殿的厅堂绝非空无一物。为了不让你在黑暗中绊倒，我就这么说：你要找的答案刻在一块石板上。$b$b啊，对了……巨魔们吞下骄傲，把自己的耻辱刻进石头，那是他们释放之物的巨大耻辱，只望后人不再重蹈覆辙。$b$b等你研读完了，再来找我。');

-- quest_template: 2 field(s) on key {'ID': '1650225'}
UPDATE `quest_template` SET `LogTitle` = '伊斯克瓦样本' WHERE `ID` = 1650225 AND `LogTitle` = 'Yth\'qwa Samples';
UPDATE `quest_template` SET `QuestDescription` = '我们不用韵文了。$b$b巨魔消失后，这片土地就被交给了他们唤醒的怪物随意处置。最终是一支维库军队击倒了那头生物，把它砸碎在山坡上。$b$b但伊斯克瓦的黑暗意识仍存。$b$b我需要你在集市周围采集土壤样本。吉兹莫必须亲眼看看危险，看看他正把我们所有人置于何种险境。从大局看，地精不过是这座岛上的一个污点。远在他们踏足这里之前，伊斯克瓦的腐化就已经从内部让这片土地腐烂了。' WHERE `ID` = 1650225 AND `QuestDescription` = 'Let\'s dispense with the rhymes.$b$bWhen the trolls vanished, these lands were left to the mercy of the monster they had awakened. It was a vrykul army that finally threw down the creature, and smote his ruin upon the mountainside.$b$bBut Yth\'qwa\'s dark consciousness endured.$b$bI need you to gather soil samples from around the faire. Gizmo must see the danger with his own eyes, the peril he\'s inviting upon us all. In the grand scheme of things, the goblins are nothing more than a blemish on this island. Long before they set foot here, Yth\'qwa\'s corruption was already rotting the land from within.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650225 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650225, 'zhCN', '伊斯克瓦样本', '我们不用韵文了。$b$b巨魔消失后，这片土地就被交给了他们唤醒的怪物随意处置。最终是一支维库军队击倒了那头生物，把它砸碎在山坡上。$b$b但伊斯克瓦的黑暗意识仍存。$b$b我需要你在集市周围采集土壤样本。吉兹莫必须亲眼看看危险，看看他正把我们所有人置于何种险境。从大局看，地精不过是这座岛上的一个污点。远在他们踏足这里之前，伊斯克瓦的腐化就已经从内部让这片土地腐烂了。');

-- quest_template: 3 field(s) on key {'ID': '1650227'}
UPDATE `quest_template` SET `LogTitle` = '击破弹壳破袭战机甲' WHERE `ID` = 1650227 AND `LogTitle` = 'Breaking the Bullet Romper';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650227 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '嘿，你！敢来一局弹壳破袭战机甲吗？这游戏正在刷新纪录。登上机甲，面对敌方首领，在充满刺激与障碍的战争中挑战自己。$b$b你觉得自己的反应和技巧足以在等待你的混乱中活下来吗？来吧，证明一下！' WHERE `ID` = 1650227 AND `QuestDescription` = 'Hey you! Dare to try a game of Bullet Romper? This game is breaking records. Get in the mech and face the enemy boss while challenging yourself in a war full of stimuli and obstacles.$b$bDo you think you have the reflexes and skill to survive the chaos that awaits you? Come on, prove it!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650227 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650227, 'zhCN', '击破弹壳破袭战机甲', '完成游戏', '嘿，你！敢来一局弹壳破袭战机甲吗？这游戏正在刷新纪录。登上机甲，面对敌方首领，在充满刺激与障碍的战争中挑战自己。$b$b你觉得自己的反应和技巧足以在等待你的混乱中活下来吗？来吧，证明一下！');

-- quest_template: 3 field(s) on key {'ID': '1650228'}
UPDATE `quest_template` SET `LogTitle` = '暗影之眼' WHERE `ID` = 1650228 AND `LogTitle` = 'Shadow Eye';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650228 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '虚空……在对我低语……你能听见它的回声吗？$b$b<尽管集市喧闹，斯纳格的话却穿透噪音，带着令人不安的清晰，直抵你内心深处。>$b$b宇宙的黑暗力量渴望把你淹没在它们的怀抱里。我提供的挑战，堪比逃离你自己投下的阴影。$b$b跑。一直跑，直到时间本身消散，或你的双腿再也撑不住。虚空会布下陷阱，试图击垮你。如果你克服了它们，奖励就归你。但如果你失败……$b$b你敢纵身跃入虚空吗？' WHERE `ID` = 1650228 AND `QuestDescription` = 'The... void... whispers to me... Can you hear its echo?$b$b<Despite the bustle of the fair,Snagg’s words cut through the noise with unsettling clarity sinking deep into your core.>$b$bThe dark forces of the cosmos yearn to drown you in their embrace. The challenge I offer rivals the struggle of escaping the shadow you cast.$b$bRun. Run until time itself fades or your legs give out. The void will lay its traps, seeking to break you. If you overcome them, the reward will be yours. But if you fail...$b$bWould you dare to plunge into the void?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650228 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650228, 'zhCN', '暗影之眼', '完成游戏', '虚空……在对我低语……你能听见它的回声吗？$b$b<尽管集市喧闹，斯纳格的话却穿透噪音，带着令人不安的清晰，直抵你内心深处。>$b$b宇宙的黑暗力量渴望把你淹没在它们的怀抱里。我提供的挑战，堪比逃离你自己投下的阴影。$b$b跑。一直跑，直到时间本身消散，或你的双腿再也撑不住。虚空会布下陷阱，试图击垮你。如果你克服了它们，奖励就归你。但如果你失败……$b$b你敢纵身跃入虚空吗？');

-- quest_template: 3 field(s) on key {'ID': '1650229'}
UPDATE `quest_template` SET `LogTitle` = '烧焦的橡胶与汽油' WHERE `ID` = 1650229 AND `LogTitle` = 'Burnt Rubber and Gasoline';
UPDATE `quest_template` SET `ObjectiveText1` = '完成小游戏' WHERE `ID` = 1650229 AND `ObjectiveText1` = 'Complete the minigame';
UPDATE `quest_template` SET `QuestDescription` = '你不是那种……闻到汽油味就头晕的软蛋吧？$b$b<布鲁姆深吸了一口烟。>$b$b来这儿，就是来拧紧螺栓、让轮胎尖叫，证明你有胆骑上我那些猛兽。太对了！我想看你漂移着穿过彩虹弯道。该死！去感受速度，感受每一根纤维里的失重。天啊！我要你把这一趟当成真正的比赛来活。$b$b来吧，我们不是来废话的！上车，让全世界看看你的车技。' WHERE `ID` = 1650229 AND `QuestDescription` = 'You\'re not one of those... softies who get dizzy from the smell of gasoline, are you?$b$b<Brumm takes a deep drag from his cigarette.>$b$bHere, you come to tighten the bolts, make those tires scream, and prove you\'ve got the guts to ride one of my beasts. Hell yeah! I want to see you drift through the rainbow curves. Damn! Feel the speed and the lack of friction in every fiber of your being. God! I want you to live this ride like it\'s the real deal.$b$bCome on, we\'re not here for nonsense! Get in the car and show the world your driving skills.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650229 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650229, 'zhCN', '烧焦的橡胶与汽油', '完成小游戏', '你不是那种……闻到汽油味就头晕的软蛋吧？$b$b<布鲁姆深吸了一口烟。>$b$b来这儿，就是来拧紧螺栓、让轮胎尖叫，证明你有胆骑上我那些猛兽。太对了！我想看你漂移着穿过彩虹弯道。该死！去感受速度，感受每一根纤维里的失重。天啊！我要你把这一趟当成真正的比赛来活。$b$b来吧，我们不是来废话的！上车，让全世界看看你的车技。');

-- quest_template: 3 field(s) on key {'ID': '1650230'}
UPDATE `quest_template` SET `LogTitle` = '灌铅的鸭子' WHERE `ID` = 1650230 AND `LogTitle` = 'Lead Stuffed Ducks';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650230 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '背叛是朋友专属的武器……永远别相信鸭子。这个小游戏代表了我对正义的理解。把那些鸭子砸到拔毛为止。没有一只鸭子是无辜的。$b$b为了让挑战更刺激，你得避开炸弹，还要防着青蛙和熊，才能走得远。$b$b哦！要是金鸭子出现了，就给它灌满铅弹。你的分数会为此感谢你的。$b$b你还等什么，不去屠杀鸭子？$b$b<塔克用威胁的语气快速对你低语。>$b$b出于法律原因，我必须说明：那些鸭子不是真鸭子。它们是电子动画装置。' WHERE `ID` = 1650230 AND `QuestDescription` = 'Betrayal is the exclusive weapon of one\'s friends... Never trust a duck. This minigame represents my interpretation of justice. Smash those ducks until they\'re plucked. No duck is innocent.$b$bTo make the challenge all the more exciting, you\'ll need to avoid shooting the bombs and protect yourself from the frogs and bears if you want to get far.$b$bOh! And if the golden duck appears, stuff it with lead. Your score will thank you for it.$b$bWhat are you waiting for to massacre ducks?$b$b<Takk whispers to you rapidly in a threatening tone.>$b$bFor legal reasons, I must indicate that the ducks are not like real ducks. They\'re animatronics.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650230 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650230, 'zhCN', '灌铅的鸭子', '完成游戏', '背叛是朋友专属的武器……永远别相信鸭子。这个小游戏代表了我对正义的理解。把那些鸭子砸到拔毛为止。没有一只鸭子是无辜的。$b$b为了让挑战更刺激，你得避开炸弹，还要防着青蛙和熊，才能走得远。$b$b哦！要是金鸭子出现了，就给它灌满铅弹。你的分数会为此感谢你的。$b$b你还等什么，不去屠杀鸭子？$b$b<塔克用威胁的语气快速对你低语。>$b$b出于法律原因，我必须说明：那些鸭子不是真鸭子。它们是电子动画装置。');

-- quest_template: 3 field(s) on key {'ID': '1650231'}
UPDATE `quest_template` SET `LogTitle` = '垂直攀登' WHERE `ID` = 1650231 AND `LogTitle` = 'Vertical Ascent';
UPDATE `quest_template` SET `ObjectiveText1` = '完成小游戏' WHERE `ID` = 1650231 AND `ObjectiveText1` = 'Complete the minigame';
UPDATE `quest_template` SET `QuestDescription` = '运气不过是机会与努力相遇。现在想象一下往这等式里再加一点魔法。我这项了不起的挑战就是这样诞生的！$b$b这座岛的土地充满魔力，而我这样的女士已经能把它引导到你面前的帐篷里，让里面的一切漂浮起来。$b$b我设计了好几套复杂的场景供人穿越；只有跳跃技艺最高超的人才能通过。$b$b如果你愿意接受挑战，就穿上重力装备，走得够远就能获得奖励！穿着那身装备你可能会觉得有点被挤压，不过嘛……要同时掌握魔法与物理，可没有舒服的路子！' WHERE `ID` = 1650231 AND `QuestDescription` = 'Luck is just opportunity and hard work meeting. Now imagine adding a touch of magic to the equation. That\'s how my wonderful challenge was born!$b$bThe land of this island is bursting with magic, and a lady like me has managed to channel it through the tent in front of you, making everything float inside.$b$bI\'ve designed several complex scenarios to traverse; only the most skilled in the art of jumping will be able to overcome them.$b$bIf you\'re up for the challenge, suit up in the gravity gear and earn rewards if you make it far enough! You may feel a bit compressed inside the suit, but well… There\'s no comfortable way to master both magic and physics at the same time!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650231 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650231, 'zhCN', '垂直攀登', '完成小游戏', '运气不过是机会与努力相遇。现在想象一下往这等式里再加一点魔法。我这项了不起的挑战就是这样诞生的！$b$b这座岛的土地充满魔力，而我这样的女士已经能把它引导到你面前的帐篷里，让里面的一切漂浮起来。$b$b我设计了好几套复杂的场景供人穿越；只有跳跃技艺最高超的人才能通过。$b$b如果你愿意接受挑战，就穿上重力装备，走得够远就能获得奖励！穿着那身装备你可能会觉得有点被挤压，不过嘛……要同时掌握魔法与物理，可没有舒服的路子！');

-- quest_template: 3 field(s) on key {'ID': '1650232'}
UPDATE `quest_template` SET `LogTitle` = '旺卡旺卡！' WHERE `ID` = 1650232 AND `LogTitle` = 'Wonka Wonka!';
UPDATE `quest_template` SET `ObjectiveText1` = '完成小游戏' WHERE `ID` = 1650232 AND `ObjectiveText1` = 'Complete the minigame';
UPDATE `quest_template` SET `QuestDescription` = '旺卡让游客的心里充满温情与感激，但对我来说，它们填满的是我的口袋，这一点我不羞于承认。$b$b从我构思出旺卡旺卡这个游戏的那一刻起，我就知道它会大获成功，我邀请你亲自来验证。除了玩得开心，你还在帮助保护旺卡——因为要是没有我这门生意，那些小家伙现在大概早就彻底消失了。$b$b游戏简单又上瘾：骑上旺卡坐骑，探索帐篷，在时间耗尽前救出走失的旺卡。但要小心陷阱！走错一步可能毁掉一切。$b$b尽情玩吧，展现你的投入，尽可能多救旺卡。救得最多的人获胜！' WHERE `ID` = 1650232 AND `QuestDescription` = 'The wonkas fill visitors\' hearts with tenderness and gratitude, but for me, they fill my pockets, and I\'m not ashamed to admit it.$b$bFrom the moment I conceived the game Wonka Wonka, I knew it would be a resounding success, and I invite you to see for yourself. Besides having fun, you\'ll be helping to preserve the wonkas because, without my business, those critters would probably have disappeared entirely by now.$b$bThe game is simple and addictive: hop on a wonka mount, explore the tent, and rescue the lost wonkas before time runs out. But watch out for traps! One wrong step could ruin everything.$b$bPlay, show your commitment, and save as many wonkas as you can. Whoever rescues the most, wins!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650232 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650232, 'zhCN', '旺卡旺卡！', '完成小游戏', '旺卡让游客的心里充满温情与感激，但对我来说，它们填满的是我的口袋，这一点我不羞于承认。$b$b从我构思出旺卡旺卡这个游戏的那一刻起，我就知道它会大获成功，我邀请你亲自来验证。除了玩得开心，你还在帮助保护旺卡——因为要是没有我这门生意，那些小家伙现在大概早就彻底消失了。$b$b游戏简单又上瘾：骑上旺卡坐骑，探索帐篷，在时间耗尽前救出走失的旺卡。但要小心陷阱！走错一步可能毁掉一切。$b$b尽情玩吧，展现你的投入，尽可能多救旺卡。救得最多的人获胜！');

-- quest_template: 3 field(s) on key {'ID': '1650234'}
UPDATE `quest_template` SET `LogTitle` = '抽奖台' WHERE `ID` = 1650234 AND `LogTitle` = 'The Raffle Stand';
UPDATE `quest_template` SET `ObjectiveText1` = '购买一个阿扎尔集市幸运盒' WHERE `ID` = 1650234 AND `ObjectiveText1` = 'Buy a Azzar Faire Lucky Box ';
UPDATE `quest_template` SET `QuestDescription` = '$n，$n，$n……$B$B我从你眼里看出你爱撩拨命运！那种肾上腺素、那种不确定……对，对，我能感觉到！$B$B我在集市里留了一个特别的角落，专门满足最大胆玩家的渴望。你敢来碰碰运气吗？当然，是我们的运气。你只需要在尼克斯·温克特的抽奖处买一个阿扎尔集市惊喜盒。最棒的是……第一个我们请客！没错，我们会退还你购买的费用！$B$B注意！这些盒子里几乎什么都能开出来，包括专属奖励！想了解惊喜盒的全部秘密与奇迹，就去找尼克斯·温克特谈谈。' WHERE `ID` = 1650234 AND `QuestDescription` = '$n, $n, $n...$B$BI can see in your eyes that you love tempting fate! That adrenaline, that uncertainty... yes, yes, I can feel it!$B$BI\'ve reserved a special corner of the faire to satisfy the cravings of the most daring players. Do you dare to try your luck? Our luck, of course. All you have to do is buy an Azzar Faire Surprise Box at Nix Winncket\'s raffle. And the best part... the first one is on us! That\'s right, we\'ll refund the cost of your purchase!$B$BAnd attention! In these boxes, you can get almost anything, including exclusive rewards! Talk to Nix Winncket if you want to discover all the secrets and wonders of the surprise boxes.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650234 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650234, 'zhCN', '抽奖台', '购买一个阿扎尔集市幸运盒', '$n，$n，$n……$B$B我从你眼里看出你爱撩拨命运！那种肾上腺素、那种不确定……对，对，我能感觉到！$B$B我在集市里留了一个特别的角落，专门满足最大胆玩家的渴望。你敢来碰碰运气吗？当然，是我们的运气。你只需要在尼克斯·温克特的抽奖处买一个阿扎尔集市惊喜盒。最棒的是……第一个我们请客！没错，我们会退还你购买的费用！$B$B注意！这些盒子里几乎什么都能开出来，包括专属奖励！想了解惊喜盒的全部秘密与奇迹，就去找尼克斯·温克特谈谈。');

-- quest_template: 3 field(s) on key {'ID': '1650236'}
UPDATE `quest_template` SET `LogTitle` = '向口渴的人敬酒！' WHERE `ID` = 1650236 AND `LogTitle` = 'A Toast to the Thirsty!';
UPDATE `quest_template` SET `ObjectiveText1` = '已送达清爽水瓶' WHERE `ID` = 1650236 AND `ObjectiveText1` = 'Refreshing water bottles delivered';
UPDATE `quest_template` SET `QuestDescription` = '哦……你好！不知道你有没有注意到，但是……你看到过山车上那些可怜的拧螺栓工人吗？他们整天不停地拧螺栓和螺丝，就为了让轨道不散架！从早干到晚，而且……而且……太危险了！我忍不住为他们担心。$b$b我一直在准备一些清爽的水瓶给他们，你知道的，好让他们撑下去……可是，唉，我特别恐高。能不能请你……？我是说，如果不算太麻烦的话……能不能把这些瓶子带给他们？交给轨道上的工人。我相信他们会感激的，更重要的是，这会让他们知道有人在乎他们。$b$b你觉得呢？能帮我这个忙吗？' WHERE `ID` = 1650236 AND `QuestDescription` = 'Oh... hello! I don\'t know if you\'ve noticed, but… have you seen those poor nut-tighteners up there on the roller coaster? They spend all day tightening bolts and screws non-stop, just to keep the tracks from falling apart! They work from dawn till dusk, and… and… it\'s so dangerous! I can\'t help but worry about them.$b$bI\'ve been preparing some refreshing water bottles for them, you know, something to help them keep going… But, ah, unfortunately, I have a terrible fear of heights. Could you please…? I mean, if it\'s not too much trouble… could you take these bottles to them? Give them to the workers on the tracks. I\'m sure they\'d appreciate it, and more importantly, it would let them know that someone cares about them.$b$bWhat do you say? Could you help me with this?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650236 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650236, 'zhCN', '向口渴的人敬酒！', '已送达清爽水瓶', '哦……你好！不知道你有没有注意到，但是……你看到过山车上那些可怜的拧螺栓工人吗？他们整天不停地拧螺栓和螺丝，就为了让轨道不散架！从早干到晚，而且……而且……太危险了！我忍不住为他们担心。$b$b我一直在准备一些清爽的水瓶给他们，你知道的，好让他们撑下去……可是，唉，我特别恐高。能不能请你……？我是说，如果不算太麻烦的话……能不能把这些瓶子带给他们？交给轨道上的工人。我相信他们会感激的，更重要的是，这会让他们知道有人在乎他们。$b$b你觉得呢？能帮我这个忙吗？');

-- quest_template: 2 field(s) on key {'ID': '1650237'}
UPDATE `quest_template` SET `LogTitle` = '沉眠者的畸变体' WHERE `ID` = 1650237 AND `LogTitle` = 'The Sleeper\'s Misfit';
UPDATE `quest_template` SET `QuestDescription` = '吉兹莫拒绝听道理。更糟的是，他还说我迷信。$b$b你我都改变不了他的想法。但这并不意味着我们就该坐视不管。$b$b北边有个很少有人敢去的地方，一片枯林，还有一座藏在古树根间的地穴。石阶直通地底深处。$b$b在那里，阴影几乎有了实体的形态。如果伊斯克瓦试图显形，一定是在那座地穴里。$b$b你能不能去看一眼？' WHERE `ID` = 1650237 AND `QuestDescription` = 'Gizmo has refused to listen to reason. Worse yet, he\'s called me superstitious.$b$bThere\'s not much you or I can do to change his mind. But that doesn\'t mean we should sit idly by.$b$bTo the north lies a place few dare to venture, a withered forest and a crypt hidden among the roots of an ancient tree. Stairs descend deep into the earth.$b$bIn that place, the shadows take on an almost physical form. If Yth\'qwa tries to manifest, it will be in that crypt.$b$bCould you, perhaps, go take a look?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650237 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650237, 'zhCN', '沉眠者的畸变体', '吉兹莫拒绝听道理。更糟的是，他还说我迷信。$b$b你我都改变不了他的想法。但这并不意味着我们就该坐视不管。$b$b北边有个很少有人敢去的地方，一片枯林，还有一座藏在古树根间的地穴。石阶直通地底深处。$b$b在那里，阴影几乎有了实体的形态。如果伊斯克瓦试图显形，一定是在那座地穴里。$b$b你能不能去看一眼？');

-- quest_template: 2 field(s) on key {'ID': '1650238'}
UPDATE `quest_template` SET `LogTitle` = '秘密接触' WHERE `ID` = 1650238 AND `LogTitle` = 'Clandestine Contacts';
UPDATE `quest_template` SET `QuestDescription` = '嘿，你！对，就是你！过来一下，好吗？$b$b<布丽达双手按在胸前，露出狡黠的笑容。>$b$b想享受一下嘉年华工作人员能给你的所有好处吗？嗯，我可以帮忙。以人情换人情，你懂的。你是联盟那边的，对吧？$b$b地精们爱吹嘘阿扎尔是最自由的港口，可那些税说的却是另一回事。算我们走运，总有走私的路子。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去暴风城的贸易区找他们。买齐之后，来阿扎尔集市找我。' WHERE `ID` = 1650238 AND `QuestDescription` = 'Hey, you! Yes, you! Come here for a sec, will ya?$b$b<Bridda clasps her hands at her chest and flashes a cunning grin.>$b$bWould you like to enjoy all the perks a carnival worker can offer you? Yeah, I could help with that. A favor for a favor, you know how it goes. You\'re with the Alliance, right?$b$bThe goblins love to brag about how Azzar\'s the freest port around, but those taxes tell a different story. Lucky for us, there\'s always smuggling.$b$b<Bridda hands you a scroll with a list of names and goods.>$b$bThat\'s all you need. You\'ll find them in Stormwind, in the Trade District. Once you\'ve bought everything, come find me at the Azzar Faire.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650238 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650238, 'zhCN', '秘密接触', '嘿，你！对，就是你！过来一下，好吗？$b$b<布丽达双手按在胸前，露出狡黠的笑容。>$b$b想享受一下嘉年华工作人员能给你的所有好处吗？嗯，我可以帮忙。以人情换人情，你懂的。你是联盟那边的，对吧？$b$b地精们爱吹嘘阿扎尔是最自由的港口，可那些税说的却是另一回事。算我们走运，总有走私的路子。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去暴风城的贸易区找他们。买齐之后，来阿扎尔集市找我。');

-- quest_template: 2 field(s) on key {'ID': '1650239'}
UPDATE `quest_template` SET `LogTitle` = '秘密接触' WHERE `ID` = 1650239 AND `LogTitle` = 'Clandestine Contacts';
UPDATE `quest_template` SET `QuestDescription` = '嘿，你！对，就是你！过来一下，好吗？$b$b<布丽达双手按在胸前，露出狡黠的笑容。>$b$b想享受一下嘉年华工作人员能给你的所有好处吗？嗯，我可以帮忙。以人情换人情，你懂的。你是部落那边的，对吧？$b$b地精们爱吹嘘阿扎尔是最自由的港口，可那些税说的却是另一回事。算我们走运，总有走私的路子。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去奥格瑞玛的力量谷找他们。买齐之后，来阿扎尔集市找我。' WHERE `ID` = 1650239 AND `QuestDescription` = 'Hey, you! Yes, you! Come here for a sec, will ya?$b$b<Bridda clasps her hands at her chest and flashes a cunning grin.>$b$bWould you like to enjoy all the perks a carnival worker can offer you? Yeah, I could help with that. A favor for a favor, you know how it goes. You\'re with the Horde, right?$b$bThe goblins love to brag about how Azzar\'s the freest port around, but those taxes tell a different story. Lucky for us, there\'s always smuggling.$b$b<Bridda hands you a scroll with a list of names and goods.>$b$bThat\'s all you need. You\'ll find them in Orgrimmar, in the Valley of Strength. Once you\'ve bought everything, come find me at the Azzar Faire.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650239 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650239, 'zhCN', '秘密接触', '嘿，你！对，就是你！过来一下，好吗？$b$b<布丽达双手按在胸前，露出狡黠的笑容。>$b$b想享受一下嘉年华工作人员能给你的所有好处吗？嗯，我可以帮忙。以人情换人情，你懂的。你是部落那边的，对吧？$b$b地精们爱吹嘘阿扎尔是最自由的港口，可那些税说的却是另一回事。算我们走运，总有走私的路子。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去奥格瑞玛的力量谷找他们。买齐之后，来阿扎尔集市找我。');

-- quest_template: 2 field(s) on key {'ID': '1650250'}
UPDATE `quest_template` SET `LogTitle` = '巨魔蘑菇' WHERE `ID` = 1650250 AND `LogTitle` = 'The Troll Mushrooms';
UPDATE `quest_template` SET `QuestDescription` = '你看，我又有点神志不清了。又是这样。那座巨魔神殿里的蘑菇能把你送上轨道。问题是，我的存货没了，需要你帮我弄点更多。$b$b能帮我个忙吗？进神殿去拿一打蘑菇。不会太麻烦；最多几分钟就能搞定。成交？' WHERE `ID` = 1650250 AND `QuestDescription` = 'Look, I be a bit outta it. Again. Da mushrooms from da troll temple put ya in orbit. Da ting is, my stash be out and I be needin\' your help to get more.$b$bWould ya do me a favor? Go into da temple and grab a dozen mushrooms. It won\'t be too complicated; it\'ll take ya just a few minutes at most. Deal?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650250 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650250, 'zhCN', '巨魔蘑菇', '你看，我又有点神志不清了。又是这样。那座巨魔神殿里的蘑菇能把你送上轨道。问题是，我的存货没了，需要你帮我弄点更多。$b$b能帮我个忙吗？进神殿去拿一打蘑菇。不会太麻烦；最多几分钟就能搞定。成交？');

-- quest_template: 3 field(s) on key {'ID': '1650251'}
UPDATE `quest_template` SET `LogTitle` = '猎捕旺卡' WHERE `ID` = 1650251 AND `LogTitle` = 'Hunting Wonkas';
UPDATE `quest_template` SET `ObjectiveText1` = '已猎杀旺卡' WHERE `ID` = 1650251 AND `ObjectiveText1` = 'Wonkas hunted';
UPDATE `quest_template` SET `QuestDescription` = '芬纳·旺卡那些该死的陆行鸟崽还是快把我逼疯了。它们那鼓鼓的、吱吱叫的、水煮蛋一样的眼睛代表了一切。帮个忙，拿把大锤把它们的蛋壳像砸坚果一样敲开。我的步枪也能干这活。$b$b<诺哈娜脸上浮现出恶毒的笑意。>$b$b完事之后，把它们的尸体带给我。$b$b这座岛需要控制，而我们会用枪口来确保这一点。' WHERE `ID` = 1650251 AND `QuestDescription` = 'Those damn Finner Wonka\'s hawkstrider chicks still drive me crazy. Their bulging, squeaky, boiled egg eyes represent everything. Do me a favor and grab a sledgehammer to crack their eggshells like nuts. My rifle will also do it.$b$b<A malicious smile spreads across Nohana\'s face.>$b$bOnce you are done, bring me their corpses.$b$bThe island needs control, and we will ensure it at gunpoint.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650251 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650251, 'zhCN', '猎捕旺卡', '已猎杀旺卡', '芬纳·旺卡那些该死的陆行鸟崽还是快把我逼疯了。它们那鼓鼓的、吱吱叫的、水煮蛋一样的眼睛代表了一切。帮个忙，拿把大锤把它们的蛋壳像砸坚果一样敲开。我的步枪也能干这活。$b$b<诺哈娜脸上浮现出恶毒的笑意。>$b$b完事之后，把它们的尸体带给我。$b$b这座岛需要控制，而我们会用枪口来确保这一点。');

-- quest_template: 3 field(s) on key {'ID': '1650252'}
UPDATE `quest_template` SET `LogTitle` = '拯救旺卡' WHERE `ID` = 1650252 AND `LogTitle` = 'Saving Wonkas';
UPDATE `quest_template` SET `ObjectiveText1` = '已喂食旺卡' WHERE `ID` = 1650252 AND `ObjectiveText1` = 'Wonkas fed';
UPDATE `quest_template` SET `QuestDescription` = '诺哈娜·埃罗尔威胁着我的小家伙们。我照看的旺卡当然是安全的，但那些离巢的……我为它们担心。$b$b趁还来得及，再帮我一次。找到那些野生的旺卡，给它们喂又软又甜的香蕉，但只能用从树上掉下来的那些。$b$b饥饿和贪吃会把它们引回我庇护的怀抱。$b$b如果你不介意，也给我带几根香蕉来，喂喂这里剩下的那些小家伙。' WHERE `ID` = 1650252 AND `QuestDescription` = 'Nohana Erol endangers my little ones. Take for granted that the wonkas under my care will be safe, but those who have left the nest… I fear for them.$b$bHelp me again, before it\'s too late. Find the wild wonkas and offer them a tender and sweet banana, but only those that have fallen from the tree.$b$bHunger and gluttony will guide them back to my protective embrace.$b$bAnd if you don’t mind, bring me several bananas to feed the rest of the little ones around here.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650252 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650252, 'zhCN', '拯救旺卡', '已喂食旺卡', '诺哈娜·埃罗尔威胁着我的小家伙们。我照看的旺卡当然是安全的，但那些离巢的……我为它们担心。$b$b趁还来得及，再帮我一次。找到那些野生的旺卡，给它们喂又软又甜的香蕉，但只能用从树上掉下来的那些。$b$b饥饿和贪吃会把它们引回我庇护的怀抱。$b$b如果你不介意，也给我带几根香蕉来，喂喂这里剩下的那些小家伙。');

-- quest_template: 2 field(s) on key {'ID': '1650253'}
UPDATE `quest_template` SET `LogTitle` = '在集市回收' WHERE `ID` = 1650253 AND `LogTitle` = 'Recyclin\' at da Fair';
UPDATE `quest_template` SET `QuestDescription` = '能再帮我做做这捡垃圾的活儿吗，拜托了？就当这不仅是帮我，也算是在拯救世界之类的。$b$b如果你收集到 12 块可回收废料，我会非常高兴。' WHERE `ID` = 1650253 AND `QuestDescription` = 'Could ya help me out a bit again with this whole trash collecting thing, pretty please? Think of it as not only helpin\' me but also somehow savin\' da world.$b$bIf ya collect 12 recyclable scraps, I\'ll be more than happy.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650253 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650253, 'zhCN', '在集市回收', '能再帮我做做这捡垃圾的活儿吗，拜托了？就当这不仅是帮我，也算是在拯救世界之类的。$b$b如果你收集到 12 块可回收废料，我会非常高兴。');

-- quest_template: 4 field(s) on key {'ID': '1650254'}
UPDATE `quest_template` SET `LogTitle` = '控制虫害' WHERE `ID` = 1650254 AND `LogTitle` = 'Containin\' da Pests';
UPDATE `quest_template` SET `ObjectiveText1` = '已踩死蟑螂' WHERE `ID` = 1650254 AND `ObjectiveText1` = 'Cockroaches crushed';
UPDATE `quest_template` SET `ObjectiveText3` = '已熏杀虫蝇' WHERE `ID` = 1650254 AND `ObjectiveText3` = 'Dung flies fumigated';
UPDATE `quest_template` SET `QuestDescription` = '喂，伙计！那些蟑螂和粪蝇繁殖得比打猎的迅猛龙还快，你根本来不及拍死它们，你知道吗？再帮我一把怎么样？替我拍死些蟑螂，顺便用桶里的毒药把围着垃圾嗡嗡转的粪蝇也熏一熏。$b$b去垃圾场的路上你会看到几个毒药桶。' WHERE `ID` = 1650254 AND `QuestDescription` = 'Ey, mon! Dem cockroaches and dung flies be breedin\' faster than a raptor on da hunt, almost quicker than ya can squash \'em, ya know? How \'bout givin\' me a hand again, eh? Smash up a few cockroaches for me, and while ya at it, use da poison from da barrels to fumigate dem dung flies buzzin\' \'round da waste.$b$bYou\'ll find da barrels o\' poison on da way to da dump.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650254 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText3`, `Details`) VALUES (1650254, 'zhCN', '控制虫害', '已踩死蟑螂', '已熏杀虫蝇', '喂，伙计！那些蟑螂和粪蝇繁殖得比打猎的迅猛龙还快，你根本来不及拍死它们，你知道吗？再帮我一把怎么样？替我拍死些蟑螂，顺便用桶里的毒药把围着垃圾嗡嗡转的粪蝇也熏一熏。$b$b去垃圾场的路上你会看到几个毒药桶。');

-- quest_template: 2 field(s) on key {'ID': '1650255'}
UPDATE `quest_template` SET `LogTitle` = '玻璃的好用途' WHERE `ID` = 1650255 AND `LogTitle` = 'Good Use for Glass';
UPDATE `quest_template` SET `QuestDescription` = '嘘，朋友。又有空做件又快又轻松的小活吗？帮我个忙。你懂这套流程：找到那些醉鬼，偷走他们的瓶子，然后砸在地上。如果你给我带……12 块玻璃碎片吧，我会非常高兴。作为回报，我会重重谢你。成交？' WHERE `ID` = 1650255 AND `QuestDescription` = 'Psst, friend. Free to do a quick and easy job again? Give me a hand. You know how this goes: you find those drunks, steal their bottles, and then smash them on the ground. If you bring me… 12 glass fragments, I\'ll be more than happy. In return, I\'ll reward you handsomely. Deal?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650255 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650255, 'zhCN', '玻璃的好用途', '嘘，朋友。又有空做件又快又轻松的小活吗？帮我个忙。你懂这套流程：找到那些醉鬼，偷走他们的瓶子，然后砸在地上。如果你给我带……12 块玻璃碎片吧，我会非常高兴。作为回报，我会重重谢你。成交？');

-- quest_template: 4 field(s) on key {'ID': '1650256'}
UPDATE `quest_template` SET `LogTitle` = '岛上的平衡' WHERE `ID` = 1650256 AND `LogTitle` = 'Balance on the Island';
UPDATE `quest_template` SET `ObjectiveText1` = '已消灭被腐化的动物' WHERE `ID` = 1650256 AND `ObjectiveText1` = 'Corrupted animals eliminated';
UPDATE `quest_template` SET `ObjectiveText2` = '已种下种子' WHERE `ID` = 1650256 AND `ObjectiveText2` = 'Seeds planted';
UPDATE `quest_template` SET `QuestDescription` = '嘿，$N，我们还没修好岛上的平衡呢！东边还是一团糟，植物在枯萎，动物被那股腐化折腾得发疯。$b$b你能帮我重新种上这片区域，顺便让那些可怜的、被腐化的生物解脱吗？让我们把这片土地修补好，让薇克西看看我们还在战斗。' WHERE `ID` = 1650256 AND `QuestDescription` = 'Hey, $N, we\'re still not done fixing the island\'s balance! The eastern side is still a mess, the plants are withering, and the animals are going bonkers from all that corruption.$b$bCan you help me replant the area and put those poor, corrupted creatures out of their misery? Let\'s patch up this land and show Wixie that we\'re still in the fight.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650256 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `ObjectiveText2`, `Details`) VALUES (1650256, 'zhCN', '岛上的平衡', '已消灭被腐化的动物', '已种下种子', '嘿，$N，我们还没修好岛上的平衡呢！东边还是一团糟，植物在枯萎，动物被那股腐化折腾得发疯。$b$b你能帮我重新种上这片区域，顺便让那些可怜的、被腐化的生物解脱吗？让我们把这片土地修补好，让薇克西看看我们还在战斗。');

-- quest_template: 3 field(s) on key {'ID': '1650257'}
UPDATE `quest_template` SET `LogTitle` = '补充酒水' WHERE `ID` = 1650257 AND `LogTitle` = 'Restocking the Alcohol';
UPDATE `quest_template` SET `ObjectiveText1` = '送达酒桶' WHERE `ID` = 1650257 AND `ObjectiveText1` = 'Deliver the barrel';
UPDATE `quest_template` SET `QuestDescription` = '哦嘿，又是你！见到你真好！今天天气是不是特别完美？$b$b<佐克西斯冲你调皮地一笑，显然为你出现而松了口气。>$b$b听着……他们又把酒桶送错了！你懂的，物流这东西不是某些人的强项。这桶本该送到阿扎尔集市酒馆，可跟上次一样，我一秒钟都不能离开我的摊位。$b$b能再帮我一次，把这桶酒送到阿扎尔集市酒馆的赞克特那儿吗？你知道他们会给你好处，要是不给……哼，你知道我有办法说服他们！$b$b谢谢，你真是救星！' WHERE `ID` = 1650257 AND `QuestDescription` = 'Oh hey, it\'s you again! So great to see you! Isn\'t the weather just perfect today?$b$b<Xoxis gives you a cheeky grin, clearly relieved you\'ve shown up.>$b$bSo, get this… They dropped off the wrong barrel again! You know how it goes, logistics isn\'t exactly some people\'s strong suit. The barrel should\'ve gone to the Azzar Fair Tavern, but just like last time, I can\'t leave my stand unattended for even a second.$b$bWould you mind helping me out again and taking the barrel to Zanket over at the Azzar Faire Tavern? You know they\'ll hook you up, and if they don\'t… well, you know I\'ve got my ways of persuading them!$b$bThanks, you\'re a lifesaver!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650257 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650257, 'zhCN', '补充酒水', '送达酒桶', '哦嘿，又是你！见到你真好！今天天气是不是特别完美？$b$b<佐克西斯冲你调皮地一笑，显然为你出现而松了口气。>$b$b听着……他们又把酒桶送错了！你懂的，物流这东西不是某些人的强项。这桶本该送到阿扎尔集市酒馆，可跟上次一样，我一秒钟都不能离开我的摊位。$b$b能再帮我一次，把这桶酒送到阿扎尔集市酒馆的赞克特那儿吗？你知道他们会给你好处，要是不给……哼，你知道我有办法说服他们！$b$b谢谢，你真是救星！');

-- quest_template: 2 field(s) on key {'ID': '1650258'}
UPDATE `quest_template` SET `LogTitle` = '消灭卡尼瓦鲁兹' WHERE `ID` = 1650258 AND `LogTitle` = 'Eliminate Carnivaruz';
UPDATE `quest_template` SET `QuestDescription` = '我们又出安全问题了：不知怎么的，卡尼瓦鲁兹又回来了。$b$b你以前杀过它。你能再杀一次。杀掉卡尼瓦鲁兹，把它的头带给我。你会得到好报酬。' WHERE `ID` = 1650258 AND `QuestDescription` = 'We got security problem again: somehow, Carnivaruz returned.$b$bYou killed it before. You can kill it again. Kill Carnivaruz and bring me its head. You get good reward for that.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650258 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650258, 'zhCN', '消灭卡尼瓦鲁兹', '我们又出安全问题了：不知怎么的，卡尼瓦鲁兹又回来了。$b$b你以前杀过它。你能再杀一次。杀掉卡尼瓦鲁兹，把它的头带给我。你会得到好报酬。');

-- quest_template: 3 field(s) on key {'ID': '1650259'}
UPDATE `quest_template` SET `LogTitle` = '清理苔藓' WHERE `ID` = 1650259 AND `LogTitle` = 'Clean Up the Moss';
UPDATE `quest_template` SET `ObjectiveText1` = '已击败苔藓元素' WHERE `ID` = 1650259 AND `ObjectiveText1` = 'Moss elemental defeated';
UPDATE `quest_template` SET `QuestDescription` = '苔藓怪是威胁。越来越多，不断出现。我们得现在就消灭它们！$b$b纳斯特很强，但得留在集市处理麻烦。你能去把苔藓怪清掉吗？你会得到好报酬！' WHERE `ID` = 1650259 AND `QuestDescription` = 'Mosslings are threat. More and more keep appearing. We need to kill them now!$b$bNast is strong but needs to stay at fair to deal with trouble. Can you go and finish off mosslings? You get good reward for that!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650259 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650259, 'zhCN', '清理苔藓', '已击败苔藓元素', '苔藓怪是威胁。越来越多，不断出现。我们得现在就消灭它们！$b$b纳斯特很强，但得留在集市处理麻烦。你能去把苔藓怪清掉吗？你会得到好报酬！');

-- quest_template: 3 field(s) on key {'ID': '1650260'}
UPDATE `quest_template` SET `LogTitle` = '无成人看管' WHERE `ID` = 1650260 AND `LogTitle` = 'Without Adult Supervision';
UPDATE `quest_template` SET `ObjectiveText1` = '已找到厄基' WHERE `ID` = 1650260 AND `ObjectiveText1` = 'Erky found';
UPDATE `quest_template` SET `QuestDescription` = '<孩子喘着气，又累又绝望。>$b$b千万别告诉我爸爸！我又需要你帮忙了！我和厄基搞砸了……我们想去周围探险。这次我们特别小心，我发誓！可厄基又被蜘蛛网困住了。他太笨了！他越想挣脱，就缠得越紧。我只好把他留在被感染的废墟，跑回集市求助。幸好又遇到你了！$b$b求你去找到厄基，救救他！' WHERE `ID` = 1650260 AND `QuestDescription` = '<The child pants, exhausted and desperate.>$b$bPlease don\'t tell my dad! I need your help again! Erky and I messed up… we wanted to explore the surroundings. This time we were extra cautious, I swear! But Erky got stuck in a spider web again. He\'s so dumb! The more he tried to escape, the more stuck he got. I had to leave him at the Infested Ruins and run back to the faire to ask for help. Luckily, I ran into you again!$b$bPlease go and find Erky and save him!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650260 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650260, 'zhCN', '无成人看管', '已找到厄基', '<孩子喘着气，又累又绝望。>$b$b千万别告诉我爸爸！我又需要你帮忙了！我和厄基搞砸了……我们想去周围探险。这次我们特别小心，我发誓！可厄基又被蜘蛛网困住了。他太笨了！他越想挣脱，就缠得越紧。我只好把他留在被感染的废墟，跑回集市求助。幸好又遇到你了！$b$b求你去找到厄基，救救他！');

-- quest_template: 2 field(s) on key {'ID': '1650261'}
UPDATE `quest_template` SET `LogTitle` = '我不知道自己怎么到这儿来的' WHERE `ID` = 1650261 AND `LogTitle` = 'I Don\'t Know How I Ended Up Here';
UPDATE `quest_template` SET `QuestDescription` = '<默夫喝干了杯里最后几滴酒，舔了舔嘴唇，放下杯子，抱住脑袋。>$b$b对……我又把它弄丢了。这次也得靠你帮我找回来。找不到，我老婆会杀了我的。孩子？什、什么孩子？哦对，我儿子。等等，不对，是戒指！我的结婚戒指。我几乎可以肯定它掉进这些杯子里了。$b$b求、求你帮我找回戒指。人可以当个坏父亲，但不能当个坏丈夫。' WHERE `ID` = 1650261 AND `QuestDescription` = '<Murfe drains the last drops of liquor from the glass, licks his lips, sets it down, and holds his head.>$b$bYes... I lost it again. I need your help to find it this time too. If I don\'t find it, my wife will kill me. The kid? W-What kid? Oh, right, my son. Wait, no, it\'s the ring! My wedding ring. I\'m almost sure it fell into one of these glasses.$b$bP-Please help me recover my ring. One can be a bad father but not a bad husband.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650261 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650261, 'zhCN', '我不知道自己怎么到这儿来的', '<默夫喝干了杯里最后几滴酒，舔了舔嘴唇，放下杯子，抱住脑袋。>$b$b对……我又把它弄丢了。这次也得靠你帮我找回来。找不到，我老婆会杀了我的。孩子？什、什么孩子？哦对，我儿子。等等，不对，是戒指！我的结婚戒指。我几乎可以肯定它掉进这些杯子里了。$b$b求、求你帮我找回戒指。人可以当个坏父亲，但不能当个坏丈夫。');

-- quest_template: 2 field(s) on key {'ID': '1650262'}
UPDATE `quest_template` SET `LogTitle` = '蟹肉串' WHERE `ID` = 1650262 AND `LogTitle` = 'Crab Skewers';
UPDATE `quest_template` SET `QuestDescription` = '我们菜单上的招牌就是令人兴奋的蟹肉串。它太受欢迎了，我们几乎供不应求！$b$b能再帮我补充点食材吗？岛上的海岸到处都是螃蟹；把它们的肉带给我，我会重重谢你。另外，我还会给你做一串美味的蟹肉串当辛苦费！' WHERE `ID` = 1650262 AND `QuestDescription` = 'The specialty of our menu is none other than exciting crab skewers. They\'re so popular we can barely meet the demand!$b$bWould you help me restock my supplies again? The island\'s coasts are full of crabs; bring me their meat, and I\'ll reward you handsomely. Plus, I\'ll whip up a nice crab skewer for your troubles!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650262 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650262, 'zhCN', '蟹肉串', '我们菜单上的招牌就是令人兴奋的蟹肉串。它太受欢迎了，我们几乎供不应求！$b$b能再帮我补充点食材吗？岛上的海岸到处都是螃蟹；把它们的肉带给我，我会重重谢你。另外，我还会给你做一串美味的蟹肉串当辛苦费！');

-- quest_template: 3 field(s) on key {'ID': '1650263'}
UPDATE `quest_template` SET `LogTitle` = '魔法与火焰杂耍' WHERE `ID` = 1650263 AND `LogTitle` = 'Magic and Fire Juggling';
UPDATE `quest_template` SET `ObjectiveText1` = '已投掷火炬' WHERE `ID` = 1650263 AND `ObjectiveText1` = 'Torch thrown';
UPDATE `quest_template` SET `QuestDescription` = '灵巧的双手、一点魔法，再加上团队协作，才让火焰杂耍成为一门艺术。$b$b<拉布利转了个圈，停下时优雅地握着一支点燃的火炬。>$b$b你知道我想看什么。拿一支我的魔法火炬，找其他有兴趣的游客，练习抛接火炬吧。$b$b在阿扎尔集市，真正的奇观不在于技巧本身，而在于我们如何一起完成它。' WHERE `ID` = 1650263 AND `QuestDescription` = 'Agile hands, a touch of magic, and teamwork make fire juggling an art.$b$b<Labley spins around and, as he stops, gracefully holds a lit torch.>$b$bYou know what I want to see. Take one of my enchanted torches, find other interested visitors, and practice tossing the torches.$b$bAt the Azzar Faire, the real spectacle isn’t in the tricks, but in how we come together to perform them.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650263 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650263, 'zhCN', '魔法与火焰杂耍', '已投掷火炬', '灵巧的双手、一点魔法，再加上团队协作，才让火焰杂耍成为一门艺术。$b$b<拉布利转了个圈，停下时优雅地握着一支点燃的火炬。>$b$b你知道我想看什么。拿一支我的魔法火炬，找其他有兴趣的游客，练习抛接火炬吧。$b$b在阿扎尔集市，真正的奇观不在于技巧本身，而在于我们如何一起完成它。');

-- quest_template: 2 field(s) on key {'ID': '1650264'}
UPDATE `quest_template` SET `LogTitle` = '沉眠者的畸变体' WHERE `ID` = 1650264 AND `LogTitle` = 'The Sleeper\'s Misfit';
UPDATE `quest_template` SET `QuestDescription` = '你还记得我派你去的树下的地穴吗？你在那里直面阴影并取得了胜利。我担心那头憎恶又回来了。邪恶就是如此；时日一久，一切污秽之物都会重新浮上表面。伊斯克瓦在玩弄我们，别搞错。就像猫玩弄老鼠。$b$b让我们露出獠牙。我们也许关不掉这个嘉年华，但我们可以砍倒它扔给我们的每一个扭曲造物。' WHERE `ID` = 1650264 AND `QuestDescription` = 'Do you remember the crypt beneath the tree where I sent you, the one where you faced the shadow and emerged victorious? I fear the abomination has returned. Such is the nature of evil; in time, all that is foul resurfaces. Yth\'qwa is toying with us, make no mistake. Like a cat plays with a mouse.$b$bLet\'s bare our teeth. We may not be able to shut down the carnival, but we can cut down every twisted creature it throws at us.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650264 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650264, 'zhCN', '沉眠者的畸变体', '你还记得我派你去的树下的地穴吗？你在那里直面阴影并取得了胜利。我担心那头憎恶又回来了。邪恶就是如此；时日一久，一切污秽之物都会重新浮上表面。伊斯克瓦在玩弄我们，别搞错。就像猫玩弄老鼠。$b$b让我们露出獠牙。我们也许关不掉这个嘉年华，但我们可以砍倒它扔给我们的每一个扭曲造物。');

-- quest_template: 3 field(s) on key {'ID': '1650266'}
UPDATE `quest_template` SET `LogTitle` = '击破弹壳破袭战机甲' WHERE `ID` = 1650266 AND `LogTitle` = 'Breaking the Bullet Romper';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650266 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '嘿，你！敢再来一局弹壳破袭战机甲吗？这游戏正在刷新纪录。登上机甲，面对敌方首领，在充满刺激与障碍的战争中挑战自己。$b$b你觉得自己的反应和技巧足以在等待你的混乱中活下来吗？来吧，证明一下！' WHERE `ID` = 1650266 AND `QuestDescription` = 'Hey you! Dare to try another game of Bullet Romper? This game is breaking records. Get in the mech and face the enemy boss while challenging yourself in a war full of stimuli and obstacles.$b$bDo you think you have the reflexes and skill to survive the chaos that awaits you? Come on, prove it!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650266 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650266, 'zhCN', '击破弹壳破袭战机甲', '完成游戏', '嘿，你！敢再来一局弹壳破袭战机甲吗？这游戏正在刷新纪录。登上机甲，面对敌方首领，在充满刺激与障碍的战争中挑战自己。$b$b你觉得自己的反应和技巧足以在等待你的混乱中活下来吗？来吧，证明一下！');

-- quest_template: 3 field(s) on key {'ID': '1650267'}
UPDATE `quest_template` SET `LogTitle` = '暗影之眼' WHERE `ID` = 1650267 AND `LogTitle` = 'Shadow Eye';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650267 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '虚空……又一次对我低语……你还记得它的回声吗？$b$b<尽管集市喧闹，斯纳格的话仍与你产生共鸣，带着一种冰冷的熟悉感，仿佛唤醒了你脑中埋藏的记忆。>$b$b你已经感受过虚空的利爪。你知道它能给予什么……也知道它能夺走什么。$b$b跑。再次逃离。让你的经验作向导，让你的意志作盾牌。虚空会再次试图击垮你。如果你驾驭了它，奖励就归你。但如果你失败……$b$b你会再次面对深渊吗？还是让虚空不战而胜？' WHERE `ID` = 1650267 AND `QuestDescription` = 'The... void... whispers to me once more... Do you remember its echo?$b$b<Despite the bustle of the fair, Snagg\'s words resonate with you,a chilling familiarity as if awakening buried memories in your mind.>$b$bYou\'ve already felt the void\'s claws. You know what it can offer... and what it can take away.$b$BRun. Flee again. Let your experience be your guide, and your will, your shield. The void will seek to break you once more. If you master it, the reward will be yours. But if you fail...$b$bWill you face the abyss again? Or will you let the void triumph without a fight?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650267 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650267, 'zhCN', '暗影之眼', '完成游戏', '虚空……又一次对我低语……你还记得它的回声吗？$b$b<尽管集市喧闹，斯纳格的话仍与你产生共鸣，带着一种冰冷的熟悉感，仿佛唤醒了你脑中埋藏的记忆。>$b$b你已经感受过虚空的利爪。你知道它能给予什么……也知道它能夺走什么。$b$b跑。再次逃离。让你的经验作向导，让你的意志作盾牌。虚空会再次试图击垮你。如果你驾驭了它，奖励就归你。但如果你失败……$b$b你会再次面对深渊吗？还是让虚空不战而胜？');

-- quest_template: 3 field(s) on key {'ID': '1650268'}
UPDATE `quest_template` SET `LogTitle` = '烧焦的橡胶与汽油' WHERE `ID` = 1650268 AND `LogTitle` = 'Burnt Rubber and Gasoline';
UPDATE `quest_template` SET `ObjectiveText1` = '完成小游戏' WHERE `ID` = 1650268 AND `ObjectiveText1` = 'Complete the minigame';
UPDATE `quest_template` SET `QuestDescription` = '我看你准备好再来点刺激了。$b$b<布鲁姆深吸了一口烟。>$b$b来这儿，就是来拧紧螺栓、让轮胎尖叫，证明你有胆骑上我那些猛兽。$b$b来吧，我们不是来废话的！上车，让全世界看看你的车技。' WHERE `ID` = 1650268 AND `QuestDescription` = 'I see you\'re ready for more action.$b$b<Brumm takes a deep drag from his cigarette.>$b$bHere, you come to tighten the bolts, make those tires scream, and prove you\'ve got the guts to ride one of my beasts.$b$bCome on, we\'re not here for nonsense! Get in the car and show the world your driving skills.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650268 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650268, 'zhCN', '烧焦的橡胶与汽油', '完成小游戏', '我看你准备好再来点刺激了。$b$b<布鲁姆深吸了一口烟。>$b$b来这儿，就是来拧紧螺栓、让轮胎尖叫，证明你有胆骑上我那些猛兽。$b$b来吧，我们不是来废话的！上车，让全世界看看你的车技。');

-- quest_template: 3 field(s) on key {'ID': '1650269'}
UPDATE `quest_template` SET `LogTitle` = '灌铅的鸭子' WHERE `ID` = 1650269 AND `LogTitle` = 'Lead Stuffed Ducks';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650269 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '看来你尝到了复仇的滋味，嗯？但记住：永远别相信鸭子。没有一只鸭子是无辜的。$b$b把那些鸭子砸到拔毛为止，别打中炸弹，还要防着青蛙和熊，才能走得远。哦！要是金鸭子出现了，就给它灌满铅弹。你的分数会为此感谢你的。$b$b你还等什么，不去屠杀鸭子？$b$b<塔克用威胁的语气快速对你低语。>$b$b出于法律原因，我必须说明：那些鸭子不是真鸭子。它们是电子动画装置。' WHERE `ID` = 1650269 AND `QuestDescription` = 'Looks like you enjoyed the taste of revenge, huh? But remember: never trust a duck. No duck is innocent.$b$bSmash those ducks until they\'re plucked, avoid shooting the bombs, and protect yourself from the frogs and bears if you want to get far. Oh! And if the golden duck appears, stuff it with lead. Your score will thank you for it.$b$bWhat are you waiting for to massacre ducks?$b$b<Takk whispers to you rapidly in a threatening tone.>$b$bFor legal reasons, I must indicate that the ducks are not like real ducks. They\'re animatronics.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650269 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650269, 'zhCN', '灌铅的鸭子', '完成游戏', '看来你尝到了复仇的滋味，嗯？但记住：永远别相信鸭子。没有一只鸭子是无辜的。$b$b把那些鸭子砸到拔毛为止，别打中炸弹，还要防着青蛙和熊，才能走得远。哦！要是金鸭子出现了，就给它灌满铅弹。你的分数会为此感谢你的。$b$b你还等什么，不去屠杀鸭子？$b$b<塔克用威胁的语气快速对你低语。>$b$b出于法律原因，我必须说明：那些鸭子不是真鸭子。它们是电子动画装置。');

-- quest_template: 3 field(s) on key {'ID': '1650270'}
UPDATE `quest_template` SET `LogTitle` = '垂直攀登' WHERE `ID` = 1650270 AND `LogTitle` = 'Vertical Ascent';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650270 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '我看你又回来挑战了。我喜欢！$b$b你知道我设计了好几套复杂的场景供人穿越；只有跳跃技艺最高超的人才能通过。$b$b现在穿上装备，把重力控制住。走得够远就能获得一些奖励。穿着那身装备你可能会觉得有点被挤压，不过嘛……要同时掌握魔法与物理，可没有舒服的路子！' WHERE `ID` = 1650270 AND `QuestDescription` = 'I see you\'re back for another challenge. I love it!$b$bYou know I\'ve designed several complex scenarios to traverse; only the most skilled in the art of jumping will be able to overcome them.$b$bNow put on the suit to keep gravity in check. You\'ll earn some rewards if you get far enough. You may feel a bit compressed inside the suit, but well… There\'s no comfortable way to master both magic and physics at the same time!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650270 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650270, 'zhCN', '垂直攀登', '完成游戏', '我看你又回来挑战了。我喜欢！$b$b你知道我设计了好几套复杂的场景供人穿越；只有跳跃技艺最高超的人才能通过。$b$b现在穿上装备，把重力控制住。走得够远就能获得一些奖励。穿着那身装备你可能会觉得有点被挤压，不过嘛……要同时掌握魔法与物理，可没有舒服的路子！');

-- quest_template: 3 field(s) on key {'ID': '1650273'}
UPDATE `quest_template` SET `LogTitle` = '旺卡旺卡！' WHERE `ID` = 1650273 AND `LogTitle` = 'Wonka Wonka!';
UPDATE `quest_template` SET `ObjectiveText1` = '完成游戏' WHERE `ID` = 1650273 AND `ObjectiveText1` = 'Complete the game';
UPDATE `quest_template` SET `QuestDescription` = '我就知道你会回来玩我的旺卡旺卡！你大概还记得，你在这款小游戏上花的每一枚代币，都在帮助这个濒危物种在艾泽拉斯继续生存下去，对吧？<大笑。>$b$b让我快速提醒一下目标，虽然你已经知道怎么玩了：骑上旺卡坐骑，探索帐篷，在时间耗尽前救出走失的旺卡。但要小心陷阱！$b$b尽情玩吧，展现你的投入，尽可能多救旺卡。救得最多的人获胜！' WHERE `ID` = 1650273 AND `QuestDescription` = 'I knew you\'d be back to try my game, Wonka Wonka! You probably remembered that every token you spend on this mini-game helps this endangered species continue to survive in Azeroth, right? <Laughs.>$b$bLet me quickly remind you of the goal, though you already know how it works: hop on a wonka mount, explore the tent, and rescue the lost wonkas before time runs out. But watch out for traps!$b$bPlay, show your commitment, and save as many wonkas as you can. Whoever rescues the most, wins!';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650273 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650273, 'zhCN', '旺卡旺卡！', '完成游戏', '我就知道你会回来玩我的旺卡旺卡！你大概还记得，你在这款小游戏上花的每一枚代币，都在帮助这个濒危物种在艾泽拉斯继续生存下去，对吧？<大笑。>$b$b让我快速提醒一下目标，虽然你已经知道怎么玩了：骑上旺卡坐骑，探索帐篷，在时间耗尽前救出走失的旺卡。但要小心陷阱！$b$b尽情玩吧，展现你的投入，尽可能多救旺卡。救得最多的人获胜！');

-- quest_template: 3 field(s) on key {'ID': '1650274'}
UPDATE `quest_template` SET `LogTitle` = '向口渴的人敬酒！' WHERE `ID` = 1650274 AND `LogTitle` = 'A Toast to the Thirsty!';
UPDATE `quest_template` SET `ObjectiveText1` = '已送达清爽水瓶' WHERE `ID` = 1650274 AND `ObjectiveText1` = 'Refreshing water bottles delivered';
UPDATE `quest_template` SET `QuestDescription` = '哦……嘿，你回来了！我一直在下面盯着那些拧螺栓的工人，然后……我不想唠叨，但过山车那帮人看起来还是累得够呛、渴得要命。他们那么拼命，而且说实话，他们这活儿基本就是一张通往危险区的单程票！哎……$b$b所以我在想——如果不太麻烦的话，也许你能，呃，顺路再送些清爽的水瓶过去？我只是不想让他们觉得自己孤立无援……因为他们不是。我们都在支持他们，对吧？$b$b所以……如果你有空，能不能……再帮他们一次？拜托拜托？' WHERE `ID` = 1650274 AND `QuestDescription` = 'Oh... hey there, you\'re back! So, I\'ve been keeping an eye on those nut-tighteners from down here, and… I don\'t want to be a nag, but the roller coaster crew still looks totally wiped out and parched. They\'re working so hard, and, let\'s be real, their job\'s pretty much a one-way ticket to Dangerville! Yikes...$b$bSo, I was thinking—if it\'s not too much trouble, maybe you could, you know, swing by and drop off some more refreshing water bottles? I just don\'t want them thinking they\'re on their own out there… because they\'re not. We\'ve got their backs, right?$b$bSo… if you\'ve got a sec, could you... maybe help them out again? Pretty please?';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650274 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `ObjectiveText1`, `Details`) VALUES (1650274, 'zhCN', '向口渴的人敬酒！', '已送达清爽水瓶', '哦……嘿，你回来了！我一直在下面盯着那些拧螺栓的工人，然后……我不想唠叨，但过山车那帮人看起来还是累得够呛、渴得要命。他们那么拼命，而且说实话，他们这活儿基本就是一张通往危险区的单程票！哎……$b$b所以我在想——如果不太麻烦的话，也许你能，呃，顺路再送些清爽的水瓶过去？我只是不想让他们觉得自己孤立无援……因为他们不是。我们都在支持他们，对吧？$b$b所以……如果你有空，能不能……再帮他们一次？拜托拜托？');

-- quest_template: 2 field(s) on key {'ID': '1650275'}
UPDATE `quest_template` SET `LogTitle` = '秘密接触' WHERE `ID` = 1650275 AND `LogTitle` = 'Clandestine Contacts';
UPDATE `quest_template` SET `QuestDescription` = '嘿，你！要不再去你阵营的首都跑一趟？$b$b走私这行永不落伍，而且在我的杰作完成之前，我还需要大量材料。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去暴风城的贸易区找他们。买齐之后，来阿扎尔集市找我。' WHERE `ID` = 1650275 AND `QuestDescription` = 'Hey, you! How about taking another little trip to your faction\'s capital?$b$bSmuggling never goes out of style, and I\'m going to need a ton of materials before my masterpiece is finished.$b$b<Bridda hands you a scroll with a list of names and goods.>$b$bThat\'s all you need. You\'ll find them in Stormwind, in the Trade District. Once you\'ve bought everything, come find me at the Azzar Faire.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650275 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650275, 'zhCN', '秘密接触', '嘿，你！要不再去你阵营的首都跑一趟？$b$b走私这行永不落伍，而且在我的杰作完成之前，我还需要大量材料。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去暴风城的贸易区找他们。买齐之后，来阿扎尔集市找我。');

-- quest_template: 2 field(s) on key {'ID': '1650276'}
UPDATE `quest_template` SET `LogTitle` = '秘密接触' WHERE `ID` = 1650276 AND `LogTitle` = 'Clandestine Contacts';
UPDATE `quest_template` SET `QuestDescription` = '嘿，你！要不再去你阵营的首都跑一趟？$b$b走私这行永不落伍，而且在我的杰作完成之前，我还需要大量材料。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去奥格瑞玛的力量谷找他们。买齐之后，来阿扎尔集市找我。' WHERE `ID` = 1650276 AND `QuestDescription` = 'Hey, you! How about taking another little trip to your faction\'s capital?$b$bSmuggling never goes out of style, and I\'m going to need a ton of materials before my masterpiece is finished.$b$b<Bridda hands you a scroll with a list of names and goods.>$b$bThat\'s all you need. You\'ll find them in Orgrimmar, in the Valley of Strength. Once you\'ve bought everything, come find me at the Azzar Faire.';
DELETE FROM `quest_template_locale` WHERE `ID` = 1650276 AND `locale` = 'zhCN';
INSERT INTO `quest_template_locale` (`ID`, `locale`, `Title`, `Details`) VALUES (1650276, 'zhCN', '秘密接触', '嘿，你！要不再去你阵营的首都跑一趟？$b$b走私这行永不落伍，而且在我的杰作完成之前，我还需要大量材料。$b$b<布丽达递给你一张写满名字和货物的清单。>$b$b有这张就够了。去奥格瑞玛的力量谷找他们。买齐之后，来阿扎尔集市找我。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650201'}
UPDATE `quest_offer_reward` SET `RewardText` = '一张宣传票！欢迎，欢迎来到光荣的阿扎尔集市！$B$B游戏、奖品、阳光与大海——全都在这里，全都为你准备。四处看看吧，想知道有什么好玩的就来问我。' WHERE `ID` = 1650201 AND `RewardText` = 'A promotional ticket! Welcome, welcome, to the glorious Azzar Faire!$B$BGames, prizes, sun and sea - it\'s all here, and it\'s all for you. Take a look around, and come talk to me if you want to know what\'s on.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650201 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650201, 'zhCN', '一张宣传票！欢迎，欢迎来到光荣的阿扎尔集市！$B$B游戏、奖品、阳光与大海——全都在这里，全都为你准备。四处看看吧，想知道有什么好玩的就来问我。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650202'}
UPDATE `quest_offer_reward` SET `RewardText` = '扫描干净！你正式获准进入阿扎尔集市了。这些是店里送你的门票——省着点花……或者别省，毕竟是集市！' WHERE `ID` = 1650202 AND `RewardText` = 'Scan\'s clean! You\'re officially welcome at the Azzar Faire. Here are some tickets on the house - spend them wisely... or don\'t, it\'s a faire!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650202 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650202, 'zhCN', '扫描干净！你正式获准进入阿扎尔集市了。这些是店里送你的门票——省着点花……或者别省，毕竟是集市！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650203'}
UPDATE `quest_offer_reward` SET `RewardText` = '现在你认得路了！来，一点跑腿的辛苦费。去好好玩玩吧！' WHERE `ID` = 1650203 AND `RewardText` = 'Now you know your way around! Here, a little something for the legwork. Go have some fun!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650203 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650203, 'zhCN', '现在你认得路了！来，一点跑腿的辛苦费。去好好玩玩吧！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650204'}
UPDATE `quest_offer_reward` SET `RewardText` = '你的脸……我不认识……这只能说明你是第一次来阿扎尔集市！$B$B<吉兹莫热情地和你握手并自我介绍。>$B$B欢迎你，$N！希望你在这里的体验无比美妙。要是愿意，吃点东西、尽情享受吧！不愿意也行，随你！把这儿当家，想做什么就做什么。我设计这个地方，就是为了让欢乐没有极限！' WHERE `ID` = 1650204 AND `RewardText` = 'Your face... I don\'t recognize it... That can only mean you are new to the Azzar Faire!$B$B<Gizmo enthusiastically shakes your hand and introduces himself.>$B$BWelcome, $N! I hope your experience here is absolutely fantastic. If you feel like it, have a snack and enjoy! Or not, it\'s up to you! Feel at home and do whatever you want. I\'ve designed this place so that fun has no limits!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650204 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650204, 'zhCN', '你的脸……我不认识……这只能说明你是第一次来阿扎尔集市！$B$B<吉兹莫热情地和你握手并自我介绍。>$B$B欢迎你，$N！希望你在这里的体验无比美妙。要是愿意，吃点东西、尽情享受吧！不愿意也行，随你！把这儿当家，想做什么就做什么。我设计这个地方，就是为了让欢乐没有极限！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650205'}
UPDATE `quest_offer_reward` SET `RewardText` = '干得漂亮！现在每个人都自豪地展示出自己把不少钱投在了哪儿。$B$B非常感谢，$N。现在快投入集市，把每一分欢乐都吸干吧！哦对……为此你需要……$B$B<吉兹莫在他十几个口袋里翻找。>$B$B给你！在游乐设施那边见！' WHERE `ID` = 1650205 AND `RewardText` = 'Fantastic job! Now everyone proudly shows where they\'ve put a good part of their money.$B$BThank you very much, $N. Now dive into the faire and soak up every bit of the fun! Oh yes... and for that you\'ll need...$B$B<Gizmo rummages in one of his dozen pockets.>$B$BHere you go! See you around the attractions!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650205 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650205, 'zhCN', '干得漂亮！现在每个人都自豪地展示出自己把不少钱投在了哪儿。$B$B非常感谢，$N。现在快投入集市，把每一分欢乐都吸干吧！哦对……为此你需要……$B$B<吉兹莫在他十几个口袋里翻找。>$B$B给你！在游乐设施那边见！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650213'}
UPDATE `quest_offer_reward` SET `RewardText` = '哟，瞧瞧！一桶酒，完好送达……基本完好。佐克西斯一直很会挑帮手。$b$b<赞克特亲热地拍了拍酒桶。>$b$b来，这是你的辛苦费。要是她再往我这儿送一桶，你认得路。' WHERE `ID` = 1650213 AND `RewardText` = 'Well, look at that! One barrel, delivered in one piece... mostly. Xoxis always did have an eye for good help.$b$b<Zanket gives the barrel a fond pat.>$b$bHere, this is for your trouble. And if she ever sends another one my way, you know the road.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650213 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650213, 'zhCN', '哟，瞧瞧！一桶酒，完好送达……基本完好。佐克西斯一直很会挑帮手。$b$b<赞克特亲热地拍了拍酒桶。>$b$b来，这是你的辛苦费。要是她再往我这儿送一桶，你认得路。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650227'}
UPDATE `quest_offer_reward` SET `RewardText` = '哈！你看见那玩意儿倒下没有？到处都是废铁和邪能浓烟！$b$b<里基朝空中挥了一拳。>$b$b这才叫击破弹壳破袭战机甲。来，这是你应得的。' WHERE `ID` = 1650227 AND `RewardText` = 'HA! Did you see that thing go down? Scrap metal and fel smoke everywhere!$b$b<Rikky punches the air.>$b$bThat is how you break the Bullet Romper. Here, you earned every bit of this.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650227 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650227, 'zhCN', '哈！你看见那玩意儿倒下没有？到处都是废铁和邪能浓烟！$b$b<里基朝空中挥了一拳。>$b$b这才叫击破弹壳破袭战机甲。来，这是你应得的。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650228'}
UPDATE `quest_offer_reward` SET `RewardText` = '你望进它里面……而且还回来了。$b$b<斯纳格久久地审视你的眼睛，仿佛在寻找什么被留在里面的东西。>$b$b暗影对你评价不错。拿着这个。我的研究欠你这么多。' WHERE `ID` = 1650228 AND `RewardText` = 'You looked into it... and you came back.$b$b<Snagg studies your eyes for a long moment, as if searching for something left behind.>$b$bThe shadows speak well of you. Take this. My research owes you that much.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650228 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650228, 'zhCN', '你望进它里面……而且还回来了。$b$b<斯纳格久久地审视你的眼睛，仿佛在寻找什么被留在里面的东西。>$b$b暗影对你评价不错。拿着这个。我的研究欠你这么多。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650229'}
UPDATE `quest_offer_reward` SET `RewardText` = '哈！闻到了吗？烧焦的橡胶。那是某个没松油门的人的味道。$b$b<布鲁姆弹掉烟灰，点了点头。>$b$b第一次跑就还不错，孩子。来，这是你应得的。' WHERE `ID` = 1650229 AND `RewardText` = 'Ha! Smell that? Burnt rubber. That\'s the smell of somebody who didn\'t lift off the gas.$b$b<Brumm flicks the ash off his cigarette and nods.>$b$bNot bad for a first run, kid. Here, you earned it.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650229 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650229, 'zhCN', '哈！闻到了吗？烧焦的橡胶。那是某个没松油门的人的味道。$b$b<布鲁姆弹掉烟灰，点了点头。>$b$b第一次跑就还不错，孩子。来，这是你应得的。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650230'}
UPDATE `quest_offer_reward` SET `RewardText` = '哈！看看你脸上那层灰。到处是羽毛，自尊心也修好了。$b$b<塔克咧嘴笑着数出你的奖励。>$b$b这些是你挣来的。记住：永远别相信鸭子。' WHERE `ID` = 1650230 AND `RewardText` = 'Ha! Look at all that soot on your face. Feathers everywhere, ego fully repaired.$b$b<Takk counts out your reward with a wide grin.>$b$bYou\'ve earned these. And remember: never trust a duck.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650230 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650230, 'zhCN', '哈！看看你脸上那层灰。到处是羽毛，自尊心也修好了。$b$b<塔克咧嘴笑着数出你的奖励。>$b$b这些是你挣来的。记住：永远别相信鸭子。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650231'}
UPDATE `quest_offer_reward` SET `RewardText` = '看看你，还完好无损！我跟你说过，这是全岛最快的健身方式。$b$b<贝儿眨了眨眼，把奖励递给你。>$b$b等腿不抖了再来。' WHERE `ID` = 1650231 AND `RewardText` = 'Look at you, still in one piece! I told you, the quickest workout on the whole island.$b$b<Belle hands you your reward with a wink.>$b$bCome back when your legs stop shaking.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650231 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650231, 'zhCN', '看看你，还完好无损！我跟你说过，这是全岛最快的健身方式。$b$b<贝儿眨了眨眼，把奖励递给你。>$b$b等腿不抖了再来。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650232'}
UPDATE `quest_offer_reward` SET `RewardText` = '哈！看看你，满身羽毛和香蕉。$b$b<奥托大笑，拍了下大腿。>$b$b旺卡安全了，观众开心了，我的口袋也鼓了一点。皆大欢喜！来，这是你的。' WHERE `ID` = 1650232 AND `RewardText` = 'Ha! Look at you, covered in feathers and banana.$b$b<Otto laughs and slaps his knee.>$b$bThe wonkas are safe, the crowd is happy, and my pockets are a little heavier. Everybody wins! Here, this is yours.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650232 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650232, 'zhCN', '哈！看看你，满身羽毛和香蕉。$b$b<奥托大笑，拍了下大腿。>$b$b旺卡安全了，观众开心了，我的口袋也鼓了一点。皆大欢喜！来，这是你的。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650234'}
UPDATE `quest_offer_reward` SET `RewardText` = '转一把，看看你赢什么！$B$B<尼克斯搓着双手。>$B$B又一个胆大的家伙！运气召唤你的时候随时回来。抽奖台永不关门。' WHERE `ID` = 1650234 AND `RewardText` = 'Take a spin, see what you win!$B$B<Nix rubs his hands together.>$B$BAnother daring soul! Come back whenever luck calls you. The Raffle Stand never closes.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650234 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650234, 'zhCN', '转一把，看看你赢什么！$B$B<尼克斯搓着双手。>$B$B又一个胆大的家伙！运气召唤你的时候随时回来。抽奖台永不关门。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650238'}
UPDATE `quest_offer_reward` SET `RewardText` = '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！' WHERE `ID` = 1650238 AND `RewardText` = 'Hold on a sec, just wanna make sure... Alright, perfect. What a haul!$B$BWith the rune thread, infernal stone, and portal rune, I\'ll be able to whip up something fantastic. Though, I\'m gonna need hundreds more runes, threads, and stones. Maybe even thousands. I\'ll still need you to sneak them into the faire, one a day shouldn\'t raise any eyebrows.$B$BHere is your reward. Hope we can keep this little arrangement going!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650238 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650238, 'zhCN', '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650239'}
UPDATE `quest_offer_reward` SET `RewardText` = '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！' WHERE `ID` = 1650239 AND `RewardText` = 'Hold on a sec, just wanna make sure... Alright, perfect. What a haul!$B$BWith the rune thread, infernal stone, and portal rune, I\'ll be able to whip up something fantastic. Though, I\'m gonna need hundreds more runes, threads, and stones. Maybe even thousands. I\'ll still need you to sneak them into the faire, one a day shouldn\'t raise any eyebrows.$B$BHere is your reward. Hope we can keep this little arrangement going!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650239 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650239, 'zhCN', '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650257'}
UPDATE `quest_offer_reward` SET `RewardText` = '又带着佐克西斯的一个私逃货回来了？照这个速度，我该把你加进工资单了。$b$b这是你那份。别在一个地方全喝光了！' WHERE `ID` = 1650257 AND `RewardText` = 'Back again with another one of Xoxis\' runaways? At this rate I should put you on the payroll.$b$bHere\'s your cut. Don\'t drink it all in one place!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650257 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650257, 'zhCN', '又带着佐克西斯的一个私逃货回来了？照这个速度，我该把你加进工资单了。$b$b这是你那份。别在一个地方全喝光了！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650266'}
UPDATE `quest_offer_reward` SET `RewardText` = '又完好回来了！看得出来，机甲挺喜欢你。它只冒一点点烟。$b$b这是你那份。明天同一时间？' WHERE `ID` = 1650266 AND `RewardText` = 'Back in one piece again! The mech likes you, I can tell. It only smokes a little.$b$bHere is your cut. Same time tomorrow?';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650266 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650266, 'zhCN', '又完好回来了！看得出来，机甲挺喜欢你。它只冒一点点烟。$b$b这是你那份。明天同一时间？');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650267'}
UPDATE `quest_offer_reward` SET `RewardText` = '你又回来了。回声越来越喜欢你。$b$b<斯纳格一边写东西，一边没有把目光从你身上移开。>$b$b你的奖励。等低语召唤你时再来。' WHERE `ID` = 1650267 AND `RewardText` = 'Again you return. The echo grows fonder of you each time.$b$b<Snagg writes something down without looking away from you.>$b$bYour reward. Come back when the whispers call.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650267 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650267, 'zhCN', '你又回来了。回声越来越喜欢你。$b$b<斯纳格一边写东西，一边没有把目光从你身上移开。>$b$b你的奖励。等低语召唤你时再来。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650268'}
UPDATE `quest_offer_reward` SET `RewardText` = '完好回来，卡丁车也基本完好。$b$b<布鲁姆长长地吸了口烟。>$b$b这是你那份。明天再来，我会把轮胎热好。' WHERE `ID` = 1650268 AND `RewardText` = 'Back in one piece, and so is the kart. Mostly.$b$b<Brumm takes a long drag.>$b$bHere\'s your cut. Come back tomorrow, I\'ll have the tires warm.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650268 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650268, 'zhCN', '完好回来，卡丁车也基本完好。$b$b<布鲁姆长长地吸了口烟。>$b$b这是你那份。明天再来，我会把轮胎热好。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650269'}
UPDATE `quest_offer_reward` SET `RewardText` = '又一群被拔了毛！电子动画行会又要来投诉了……又来了。$b$b这是你那份。明天再来，它们已经在策划报复了。' WHERE `ID` = 1650269 AND `RewardText` = 'Another flock plucked! The animatronics guild is going to file a complaint... again.$b$bHere\'s your cut. Come back tomorrow, they\'re already plotting their revenge.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650269 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650269, 'zhCN', '又一群被拔了毛！电子动画行会又要来投诉了……又来了。$b$b这是你那份。明天再来，它们已经在策划报复了。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650270'}
UPDATE `quest_offer_reward` SET `RewardText` = '又爬完一趟！我的道具撑住了，你也撑住了。真是美好的一天。$b$b这是你的奖励。明天同一时间？' WHERE `ID` = 1650270 AND `RewardText` = 'Another climb done! My props survived, and so did you. That\'s a good day.$b$bHere\'s your reward. Same time tomorrow?';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650270 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650270, 'zhCN', '又爬完一趟！我的道具撑住了，你也撑住了。真是美好的一天。$b$b这是你的奖励。明天同一时间？');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650273'}
UPDATE `quest_offer_reward` SET `RewardText` = '又回来了，小家伙们还是喜欢你。这比我表弟的厨艺强多了。$b$b这是你那份。明天再来，它们永远吃不饱。' WHERE `ID` = 1650273 AND `RewardText` = 'Back again, and the little ones still like you. That\'s more than I can say for my cousin\'s cooking.$b$bHere\'s your share. Come back tomorrow, they never stop being hungry.';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650273 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650273, 'zhCN', '又回来了，小家伙们还是喜欢你。这比我表弟的厨艺强多了。$b$b这是你那份。明天再来，它们永远吃不饱。');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650275'}
UPDATE `quest_offer_reward` SET `RewardText` = '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！' WHERE `ID` = 1650275 AND `RewardText` = 'Hold on a sec, just wanna make sure... Alright, perfect. What a haul!$B$BWith the rune thread, infernal stone, and portal rune, I\'ll be able to whip up something fantastic. Though, I\'m gonna need hundreds more runes, threads, and stones. Maybe even thousands. I\'ll still need you to sneak them into the faire, one a day shouldn\'t raise any eyebrows.$B$BHere is your reward. Hope we can keep this little arrangement going!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650275 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650275, 'zhCN', '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！');

-- quest_offer_reward: 1 field(s) on key {'ID': '1650276'}
UPDATE `quest_offer_reward` SET `RewardText` = '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！' WHERE `ID` = 1650276 AND `RewardText` = 'Hold on a sec, just wanna make sure... Alright, perfect. What a haul!$B$BWith the rune thread, infernal stone, and portal rune, I\'ll be able to whip up something fantastic. Though, I\'m gonna need hundreds more runes, threads, and stones. Maybe even thousands. I\'ll still need you to sneak them into the faire, one a day shouldn\'t raise any eyebrows.$B$BHere is your reward. Hope we can keep this little arrangement going!';
DELETE FROM `quest_offer_reward_locale` WHERE `ID` = 1650276 AND `locale` = 'zhCN';
INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`) VALUES (1650276, 'zhCN', '等一下，让我确认一下……好，完美。收获不小啊！$B$B有了符文线、地狱石和传送符文，我就能做出点了不起的东西。不过，我还需要成百上千的符文、线和石头。也许甚至上千。我还得让你把它们偷偷带进集市，一天一件应该不会引人注意。$B$B这是你的奖励。希望我们能把这点小安排继续下去！');

-- quest_request_items: 1 field(s) on key {'ID': '1650201'}
UPDATE `quest_request_items` SET `CompletionText` = '给我带票了吗，$c？快过来！' WHERE `ID` = 1650201 AND `CompletionText` = 'Got a ticket for me, $c? Step right up!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650201 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650201, 'zhCN', '给我带票了吗，$c？快过来！');

-- quest_request_items: 1 field(s) on key {'ID': '1650202'}
UPDATE `quest_request_items` SET `CompletionText` = '别动！扫描器需要清晰的读数。' WHERE `ID` = 1650202 AND `CompletionText` = 'Hold still! The scanner needs a clean reading.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650202 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650202, 'zhCN', '别动！扫描器需要清晰的读数。');

-- quest_request_items: 1 field(s) on key {'ID': '1650203'}
UPDATE `quest_request_items` SET `CompletionText` = '热门地点都看过了吗？帐篷、游乐场、海滩酒吧、过山车——去吧，工人们不咬人。' WHERE `ID` = 1650203 AND `CompletionText` = 'Seen all the hot spots yet? The tent, the fairgrounds, the beach bar, the roller coaster - go on, the workers don\'t bite.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650203 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650203, 'zhCN', '热门地点都看过了吗？帐篷、游乐场、海滩酒吧、过山车——去吧，工人们不咬人。');

-- quest_request_items: 1 field(s) on key {'ID': '1650213'}
UPDATE `quest_request_items` SET `CompletionText` = '没酒桶，就没交易，朋友。佐克西斯知道规矩：酒滚进来，奖励才滚出去。' WHERE `ID` = 1650213 AND `CompletionText` = 'No barrel, no deal, friend. Xoxis knows the rule: the booze rolls in, then the rewards roll out.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650213 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650213, 'zhCN', '没酒桶，就没交易，朋友。佐克西斯知道规矩：酒滚进来，奖励才滚出去。');

-- quest_request_items: 1 field(s) on key {'ID': '1650227'}
UPDATE `quest_request_items` SET `CompletionText` = '机甲已经预热，恶魔可不会变得更友好。快进去！' WHERE `ID` = 1650227 AND `CompletionText` = 'The mech is warmed up and the demon is not getting any friendlier. Get in there!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650227 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650227, 'zhCN', '机甲已经预热，恶魔可不会变得更友好。快进去！');

-- quest_request_items: 1 field(s) on key {'ID': '1650228'}
UPDATE `quest_request_items` SET `CompletionText` = '虚空还在等你。它……很有耐心。' WHERE `ID` = 1650228 AND `CompletionText` = 'The Void is still waiting for you. It is... patient.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650228 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650228, 'zhCN', '虚空还在等你。它……很有耐心。');

-- quest_request_items: 1 field(s) on key {'ID': '1650229'}
UPDATE `quest_request_items` SET `CompletionText` = '你还站着干嘛？赛道不会自己烧起来。快上车！' WHERE `ID` = 1650229 AND `CompletionText` = 'What are you standing around for? The track won\'t burn itself. Get in the kart!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650229 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650229, 'zhCN', '你还站着干嘛？赛道不会自己烧起来。快上车！');

-- quest_request_items: 1 field(s) on key {'ID': '1650230'}
UPDATE `quest_request_items` SET `CompletionText` = '还在？那些鸭子不会自己拔毛。快上炮！' WHERE `ID` = 1650230 AND `CompletionText` = 'Still here? Those ducks won\'t pluck themselves. Get in a cannon!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650230 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650230, 'zhCN', '还在？那些鸭子不会自己拔毛。快上炮！');

-- quest_request_items: 1 field(s) on key {'ID': '1650231'}
UPDATE `quest_request_items` SET `CompletionText` = '已经回来了？你的腿还没开始抖呢。穿上装备，往上爬！' WHERE `ID` = 1650231 AND `CompletionText` = 'Back already? Those legs aren\'t shaking yet. Suit up and climb!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650231 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650231, 'zhCN', '已经回来了？你的腿还没开始抖呢。穿上装备，往上爬！');

-- quest_request_items: 1 field(s) on key {'ID': '1650232'}
UPDATE `quest_request_items` SET `CompletionText` = '还在？小家伙们在帐篷里等着，它们饿了。快去吧！' WHERE `ID` = 1650232 AND `CompletionText` = 'Still here? The little ones are waiting in the tent, and they are hungry. Off you go!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650232 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650232, 'zhCN', '还在？小家伙们在帐篷里等着，它们饿了。快去吧！');

-- quest_request_items: 1 field(s) on key {'ID': '1650257'}
UPDATE `quest_request_items` SET `CompletionText` = '没酒桶，就没交易，朋友。佐克西斯知道规矩：酒滚进来，奖励才滚出去。' WHERE `ID` = 1650257 AND `CompletionText` = 'No barrel, no deal, friend. Xoxis knows the rule: the booze rolls in, then the rewards roll out.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650257 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650257, 'zhCN', '没酒桶，就没交易，朋友。佐克西斯知道规矩：酒滚进来，奖励才滚出去。');

-- quest_request_items: 1 field(s) on key {'ID': '1650266'}
UPDATE `quest_request_items` SET `CompletionText` = '机甲已经预热，恶魔可不会变得更友好。快进去！' WHERE `ID` = 1650266 AND `CompletionText` = 'The mech is warmed up and the demon is not getting any friendlier. Get in there!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650266 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650266, 'zhCN', '机甲已经预热，恶魔可不会变得更友好。快进去！');

-- quest_request_items: 1 field(s) on key {'ID': '1650267'}
UPDATE `quest_request_items` SET `CompletionText` = '虚空还在等你。它……很有耐心。' WHERE `ID` = 1650267 AND `CompletionText` = 'The Void is still waiting for you. It is... patient.';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650267 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650267, 'zhCN', '虚空还在等你。它……很有耐心。');

-- quest_request_items: 1 field(s) on key {'ID': '1650268'}
UPDATE `quest_request_items` SET `CompletionText` = '你还站着干嘛？赛道不会自己烧起来。快上车！' WHERE `ID` = 1650268 AND `CompletionText` = 'What are you standing around for? The track won\'t burn itself. Get in the kart!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650268 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650268, 'zhCN', '你还站着干嘛？赛道不会自己烧起来。快上车！');

-- quest_request_items: 1 field(s) on key {'ID': '1650269'}
UPDATE `quest_request_items` SET `CompletionText` = '还在？那些鸭子不会自己拔毛。快上炮！' WHERE `ID` = 1650269 AND `CompletionText` = 'Still here? Those ducks won\'t pluck themselves. Get in a cannon!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650269 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650269, 'zhCN', '还在？那些鸭子不会自己拔毛。快上炮！');

-- quest_request_items: 1 field(s) on key {'ID': '1650270'}
UPDATE `quest_request_items` SET `CompletionText` = '已经回来了？你的腿还没开始抖呢。穿上装备，往上爬！' WHERE `ID` = 1650270 AND `CompletionText` = 'Back already? Those legs aren\'t shaking yet. Suit up and climb!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650270 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650270, 'zhCN', '已经回来了？你的腿还没开始抖呢。穿上装备，往上爬！');

-- quest_request_items: 1 field(s) on key {'ID': '1650273'}
UPDATE `quest_request_items` SET `CompletionText` = '还在？小家伙们在帐篷里等着，它们饿了。快去吧！' WHERE `ID` = 1650273 AND `CompletionText` = 'Still here? The little ones are waiting in the tent, and they are hungry. Off you go!';
DELETE FROM `quest_request_items_locale` WHERE `ID` = 1650273 AND `locale` = 'zhCN';
INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`) VALUES (1650273, 'zhCN', '还在？小家伙们在帐篷里等着，它们饿了。快去吧！');

-- spell_dbc: 2 field(s) on key {'ID': '255766'}
UPDATE `spell_dbc` SET `Description_Lang_zhCN` = '种下一颗黎明岛原生植物的种子。', `Description_Lang_Mask` = `Description_Lang_Mask` | 16 WHERE `ID` = 255766 AND `Description_Lang_enUS` = 'Plant a seed of a native plant from Dawnrise Island.';
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '种植种子', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 255766 AND `Name_Lang_enUS` = 'Planting seed';

-- spell_dbc: 1 field(s) on key {'ID': '9997790'}
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '酒桶燃料', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 9997790 AND `Name_Lang_enUS` = 'Barrel Fuel';

-- spell_dbc: 1 field(s) on key {'ID': '9997791'}
UPDATE `spell_dbc` SET `Name_Lang_zhCN` = '黏稠药剂', `Name_Lang_Mask` = `Name_Lang_Mask` | 16 WHERE `ID` = 9997791 AND `Name_Lang_enUS` = 'Sticky Brew';

-- coa_client_spell_description: 1 field(s) on key {'ID': '804883'}
UPDATE `coa_client_spell_description` SET `Description` = '|cffff9933生成 2 点恶魔之火|r\r\n召唤 $?s706754[${$805966s1+$706754s1}][$805966s1] 只 |cffffffff地狱火小鬼$?s706754[s][]|r 在 $805966d 内协助你战斗，并产生 $/10;S3 点怒气。\r\n\r\n|cffffffff地狱火小鬼|r 造成的威胁转移给你。' WHERE `ID` = 804883 AND `Description` = '|cffff9933Generates 2 Demonfire|r\r\nBeckon $?s706754[${$805966s1+$706754s1}][$805966s1] |cffffffffHellfire Imp$?s706754[s][]|r to aid you in battle for $805966d and generate $/10;S3 Rage.\r\n\r\nThreat generated by |cffffffffHellfire Imps|r is transferred to you.';

-- coa_client_spell_description: 1 field(s) on key `ID` IN (500456, 500457, 500458, 500459)
UPDATE `coa_client_spell_description` SET `ToolTip` = '每 $t1 秒造成 ${$w1} 点暗影伤害。' WHERE `ID` IN (500456, 500457, 500458, 500459) AND `ToolTip` = 'Dealing ${$w1} Shadow damage every $t1 sec.';

COMMIT;
