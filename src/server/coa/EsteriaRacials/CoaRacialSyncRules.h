/*
 * This file is part of the CoA server component. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it
 * under the terms of the GNU General Public License as published by the
 * Free Software Foundation; either version 2 of the License, or (at your
 * option) any later version.
 */

#ifndef COA_RACIAL_SYNC_RULES_H
#define COA_RACIAL_SYNC_RULES_H

#include "AscensionRacialAbilities.h"
#include "CoACustomRaces.h"
#include "DBCEnums.h"
#include "DBCStructure.h"
#include "SharedDefines.h"

namespace CoaRacialSyncRules
{
    inline bool IsOwnRaceAbility(SkillLineAbilityEntry const& ability, uint8 raceId)
    {
        if (!raceId || AscensionRacialAbilities::GetRace(ability.SkillLine) != raceId)
            return false;

        return !ability.RaceMask || (ability.RaceMask & CoACustomRaces::QuestRaceBit(raceId));
    }

    inline bool KeepsVanillaRacial(SkillLineAbilityEntry const& ability, uint8 raceId, uint8 classId, bool ascensionClass)
    {
        if (!raceId || !classId)
            return false;
        if (AscensionRacialAbilities::GetRace(ability.SkillLine) != raceId)
            return false;
        if (ability.AcquireMethod != SKILL_LINE_ABILITY_LEARNED_ON_SKILL_LEARN)
            return false;
        if (ability.MinSkillLineRank > 1 || ability.SupercededBySpell)
            return false;
        if (ability.RaceMask && !(ability.RaceMask & CoACustomRaces::QuestRaceBit(raceId)))
            return false;

        if (!ascensionClass)
            return ability.Spell < 800000;

        return AscensionRacialAbilities::IsClassVariantOutsideDbcMask(ability.Spell, classId) ||
            !ability.ClassMask || (ability.ClassMask & (uint32(1) << (classId - 1)));
    }
}

#endif
