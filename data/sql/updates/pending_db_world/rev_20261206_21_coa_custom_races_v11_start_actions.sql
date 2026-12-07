-- CoA custom races, All custom race V1.1: start actions missing from the existing
-- rev_20261204_10..13_coa_custom_races_start_p1..p4.sql. Additive only: no existing action row changes.
--
-- Source: the 13 single-race packages of All custom race V1.1. Repeatable: the DELETE uses the same
-- (race, class, button, type) keys the INSERT writes.

START TRANSACTION;

-- playercreateinfo_action: 15 row(s)
DELETE FROM `playercreateinfo_action` WHERE (`race`, `class`, `button`, `type`) IN ((20, 1, 74, 0), (20, 3, 0, 0), (20, 3, 1, 0), (20, 3, 2, 0), (20, 3, 3, 0), (20, 4, 4, 0), (20, 6, 10, 0), (20, 9, 2, 0), (29, 1, 82, 0), (29, 4, 10, 0), (29, 6, 11, 0), (29, 8, 0, 0), (29, 8, 1, 0), (29, 8, 9, 0), (29, 9, 9, 0));
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(20, 1, 74, 20572, 0),
(20, 3, 0, 6603, 0),
(20, 3, 1, 2973, 0),
(20, 3, 2, 75, 0),
(20, 3, 3, 20572, 0),
(20, 4, 4, 20572, 0),
(20, 6, 10, 20572, 0),
(20, 9, 2, 33702, 0),
(29, 1, 82, 59752, 0),
(29, 4, 10, 59752, 0),
(29, 6, 11, 59752, 0),
(29, 8, 0, 133, 0),
(29, 8, 1, 168, 0),
(29, 8, 9, 59752, 0),
(29, 9, 9, 59752, 0);

COMMIT;
