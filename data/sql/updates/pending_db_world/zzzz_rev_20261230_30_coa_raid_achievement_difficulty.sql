-- CoA multi-difficulty raid boss kill achievements need an explicit difficulty condition on every kill criterion.
-- zzzz_rev_20261229_20_achievement_criteria_data_backfill.sql added type 0 (NONE) rows for the kill-creature
-- criteria below. Type 0 always passes, so a kill on any difficulty advanced every difficulty tier (for example
-- Heroic: Ragnaros, criterion 30807, also completed Ascended: Ragnaros and the Ascended: The Molten Core meta).
-- The scripts in src/server/coa/AscensionAchievementConditions.cpp check GetSpawnMode() exactly:
-- achievement_coa_difficulty_normal = 0, heroic = 1, mythic = 2, ascended = 3. Ascended (10 Player),
-- Ascended (25 Player) and the single Ascended achievements all use achievement_coa_difficulty_ascended.
-- This mirrors the Zul'Gurub precedent in rev_20261025_91_zul_gurub_achievement_difficulty.sql.
-- Scope: kill-creature criteria (Achievement_Criteria.type = 0) of the CoA multi-difficulty raid boss
-- achievements on the 20 raid maps below; Realm First!, Nightmare Mode, legacy "kills (...)" and "Old - ..."
-- achievements are intentionally untouched. Total: 720 criteria, 708 achievements, 20 raids.
DELETE FROM `achievement_criteria_data` WHERE `criteria_id` IN (
    30935, 65401, 30936, 65402, 62648, 65410, 30937, 30938, 62649, 65403, 65404, 65411, 8226, 8227, 8228, 8229,
    8230, 8231, 8232, 8233, 8234, 8235, 8236, 8237, 8238, 8239, 8240, 8241, 8242, 8243, 8244, 8245,
    8246, 8247, 8248, 8249, 8250, 8251, 715, 30790, 30791, 30792, 30793, 30794, 30795, 30796, 30797, 30798,
    716, 30799, 30800, 30801, 30802, 30803, 30804, 30805, 30806, 30807, 719, 62519, 62520, 62521, 62522, 62523,
    62524, 62525, 62526, 62527, 717, 718, 720, 30808, 30809, 30810, 30811, 30812, 30813, 30814, 30815, 30816,
    30817, 30818, 30819, 30820, 30821, 30822, 30823, 30824, 30825, 130808, 130809, 130810, 130811, 130812, 130813, 130814,
    130815, 130816, 30951, 30952, 30953, 30954, 30956, 30957, 30958, 30959, 62672, 62673, 62674, 62675, 30961, 30962,
    30963, 30964, 30966, 30967, 30968, 30969, 130961, 130962, 130963, 130964, 32845, 32846, 32847, 32848, 32849, 32925,
    32850, 32851, 32852, 32853, 32854, 32926, 64566, 64567, 64568, 64569, 64570, 64638, 32855, 32856, 32857, 32858,
    32859, 32860, 32861, 32862, 32863, 32864, 32927, 32928, 132855, 132856, 132857, 132858, 132859, 132927, 32950, 32951,
    32952, 32953, 32954, 32955, 32956, 32957, 32958, 32959, 32960, 32961, 32962, 32963, 32964, 32965, 32966, 32967,
    64679, 64680, 64681, 64682, 64683, 64684, 64685, 64686, 64687, 32968, 32969, 32970, 32971, 32972, 32973, 32974,
    32975, 32976, 32977, 32978, 32979, 32980, 32981, 32982, 32983, 32984, 32985, 132968, 132969, 132970, 132971, 132972,
    132973, 132974, 132975, 132976, 24901, 24902, 24903, 24904, 24905, 24906, 24907, 24908, 25001, 25002, 25003, 25004,
    25005, 25006, 25007, 25008, 56812, 56813, 56814, 56815, 56816, 56817, 56818, 56819, 25101, 25102, 25103, 25104,
    25105, 25106, 25107, 25108, 25201, 25202, 25203, 25204, 25205, 25206, 25207, 25208, 125101, 125102, 125103, 125104,
    125105, 125106, 125107, 125108, 33422, 33423, 33424, 33425, 33426, 33427, 33428, 33429, 33430, 33431, 33432, 33433,
    33434, 33435, 33436, 33437, 33438, 33439, 33440, 33441, 33442, 33443, 33444, 33445, 33446, 33447, 33448, 33449,
    33450, 33451, 65163, 65164, 65165, 65166, 65167, 65168, 65169, 65170, 65171, 65172, 65173, 65174, 65175, 65176,
    65177, 33452, 33453, 33454, 33455, 33456, 33457, 33458, 33459, 33460, 33461, 33462, 33463, 33464, 33465, 33466,
    33467, 33468, 33469, 33470, 33471, 33472, 33473, 33474, 33475, 33476, 33477, 33478, 33479, 33480, 33481, 133452,
    133453, 133454, 133455, 133456, 133457, 133458, 133459, 133460, 133461, 133462, 133463, 133464, 133465, 133466, 24932, 24933,
    24934, 24935, 24936, 34056, 25032, 25033, 25034, 25035, 25036, 34057, 34058, 56843, 56844, 56845, 56846, 56847,
    25132, 25133, 25134, 25135, 25136, 25232, 25233, 25234, 25235, 25236, 34059, 125132, 125133, 125134, 125135, 125136,
    2934, 2938, 2942, 2946, 2950, 2954, 2958, 2962, 2966, 2970, 2974, 2978, 2982, 2986, 2990, 2935,
    2939, 2943, 2947, 2951, 2955, 2959, 2963, 2967, 2971, 2975, 2979, 2983, 2987, 2991, 2936, 2940,
    2944, 2948, 2952, 2956, 2960, 2964, 2968, 2972, 2976, 2980, 2984, 2988, 2992, 2937, 2941, 2945,
    2949, 2953, 2957, 2961, 2965, 2969, 2973, 2977, 2981, 2985, 2989, 2993, 8161, 8162, 8163, 8164,
    8165, 8166, 8167, 8168, 8169, 8170, 8171, 8172, 8173, 8174, 8175, 8176, 8177, 8178, 8179, 8180,
    8181, 8182, 8183, 8184, 8185, 8186, 8187, 8188, 8189, 8190, 24921, 25021, 56832, 25121, 25221, 125121,
    24922, 24923, 24924, 24925, 24926, 24927, 25022, 25023, 25024, 25025, 25026, 25027, 56833, 56834, 56835, 56836,
    56837, 56838, 25122, 25123, 25124, 25125, 25126, 25127, 25222, 25223, 25224, 25225, 25226, 25227, 125122, 125123,
    125124, 125125, 125126, 125127, 24928, 24929, 24930, 24931, 25028, 25029, 25030, 25031, 56839, 56840, 56841, 56842,
    25128, 25129, 25130, 25131, 25228, 25229, 25230, 25231, 125128, 125129, 125130, 125131, 24937, 24938, 24939, 24940,
    24941, 24942, 24943, 24945, 24948, 25037, 25038, 25039, 25040, 25041, 25042, 25043, 25045, 25048, 56848, 56849,
    56850, 56851, 56852, 56853, 56854, 56856, 56859, 25137, 25138, 25139, 25140, 25141, 25143, 25148, 25237, 25238,
    25239, 25240, 25241, 25243, 25248, 125137, 125138, 125139, 125140, 125141, 125142, 125143, 125145, 125148, 24915, 24920,
    25015, 25020, 56826, 56831, 25115, 25120, 25215, 25220, 125115, 125120, 24909, 24910, 24911, 24912, 24913, 24914,
    25009, 25010, 25011, 25012, 25013, 25014, 56820, 56821, 56822, 56823, 56824, 56825, 25109, 25110, 25111, 25112,
    25113, 25114, 25209, 25210, 25211, 25212, 25213, 25214, 125109, 125110, 125111, 125112, 125113, 125114, 24949, 24951,
    24952, 24953, 24954, 24955, 24956, 25049, 25051, 25052, 25053, 25054, 25055, 25056, 56860, 56862, 56863, 56864,
    56865, 56866, 56867, 25149, 25151, 25152, 25153, 25154, 25155, 25156, 25249, 25251, 25252, 25253, 25254, 25255,
    25256, 125149, 125151, 125152, 125153, 125154, 125155, 125156, 34241, 34245, 34265, 34273, 34249, 34242, 34246, 34266,
    34274, 34250, 34243, 34247, 34267, 34275, 34251, 34244, 34248, 34268, 34276, 34252, 34253, 34254, 34200, 34201,
    34202, 34203, 34204, 34205, 106384, 110338, 111478, 112827, 206384, 210338, 211478, 212827, 306384, 310338, 311478, 312827
) AND `type` IN (0, 11);
INSERT INTO `achievement_criteria_data` (`criteria_id`, `type`, `value1`, `value2`, `ScriptName`) VALUES
-- Onyxia's Lair (map 249)
-- Onyxia (Classic) (achievement 9294)
-- Basalthane (Classic) (achievement 65401)
-- Heroic: Onyxia (Classic) (achievement 9295)
-- Heroic: Basalthane (Classic) (achievement 65402)
-- Mythic: Onyxia (Classic) (achievement 24296)
-- Mythic: Basalthane (Classic) (achievement 65410)
-- Ascended: Onyxia (10 Player) (Classic) (achievement 9296)
-- Ascended: Onyxia (25 Player) (Classic) (achievement 9297)
-- Ascended: Onyxia (Classic) (achievement 24297)
-- Ascended: Basalthane (10 Player) (Classic) (achievement 65403)
-- Ascended: Basalthane (25 Player) (Classic) (achievement 65404)
-- Ascended: Basalthane (Classic) (achievement 65411)
-- Zul'Gurub (map 309)
-- Ascended: High Priest Venoxis (10 Player) (achievement 8026)
-- Ascended: High Priestess Mar'li (10 Player) (achievement 8027)
-- Ascended: Bloodlord Mandokir (10 Player) (achievement 8028)
-- Ascended: High Priest Thekal (10 Player) (achievement 8029)
-- Ascended: Jin'do the Hexxer (10 Player) (achievement 8030)
-- Ascended: Hakkar (10 Player) (achievement 8031)
-- Ascended: High Priestess Jeklik (10 Player) (achievement 8032)
-- Ascended: High Priestess Arlokk (10 Player) (achievement 8033)
-- Ascended: Gahz'ranka (10 Player) (achievement 8034)
-- Ascended: Gri'lek (10 Player) (achievement 8035)
-- Ascended: Renataki (10 Player) (achievement 8036)
-- Ascended: Wushoolay (10 Player) (achievement 8037)
-- Ascended: Hazza'rah (10 Player) (achievement 8038)
-- Ascended: High Priest Venoxis (25 Player) (achievement 8039)
-- Ascended: High Priestess Mar'li (25 Player) (achievement 8040)
-- Ascended: Bloodlord Mandokir (25 Player) (achievement 8041)
-- Ascended: High Priest Thekal (25 Player) (achievement 8042)
-- Ascended: Jin'do the Hexxer (25 Player) (achievement 8043)
-- Ascended: Hakkar (25 Player) (achievement 8044)
-- Ascended: High Priestess Jeklik (25 Player) (achievement 8045)
-- Ascended: High Priestess Arlokk (25 Player) (achievement 8046)
-- Ascended: Gahz'ranka (25 Player) (achievement 8047)
-- Ascended: Gri'lek (25 Player) (achievement 8048)
-- Ascended: Renataki (25 Player) (achievement 8049)
-- Ascended: Wushoolay (25 Player) (achievement 8050)
-- Ascended: Hazza'rah (25 Player) (achievement 8051)
-- Molten Core (map 409)
-- Majordomo Executus (achievement 737)
-- Golemagg the Incinerator (achievement 9150)
-- Gehennas (achievement 9151)
-- Garr (achievement 9152)
-- Magmadar (achievement 9153)
-- Lucifron (achievement 9154)
-- Baron Geddon (achievement 9155)
-- Shazzrah (achievement 9156)
-- Sulfuron Harbringer (achievement 9157)
-- Ragnaros (achievement 9158)
-- Heroic: Majordomo Executus (achievement 738)
-- Heroic: Magmadar (achievement 9159)
-- Heroic: Lucifron (achievement 9160)
-- Heroic: Gehennas (achievement 9161)
-- Heroic: Garr (achievement 9162)
-- Heroic: Baron Geddon (achievement 9163)
-- Heroic: Shazzrah (achievement 9164)
-- Heroic: Golemagg the Incinerator (achievement 9165)
-- Heroic: Sulfuron Harbringer (achievement 9166)
-- Heroic: Ragnaros (achievement 9167)
-- Mythic: Majordomo Executus (achievement 741)
-- Mythic: Magmadar (achievement 24168)
-- Mythic: Lucifron (achievement 24169)
-- Mythic: Gehennas (achievement 24170)
-- Mythic: Garr (achievement 24171)
-- Mythic: Baron Geddon (achievement 24172)
-- Mythic: Shazzrah (achievement 24173)
-- Mythic: Golemagg the Incinerator (achievement 24174)
-- Mythic: Sulfuron Harbringer (achievement 24175)
-- Mythic: Ragnaros (achievement 24176)
-- Ascended: Majordomo Executus (10 Player) (achievement 739)
-- Ascended: Majordomo Executus (25 Player) (achievement 740)
-- Ascended: Majordomo Executus (achievement 742)
-- Ascended: Magmadar (10 Player) (achievement 9168)
-- Ascended: Lucifron (10 Player) (achievement 9169)
-- Ascended: Gehennas (10 Player) (achievement 9170)
-- Ascended: Garr (10 Player) (achievement 9171)
-- Ascended: Baron Geddon (10 Player) (achievement 9172)
-- Ascended: Shazzrah (10 Player) (achievement 9173)
-- Ascended: Golemagg the Incinerator (10 Player) (achievement 9174)
-- Ascended: Sulfuron Harbringer (10 Player) (achievement 9175)
-- Ascended: Ragnaros (10 Player) (achievement 9176)
-- Ascended: Magmadar (25 Player) (achievement 9177)
-- Ascended: Lucifron (25 Player) (achievement 9178)
-- Ascended: Gehennas (25 Player) (achievement 9179)
-- Ascended: Garr (25 Player) (achievement 9180)
-- Ascended: Baron Geddon (25 Player) (achievement 9181)
-- Ascended: Shazzrah (25 Player) (achievement 9182)
-- Ascended: Golemagg the Incinerator (25 Player) (achievement 9183)
-- Ascended: Sulfuron Harbringer (25 Player) (achievement 9184)
-- Ascended: Ragnaros (25 Player) (achievement 9185)
-- Ascended: Magmadar (achievement 109168)
-- Ascended: Lucifron (achievement 109169)
-- Ascended: Gehennas (achievement 109170)
-- Ascended: Garr (achievement 109171)
-- Ascended: Baron Geddon (achievement 109172)
-- Ascended: Shazzrah (achievement 109173)
-- Ascended: Golemagg the Incinerator (achievement 109174)
-- Ascended: Sulfuron Harbringer (achievement 109175)
-- Ascended: Ragnaros (achievement 109176)
-- Blackwing Lair (map 469)
-- Razorgore the Untamed (achievement 9310)
-- Vaelastrasz the Corrupt (achievement 9311)
-- Broodlord Lashlayer (achievement 9312)
-- Chromaggus (achievement 9313)
-- Heroic: Razorgore the Untamed (achievement 9315)
-- Heroic: Vaelastrasz the Corrupt (achievement 9316)
-- Heroic: Broodlord Lashlayer (achievement 9317)
-- Heroic: Chromaggus (achievement 9318)
-- Mythic: Razorgore the Untamed (achievement 24320)
-- Mythic: Vaelastrasz the Corrupt (achievement 24321)
-- Mythic: Broodlord Lashlayer (achievement 24322)
-- Mythic: Chromaggus (achievement 24323)
-- Ascended: Razorgore the Untamed (10 Player) (achievement 9320)
-- Ascended: Vaelastrasz the Corrupt (10 Player) (achievement 9321)
-- Ascended: Broodlord Lashlayer (10 Player) (achievement 9322)
-- Ascended: Chromaggus (10 Player) (achievement 9323)
-- Ascended: Razorgore the Untamed (25 Player) (achievement 9325)
-- Ascended: Vaelastrasz the Corrupt (25 Player) (achievement 9326)
-- Ascended: Broodlord Lashlayer (25 Player) (achievement 9327)
-- Ascended: Chromaggus (25 Player) (achievement 9328)
-- Ascended: Razorgore the Untamed (achievement 109320)
-- Ascended: Vaelastrasz the Corrupt (achievement 109321)
-- Ascended: Broodlord Lashlayer (achievement 109322)
-- Ascended: Chromaggus (achievement 109323)
-- Ruins of Ahn'Qiraj (map 509)
-- Kurinaxx (achievement 8810)
-- General Rajaxx (achievement 8811)
-- Buru the Gorger (achievement 8812)
-- Ayamiss the Hunter (achievement 8813)
-- Ossirian the Unscarred (achievement 8814)
-- Moam (achievement 8890)
-- Heroic: Kurinaxx (achievement 8815)
-- Heroic: General Rajaxx (achievement 8816)
-- Heroic: Buru the Gorger (achievement 8817)
-- Heroic: Ayamiss the Hunter (achievement 8818)
-- Heroic: Ossirian the Unscarred (achievement 8819)
-- Heroic: Moam (achievement 8891)
-- Mythic: Kurinaxx (achievement 23820)
-- Mythic: General Rajaxx (achievement 23821)
-- Mythic: Buru the Gorger (achievement 23822)
-- Mythic: Ayamiss the Hunter (achievement 23823)
-- Mythic: Ossirian the Unscarred (achievement 23824)
-- Mythic: Moam (achievement 23892)
-- Ascended: Kurinaxx (10 Player) (achievement 8820)
-- Ascended: General Rajaxx (10 Player) (achievement 8821)
-- Ascended: Buru the Gorger (10 Player) (achievement 8822)
-- Ascended: Ayamiss the Hunter (10 Player) (achievement 8823)
-- Ascended: Ossirian the Unscarred (10 Player) (achievement 8824)
-- Ascended: Kurinaxx (25 Player) (achievement 8825)
-- Ascended: General Rajaxx (25 Player) (achievement 8826)
-- Ascended: Buru the Gorger (25 Player) (achievement 8827)
-- Ascended: Ayamiss the Hunter (25 Player) (achievement 8828)
-- Ascended: Ossirian the Unscarred (25 Player) (achievement 8829)
-- Ascended: Moam (10 Player) (achievement 8892)
-- Ascended: Moam (25 Player) (achievement 8893)
-- Ascended: Kurinaxx (achievement 108820)
-- Ascended: General Rajaxx (achievement 108821)
-- Ascended: Buru the Gorger (achievement 108822)
-- Ascended: Ayamiss the Hunter (achievement 108823)
-- Ascended: Ossirian the Unscarred (achievement 108824)
-- Ascended: Moam (achievement 108892)
-- Temple of Ahn'Qiraj (map 531)
-- Prophet Skeram (achievement 9741)
-- Bug Family (achievement 9742)
-- Battleguard Sartura (achievement 9743)
-- Fankriss the Unyielding (achievement 9744)
-- Viscidus (achievement 9745)
-- Princess Huhuran (achievement 9746)
-- Twin Emperors (achievement 9747)
-- Ouro (achievement 9748)
-- C'thun (achievement 9749)
-- Heroic: Prophet Skeram (achievement 9750)
-- Heroic: Bug Family (achievement 9751)
-- Heroic: Battleguard Sartura (achievement 9752)
-- Heroic: Fankriss the Unyielding (achievement 9753)
-- Heroic: Viscidus (achievement 9754)
-- Heroic: Princess Huhuran (achievement 9755)
-- Heroic: Twin Emperors (achievement 9756)
-- Heroic: Ouro (achievement 9757)
-- Heroic: C'thun (achievement 9758)
-- Mythic: Prophet Skeram (achievement 24759)
-- Mythic: Bug Family (achievement 24760)
-- Mythic: Battleguard Sartura (achievement 24761)
-- Mythic: Fankriss the Unyielding (achievement 24762)
-- Mythic: Viscidus (achievement 24763)
-- Mythic: Princess Huhuran (achievement 24764)
-- Mythic: Twin Emperors (achievement 24765)
-- Mythic: Ouro (achievement 24766)
-- Mythic: C'thun (achievement 24767)
-- Ascended: Prophet Skeram (10 Player) (achievement 9759)
-- Ascended: Bug Family (10 Player) (achievement 9760)
-- Ascended: Battleguard Sartura (10 Player) (achievement 9761)
-- Ascended: Fankriss the Unyielding (10 Player) (achievement 9762)
-- Ascended: Viscidus (10 Player) (achievement 9763)
-- Ascended: Princess Huhuran (10 Player) (achievement 9764)
-- Ascended: Twin Emperors (10 Player) (achievement 9765)
-- Ascended: Ouro (10 Player) (achievement 9766)
-- Ascended: C'thun (10 Player) (achievement 9767)
-- Ascended: Prophet Skeram (25 Player) (achievement 9768)
-- Ascended: Bug Family (25 Player) (achievement 9769)
-- Ascended: Battleguard Sartura (25 Player) (achievement 9770)
-- Ascended: Fankriss the Unyielding (25 Player) (achievement 9771)
-- Ascended: Viscidus (25 Player) (achievement 9772)
-- Ascended: Princess Huhuran (25 Player) (achievement 9773)
-- Ascended: Twin Emperors (25 Player) (achievement 9774)
-- Ascended: Ouro (25 Player) (achievement 9775)
-- Ascended: C'thun (25 Player) (achievement 9776)
-- Ascended: Prophet Skeram (achievement 109759)
-- Ascended: Bug Family (achievement 109760)
-- Ascended: Battleguard Sartura (achievement 109761)
-- Ascended: Fankriss the Unyielding (achievement 109762)
-- Ascended: Viscidus (achievement 109763)
-- Ascended: Princess Huhuran (achievement 109764)
-- Ascended: Twin Emperors (achievement 109765)
-- Ascended: Ouro (achievement 109766)
-- Ascended: C'thun (achievement 109767)
-- Karazhan (map 532)
-- Moroes (achievement 11901)
-- Maiden of Virtue (achievement 11902)
-- The Curator (achievement 11903)
-- Terestian Illhoof (achievement 11904)
-- Shade of Aran (achievement 11905)
-- Netherspite (achievement 11906)
-- Nightbane (achievement 11907)
-- Prince Malchezaar (achievement 11908)
-- Heroic: Moroes (achievement 12001)
-- Heroic: Maiden of Virtue (achievement 12002)
-- Heroic: The Curator (achievement 12003)
-- Heroic: Terestian Illhoof (achievement 12004)
-- Heroic: Shade of Aran (achievement 12005)
-- Heroic: Netherspite (achievement 12006)
-- Heroic: Nightbane (achievement 12007)
-- Heroic: Prince Malchezaar (achievement 12008)
-- Mythic: Moroes (achievement 27101)
-- Mythic: Maiden of Virtue (achievement 27102)
-- Mythic: The Curator (achievement 27103)
-- Mythic: Terestian Illhoof (achievement 27104)
-- Mythic: Shade of Aran (achievement 27105)
-- Mythic: Netherspite (achievement 27106)
-- Mythic: Nightbane (achievement 27107)
-- Mythic: Prince Malchezaar (achievement 27108)
-- Ascended: Moroes (10 Player) (achievement 12101)
-- Ascended: Maiden of Virtue (10 Player) (achievement 12102)
-- Ascended: The Curator (10 Player) (achievement 12103)
-- Ascended: Terestian Illhoof (10 Player) (achievement 12104)
-- Ascended: Shade of Aran (10 Player) (achievement 12105)
-- Ascended: Netherspite (10 Player) (achievement 12106)
-- Ascended: Nightbane (10 Player) (achievement 12107)
-- Ascended: Prince Malchezaar (10 Player) (achievement 12108)
-- Ascended: Moroes (25 Player) (achievement 12201)
-- Ascended: Maiden of Virtue (25 Player) (achievement 12202)
-- Ascended: The Curator (25 Player) (achievement 12203)
-- Ascended: Terestian Illhoof (25 Player) (achievement 12204)
-- Ascended: Shade of Aran (25 Player) (achievement 12205)
-- Ascended: Netherspite (25 Player) (achievement 12206)
-- Ascended: Nightbane (25 Player) (achievement 12207)
-- Ascended: Prince Malchezaar (25 Player) (achievement 12208)
-- Ascended: Moroes (achievement 112101)
-- Ascended: Maiden of Virtue (achievement 112102)
-- Ascended: The Curator (achievement 112103)
-- Ascended: Terestian Illhoof (achievement 112104)
-- Ascended: Shade of Aran (achievement 112105)
-- Ascended: Netherspite (achievement 112106)
-- Ascended: Nightbane (achievement 112107)
-- Ascended: Prince Malchezaar (achievement 112108)
-- Naxxramas (Classic) (map 533)
-- Patchwerk (Classic) (achievement 19200)
-- Grobbulus (Classic) (achievement 19201)
-- Gluth (Classic) (achievement 19202)
-- Thaddius (Classic) (achievement 19203)
-- Anub'Rekhan (Classic) (achievement 19204)
-- Grand Widow Faerlina (Classic) (achievement 19205)
-- Maexxna (Classic) (achievement 19206)
-- Noth the Plaguebringer (Classic) (achievement 19207)
-- Heigan the Unclean (Classic) (achievement 19208)
-- Loatheb (Classic) (achievement 19209)
-- Instructor Razuvious (Classic) (achievement 19210)
-- Gothik the Harvester (Classic) (achievement 19211)
-- The Four Horsemen (Classic) (achievement 19212)
-- Sapphiron (Classic) (achievement 19213)
-- Kel'thuzad (Classic) (achievement 19214)
-- Heroic: Patchwerk (Classic) (achievement 19215)
-- Heroic: Grobbulus (Classic) (achievement 19216)
-- Heroic: Gluth (Classic) (achievement 19217)
-- Heroic: Thaddius (Classic) (achievement 19218)
-- Heroic: Anub'Rekhan (Classic) (achievement 19219)
-- Heroic: Grand Widow Faerlina (Classic) (achievement 19220)
-- Heroic: Maexxna (Classic) (achievement 19221)
-- Heroic: Noth the Plaguebringer (Classic) (achievement 19222)
-- Heroic: Heigan the Unclean (Classic) (achievement 19223)
-- Heroic: Loatheb (Classic) (achievement 19224)
-- Heroic: Instructor Razuvious (Classic) (achievement 19225)
-- Heroic: Gothik the Harvester (Classic) (achievement 19226)
-- Heroic: The Four Horsemen (Classic) (achievement 19227)
-- Heroic: Sapphiron (Classic) (achievement 19228)
-- Heroic: Kel'thuzad (Classic) (achievement 19229)
-- Mythic: Patchwerk (Classic) (achievement 34230)
-- Mythic: Grobbulus (Classic) (achievement 34231)
-- Mythic: Gluth (Classic) (achievement 34232)
-- Mythic: Thaddius (Classic) (achievement 34233)
-- Mythic: Anub'Rekhan (Classic) (achievement 34234)
-- Mythic: Grand Widow Faerlina (Classic) (achievement 34235)
-- Mythic: Maexxna (Classic) (achievement 34236)
-- Mythic: Noth the Plaguebringer (Classic) (achievement 34237)
-- Mythic: Heigan the Unclean (Classic) (achievement 34238)
-- Mythic: Loatheb (Classic) (achievement 34239)
-- Mythic: Instructor Razuvious (Classic) (achievement 34240)
-- Mythic: Gothik the Harvester (Classic) (achievement 34241)
-- Mythic: The Four Horsemen (Classic) (achievement 34242)
-- Mythic: Sapphiron (Classic) (achievement 34243)
-- Mythic: Kel'thuzad (Classic) (achievement 34244)
-- Ascended: Patchwerk (10 Player Classic) (achievement 19230)
-- Ascended: Grobbulus (10 Player Classic) (achievement 19231)
-- Ascended: Gluth (10 Player Classic) (achievement 19232)
-- Ascended: Thaddius (10 Player Classic) (achievement 19233)
-- Ascended: Anub'Rekhan (10 Player Classic) (achievement 19234)
-- Ascended: Grand Widow Faerlina (10 Player Classic) (achievement 19235)
-- Ascended: Maexxna (10 Player Classic) (achievement 19236)
-- Ascended: Noth the Plaguebringer (10 Player Classic) (achievement 19237)
-- Ascended: Heigan the Unclean (10 Player Classic) (achievement 19238)
-- Ascended: Loatheb (10 Player Classic) (achievement 19239)
-- Ascended: Instructor Razuvious (10 Player Classic) (achievement 19240)
-- Ascended: Gothik the Harvester (10 Player Classic) (achievement 19241)
-- Ascended: The Four Horsemen (10 Player Classic) (achievement 19242)
-- Ascended: Sapphiron (10 Player Classic) (achievement 19243)
-- Ascended: Kel'thuzad (10 Player Classic) (achievement 19244)
-- Ascended: Patchwerk (25 Player Classic) (achievement 19245)
-- Ascended: Grobbulus (25 Player Classic) (achievement 19246)
-- Ascended: Gluth (25 Player Classic) (achievement 19247)
-- Ascended: Thaddius (25 Player Classic) (achievement 19248)
-- Ascended: Anub'Rekhan (25 Player Classic) (achievement 19249)
-- Ascended: Grand Widow Faerlina (25 Player Classic) (achievement 19250)
-- Ascended: Maexxna (25 Player Classic) (achievement 19251)
-- Ascended: Noth the Plaguebringer (25 Player Classic) (achievement 19252)
-- Ascended: Heigan the Unclean (25 Player Classic) (achievement 19253)
-- Ascended: Loatheb (25 Player Classic) (achievement 19254)
-- Ascended: Instructor Razuvious (25 Player Classic) (achievement 19255)
-- Ascended: Gothik the Harvester (25 Player Classic) (achievement 19256)
-- Ascended: The Four Horsemen (25 Player Classic) (achievement 19257)
-- Ascended: Sapphiron (25 Player Classic) (achievement 19258)
-- Ascended: Kel'thuzad (25 Player Classic) (achievement 19259)
-- Ascended: Patchwerk (Classic) (achievement 119230)
-- Ascended: Grobbulus (Classic) (achievement 119231)
-- Ascended: Gluth (Classic) (achievement 119232)
-- Ascended: Thaddius (Classic) (achievement 119233)
-- Ascended: Anub'Rekhan (Classic) (achievement 119234)
-- Ascended: Grand Widow Faerlina (Classic) (achievement 119235)
-- Ascended: Maexxna (Classic) (achievement 119236)
-- Ascended: Noth the Plaguebringer (Classic) (achievement 119237)
-- Ascended: Heigan the Unclean (Classic) (achievement 119238)
-- Ascended: Loatheb (Classic) (achievement 119239)
-- Ascended: Instructor Razuvious (Classic) (achievement 119240)
-- Ascended: Gothik the Harvester (Classic) (achievement 119241)
-- Ascended: The Four Horsemen (Classic) (achievement 119242)
-- Ascended: Sapphiron (Classic) (achievement 119243)
-- Ascended: Kel'thuzad (Classic) (achievement 119244)
-- The Battle for Mount Hyjal (map 534)
-- Rage Winterchill (achievement 11932)
-- Anetheron (achievement 11933)
-- Kaz'rogal (achievement 11934)
-- Azgalor (achievement 11935)
-- Archimonde (achievement 11936)
-- The Infinite Reaver (achievement 21056)
-- Heroic: Rage Winterchill (achievement 12032)
-- Heroic: Anetheron (achievement 12033)
-- Heroic: Kaz'rogal (achievement 12034)
-- Heroic: Azgalor (achievement 12035)
-- Heroic: Archimonde (achievement 12036)
-- Heroic: The Infinite Reaver (achievement 21057)
-- Mythic: The Infinite Reaver (achievement 21058)
-- Mythic: Rage Winterchill (achievement 27132)
-- Mythic: Anetheron (achievement 27133)
-- Mythic: Kaz'rogal (achievement 27134)
-- Mythic: Azgalor (achievement 27135)
-- Mythic: Archimonde (achievement 27136)
-- Ascended: Rage Winterchill (10 Player) (achievement 12132)
-- Ascended: Anetheron (10 Player) (achievement 12133)
-- Ascended: Kaz'rogal (10 Player) (achievement 12134)
-- Ascended: Azgalor (10 Player) (achievement 12135)
-- Ascended: Archimonde (10 Player) (achievement 12136)
-- Ascended: Rage Winterchill (25 Player) (achievement 12232)
-- Ascended: Anetheron (25 Player) (achievement 12233)
-- Ascended: Kaz'rogal (25 Player) (achievement 12234)
-- Ascended: Azgalor (25 Player) (achievement 12235)
-- Ascended: Archimonde (25 Player) (achievement 12236)
-- Ascended: The Infinite Reaver (achievement 21059)
-- Ascended: Rage Winterchill (achievement 112132)
-- Ascended: Anetheron (achievement 112133)
-- Ascended: Kaz'rogal (achievement 112134)
-- Ascended: Azgalor (achievement 112135)
-- Ascended: Archimonde (achievement 112136)
-- Naxxramas (Wrath of the Lich King) (map 535)
-- Anub'Rekhan (Wrath of the Lich King) (achievement 8360)
-- Grand Widow Faerlina (Wrath of the Lich King) (achievement 8364)
-- Maexxna (Wrath of the Lich King) (achievement 8368)
-- Noth the Plaguebringer (Wrath of the Lich King) (achievement 8372)
-- Heigan the Unclean (Wrath of the Lich King) (achievement 8376)
-- Loatheb (Wrath of the Lich King) (achievement 8380)
-- Patchwerk (Wrath of the Lich King) (achievement 8384)
-- Grobbulus (Wrath of the Lich King) (achievement 8388)
-- Gluth (Wrath of the Lich King) (achievement 8392)
-- Thaddius (Wrath of the Lich King) (achievement 8396)
-- Instructor Razuvious (Wrath of the Lich King) (achievement 8400)
-- Gothik the Harvester (Wrath of the Lich King) (achievement 8404)
-- The Four Horsemen (Wrath of the Lich King) (achievement 8408)
-- Sapphiron (Wrath of the Lich King) (achievement 8412)
-- Kel'thuzad (Wrath of the Lich King) (achievement 8416)
-- Heroic: Anub'Rekhan (Wrath of the Lich King) (achievement 8361)
-- Heroic: Grand Widow Faerlina (Wrath of the Lich King) (achievement 8365)
-- Heroic: Maexxna (Wrath of the Lich King) (achievement 8369)
-- Heroic: Noth the Plaguebringer (Wrath of the Lich King) (achievement 8373)
-- Heroic: Heigan the Unclean (Wrath of the Lich King) (achievement 8377)
-- Heroic: Loatheb (Wrath of the Lich King) (achievement 8381)
-- Heroic: Patchwerk (Wrath of the Lich King) (achievement 8385)
-- Heroic: Grobbulus (Wrath of the Lich King) (achievement 8389)
-- Heroic: Gluth (Wrath of the Lich King) (achievement 8393)
-- Heroic: Thaddius (Wrath of the Lich King) (achievement 8397)
-- Heroic: Instructor Razuvious (Wrath of the Lich King) (achievement 8401)
-- Heroic: Gothik the Harvester (Wrath of the Lich King) (achievement 8405)
-- Heroic: The Four Horsemen (Wrath of the Lich King) (achievement 8409)
-- Heroic: Sapphiron (Wrath of the Lich King) (achievement 8413)
-- Heroic: Kel'thuzad (Wrath of the Lich King) (achievement 8417)
-- Mythic: Anub'Rekhan (Wrath of the Lich King) (achievement 8362)
-- Mythic: Grand Widow Faerlina (Wrath of the Lich King) (achievement 8366)
-- Mythic: Maexxna (Wrath of the Lich King) (achievement 8370)
-- Mythic: Noth the Plaguebringer (Wrath of the Lich King) (achievement 8374)
-- Mythic: Heigan the Unclean (Wrath of the Lich King) (achievement 8378)
-- Mythic: Loatheb (Wrath of the Lich King) (achievement 8382)
-- Mythic: Patchwerk (Wrath of the Lich King) (achievement 8386)
-- Mythic: Grobbulus (Wrath of the Lich King) (achievement 8390)
-- Mythic: Gluth (Wrath of the Lich King) (achievement 8394)
-- Mythic: Thaddius (Wrath of the Lich King) (achievement 8398)
-- Mythic: Instructor Razuvious (Wrath of the Lich King) (achievement 8402)
-- Mythic: Gothik the Harvester (Wrath of the Lich King) (achievement 8406)
-- Mythic: The Four Horsemen (Wrath of the Lich King) (achievement 8410)
-- Mythic: Sapphiron (Wrath of the Lich King) (achievement 8414)
-- Mythic: Kel'thuzad (Wrath of the Lich King) (achievement 8418)
-- Ascended: Anub'Rekhan (Wrath of the Lich King) (achievement 8363)
-- Ascended: Grand Widow Faerlina (Wrath of the Lich King) (achievement 8367)
-- Ascended: Maexxna (Wrath of the Lich King) (achievement 8371)
-- Ascended: Noth the Plaguebringer (Wrath of the Lich King) (achievement 8375)
-- Ascended: Heigan the Unclean (Wrath of the Lich King) (achievement 8379)
-- Ascended: Loatheb (Wrath of the Lich King) (achievement 8383)
-- Ascended: Patchwerk (Wrath of the Lich King) (achievement 8387)
-- Ascended: Grobbulus (Wrath of the Lich King) (achievement 8391)
-- Ascended: Gluth (Wrath of the Lich King) (achievement 8395)
-- Ascended: Thaddius (Wrath of the Lich King) (achievement 8399)
-- Ascended: Instructor Razuvious (Wrath of the Lich King) (achievement 8403)
-- Ascended: Gothik the Harvester (Wrath of the Lich King) (achievement 8407)
-- Ascended: The Four Horsemen (Wrath of the Lich King) (achievement 8411)
-- Ascended: Sapphiron (Wrath of the Lich King) (achievement 8415)
-- Ascended: Kel'thuzad (Wrath of the Lich King) (achievement 8419)
-- Ascended: Anub'Rekhan (10 Player WotLK) (achievement 8480)
-- Ascended: Grand Widow Faerlina (10 Player WotLK) (achievement 8481)
-- Ascended: Maexxna (10 Player WotLK) (achievement 8482)
-- Ascended: Noth the Plaguebringer (10 Player WotLK) (achievement 8483)
-- Ascended: Heigan the Unclean (10 Player WotLK) (achievement 8484)
-- Ascended: Loatheb (10 Player WotLK) (achievement 8485)
-- Ascended: Patchwerk (10 Player WotLK) (achievement 8486)
-- Ascended: Grobbulus (10 Player WotLK) (achievement 8487)
-- Ascended: Gluth (10 Player WotLK) (achievement 8488)
-- Ascended: Thaddius (10 Player WotLK) (achievement 8489)
-- Ascended: Instructor Razuvious (10 Player WotLK) (achievement 8490)
-- Ascended: Gothik the Harvester (10 Player WotLK) (achievement 8491)
-- Ascended: The Four Horsemen (10 Player WotLK) (achievement 8492)
-- Ascended: Sapphiron (10 Player WotLK) (achievement 8493)
-- Ascended: Kel'thuzad (10 Player WotLK) (achievement 8494)
-- Ascended: Anub'Rekhan (25 Player WotLK) (achievement 8495)
-- Ascended: Grand Widow Faerlina (25 Player WotLK) (achievement 8496)
-- Ascended: Maexxna (25 Player WotLK) (achievement 8497)
-- Ascended: Noth the Plaguebringer (25 Player WotLK) (achievement 8498)
-- Ascended: Heigan the Unclean (25 Player WotLK) (achievement 8499)
-- Ascended: Loatheb (25 Player WotLK) (achievement 8500)
-- Ascended: Patchwerk (25 Player WotLK) (achievement 8501)
-- Ascended: Grobbulus (25 Player WotLK) (achievement 8502)
-- Ascended: Gluth (25 Player WotLK) (achievement 8503)
-- Ascended: Thaddius (25 Player WotLK) (achievement 8504)
-- Ascended: Instructor Razuvious (25 Player WotLK) (achievement 8505)
-- Ascended: Gothik the Harvester (25 Player WotLK) (achievement 8506)
-- Ascended: The Four Horsemen (25 Player WotLK) (achievement 8507)
-- Ascended: Sapphiron (25 Player WotLK) (achievement 8508)
-- Ascended: Kel'thuzad (25 Player WotLK) (achievement 8509)
-- Magtheridon's Lair (map 544)
-- Magtheridon (achievement 11921)
-- Heroic: Magtheridon (achievement 12021)
-- Mythic: Magtheridon (achievement 27121)
-- Ascended: Magtheridon (10 Player) (achievement 12121)
-- Ascended: Magtheridon (25 Player) (achievement 12221)
-- Ascended: Magtheridon (achievement 112121)
-- Serpent Shrine Cavern (map 548)
-- Hydross the Unstable (achievement 11922)
-- The Lurker Below (achievement 11923)
-- Leotheras the Blind (achievement 11924)
-- Fathom-Lord Karathress (achievement 11925)
-- Morogrim Tidewalker (achievement 11926)
-- Lady Vashj (achievement 11927)
-- Heroic: Hydross the Unstable (achievement 12022)
-- Heroic: The Lurker Below (achievement 12023)
-- Heroic: Leotheras the Blind (achievement 12024)
-- Heroic: Fathom-Lord Karathress (achievement 12025)
-- Heroic: Morogrim Tidewalker (achievement 12026)
-- Heroic: Lady Vashj (achievement 12027)
-- Mythic: Hydross the Unstable (achievement 27122)
-- Mythic: The Lurker Below (achievement 27123)
-- Mythic: Leotheras the Blind (achievement 27124)
-- Mythic: Fathom-Lord Karathress (achievement 27125)
-- Mythic: Morogrim Tidewalker (achievement 27126)
-- Mythic: Lady Vashj (achievement 27127)
-- Ascended: Hydross the Unstable (10 Player) (achievement 12122)
-- Ascended: The Lurker Below (10 Player) (achievement 12123)
-- Ascended: Leotheras the Blind (10 Player) (achievement 12124)
-- Ascended: Fathom-Lord Karathress (10 Player) (achievement 12125)
-- Ascended: Morogrim Tidewalker (10 Player) (achievement 12126)
-- Ascended: Lady Vashj (10 Player) (achievement 12127)
-- Ascended: Hydross the Unstable (25 Player) (achievement 12222)
-- Ascended: The Lurker Below (25 Player) (achievement 12223)
-- Ascended: Leotheras the Blind (25 Player) (achievement 12224)
-- Ascended: Fathom-Lord Karathress (25 Player) (achievement 12225)
-- Ascended: Morogrim Tidewalker (25 Player) (achievement 12226)
-- Ascended: Lady Vashj (25 Player) (achievement 12227)
-- Ascended: Hydross the Unstable (achievement 112122)
-- Ascended: The Lurker Below (achievement 112123)
-- Ascended: Leotheras the Blind (achievement 112124)
-- Ascended: Fathom-Lord Karathress (achievement 112125)
-- Ascended: Morogrim Tidewalker (achievement 112126)
-- Ascended: Lady Vashj (achievement 112127)
-- Tempest Keep (map 550)
-- Al'ar (achievement 11928)
-- Void Reaver (achievement 11929)
-- High Astromancer Solarian (achievement 11930)
-- Kael'thas Sunstrider (achievement 11931)
-- Heroic: Al'ar (achievement 12028)
-- Heroic: Void Reaver (achievement 12029)
-- Heroic: High Astromancer Solarian (achievement 12030)
-- Heroic: Kael'thas Sunstrider (achievement 12031)
-- Mythic: Al'ar (achievement 27128)
-- Mythic: Void Reaver (achievement 27129)
-- Mythic: High Astromancer Solarian (achievement 27130)
-- Mythic: Kael'thas Sunstrider (achievement 27131)
-- Ascended: Al'ar (10 Player) (achievement 12128)
-- Ascended: Void Reaver (10 Player) (achievement 12129)
-- Ascended: High Astromancer Solarian (10 Player) (achievement 12130)
-- Ascended: Kael'thas Sunstrider (10 Player) (achievement 12131)
-- Ascended: Al'ar (25 Player) (achievement 12228)
-- Ascended: Void Reaver (25 Player) (achievement 12229)
-- Ascended: High Astromancer Solarian (25 Player) (achievement 12230)
-- Ascended: Kael'thas Sunstrider (25 Player) (achievement 12231)
-- Ascended: Al'ar (achievement 112128)
-- Ascended: Void Reaver (achievement 112129)
-- Ascended: High Astromancer Solarian (achievement 112130)
-- Ascended: Kael'thas Sunstrider (achievement 112131)
-- Black Temple (map 564)
-- High Warlord Naj'entus (achievement 11937)
-- Supremus (achievement 11938)
-- The Shade of Akama (achievement 11939)
-- Teron Gorefiend (achievement 11940)
-- Gurtogg Bloodboil (achievement 11941)
-- The Reliquary of Souls (achievement 11942)
-- Mother Shahraz (achievement 11943)
-- The Illidari Council (achievement 11944)
-- Illidan Stormrage (achievement 11948)
-- Heroic: High Warlord Naj'entus (achievement 12037)
-- Heroic: Supremus (achievement 12038)
-- Heroic: The Shade of Akama (achievement 12039)
-- Heroic: Teron Gorefiend (achievement 12040)
-- Heroic: Gurtogg Bloodboil (achievement 12041)
-- Heroic: The Reliquary of Souls (achievement 12042)
-- Heroic: Mother Shahraz (achievement 12043)
-- Heroic: The Illidari Council (achievement 12044)
-- Heroic: Illidan Stormrage (achievement 12048)
-- Mythic: High Warlord Naj'entus (achievement 27137)
-- Mythic: Supremus (achievement 27138)
-- Mythic: The Shade of Akama (achievement 27139)
-- Mythic: Teron Gorefiend (achievement 27140)
-- Mythic: Gurtogg Bloodboil (achievement 27141)
-- Mythic: The Reliquary of Souls (achievement 27142)
-- Mythic: Mother Shahraz (achievement 27143)
-- Mythic: The Illidari Council (achievement 27144)
-- Mythic: Illidan Stormrage (achievement 27148)
-- Ascended: High Warlord Naj'entus (10 Player) (achievement 12137)
-- Ascended: Supremus (10 Player) (achievement 12138)
-- Ascended: The Shade of Akama (10 Player) (achievement 12139)
-- Ascended: Teron Gorefiend (10 Player) (achievement 12140)
-- Ascended: Gurtogg Bloodboil (10 Player) (achievement 12141)
-- Ascended: Mother Shahraz (10 Player) (achievement 12143)
-- Ascended: Illidan Stormrage (10 Player) (achievement 12148)
-- Ascended: High Warlord Naj'entus (25 Player) (achievement 12237)
-- Ascended: Supremus (25 Player) (achievement 12238)
-- Ascended: The Shade of Akama (25 Player) (achievement 12239)
-- Ascended: Teron Gorefiend (25 Player) (achievement 12240)
-- Ascended: Gurtogg Bloodboil (25 Player) (achievement 12241)
-- Ascended: Mother Shahraz (25 Player) (achievement 12243)
-- Ascended: Illidan Stormrage (25 Player) (achievement 12248)
-- Ascended: High Warlord Naj'entus (achievement 112137)
-- Ascended: Supremus (achievement 112138)
-- Ascended: The Shade of Akama (achievement 112139)
-- Ascended: Teron Gorefiend (achievement 112140)
-- Ascended: Gurtogg Bloodboil (achievement 112141)
-- Ascended: The Reliquary of Souls (achievement 112142)
-- Ascended: Mother Shahraz (achievement 112143)
-- Ascended: The Illidari Council (achievement 112144)
-- Ascended: Illidan Stormrage (achievement 112148)
-- Gruul's Lair (map 565)
-- High King Maulgar (achievement 11915)
-- Gruul the Dragonkiller (achievement 11920)
-- Heroic: High King Maulgar (achievement 12015)
-- Heroic: Gruul the Dragonkiller (achievement 12020)
-- Mythic: High King Maulgar (achievement 27115)
-- Mythic: Gruul the Dragonkiller (achievement 27120)
-- Ascended: High King Maulgar (10 Player) (achievement 12115)
-- Ascended: Gruul the Dragonkiller (10 Player) (achievement 12120)
-- Ascended: High King Maulgar (25 Player) (achievement 12215)
-- Ascended: Gruul the Dragonkiller (25 Player) (achievement 12220)
-- Ascended: High King Maulgar (achievement 112115)
-- Ascended: Gruul the Dragonkiller (achievement 112120)
-- Zul'Aman (map 568)
-- Nalorakk (achievement 11909)
-- Jan'alai (achievement 11910)
-- Akil'zon (achievement 11911)
-- Halazzi (achievement 11912)
-- Hex Lord Malacrass (achievement 11913)
-- Zul'Jin (achievement 11914)
-- Heroic: Nalorakk (achievement 12009)
-- Heroic: Jan'alai (achievement 12010)
-- Heroic: Akil'zon (achievement 12011)
-- Heroic: Halazzi (achievement 12012)
-- Heroic: Hex Lord Malacrass (achievement 12013)
-- Heroic: Zul'Jin (achievement 12014)
-- Mythic: Nalorakk (achievement 27109)
-- Mythic: Jan'alai (achievement 27110)
-- Mythic: Akil'zon (achievement 27111)
-- Mythic: Halazzi (achievement 27112)
-- Mythic: Hex Lord Malacrass (achievement 27113)
-- Mythic: Zul'Jin (achievement 27114)
-- Ascended: Nalorakk (10 Player) (achievement 12109)
-- Ascended: Jan'alai (10 Player) (achievement 12110)
-- Ascended: Akil'zon (10 Player) (achievement 12111)
-- Ascended: Halazzi (10 Player) (achievement 12112)
-- Ascended: Hex Lord Malacrass (10 Player) (achievement 12113)
-- Ascended: Zul'Jin (10 Player) (achievement 12114)
-- Ascended: Nalorakk (25 Player) (achievement 12209)
-- Ascended: Jan'alai (25 Player) (achievement 12210)
-- Ascended: Akil'zon (25 Player) (achievement 12211)
-- Ascended: Halazzi (25 Player) (achievement 12212)
-- Ascended: Hex Lord Malacrass (25 Player) (achievement 12213)
-- Ascended: Zul'Jin (25 Player) (achievement 12214)
-- Ascended: Nalorakk (achievement 112109)
-- Ascended: Jan'alai (achievement 112110)
-- Ascended: Akil'zon (achievement 112111)
-- Ascended: Halazzi (achievement 112112)
-- Ascended: Hex Lord Malacrass (achievement 112113)
-- Ascended: Zul'Jin (achievement 112114)
-- Sunwell Plateau (map 580)
-- The Madness of Kalecgos (achievement 11949)
-- Brutallus (achievement 11951)
-- Felmyst (achievement 11952)
-- High Commander Arynyes (achievement 11953)
-- The Eredar Twins (achievement 11954)
-- M'uru, the Black Naaru (achievement 11955)
-- Kil'Jaeden (achievement 11956)
-- Heroic: The Madness of Kalecgos (achievement 12049)
-- Heroic: Brutallus (achievement 12051)
-- Heroic: Felmyst (achievement 12052)
-- Heroic: High Commander Arynyes (achievement 12053)
-- Heroic: The Eredar Twins (achievement 12054)
-- Heroic: M'uru, the Black Naaru (achievement 12055)
-- Heroic: Kil'Jaeden (achievement 12056)
-- Mythic: The Madness of Kalecgos (achievement 27149)
-- Mythic: Brutallus (achievement 27151)
-- Mythic: Felmyst (achievement 27152)
-- Mythic: High Commander Arynyes (achievement 27153)
-- Mythic: The Eredar Twins (achievement 27154)
-- Mythic: M'uru, the Black Naaru (achievement 27155)
-- Mythic: Kil'Jaeden (achievement 27156)
-- Ascended: The Madness of Kalecgos (10 Player) (achievement 12149)
-- Ascended: Brutallus (10 Player) (achievement 12151)
-- Ascended: Felmyst (10 Player) (achievement 12152)
-- Ascended: High Commander Arynyes (10 Player) (achievement 12153)
-- Ascended: The Eredar Twins (10 Player) (achievement 12154)
-- Ascended: M'uru, the Black Naaru (10 Player) (achievement 12155)
-- Ascended: Kil'Jaeden (10 Player) (achievement 12156)
-- Ascended: The Madness of Kalecgos (25 Player) (achievement 12249)
-- Ascended: Brutallus (25 Player) (achievement 12251)
-- Ascended: Felmyst (25 Player) (achievement 12252)
-- Ascended: High Commander Arynyes (25 Player) (achievement 12253)
-- Ascended: The Eredar Twins (25 Player) (achievement 12254)
-- Ascended: M'uru, the Black Naaru (25 Player) (achievement 12255)
-- Ascended: Kil'Jaeden (25 Player) (achievement 12256)
-- Ascended: The Madness of Kalecgos (achievement 112149)
-- Ascended: Brutallus (achievement 112151)
-- Ascended: Felmyst (achievement 112152)
-- Ascended: High Commander Arynyes (achievement 112153)
-- Ascended: The Eredar Twins (achievement 112154)
-- Ascended: M'uru, the Black Naaru (achievement 112155)
-- Ascended: Kil'Jaeden (achievement 112156)
-- The Obsidian Sanctum (map 615)
-- Besting the Black Dragonflight (achievement 21241)
-- Sartharion the Onyx Guardian (achievement 21249)
-- Heroic: Besting the Black Dragonflight (achievement 21242)
-- Heroic: Sartharion the Onyx Guardian (achievement 21250)
-- Mythic: Besting the Black Dragonflight (achievement 21243)
-- Mythic: Sartharion the Onyx Guardian (achievement 21251)
-- Ascended: Besting the Black Dragonflight (achievement 21244)
-- Ascended: Sartharion the Onyx Guardian (achievement 21252)
-- Ascended: Sartharion the Onyx Guardian (10 Player) (achievement 21253)
-- Ascended: Sartharion the Onyx Guardian (25 Player) (achievement 21254)
-- The Eye of Eternity (map 616)
-- The Spellweaver's Downfall (achievement 21200)
-- Heroic: The Spellweaver's Downfall (achievement 21201)
-- Mythic: The Spellweaver's Downfall (achievement 21202)
-- Ascended: The Spellweaver's Downfall (achievement 21203)
-- Ascended: The Spellweaver's Downfall (10 Player) (achievement 21204)
-- Ascended: The Spellweaver's Downfall (25 Player) (achievement 21205)
-- Vault of Archavon (map 624)
-- Heroic: Archavon the Stone Watcher (achievement 101721)
-- Heroic: Emalon the Storm Watcher (achievement 103136)
-- Heroic: Koralon the Flame Watcher (achievement 103836)
-- Heroic: Toravon the Ice Watcher (achievement 104585)
-- Mythic: Archavon the Stone Watcher (achievement 201721)
-- Mythic: Emalon the Storm Watcher (achievement 203136)
-- Mythic: Koralon the Flame Watcher (achievement 203836)
-- Mythic: Toravon the Ice Watcher (achievement 204585)
-- Ascended: Archavon the Stone Watcher (achievement 301721)
-- Ascended: Emalon the Storm Watcher (achievement 303136)
-- Ascended: Koralon the Flame Watcher (achievement 303836)
-- Ascended: Toravon the Ice Watcher (achievement 304585)
(30935, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(65401, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30936, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(65402, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(62648, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65410, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(30937, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30938, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(62649, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(65403, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(65404, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(65411, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8226, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8227, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8228, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8229, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8230, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8231, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8232, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8233, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8234, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8235, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8236, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8237, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8238, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8239, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8240, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8241, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8242, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8243, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8244, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8245, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8246, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8247, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8248, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8249, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8250, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8251, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(715, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30790, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30791, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30792, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30793, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30794, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30795, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30796, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30797, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30798, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(716, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30799, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30800, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30801, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30802, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30803, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30804, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30805, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30806, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30807, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(719, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62519, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62520, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62521, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62522, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62523, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62524, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62525, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62526, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62527, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(717, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(718, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(720, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30808, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30809, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30810, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30811, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30812, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30813, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30814, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30815, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30816, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30817, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30818, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30819, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30820, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30821, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30822, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30823, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30824, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30825, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130808, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130809, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130810, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130811, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130812, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130813, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130814, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130815, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130816, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30951, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30952, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30953, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30954, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(30956, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30957, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30958, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(30959, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(62672, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62673, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62674, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(62675, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(30961, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30962, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30963, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30964, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30966, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30967, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30968, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(30969, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130961, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130962, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130963, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(130964, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32845, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32846, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32847, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32848, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32849, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32925, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32850, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32851, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32852, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32853, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32854, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32926, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(64566, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64567, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64568, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64569, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64570, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64638, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(32855, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32856, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32857, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32858, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32859, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32860, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32861, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32862, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32863, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32864, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32927, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32928, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132855, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132856, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132857, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132858, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132859, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132927, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32950, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32951, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32952, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32953, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32954, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32955, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32956, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32957, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32958, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(32959, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32960, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32961, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32962, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32963, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32964, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32965, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32966, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(32967, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(64679, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64680, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64681, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64682, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64683, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64684, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64685, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64686, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(64687, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(32968, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32969, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32970, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32971, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32972, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32973, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32974, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32975, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32976, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32977, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32978, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32979, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32980, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32981, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32982, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32983, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32984, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(32985, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132968, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132969, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132970, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132971, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132972, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132973, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132974, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132975, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(132976, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24901, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24902, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24903, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24904, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24905, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24906, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24907, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24908, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25001, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25002, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25003, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25004, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25005, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25006, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25007, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25008, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56812, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56813, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56814, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56815, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56816, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56817, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56818, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56819, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25101, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25102, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25103, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25104, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25105, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25106, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25107, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25108, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25201, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25202, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25203, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25204, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25205, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25206, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25207, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25208, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125101, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125102, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125103, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125104, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125105, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125106, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125107, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125108, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33422, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33423, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33424, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33425, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33426, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33427, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33428, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33429, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33430, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33431, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33432, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33433, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33434, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33435, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33436, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(33437, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33438, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33439, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33440, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33441, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33442, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33443, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33444, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33445, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33446, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33447, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33448, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33449, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33450, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(33451, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(65163, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65164, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65165, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65166, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65167, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65168, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65169, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65170, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65171, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65172, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65173, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65174, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65175, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65176, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(65177, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(33452, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33453, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33454, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33455, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33456, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33457, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33458, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33459, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33460, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33461, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33462, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33463, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33464, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33465, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33466, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33467, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33468, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33469, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33470, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33471, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33472, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33473, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33474, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33475, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33476, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33477, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33478, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33479, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33480, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(33481, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133452, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133453, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133454, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133455, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133456, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133457, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133458, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133459, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133460, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133461, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133462, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133463, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133464, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133465, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(133466, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24932, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24933, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24934, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24935, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24936, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34056, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25032, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25033, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25034, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25035, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25036, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34057, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34058, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56843, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56844, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56845, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56846, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56847, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25132, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25133, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25134, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25135, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25136, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25232, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25233, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25234, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25235, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25236, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34059, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125132, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125133, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125134, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125135, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125136, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2934, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2938, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2942, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2946, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2950, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2954, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2958, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2962, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2966, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2970, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2974, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2978, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2982, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2986, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2990, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(2935, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2939, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2943, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2947, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2951, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2955, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2959, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2963, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2967, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2971, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2975, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2979, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2983, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2987, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2991, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(2936, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2940, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2944, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2948, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2952, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2956, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2960, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2964, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2968, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2972, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2976, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2980, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2984, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2988, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2992, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(2937, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2941, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2945, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2949, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2953, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2957, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2961, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2965, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2969, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2973, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2977, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2981, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2985, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2989, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(2993, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8161, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8162, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8163, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8164, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8165, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8166, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8167, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8168, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8169, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8170, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8171, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8172, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8173, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8174, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8175, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8176, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8177, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8178, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8179, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8180, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8181, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8182, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8183, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8184, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8185, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8186, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8187, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8188, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8189, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(8190, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24921, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25021, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56832, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25121, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25221, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125121, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24922, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24923, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24924, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24925, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24926, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24927, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25022, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25023, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25024, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25025, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25026, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25027, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56833, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56834, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56835, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56836, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56837, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56838, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25122, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25123, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25124, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25125, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25126, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25127, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25222, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25223, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25224, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25225, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25226, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25227, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125122, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125123, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125124, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125125, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125126, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125127, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24928, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24929, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24930, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24931, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25028, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25029, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25030, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25031, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56839, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56840, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56841, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56842, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25128, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25129, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25130, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25131, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25228, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25229, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25230, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25231, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125128, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125129, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125130, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125131, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24937, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24938, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24939, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24940, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24941, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24942, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24943, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24945, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24948, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25037, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25038, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25039, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25040, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25041, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25042, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25043, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25045, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25048, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56848, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56849, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56850, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56851, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56852, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56853, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56854, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56856, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56859, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25137, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25138, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25139, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25140, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25141, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25143, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25148, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25237, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25238, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25239, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25240, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25241, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25243, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25248, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125137, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125138, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125139, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125140, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125141, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125142, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125143, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125145, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125148, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24915, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24920, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25015, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25020, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56826, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56831, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25115, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25120, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25215, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25220, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125115, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125120, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24909, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24910, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24911, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24912, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24913, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24914, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25009, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25010, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25011, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25012, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25013, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25014, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56820, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56821, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56822, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56823, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56824, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56825, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25109, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25110, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25111, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25112, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25113, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25114, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25209, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25210, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25211, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25212, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25213, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25214, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125109, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125110, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125111, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125112, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125113, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125114, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(24949, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24951, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24952, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24953, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24954, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24955, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(24956, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(25049, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25051, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25052, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25053, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25054, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25055, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(25056, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(56860, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56862, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56863, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56864, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56865, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56866, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(56867, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(25149, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25151, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25152, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25153, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25154, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25155, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25156, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25249, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25251, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25252, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25253, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25254, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25255, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(25256, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125149, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125151, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125152, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125153, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125154, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125155, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(125156, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34241, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34245, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34265, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34273, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34249, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34242, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34246, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34266, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34274, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34250, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34243, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(34247, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(34267, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(34275, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(34251, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(34244, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34248, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34268, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34276, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34252, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34253, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34254, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34200, 11, 0, 0, 'achievement_coa_difficulty_normal'),
(34201, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(34202, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(34203, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34204, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(34205, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(106384, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(110338, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(111478, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(112827, 11, 0, 0, 'achievement_coa_difficulty_heroic'),
(206384, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(210338, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(211478, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(212827, 11, 0, 0, 'achievement_coa_difficulty_mythic'),
(306384, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(310338, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(311478, 11, 0, 0, 'achievement_coa_difficulty_ascended'),
(312827, 11, 0, 0, 'achievement_coa_difficulty_ascended');
