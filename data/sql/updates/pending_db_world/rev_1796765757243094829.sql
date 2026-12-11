--
DELETE FROM `acore_string` WHERE `entry` IN (35481, 35482);
INSERT INTO `acore_string` (`entry`, `content_default`) VALUES
(35481, 'Nobody'),
(35482, 'Unknown');

DELETE FROM `acore_string_locale` WHERE `entry` IN (35481, 35482);
INSERT INTO `acore_string_locale` (`entry`, `locale`, `content`) VALUES
(35481, 'koKR', '없음'),
(35481, 'frFR', 'Personne'),
(35481, 'deDE', 'Niemand'),
(35481, 'zhCN', '无'),
(35481, 'zhTW', '無'),
(35481, 'esES', 'Nadie'),
(35481, 'esMX', 'Nadie'),
(35481, 'ruRU', 'Никто'),
(35482, 'koKR', '알 수 없음'),
(35482, 'frFR', 'Inconnu'),
(35482, 'deDE', 'Unbekannt'),
(35482, 'zhCN', '未知'),
(35482, 'zhTW', '未知'),
(35482, 'esES', 'Desconocido'),
(35482, 'esMX', 'Desconocido'),
(35482, 'ruRU', 'Неизвестно');
