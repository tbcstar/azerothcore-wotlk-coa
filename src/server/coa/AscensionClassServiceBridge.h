/*
 * Copyright (C) 2016+ AzerothCore <www.azerothcore.org>, released under GNU
 * AGPL v3 license:
 * https://github.com/azerothcore/azerothcore-wotlk/blob/master/LICENSE-AGPL3
 */

#ifndef ASCENSION_CLASS_SERVICE_BRIDGE_H
#define ASCENSION_CLASS_SERVICE_BRIDGE_H

#include "AscensionCoATalentData.h"
#include <string>

class Player;

// AscensionClassService is defined entirely inside a file-local anonymous namespace in
// AscensionCompat.cpp: no header and no external linkage, so no module can reach it. mod-coa-playerbots
// needs the real, budget-checked talent paths for its bots instead of writing PlayerSettings and
// learnSpell()-ing directly (which bypasses the per-level point budget and the in-memory
// specialization bookkeeping GetActiveSpecialization() depends on). These two forwarders expose
// exactly those two paths.
namespace AscensionClassServiceBridge
{
    // Mirrors AscensionClassService::SwitchSpecialization(player, specializationId).
    // Returns false if specializationId isn't valid for the player's class.
    bool SwitchSpecialization(Player* player, uint32 specializationId);

    // Mirrors AscensionClassService::SetTalentRank(player, entry, rank, error) -- same validation
    // order, same budget accounting, same free-choice-group mutual exclusion. Returns false and fills
    // `error` with a human-readable reason on failure; on success the player's spellbook and
    // specialization bookkeeping are already updated.
    bool SetTalentRank(Player* player, AscensionCompatData::CoATalentEntry const& entry, uint32 rank,
                       std::string& error);
}

#endif
