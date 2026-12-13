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

namespace AscensionClassServiceBridge
{
    bool SwitchSpecialization(Player* player, uint32 specializationId);

    bool SetTalentRank(Player* player, AscensionCompatData::CoATalentEntry const& entry, uint32 rank,
                       std::string& error);

    /// True when the player's class may hold this proficiency (armour type, weapon skill).
    /// Mirrors the gate SynchronizeProficiencies applies, so callers can pick gear that
    /// will survive that synchronisation instead of granting a skill it strips again.
    bool IsProficiencySkillAllowed(Player* player, uint16 skillId);
}

#endif
