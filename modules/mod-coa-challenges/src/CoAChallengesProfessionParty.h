/*
 * mod-coa-challenges: party-scope rules for shared profession experience.
 * Pure helpers, shared by the module source and the host-side unit tests.
 */
#ifndef MOD_COA_CHALLENGES_PROFESSION_PARTY_H
#define MOD_COA_CHALLENGES_PROFESSION_PARTY_H

#include <cstdint>

namespace CoAChallenges
{
    inline bool SameProfessionPartyInstance(uint32_t memberMap, uint32_t memberInstance,
        uint32_t triggerMap, uint32_t triggerInstance)
    {
        return memberMap == triggerMap && memberInstance == triggerInstance;
    }

    inline bool WithinProfessionPartyRadius(float distance, float radius)
    {
        return radius > 0.0f && distance >= 0.0f && distance <= radius;
    }

    inline bool ProfessionPartyCooldownElapsed(int64_t nowMs, int64_t lastMs, uint32_t cooldownMs)
    {
        if (!cooldownMs || lastMs < 0)
            return true;
        return nowMs - lastMs >= int64_t(cooldownMs);
    }
}

#endif
