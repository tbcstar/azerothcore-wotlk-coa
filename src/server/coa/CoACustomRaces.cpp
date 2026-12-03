/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#include "CoACustomRaces.h"
#include "BodyShapeWire.h"
#include "Log.h"
#include "RetailLookWire.h"
#include "ScriptMgr.h"

static_assert(CharacterBodyShape::PayloadSize == 49, "body shape payload must stay 49 bytes");
static_assert(CharacterBodyShape::FooterMagic == 0x31485342u, "body shape footer magic is BSH1");
static_assert(CharacterBodyShape::EnumMagic == 0x31455342u, "body shape enum magic is BSE1");
static_assert(CharacterRetailLook::PayloadSize == 132, "retail look payload must stay 132 bytes");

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
            if (CoACustomRaces::IsEnabled())
            {
                LOG_INFO("server.loading", "CoA Custom Races: character creation offers the custom classes {}",
                    CoACustomRaces::AllowVanillaClasses() ? "and the stock Wrath classes" : "only");
            }
        }
    };

    class CoACustomRacesAccountScript final : public AccountScript
    {
    public:
        CoACustomRacesAccountScript() : AccountScript("CoACustomRacesAccountScript", { ACCOUNTHOOK_CAN_ACCOUNT_CREATE_CHARACTER }) { }

        bool CanAccountCreateCharacter(uint32, uint8 race, uint8 playerClass) override
        {
            if (!CoACustomRaces::IsEnabled())
                return CoACustomRaces::IsStockRace(race);
            if (!CoACustomRaces::AllowVanillaClasses() && !CoACustomRaces::IsCustomClass(playerClass))
                return false;
            return true;
        }
    };
}

void AddSC_CoACustomRaces()
{
    new CoACustomRacesWorldScript();
    new CoACustomRacesAccountScript();
}
