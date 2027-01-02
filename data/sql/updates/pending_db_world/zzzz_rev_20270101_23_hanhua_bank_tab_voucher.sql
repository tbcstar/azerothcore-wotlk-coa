-- Simplified Chinese for the bank tab voucher item descriptions added by the 2026-12-31 upstream merge
-- (#17187: bank tab vouchers now require the Personal/Realm Bank in the Vanity collection).
-- The upstream pending file zzzz_rev_20270101_03_bank_tab_voucher_needs_collection.sql keeps its English
-- text untouched; this file runs after it and guards on the English source it replaces, and the zhCN
-- locale rows are fully rewritten, so reruns are no-ops.

START TRANSACTION;

UPDATE `item_template` SET `description` = '需要你的幻化收藏中拥有服务器银行。' WHERE `entry` = 1180485 AND `description` = 'Requires the Realm Bank in your Vanity collection.';

UPDATE `item_template` SET `description` = '需要你的外观收藏中拥有个人银行。' WHERE `entry` IN (110002, 134986) AND `description` = 'Requires a Personal Bank in your Vanity collection.';

DELETE FROM `item_template_locale` WHERE `ID` = 1180485 AND `locale` = 'zhCN';

INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`, `VerifiedBuild`) VALUES (1180485, 'zhCN', '国度银行分栏凭证', '需要你的幻化收藏中拥有服务器银行。', 0);

DELETE FROM `item_template_locale` WHERE `ID` = 110002 AND `locale` = 'zhCN';

INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`, `VerifiedBuild`) VALUES (110002, 'zhCN', '个人银行页凭证', '需要你的外观收藏中拥有个人银行。', 0);

DELETE FROM `item_template_locale` WHERE `ID` = 134986 AND `locale` = 'zhCN';

INSERT INTO `item_template_locale` (`ID`, `locale`, `Name`, `Description`, `VerifiedBuild`) VALUES (134986, 'zhCN', '个人银行页凭证', '需要你的外观收藏中拥有个人银行。', 0);

COMMIT;
