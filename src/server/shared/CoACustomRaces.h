/* Copyright (C) 2016+ AzerothCore, GNU AGPL v3. */

#ifndef COA_CUSTOM_RACES_H
#define COA_CUSTOM_RACES_H

#include "Config.h"
#include "Define.h"

/**
 * Shared switch for the extra playable races of the CoA Custom package
 * (ChrRaces / CharBaseInfo rows above RACE_DRAENEI plus their world SQL and DBCs).
 *
 * The key lives in coa_custom_races.conf (configs/modules) and is read-only here, so the
 * race manager, the character creation hook and any future consumer agree on one value.
 */
namespace CoACustomRaces
{
    /// CoACustomRaces.Enable. Default false: without the data the server must behave like upstream.
    inline bool IsEnabled()
    {
        return sConfigMgr->GetOption<bool>("CoACustomRaces.Enable", false);
    }

    /// The original Wrath races. Race 9 (goblin) is not playable in 3.3.5a and is not in the enum.
    inline bool IsStockRace(uint8 race)
    {
        return race >= 1 && race <= 11 && race != 9;
    }
}

#endif // COA_CUSTOM_RACES_H
