CREATE TABLE IF NOT EXISTS `coa_anticheat_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `account` int unsigned NOT NULL DEFAULT 0,
  `guid` int unsigned NOT NULL DEFAULT 0,
  `name` varchar(32) NOT NULL DEFAULT '',
  `detection` varchar(32) NOT NULL DEFAULT '',
  `action` varchar(16) NOT NULL DEFAULT 'log',
  `score` double NOT NULL DEFAULT 0,
  `detail` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `idx_coa_anticheat_log_account` (`account`, `detection`, `date`),
  KEY `idx_coa_anticheat_log_date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
