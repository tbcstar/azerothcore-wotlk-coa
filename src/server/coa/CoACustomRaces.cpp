/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "CoACustomRaces.h"
#include "Log.h"
#include "ScriptMgr.h"

namespace
{
    class CoACustomRacesWorldScript final : public WorldScript
    {
    public:
        CoACustomRacesWorldScript() : WorldScript("CoACustomRacesWorldScript", { WORLDHOOK_ON_AFTER_CONFIG_LOAD }) { }

        void OnAfterConfigLoad(bool) override
        {
            LOG_INFO("server.loading", "CoA Custom Races: extra playable races {}",
                CoACustomRaces::IsEnabled() ? "enabled" : "disabled (stock races only)");
        }
    };

    class CoACustomRacesAccountScript final : public AccountScript
    {
    public:
        CoACustomRacesAccountScript() : AccountScript("CoACustomRacesAccountScript", { ACCOUNTHOOK_CAN_ACCOUNT_CREATE_CHARACTER }) { }

        bool CanAccountCreateCharacter(uint32, uint8 race, uint8) override
        {
            return CoACustomRaces::IsEnabled() || CoACustomRaces::IsStockRace(race);
        }
    };
}

void AddSC_CoACustomRaces()
{
    new CoACustomRacesWorldScript();
    new CoACustomRacesAccountScript();
}
