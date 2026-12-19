/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef ASCENSION_RAID_RULES_H
#define ASCENSION_RAID_RULES_H

class Map;
struct MapEntry;

bool CoAIsRaidRulesEntry(MapEntry const* entry);
bool CoAIsRaidRulesMap(Map const* map);

#endif
