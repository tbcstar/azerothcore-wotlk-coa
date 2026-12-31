/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef ASCENSION_DUNGEON_RELEASE_H
#define ASCENSION_DUNGEON_RELEASE_H

#include "Define.h"

class Map;
class Player;
struct Position;

void CoASetDungeonReleaseStart(Map* map, Position const& start);
void CoAAddDungeonReleaseCheckpoint(uint32 mapId, uint32 bossId, Position const& position);
void CoAAddWorldBossCheckpoint(uint32 mapId, Position const& position);
bool CoADungeonReleaseRevivesAtStart(Player* player);
void CoAAddWorldBossShrine(uint32 mapId, uint32 worldMapId, Position const& shrine);

#endif
