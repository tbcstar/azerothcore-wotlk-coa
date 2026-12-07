-- CoA custom races, All custom race V1.1: start actions where V1.1 points at the CoA spell twin
-- (1100000 + stock id, e.g. 59752 Will of the Forsaken -> 1159752) while the existing start_p* files
-- still use the stock id. One row per (race, class, button, type) key is replaced.
--
-- OPT-IN: delete this file if the stock ids should stay. Repeated runs are harmless either way.
--
-- -- change: race 20 class 1 button 82: 59752 -> 1159752
-- change: race 20 class 4 button 10: 59752 -> 1159752
-- change: race 20 class 8 button 0: 133 -> 1100133
-- change: race 20 class 8 button 1: 168 -> 1100168
-- change: race 20 class 8 button 9: 59752 -> 1159752
-- change: race 20 class 9 button 9: 59752 -> 1159752
-- change: race 29 class 1 button 74: 20572 -> 1120572
-- change: race 29 class 3 button 1: 2973 -> 1102973
-- change: race 29 class 3 button 3: 20572 -> 1120572
-- change: race 29 class 4 button 4: 20572 -> 1120572
-- change: race 29 class 9 button 2: 33702 -> 1133702
-- change: race 48 class 1 button 73: 78 -> 1100078
-- change: race 48 class 1 button 82: 59752 -> 1159752
-- change: race 48 class 2 button 1: 21084 -> 1121084
-- change: race 48 class 2 button 2: 635 -> 1100635
-- change: race 48 class 2 button 9: 59752 -> 1159752
-- change: race 48 class 4 button 1: 1752 -> 1101752
-- change: race 48 class 4 button 2: 2098 -> 1102098
-- change: race 48 class 4 button 10: 59752 -> 1159752
-- change: race 48 class 5 button 0: 585 -> 1100585
-- change: race 48 class 5 button 1: 2050 -> 1102050
-- change: race 48 class 5 button 9: 59752 -> 1159752
-- change: race 48 class 8 button 0: 133 -> 1100133
-- change: race 48 class 8 button 1: 168 -> 1100168
-- change: race 48 class 8 button 9: 59752 -> 1159752
-- change: race 48 class 9 button 0: 686 -> 1100686
-- change: race 48 class 9 button 1: 687 -> 1100687
-- change: race 48 class 9 button 9: 59752 -> 1159752
-- change: race 49 class 1 button 73: 78 -> 1100078
-- change: race 49 class 1 button 74: 20572 -> 1120572
-- change: race 49 class 3 button 1: 2973 -> 1102973
-- change: race 49 class 3 button 3: 20572 -> 1120572
-- change: race 49 class 4 button 1: 1752 -> 1101752
-- change: race 49 class 4 button 2: 2098 -> 1102098
-- change: race 49 class 4 button 4: 20572 -> 1120572
-- change: race 49 class 7 button 1: 403 -> 1100403
-- change: race 49 class 7 button 2: 331 -> 1100331
-- change: race 49 class 7 button 3: 33697 -> 1133697
-- change: race 49 class 9 button 0: 686 -> 1100686
-- change: race 49 class 9 button 1: 687 -> 1100687
-- change: race 49 class 9 button 2: 33702 -> 1133702
-- change: race 59 class 1 button 73: 78 -> 1100078
-- change: race 59 class 1 button 82: 59752 -> 1159752
-- change: race 59 class 2 button 1: 21084 -> 1121084
-- change: race 59 class 2 button 2: 635 -> 1100635
-- change: race 59 class 2 button 9: 59752 -> 1159752
-- change: race 59 class 4 button 1: 1752 -> 1101752
-- change: race 59 class 4 button 2: 2098 -> 1102098
-- change: race 59 class 4 button 10: 59752 -> 1159752
-- change: race 59 class 5 button 0: 585 -> 1100585
-- change: race 59 class 5 button 1: 2050 -> 1102050
-- change: race 59 class 5 button 9: 59752 -> 1159752
-- change: race 59 class 8 button 0: 133 -> 1100133
-- change: race 59 class 8 button 1: 168 -> 1100168
-- change: race 59 class 8 button 9: 59752 -> 1159752
-- change: race 59 class 9 button 0: 686 -> 1100686
-- change: race 59 class 9 button 1: 687 -> 1100687
-- change: race 59 class 9 button 9: 59752 -> 1159752
-- change: race 62 class 1 button 73: 78 -> 1100078
-- change: race 62 class 1 button 82: 59752 -> 1159752
-- change: race 62 class 2 button 1: 21084 -> 1121084
-- change: race 62 class 2 button 2: 635 -> 1100635
-- change: race 62 class 2 button 9: 59752 -> 1159752
-- change: race 62 class 4 button 1: 1752 -> 1101752
-- change: race 62 class 4 button 2: 2098 -> 1102098
-- change: race 62 class 4 button 10: 59752 -> 1159752
-- change: race 62 class 5 button 0: 585 -> 1100585
-- change: race 62 class 5 button 1: 2050 -> 1102050
-- change: race 62 class 5 button 9: 59752 -> 1159752
-- change: race 62 class 8 button 0: 133 -> 1100133
-- change: race 62 class 8 button 1: 168 -> 1100168
-- change: race 62 class 8 button 9: 59752 -> 1159752
-- change: race 62 class 9 button 0: 686 -> 1100686
-- change: race 62 class 9 button 1: 687 -> 1100687
-- change: race 62 class 9 button 9: 59752 -> 1159752
-- change: race 63 class 1 button 73: 78 -> 1100078
-- change: race 63 class 1 button 74: 20572 -> 1120572
-- change: race 63 class 3 button 1: 2973 -> 1102973
-- change: race 63 class 3 button 3: 20572 -> 1120572
-- change: race 63 class 4 button 1: 1752 -> 1101752
-- change: race 63 class 4 button 2: 2098 -> 1102098
-- change: race 63 class 4 button 4: 20572 -> 1120572
-- change: race 63 class 7 button 1: 403 -> 1100403
-- change: race 63 class 7 button 2: 331 -> 1100331
-- change: race 63 class 7 button 3: 33697 -> 1133697
-- change: race 63 class 9 button 0: 686 -> 1100686
-- change: race 63 class 9 button 1: 687 -> 1100687
-- change: race 63 class 9 button 2: 33702 -> 1133702
-- change: race 66 class 1 button 73: 78 -> 1100078
-- change: race 66 class 1 button 74: 20572 -> 1120572
-- change: race 66 class 3 button 1: 2973 -> 1102973
-- change: race 66 class 3 button 3: 20572 -> 1120572
-- change: race 66 class 4 button 1: 1752 -> 1101752
-- change: race 66 class 4 button 2: 2098 -> 1102098
-- change: race 66 class 4 button 4: 20572 -> 1120572
-- change: race 66 class 7 button 1: 403 -> 1100403
-- change: race 66 class 7 button 2: 331 -> 1100331
-- change: race 66 class 7 button 3: 33697 -> 1133697
-- change: race 66 class 9 button 0: 686 -> 1100686
-- change: race 66 class 9 button 1: 687 -> 1100687
-- change: race 66 class 9 button 2: 33702 -> 1133702
-- change: race 67 class 1 button 73: 78 -> 1100078
-- change: race 67 class 1 button 82: 59752 -> 1159752
-- change: race 67 class 2 button 1: 21084 -> 1121084
-- change: race 67 class 2 button 2: 635 -> 1100635
-- change: race 67 class 2 button 9: 59752 -> 1159752
-- change: race 67 class 4 button 1: 1752 -> 1101752
-- change: race 67 class 4 button 2: 2098 -> 1102098
-- change: race 67 class 4 button 10: 59752 -> 1159752
-- change: race 67 class 5 button 0: 585 -> 1100585
-- change: race 67 class 5 button 1: 2050 -> 1102050
-- change: race 67 class 5 button 9: 59752 -> 1159752
-- change: race 67 class 8 button 0: 133 -> 1100133
-- change: race 67 class 8 button 1: 168 -> 1100168
-- change: race 67 class 8 button 9: 59752 -> 1159752
-- change: race 67 class 9 button 0: 686 -> 1100686
-- change: race 67 class 9 button 1: 687 -> 1100687
-- change: race 67 class 9 button 9: 59752 -> 1159752
-- change: race 74 class 1 button 73: 78 -> 1100078
-- change: race 74 class 1 button 74: 20572 -> 1120572
-- change: race 74 class 3 button 1: 2973 -> 1102973
-- change: race 74 class 3 button 3: 20572 -> 1120572
-- change: race 74 class 4 button 1: 1752 -> 1101752
-- change: race 74 class 4 button 2: 2098 -> 1102098
-- change: race 74 class 4 button 4: 20572 -> 1120572
-- change: race 74 class 7 button 1: 403 -> 1100403
-- change: race 74 class 7 button 2: 331 -> 1100331
-- change: race 74 class 7 button 3: 33697 -> 1133697
-- change: race 74 class 9 button 0: 686 -> 1100686
-- change: race 74 class 9 button 1: 687 -> 1100687
-- change: race 74 class 9 button 2: 33702 -> 1133702
-- change: race 105 class 1 button 73: 78 -> 1100078
-- change: race 105 class 1 button 74: 20572 -> 1120572
-- change: race 105 class 3 button 1: 2973 -> 1102973
-- change: race 105 class 3 button 3: 20572 -> 1120572
-- change: race 105 class 4 button 1: 1752 -> 1101752
-- change: race 105 class 4 button 2: 2098 -> 1102098
-- change: race 105 class 4 button 4: 20572 -> 1120572
-- change: race 105 class 7 button 1: 403 -> 1100403
-- change: race 105 class 7 button 2: 331 -> 1100331
-- change: race 105 class 7 button 3: 33697 -> 1133697
-- change: race 105 class 9 button 0: 686 -> 1100686
-- change: race 105 class 9 button 1: 687 -> 1100687
-- change: race 105 class 9 button 2: 33702 -> 1133702

START TRANSACTION;

-- playercreateinfo_action: 144 row(s)
DELETE FROM `playercreateinfo_action` WHERE (`race`, `class`, `button`, `type`) IN ((20, 1, 82, 0), (20, 4, 10, 0), (20, 8, 0, 0), (20, 8, 1, 0), (20, 8, 9, 0), (20, 9, 9, 0), (29, 1, 74, 0), (29, 3, 1, 0), (29, 3, 3, 0), (29, 4, 4, 0), (29, 9, 2, 0), (48, 1, 73, 0), (48, 1, 82, 0), (48, 2, 1, 0), (48, 2, 2, 0), (48, 2, 9, 0), (48, 4, 1, 0), (48, 4, 2, 0), (48, 4, 10, 0), (48, 5, 0, 0), (48, 5, 1, 0), (48, 5, 9, 0), (48, 8, 0, 0), (48, 8, 1, 0), (48, 8, 9, 0), (48, 9, 0, 0), (48, 9, 1, 0), (48, 9, 9, 0), (49, 1, 73, 0), (49, 1, 74, 0), (49, 3, 1, 0), (49, 3, 3, 0), (49, 4, 1, 0), (49, 4, 2, 0), (49, 4, 4, 0), (49, 7, 1, 0), (49, 7, 2, 0), (49, 7, 3, 0), (49, 9, 0, 0), (49, 9, 1, 0), (49, 9, 2, 0), (59, 1, 73, 0), (59, 1, 82, 0), (59, 2, 1, 0), (59, 2, 2, 0), (59, 2, 9, 0), (59, 4, 1, 0), (59, 4, 2, 0), (59, 4, 10, 0), (59, 5, 0, 0), (59, 5, 1, 0), (59, 5, 9, 0), (59, 8, 0, 0), (59, 8, 1, 0), (59, 8, 9, 0), (59, 9, 0, 0), (59, 9, 1, 0), (59, 9, 9, 0), (62, 1, 73, 0), (62, 1, 82, 0), (62, 2, 1, 0), (62, 2, 2, 0), (62, 2, 9, 0), (62, 4, 1, 0), (62, 4, 2, 0), (62, 4, 10, 0), (62, 5, 0, 0), (62, 5, 1, 0), (62, 5, 9, 0), (62, 8, 0, 0), (62, 8, 1, 0), (62, 8, 9, 0), (62, 9, 0, 0), (62, 9, 1, 0), (62, 9, 9, 0), (63, 1, 73, 0), (63, 1, 74, 0), (63, 3, 1, 0), (63, 3, 3, 0), (63, 4, 1, 0), (63, 4, 2, 0), (63, 4, 4, 0), (63, 7, 1, 0), (63, 7, 2, 0), (63, 7, 3, 0), (63, 9, 0, 0), (63, 9, 1, 0), (63, 9, 2, 0), (66, 1, 73, 0), (66, 1, 74, 0), (66, 3, 1, 0), (66, 3, 3, 0), (66, 4, 1, 0), (66, 4, 2, 0), (66, 4, 4, 0), (66, 7, 1, 0), (66, 7, 2, 0), (66, 7, 3, 0), (66, 9, 0, 0), (66, 9, 1, 0), (66, 9, 2, 0), (67, 1, 73, 0), (67, 1, 82, 0), (67, 2, 1, 0), (67, 2, 2, 0), (67, 2, 9, 0), (67, 4, 1, 0), (67, 4, 2, 0), (67, 4, 10, 0), (67, 5, 0, 0), (67, 5, 1, 0), (67, 5, 9, 0), (67, 8, 0, 0), (67, 8, 1, 0), (67, 8, 9, 0), (67, 9, 0, 0), (67, 9, 1, 0), (67, 9, 9, 0), (74, 1, 73, 0), (74, 1, 74, 0), (74, 3, 1, 0), (74, 3, 3, 0), (74, 4, 1, 0), (74, 4, 2, 0), (74, 4, 4, 0), (74, 7, 1, 0), (74, 7, 2, 0), (74, 7, 3, 0), (74, 9, 0, 0), (74, 9, 1, 0), (74, 9, 2, 0), (105, 1, 73, 0), (105, 1, 74, 0), (105, 3, 1, 0), (105, 3, 3, 0), (105, 4, 1, 0), (105, 4, 2, 0), (105, 4, 4, 0), (105, 7, 1, 0), (105, 7, 2, 0), (105, 7, 3, 0), (105, 9, 0, 0), (105, 9, 1, 0), (105, 9, 2, 0));
INSERT INTO `playercreateinfo_action` (`race`, `class`, `button`, `action`, `type`) VALUES
(20, 1, 82, 1159752, 0),
(20, 4, 10, 1159752, 0),
(20, 8, 0, 1100133, 0),
(20, 8, 1, 1100168, 0),
(20, 8, 9, 1159752, 0),
(20, 9, 9, 1159752, 0),
(29, 1, 74, 1120572, 0),
(29, 3, 1, 1102973, 0),
(29, 3, 3, 1120572, 0),
(29, 4, 4, 1120572, 0),
(29, 9, 2, 1133702, 0),
(48, 1, 73, 1100078, 0),
(48, 1, 82, 1159752, 0),
(48, 2, 1, 1121084, 0),
(48, 2, 2, 1100635, 0),
(48, 2, 9, 1159752, 0),
(48, 4, 1, 1101752, 0),
(48, 4, 2, 1102098, 0),
(48, 4, 10, 1159752, 0),
(48, 5, 0, 1100585, 0),
(48, 5, 1, 1102050, 0),
(48, 5, 9, 1159752, 0),
(48, 8, 0, 1100133, 0),
(48, 8, 1, 1100168, 0),
(48, 8, 9, 1159752, 0),
(48, 9, 0, 1100686, 0),
(48, 9, 1, 1100687, 0),
(48, 9, 9, 1159752, 0),
(49, 1, 73, 1100078, 0),
(49, 1, 74, 1120572, 0),
(49, 3, 1, 1102973, 0),
(49, 3, 3, 1120572, 0),
(49, 4, 1, 1101752, 0),
(49, 4, 2, 1102098, 0),
(49, 4, 4, 1120572, 0),
(49, 7, 1, 1100403, 0),
(49, 7, 2, 1100331, 0),
(49, 7, 3, 1133697, 0),
(49, 9, 0, 1100686, 0),
(49, 9, 1, 1100687, 0),
(49, 9, 2, 1133702, 0),
(59, 1, 73, 1100078, 0),
(59, 1, 82, 1159752, 0),
(59, 2, 1, 1121084, 0),
(59, 2, 2, 1100635, 0),
(59, 2, 9, 1159752, 0),
(59, 4, 1, 1101752, 0),
(59, 4, 2, 1102098, 0),
(59, 4, 10, 1159752, 0),
(59, 5, 0, 1100585, 0),
(59, 5, 1, 1102050, 0),
(59, 5, 9, 1159752, 0),
(59, 8, 0, 1100133, 0),
(59, 8, 1, 1100168, 0),
(59, 8, 9, 1159752, 0),
(59, 9, 0, 1100686, 0),
(59, 9, 1, 1100687, 0),
(59, 9, 9, 1159752, 0),
(62, 1, 73, 1100078, 0),
(62, 1, 82, 1159752, 0),
(62, 2, 1, 1121084, 0),
(62, 2, 2, 1100635, 0),
(62, 2, 9, 1159752, 0),
(62, 4, 1, 1101752, 0),
(62, 4, 2, 1102098, 0),
(62, 4, 10, 1159752, 0),
(62, 5, 0, 1100585, 0),
(62, 5, 1, 1102050, 0),
(62, 5, 9, 1159752, 0),
(62, 8, 0, 1100133, 0),
(62, 8, 1, 1100168, 0),
(62, 8, 9, 1159752, 0),
(62, 9, 0, 1100686, 0),
(62, 9, 1, 1100687, 0),
(62, 9, 9, 1159752, 0),
(63, 1, 73, 1100078, 0),
(63, 1, 74, 1120572, 0),
(63, 3, 1, 1102973, 0),
(63, 3, 3, 1120572, 0),
(63, 4, 1, 1101752, 0),
(63, 4, 2, 1102098, 0),
(63, 4, 4, 1120572, 0),
(63, 7, 1, 1100403, 0),
(63, 7, 2, 1100331, 0),
(63, 7, 3, 1133697, 0),
(63, 9, 0, 1100686, 0),
(63, 9, 1, 1100687, 0),
(63, 9, 2, 1133702, 0),
(66, 1, 73, 1100078, 0),
(66, 1, 74, 1120572, 0),
(66, 3, 1, 1102973, 0),
(66, 3, 3, 1120572, 0),
(66, 4, 1, 1101752, 0),
(66, 4, 2, 1102098, 0),
(66, 4, 4, 1120572, 0),
(66, 7, 1, 1100403, 0),
(66, 7, 2, 1100331, 0),
(66, 7, 3, 1133697, 0),
(66, 9, 0, 1100686, 0),
(66, 9, 1, 1100687, 0),
(66, 9, 2, 1133702, 0),
(67, 1, 73, 1100078, 0),
(67, 1, 82, 1159752, 0),
(67, 2, 1, 1121084, 0),
(67, 2, 2, 1100635, 0),
(67, 2, 9, 1159752, 0),
(67, 4, 1, 1101752, 0),
(67, 4, 2, 1102098, 0),
(67, 4, 10, 1159752, 0),
(67, 5, 0, 1100585, 0),
(67, 5, 1, 1102050, 0),
(67, 5, 9, 1159752, 0),
(67, 8, 0, 1100133, 0),
(67, 8, 1, 1100168, 0),
(67, 8, 9, 1159752, 0),
(67, 9, 0, 1100686, 0),
(67, 9, 1, 1100687, 0),
(67, 9, 9, 1159752, 0),
(74, 1, 73, 1100078, 0),
(74, 1, 74, 1120572, 0),
(74, 3, 1, 1102973, 0),
(74, 3, 3, 1120572, 0),
(74, 4, 1, 1101752, 0),
(74, 4, 2, 1102098, 0),
(74, 4, 4, 1120572, 0),
(74, 7, 1, 1100403, 0),
(74, 7, 2, 1100331, 0),
(74, 7, 3, 1133697, 0),
(74, 9, 0, 1100686, 0),
(74, 9, 1, 1100687, 0),
(74, 9, 2, 1133702, 0),
(105, 1, 73, 1100078, 0),
(105, 1, 74, 1120572, 0),
(105, 3, 1, 1102973, 0),
(105, 3, 3, 1120572, 0),
(105, 4, 1, 1101752, 0),
(105, 4, 2, 1102098, 0),
(105, 4, 4, 1120572, 0),
(105, 7, 1, 1100403, 0),
(105, 7, 2, 1100331, 0),
(105, 7, 3, 1133697, 0),
(105, 9, 0, 1100686, 0),
(105, 9, 1, 1100687, 0),
(105, 9, 2, 1133702, 0);

COMMIT;
