-- CoA Custom races: appearance storage shared with the 64-bit client.
--
-- character_retail_look / character_form_look hold the 132-byte RetailLookWire payload
-- (version, race, sex, count, 64 x u16 choice ids); character_body_shape holds the 49-byte
-- BodyShapeWire payload (version + 48 signed slots). characters.extraAppearance keeps the
-- packed Esteria appearance bytes. See src/server/shared/RetailLookWire.h and
-- src/server/shared/BodyShapeWire.h.

CREATE TABLE IF NOT EXISTS `character_retail_look` (
  `guid` int unsigned NOT NULL,
  `data` binary(132) NOT NULL,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `character_form_look` (
  `guid` int unsigned NOT NULL,
  `data` binary(132) NOT NULL,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `character_body_shape` (
  `guid` int unsigned NOT NULL,
  `data` binary(49) NOT NULL,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

ALTER TABLE `characters` ADD COLUMN `extraAppearance` bigint unsigned NOT NULL DEFAULT 0;
