/*
 * mod-coa-challenges: pure helpers deciding how the prestige experience bonus
 * treats one give-XP source. Registered with the core unit_tests target through
 * ACORE_MODULE_TEST_SOURCES (see mod-coa-challenges.cmake).
 */
#ifndef MOD_COA_CHALLENGES_PRESTIGE_XP_H
#define MOD_COA_CHALLENGES_PRESTIGE_XP_H

#include "Player.h"

namespace CoAChallenges
{
    inline bool IsProfessionXPSource(uint8 xpSource)
    {
        return xpSource == XPSOURCE_PROFESSION || xpSource == XPSOURCE_PROFESSION_SKILL;
    }

    inline uint32 PrestigeBonusPercentForSource(uint8 xpSource, uint32 prestigePercent, uint32 professionBonus)
    {
        return IsProfessionXPSource(xpSource) ? professionBonus : prestigePercent;
    }

    inline bool PrestigeBonusSkipsSource(uint8 xpSource, uint32 percent)
    {
        return IsProfessionXPSource(xpSource) && !percent;
    }
}

#endif
